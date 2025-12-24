package com.example.policy.llm;

import com.example.policy.entity.PolicyData;
import com.example.policy.entity.PolicyOrg;
import com.example.policy.repository.PolicyDataRepository;
import com.example.policy.repository.PolicyOrgRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.when;

@SpringBootTest
@ActiveProfiles("test")
@Transactional
class IngestServiceTest {

    private static final LocalDate START = LocalDate.of(2025, 9, 1);
    private static final LocalDate END = LocalDate.of(2025, 9, 30);

    private static final String LLM_RESPONSE = """
{
  "policyData": [
    {
      \"chinese_title\":\"OECD2025年9月中期经济展望报告：在不确定时代找到正确平衡\",
      \"original_title\":\"OECDEconomicOutlook,InterimReportSeptember2025:FindingtheRightBalanceinUncertainTimes\",
      \"abstract\":\"OECD2025年9月中期经济展望报告分析了全球经济前景，指出全球经济增长预计在2025年保持稳定，但面临不确定性，包括政策调整和地缘政治紧张。报告强调宏观经济政策的需要，以应对通胀、增长和财政可持续性之间的平衡。它讨论了主要经济体的前景，如美国、欧元区和中国，并评估了贸易紧张和能源价格的影响。报告建议政策制定者优先考虑结构性改革以提升生产力和可持续性，同时监控风险如供应链中断。整体上，报告提供了一个框架，用于在不确定环境中导航经济政策，确保长期增长和稳定性。\",
      \"publication_date\":\"2025-09-18\",
      \"source_url\":\"https://www.oecd.org/economy/oecd-economic-outlook-interim-report-september-2025-ae3d418b-en.htm\",
      \"pdf_url\":\"https://www.oecd.org/content/dam/oecd/en/publications/reports/2025/09/oecd-economic-outlook-interim-report-september-2025_ae3d418b/67b10c01-en.pdf\",
      \"org\":\"OECD\"
    },
    {
      \"chinese_title\":\"更新欧洲研究和技术基础设施战略\",
      \"original_title\":\"RenewedEuropeanStrategyforResearchandTechnologyInfrastructures\",
      \"abstract\":\"该文件提出更新欧洲研究和技术基础设施战略，以应对全球竞争和未来需求。报告识别了共同容量差距，并强调有效资源池化以实现必要投资。它呼吁加强欧盟政策与国家战略的协调，如EuroHPC和Chips联合企业。战略旨在巩固欧洲作为科学和创新全球领袖的地位，吸引顶尖人才，并投资于全球公共商品的研发，如公共健康和气候变化。通过战略投资，欧盟旨在领先关键技术并促进可持续增长，确保欧洲在大型设施投资中不落后于全球竞争者。\",
      \"publication_date\":\"2025-09-15\",
      \"source_url\":\"https://research-and-innovation.ec.europa.eu/document/download/009f0f91-74d3-4b94-9d79-55668cfd5a78_en\",
      \"pdf_url\":\"https://research-and-innovation.ec.europa.eu/system/files/2025-09/com_2025_497_1_en_act.pdf\",
      \"org\":\"EuropeanCommission\"
    },
    {
      \"chinese_title\":\"对欧盟碳边境调整机制的宏观经济暴露\",
      \"original_title\":\"MacroeconomicExposuretotheEU'sCarbonBorderAdjustmentMechanism\",
      \"abstract\":\"该报告评估了发展中国家对欧盟碳边境调整机制(CBAM)的宏观经济暴露。CBAM旨在减少碳泄漏并促进全球脱碳，但可能对出口到欧盟的碳密集型产品产生影响。报告使用建模分析潜在的经济影响，包括贸易转移、收入损失和政策回应。它强调需要受影响国家发展绿色技术并多样化出口以缓解负面影响。报告还讨论了国际合作的重要性，以确保公平过渡，并提供政策推荐以增强韧性，支持可持续发展和地缘经济调整。\",
      \"publication_date\":\"2025-09-12\",
      \"source_url\":\"https://www.imf.org/en/Publications/WP/Issues/2025/09/12/Macroeconomic-Exposure-to-the-EUs-Carbon-Border-Adjustment-Mechanism-539167\",
      \"pdf_url\":\"https://www.elibrary.imf.org/view/journals/001/2025/182/001.2025.issue-182-en.pdf\",
      \"org\":\"IMF\"
    },
    {
      \"chinese_title\":\"2025战略前瞻报告\",
      \"original_title\":\"2025StrategicForesightReport\",
      \"abstract\":\"欧洲委员会2025战略前瞻报告概述了欧盟未来面临的关键挑战和行动领域。报告讨论了同时追求经济竞争力和战略自治的必要性，要求仔细设计政策以管理紧张关系。它强调平衡技术以确保基于欧盟价值的创新模式，并处理福祉、社会韧性和民主的压力，包括人口趋势、区域差异和假信息。报告识别了行动领域，如发展欧盟作为可信伙伴的全球视野，通过技术增强内部和外部安全，并在高影响技术上领先伦理全球治理。它还关注加强经济韧性以实现可持续增长，通过社会市场经济支持福祉，改革教育以适应未来劳动力市场，对抗极化以加强民主，并确保决策中的代际公平。\",
      \"publication_date\":\"2025-09-11\",
      \"source_url\":\"https://commission.europa.eu/strategy-and-policy/strategic-foresight/2025-strategic-foresight-report_en\",
      \"pdf_url\":\"https://commission.europa.eu/system/files/2025-09/strategic_foresight_report_2025_reader_friendly_version_en.pdf\",
      \"org\":\"EuropeanCommission\"
    },
    {
      \"chinese_title\":\"美国优先全球健康战略\",
      \"original_title\":\"AmericaFirstGlobalHealthStrategy\",
      \"abstract\":\"“美国优先全球健康战略”概述了增强美国全球健康领导力的计划，通过解决健康外国援助程序中的低效和依赖性。它突出了过去的成功，如通过PEPFAR拯救2600万生命和防止780万HIV阳性出生，同时注意到当前问题，如只有40%的资金达到前线服务由于高管理成本。该战略围绕三个支柱结构：通过增强爆发监视和快速响应使美国更安全，通过利用健康援助进行双边关系并与中国的影响竞争使美国更强大，特别是在非洲，并通过防止大流行和推广美国健康创新使美国更繁荣。它提出到2025年12月31日的多年双边协议，专注于维持前线资金、整合程序，并要求接收方共同投资以促进自力更生，并与美国国家利益对齐，包括地缘经济利益如美国公司市场准入。\",
      \"publication_date\":\"2025-09-04\",
      \"source_url\":\"https://www.state.gov/reports/america-first-global-health-strategy-report/\",
      \"pdf_url\":\"https://www.state.gov/wp-content/uploads/2025/09/America-First-Global-Health-Strategy-Report.pdf\",
      \"org\":\"U.S.DepartmentofState\"
    }
  ]
}
	""";

