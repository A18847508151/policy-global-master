package com.example.policy.assistant.service;

import com.example.policy.assistant.client.QwenClient;
import com.example.policy.assistant.dto.AssistantChatRequest;
import com.example.policy.assistant.dto.AssistantChatResponse;
import com.example.policy.assistant.dto.AssistantMessage;
import com.example.policy.assistant.dto.SqlQueryResult;
import com.example.policy.assistant.prompt.PolicyAssistantPrompts;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.Executors;
import java.util.concurrent.ExecutorService;
import java.util.stream.Collectors;

import jakarta.annotation.PreDestroy;

import org.springframework.security.concurrent.DelegatingSecurityContextExecutorService;

@Service
public class PolicyAssistantService {

    private static final Logger log = LoggerFactory.getLogger(PolicyAssistantService.class);

    private final QwenClient qwenClient;
    private final SqlExecutionService sqlExecutionService;
    private final PolicyAssistantPrompts prompts;
    private final ObjectMapper mapper = new ObjectMapper();
    private final ExecutorService streamExecutor;

    public PolicyAssistantService(QwenClient qwenClient,
                                  SqlExecutionService sqlExecutionService,
                                  PolicyAssistantPrompts prompts) {
        this.qwenClient = qwenClient;
        this.sqlExecutionService = sqlExecutionService;
        this.prompts = prompts;
        ExecutorService delegate = Executors.newCachedThreadPool(r -> {
            Thread t = new Thread(r);
            t.setName("assistant-stream-" + t.getId());
            t.setDaemon(true);
            return t;
        });
        this.streamExecutor = new DelegatingSecurityContextExecutorService(delegate);
    }

    public AssistantChatResponse chat(AssistantChatRequest request) {
        return executeChat(request);
    }

    public SseEmitter chatStream(AssistantChatRequest request) {
        SseEmitter emitter = new SseEmitter(0L);
        emitter.onTimeout(() -> {
            log.warn("Assistant stream timed out");
            emitter.complete();
        });
        emitter.onError(t -> log.warn("Assistant stream transport error: {}", t.getMessage()));

        streamExecutor.submit(() -> {
            try {
                // First stage: ask model for action plan (non-stream)
                List<AssistantMessage> history = sanitizeHistory(request.getMessages());
                List<Map<String, String>> baseMessages = buildBaseMessages(history);
                String firstResponse = qwenClient.complete(baseMessages, null);
                List<String> thoughts = new ArrayList<>();
                thoughts.add("[MODEL-ACTION] " + firstResponse);
                ActionPlan plan = parseActionPlan(firstResponse);
                if (plan == null) {
                    emitter.send(SseEmitter.event().name("error").data("模型未返回可识别的动作"));
                    emitter.complete();
                    return;
                }
                if (plan.actionType == ActionType.FINAL_ANSWER) {
                    // Directly stream final answer using native streaming
                    sendMeta(emitter, AssistantChatResponse.success(normalizeAnswer(plan.text), Collections.emptyList(), thoughts));
                    qwenClient.stream(buildBaseMessages(history), null,
                            delta -> safeEmit(emitter, SseEmitter.event().name("delta").data(delta)),
                            () -> {
                                safeEmit(emitter, SseEmitter.event().name("done").data(Map.of("reply", Objects.toString(plan.text, "").trim())));
                                try { emitter.complete(); } catch (Exception ignore) {}
                            },
                            err -> safeEmit(emitter, SseEmitter.event().name("error").data(err.getMessage()))
                    );
                    return;
                }
                if (plan.sql == null || plan.sql.isBlank()) {
                    emitter.send(SseEmitter.event().name("error").data("模型未提供 SQL 语句"));
                    emitter.complete();
                    return;
                }
                // Execute SQL
                SqlQueryResult sqlResult = sqlExecutionService.execute(plan.sql);
                sendMeta(emitter, AssistantChatResponse.success(null, sqlResult.getRows(), Collections.emptyList()));
                // Build follow-up messages and stream final answer
                String followUpContent = buildFollowUpUserContent(plan.sql, sqlResult);
                List<Map<String, String>> followUpMessages = buildFollowUpMessages(history, firstResponse, followUpContent);
                qwenClient.stream(followUpMessages, null,
                        delta -> safeEmit(emitter, SseEmitter.event().name("delta").data(delta)),
                        () -> {
                            safeEmit(emitter, SseEmitter.event().name("done").data(Map.of("reply", "")));
                            try { emitter.complete(); } catch (Exception ignore) {}
                        },
                        err -> safeEmit(emitter, SseEmitter.event().name("error").data(err.getMessage()))
                );
            } catch (Exception ex) {
                log.warn("Assistant stream failed", ex);
                try {
                    emitter.send(SseEmitter.event().name("error").data(ex.getMessage()));
                } catch (Exception io) {
                    log.debug("Failed to push error event: {}", io.getMessage());
                }
                emitter.complete();
            }
        });

        return emitter;
    }

