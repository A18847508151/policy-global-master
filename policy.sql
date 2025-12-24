/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80043 (8.0.43)
 Source Host           : localhost:3306
 Source Schema         : policy

 Target Server Type    : MySQL
 Target Server Version : 80043 (8.0.43)
 File Encoding         : 65001

 Date: 25/10/2025 17:53:46
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for policy_data
-- ----------------------------
DROP TABLE IF EXISTS `policy_data`;
CREATE TABLE `policy_data`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `zh_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `original_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `publish_date` date NULL DEFAULT NULL,
  `source_url` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `pdf_url` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `org_id` bigint NULL DEFAULT NULL,
  `clicks` bigint NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_pdf`(`pdf_url`(255) ASC) USING BTREE,
  INDEX `idx_publish_date`(`publish_date` ASC) USING BTREE,
  INDEX `idx_title`(`zh_title`(100) ASC) USING BTREE,
  INDEX `idx_source`(`source_url`(255) ASC) USING BTREE,
  INDEX `idx_org`(`org_id` ASC) USING BTREE,
  CONSTRAINT `fk_policy_org` FOREIGN KEY (`org_id`) REFERENCES `policy_og` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 216 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of policy_data
-- ----------------------------
INSERT INTO `policy_data` VALUES (1, '日本发布《科学技术指标2025》', '科学技術指標2025', '8月8日，日本文部科学省科学技术与学术政策研究所（NISTEP）发布《科学技术指标2025》，该报告基于客观定量数据系统分析日本及主要国家科学技术活动的基础资料。报告从五大类别（研究开发费、研究开发人才、高等教育与科技人才、研发产出、科技与创新）约160项指标入手，涵盖了日本、美国、德国、法国、英国、中国和韩国等国的比较数据。', '2025-08-08', 'https://nistep.repo.nii.ac.jp/records/2000230', 'https://nistep.repo.nii.ac.jp/record/2000230/files/NISTEP-RM349-FullJ.pdf', 21, 1, '2025-09-24 10:19:23', '2025-09-26 13:13:09');
INSERT INTO `policy_data` VALUES (2, '美国技术与创新合作局（TIP）发布2024年度影响力报告', 'TIP Annual Impact Report (2023-2024)', '8月，美国NSF技术与创新合作局（TIP）发布了2024年度影响报告，总结了2023年8月至2024年8月期间TIP在推动美国技术创新、区域经济发展和人才培养方面的关键进展。报告突出强调了TIP通过\"区域创新引擎\"（NSF Engines）等项目在全国范围内促进地方性科技创新与产业生态建设，投资于包括下一代无线通信、人工智能蛋白质设计、无细胞系统、隐私保护数据共享等关键技术领域的转化研究，并通过NSF ExLENT、SBIR/STTR、I-Corps等项目支持初创企业、劳动力培训与创业教育。TIP还通过多项公私合作与跨部门协作，加速技术从实验室走向市场和社会应用，强化美国在关键科技领域的全球竞争力与国家安全。', '2025-08-15', 'https://nsf-gov-resources.nsf.gov/files/NSF_TIP_2024_Annual_Impact_Report.pdf', 'https://nsf-gov-resources.nsf.gov/files/NSF_TIP_2024_Annual_Impact_Report.pdf', 31, 2, '2025-09-24 10:19:23', '2025-09-24 15:40:28');
INSERT INTO `policy_data` VALUES (3, '美国白宫发布《美国AI行动计划》', 'Winning the Race：AMERICA\'S AI ACTION PLAN', '7月23日，特朗普政府发布《美国人工智能行动计划》，其中明确要求强化科研与高等教育体系以支撑AI发展。该计划提出由国家科学基金会（NSF）、能源部（DOE）及国家标准与技术研究院（NIST）共同投资建设自动化云实验室，覆盖工程、材料科学等关键领域，推动AI驱动的科研变革；同时要求联邦资助研究者公开非专有科学数据集，并将数据贡献纳入新项目评审标准。在科研基础设施方面，计划在NSF和能源部建立安全计算环境，开放联邦数据资源门户，并通过NSF主导的\"国家AI研究资源\"试点项目扩大研究界对私营计算资源的获取。', '2025-07-23', 'https://www.whitehouse.gov/articles/2025/07/white-house-unveils-americas-ai-action-plan/', 'https://www.whitehouse.gov/wp-content/uploads/2025/07/Americas-AI-Action-Plan.pdf', 5, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (4, '德国2026重要资助决策：加强科研投入与高校自主权', 'Wichtige Förderentscheidungen der GWK für das Jahr 2026', '7月4日，德国科学组织联盟向联邦政府提出未来政策要求，强调维持德国全球科研领先地位需稳定增加资金投入，要求将研发支出提升至GDP的3.5%，并持续强化《未来契约：加强高校教学协议》（Zukunftsvertrag Studium und Lehre stärken），确保\"卓越战略\"和\"研究创新协定\"资金可靠增长，特别是将德国研究联合会（DFG）的项目管理费补贴提高至30%，同时推动欧盟研发预算独立化。此外，联盟呼吁大幅简化科研管理，全面落实《学术自由法》（Wissenschaftsfreiheitsgesetz），修订增值税法以适应科研需求并减少行政负担，并保护高校及非高校研究机构的多样性以避免趋同化。文件还指出需投资科研基础设施（尤其是建筑碳中和改造）以保持国际竞争力，并建议整合研究、教学与创新职能至一个强力部门以应对全球挑战。该声明由担任联盟2025年度发言人的弗劳恩霍夫协会发布。', '2025-07-04', 'https://nachrichten.idw-online.de/2025/07/04/wichtige-foerderentscheidungen-der-gwk-fuer-das-jahr-2026', 'https://www.allianz-der-wissenschaftsorganisationen.de/wp-content/uploads/2025/02/The-Demands-of-the-Alliance-of-Science-Organizations-in-Germany-to-the-Future-German-Government.pdf', 66, 1, '2025-09-24 10:19:23', '2025-09-24 15:40:48');
INSERT INTO `policy_data` VALUES (5, '英国发布2025年公共支出报告，科研预算显著增长', 'Public Expenditure Statistical Analyses 2025', '7月6日，英国财政部发布《2025年公共支出统计分析报告》，英国政府持续加大对科研领域的投入。2024-25年度和2025-26年度，\"科学、创新与技术部\"的资源支出预算分别为8.65亿英镑和10.72亿英镑，显著增长。此外，政府将政府数字服务（GDS）、中央数字与数据办公室以及人工智能孵化机构等关键科技职能整合至该部门，体现了对科研与数字创新的战略重视。报告附录G.2专门列出\"科研与开发支出\"在资本预算中的占比，明确科研支出作为资本性长期投资的重要组成部分。根据联合国政府职能分类（COFOG），报告在第9章中将\"科学与技术\"列为\"经济事务\"支出中的一项功能，细化各地区的科研投入，表明英国在强化国家科研能力、推动技术创新方面持续发力，科研投入已成为公共财政的重要组成。', '2025-07-06', 'https://www.gov.uk/government/statistics/public-expenditure-statistical-analyses-2025', 'https://assets.publishing.service.gov.uk/media/6874fa6f92691289bdb7d393/Public_Expenditure_Statistical_Analyses_2025.pdf', 9, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (6, '美国NIH发布《2025-2030年数据科学战略计划》', 'NIH Strategic Plan For Data Science', '7月1日，美国国立卫生研究院（NIH）发布《2025-2030年数据科学战略计划》，旨在通过五大目标构建高效生物医学数据生态系统。该计划聚焦科研资助体系优化，强化数据管理政策（DMS Policy）实施，为研究人员提供专项培训、工具及可持续资金支持；斥资开发成本效益型数据基础设施，建立联邦化跨平台协作架构以整合分散的研究资源；重点投资人工智能与量子计算等前沿技术，推动FAIR（可发现、可访问、可互操作、可重用）原则在软件工具开发中的应用；同时设立数据科学人才培养基金，扩展数据学者计划及跨学科培训项目。', '2025-07-01', 'https://datascience.nih.gov/nih-strategic-plan-data-science', 'https://datascience.nih.gov/sites/default/files/NIH_Strategic_Plan_for_Data_Science_Final_508.pdf', 32, 1, '2025-09-24 10:19:23', '2025-09-24 15:40:24');
INSERT INTO `policy_data` VALUES (7, '英国发布对欧洲航天局的科研基金支持评估报告', 'Evaluating the benefits of the UK\'s investments in the European Space Agency', '7月，英国政府评估报告显示，2000-2024年英国对欧洲航天局（ESA）的科研投资（年均预算70%-75%投入ESA）带来显著科学与经济收益。核心发现包括：1）英国以11.2%的ESA资金占比产出6,902篇高质量论文（全球第三），主导JWST中红外仪器等关键项目；2）每投入1英镑公共资金，直接产生7.49英镑经济回报，企业研发岗位年增6.1%；3）ESA技术成熟计划（GSTP）推动红外传感器等技术成熟度从TRL 3升至9，应用于气候卫星；4）光学仪器等领域仍依赖欧洲供应链，需加强国家太空计划与ESA互补。报告强调ESA成员身份是英国\"不可替代的科学资产\"，建议强化下游应用投资以衔接科研与产业。', '2025-07-16', 'https://www.gov.uk/government/publications/evaluating-the-benefits-of-the-uks-investments-in-the-european-space-agency/evaluating-the-benefits-of-the-uks-investments-in-the-european-space-agency-impact-and-value-for-money-report', 'https://assets.publishing.service.gov.uk/media/687675e739d0452326e28ef1/RR-A3101-01_ESA_Evaluation_Synthesis_Report.pdf', 9, 1, '2025-09-24 10:19:23', '2025-09-26 13:15:08');
INSERT INTO `policy_data` VALUES (8, '美国发布报告，NSF应优先支持机器人领域的科研', 'A Time to Act: Policies to Strengthen the US Robotics Industry', '7月18日，美国信息技术与创新基金会（ITIF）发布了一份报告，强调美国机器人产业亟需采取战略行动以应对全球竞争。报告提出了一系列政策建议，包括为机器人研发提供大量资金，并为投资自动化的公司提供税收激励。报告特别强调，美国必须制定与全球领先国家（如中国和韩国）类似的国家战略，这些国家已经采取了强有力的措施推动机器人技术的发展。报告还建议，美国国家科学基金会（NSF）应优先支持机器人领域的科研，特别是那些具有重要工业应用前景的研究。这些政策被认为对于保持国家竞争力、推动机器人技术在各行业的广泛应用至关重要。', '2025-07-18', 'https://itif.org/publications/2025/07/18/time-to-act-policies-to-strengthen-us-robotics-industry/', 'https://www2.itif.org/2025-us-robotics-policy.pdf', 61, 1, '2025-09-24 10:19:23', '2025-09-24 15:40:36');
INSERT INTO `policy_data` VALUES (9, '欧盟发布战略报告，旨在2030年成为世界生命科学研究中心', 'Choose Europe for Life Sciences：A Strategy to Position the EU as the World\'s Most Attractive Place for Life Sciences by 2030', '7月2日，欧盟委员会发布的《2030年欧盟生命科学战略》旨在将欧洲打造为全球生命科学领域最具吸引力的地区。报告指出，欧盟将通过优化科研与创新生态系统、加强跨领域的协调、推动人工智能和数据的使用等措施，加强该领域的领导地位。文件明确指出，欧盟将通过增加资金支持，如欧盟\"地平线欧洲\"（Horizon Europe）计划，每年提供超过100亿欧元的资金，支持生命科学领域的科研与创新。此外，欧盟计划简化复杂的法规体系，改善市场准入机制，推动创新成果的商业化。为了促进这一战略，委员会将加强与成员国及相关行业的合作，以确保生命科学创新能够快速进入市场并惠及欧盟成员国的公民和企业。', '2025-07-02', 'https://www.eumonitor.eu/9353000/1/j4nvhdfdk3hydzq_j9vvik7m1c3gyxp/vmorni1tkrs3', 'https://research-and-innovation.ec.europa.eu/document/download/411698e8-6062-41af-96e5-af54474d70f5_en', 81, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (10, '美国发布全球计算和国家安全报告，强调技术合作', 'GLOBAL COMPUTE AND NATIONAL SECURITY', '7月，在全球计算与国家安全的研究报告中，重点讨论了美国在推动全球人工智能（AI）技术领导地位方面的战略措施，特别是在科研和科技政策方面的支持。报告建议，美国应通过加强对AI应用的研发资助，支持多种AI实际应用的研究，从药物发现到农业优化等领域，推动AI技术的良性发展。此外，报告强调，美国政府应利用公共研发资金并设定明确的优先级，以促进AI技术的全球应用与合作。美国还应通过国际合作与战略投资工具，扩大其AI项目和应用的全球影响力，特别是在全球南方和印太地区，与伙伴国共同减少对独立AI计算基础设施的需求，进一步巩固其作为全球AI领导者的地位 。', '2025-07-29', 'https://www.cnas.org/publications/reports/global-compute-and-national-security', 'https://s3.us-east-1.amazonaws.com/files.cnas.org/documents/AE-Report-Global-ComputeFINALv2.pdf', 58, 1, '2025-09-24 10:19:23', '2025-09-26 13:13:24');
INSERT INTO `policy_data` VALUES (11, '美国生成性人工智能使用与管理报告', 'Generative AI Use and Management at Federal Agencies', '2025年7月发布的《联邦机构的生成性人工智能使用与管理》报告指出，多个联邦机构正在利用生成性人工智能（AI）推动科学研究和公共健康领域的进步。例如，卫生与公共服务部（HHS）通过生成性AI追踪和管理小儿麻痹病毒疫情，而退伍军人事务部（VA）则应用该技术自动化医疗影像处理，提升研究与诊断能力。此外，报告还提到，联邦机构与科研组织如国家科学基金会（NSF）合作，共同推进AI技术的发展。尽管如此，机构在管理生成性AI时面临诸多挑战，特别是在如何将这些技术与现有政策和研究优先事项对接方面，需要不断更新相关实践。', '2025-07-29', 'https://www.gao.gov/products/gao-25-107653', 'https://www.gao.gov/assets/gao-25-107653.pdf', 2, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (12, '美国NIH发布生物医学数据科学战略计划', 'NIH Strategic Plan  For Data Science', '2025年7月8日，美国国立卫生研究院（NIH）发布了《2025-2030年数据科学战略计划》。该计划重点推动数据科学在生物医学和行为研究中的应用，尤其是通过数据共享、管理以及创新技术（如人工智能）来支持科学发现。计划的核心内容之一是提升NIH管理海量数据集的能力，特别是临床和现实世界数据，这些数据对推动健康研究至关重要。此外，计划还强调通过多种奖学金项目和与大学及私营部门的合作，培养未来的数据科学人才，并加强NIH的数据科学队伍建设。NIH还计划增加研究人员的数据科学培训机会，确保数据驱动的方法能广泛融入生物医学研究。', '2025-07-08', 'https://datascience.nih.gov/nih-strategic-plan-data-science', 'https://datascience.nih.gov/sites/default/files/2025-05/NIH%20Strategic%20Plan%20for%20Data%20Science%202025-2030.pdf?utm_source=strategic-plan&utm_medium=web&utm_campaign=spdsv2&utm_id=spdsv2', 32, 1, '2025-09-24 10:19:23', '2025-09-26 13:14:47');
INSERT INTO `policy_data` VALUES (13, '日本发布科技可视化系统报告，旨在发现潜在的科研热点', '専門家が注目する科学技術（注目科学技術）等の 可視化・分析システム', '2025年6月，日本文部科学省科学技術・学術政策研究所（NISTEP）发布了一份关于科技可视化分析系统的报告。该报告介绍了如何利用专家网络对未来科技进行预测与分析，尤其注重科学技术的变化趋势。报告中的一项核心内容是，通过问卷调查收集专家对未来科技的看法，并将其数据可视化，以帮助发现潜在的科研热点。该系统不仅可以有效识别未来可能的科技变革，还能为科研基金的分配提供数据支持。报告强调，科研领域尤其是生命科学、信息技术和环境科学等领域的未来研究趋势正在得到越来越多的关注。此外，报告还介绍了一种新的分析工具，可以帮助科研人员和政策制定者更高效地进行科学技术前瞻性扫描，预测科研项目的社会经济影响。这一系统的应用，有助于高等教育和科研机构更好地配置资源，并优化科研成果的转化。', '2025-06-01', 'https://nistep.repo.nii.ac.jp/records/2000224', 'https://nistep.repo.nii.ac.jp/record/2000224/files/NISTEP-DP241-FullJ.pdf', 21, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (14, '日本发布强化经济安全产业技术基础行动计划，强调加强科研与技术创新', '経済安全保障に関する産業・技術基盤強化', '2025年5月30日,日本经济产业省于发布《强化经济安全产业技术基础行动计划（再改订版）》，详细探讨了如何在全球复杂多变的经济安全环境中加强日本的科研与技术能力。该计划强调，通过政府与私营部门的紧密合作，可以更有效地推动科研资金的投入与科技人才的培养。特别是在人工智能（AI）、量子技术等前沿领域，日本计划通过建立全球技术平台，整合国内外的科研资源，吸引更多的科技投资与人才。此外，计划还提到，政府将加大对高等教育领域的支持，尤其是通过与企业合作，促进技术的应用与创新。这些措施不仅有助于提升日本在全球技术竞争中的优势，也能确保其在未来全球科技秩序中的战略地位', '2025-05-30', 'https://www.meti.go.jp/press/2025/05/20250530010/20250530010.html', 'https://www.meti.go.jp/policy/economy/economic_security/250530actionplanr2.pdf', 22, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (15, '德国发布报告，探讨世界政治变革时期科学研究与国家安全的平衡', 'Wissenschaft  und Sicherheit in Zeiten weltpolitischer Umbrüche', '5月12日，德国科学理事会发布《科学与安全：世界政治变革时期的挑战》报告。报告指出，在国际政治局势紧张的当下，德国及欧洲科研体系正遭遇前所未有的安全挑战。由于现代科技领域的研究（如生物技术、量子技术、人工智能等）大多具有潜在的双重用途，且部分非民主国家在这些前沿领域也拥有卓越的科研能力，德国科研体系的开放性使其易受外部威胁。为应对挑战，德国需强化科研安全保障，平衡科研自由与安全需求。文件建议建立知识安全的国家平台，为科研机构提供信息支持与风险评估指导；制定科研安全保障的专门导则，要求科研机构及人员定期进行风险自评；并将知识安全与科研安全纳入科研人员的教育与培训体系，以提升其风险意识。此外，文件还提倡设立战略对话机制，以整合科研领域资源，推动创新中心建设，增强德国科研体系的韧性与适应力，确保科研在保障社会安全与推动创新中发挥关键作用。', '2025-05-12', 'https://www.wissenschaftsrat.de/download/2025/2485-25', 'https://www.wissenschaftsrat.de/download/2025/ExStra_2025_Liste_Universitaeten.pdf?__blob=publicationFile&v=0', 15, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (16, '尽管有诉讼挑战特朗普的命令，NIH研究资助仍然被冻结', 'NIH research grants still frozen despite lawsuits challenging Trump order', '《自然》杂志揭露，尽管有诉讼挑战特朗普的命令，美国国立卫生研究院（NIH）的研究资助仍然被冻结。特朗普政府利用程序漏洞阻止NIH进行关键步骤，导致年度470亿美元预算中的大部分无法支出。此举造成资金无限期中断，使科学家们对未来的研究计划面临艰难抉择。法律学者认为，这种绕过正常程序冻结资金的做法可能违法，因为美国宪法赋予国会而非总统或其团队拨款权力。NIH未回应《自然》关于冻结、其合法性或何时解除冻结的询问。', '2025-02-20', 'https://www.nature.com/articles/d41586-025-00540-2', 'https://www.nature.com/articles/d41586-025-00540-2.pdf', 93, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (17, 'NIH动荡引发对其全球资助项目未来的焦虑', 'NIH turmoil sparks anxiety over future of its global grants', '《自然》杂志报道，美国国立卫生研究院（NIH）的动荡引发了全球研究人员对其国际资助项目未来的担忧。NIH是全球最大的生物医学研究资助机构，每年分配约470亿美元资金，支持包括癌症和传染病在内的科学领域。尽管最新的NIH政策变化似乎并未特别威胁国际资助，但一些海外研究人员表示，对机构资助未来的担忧促使他们寻求其他资金来源。特朗普政府为削减政府开支和官僚主义实施的政策导致NIH资金和项目审查冻结。NIH网站上列出了向60多个国家的国际团队提供的811项资助，总价值超过3.4亿美元。受影响最大的国家包括南非、加拿大和英国。政策发展对国际合作和跨学科研究的未来规划\"投下了阴影\"，特别是对国际合作项目。', '2025-02-26', 'https://www.nature.com/articles/d41586-025-00595-1', 'https://www.nature.com/articles/d41586-025-00595-1', 93, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (18, '研究资助：性别平等方面有哪些进展？', 'Financement de la recherche: Quels progrès ont été réalisés en matière d\'égalité des sexes ?', '法国国家科研署（ANR）的最新分析显示，尽管研究领域性别平等有所进展，但不同学科和职业阶段仍存在显著差异。2015至2024年间，女性在泛领域项目申请（AAPG）中的参与度逐渐增加，从2015年的29.3%增至2024年的34.7%。女性在不同科学领域申请项目的比例也有所不同，人文社科领域高达49%，而数学和数字领域仅为17.7%。女性在青年研究者项目（JCJC）中的申请比例为39.4%，且成功率在2024年首次超过男性，达到26%。此外，女性在AAPG委员会成员中的比例也有所增加，从2019年的29%增至2024年的41%。尽管成果积极，但需保持警惕并继续推动性别平等行动。ANR正在开发多样化培训资源，以提高委员会成员和专家的性别意识。', '2025-03-11', 'https://anr.fr/en/latest-news/read/news/financement-de-la-recherche-quelles-avancees-pour-legalite-de-genre/', 'https://anr.fr/fileadmin/documents/2025/ANR-Rapport-femmes-hommes-science-AAPG-2015-2024.pdf', 37, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (19, 'NIH将终止数百项活跃的研究资助', 'NIH to terminate hundreds of active research grants', '美国国立卫生研究院（NIH）开始大规模终止资助活跃科研项目的研究经费，这些项目因不再符合\"机构优先事项\"而被取消。涉及LGBT+健康、性别认同、生物医学劳动力中的多样性、平等和包容性（DEI）以及环境正义的研究可能被终止。至少16封终止信已经发出，还有数百封即将发出。这一行动发生在特朗普总统任期的第二个月，他上任首日就发布了行政命令，旨在\"恢复美国人民的言论自由\"和\"保护女性免受性别意识形态极端主义的侵害\"，禁止联邦资金分配给\"促进或以其他方式灌输性别意识形态\"的项目。', '2025-03-06', 'https://www.nature.com/articles/d41586-025-00703-1', 'https://www.nature.com/articles/d41586-025-00703-1.pdf', 93, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (20, 'IBM 利用 NVIDIA AI 数据平台技术加速大规模人工智能发展', 'IBM Taps NVIDIA AI Data Platform Technologies to Accelerate AI at Scale', 'IBM宣布与NVIDIA合作，推出基于NVIDIA AI数据平台的新集成，旨在帮助企业更有效地利用数据构建、扩展和管理生成性AI工作负载和代理性AI应用。IBM计划推出针对其混合云基础设施IBM Fusion的内容感知存储能力，扩展watsonx集成，并引入新的IBM咨询服务以推动企业AI创新。IBM报告指出，77%的高管认为生成性AI已准备好进入市场，较2023年的36%有所上升。IBM与NVIDIA的合作将提供混合AI解决方案，支持数据管理、性能、安全性和治理。IBM的新内容感知存储能力将嵌入IBM Fusion的下一次更新中，计划于今年第二季度发布。IBM还计划将watsonx与NVIDIA NIM集成，提供跨多个云环境的领先AI模型访问。IBM Cloud扩展了其NVIDIA加速计算产品组合，宣布在IBM Cloud上提供NVIDIA H200实例。IBM Consulting推出AI集成服务，帮助客户使用NVIDIA Blueprints转型和治理端到端业务流程。IBM Consulting还帮助客户在混合云环境中构建、现代化和管理计算密集型AI工作负载。', '2025-03-18', 'https://newsroom.ibm.com/2025-03-18-ibm-taps-nvidia-ai-data-platform-technologies-to-accelerate-ai-at-scale', 'https://newsroom.ibm.com/2025-03-18-ibm-taps-nvidia-ai-data-platform-technologies-to-accelerate-ai-at-scale?asPDF=1', 91, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (21, '法国启动\"选择法国进行科学\"平台以吸引国际研究人员', 'Lancement de la plateforme « Choose France for Science »', '4月18日，法国宣布启动\"选择法国进行科学\"平台，旨在吸引国际研究人员来法国继续他们的研究工作。该平台将围绕健康研究、气候与生物多样性、数字与人工智能、空间研究、农业与可持续食品、低碳能源、数字组件与基础设施等主题，收录大学、学校和研究机构的接待项目。法国政府将通过\"法国2030\"计划提供高达项目总额50%的额外资金支持。法国国家研究署将负责平台的运营，并支持法国在全球学术自由和研究独立性方面的立场。', '2025-04-18', 'https://anr.fr/en/call-for-proposals-details/call/a7a01c8a9ee8dd5d94bc1629b51fe5b4/', 'https://anr.fr/fileadmin/documents/2025/CP-Choose-France-For-Science-avril2025.pdf', 37, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (22, '日本科学技术与创新委员会发布第六个STI基本计划', '6th STI Basic Plan Main document(PDF:1327KB)', '报告分析了全球面临的挑战，强调科学、技术和创新政策在应对这些挑战中的关键作用。报告指出，20世纪遗留的问题，如人口增长、城市化和GDP增长导致的环境问题，正加剧全球危机。报告提出，日本需通过第六个科学技术和创新基本计划，推动国内改革和科技投资，以增强竞争力并解决全球问题。报告还介绍了\"社会5.0\"概念，旨在通过整合网络和物理空间，实现经济进步与社会问题的平衡解决，并强调国际合作的重要性。', '2025-02-20', 'https://www8.cao.go.jp/cstp/english/index.html', 'https://www8.cao.go.jp/cstp/english/sti_basic_plan.pdf', 20, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (23, '加拿大IT政策手册', 'An IT Policy Playbook for Canada', '4月，美国信息技术与创新基金会发布《加拿大IT政策手册》。手册强调加拿大必须通过技术竞争，提出了加拿大在人工智能、金融科技、网络安全、隐私与数据治理、数字政府、数字基础设施、在线安全、在线流媒体、数字竞争和知识产权等方面的政策建议。', '2025-04-01', 'https://itif.org/publications/2025/04/16/an-it-policy-playbook-for-canada/', 'https://www2.itif.org/2025-canadian-it-playbook.pdf', 61, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (24, '量子时代及其对民事司法系统的影响', 'The Quantum Age and Its Impacts on the Civil Justice System', '4月28日，美国兰德公司发布研究报告《量子时代及其对民事司法系统的影响》。报告指出量子计算技术可能对民事司法系统、法律行业及依赖民事司法系统的行业（如保险公司）产生重大影响。报告通过综合审查相关法律和监管框架，并访谈了包括律师、法官、法庭技术专家和执法专家在内的利益相关者，探讨了量子计算对数据安全、数据隐私和责任认定的潜在影响。', '2025-04-28', 'https://www.rand.org/pubs/research_reports/RRA1020-1.html#:~:text=In%20this%20report%2C%20the%20authors%20investigate%20the%20future,implications%20for%20cryptography%2C%20liability%20and%20insurance%2C%20and%20privacy.', 'https://www.rand.org/content/dam/rand/pubs/research_reports/RRA1000/RRA1020-1/RAND_RRA1020-1.pdf', 55, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (25, '通往人工通用智能的多条路径', 'Charting Multiple Courses to Artificial General Intelligence', '2025年4月，美国兰德公司发布研究报告《Charting Multiple Courses to Artificial General Intelligence》，探讨了大型语言模型（LLMs）发展至人工通用智能（AGI）的可能性及其局限性。报告指出，尽管LLMs在多个基准测试中表现越来越好，但存在根本性限制，可能需要其他互补技术才能继续向AGI发展。报告建议美国政策制定者避免过度优化特定可能的未来（例如，LLMs的超规模发展），同时在政策中考虑AGI在超规模范式中可能的近期出现，并支持多种可能的未来。', '2025-04-01', 'https://www.rand.org/content/dam/rand/pubs/perspectives/PEA3600/PEA3691-1/RAND_PEA3691-1.pdf', NULL, 55, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (26, '欧洲创新理事会2025年影响报告', 'THE EUROPEAN INNOVATION COUNCIL IMPACT REPORT 2025', '2025年3月，欧洲创新理事会发布影响报告，强调其在支持高风险和颠覆性创新方面的关键作用，促进了超过1350项独特的创新，支持了30多个国家的700多家初创企业和中小企业，吸引了超过26亿欧元的额外投资。报告还提出了扩大EIC的计划，以增强欧洲在关键技术领域的竞争力和战略自主权。', '2025-03-31', 'https://eic.ec.europa.eu/news/eic-impact-report-2025-eic-track-leading-deep-tech-investor-mobilising-eu26-billion-additional-2025-04-03_en#:~:text=Celebrating%20its%20fourth%20anniversary%20at%20the%20annual%20EIC,investor%20of%20choice%20for%20European%20deep%20tech%20entrepreneurs.', 'https://eic.ec.europa.eu/document/download/7b947b36-66cb-4471-a2d0-158d5ae6770f_en?filename=EIC-Impact-Report-2025.pdf', 41, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (27, '在深刻不确定性下进行决策：专家和政策分析在转型世界中的作用', 'Decision Making under Deep Uncertainty and the Great Acceleration: The Role of Experts and Policy Analysis in a World in Transition', '4月，RAND公司发布报告探讨了在快速变化的世界中，如何利用基于科学和证据的信息指导社会做出价值导向的决策。报告强调，在深刻不确定性下进行决策（DMDU）的方法，重视模型多元性、学习和适应性强的解决方案，并在分析与审议的参与过程中共同产生。DMDU旨在修复政策专家、决策者和公众之间破裂的对话，帮助多方行动者在复杂和恶劣问题面前，平衡大胆行动和谨慎行事。', '2025-04-01', 'https://www.rand.org/pubs/perspectives/PEA3789-1.html', 'https://www.rand.org/content/dam/rand/pubs/perspectives/PEA3700/PEA3789-1/RAND_PEA3789-1.pdf', 55, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (28, 'BHP基金会教育公平项目总结评估报告', 'The BHP Foundation\'s Education Equity Program: Summative Evaluation Report', 'RAND公司发布了对BHP基金会教育公平项目的总结评估报告。报告基于对资助合作伙伴的内部项目进度报告、绩效指标和独立项目评估报告的审查；与合作伙伴代表及项目领导的访谈；以及对每个合作伙伴工作的特定领域的案例研究。报告发现，合作伙伴在实施最初提出的活动方面取得了显著成功，但其活动的影响程度难以量化。合作伙伴在证据创建、策展和传播方面取得了成功，特别是在产生全球公共产品、发布新知识和工具方面。然而，对于这些努力对学习者成果或从业者实践的影响，项目错过了收集更严格数据的机会。报告还提出了针对BHP基金会或其他捐助者在努力改善教育系统时的建议。', '2025-04-07', 'https://www.rand.org/pubs/research_reports/RRA239-11.html#:~:text=This%20report%20presents%20summative%20findings%20from%20RAND%E2%80%99s%20six-year,evaluation%20of%20the%20BHP%20Foundation%E2%80%99s%20Education%20Equity%20program.', 'https://www.rand.org/content/dam/rand/pubs/research_reports/RRA200/RRA239-11/RAND_RRA239-11.pdf', 55, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (29, '欧盟对美国科技公司的监管行动实际上是关税系统', 'EU Regulatory Actions Against US Tech Companies Are a De Facto Tariff System', '4月，美国信息技术与创新基金会发布报告指出，欧盟以促进竞争和保护消费者为名，通过立法和监管行动针对美国科技公司，实际上这些行动起到了保护主义贸易壁垒和收入生成机制的作用。欧盟通过GDPR、DMA、DSA和AI Act等政策，特别针对美国科技行业施加监管负担。这些政策设计上不成比例地针对美国科技行业的领先公司，罚款收入几乎占欧盟关税收入基础的五分之一，具有明显的保护主义效果，通过监管手段保护本土产业，类似于传统关税。', '2025-04-01', 'https://itif.org/publications/2025/04/28/de-facto-eu-tariff-system/', 'https://www2.itif.org/2025-de-facto-eu-tariffs.pdf', 37, 0, '2025-09-24 10:19:23', '2025-09-24 10:19:23');
INSERT INTO `policy_data` VALUES (30, '2027财年政府研究和发展预算优先事项和跨领域行动', 'Fiscal Year (FY) 2027 Administration Research and Development Budget Priorities and Cross-Cutting Actions', '该文件概述了2027财年美国政府研发预算优先事项和跨领域行动，旨在确保美国在关键和新兴技术领域的全球领导地位。研发预算优先事项包括：1) 确保在人工智能、量子信息科学、半导体、先进通信网络、未来计算技术和先进制造等领域的领导地位；2) 推动能源主导地位，包括核能、化石燃料和关键矿产研发；3) 加强国家安全，重点发展军事能力如高超音速武器和网络安全；4) 增强健康和生物技术，优先研究慢性病和生物安全；5) 确保空间主导地位，支持月球和火星任务。文件还提出了五项跨领域行动：实施‘金标准科学’、建设未来科技人才队伍、扩展世界级研究基础设施、振兴科技生态系统、聚焦高价值研究。这些行动旨在通过政府、学术界和产业合作，加速创新科技，驱动经济增长，提升美国人民生活质量和国家安全。该文件强调联邦机构需在2027财年预算提案中优先考虑这些领域，并加强多机构合作，以应对全球挑战和维持美国创新领导力。', '2025-09-23', 'https://www.whitehouse.gov/ostp', 'https://www.whitehouse.gov/wp-content/uploads/2025/09/M-25-34-NSTM-2-Fiscal-Year-FY-2027-Administration-Research-and-Development-Budget-Priorities-and-Cross-Cutting-Actions.pdf', 5, 10, '2025-09-26 13:31:17', '2025-10-09 12:44:47');
INSERT INTO `policy_data` VALUES (31, '2025年数字化和创新用于韧性海洋生态系统、企业和社区以加强欧盟蓝色经济竞争力', '2025 Digitalisation and Innovation for Resilient Marine Ecosystems, Businesses, and Communities to Strengthen the EU Blue Economy’s Competitiveness', '本文件是可持续蓝色经济伙伴关系（SBEP）2025年第三次联合跨国共同资助的研发项目招标书，旨在通过数字化和创新增强欧盟蓝色经济的竞争力。SBEP成立于2022年，隶属于地平线欧洲计划的集群6，涉及30个国家，38个参与资助组织共同出资。招标聚焦五个优先领域：1）海洋数字孪生在子海盆尺度的发展与应用；2）蓝色经济部门的转型及海洋多用途基础设施的发展；3）区域尺度气候智能规划与海洋使用管理；4）蓝色生物资源，包括可持续渔业、水产养殖和新生物基产品；5）韧性沿海社区和企业。项目需体现影响驱动，遵循变革理论，强调多利益相关方参与，包括四螺旋合作，并促进海洋素养和公民参与。地理覆盖范围包括欧盟及邻近水域的最少两个海盆。项目需符合欧盟分类法，确保环境和社会保障，贡献于联合国海洋科学可持续发展十年目标，并与欧盟政策协同。资助国家包括比利时、巴西、保加利亚等，总预算由各PFOs提供。申请流程包括预提案和完整提案两个阶段，分别于2025年11月17日和2026年6月17日截止。该招标鼓励跨学科合作，推动可持续海洋经济发展。', '2025-09-15', 'https://anr.fr', 'https://anr.fr/fileadmin/aap/2026/aap-sbep-2026.pdf', 37, 2, '2025-09-26 13:31:17', '2025-09-26 13:51:21');
INSERT INTO `policy_data` VALUES (32, '英国交通部科学、创新和技术计划2025', 'DfT science, innovation and technology plan 2025', '该文件是英国交通部2025年科学、创新和技术计划，概述了交通部如何利用科学、创新和技术来实现交通系统目标。计划重点包括促进经济增长、改善人民生活、确保交通安全可靠，并支持净零排放。关键领域包括数据和数字技术、未来交通系统、可持续材料和能源。该计划强调跨部门合作，投资研发，并发展人才以推动创新。该计划确定了支持技术从识别到试点和广泛采用的策 略，并列出了交通部将重点支持的10项技术。该计划还包括治理结构，如首席科学顾问角色和创新委员会，以确保有效实施。该文件强调证据基于决策的重要性，并概述了如何通过合作伙伴关系和资金机制加速创新。该计划与英国整体创新战略一致，旨在使英国成为交通创新的全球领导者。', '2025-09-12', 'https://www.gov.uk/government/publications/dft-science-innovation-and-technology-plan-2025', 'https://assets.publishing.service.gov.uk/media/68c3de7b3519dec072c87640/dft-science-innovation-technology-plan.pdf', 9, 2, '2025-09-26 13:31:17', '2025-09-26 13:47:10');
INSERT INTO `policy_data` VALUES (33, '知识产权局2025至2026年公司计划', 'Intellectual Property Office Corporate Plan 2025 to 2026', '该文件是英国知识产权局2025至2026年公司计划，概述了局在创新和创造性英国知识产权战略第二年的主要活动和重点。该计划包括加强知识产权系统，支持经济增长，促进创新，并确保知识产权制度适应数字时代。该计划重点包括改善服务交付、国际合作和人才发展。该文件强调知识产权在促进经济和创新中的作用，并概述了局如何支持英国成为创造性和创新英国。该计划包括具体目标，如简化申请过程、增强执法，并推广知识产权教育。该文件还讨论了局的财务计划和风险管理，以确保有效运营。该计划与英国政府更广泛的创新战略一致，旨在使英国成为全球知识产权领导者。', '2025-09-17', 'https://www.gov.uk/government/publications/intellectual-property-office-corporate-plan-2025-to-2026', 'https://assets.publishing.service.gov.uk/media/68cac6692fe4b313286c9ff7/IPO_Corporate_Plan_2025-2026.pdf', 11, 6, '2025-09-26 13:31:17', '2025-09-26 13:58:21');
INSERT INTO `policy_data` VALUES (34, '投资日本，投资关西 - 创新', '\"INVEST JAPAN, INVEST KANSAI\" -For Innovation', '该文件介绍日本关西地区作为投资目的地的优势，重点在创新领域。关西拥有强大的科技生态系统，包括大学、研究机构和公司，专注于人工智能、生物技术和绿色技术。文件突出了关西在创新方面的机会，包括政府支持、基础设施和成功案例，旨在吸引国际投资。该文件讨论了关西如何成为创新中心，强调其在 Expo 2025中的角色，并提供投资支持信息。该文件包括关西地区的地图、关键行业和投资激励措施。该计划与日本整体经济战略一致，旨在通过创新推动增长。该文件强调关西在全球供应链中的作用，并鼓励外资参与创新项目。', '2025-09-05', 'https://www.kansai.meti.go.jp/3-1toukou/invest_in_kansai/e_innovation_kansai.html', 'https://www.kansai.meti.go.jp/3-1toukou/_INVEST_support_eng/2025invest_eng/2025_english_innovation.pdf', 22, 1, '2025-09-26 13:31:17', '2025-09-26 13:49:38');
INSERT INTO `policy_data` VALUES (35, '欧洲研究和创新战略报告', 'A EUROPEAN STRATEGY ON RESEARCH AND TECHNOLOGY INFRASTRUCTURE', '该文件是欧盟委员会发布的欧洲研究和技术基础设施战略报告，旨在加强欧洲的创新和研究能力。该战略强调开发欧洲兴趣的技术基础设施，与研究基础设施的ESFRI路线图协同。该文件讨论了关闭欧洲与全球其他地区创新差距的关键因素，包括研究和创新基础设施。该战略旨在增加欧洲竞争力，通过加强其在科学、技术和创新中的全球领导地位。该文件包括政策建议，以支持高影响技术的发展和伦理治理。该报告强调跨国合作的重要性，并提出标准以识别欧洲兴趣的技术基础设施。该战略与欧盟的更广泛目标一致，包括绿色转型和数字主权。', '2025-09-15', 'https://eur-lex.europa.eu', 'https://research-and-innovation.ec.europa.eu/document/download/009f0f91-74d3-4b94-9d79-55668cfd5a78_en?filename=com_2025_497_1_en_act.pdf', 81, 2, '2025-09-26 13:31:17', '2025-09-26 13:45:23');
INSERT INTO `policy_data` VALUES (36, '英国数字和技术部门计划', 'Industrial Strategy: Digital and Technologies Sector Plan', '该文件是英国工业战略的数字和技术部门计划，旨在提升英国数字和技术行业的竞争力。该计划重点包括支持英国企业扩展，发展技术驱动企业，并到2035年使英国成为科技前三国家。该文件讨论了利用数字技术驱动增长，投资研发，并促进创新生态系统。该计划包括具体行动，如技能发展、监管改革和国际合作。该文件强调数字和技术在经济中的作用，并概述了政府如何支持该部门。该计划与英国整体工业战略一致，旨在使英国成为数字创新的全球领导者。', '2025-09-10', 'https://www.gov.uk/government/publications/industrial-strategy-digital-and-technologies-sector-plan', 'https://assets.publishing.service.gov.uk/media/685862e5b328f1ba50f3cea4/industrial_strategy_digital_and_technologies_sector_plan.pdf', 9, 1, '2025-09-26 13:31:17', '2025-09-26 13:47:22');
INSERT INTO `policy_data` VALUES (37, '先进制造部门计划', 'Advanced Manufacturing Sector Plan', '该文件是英国先进制造部门计划，旨在增强制造行业的韧性和竞争力。该计划重点包括支持供应链弹性，投资创新，并促进可持续制造。该文件讨论了政府如何支持电池供应链，并计划在2025年秋季发布战略提案。该计划包括具体行动，如资金支持、技能培训和国际伙伴关系。该文件强调先进制造对经济和国家安全的重要性。该计划与英国工业战略一致，旨在使英国成为先进制造的全球领导者。', '2025-09-08', 'https://www.gov.uk/government/publications/advanced-manufacturing-sector-plan', 'https://assets.publishing.service.gov.uk/media/68920a3366bdd4490c61098f/industrial_strategy_advanced_manufacturing_sector_plan_accessible.pdf', 9, 1, '2025-09-26 13:31:17', '2025-09-26 13:47:34');
INSERT INTO `policy_data` VALUES (38, '生命科学部门计划', 'Life Sciences Sector Plan', '该文件是英国生命科学部门计划，旨在推动生命科学行业的增长和创新。该计划重点包括利用关键技术，推动增长，并支持净零过渡。该文件讨论了科学和技术框架，概述了利用关键技术的整体方法。该计划包括具体行动，如研究投资、监管支持和国际合作。该文件强调生命科学在健康和经济中的作用。该计划与英国工业战略一致，旨在使英国成为生命科学领导者。', '2025-09-06', 'https://www.gov.uk/government/publications/life-sciences-sector-plan', 'https://assets.publishing.service.gov.uk/media/688c90a8e8ba9507fc1b090c/Life_Sciences_Sector_Plan.pdf', 9, 0, '2025-09-26 13:31:17', '2025-09-26 13:31:17');
INSERT INTO `policy_data` VALUES (39, '全球启动校园计划2025', 'Global Startup Campus Initiative Pilot Activities Program', '该文件是日本内阁府全球启动校园计划2025，旨在培养创新人才，构建强劲的创新生态系统。该计划聚焦于生物和制药技术加速器，邀请研究人员提出项目。该文件讨论了计划目标，包括加速创业和创新，支持下一代行业领导者。该计划包括具体行动，如奖学金、导师指导和网络机会。该文件强调国际合作的重要性，并概述了申请过程。该计划与日本综合科学技术创新战略一致，旨在提升日本在全球创新中的地位。', '2025-09-03', 'https://www8.cao.go.jp/cstp', 'https://www8.cao.go.jp/cstp/campus/fellowship.pdf', 20, 1, '2025-09-26 13:31:17', '2025-09-26 13:59:44');
INSERT INTO `policy_data` VALUES (40, '2025年全球航空可持续性展望', 'Global Aviation Sustainability Outlook 2025', '该文件是世界经济论坛2025年全球航空可持续性展望，检查航空部门在2025年的状态，并更新国家减碳行动计划。该文件讨论了可持续航空燃料、可再生能源和效率改进。该报告强调国家行动计划的重要性，并概述了实现净零排放的战略。该文件与全球可持续性目标一致，旨在推动航空行业转型。', '2025-09-04', 'https://www.weforum.org', 'https://esg-library.mgimo.ru/upload/iblock/859/ms4zqvn04ozx3g1x0nvfg90q0qnra2jc/WEF_Global_Aviation_Sustainability_Outlook_2025.pdf', 85, 3, '2025-09-26 13:31:17', '2025-09-26 13:57:56');
INSERT INTO `policy_data` VALUES (41, '政府绩效管理：实施GAO的建议有助于OMB解决跨领域挑战', 'Government Performance Management: Implementing GAO\'s Recommendations Would Help OMB Address Crosscutting Challenges', '政府绩效和结果现代化法2010年旨在改善联邦政府绩效，要求管理和预算办公室（OMB）与机构协调4年目标。自2011年以来，GAO提出了114项建议，大多数取得了进展，但18项仍开放，主要涉及联邦程序清单。本报告讨论了GAO对2022-2025年跨机构优先目标的工作以及过去建议的进展，强调OMB需要实施剩余建议以提高效率和有效性。', '2025-09-30', 'https://www.gao.gov/products/gao-25-108008', 'https://www.gao.gov/assets/gao-25-108008.pdf', 2, 2, '2025-10-08 09:41:28', '2025-10-09 12:43:52');
INSERT INTO `policy_data` VALUES (207, '如果美国从欧洲撤退，北约盟国可能如何回应？', 'How Might NATO Allies Respond if the United States Retrenches from Europe?', '本报告探讨了如果美国从欧洲撤退，北约盟国可能如何回应。第二届特朗普政府计划进一步调整对欧政策，包括撤出部分军事力量，但尚未确定总体战略。报告分析了三种大战略（全球首要、优先亚洲、优先西半球）对北约承诺、欧洲军事态势、经济关系及对俄政策的影响。基于国际关系文献和冷战时期研究，评估这些政策可能如何影响欧洲盟国的对美结盟、国防开支及彼此安全合作。主要发现包括：高关税可能拖累盟国经济并限制国防支出；快速撤军或刺激盟国增加开支与合作，但风险能力缺口；使用承诺奖励惩罚个别盟国可能导致国家而非集体防御导向；若美俄缓和不优先乌克兰和平，部分盟国或减少情报共享。建议避免针对个别盟国调整承诺，推动整体北约变化；用谈判而非关税减少贸易逆差；以欧洲安全让步为美俄缓和条件。', '2025-10-08', 'https://www.rand.org/pubs/research_reports/RRA2807-2.html', 'https://www.rand.org/content/dam/rand/pubs/research_reports/RRA2800/RRA2807-2/RAND_RRA2807-2.pdf', 55, 0, '2025-10-10 11:06:26', '2025-10-10 11:06:26');
INSERT INTO `policy_data` VALUES (208, '地方创新伙伴关系基金指导', 'Local Innovation Partnerships Fund guidance', '本指导文件概述了地方创新伙伴关系基金的框架、原则和流程。该基金是英国研究与创新署（UKRI）领导的新计划，将投资高达5亿英镑，用于发展并扩展英国各地高潜力创新集群。该计划旨在支持创新生态系统的增长，促进地方创新伙伴关系。通过该基金, UKRI将推动研究、商业和地方机构的合作，以提升英国的创新能力。该基金强调区域经济增长和高潜力创新集群的规模化，支持公民领导机构、企业和大学之间的合作。该指导强调基金的操作原则，包括申请过程、评估标准和资金分配方式，以确保投资的有效性和透明度。', '2025-10-03', 'https://www.ukri.org/publications/local-innovation-partnerships-fund-guidance/', 'https://www.ukri.org/wp-content/uploads/2025/10/UKRI-031025-LIPF-Further-Guidance-Document-FINAL-251003.pdf', 33, 0, '2025-10-10 11:06:26', '2025-10-10 11:06:26');
INSERT INTO `policy_data` VALUES (209, '2026年预算项目介绍', 'Présentation du projet de budget pour 2026', '该文件介绍了法国2026年预算项目，旨在平衡资助战略优先事项、保护社会模式并恢复预算空间。报告强调了社会保障赤字的增加，并提出控制支出和投资于关键领域如生态转型、数码革命和国防的措施。该策略确保财政可持续性，同时支持经济增长、投资和改革，以符合欧盟规则并提升竞争力。报告还讨论了私营融资动员和投资优先级，以促进国家基金流向和机构投资方向。', '2025-10-14', 'https://www.economie.gouv.fr/actualites/presentation-du-projet-de-budget-pour-2026', 'https://www.economie.gouv.fr/files/files/directions_services/actualites/PLF2026.pdf', 18, 0, '2025-10-21 14:14:27', '2025-10-21 14:14:27');
INSERT INTO `policy_data` VALUES (210, '2025年单一市场和竞争力年度报告', '2025 Annual Single Market and Competitiveness Report', '该报告评估了欧盟单一市场和竞争力的状况，强调技能短缺、投资策略和生产性投资的重要性。报告讨论了欧洲竞争力的未来，强调战略投资以增强增长和创新。报告分析了投资趋势、资本形成和银行在企业投资中的分配，提供政策推荐以改善竞争力、技能发展和资本市场参与，支持国家基金和机构未来投资方向。', '2025-10-10', 'https://single-market-economy.ec.europa.eu/document/download/e566634a-29cf-4adf-a98d-1e708c873af8_en', 'https://single-market-economy.ec.europa.eu/document/download/e566634a-29cf-4adf-a98d-1e708c873af8_en?filename=COM_2025_26_F1_COMMUNICATION_FROM_COMMISSION_TO_INST_EN_V10_P1_3877708.PDF', 81, 0, '2025-10-21 14:14:27', '2025-10-21 14:14:27');
INSERT INTO `policy_data` VALUES (211, '高科技策略2025进展报告', 'Fortschrittsbericht zur Hightech-Strategie 2025', '该报告评估了德国高科技策略2025的实施进展，聚焦于人工智能发展、创新转移和联邦跳跃创新代理的支持。报告突出了政府对当前挑战的响应，包括可持续性、气候保护、人工智能应用和癌症斗争的使命。报告基于客观数据系统分析科学技术活动，提供洞见以指导战略投资、国家基金流向和机构未来投资方向，促进长期发展意图。', '2025-10-05', 'https://www.bmbf.de/SharedDocs/Publikationen/de/bmbf/1/31522_Fortschrittsbericht_zur_Hightech_Strategie_2025.html', 'https://bmbf.de/SharedDocs/Publikationen/de/bmbf/1/31522_Fortschrittsbericht_zur_Hightech_Strategie_2025.pdf', 13, 0, '2025-10-21 14:14:27', '2025-10-21 14:14:27');
INSERT INTO `policy_data` VALUES (212, '2025财年研究资助临时融资策略', 'Fiscal Year 2025 Interim Funding Strategy for Research Grants', '该策略概述了美国国立心理健康研究院2025财年研究资助的临时融资方法，包括竞争和非竞争资助的通胀调整。报告强调资助影响分数高达10百分位的应用，并为早期阶段调查员扩展到25百分位。策略将在2025财年拨款颁布后更新，以确保资助分配支持心理健康研究的优先事项，促进国家基金流向和机构投资方向。', '2025-10-01', 'https://www.nimh.nih.gov/funding/funding-strategy-for-research-grants', 'https://www.nimh.nih.gov/sites/default/files/documents/funding/2025_interim_funding_strategy.pdf', 32, 0, '2025-10-21 14:14:27', '2025-10-21 14:14:27');
INSERT INTO `policy_data` VALUES (213, '2025年可持续融资全球展望', 'Global Outlook on Financing for Sustainable Development 2025', '该报告全面审查了2015年亚的斯亚贝巴行动议程，提供十年进展和挫折的评估，涵盖国内公共资源、私营融资、国际发展合作、贸易、科技、债务和系统性问题。报告为2022年发展融资国际会议做准备，强调更新全球融资框架以支持可持续发展目标和巴黎协定，促进国家基金策略和机构未来投资方向。', '2025-10-15', 'https://www.oecd.org/en/publications/global-outlook-on-financing-for-sustainable-development-2025_753d5368-en.html', 'https://www.oecd.org/content/dam/oecd/en/publications/reports/2025/01/global-outlook-on-financing-for-sustainable-development-2025_753d5368/7d8f7d4a-en.pdf', 83, 0, '2025-10-21 14:14:27', '2025-10-21 14:14:27');
INSERT INTO `policy_data` VALUES (214, '2025年收敛报告', 'Convergence Report 2025', '该报告审查了保加利亚的收敛进展，聚焦公共投资规划和预算改革的实施挑战。报告建议改善投资决策与长期战略目标的 alignment、垂直整合以及资产登记的使用以指导预算分配。报告强调凝聚政策资金的作用，以支持改革、投资和国家基金策略，促进欧盟成员国的宏观经济稳定和未来投资方向。', '2025-10-20', 'https://economy-finance.ec.europa.eu/document/download/5ebf870c-1871-4359-a076-25b4dd29ff26_en', 'https://economy-finance.ec.europa.eu/document/download/5ebf870c-1871-4359-a076-25b4dd29ff26_en?filename=ip320_en.pdf', 81, 0, '2025-10-21 14:14:27', '2025-10-21 14:14:27');
INSERT INTO `policy_data` VALUES (215, '2025年国防工业策略', 'THE UK’S MODERN INDUSTRIAL STRATEGY DEFENCE INDUSTRIAL STRATEGY', '该报告概述了英国国防工业策略，旨在到2025年设定投资优先级和组合。报告强调创建持久投资组合、国家军备主任的作用以及确保资金交付的计划。报告讨论与地区增长同步、支持中小企业访问政府资金，并提出战略行动以增强国防投资、国家基金流向和机构未来方向。', '2025-10-03', 'https://assets.publishing.service.gov.uk/media/68bea3fc223d92d088f01d69/Defence_Industrial_Strategy_2025_-_Making_Defence_an_Engine_for_Growth.pdf', 'https://assets.publishing.service.gov.uk/media/68bea3fc223d92d088f01d69/Defence_Industrial_Strategy_2025_-_Making_Defence_an_Engine_for_Growth.pdf', 9, 0, '2025-10-21 14:14:27', '2025-10-21 14:14:27');

-- ----------------------------
-- Table structure for policy_og
-- ----------------------------
DROP TABLE IF EXISTS `policy_og`;
CREATE TABLE `policy_og`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `org_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `sample_url` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_org`(`org_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of policy_og
-- ----------------------------
INSERT INTO `policy_og` VALUES (1, '美国国家科学技术委员会', NULL, '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (2, '美国政府问责局', 'https://www.gao.gov', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (3, '美国国会', 'https://www.congress.gov', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (4, '美国总统科技顾问委员会', NULL, '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (5, '美国白宫科技政策办公室', 'https://www.whitehouse.gov/ostp/', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (6, '美国国家情报委员会', 'https://www.dni.gov/', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (7, '美国能源部（DOE）', 'https://www.energy.gov', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (8, '美国白宫管理和预算办公室（OMB）', 'https://www.whitehouse.gov/omb/', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (9, '英国政府官网', 'https://www.gov.uk', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (10, '英国商业、能源和工业战略部', 'https://www.gov.uk/government/organisations/department-for-business-energy-and-industrial-strategy', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (11, '英国知识产权局', 'https://www.gov.uk/government/organisations/intellectual-property-office', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (12, '英国国家网络安全中心', 'https://www.ncsc.gov.uk', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (13, '德国联邦教育与研究部', 'https://www.bmbf.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (14, '德国联邦与州科学联席会', 'https://www.gwk-bonn.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (15, '德国科学理事会', 'https://www.wissenschaftsrat.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (16, '法国总统府', 'https://www.elysee.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (17, '法国高等教育、研究与创新部', 'https://www.enseignementsup-recherche.gouv.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (18, '法国经济、金融与重振部', 'https://www.economie.gouv.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (19, '日本内阁府', 'https://www.cao.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (20, '日本综合科学技术创新会议', 'http://www8.cao.go.jp/cstp/', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (21, '日本文部科学省', 'https://www.mext.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (22, '日本经济产业省', 'https://www.meti.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (23, '日本农林水产省', 'https://www.maff.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (24, '韩国总统官网', 'https://www.president.go.kr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (25, '韩国科学技术信息通信部', 'https://www.msit.go.kr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (26, '俄罗斯克里姆林宫官网', 'http://en.kremlin.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (27, '俄罗斯联邦政府', 'http://government.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (28, '俄罗斯联邦科学与高等教育部', 'https://minobrnauki.gov.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (29, '俄罗斯联邦安全委员会', 'http://www.scrf.gov.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (30, '俄罗斯国家杜马科学与高等教育委员会', 'http://duma.gov.ru/zh', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (31, '美国国家科学基金会（NSF）', 'https://www.nsf.gov', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (32, '美国国立卫生研究院（NIH）', 'https://www.nih.gov', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (33, '英国研究与创新署', 'https://www.ukri.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (34, '德国研究联合会', 'https://www.dfg.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (35, '德国洪堡基金会', 'https://www.humboldt-foundation.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (36, '德国突破式创新机构（SPRIND）', 'https://www.sprind.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (37, '法国国家科研署', 'https://www.anr.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (38, '法国公共投资银行', 'https://www.bpifrance.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (39, '瑞士国家科学基金会', 'https://www.snf.ch', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (40, '欧洲研究理事会', 'https://erc.europa.eu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (41, '欧洲创新理事会', 'https://eic.ec.europa.eu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (42, '澳大利亚研究理事会', 'https://www.arc.gov.au', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (43, '加拿大自然科学与工程研究理事会', 'https://www.nserc-crsng.gc.ca', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (44, '加拿大卫生研究院', 'https://www.cihr-irsc.gc.ca', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (45, '加拿大社会科学和人文科学研究理事会', 'https://www.sshrc-crsh.gc.ca', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (46, '日本学术振兴会（JSPS）', 'https://www.jsps.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (47, '日本科学技术振兴机构（JST）', 'https://www.jst.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (48, '韩国研究基金会', 'https://www.nrf.re.kr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (49, '俄罗斯科学基金会', 'https://rscf.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (50, '俄罗斯先期研究基金会', 'https://fpi.gov.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (51, '美国国家科学院', 'https://www.nasonline.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (52, '美国国家工程院', 'https://www.nae.edu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (53, '美国国家医学院', 'https://nam.edu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (54, '美国人文和科学院', 'https://www.amacad.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (55, '美国兰德公司', 'https://www.rand.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (56, '博思艾伦咨询公司 (Booz Allen Hamilton)', 'https://www.boozallen.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (57, '美国布鲁金斯学会', 'https://www.brookings.edu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (58, '美国新美国安全中心', 'https://www.cnas.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (59, '美国战略与国际问题研究中心', 'https://www.csis.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (60, '美国大西洋理事会', 'https://www.atlanticcouncil.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (61, '美国信息技术与创新基金会', 'https://www.itif.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (62, '美国哈佛大学贝尔弗尔科学与国际事务研究中心', 'https://www.belfercenter.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (63, '英国国家科学与技术委员会', 'https://www.gov.uk/government/organisations/council-for-science-and-technology', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (64, '英国科学与技术战略办公室', 'https://www.gov.uk/government/organisations/government-office-for-science', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (65, '英国皇家学会', 'https://royalsociety.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (66, '德国科学组织联盟', 'https://www.allianz-der-wissenschaftsorganisationen.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (67, '法兰西科学院', 'https://www.academie-sciences.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (68, '澳大利亚科学院', 'https://www.science.org.au', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (69, '韩国科学技术咨询会议', 'https://www.msit.go.kr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (70, '俄罗斯科学院', 'https://ras.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (71, '日本科学技术振兴机构研究开发战略中心(CRDS)', 'https://www.jst.go.jp/crds', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (72, '日本新能源与产业技术综合开发机构技术战略中心(TSC)', 'https://www.nedo.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (73, '日本科学技术与学术政策研究所（NISTEP）', 'https://www.nistep.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (74, '德国马普学会', 'https://www.mpg.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (75, '德国弗朗霍夫协会', 'https://www.fraunhofer.de', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (76, '法国国家科研中心', 'https://www.cnrs.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (77, '法国巴斯德研究所', 'https://www.pasteur.fr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (78, '澳大利亚联邦科学与工业研究组织', 'https://www.csiro.au', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (79, '日本科学技术政策研究所', 'https://www.nistep.go.jp', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (80, '韩国科学技术企划评价院', 'https://www.kistep.re.kr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (81, '欧盟委员会', 'https://ec.europa.eu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (82, '欧洲议会', 'https://www.europarl.europa.eu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (83, '经济合作与发展组织', 'https://www.oecd.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (84, '联合国教育科学及文化组织', 'https://www.unesco.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (85, '国际科学理事会', 'https://council.science', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (86, '美国科学促进会', 'https://www.aaas.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (87, '美国科学家联盟', 'https://www.ucsusa.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (88, '美国科学联盟', 'https://fas.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (89, '美国大学协会', 'https://www.aau.edu', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (90, '美国公立与赠地大学协会', 'https://www.aplu.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (91, 'IBM', 'https://www.ibm.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (92, 'Google', 'https://www.google.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (93, '《自然》杂志', 'https://www.nature.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (94, '《科学》杂志', 'https://www.science.org', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (95, '《科学商业》杂志', 'https://sciencebusiness.net', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (96, 'Scientific American', 'https://www.scientificamerican.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (97, '俄罗斯塔斯社', 'https://tass.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (98, '俄罗斯新闻社', 'https://ria.ru', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (99, '韩国联合通讯社', 'https://www.yonhapnews.co.kr', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (100, '爱思唯尔出版社', 'https://www.elsevier.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (101, '斯普林格出版社', 'https://www.springer.com', '2025-09-24 10:02:47');
INSERT INTO `policy_og` VALUES (102, 'University World News', 'https://www.universityworldnews.com', '2025-09-24 10:02:47');

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `code`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of roles
-- ----------------------------
INSERT INTO `roles` VALUES (1, 'ADMIN', '管理员');
INSERT INTO `roles` VALUES (2, 'USER', '普通用户');

-- ----------------------------
-- Table structure for user_action_logs
-- ----------------------------
DROP TABLE IF EXISTS `user_action_logs`;
CREATE TABLE `user_action_logs`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NULL DEFAULT NULL,
  `policy_id` bigint NULL DEFAULT NULL,
  `action_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `action_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `extra_json` json NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_action_type`(`action_type` ASC) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_policy`(`policy_id` ASC) USING BTREE,
  CONSTRAINT `fk_log_policy` FOREIGN KEY (`policy_id`) REFERENCES `policy_data` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_log_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 120 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_action_logs
-- ----------------------------
INSERT INTO `user_action_logs` VALUES (1, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 10:47:55', NULL);
INSERT INTO `user_action_logs` VALUES (2, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 10:48:15', NULL);
INSERT INTO `user_action_logs` VALUES (3, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 10:48:30', NULL);
INSERT INTO `user_action_logs` VALUES (4, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 10:53:02', NULL);
INSERT INTO `user_action_logs` VALUES (5, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 10:53:23', NULL);
INSERT INTO `user_action_logs` VALUES (6, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 10:54:12', NULL);
INSERT INTO `user_action_logs` VALUES (7, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 10:54:39', NULL);
INSERT INTO `user_action_logs` VALUES (8, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:00:53', NULL);
INSERT INTO `user_action_logs` VALUES (9, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:16:47', NULL);
INSERT INTO `user_action_logs` VALUES (10, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:17:00', NULL);
INSERT INTO `user_action_logs` VALUES (11, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:20:39', NULL);
INSERT INTO `user_action_logs` VALUES (12, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:31:46', NULL);
INSERT INTO `user_action_logs` VALUES (13, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:31:49', NULL);
INSERT INTO `user_action_logs` VALUES (14, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:32:00', NULL);
INSERT INTO `user_action_logs` VALUES (15, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 11:36:17', NULL);
INSERT INTO `user_action_logs` VALUES (16, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:00:08', NULL);
INSERT INTO `user_action_logs` VALUES (17, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:00:18', NULL);
INSERT INTO `user_action_logs` VALUES (18, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:19:48', NULL);
INSERT INTO `user_action_logs` VALUES (19, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:19:51', NULL);
INSERT INTO `user_action_logs` VALUES (20, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:26:05', NULL);
INSERT INTO `user_action_logs` VALUES (21, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:26:08', NULL);
INSERT INTO `user_action_logs` VALUES (22, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:26:11', NULL);
INSERT INTO `user_action_logs` VALUES (23, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:45:28', NULL);
INSERT INTO `user_action_logs` VALUES (24, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 13:54:01', NULL);
INSERT INTO `user_action_logs` VALUES (25, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 16:38:16', NULL);
INSERT INTO `user_action_logs` VALUES (26, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:05:07', NULL);
INSERT INTO `user_action_logs` VALUES (27, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:17:25', NULL);
INSERT INTO `user_action_logs` VALUES (28, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:17:48', NULL);
INSERT INTO `user_action_logs` VALUES (29, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:19:05', NULL);
INSERT INTO `user_action_logs` VALUES (30, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:19:14', NULL);
INSERT INTO `user_action_logs` VALUES (31, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:19:23', NULL);
INSERT INTO `user_action_logs` VALUES (32, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:19:26', NULL);
INSERT INTO `user_action_logs` VALUES (33, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:19:35', NULL);
INSERT INTO `user_action_logs` VALUES (34, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:20:09', NULL);
INSERT INTO `user_action_logs` VALUES (35, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:20:21', NULL);
INSERT INTO `user_action_logs` VALUES (36, NULL, NULL, 'VIEW_DETAIL', '2025-09-16 22:20:25', NULL);
INSERT INTO `user_action_logs` VALUES (37, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 09:21:57', NULL);
INSERT INTO `user_action_logs` VALUES (38, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 09:28:43', NULL);
INSERT INTO `user_action_logs` VALUES (39, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 09:29:15', NULL);
INSERT INTO `user_action_logs` VALUES (40, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 09:33:36', NULL);
INSERT INTO `user_action_logs` VALUES (41, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 09:33:52', NULL);
INSERT INTO `user_action_logs` VALUES (42, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 09:40:53', NULL);
INSERT INTO `user_action_logs` VALUES (43, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 10:12:25', NULL);
INSERT INTO `user_action_logs` VALUES (44, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 10:12:29', NULL);
INSERT INTO `user_action_logs` VALUES (45, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 10:12:38', NULL);
INSERT INTO `user_action_logs` VALUES (46, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 10:25:06', NULL);
INSERT INTO `user_action_logs` VALUES (47, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:49:09', NULL);
INSERT INTO `user_action_logs` VALUES (48, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:50:40', NULL);
INSERT INTO `user_action_logs` VALUES (49, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:51:49', NULL);
INSERT INTO `user_action_logs` VALUES (50, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:51:52', NULL);
INSERT INTO `user_action_logs` VALUES (51, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:52:26', NULL);
INSERT INTO `user_action_logs` VALUES (52, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:52:31', NULL);
INSERT INTO `user_action_logs` VALUES (53, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:53:10', NULL);
INSERT INTO `user_action_logs` VALUES (54, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 11:53:51', NULL);
INSERT INTO `user_action_logs` VALUES (55, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 12:35:02', NULL);
INSERT INTO `user_action_logs` VALUES (56, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 12:35:12', NULL);
INSERT INTO `user_action_logs` VALUES (57, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 12:35:21', NULL);
INSERT INTO `user_action_logs` VALUES (58, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 12:38:59', NULL);
INSERT INTO `user_action_logs` VALUES (59, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 12:39:09', NULL);
INSERT INTO `user_action_logs` VALUES (60, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 12:43:50', NULL);
INSERT INTO `user_action_logs` VALUES (61, NULL, NULL, 'VIEW_DETAIL', '2025-09-17 12:45:17', NULL);
INSERT INTO `user_action_logs` VALUES (62, 1, NULL, 'VIEW_DETAIL', '2025-09-17 13:16:59', NULL);
INSERT INTO `user_action_logs` VALUES (63, 1, NULL, 'VIEW_DETAIL', '2025-09-17 13:47:52', NULL);
INSERT INTO `user_action_logs` VALUES (64, 1, NULL, 'VIEW_DETAIL', '2025-09-17 13:47:56', NULL);
INSERT INTO `user_action_logs` VALUES (65, 1, NULL, 'VIEW_DETAIL', '2025-09-17 13:48:04', NULL);
INSERT INTO `user_action_logs` VALUES (66, 1, NULL, 'VIEW_DETAIL', '2025-09-17 13:48:19', NULL);
INSERT INTO `user_action_logs` VALUES (67, 1, NULL, 'VIEW_DETAIL', '2025-09-17 13:49:28', NULL);
INSERT INTO `user_action_logs` VALUES (68, 1, NULL, 'VIEW_DETAIL', '2025-09-17 13:50:20', NULL);
INSERT INTO `user_action_logs` VALUES (69, 1, NULL, 'VIEW_DETAIL', '2025-09-17 14:00:52', NULL);
INSERT INTO `user_action_logs` VALUES (70, 1, NULL, 'VIEW_DETAIL', '2025-09-17 14:00:56', NULL);
INSERT INTO `user_action_logs` VALUES (71, 1, NULL, 'VIEW_DETAIL', '2025-09-17 14:01:02', NULL);
INSERT INTO `user_action_logs` VALUES (72, 1, NULL, 'VIEW_DETAIL', '2025-09-17 14:01:44', NULL);
INSERT INTO `user_action_logs` VALUES (73, 1, NULL, 'VIEW_DETAIL', '2025-09-17 14:02:05', NULL);
INSERT INTO `user_action_logs` VALUES (74, 1, NULL, 'VIEW_DETAIL', '2025-09-17 15:20:14', NULL);
INSERT INTO `user_action_logs` VALUES (75, 1, NULL, 'VIEW_DETAIL', '2025-09-17 15:29:14', NULL);
INSERT INTO `user_action_logs` VALUES (76, 1, NULL, 'VIEW_DETAIL', '2025-09-17 15:32:49', NULL);
INSERT INTO `user_action_logs` VALUES (77, 1, NULL, 'VIEW_DETAIL', '2025-09-17 15:35:40', NULL);
INSERT INTO `user_action_logs` VALUES (78, 1, NULL, 'VIEW_DETAIL', '2025-09-17 15:35:46', NULL);
INSERT INTO `user_action_logs` VALUES (79, 1, 2, 'VIEW_DETAIL', '2025-09-24 11:10:40', NULL);
INSERT INTO `user_action_logs` VALUES (80, 1, 6, 'VIEW_DETAIL', '2025-09-24 15:40:24', NULL);
INSERT INTO `user_action_logs` VALUES (81, 1, 2, 'VIEW_DETAIL', '2025-09-24 15:40:28', NULL);
INSERT INTO `user_action_logs` VALUES (82, 1, 8, 'VIEW_DETAIL', '2025-09-24 15:40:36', NULL);
INSERT INTO `user_action_logs` VALUES (83, 1, 4, 'VIEW_DETAIL', '2025-09-24 15:40:48', NULL);
INSERT INTO `user_action_logs` VALUES (84, 1, 1, 'VIEW_DETAIL', '2025-09-26 13:13:09', NULL);
INSERT INTO `user_action_logs` VALUES (85, 1, 10, 'VIEW_DETAIL', '2025-09-26 13:13:24', NULL);
INSERT INTO `user_action_logs` VALUES (86, 1, 12, 'VIEW_DETAIL', '2025-09-26 13:14:47', NULL);
INSERT INTO `user_action_logs` VALUES (87, 1, 7, 'VIEW_DETAIL', '2025-09-26 13:15:08', NULL);
INSERT INTO `user_action_logs` VALUES (88, 1, 30, 'VIEW_DETAIL', '2025-09-26 13:37:29', NULL);
INSERT INTO `user_action_logs` VALUES (89, 1, 33, 'VIEW_DETAIL', '2025-09-26 13:39:29', NULL);
INSERT INTO `user_action_logs` VALUES (90, 1, 40, 'VIEW_DETAIL', '2025-09-26 13:41:52', NULL);
INSERT INTO `user_action_logs` VALUES (91, 1, 40, 'VIEW_DETAIL', '2025-09-26 13:41:56', NULL);
INSERT INTO `user_action_logs` VALUES (92, 1, 32, 'VIEW_DETAIL', '2025-09-26 13:43:24', NULL);
INSERT INTO `user_action_logs` VALUES (93, 1, 33, 'VIEW_DETAIL', '2025-09-26 13:44:54', NULL);
INSERT INTO `user_action_logs` VALUES (94, 1, 30, 'VIEW_DETAIL', '2025-09-26 13:45:09', NULL);
INSERT INTO `user_action_logs` VALUES (95, 1, 35, 'VIEW_DETAIL', '2025-09-26 13:45:17', NULL);
INSERT INTO `user_action_logs` VALUES (96, 1, 35, 'VIEW_DETAIL', '2025-09-26 13:45:23', NULL);
INSERT INTO `user_action_logs` VALUES (97, 1, 31, 'VIEW_DETAIL', '2025-09-26 13:45:30', NULL);
INSERT INTO `user_action_logs` VALUES (98, 1, 33, 'VIEW_DETAIL', '2025-09-26 13:45:59', NULL);
INSERT INTO `user_action_logs` VALUES (99, 1, 32, 'VIEW_DETAIL', '2025-09-26 13:47:10', NULL);
INSERT INTO `user_action_logs` VALUES (100, 1, 36, 'VIEW_DETAIL', '2025-09-26 13:47:22', NULL);
INSERT INTO `user_action_logs` VALUES (101, 1, 37, 'VIEW_DETAIL', '2025-09-26 13:47:34', NULL);
INSERT INTO `user_action_logs` VALUES (102, 1, 34, 'VIEW_DETAIL', '2025-09-26 13:47:57', NULL);
INSERT INTO `user_action_logs` VALUES (103, 1, 30, 'VIEW_DETAIL', '2025-09-26 13:49:47', NULL);
INSERT INTO `user_action_logs` VALUES (104, 1, 33, 'VIEW_DETAIL', '2025-09-26 13:50:38', NULL);
INSERT INTO `user_action_logs` VALUES (105, 1, 31, 'VIEW_DETAIL', '2025-09-26 13:51:21', NULL);
INSERT INTO `user_action_logs` VALUES (106, 1, 30, 'VIEW_DETAIL', '2025-09-26 13:51:37', NULL);
INSERT INTO `user_action_logs` VALUES (107, 1, 33, 'VIEW_DETAIL', '2025-09-26 13:55:16', NULL);
INSERT INTO `user_action_logs` VALUES (108, 1, 40, 'VIEW_DETAIL', '2025-09-26 13:57:56', NULL);
INSERT INTO `user_action_logs` VALUES (109, 1, 30, 'VIEW_DETAIL', '2025-09-26 13:58:07', NULL);
INSERT INTO `user_action_logs` VALUES (110, 1, 33, 'VIEW_DETAIL', '2025-09-26 13:58:21', NULL);
INSERT INTO `user_action_logs` VALUES (111, 1, 39, 'VIEW_DETAIL', '2025-09-26 13:59:44', NULL);
INSERT INTO `user_action_logs` VALUES (112, 1, 30, 'VIEW_DETAIL', '2025-09-26 14:08:19', NULL);
INSERT INTO `user_action_logs` VALUES (113, 1, 30, 'VIEW_DETAIL', '2025-09-29 10:47:18', NULL);
INSERT INTO `user_action_logs` VALUES (114, 1, 30, 'VIEW_DETAIL', '2025-09-30 10:12:51', NULL);
INSERT INTO `user_action_logs` VALUES (115, 1, 30, 'VIEW_DETAIL', '2025-10-05 09:53:09', NULL);
INSERT INTO `user_action_logs` VALUES (116, 1, 41, 'VIEW_DETAIL', '2025-10-09 12:43:40', NULL);
INSERT INTO `user_action_logs` VALUES (117, 1, 41, 'VIEW_DETAIL', '2025-10-09 12:43:52', NULL);
INSERT INTO `user_action_logs` VALUES (118, 1, 30, 'VIEW_DETAIL', '2025-10-09 12:44:47', NULL);
INSERT INTO `user_action_logs` VALUES (119, 1, NULL, 'VIEW_DETAIL', '2025-10-09 12:53:21', NULL);

-- ----------------------------
-- Table structure for user_roles
-- ----------------------------
DROP TABLE IF EXISTS `user_roles`;
CREATE TABLE `user_roles`  (
  `user_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE,
  INDEX `fk_ur_role`(`role_id` ASC) USING BTREE,
  CONSTRAINT `fk_ur_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_ur_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_roles
-- ----------------------------
INSERT INTO `user_roles` VALUES (1, 1);

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` tinyint NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', '$2a$10$68Uxjz/8CV9VoNsMmUgje.zcfQTK6pEiV6okj16af3941M2zzfcoG', '超级管理员', 1, '2025-09-11 18:41:15');

SET FOREIGN_KEY_CHECKS = 1;
