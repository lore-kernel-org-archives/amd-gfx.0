Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54107606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mxc1caaw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC61E1126A8;
	Wed,  9 Dec 2026 21:00:35 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013036.outbound.protection.outlook.com
 [40.93.201.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7F0C10E8CA
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:00:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=USdgAt07WazwxWwQl/VJVQ2mbZBoRR44nFXQ869AWN97Qj+2woBHAoyqiHkcstY5RjX6PAnlFz+/e93TwJJBwO9SEYotaVJgCLvc8JJGl6h2//KmFS1AXDNLOZZtuNjKmeln2f98W/2t4L63Ddl4e4hp0Ulkhhru3rfWgLTbp+mdEDGSbyp6K0mnR6K2LV4kAae1xABlnVnVQAfm7xX8zScJTH29jVe6i8CUNThA6KW0XQ5sHDk5p85eZ7ccVBz+kyMNs/woGpB5UwndqHv+WF5YCOPEbbWNC54ZZvjNO3AK5Yvo0bAAF+R1gFlEwMJWs9cKKSexWQ44Lgo89PcAsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8JgKogfJhimwkjAfeGKrTuFCCH9aJjKwR5x45myB6hI=;
 b=PIA5hje33GsqapGZxO8DtIJeApkMYPL9MHsibpJ6nME5ShEAtIrE5tWCgiCaSaAcB2IArIRE2PfXk7oxyWYDnpXZp00YkjxJatlni903AJ6cOeop/t3I2h84sQKTpS0U2hAKCsHuUovPcWDyNFW7OYBgNYJ4W4RhkYRUAs+MXsBlSBvBK4ZMpP+G6H1H3wEEtauVjHQuzw5Xkjw93U/o74ekt4dQWaDPCULiQUyEVb1geclxUxNv73S+o2nXk5uEQ/sxhZqzxwdZ1D3O6sVUXGFk5hlscQ6ny+gUJuBBdmQQ0Q2GZHuC3oUiVu0raFJ8Yz3H3mIAb39sNQ+WtylBbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8JgKogfJhimwkjAfeGKrTuFCCH9aJjKwR5x45myB6hI=;
 b=mxc1caaw1Bun5RTaWKg5Ako77TLecT+L82jyez+z0CEFHstFKLyM31gOz3wwUe5KDTrD9xRohezU/ASXJZxoYvO28TsHeSDdQyUxNagqS6sqKQacelhNB2HZq14KcwIxepPc7yoqbRG9vfCcVF8ahdFLl2uVFrwLA/+2T51QiPs=
Received: from CH0PR03CA0061.namprd03.prod.outlook.com (2603:10b6:610:cc::6)
 by SJ0PR12MB7006.namprd12.prod.outlook.com (2603:10b6:a03:486::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:00:26 +0000
Received: from CH3PEPF00024580.namprd04.prod.outlook.com
 (2603:10b6:610:cc:cafe::1d) by CH0PR03CA0061.outlook.office365.com
 (2603:10b6:610:cc::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 21:00:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF00024580.mail.protection.outlook.com (10.167.252.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 21:00:25 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 15:00:23 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>,
 Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH 2/9] drm/amd/pm: add NVE slice power control for SMU 15.0.5
Date: Wed, 9 Dec 2026 15:59:57 -0500
Message-ID: <20261209210007.564033-3-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261209210007.564033-1-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF00024580:EE_|SJ0PR12MB7006:EE_
X-MS-Office365-Filtering-Correlation-Id: 209fa922-60af-4880-7bf6-08df563772bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|261021123027099003|56012099006|261021121427099003|261028144727099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: EQsyfFxh6gJbr9Vfzqf7BFKXw22mUjNGyTNrbjm+kZmyWqZEAUMf3hHDW7B0OwDDlsjhWZRLHIFfSsasvoVXyluc0oZk9rqTxes4EGYKvcSQNomQ7rr55LyjzMJoP82A5AfE8XJ09x5VIA636IJ7d97nUiujKq6UEUJdLrtua5If4JAkAmI/dRItpRvDT6W1Ar9VcnKX7+OQjeF+hfW2GuqvoPjSB1qV2x1DMSx29dVExMt8g8i+UPeEWGbGLpW/FtV7JS3ENOmm7Nua+c4B8gihk1dgA5dkNjWzjhmnWnHdUDHhUIl0Ktww0WU8EcBfWRZR+HkjExeka345DaWChAqDe/Wn12Bg6Dj8uTnWrdmxQZn8Ea06ITRE6bAmbgx6VkKBzVbd6GvDEWoBTZj4aHaIVzE/pgWInRh7w9ymDCCWZ5oTfm54MF9PcKInDciyctGGhQ6n0zVof4gz/yk/hr3Iv6a69VPlbACuMPCIDEWGe1/9Ldmev+ghgjIgn9mzisUs9YnYsxIIuhZBGKGcCIKT8IH9DI+T63OeBrgSNTBTExQnvor1vQw5VLh01uWt91XJVgauCm7er8YvafVIe1MY6wAZJYt8sJKVFT/V4SNE710cjBTrzZPqor0d5qGklZZYpNR4mK/C8SaODKuI+N7NH8AAwx2+q0/QMVnUUG2oBoSGDEIpwLHamygdXGDrfb3Rp5iItwi/qX7YaaHwzg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261021123027099003)(56012099006)(261021121427099003)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SAjgy9GqVQ+PGVk+/DwWF+734L9rTE7exHDNpoC3nHs7fG9SoWceaI1GiLHOZwsLbqkyCfk5aYa8seIyOOtrY/2J9MhgQWcBjzC1fyjuExknmvT33dyC+zuo6mroNsQqupKwI2u9anTXrW/AnJQF5Pc+syYGLpg9D6C7cZiCYM0EfDS+E2BDtrbAQJtLNkZZEZGpE/RMpZiG621TcJFxC2Dpr5Rf3lUmwCB9TeFvBPtoZFDuSeZ6W2hQfSDbIiYCCKKjvN/OL7aPQucno2ubfwwoKlu7ffMzj+tfzTla++AkXXiaGIbi6jKZj0x6tFwy575rO4TZ/0MCnswwb52qTqsQyA2YvCrg4YlTP/iE1pvmbXn/HkxoSfGO/eSn2Dybc277KvILb7jnpBKgm9W/WYmUUQI22/8INSXZjmuieeMBtRUOgpZSbD9S0jQqjzgt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:00:25.7481 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 209fa922-60af-4880-7bf6-08df563772bc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF00024580.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7006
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
the driver info table. NVE DPM is bit 67 of the feature mask, so read
three dwords of it.

Turn the slices off in two steps: the ENC and DEC slices first, then
the base slice alone. A single TurnOffNve with every slice set removes
the NVE power rail, and a later TurnOnNve does not always bring it back.

Signed-off-by: Suresh Guttula <suresh.guttula@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
 .../inc/pmfw_if/smu15_driver_if_v15_0_0.h     | 13 +--
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_pmfw.h   |  3 +
 .../pm/swsmu/inc/pmfw_if/smu_v15_0_0_ppsmc.h  |  6 +-
 .../drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c  | 90 +++++++++++++++++--
 4 files changed, 98 insertions(+), 14 deletions(-)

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
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
index facb7ddf904c..26af232251b1 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c
@@ -125,6 +125,10 @@ static struct cmn2asic_msg_mapping smu_v15_0_0_message_map[SMU_MSG_MAX_COUNT] =
 	MSG_MAP(GetMetricsTableVersion,         PPSMC_MSG_GetMetricsTableVersion,		1),
 	MSG_MAP(GetMetricsTableLogSample,       PPSMC_MSG_GetMetricsTableLogSample,		1),
 	MSG_MAP(GetMetricsTableLogDramAddr,     PPSMC_MSG_GetMetricsTableLogDramAddr,	1),
+	MSG_MAP(TurnOnNve,                      PPSMC_MSG_TurnOnNve,				1),
+	MSG_MAP(TurnOffNve,                     PPSMC_MSG_TurnOffNve,				1),
+	MSG_MAP(SetSoftMinNve,                  PPSMC_MSG_SetSoftMinNve,			1),
+	MSG_MAP(SetSoftMaxNve,                  PPSMC_MSG_SetSoftMaxNve,			1),
 };
 
 static struct cmn2asic_mapping smu_v15_0_0_feature_mask_map[SMU_FEATURE_COUNT] = {
@@ -157,6 +161,7 @@ static struct cmn2asic_mapping smu_v15_0_0_feature_mask_map[SMU_FEATURE_COUNT] =
 	FEA_MAP(CPPC),
 	FEA_MAP(DF_CSTATES),
 	FEA_MAP(ATHUB_PG),
+	[SMU_FEATURE_DPM_NVE_BIT] = {1, FEATURE_NVE_DPM_BIT},
 };
 
 static struct cmn2asic_mapping smu_v15_0_0_table_map[SMU_TABLE_COUNT] = {
@@ -338,12 +343,39 @@ static int smu_v15_0_0_update_table(struct smu_context *smu,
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
@@ -576,20 +608,26 @@ static int smu_v15_0_0_read_sensor(struct smu_context *smu,
 static int smu_v15_0_0_get_enabled_mask(struct smu_context *smu,
 					struct smu_feature_bits *feature_mask)
 {
-	uint32_t out[2];
+	uint32_t out[3] = {};
+	unsigned int nbits = SMU_FEATURE_NUM_DEFAULT;
+	size_t nout = 2;
 	int ret;
 
 	if (!feature_mask)
 		return -EINVAL;
 
+	/* On 15.0.5 NVE DPM is bit 67: read the first three dwords of the feature mask. */
+	if (amdgpu_ip_version(smu->adev, MP1_HWIP, 0) == IP_VERSION(15, 0, 5)) {
+		nout = 3;
+		nbits = nout * 32;
+	}
+
 	ret = smu_cmn_send_smc_msg_with_params(smu,
 					       SMU_MSG_GetEnabledSmuFeatures,
-					       NULL, 0, out,
-					       ARRAY_SIZE(out));
+					       NULL, 0, out, nout);
 
 	if (!ret)
-		smu_feature_bits_from_arr32(feature_mask, out,
-					    SMU_FEATURE_NUM_DEFAULT);
+		smu_feature_bits_from_arr32(feature_mask, out, nbits);
 
 	return ret;
 }
@@ -1250,6 +1288,7 @@ static int smu_v15_0_0_emit_clk_levels(struct smu_context *smu,
 {
 	int i, idx, ret = 0, size = *offset;
 	uint32_t cur_value = 0, value = 0, count = 0;
+	struct smu_dpm_table *table;
 	uint32_t min, max;
 
 	switch (clk_type) {
@@ -1292,6 +1331,18 @@ static int smu_v15_0_0_emit_clk_levels(struct smu_context *smu,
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
@@ -1702,6 +1753,28 @@ static int smu_v15_0_common_get_dpm_table(struct smu_context *smu, struct dpm_cl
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
@@ -1729,6 +1802,9 @@ static const struct pptable_funcs smu_v15_0_0_ppt_funcs = {
 	.set_gfx_power_up_by_imu = smu_v15_0_set_gfx_power_up_by_imu,
 	.dpm_set_vpe_enable = smu_v15_0_0_set_vpe_enable,
 	.dpm_set_umsch_mm_enable = smu_v15_0_0_set_umsch_mm_enable,
+	.dpm_set_nve_slices = smu_v15_0_5_set_nve_slices,
+	.set_nve_soft_min = smu_v15_0_set_nve_soft_min,
+	.set_nve_soft_max = smu_v15_0_set_nve_soft_max,
 	.get_dpm_clock_table = smu_v15_0_common_get_dpm_table,
 };
 
-- 
2.55.0.193.g27ea71069a