    @Autowired
    private PolicyOrgRepository policyOrgRepository;

    @Autowired
    private PolicyDataRepository policyDataRepository;

    @Autowired
    private IngestService ingestService;

    @Autowired
    private RagContextBuilder ragContextBuilder;

    @MockBean
    private GrokClient grokClient;

    @Test
    void shouldBuildContextWithOrgAndReferenceSamples() {
	PolicyOrg orgA = policyOrgRepository.save(PolicyOrg.builder()
		.orgName("测试机构A")
		.sampleUrl("https://example.org/a")
		.build());
	policyOrgRepository.save(PolicyOrg.builder()
		.orgName("测试机构B")
		.sampleUrl("https://example.org/b")
		.build());

	PolicyData sample = new PolicyData();
	sample.setZhTitle("测试政策样例");
	sample.setOriginalTitle("Sample Policy Reference");
	sample.setSummary("用于验证参考数据是否被拼接进上下文的样例摘要");
	sample.setPublishDate(LocalDate.of(2025, 8, 30));
	sample.setSourceUrl("https://example.org/policy");
	sample.setPdfUrl("https://example.org/policy.pdf");
	sample.setOrg(orgA);
	policyDataRepository.save(sample);

	String context = ragContextBuilder.buildContext(START, END, 5);

	assertThat(context).contains("测试机构A");
	assertThat(context).contains("测试机构B");
	assertThat(context).contains("测试政策样例");
  assertThat(context).contains("数据格式示例");
  assertThat(context).contains("方向参考标题");
    }

