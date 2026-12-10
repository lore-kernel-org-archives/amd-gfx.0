Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754E9606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pvcfJu4L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0672910FA10;
	Thu, 10 Dec 2026 04:28:22 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011022.outbound.protection.outlook.com
 [40.93.194.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9007110EC68
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:28:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fErP+ujI5sgCXXERk2tW5R1KgBjai4TgN8fOS2vxxtIDUL9uDmcjqrB0RTAYcCHUcsmSs7lLuvWIv91pDzPSnk66SFqibPnbxJCk+6jt/Q+fp0p8WwUPszRr47qPAMF+163FUwfkDtk23JEqDfHj7OBcUp1zpJCWWmokGtkcSxeMD4RT1cykHim6NTlo6iQfFBAejUx/the58l5PetmgFq5tmzJR2yBMDRTY+BvrbUh+Q6kqgU2mZbTXxdjKTUGsLpg3XFFZ54hyJ2obXg5wHnqtf5lD7REKzp2SVplSb7zjiTVe5ySQS1a5ZNHOxu+Wpk29XVcA4hlNhEMiQDLeYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8JgKogfJhimwkjAfeGKrTuFCCH9aJjKwR5x45myB6hI=;
 b=cJei2uSGGc8OOfOYNpTW2Yd38UZftLhk/iGyj9ITpspdK0x28pySRiWB6stdm3f+FC29tIueQr1jShMHEd5Wyr+9GR1RyR5QF3F23dQIgZ/3WbkrZkUFjzBWkI7uPRLnDowxQPZuYsYFrb22J2FA3UfHrWu9Wc8KmKj2zXMswbKjYDC2+d/HtBk1P4EnVr2I2rpQKvOVzuuk1p0jHQ1Rovbr6d+GCSSZi9spYHbYNr/oneME/7VcJUGu+VCWmsvTx2V+PpjXK3c1HX/mwrNT9PLAiWB+woBCkUmqIabo7F0F1Go2muRhN7wstk+5XYpDsGEM+tG1DH0Qk10LhD/wQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8JgKogfJhimwkjAfeGKrTuFCCH9aJjKwR5x45myB6hI=;
 b=pvcfJu4Lnn+LQCc81qRv4PgdPAXo9pB4/dxgpcu+k0kyJvOjC0duSOKvcvFlxaqwuJ6w8zdgx9i/YoxtlEXTtEN9QXmbsm/fkTvRFOvCnLNyj3TN3pXa235V+8ey/qXXgCmVVOkEqEHwOopuaVB4eLasD0UOKvlu71Y9EYRHwLI=
Received: from LV3P221CA0039.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c9::10)
 by SA1PR12MB999230.namprd12.prod.outlook.com (2603:10b6:806:4de::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 04:28:11 +0000
Received: from BN2PEPF0000A895.namprd04.prod.outlook.com
 (2603:10b6:408:2c9:cafe::1e) by LV3P221CA0039.outlook.office365.com
 (2603:10b6:408:2c9::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 04:28:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A895.mail.protection.outlook.com (10.167.248.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 04:28:11 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 22:28:08 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>,
 Suresh Guttula <suresh.guttula@amd.com>
Subject: [PATCH v2 2/9] drm/amd/pm: add NVE slice power control for SMU 15.0.5
Date: Wed, 9 Dec 2026 23:27:34 -0500
Message-ID: <20261210042743.1253273-3-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261210042743.1253273-1-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A895:EE_|SA1PR12MB999230:EE_
X-MS-Office365-Filtering-Correlation-Id: c9f411a8-9563-41d8-01d9-08df5675ffae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|82310400026|1800799024|36860700016|11063799006|6133799003|261021123027099003|261021121427099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: WwxITG9XDc6PPDPPCXUq2+sfBJOCwty6qQ77YsLR7l/IYQfsp1ubVHhiNVp2wAvROZFJU8VOS658+AbQts6SkeceMbjJA2Mlc+Omwt2ziDc5Vlde7JnCA+yhp2LMqBY+sk9DGsbROVLcEZ5a6KgpbbRkTDRpKMzfiiRDdBL402+eVNJ29dtErzXY+oWuBNWTemSy99eIwkmmKw+EjXP9UnaLnS+XSr5iUBAg7N8FXVhDjKSnCEQUIZTChUgA56AuXCbpPOcXfARqI0MctSjnxTVquK1LBOnXuIXe8qcGhhn71C9/DxQFfPqXnPz708NaPpw0FEoV6jAOKgKtifH8dk+n3Z+jyVWxvckSj92RPj3u3SNqnWOhf4D9oEgKVMbWMYXPrVQl5juJgI7dkJ+Y7fNVv8PMxjxyuY/XvXVDBTcE/jrlDO2Lw5EOB+7RyyuAh5Vu7KXSC3U5DhpvpgfzSL3kIUkGDmyNbwlbhIhwq4FC0qEjtNDW18xH0bB1yV6uj1g5eE0XDT85NjxOwIu+KARiV1C4h0mpq2FNoP6OCIQD0limKgcvQQk9I0lhGUkn99/YSMnvLg8UrQ0aKfKFZ4meHI9L97vWlEkKxI0Va6LMhKIYeXUmVx2gwE1/RSKTnfL72RqOSKlQgSYxfO3SLU06RSZgvkFh45fOsssNgcrsFIb0Wpey4onTcat1qy8GTOoZrbVj51iKscS4zKQxOQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mBY432N5KLJj9B3MOekR4J2VcmpMOU2Z+W3nFCn9f7HxU53/uG7OZ/7OSWH5nySi3fGWqvYsTIaVl1aqbf+SvjeIG5oCvHAsJiBabAgDBRxpS2rmFEC86JugZlmWJuqlXm7JmddJgs6AesASKXJZrFHy2kPmV3N5+3iG42fdw46RqWBR4+ukAf2Y9XwHGuJDCSFWOQGILG/JfFbAO+75rOMtlgAIOSwuf2MqqUi2j5VfX0VUlWoXXxV1IrPLRrckvoIrag1kBNq6x6pae0pBZO+zH9j1eimo6D0Tkpxuejkqi/PHVqTwSLOsJCd73QxOe2/RnkMpauwCtIOR08g7gGs8J6c2euySUyE5Sm/Q6Z8XZj9s15oZcURQMaiLyJ4hkb5Oe4M2eL0NA2aF0V9NORnYgLK7EmDD0rgw5V5R3dWV0n3jdilwEg6zKURwbS2F
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:28:11.0217 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c9f411a8-9563-41d8-01d9-08df5675ffae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A895.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999230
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

