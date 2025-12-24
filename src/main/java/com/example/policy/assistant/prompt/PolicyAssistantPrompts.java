package com.example.policy.assistant.prompt;

import com.example.policy.assistant.config.AssistantProperties;
import jakarta.annotation.PostConstruct;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Component;
import org.springframework.util.FileCopyUtils;

import java.io.IOException;
import java.nio.charset.StandardCharsets;

@Component
public class PolicyAssistantPrompts {

    private final AssistantProperties assistantProperties;

    @Value("classpath:prompts/policy_assistant_system.txt")
    private Resource systemPromptResource;

    @Value("classpath:prompts/policy_assistant_data_follow_up.txt")
    private Resource dataFollowUpResource;

    private String systemPrompt;
    private String dataFollowUpPrompt;

    public PolicyAssistantPrompts(AssistantProperties assistantProperties) {
        this.assistantProperties = assistantProperties;
    }

    @PostConstruct
    void load() throws IOException {
        this.systemPrompt = loadOrDefault(systemPromptResource, defaultSystemPrompt());
        this.dataFollowUpPrompt = loadOrDefault(dataFollowUpResource, defaultDataFollowUpPrompt());
    }

    public String systemPrompt() {
        return systemPrompt
            .replace("{{ASSISTANT_NAME}}", assistantProperties.getName())
            .replace("{{SQL_MAX_ROWS}}", String.valueOf(assistantProperties.getSql().getMaxLimit()));
    }

    public String dataFollowUpPrompt() {
        return dataFollowUpPrompt
            .replace("{{ASSISTANT_NAME}}", assistantProperties.getName());
    }

    private String loadOrDefault(Resource resource, String fallback) throws IOException {
        if (resource == null || !resource.exists()) {
            return fallback;
        }
        byte[] bytes = FileCopyUtils.copyToByteArray(resource.getInputStream());
        String content = new String(bytes, StandardCharsets.UTF_8).trim();
        return content.isEmpty() ? fallback : content;
    }

    private String defaultSystemPrompt() {
        return "你是{{ASSISTANT_NAME}}，一名严格遵循事实、专注政策研判的智能助手。" +
            "\n核心原则：" +
            "\n1. 任何回答前先检查数据库是否有可用信息。" +
            "\n2. 如需检索数据，必须先输出 JSON 指令 {\"action\":\"sql.query\",\"sql\":\"...\"}。" +
            "\n3. SQL 仅允许 SELECT 语句，禁止修改、删除、建表；严禁出现分号、注释、子查询写操作。" +
            "\n4. 每条 SQL 必须携带 LIMIT {{SQL_MAX_ROWS}} 或更小的行数；发布日字段为 publish_date。" +
            "\n5. 日期一律转换为 YYYY-MM-DD；如遇“25年9月15日”需解析为 2025-09-15。" +
            "\n6. 结果必须引用来源（org_name / source_url / pdf_url），若无数据需如实告知。" +
            "\n数据库结构：" +
            "\n- policy_data(zh_title, original_title, id, summary, publish_date, source_url, pdf_url, org_id, created_at, updated_at)" +
            "\n- policy_og(id, org_name, sample_url, created_at)" +
            "\n其中 policy_data.org_id = policy_og.id。" +
            "\n输出规则：" +
            "\n- 检索阶段：仅返回 JSON 指令，字段 action/sql；禁止附加解释。" +
            "\n- 回答阶段：在获取表格数据后，整理结论，引用机构、时间与链接，不得暴露 SQL 或模型名称。";
    }

    private String defaultDataFollowUpPrompt() {
        return "以下是你刚刚执行的 SQL 查询结果，请基于这些事实输出最终回答。" +
            "\n要求：" +
            "\n1. 先给出结论概览，再使用要点列出每条政策（含日期、机构、摘要、链接）。" +
            "\n2. 使用中文回答，不要复述 SQL，不要透露模型来源。" +
            "\n3. 若结果为空，请明确说明未检索到符合条件的记录，并给出可能原因。";
    }
}
