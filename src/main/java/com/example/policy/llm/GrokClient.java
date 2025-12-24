package com.example.policy.llm;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.nio.charset.StandardCharsets;

@Component
public class GrokClient {
    private static final Logger log = LoggerFactory.getLogger(GrokClient.class);

    @Value("${llm.grok.api-key:}")
    private String apiKey;

    @Value("${llm.grok.base-url:https://kfcv50.link/v1/chat/completions}")
    private String baseUrl;

    @Value("${llm.grok.model:grok-4-0709}")
    private String model;
    @Value("${llm.grok.max-tokens:160000}")
    private int defaultMaxTokens;
    @Value("${llm.retries:0}")
    private int retries;
    private final RestTemplate restTemplate;
    private final ObjectMapper objectMapper = new ObjectMapper();

    // 添加对IngestService的引用以实现直接入库
    private IngestService ingestService;

    // 设置IngestService的方法（通过@Autowired或setter注入）
    public void setIngestService(IngestService ingestService) {
        this.ingestService = ingestService;
    }

    public GrokClient(@Value("${llm.timeout-seconds:60}") int timeoutSeconds) {
        log.info("=== GrokClient 初始化开始 ===");
        log.info("超时设置: {} 秒", timeoutSeconds);

        SimpleClientHttpRequestFactory f = new SimpleClientHttpRequestFactory();
        int ms = Math.max(1, timeoutSeconds) * 1000;
        f.setConnectTimeout(ms);
        f.setReadTimeout(ms);
        this.restTemplate = new RestTemplate(f);

        // 强制使用 UTF-8 解析文本，避免大模型返回中文或 emoji 时出现乱码
        this.restTemplate.getMessageConverters().removeIf(conv -> conv instanceof org.springframework.http.converter.StringHttpMessageConverter);
        this.restTemplate.getMessageConverters().add(0, new org.springframework.http.converter.StringHttpMessageConverter(StandardCharsets.UTF_8));

        log.info("=== GrokClient 初始化完成 ===");
    }