    @Test
    void shouldPersistPoliciesFromModelResponse() {
	Map<String, String> orgs = Map.of(
		"OECD", "https://www.oecd.org/",
		"EuropeanCommission", "https://commission.europa.eu/",
		"IMF", "https://www.imf.org/",
		"U.S.DepartmentofState", "https://www.state.gov/"
	);
	policyOrgRepository.saveAll(orgs.entrySet().stream()
		.map(entry -> PolicyOrg.builder()
			.orgName(entry.getKey())
			.sampleUrl(entry.getValue())
			.build())
		.collect(Collectors.toList()));

	when(grokClient.invoke(anyString(), anyInt()))
		.thenReturn(List.of(Map.of("rawText", LLM_RESPONSE)));

	Map<String, Object> result = ingestService.ingest(START, END, 10, null);

	assertThat(((Number) result.get("total")).intValue()).isEqualTo(5);
	assertThat(((Number) result.get("inserted")).intValue()).isEqualTo(5);
	assertThat(((Number) result.get("skippedNoPdf")).intValue()).isZero();
	assertThat(((Number) result.get("duplicate")).intValue()).isZero();

	List<PolicyData> saved = policyDataRepository.findAll();
	assertThat(saved).hasSize(5);
	assertThat(saved).allMatch(p -> p.getPdfUrl() != null && p.getPdfUrl().toLowerCase().endsWith(".pdf"));

	PolicyData oecd = saved.stream()
		.filter(p -> p.getPdfUrl().contains("oecd-economic-outlook-interim-report"))
		.findFirst()
		.orElseThrow();
	assertThat(oecd.getZhTitle()).contains("OECD2025年9月中期经济展望报告");
	assertThat(oecd.getOrg()).isNotNull();
	assertThat(oecd.getOrg().getOrgName()).isEqualTo("OECD");
    }

  @Test
  void shouldParsePolicyDataEvenWhenTextPrecedesJson() {
    PolicyOrg org = policyOrgRepository.save(PolicyOrg.builder()
      .orgName("WhiteHouse")
      .sampleUrl("https://www.whitehouse.gov/")
      .build());

    String noisyResponse = String.format(
      "> 修复JSON入库的解析器，如果无法修复则重写数据解析存入部分\n{" +
      "  \"policyData\": [\n" +
      "    {\n" +
      "      \"chinese_title\":\"2027财年行政研究与开发预算优先事项和跨领域行动\",\n" +
      "      \"original_title\":\"FiscalYear(FY)2027AdministrationResearchandDevelopmentBudgetPrioritiesandCross-CuttingActions\",\n" +
      "      \"abstract\":\"测试摘要\",\n" +
      "      \"publication_date\":\"2025-09-23\",\n" +
      "      \"source_url\":\"https://www.whitehouse.gov/wp-content/uploads/2025/09/M-25-34-NSTM-2.pdf\",\n" +
      "      \"pdf_url\":\"https://www.whitehouse.gov/wp-content/uploads/2025/09/M-25-34-NSTM-2.pdf\",\n" +
      "      \"org_id\":%d\n" +
      "    }\n" +
      "  ]\n" +
      "}\n",
      org.getId());

    when(grokClient.invoke(anyString(), anyInt()))
      .thenReturn(List.of(Map.of("rawText", noisyResponse)));

    Map<String, Object> result = ingestService.ingest(START, END, 5, null);

    assertThat(((Number) result.get("total")).intValue()).isEqualTo(1);
    assertThat(((Number) result.get("inserted")).intValue()).isEqualTo(1);
    assertThat(((Number) result.get("skippedNoPdf")).intValue()).isZero();
    assertThat(((Number) result.get("duplicate")).intValue()).isZero();

    List<PolicyData> saved = policyDataRepository.findAll();
    assertThat(saved).hasSize(1);
    assertThat(saved.get(0).getOrg()).isNotNull();
    assertThat(saved.get(0).getOrg().getOrgName()).isEqualTo("WhiteHouse");
  }

