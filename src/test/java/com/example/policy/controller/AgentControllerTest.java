package com.example.policy.controller;

import com.example.policy.entity.PolicyOrg;
import com.example.policy.llm.GrokClient;
import com.example.policy.llm.IngestService;
import com.example.policy.security.JwtAuthenticationFilter;
import com.example.policy.security.JwtUtil;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.boot.autoconfigure.security.servlet.SecurityAutoConfiguration;
import org.springframework.boot.autoconfigure.security.servlet.SecurityFilterAutoConfiguration;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import static org.mockito.ArgumentMatchers.*;
import static org.mockito.BDDMockito.given;
import static org.mockito.Mockito.verify;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@WebMvcTest(value = AgentController.class, excludeAutoConfiguration = {
        SecurityAutoConfiguration.class,
        SecurityFilterAutoConfiguration.class
})
@AutoConfigureMockMvc(addFilters = false)
class AgentControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockBean
    private IngestService ingestService;

    @MockBean
    private GrokClient grokClient;

    @MockBean
    private JwtAuthenticationFilter jwtAuthenticationFilter;

    @MockBean
    private JwtUtil jwtUtil;

    @MockBean
    private UserDetailsService userDetailsService;

    @Test
    void crawlShouldForwardOrgIdsToIngestService() throws Exception {
        LocalDate start = LocalDate.of(2024, 1, 1);
        LocalDate end = LocalDate.of(2024, 2, 1);
        given(ingestService.ingest(any(), any(), anyInt(), any())).willReturn(Map.of("result", "ok"));

        mockMvc.perform(post("/api/agent/crawl")
                        .param("startDate", start.toString())
                        .param("endDate", end.toString())
                        .param("limit", "5")
                        .param("orgIds", "1", "2"))
                .andExpect(status().isOk())
                .andExpect(content().contentType(MediaType.APPLICATION_JSON));

        verify(ingestService).ingest(eq(start), eq(end), eq(5), argThat(list -> list.equals(List.of(1L, 2L))));
    }

    @Test
    void runtimePromptShouldBuildPromptWithSelectedOrgs() throws Exception {
        LocalDate start = LocalDate.of(2024, 3, 1);
        LocalDate end = LocalDate.of(2024, 3, 31);
        given(ingestService.buildPrompt(any(), any(), anyInt(), any())).willReturn("prompt-body");

        mockMvc.perform(get("/api/agent/prompt/runtime")
                        .param("startDate", start.toString())
                        .param("endDate", end.toString())
                        .param("limit", "10")
                        .param("orgIds", "3", "4", "5"))
                .andExpect(status().isOk())
                .andExpect(content().string("prompt-body"));

        verify(ingestService).buildPrompt(eq(start), eq(end), eq(10), argThat(list -> list.equals(List.of(3L, 4L, 5L))));
    }

    @Test
    void probeStreamShouldFallbackToServicePromptWhenMissing() throws Exception {
        given(ingestService.buildPrompt(any(), any(), anyInt(), any())).willReturn("generated");


        mockMvc.perform(get("/api/agent/probe/stream")
                        .param("startDate", "2024-01-01")
                        .param("endDate", "2024-01-02")
                        .param("limit", "2"))
                .andExpect(status().isOk());

        verify(ingestService).buildPrompt(eq(LocalDate.parse("2024-01-01")), eq(LocalDate.parse("2024-01-02")), eq(2), isNull());

    }

    @Test
    void listOrgsShouldReturnValueFromService() throws Exception {
        given(ingestService.listAllOrgs()).willReturn(List.of(PolicyOrg.builder()
                .id(1L)
                .orgName("Org A")
                .sampleUrl("")
                .build()));

        mockMvc.perform(get("/api/agent/orgs"))
                .andExpect(status().isOk())
                .andExpect(content().contentType(MediaType.APPLICATION_JSON))
                .andExpect(content().json("[{\"id\":1,\"orgName\":\"Org A\"}]"));
    }

    @Test
    void createOrgShouldReturnCreatedEntity() throws Exception {
        PolicyOrg created = PolicyOrg.builder()
                .id(10L)
                .orgName("新机构")
                .sampleUrl("https://example.com")
                .build();
        given(ingestService.createOrg(eq("新机构"), eq("https://example.com"))).willReturn(created);

        mockMvc.perform(post("/api/agent/orgs")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"orgName\":\"新机构\",\"sampleUrl\":\"https://example.com\"}"))
                .andExpect(status().isOk())
                .andExpect(content().contentType(MediaType.APPLICATION_JSON))
                .andExpect(jsonPath("$.id").value(10L))
                .andExpect(jsonPath("$.orgName").value("新机构"))
                .andExpect(jsonPath("$.sampleUrl").value("https://example.com"));
    }

    @Test
    void createOrgShouldReturnBadRequestWhenDuplicate() throws Exception {
        given(ingestService.createOrg(eq("重复机构"), isNull())).willThrow(new IllegalArgumentException("机构名称已存在"));

        mockMvc.perform(post("/api/agent/orgs")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"orgName\":\"重复机构\"}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.message").value("机构名称已存在"));
    }
}