    public List<Map<String, Object>> invoke(String prompt, int maxTokens) {
        log.info("=== GrokClient.invoke 方法开始 ===");
        log.info("输入参数 - prompt长度: {}, maxTokens: {}",
                prompt != null ? prompt.length() : 0, maxTokens);
        log.debug("prompt内容预览: {}",
                prompt != null ? prompt.substring(0, Math.min(200, prompt.length())) + "..." : "null");

        if (apiKey == null || apiKey.isBlank()) {
            log.error(" API Key 未配置或为空! 请检查 llm.grok.api-key 配置");
            log.info("=== GrokClient.invoke 方法结束 (API Key 问题) ===");
            return Collections.emptyList();
        } else {
            log.info(" API Key 配置正常 (前8位): {}...",
                    apiKey.length() > 8 ? apiKey.substring(0, 8) : "***");
        }

        int attempt = 0;
        int useMax = maxTokens > 0 ? maxTokens : defaultMaxTokens;
        log.info("使用的最大token数: {}", useMax);

        while (true) {
            attempt++;
            log.info(" 尝试第 {} 次调用 Grok API", attempt);

            try {
                // 构建请求头
                HttpHeaders headers = new HttpHeaders();
                headers.setContentType(MediaType.APPLICATION_JSON);
                String bearerToken = apiKey.startsWith("sk-") ? apiKey : ("sk-"+apiKey);
                headers.setBearerAuth(bearerToken);
                log.debug("请求头设置完成 - ContentType: {}, BearerToken: {}...",
                        MediaType.APPLICATION_JSON,
                        bearerToken.length() > 10 ? bearerToken.substring(0, 10) + "..." : "***");

                // 构建请求体
                Map<String, Object> requestBody = Map.of(
                        "model", model,
                        "messages", List.of(Map.of("role", "user", "content", prompt)),
                        "temperature", 0.1,
                        "max_tokens", useMax
                );
                String body = objectMapper.writeValueAsString(requestBody);
                log.debug("请求体构建完成 - 模型: {}, 温度: {}, 消息数: 1", model, 0.1);
                log.debug("完整请求体: {}", body);

                HttpEntity<String> entity = new HttpEntity<>(body, headers);

                log.info(" 开始发送 HTTP 请求到: {}", baseUrl);
                long startTime = System.currentTimeMillis();

                ResponseEntity<String> resp = restTemplate.postForEntity(baseUrl, entity, String.class);

                long endTime = System.currentTimeMillis();
                log.info(" HTTP 请求完成 - 状态码: {}, 耗时: {}ms",
                        resp.getStatusCode(), (endTime - startTime));

                if (resp.getStatusCode().is2xxSuccessful() && resp.getBody() != null) {
                    log.info(" Grok API 调用成功");
                    log.debug("响应体长度: {}", resp.getBody().length());
                    log.debug("响应体内容: {}", resp.getBody());

                    JsonNode root = objectMapper.readTree(resp.getBody());
                    String content = root.at("/choices/0/message/content").asText("");
                    content = content == null ? "" : content.trim();

                    log.info(" 提取的content信息 - 长度: {}, 是否为空: {}",
                            content.length(), content.isEmpty());
                    log.debug("content内容预览: {}",
                            content.length() > 200 ? content.substring(0, 200) + "..." : content);

                    // 处理 Markdown 代码块
                    if (content.startsWith("```")) {
                        log.info(" 检测到 Markdown 代码块，开始清理...");
                        int first = content.indexOf('\n');
                        int last = content.lastIndexOf("```");
                        if (first > 0 && last > first) {
                            String originalContent = content;
                            content = content.substring(first+1, last).trim();
                            log.info(" 代码块清理完成 - 原长度: {}, 新长度: {}",
                                    originalContent.length(), content.length());
                            log.debug("清理后内容预览: {}",
                                    content.length() > 200 ? content.substring(0, 200) + "..." : content);
                        }
                    }

                    // 策略1: 尝试直接解析为 JSON 数组
                    log.info(" 尝试策略1: 直接解析为 List<Map>");
                    try {
                        List<Map<String,Object>> arr = objectMapper.readValue(content, new TypeReference<List<Map<String,Object>>>(){});
                        if (arr != null) {
                            log.info(" 策略1成功 - 解析出 {} 个数据项", arr.size());
                            log.debug("解析结果预览: {}", arr.size() > 0 ? arr.get(0) : "空数组");
                            log.info("=== GrokClient.invoke 方法结束 (策略1成功) ===");
                            return arr;
                        } else {
                            log.warn(" 策略1解析返回null");
                        }
                    } catch (Exception e) {
                        log.warn(" 策略1失败 - 解析异常: {}", e.getMessage());
                    }

                    // 策略2: 尝试解析为包含 policyData 的对象
                    log.info(" 尝试策略2: 解析为包含 policyData 的对象");
                    try {
                        Map<String,Object> obj = objectMapper.readValue(content, new TypeReference<Map<String,Object>>(){});
                        Object pd = null;
                        if (obj != null) {
                            for (Map.Entry<String,Object> e : obj.entrySet()) {
                                if (e.getKey() != null && "policyData".equalsIgnoreCase(e.getKey())) {
                                    pd = e.getValue();
                                    break;
                                }
                            }
                        }
                        if (pd != null) {
                            List<Map<String,Object>> converted = objectMapper.convertValue(pd, new TypeReference<List<Map<String,Object>>>(){});
                            if (converted != null) {
                                log.info(" 策略2成功 - 从 policyData 解析出 {} 个数据项", converted.size());
                                log.info("=== GrokClient.invoke 方法结束 (策略2成功) ===");
                                return converted;
                            } else {
                                log.warn(" 策略2 - policyData 转换后为null");
                            }
                        } else {
                            log.warn(" 策略2 - 未找到 policyData 字段");
                            log.debug("对象中的键: {}", obj != null ? obj.keySet() : "null");
                        }
                    } catch (Exception e) {
                        log.warn(" 策略2失败 - 解析异常: {}", e.getMessage());
                    }

                    // 降级策略: 返回原始文本
                    log.warn(" 所有JSON解析策略失败，返回原始文本");
                    log.info("最终返回的原始文本长度: {}", content.length());
                    log.debug("原始文本内容: {}", content);
                    log.info("=== GrokClient.invoke 方法结束 (降级策略) ===");
                    return List.of(Map.of(
                            "rawText", content,
                            "note", "non-json-content",
                            "debug_info", "所有JSON解析策略均失败"
                    ));
                } else {
                    log.error(" Grok API 响应异常 - 状态码: {}, 响应体: {}",
                            resp.getStatusCode(),
                            resp.getBody() != null ?
                                    (resp.getBody().length() > 200 ?
                                            resp.getBody().substring(0, 200) + "..." : resp.getBody())
                                    : "null");
                }
            } catch (Exception e) {
                log.error(" Grok 调用失败 (第 {} 次尝试) - 异常类型: {}, 异常信息: {}",
                        attempt, e.getClass().getSimpleName(), e.getMessage());
                log.debug("完整异常堆栈: ", e);
            }

            // 重试逻辑
            if (attempt > Math.max(0, retries)) {
                log.error(" 已达到最大重试次数 ({})，停止重试", retries);
                break;
            }

            long sleepTime = 500L * attempt;
            log.info(" 准备重试，等待 {}ms 后开始第 {} 次尝试", sleepTime, attempt + 1);
            try {
                Thread.sleep(sleepTime);
            } catch (InterruptedException ie) {
                log.warn(" 重试等待被中断");
                Thread.currentThread().interrupt();
                break;
            }
        }

        log.error(" 所有重试均失败，返回空列表");
        log.info("=== GrokClient.invoke 方法结束 (所有重试失败) ===");
        return Collections.emptyList();
    }