    private void safeEmit(SseEmitter emitter, SseEmitter.SseEventBuilder event) {
        try {
            emitter.send(event);
        } catch (IOException ignored) {
        }
    }

    @PreDestroy
    public void shutdown() {
        streamExecutor.shutdownNow();
    }

    private AssistantChatResponse executeChat(AssistantChatRequest request) {
        List<AssistantMessage> history = sanitizeHistory(request.getMessages());
        List<Map<String, String>> baseMessages = buildBaseMessages(history);
        List<String> thoughts = new ArrayList<>();
        try {
            String firstResponse = qwenClient.complete(baseMessages, null);
            thoughts.add("[MODEL-ACTION] " + firstResponse);
            ActionPlan plan = parseActionPlan(firstResponse);
            if (plan == null) {
                return AssistantChatResponse.failure("模型未返回可识别的动作");
            }
            if (plan.actionType == ActionType.FINAL_ANSWER) {
                return AssistantChatResponse.success(normalizeAnswer(plan.text), Collections.emptyList(), Collections.emptyList());
            }
            if (plan.sql == null || plan.sql.isBlank()) {
                return AssistantChatResponse.failure("模型未提供 SQL 语句");
            }
            SqlQueryResult sqlResult = sqlExecutionService.execute(plan.sql);
            String followUpContent = buildFollowUpUserContent(plan.sql, sqlResult);
            List<Map<String, String>> followUpMessages = buildFollowUpMessages(history, firstResponse, followUpContent);
            String finalReply = qwenClient.complete(followUpMessages, null);
            thoughts.add("[MODEL-FINAL] " + finalReply);
            return AssistantChatResponse.success(normalizeAnswer(finalReply), sqlResult.getRows(), Collections.emptyList());
        } catch (Exception e) {
            log.warn("Assistant chat failed: {}", e.getMessage());
            return AssistantChatResponse.failure(e.getMessage());
        }
    }

    private void sendMeta(SseEmitter emitter, AssistantChatResponse result) throws IOException {
        Map<String, Object> meta = Map.of(
                "sources", result.getSources() != null ? result.getSources() : Collections.emptyList(),
                "thoughts", result.getThoughts() != null ? result.getThoughts() : Collections.emptyList()
        );
        emitter.send(SseEmitter.event().name("meta").data(meta));
    }

    // removed legacy application-layer chunk streaming; using native model streaming instead

    private List<Map<String, String>> buildBaseMessages(List<AssistantMessage> history) {
        List<Map<String, String>> messages = new ArrayList<>();
        messages.add(Map.of("role", "system", "content", prompts.systemPrompt()));
        messages.addAll(history.stream()
                .map(msg -> Map.of("role", normalizeRole(msg.getRole()), "content", msg.getContent()))
                .collect(Collectors.toList()));
        return messages;
    }

    private List<Map<String, String>> buildFollowUpMessages(List<AssistantMessage> history, String firstResponse, String followUpContent) {
        List<Map<String, String>> messages = new ArrayList<>();
        messages.add(Map.of("role", "system", "content", prompts.systemPrompt()));
        messages.addAll(history.stream()
                .map(msg -> Map.of("role", normalizeRole(msg.getRole()), "content", msg.getContent()))
                .collect(Collectors.toList()));
        messages.add(Map.of("role", "assistant", "content", firstResponse));
        messages.add(Map.of("role", "user", "content", prompts.dataFollowUpPrompt() + "\n\n" + followUpContent));
        return messages;
    }

    private List<AssistantMessage> sanitizeHistory(List<AssistantMessage> messages) {
        if (messages == null || messages.isEmpty()) {
            return Collections.emptyList();
        }
        int max = 10;
        List<AssistantMessage> slice = messages.size() > max ? messages.subList(messages.size() - max, messages.size()) : messages;
        return slice.stream()
                .filter(msg -> msg.getContent() != null && !msg.getContent().isBlank())
                .collect(Collectors.toList());
    }

