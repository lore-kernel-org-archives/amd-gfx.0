Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECEE606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CnjI8X4a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E675210F1A4;
	Fri, 18 Dec 2026 01:22:49 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010015.outbound.protection.outlook.com [52.101.201.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEF5B10F18D
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:22:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nEiodNoXOvxZJqJsvI3tiRt5OJsT4bvgBNKWhmCQeZZn8ghDhSAeJ+o9rWYweKtBmZDukX51wRXkum+3zIT/n5JU7k+ckEDEfs7qbR5g5lGdwyTnYNl5zqa6CyuXMRb2uUNQ/EzAolBDLtYbVtARP7DLd0UOas6qnGePgt2UHFiboEnp9kTguRgDrp80OMwdfVR6V74naQ3RBvgRhyQbLTfb26QU20sxL60Tww7QSzc0byOjmGaRibw+zV8WZ7FvkbjEHo+BWO8wgCM/06mF+uFVPt89MmLLjdOUB1ga5aJ892XvdzpMBbeknmrLUPposxTvw9YMVwxpshVLKjBKBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2h19tiAKPjNT3XVctj8yev3DwWdUmHDgxwvrD4gkFiI=;
 b=IYw59YY+9C1WiSEkdwLqwT1b5WPzmsHNzpHTKaff5ggmB6570w7YG8UZjkE9akGzswE7aiIQbTfF6XNnYY6wmbaU5hWv6LUdizjHDo+rrSjd6upt4Tp9mb2A6LC2YsjcZUX+D2Qvtl0byu6V0WvKVc7xtkRt13s+Y0y+jsXLxqeCZoy0b8ciH54LPwb9cgDfYiuvf/D0M4snuuiob8pDgdDubSdBl6kD0+w7gGj4ZNpS1brMVEI+UfRlL5X/gptDbR4F+Kqe2SZyckSqAZYhDC6yRS9hWWzaqMFCqX3kT/asD790phaZES1+9VCtWP/WAGkAmra/cfSlEHD/rc+ISg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2h19tiAKPjNT3XVctj8yev3DwWdUmHDgxwvrD4gkFiI=;
 b=CnjI8X4a06hw/gd2WYu0UcAG7svQ9eAxoDDshuVaD3GL8lPXqFC0XleW1XoO7ILL836xh2RCLSla/45CbYRHaE61M74Efn9p1162ItR2b3AR/9z8MF2am9JUsKqrlcUMs8NA385jpqJZQKwC4oDEgwTvgUiE/qXqHU4Y34xnNa8=
Received: from CH0PR03CA0391.namprd03.prod.outlook.com (2603:10b6:610:11b::10)
 by DM4PR12MB6301.namprd12.prod.outlook.com (2603:10b6:8:a5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 01:22:39 +0000
Received: from CH01EPF000BE941.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::ac) by CH0PR03CA0391.outlook.office365.com
 (2603:10b6:610:11b::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 01:22:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE941.mail.protection.outlook.com (10.167.244.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 01:22:39 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 19:22:37 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>, 
 Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v14 03/10] drm/amd/pm: add NVE slice power control for SMU
 15.0.5
Date: Thu, 17 Dec 2026 20:21:51 -0500
Message-ID: <20261218012158.2695472-4-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218012158.2695472-1-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE941:EE_|DM4PR12MB6301:EE_
X-MS-Office365-Filtering-Correlation-Id: 90760030-2e9e-48e7-4237-08df5ca567e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|261028144727099003|10067099003|261021123027099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 5rG9PsD/x3iIevWMrQjraQakD/48NevA7nIL8I/r4arbhfJq4FSkXWDCl5NnJmmzV1paXvEETGAjA3rcu2vvnzHhJBX2rOwiBptuPIhsnLwXBLh+NUjm5laGQlNQM9beM+cvwuwROyOMIcZ2voTbpUxKYeBzUfsuzRG760OQ5puOVL2JUk3dSOCUWIGZrlvE47u87GHDCw5hXPp/hU/qULI47loCG6sAIr0tusytufXIEuUdUDrQIngOCetr3HUFAXIjGiKqbXSmdZAU1esPSQ4P8F1WomU8TIvZTXzMJLXPAgiefgm7X8Lv8smhion2+wNybyrzdupRmFgyjdCehpKRs+1w/wlBCi3DWecwn2n4vrxBTQbTPGZXMkr90/0Q47eu1KDRfCqtNLTnDA5dg4tAyHMVud3/VgAeGN6WIu5VsIkm+ot24zyIcpyWeEgGdnG0mIPIj3Cvkr1WmVgIxoQHUJHXyxr1cau5obKyqL6eKZrAOjIgXrd4YbNO8R3NdkW8dkfsHrF23CVD0f+Bdk2Y2qKKRV3OpeoNyRosvKmnR+i/ySs6Q5hrO0eYT2e9LX8tC3Ng1qS/2p93BKfh1UJ/fqSaOYcbYA7drtQar8dXGz8rDLePvcjBPCKPwsJ1IKyNa0sZggMljyVRzPdRLoKUwQZuuUKPP/ycYKPpr5HeBkrvL2MmeFP32Pu9dnkZQ7Bqe2ksaA26E+XuvX9FxA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nMyOlw6tly/TCvBEa5/ZckebRl0T8kuHynRBUOHGIotLVsclwXMJqq27qm0FAE2ymlZvb9B3EBiUqzc+L6YQrkVFKJE6upmutoBGwTZL4Ck3VYzXJwyOT7kD47KB79dnQbsDvtd1q+xdWR08HOd//L3zqMc9BsIGihpWoalfjweGh20wH8s9f5X0wf+6X2qjiW//mSlSQgVQ/L8I5eqWe8uP/EEgoYah5GaLdYWVV0cUkiFCFZPDlkZJ/nTd0VzgGzdoYVEKG3NtDAc2M6yatvFtZ327TbE5oMmd0WcW6fyA2LM241NeDR0NreDgLDW+sTNc68qVm21PyMWUO80JvLvXyLqZaMlR7OEGMmJeQovn0k6P8jmuZffjLqwdqRPMKlPsqVpWG9Q7qnpYmp5l2ahooExubKf2gWcx0IKnRg48dgOcwqX7HLC68YARouZh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:22:39.1688 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90760030-2e9e-48e7-4237-08df5ca567e5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE941.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6301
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Turn the slices off in two steps: the ENC and DEC slices first, then
the base slice alone. A single TurnOffNve with every slice set removes
the NVE power rail, and a later TurnOnNve does not always bring it back.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v13:
- use 96 feature bits on this SMU (NVE DPM is bit 67) and read the
  enabled mask by that count; size the allowed-mask array in
  smu_v15_0_set_allowed_mask() for SMU_FEATURE_MAX bits
v4:
- clear the feature mask before it is filled

 .../inc/pmfw_if/smu15_driver_if_v15_0_0.h     | 13 +--
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h   |  3 +
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h  |  6 +-
 .../gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c    |  2 +-
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c  | 94 +++++++++++++++++--
 5 files changed, 102 insertions(+), 16 deletions(-)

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
index 6b1bff539f11..8b171013f9e5 100644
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
index facb7ddf904c..12ad2898667f 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
@@ -65,6 +65,9 @@
 #define SMU_15_0_UMD_PSTATE_SOCCLK 678
 #define SMU_15_0_UMD_PSTATE_FCLK 1800
 
+/* NVE DPM is bit 67 on 15.0.5. */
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
@@ -338,12 +346,39 @@ static int smu_v15_0_0_update_table(struct smu_context *smu,
 	return 0;
 }
 
+static void smu_v15_0_5_init_nve_levels(struct smu_context *smu)
+{
+	DpmClocks_t_v15_0_5 *t = smu->smu_table.clocks_table;
+	/* Slice order matches PMFW: NVEClk1 = ENC, NVEClk2 = DEC, NVEClk3 = base. */
+	const uint32_t *clk[SMU_NVE_NUM_SLICES] = {
+		t->NVEClk1Clocks, t->NVEClk2Clocks, t->NVEClk3Clocks,
+	};
+	const uint8_t lvl[SMU_NVE_NUM_SLICES] = {
+		t->NumNVEClk1LevelsEnabled, t->NumNVEClk2LevelsEnabled,
+		t->NumNVEClk3LevelsEnabled,
+	};
+
+	/* SMU 15.0.5: NVEClk1 = ENC, NVEClk2 = DEC, NVEClk3 = base */
+	static const uint8_t slot[SMU_NVE_NUM_SLICES] = {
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
@@ -576,7 +611,8 @@ static int smu_v15_0_0_read_sensor(struct smu_context *smu,
 static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,
 					struct smu_feature_bits *feature_mask)
 {
-	uint32_t out[2];
+	uint32_t out[SMU_15_0_5_FEATURE_NUM / 32] = {};
+	unsigned int nbits = smu->smu_feature.feature_num;
 	int ret;
 
 	if (!feature_mask)
@@ -584,12 +620,13 @@ static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,
 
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
@@ -1250,6 +1287,7 @@ static int smu_v15_0_0_emit_clk_levels(struct smu_context *smu,
 {
 	int i, idx, ret = 0, size = *offset;
 	uint32_t cur_value = 0, value = 0, count = 0;
+	struct smu_dpm_table *table;
 	uint32_t min, max;
 
 	switch (clk_type) {
@@ -1292,6 +1330,18 @@ static int smu_v15_0_0_emit_clk_levels(struct smu_context *smu,
 					      cur_value == value ? "*" : "");
 		}
 		break;
+	case SMU_NVECLK1:
+	case SMU_NVECLK2:
+	case SMU_NVECLK3:
+		/* PMFW reports no NVE clock, so no level is marked as current. */
+		table = smu_nve_clk_table(&smu->nve_slices, clk_type);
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
@@ -1702,6 +1752,28 @@ static int smu_v15_0_common_get_dpm_table(struct smu_context *smu, struct dpm_cl
 	return 0;
 }
 
+/*
+ * A single turn-off of all slices removes the NVE power rail, and a later
+ * turn-on does not always bring it back. Turn off the ENC and DEC slices
+ * first, then the base slice alone.
+ */
+static int smu_v15_0_5_set_nve_slices(struct smu_context *smu, uint32_t mask,
+				      bool on, const uint32_t *mhz)
+{
+	uint32_t rest = mask & ~AMD_NVE_SLICE_BASE;
+	int ret;
+
+	if (on || !(mask & AMD_NVE_SLICE_BASE) || !rest)
+		return smu_v15_0_set_nve_slices(smu, mask, on, mhz);
+
+	ret = smu_v15_0_set_nve_slices(smu, rest, false, mhz);
+	if (ret)
+		return ret;
+	smu->nve_slices.on &= ~rest;
+
+	return smu_v15_0_set_nve_slices(smu, AMD_NVE_SLICE_BASE, false, mhz);
+}
+
 static const struct pptable_funcs smu_v15_0_0_ppt_funcs = {
 	.check_fw_status = smu_v15_0_check_fw_status,
 	.check_fw_version = smu_cmn_check_fw_version,
@@ -1729,6 +1801,9 @@ static const struct pptable_funcs smu_v15_0_0_ppt_funcs = {
 	.set_gfx_power_up_by_imu = smu_v15_0_set_gfx_power_up_by_imu,
 	.dpm_set_vpe_enable = smu_v15_0_0_set_vpe_enable,
 	.dpm_set_umsch_mm_enable = smu_v15_0_0_set_umsch_mm_enable,
+	.dpm_set_nve_slices = smu_v15_0_5_set_nve_slices,
+	.set_nve_soft_min = smu_v15_0_set_nve_soft_min,
+	.set_nve_soft_max = smu_v15_0_set_nve_soft_max,
 	.get_dpm_clock_table = smu_v15_0_common_get_dpm_table,
 };
 
@@ -1758,5 +1833,8 @@ void smu_v15_0_0_set_ppt_funcs(struct smu_context *smu)
 	smu->is_apu = true;
 	smu->smc_driver_if_version = SMU15_DRIVER_IF_VERSION_SMU_V15_0;
 
+	if (amdgpu_ip_version(smu->adev, MP1_HWIP, 0) == IP_VERSION(15, 0, 5))
+		smu_feature_init(smu, SMU_15_0_5_FEATURE_NUM);
+
 	smu_v15_0_0_init_msg_ctl(smu);
 }
-- 
2.55.0.193.g27ea71069a