    // 修改后的流式调用：完成后直接入库
    public SseEmitter invokeStreaming(String prompt, int maxTokens, List<Long> orgIds) {
        log.info("=== GrokClient.invokeStreaming 方法开始 ===");
        log.info("流式调用参数 - prompt长度: {}, maxTokens: {}, orgIds: {}",
                prompt != null ? prompt.length() : 0, maxTokens, orgIds);

        SseEmitter emitter = new SseEmitter(1800000L); // 30分钟超时

        if (apiKey == null || apiKey.isBlank()) {
            log.error(" 流式调用: API Key 未配置");
            emitter.completeWithError(new RuntimeException("API key not configured"));
            return emitter;
        }

        // 用于收集完整的响应内容
        StringBuilder completeResponse = new StringBuilder();

        new Thread(() -> {
            log.info(" 启动流式调用工作线程");
            try {
                String body = objectMapper.writeValueAsString(Map.of(
                        "model", model,
                        "messages", List.of(Map.of("role", "user", "content", prompt)),
                        "temperature", 0.1,
                        "max_tokens", maxTokens > 0 ? maxTokens : defaultMaxTokens,
                        "stream", true
                ));

                restTemplate.execute(baseUrl, HttpMethod.POST, request -> {
                    request.getHeaders().setContentType(MediaType.APPLICATION_JSON);
                    String bearerToken = apiKey.startsWith("sk-") ? apiKey : ("sk-"+apiKey);
                    request.getHeaders().setBearerAuth(bearerToken);
                    byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
                    request.getBody().write(bytes);
                    request.getBody().flush();
                }, response -> {
                    if (!response.getStatusCode().is2xxSuccessful()) {
                        emitter.completeWithError(new RuntimeException("HTTP " + response.getStatusCode()));
                        return null;
                    }

                    try (BufferedReader reader = new BufferedReader(new InputStreamReader(response.getBody(), StandardCharsets.UTF_8))) {
                        String line;
                        StringBuilder eventBuffer = new StringBuilder();

                        while ((line = reader.readLine()) != null) {
                            if (line.startsWith("data:")) {
                                String payload = line.substring(5);
                                if (eventBuffer.length() > 0) {
                                    eventBuffer.append('\n');
                                }
                                eventBuffer.append(payload);
                            } else if (line.isBlank()) {
                                String content = dispatchStreamingChunk(emitter, eventBuffer);
                                if (content != null && !content.isEmpty()) {
                                    completeResponse.append(content);
                                }
                                eventBuffer.setLength(0);
                            }
                        }

                        // 处理最后一个数据块
                        if (eventBuffer.length() > 0) {
                            String content = dispatchStreamingChunk(emitter, eventBuffer);
                            if (content != null && !content.isEmpty()) {
                                completeResponse.append(content);
                            }
                        }

                        // 🔥 关键修改：流式完成后直接调用入库服务
                        if (completeResponse.length() > 0 && ingestService != null) {
                            log.info(" 流式调用完成，开始入库处理，响应长度: {}", completeResponse.length());
                            try {
                                Map<String, Object> ingestResult = ingestService.directIngestFromStreaming(
                                        completeResponse.toString(), orgIds);

                                // 发送入库结果给前端
                                emitter.send(SseEmitter.event()
                                        .name("ingest-result")
                                        .data(objectMapper.writeValueAsString(ingestResult)));

                            } catch (Exception e) {
                                log.error("❌ 入库处理失败: {}", e.getMessage());
                                emitter.send(SseEmitter.event()
                                        .name("ingest-error")
                                        .data("入库失败: " + e.getMessage()));
                            }
                        }

                        emitter.complete();
                    } catch (IOException io) {
                        emitter.completeWithError(io);
                    }
                    return null;
                });
            } catch (Exception e) {
                emitter.completeWithError(e);
            }
        }).start();

        return emitter;
    }