    private ActionPlan parseActionPlan(String content) {
        if (content == null) {
            return null;
        }
        String normalized = stripCodeFence(content.trim());
        try {
            JsonNode node = mapper.readTree(normalized);
            String action = node.path("action").asText("final.answer");
            if ("sql.query".equalsIgnoreCase(action)) {
                String sql = node.path("sql").asText(null);
                return ActionPlan.sql(sql, content);
            }
            if ("final.answer".equalsIgnoreCase(action)) {
                String text = node.path("text").asText(content);
                return ActionPlan.finalAnswer(text);
            }
            // 如果 action 未识别，则降级为直接回答
            return ActionPlan.finalAnswer(content);
        } catch (Exception ex) {
            log.debug("Failed to parse JSON action, treat as final answer. Raw: {}", content);
            return ActionPlan.finalAnswer(content);
        }
    }

    private String buildFollowUpUserContent(String sql, SqlQueryResult result) {
        StringBuilder sb = new StringBuilder();
        sb.append("SQL:").append('\n').append(sql).append("\n\n");
        if (!result.getWarnings().isEmpty()) {
            sb.append("Warnings:").append('\n');
            result.getWarnings().forEach(w -> sb.append("- ").append(w).append('\n'));
            sb.append('\n');
        }
        sb.append(formatRows(result.getRows()));
        return sb.toString();
    }

    private String formatRows(List<Map<String, Object>> rows) {
        if (rows == null || rows.isEmpty()) {
            return "查询结果为空";
        }
        LinkedHashSet<String> headers = new LinkedHashSet<>();
        rows.forEach(row -> headers.addAll(row.keySet()));
        List<String> headerList = new ArrayList<>(headers);
        StringBuilder table = new StringBuilder();
        table.append("| ");
        table.append(String.join(" | ", headerList));
        table.append(" |\n| ");
        table.append(headerList.stream().map(h -> "---").collect(Collectors.joining(" | ")));
        table.append(" |\n");
        for (Map<String, Object> row : rows) {
            List<String> values = headerList.stream()
                    .map(h -> toDisplayString(row.get(h)))
                    .collect(Collectors.toList());
            table.append("| ").append(String.join(" | ", values)).append(" |\n");
        }
        return table.toString();
    }

    private String toDisplayString(Object value) {
        if (value == null) {
            return "\u2014";
        }
        String text = String.valueOf(value);
        return text.replace("|", "\\|").replace('\n', ' ');
    }

    private String normalizeRole(String role) {
        if (role == null) {
            return "user";
        }
        return switch (role) {
            case "assistant", "system" -> role;
            default -> "user";
        };
    }

    private String stripCodeFence(String content) {
        if (content == null) {
            return null;
        }
        String trimmed = content.trim();
        if (trimmed.startsWith("```")) {
            int firstNewLine = trimmed.indexOf('\n');
            int lastFence = trimmed.lastIndexOf("```");
            if (firstNewLine > 0 && lastFence > firstNewLine) {
                return trimmed.substring(firstNewLine + 1, lastFence).trim();
            }
        }
        return trimmed;
    }

    private String normalizeAnswer(String answer) {
        String stripped = stripCodeFence(answer);
        return stripped == null ? "" : stripped.trim();
    }

    private List<String> mergeWarnings(SqlQueryResult sqlResult, List<String> thoughts) {
        if (sqlResult.getWarnings() == null || sqlResult.getWarnings().isEmpty()) {
            return thoughts;
        }
        List<String> merged = new ArrayList<>(thoughts);
        sqlResult.getWarnings().forEach(w -> merged.add("[SQL-WARNING] " + w));
        return merged;
    }

    private enum ActionType { SQL_QUERY, FINAL_ANSWER }

    private static class ActionPlan {
        private final ActionType actionType;
        private final String sql;
        private final String text;

        private ActionPlan(ActionType actionType, String sql, String text) {
            this.actionType = actionType;
            this.sql = sql;
            this.text = text;
        }

        static ActionPlan sql(String sql, String rawContent) {
            return new ActionPlan(ActionType.SQL_QUERY, sql, rawContent);
        }

        static ActionPlan finalAnswer(String text) {
            return new ActionPlan(ActionType.FINAL_ANSWER, null, text);
        }
    }
}