  @Test
  void shouldIgnoreIrrelevantDocumentsAndExtractPolicyData() {
    PolicyOrg org = policyOrgRepository.save(PolicyOrg.builder()
      .orgName("UNESCO")
      .sampleUrl("https://unesco.org/")
      .build());

    String mixedContent = String.format(
      "无关说明：以下内容包含多个数据片段，请辨别。\n" +
      "{\"notes\":[{\"id\":1,\"title\":\"不相关报告\"}]}\n" +
      "更多文本以及第二段JSON：\n" +
      "{\"policyData\":[{\n" +
      "  \"chinese_title\":\"教科文组织统计研究所2025年9月全球教育数据发布\",\n" +
      "  \"original_title\":\"UISLaunchesSeptember2025GlobalEducationDataRelease| UNESCOUIS\",\n" +
      "  \"abstract\":\"简化摘要，确认能够被解析\",\n" +
      "  \"publication_date\":\"2025-09-17\",\n" +
      "  \"source_url\":\"https://uis.unesco.org/en/news/uis-launches-september-2025-global-education-data-release-0\",\n" +
      "  \"pdf_url\":\"https://unesdoc.unesco.org/ark:/48223/pf0000395447.pdf\",\n" +
      "  \"org_id\":%d\n" +
      "}]}\n",
      org.getId());

    when(grokClient.invoke(anyString(), anyInt()))
      .thenReturn(List.of(Map.of("rawText", mixedContent)));

    Map<String, Object> result = ingestService.ingest(START, END, 5, null);

    assertThat(((Number) result.get("total")).intValue()).isEqualTo(1);
    assertThat(((Number) result.get("inserted")).intValue()).isEqualTo(1);
    assertThat(((Number) result.get("skippedNoPdf")).intValue()).isZero();
    assertThat(((Number) result.get("duplicate")).intValue()).isZero();

    List<PolicyData> saved = policyDataRepository.findAll();
    assertThat(saved).hasSize(1);
    assertThat(saved.get(0).getOrg()).isNotNull();
    assertThat(saved.get(0).getOrg().getOrgName()).isEqualTo("UNESCO");
  }

  @Test
  void shouldHandlePolicyDataObjectWithinCodeFence() {
    PolicyOrg org = policyOrgRepository.save(PolicyOrg.builder()
      .orgName("WorldBank")
      .sampleUrl("https://www.worldbank.org/")
      .build());

    String fencedResponse = String.format(
      "```json\n" +
      "{\n" +
      "  \"meta\":{\"count\":1},\n" +
      "  \"payload\":{\n" +
      "    \"policyData\":{\n" +
      "      \"chinese_title\":\"世界银行2025年发展报告\",\n" +
      "      \"original_title\":\"WorldBankDevelopmentReport2025\",\n" +
      "      \"abstract\":\"摘要示例，用于验证对象被包装时仍可解析。\",\n" +
      "      \"publication_date\":\"2025-09-10\",\n" +
      "      \"source_url\":\"https://www.worldbank.org/en/publication/wdr2025\",\n" +
      "      \"pdf_url\":\"https://documents.worldbank.org/wdr2025.pdf\",\n" +
      "      \"org_id\":%d\n" +
      "    }\n" +
      "  }\n" +
      "}\n" +
      "```\n",
      org.getId());

    when(grokClient.invoke(anyString(), anyInt()))
      .thenReturn(List.of(Map.of("rawText", fencedResponse)));

    Map<String, Object> result = ingestService.ingest(START, END, 5, null);

    assertThat(((Number) result.get("total")).intValue()).isEqualTo(1);
    assertThat(((Number) result.get("inserted")).intValue()).isEqualTo(1);
    assertThat(((Number) result.get("skippedNoPdf")).intValue()).isZero();
    assertThat(((Number) result.get("duplicate")).intValue()).isZero();

    List<PolicyData> saved = policyDataRepository.findAll();
    assertThat(saved).hasSize(1);
    PolicyData record = saved.get(0);
    assertThat(record.getZhTitle()).contains("世界银行2025年发展报告");
    assertThat(record.getOrg()).isNotNull();
    assertThat(record.getOrg().getOrgName()).isEqualTo("WorldBank");
  }
}
// removed