    private String dispatchStreamingChunk(SseEmitter emitter, StringBuilder eventBuffer) {
        if (eventBuffer.length() == 0) {
            log.debug("跳过空事件缓冲区");
            return "";
        }

        String rawData = eventBuffer.toString();
        if (rawData.isBlank()) {
            log.debug("跳过空白数据");
            return "";
        }

        log.debug("处理流式数据块 - 长度: {}, 内容: {}", rawData.length(), rawData);

        if ("[DONE]".equals(rawData.trim())) {
            log.info(" 收到流式结束标记 [DONE]");
            try {
                emitter.send(SseEmitter.event().name("done").data("done"));
            } catch (IOException ignored) {}
            return "";
        }

        try {
            JsonNode node = objectMapper.readTree(rawData);
            String content = node.at("/choices/0/delta/content").asText("");
            if (!content.isEmpty()) {
                log.debug("发送流式内容 - 长度: {}, 内容: {}", content.length(), content);
                try {
                    emitter.send(SseEmitter.event().data(content));
                } catch (IOException e) {
                    log.warn("发送流式内容失败: {}", e.getMessage());
                }
                return content;
            } else {
                log.debug("流式内容为空");
                return "";
            }
        } catch (Exception parseEx) {
            log.warn(" 流式数据块解析失败: {}", parseEx.toString());
            log.debug("原始数据: {}", rawData);
            try {
                emitter.send(SseEmitter.event().data(rawData));
            } catch (IOException io) {
                log.warn(" 发送原始流式数据块失败: {}", io.toString());
            }
            return rawData;
        }
    }

    // 添加诊断方法
    public void diagnose() {
        log.info("=== GrokClient 诊断信息 ===");
        log.info("API Key 配置: {}", apiKey != null && !apiKey.isBlank() ? "已配置" : "未配置");
        log.info("Base URL: {}", baseUrl);
        log.info("Model: {}", model);
        log.info("Default Max Tokens: {}", defaultMaxTokens);
        log.info("Retries: {}", retries);
        log.info("IngestService 注入状态: {}", ingestService != null ? "已注入" : "未注入");
        log.info("=== GrokClient 诊断结束 ===");
    }
}