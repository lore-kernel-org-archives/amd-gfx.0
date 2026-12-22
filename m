Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6666606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 17:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YsScZatn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66F4E10E474;
	Tue, 22 Dec 2026 17:34:32 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012034.outbound.protection.outlook.com [52.101.43.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B25110FB9D
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:34:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rj2SKWCJcdutYhNNQSh2WnV5o4L1qFBWQ3c9q8+oYQxDWgNGbjEvitPX+8TBUU2YaA0ugdhMNMGHsZVySqJAAuuv5/d3806Dp666dpYPPs4LB2GCxLZgOjcxrCfmnNj5TV4NnxR+FBrWpnVdIJdAhrauMX/I/sczj9WAPltkchH8DG+Tb8abtU61PthxOJMKKZASkYR3NYzbeNvgAT2TtpTpc0cp7mUP5KKWMf2T6CLz1BUo+9/h5gCiA8ACOFZ8+O1LBGD3yix7kGQfTinXAuQiN+Gckbb2YcsU3CycuiH4rjuMgDBWttPSWo2QahRkdi5E81E5zhqonRjaquy1IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6bBdj0TwAq6DVSQ1d9Ex+NEY4kks/4seLJhkd8zv8QM=;
 b=jBkioD1B4+M/JPWnxp5HMInflr8dYwRMSmE2WuTVpciMB3NWay+3s6myzqcosIftxBV7nFGeL9hT9LdYQqa/KY0/syppn+hVYkSQQKLCnBpkxOB2iSqFKcru1m/W3pj71aNLS/UoXojHoBtZtYUoeczcgXWFYalaBIGgaBKd/eOf4wzoOBhskweK00Intw0UNbyoXmY5Nil3vp4ib8OQC+g0yKUAhuxRpMPooPLaPg6/N9Yn8epXVwrI+n4Uwx5KtPNaGKGp1UdnbATyQOromhs2Sj3XoUji296le5JxabzNy58tYNZAD/wkyrNrUmIGvNalH9hdNZ8Po44EkfYxCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6bBdj0TwAq6DVSQ1d9Ex+NEY4kks/4seLJhkd8zv8QM=;
 b=YsScZatn/cVx978sXby0C//R0/95sQ8C3PHHGvYqBxsO/aEgG/jJp0Ho4jTEiXthr6qwZoteFvZQ+4MIKlsm9BJST6fVrT6FnvmXFabSaDGkhJYe8pgmO/7lVmeMVmPzwZ5CVGdyJQZFbTsQexwaBxldh8M1Y84l2HhZHmY+JyU=
Received: from PH0PR07CA0092.namprd07.prod.outlook.com (2603:10b6:510:4::7) by
 DS4PR12MB999099.namprd12.prod.outlook.com (2603:10b6:8:2fd::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 17:34:19 +0000
Received: from BY1PEPF000264B5.namprd02.prod.outlook.com
 (2603:10b6:510:4:cafe::91) by PH0PR07CA0092.outlook.office365.com
 (2603:10b6:510:4::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 17:34:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF000264B5.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 17:34:18 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 11:34:17 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 <Lijo.Lazar@amd.com>, Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v17 04/11] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
Date: Tue, 22 Dec 2026 12:33:29 -0500
Message-ID: <20261222173336.1586822-5-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261222173336.1586822-1-ruijing.dong@amd.com>
References: <20261222173336.1586822-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B5:EE_|DS4PR12MB999099:EE_
X-MS-Office365-Filtering-Correlation-Id: 05601f45-b7a6-4ced-4e1a-08df6051cede
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|6133799003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261026140227099003|261022075727099003|261022113327099003|261026121527099003|261022105027099003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: DSuXJP3fVNcz2LUzN543SiTPLdlh5fB2VGovpTXOhYRx/DEvh4MTGA+YxhI2bWd1W/fL5QO2j6x6B5FoL+Z8Fk8fM8xnleBIsCmo9YozBEQkVXSRD49Fe/dHAs1PhSujFDwJoHtl79MueVsCvyboO0Z7QvlQmC55ryCs5fxlbct21Ehun/Jgfwt2W1idMovXWevtCeH2/T2If3k4jyLQRtIEURzSkv9BQmyHbfCmx2MjVpwAVqRMKDsx/dG3OQAXaRDOJfVNWFei8oJXlZlez9/jtpX7FMY0GEyL9ksm+dcUlYVzwz43sxhJswDhHwh9XluGfLuf8Y6+y2HUxvGJAHxJWmRwQxHhnQ4pYW/Facx30PKW+YSfvFMjWDpWEgme16Lw6i1uHl+y/T1I0/qy/6tFTjyR93jGYUZxgjvMAr8FNfCaoqIp0oG92dIlDyn5B7A4T2u6YPd9SUHelQsjuU6EFLfPksuWEsuAW69h66qnkMi1DYLXlppZUTvK3lSEaYSSAu0iGf37XfsfhFlDxH9k5m+TFTYxydWzMkjcPBCa6BoD1e5SIilGZjdDlHs04GOAr8hz4g/hIIuLdKvcSy4XHQ9FcWf0wdFCG0VznPOOvZPx3I/gehhDFdjXOvByIUFqxFJjZM2idUIhKq6UwniJhB5dH+p3mtDxOUSllRBQLGKjWH/3IhYUdA6qrvPi95/r1oLwMi+/OAzQqE6qEQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(6133799003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022075727099003)(261022113327099003)(261026121527099003)(261022105027099003)(11063799006)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 31QUDd6gs+hCubVCEwJrIiRcxxs+WV76UgmAKUO7HiR6CTg9YyxxmikKjqLxJzFwIWZTd0jUw0wKoPRNnekGQ66W1hchVWwFWQ5JBshih6AaQjlE2/t9vdnnjC1YnU7+r6KINB9iOL34VuqQxbGvQSPpazEUQEAsLe5w3EP6k5l4iG1H9JXzTDxZ8eo7GV7ZMugd5t6yz8b0nFbUDqaQw2x3UYPhlKwKIbu8mRDVfrKYe7iCJlFXbTI6pfsOx6hlwCo1Yojqp0T4zXiPq0EKc9A+KW/xDNvXt8dF7nvSTujotGYppq/jhM+AeKTsKB0KD8LAIVnM8I8csoa6EL6dPc0S7hqmvXfujkQ5O2vAtQNxTL89XinXqWnh2bAiUediZWDEEbZLK/JBpQEvdEs09MM8WGtW9dvRHgUlK4ZWe+ZANmO0Jh9wwxuOaDDY2/5H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:34:18.8523 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 05601f45-b7a6-4ced-4e1a-08df6051cede
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB999099
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the TurnOnNve (0x27), TurnOffNve (0x28), SetSoftMinNve (0x0D) and
SetSoftMaxNve (0x14) messages. TurnOnNve takes the ENC, DEC and base
clocks in MHz, and 0 leaves a slice unchanged. TurnOffNve takes the
mask of the slices that turn off.

The SMU 15.0.5 clocks are NVEClk1 = ENC, NVEClk2 = DEC and NVEClk3 =
base. Map the logical slices to them and read the clock levels from
the driver info table. NVE DPM is bit 67, so use 96 feature bits on
this SMU.

Use the SMU 15.0 helpers for the slice control, the clock levels and
the clock limit reset. Turn the slices off in two steps: the ENC and
DEC slices first, then the base slice alone.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v17:
- correct the comment about the feature bits
v16:
- from Lijo's review of v15 patch 1: allocate smu_15_0_dpm_context and
  set the callbacks and the slice mask at init; the NVECLK levels use
  force_clk_levels and emit_clk_levels, and the limit reset is in
  set_performance_level, so the three ppt_funcs of v15 are gone
v13:
- use 96 feature bits on this SMU (NVE DPM is bit 67) and read the
  enabled mask by that count; size the allowed-mask array in
  smu_v15_0_set_allowed_mask() for SMU_FEATURE_MAX bits
v4:
- clear the feature mask before it is filled

 .../inc/pmfw_if/smu15_driver_if_v15_0_0.h     |  13 +-
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h   |   3 +
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h  |   6 +-
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    |   2 +-
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c  | 125 ++++++++++++++++--
 5 files changed, 133 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_0.h b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_0.h
index 94932d8f3e61..c99ab2743738 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_0.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu15_driver_if_v15_0_0.h
@@ -101,6 +101,7 @@ typedef struct {
 #define NUM_DPPCLK_DPM_LEVELS     8
 #define NUM_SOCCLK_DPM_LEVELS     8
 #define NUM_VCN_DPM_LEVELS        8
+#define NUM_NVE_DPM_LEVELS        8
 #define NUM_SOC_VOLTAGE_LEVELS    8
 #define NUM_VPE_DPM_LEVELS        8
 #define NUM_FCLK_DPM_LEVELS       8
@@ -166,19 +167,19 @@ typedef struct {
 
 	uint8_t  NumMemPstatesEnabled;
 	uint8_t  NumFclkLevelsEnabled;
-	uint8_t  Spare1;
-	uint8_t  Spare2;
+	uint8_t  NumNVEClk1LevelsEnabled;
+	uint8_t  NumNVEClk2LevelsEnabled;
 
-	uint8_t  Spare3;
+	uint8_t  NumNVEClk3LevelsEnabled;
 	uint8_t  Spare4;
 	uint8_t  Spare5[2];
 
 	uint32_t MinGfxClk;
 	uint32_t MaxGfxClk;
 
-	uint32_t Spare6[8];
-	uint32_t Spare7[8];
-	uint32_t Spare8[8];
+	uint32_t NVEClk1Clocks[NUM_NVE_DPM_LEVELS]; /* ENC */
+	uint32_t NVEClk2Clocks[NUM_NVE_DPM_LEVELS]; /* DEC */
+	uint32_t NVEClk3Clocks[NUM_NVE_DPM_LEVELS]; /* base */
 	uint32_t Spare9[8];
 } DpmClocks_t_v15_0_5;
 
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h
index c3b67ffa1bfa..501debb6ed95 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h
@@ -98,6 +98,9 @@
 #define FEATURE_MMHUB_PG_BIT                63
 #define NUM_FEATURES                        64
 
+/* 15.0.5: feature mask is 128 bits. Bit 67 is NVE DPM. */
+#define FEATURE_NVE_DPM_BIT                 67
+
 // Firmware Header/Footer
 struct SMU_Firmware_Footer {
   uint32_t Signature;
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h
index 9f627b5fef5b..bad04debc8f2 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h
@@ -103,7 +103,11 @@
 #define PPSMC_MSG_GetMetricsTableVersion        0x22
 #define PPSMC_MSG_GetMetricsTableLogSample      0x23
 #define PPSMC_MSG_GetMetricsTableLogDramAddr    0x24
-#define PPSMC_Message_Count                     0x25 ///< Total number of PPSMC messages
+#define PPSMC_MSG_SetSoftMinNve                 0x0D ///< 15.0.5: soft min; arg = slice << 16 | MHz
+#define PPSMC_MSG_SetSoftMaxNve                 0x14 ///< 15.0.5: soft max; arg = slice << 16 | MHz
+#define PPSMC_MSG_TurnOnNve                     0x27 ///< 15.0.5: on; args = ENC, DEC, base MHz
+#define PPSMC_MSG_TurnOffNve                    0x28 ///< 15.0.5: off; arg0 = slice mask
+#define PPSMC_Message_Count                     0x29 ///< Total number of PPSMC messages
 /** @}*/
 
 /**
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
index 8997979d46e5..bf584d4bf229 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
@@ -517,7 +517,7 @@ int smu_v15_0_set_allowed_mask(struct smu_context *smu)
 {
 	struct smu_feature *feature = &smu->smu_feature;
 	int ret = 0;
-	uint32_t feature_mask[2];
+	uint32_t feature_mask[SMU_FEATURE_MAX / 32];
 
 	if (smu_feature_list_is_empty(smu, SMU_FEATURE_LIST_ALLOWED) ||
 	    feature->feature_num < SMU_FEATURE_NUM_DEFAULT)
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
index facb7ddf904c..f319f5a3b02c 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
@@ -65,6 +65,9 @@
 #define SMU_15_0_UMD_PSTATE_SOCCLK 678
 #define SMU_15_0_UMD_PSTATE_FCLK 1800
 
+/* The driver uses 96 feature bits; NVE DPM is bit 67. */
+#define SMU_15_0_5_FEATURE_NUM	96
+
 
 static const struct smu_feature_bits smu_v15_0_0_dpm_features = {
 	.bits = {
@@ -125,6 +128,10 @@ static struct cmn2asic_msg_mapping smu_v15_0_0_message_map[SMU_MSG_MAX_COUNT] =
 	MSG_MAP(GetMetricsTableVersion,         PPSMC_MSG_GetMetricsTableVersion,		1),
 	MSG_MAP(GetMetricsTableLogSample,       PPSMC_MSG_GetMetricsTableLogSample,		1),
 	MSG_MAP(GetMetricsTableLogDramAddr,     PPSMC_MSG_GetMetricsTableLogDramAddr,	1),
+	MSG_MAP(TurnOnNve,                      PPSMC_MSG_TurnOnNve,				1),
+	MSG_MAP(TurnOffNve,                     PPSMC_MSG_TurnOffNve,				1),
+	MSG_MAP(SetSoftMinNve,                  PPSMC_MSG_SetSoftMinNve,			1),
+	MSG_MAP(SetSoftMaxNve,                  PPSMC_MSG_SetSoftMaxNve,			1),
 };
 
 static struct cmn2asic_mapping smu_v15_0_0_feature_mask_map[SMU_FEATURE_COUNT] = {
@@ -157,6 +164,7 @@ static struct cmn2asic_mapping smu_v15_0_0_feature_mask_map[SMU_FEATURE_COUNT] =
 	FEA_MAP(CPPC),
 	FEA_MAP(DF_CSTATES),
 	FEA_MAP(ATHUB_PG),
+	[SMU_FEATURE_DPM_NVE_BIT] = {1, FEATURE_NVE_DPM_BIT},
 };
 
 static struct cmn2asic_mapping smu_v15_0_0_table_map[SMU_TABLE_COUNT] = {
@@ -192,6 +200,44 @@ static int smu_v15_0_0_get_metrics_table_dram_addr(struct smu_context *smu,
 	return 0;
 }
 
+/* Turn the base slice off last, after the ENC and DEC slices. */
+static int smu_v15_0_5_set_nve_slices(struct smu_context *smu, uint32_t mask,
+				      bool on)
+{
+	uint32_t rest = mask & ~AMD_NVE_SLICE_BASE;
+	int ret;
+
+	if (on || !(mask & AMD_NVE_SLICE_BASE) || !rest)
+		return smu_v15_0_set_nve_slices(smu, mask, on);
+
+	ret = smu_v15_0_set_nve_slices(smu, rest, false);
+	if (ret)
+		return ret;
+	smu->nve_slices.on &= ~rest;
+
+	return smu_v15_0_set_nve_slices(smu, AMD_NVE_SLICE_BASE, false);
+}
+
+static int smu_v15_0_5_init_nve(struct smu_context *smu)
+{
+	struct smu_dpm_context *smu_dpm = &smu->smu_dpm;
+	struct smu_15_0_dpm_context *dpm_ctx;
+
+	dpm_ctx = kzalloc_obj(struct smu_15_0_dpm_context);
+	if (!dpm_ctx)
+		return -ENOMEM;
+
+	dpm_ctx->nve.set_soft_min = smu_v15_0_set_nve_soft_min;
+	dpm_ctx->nve.set_soft_max = smu_v15_0_set_nve_soft_max;
+	smu_dpm->dpm_context = dpm_ctx;
+	smu_dpm->dpm_context_size = sizeof(*dpm_ctx);
+
+	smu->nve_slices.mask = AMD_NVE_SLICE_ALL;
+	smu->nve_slices.set_slices = smu_v15_0_5_set_nve_slices;
+
+	return 0;
+}
+
 static int smu_v15_0_0_init_smc_tables(struct smu_context *smu)
 {
 	struct smu_table_context *smu_table = &smu->smu_table;
@@ -199,6 +245,12 @@ static int smu_v15_0_0_init_smc_tables(struct smu_context *smu)
 	SMU_15_0_0_MetricsInfo_t *metrics_info;
 	int ret;
 
+	if (amdgpu_ip_version(smu->adev, MP1_HWIP, 0) == IP_VERSION(15, 0, 5)) {
+		ret = smu_v15_0_5_init_nve(smu);
+		if (ret)
+			return ret;
+	}
+
 	SMU_TABLE_INIT(tables, SMU_TABLE_WATERMARKS, sizeof(Watermarks_t),
 		PAGE_SIZE, AMDGPU_GEM_DOMAIN_VRAM);
 	SMU_TABLE_INIT(tables, SMU_TABLE_DPMCLOCKS, sizeof(DpmClocks_t_v15_0_5),
@@ -240,6 +292,8 @@ static int smu_v15_0_0_init_smc_tables(struct smu_context *smu)
 err1_out:
 	kfree(smu_table->metrics_table);
 err0_out:
+	kfree(smu->smu_dpm.dpm_context);
+	smu->smu_dpm.dpm_context = NULL;
 	return -ENOMEM;
 }
 
@@ -266,6 +320,10 @@ static int smu_v15_0_0_fini_smc_tables(struct smu_context *smu)
 
 	smu_driver_table_fini(smu, SMU_DRIVER_TABLE_GPU_METRICS);
 
+	kfree(smu->smu_dpm.dpm_context);
+	smu->smu_dpm.dpm_context = NULL;
+	smu->smu_dpm.dpm_context_size = 0;
+
 	return 0;
 }
 
@@ -338,12 +396,38 @@ static int smu_v15_0_0_update_table(struct smu_context *smu,
 	return 0;
 }
 
+static void smu_v15_0_5_init_nve_levels(struct smu_context *smu)
+{
+	DpmClocks_t_v15_0_5 *t = smu->smu_table.clocks_table;
+	const uint32_t *clk[SMU_NVE_MAX_SLICES] = {
+		t->NVEClk1Clocks, t->NVEClk2Clocks, t->NVEClk3Clocks,
+	};
+	const uint8_t lvl[SMU_NVE_MAX_SLICES] = {
+		t->NumNVEClk1LevelsEnabled, t->NumNVEClk2LevelsEnabled,
+		t->NumNVEClk3LevelsEnabled,
+	};
+
+	/* SMU 15.0.5: NVEClk1 = ENC, NVEClk2 = DEC, NVEClk3 = base */
+	static const uint8_t slot[SMU_NVE_MAX_SLICES] = {
+		[AMD_NVE_SLICE_IDX_BASE] = 2,
+		[AMD_NVE_SLICE_IDX_ENC]  = 0,
+		[AMD_NVE_SLICE_IDX_DEC]  = 1,
+	};
+
+	smu_v15_0_init_nve_slices(smu, clk, lvl, NUM_NVE_DPM_LEVELS, slot);
+}
+
 static int smu_v15_0_0_set_default_dpm_tables(struct smu_context *smu)
 {
 	struct smu_table_context *smu_table = &smu->smu_table;
+	int ret;
+
+	ret = smu_v15_0_0_update_table(smu, SMU_TABLE_DPMCLOCKS, 0,
+				       smu_table->clocks_table, false);
+	if (!ret && amdgpu_ip_version(smu->adev, MP1_HWIP, 0) == IP_VERSION(15, 0, 5))
+		smu_v15_0_5_init_nve_levels(smu);
 
-	return smu_v15_0_0_update_table(smu, SMU_TABLE_DPMCLOCKS, 0,
-				    smu_table->clocks_table, false);
+	return ret;
 }
 
 /*
@@ -576,7 +660,8 @@ static int smu_v15_0_0_read_sensor(struct smu_context *smu,
 static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,
 					struct smu_feature_bits *feature_mask)
 {
-	uint32_t out[2];
+	uint32_t out[SMU_15_0_5_FEATURE_NUM / 32] = {};
+	unsigned int nbits = smu->smu_feature.feature_num;
 	int ret;
 
 	if (!feature_mask)
@@ -584,12 +669,13 @@ static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,
 
 	ret = smu_cmn_send_smc_msg_with_params(smu,
 					       SMU_MSG_GetEnabledSmuFeatures,
-					       NULL, 0, out,
-					       ARRAY_SIZE(out));
+					       NULL, 0, out, nbits / 32);
 
-	if (!ret)
-		smu_feature_bits_from_arr32(feature_mask, out,
-					    SMU_FEATURE_NUM_DEFAULT);
+	if (!ret) {
+		/* from_arr32() sets only nbits. */
+		smu_feature_bits_clearall(feature_mask);
+		smu_feature_bits_from_arr32(feature_mask, out, nbits);
+	}
 
 	return ret;
 }
@@ -1250,6 +1336,7 @@ static int smu_v15_0_0_emit_clk_levels(struct smu_context *smu,
 {
 	int i, idx, ret = 0, size = *offset;
 	uint32_t cur_value = 0, value = 0, count = 0;
+	struct smu_dpm_table *table;
 	uint32_t min, max;
 
 	switch (clk_type) {
@@ -1292,6 +1379,18 @@ static int smu_v15_0_0_emit_clk_levels(struct smu_context *smu,
 					      cur_value == value ? "*" : "");
 		}
 		break;
+	case SMU_NVECLK1:
+	case SMU_NVECLK2:
+	case SMU_NVECLK3:
+		/* The current NVE clock is not read: no level is marked. */
+		table = smu_v15_0_nve_clk_table(smu, clk_type);
+		if (!table || !table->count)
+			return -ENOENT;
+
+		for (i = 0; i < table->count; i++)
+			size += sysfs_emit_at(buf, size, "%d: %uMhz\n", i,
+					      table->dpm_levels[i].value);
+		break;
 	case SMU_GFXCLK:
 	case SMU_SCLK:
 		ret = smu_v15_0_0_get_current_clk_freq(smu, clk_type, &cur_value);
@@ -1393,6 +1492,11 @@ static int smu_v15_0_0_force_clk_levels(struct smu_context *smu,
 
 		ret = smu_v15_0_0_set_soft_freq_limited_range(smu, clk_type, min_freq, max_freq);
 		break;
+	case SMU_NVECLK1:
+	case SMU_NVECLK2:
+	case SMU_NVECLK3:
+		ret = smu_v15_0_nve_force_clk_levels(smu, clk_type, mask);
+		break;
 	default:
 		ret = -EINVAL;
 		break;
@@ -1596,6 +1700,8 @@ static int smu_v15_0_common_set_performance_level(struct smu_context *smu,
 			return ret;
 	}
 
+	smu_v15_0_nve_reset_clk_limits(smu);
+
 	return ret;
 }
 
@@ -1758,5 +1864,8 @@ void smu_v15_0_0_set_ppt_funcs(struct smu_context *smu)
 	smu->is_apu = true;
 	smu->smc_driver_if_version = SMU15_DRIVER_IF_VERSION_SMU_V15_0;
 
+	if (amdgpu_ip_version(smu->adev, MP1_HWIP, 0) == IP_VERSION(15, 0, 5))
+		smu_feature_init(smu, SMU_15_0_5_FEATURE_NUM);
+
 	smu_v15_0_0_init_msg_ctl(smu);
 }
-- 
2.55.0.193.g27ea71069a

