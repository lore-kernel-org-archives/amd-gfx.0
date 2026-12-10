Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EAA606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 12:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1l9XftZQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D63B10E411;
	Thu, 10 Dec 2026 12:46:20 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012058.outbound.protection.outlook.com [40.107.209.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7912B10E411
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 12:46:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qPc6xgRFxFtvKVH9g9ZYLnPUFnkyvpbrNtTEfkK4SajV5aeuV/xZecSmVlSsMxzI4t1JEwVYu4ThjCACUf0t2RGm/BAOPLNYxvt6scv/H4o8uiSdxjuYjRH3hmT7Nc13/v8ysF9NbZER6CEvR13SquijiO0sxxLNXz3xNYdq6W07y5pZDfvWwC8ekclXd0mKowOqeSCEx8KtwS0kdePxMna0W1RnL6aM/Tyq3SgzW1YbYgwQi5EJWYRQtmed4gBTANsdmd7m0UPWseKch5FVH2T0w2lgXO3ii+ph+i1dzM4VAKLVPXqLvAaGoc4xCMu0VvcOJ9cKkMJCfOZRVyCJcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9slTYCSkpVwWof8GOpCmF/ffsK1Un4ZVyN8/+kn8tYQ=;
 b=eAgbHg/+4nliqk4bq19M+2ozHCMjJ48vGVwT6UELCKpK6iAbrcXyhots4WQJzW1hO8qh6D8AHodCuHWfYSfQr1vmiSmNzD8PbV1sgZZBJLbr2rTnav7MSh+zt7ip0CuKaKanMzth9m7jbsOVJplM7qD0hYUYZMmI2Gf1CqNddCOUBMKYgUflSGntSbkHewkvMGF22VIgye3HukUqbzFaE0RhQuhlyaAKrks/hjj+ymAY2K7tU7gFPhRj+2HCOh/2cq99xbFlXn3ZplyscLUda3OmwCFC4TCfaZcQ+LhEFD8/i3UWFQaaB5pxAiidTmk6XXvvljsUIFZc5h9EB1LsBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9slTYCSkpVwWof8GOpCmF/ffsK1Un4ZVyN8/+kn8tYQ=;
 b=1l9XftZQSl5OMw2KTPB+o/bitGSAR30EHHZKv83Im665f51qb+cQjUefotbCy6LW4Qt/l0UK/qIzBZXCHKWv0qgnf3LL4O3Rw8deRXGesBEmBNTcBjw0TsBxUlqd7g8IpldSauTF1wHCie+89mD+cGNBBRHXxXms7TKKY7sW6lY=
Received: from CY8PR19CA0032.namprd19.prod.outlook.com (2603:10b6:930:6::23)
 by BY5PR12MB4289.namprd12.prod.outlook.com (2603:10b6:a03:204::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 10 Dec
 2026 12:46:08 +0000
Received: from CY8PEPF00000054.namprd05.prod.outlook.com
 (2603:10b6:930:6:cafe::8e) by CY8PR19CA0032.outlook.office365.com
 (2603:10b6:930:6::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 12:46:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY8PEPF00000054.mail.protection.outlook.com (10.167.247.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 12:46:08 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 06:46:05 -0600
Received: from LNXAMD-Kenneth.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 06:46:04 -0600
From: Kenneth Feng <kenneth.feng@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Kevin.Wang@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
Subject: [PATCH] drm/amd/pm: send EnableAudioStutterWA on smu
 13.0.0/13.0.7/14.0.2/14.0.3
Date: Thu, 10 Dec 2026 20:45:59 +0800
Message-ID: <20261210124559.3554698-1-kenneth.feng@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000054:EE_|BY5PR12MB4289:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f2d98ab-0fbd-4195-1c7b-08df56bb8fe7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|82310400026|36860700016|18002099003|3023799007|56012099006|11063799006|10067099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022113327099003|261021123027099003|261022105027099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: MWLOT0K6LzarEAUzBT6G2zCXSJYIM9nNuQZSJxe+cLoC3yIUGjbbJNL92jg3swtFE8go+ARXuiQy3/VegDsodGyLHFXoZbTutx3fEsyr6cBVKf9emdGP9yKmHQ7rFbkMx84KrncGbifHa9aT8XrhGVBbYP4xUemFqPNS0QgmYH7HGISvcFbBsIRzrRcGQBShY6iPE87c2qcQpmF+wkFaBCTVNUZh0Y3F1cdjxr+CG3aSEziuyl0E7zgZa+ClrThNRlo8PB6gR+E/8C9KOtvJTR9dox2xSdpGfL8EmTHidia6nZcdE896xm9YW/0H48kKAvIK3CVw7jSEjrdwoYzaNJeAQIqDhh0nsp8Bp95wDxarGjhq/bAEmKjPncfEIdswSL3fLMT67KeocjIvVL5gYz52oUUj9fTIMc6mlK8XXC5f6b3DqfoUVBF+aHkrYDDSmgYaS6kPGqQqWlI1cm0zxMRDgmI4DxtaehyoTETqzvCM+FhJbqsaNDNXHdeJWyjNEvj1Cmtz9Go2JNq+cCAGeAPW98+6K6H98SMYhHC5YiIwOraYpXZmil8oXPHoMF0Oia6jX2iwDW4KRoRcpMpI4j1WVFA9nk3uylmEimc1COdtfMyQBuQpWbN9zyrXgUxgyrMTrewT98yu9yWQvo/fpA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(82310400026)(36860700016)(18002099003)(3023799007)(56012099006)(11063799006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022113327099003)(261021123027099003)(261022105027099003)(261009223027099003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2tOukjorw81ZecL00Uy0bjzRBfGsZIUYDbJ0aZl1yDBUiKEiWKSlgTUAKFO9k2gapPBH8Lxg8UdGijZLXIfO1lb+VDaHCUh6Ngd9SF7z1uf2gCPXcqZ8m/FN2A/EeINc2glgpSBi0/0TPA5v2OdOCL8gjBVI45qgcfqp7Y1c46qoJag/HEwpCXAEufCZrfVY2meWgCA/WTqNdM41Nlnq6jv7ndewoidObe0wYNWsJ60gzWaUWfoRtCObs2IMEZJuOeyxoBm+QTJYMtJjqSmNkzqt7QTQvdyEdXtVuH3ZR6zVpW8bWzVHQiHaUuevEqcJVrrS0S+YtMSaw6lVBJeLxaMK2Yv5KOw8MkG+7YIHdIHcEIXRW8twArRdHivhpKKChvXzmn5PjYt/UfTpI/FQn6J/V6kD9eQ6lvk1+V/IaKMXyxCASMGfNdL2M0npZn0H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:46:08.2186 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f2d98ab-0fbd-4195-1c7b-08df56bb8fe7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF00000054.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4289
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

audio fifo underrun workaround

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/5949
Signed-off-by: Kenneth Feng <kenneth.feng@amd.com>
---
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h  |  3 ++-
 .../drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c  | 23 +++++++++++++++++++
 .../drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c  | 23 +++++++++++++++++++
 .../drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c  | 23 +++++++++++++++++++
 4 files changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
index 31b4ef025351..74156cdfd41d 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
@@ -307,7 +307,8 @@
 	__SMU_DUMMY_MAP(SetSoftMinGl2clk), \
 	__SMU_DUMMY_MAP(GetSystemMetricsVersion), \
 	__SMU_DUMMY_MAP(SetNpmLimit), \
-	__SMU_DUMMY_MAP(PrepareNodeForUnload),
+	__SMU_DUMMY_MAP(PrepareNodeForUnload), \
+	__SMU_DUMMY_MAP(EnableAudioStutterWA),
 
 #undef __SMU_DUMMY_MAP
 #define __SMU_DUMMY_MAP(type)	SMU_MSG_##type
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
index 1a02ba70d300..21bd1aee02fc 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_0_ppt.c
@@ -171,6 +171,7 @@ static struct cmn2asic_msg_mapping smu_v13_0_0_message_map[SMU_MSG_MAX_COUNT] =
 	MSG_MAP(AllowGpo,			PPSMC_MSG_SetGpoAllow,           0),
 	MSG_MAP(AllowIHHostInterrupt,		PPSMC_MSG_AllowIHHostInterrupt,       0),
 	MSG_MAP(ReenableAcDcInterrupt,		PPSMC_MSG_ReenableAcDcInterrupt,       0),
+	MSG_MAP(EnableAudioStutterWA,		PPSMC_MSG_EnableAudioStutterWA,        0),
 	MSG_MAP(DALNotPresent,		PPSMC_MSG_DALNotPresent,       0),
 	MSG_MAP(EnableUCLKShadow,		PPSMC_MSG_EnableUCLKShadow,            0),
 };
@@ -2985,6 +2986,27 @@ static int smu_v13_0_0_set_df_cstate(struct smu_context *smu,
 					       NULL);
 }
 
+static int smu_v13_0_0_post_init(struct smu_context *smu)
+{
+	struct amdgpu_device *adev = smu->adev;
+	int ret;
+
+	if (amdgpu_sriov_vf(adev))
+		return 0;
+
+	/*
+	 * Audio stutter may be observed when PMFW puts the memory clock
+	 * into its low power states. Ask PMFW to apply the workaround
+	 * once, right after the SMU is brought up.
+	 */
+	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioStutterWA,
+					      1, NULL);
+	if (ret)
+		dev_err(adev->dev, "Failed to enable audio stutter workaround!\n");
+
+	return ret;
+}
+
 static void smu_v13_0_0_set_mode1_reset_param(struct smu_context *smu,
 						uint32_t supported_version,
 						uint32_t *param)
@@ -3380,6 +3402,7 @@ static const struct pptable_funcs smu_v13_0_0_ppt_funcs = {
 	.enable_gfx_features = smu_v13_0_0_enable_gfx_features,
 	.set_mp1_state = smu_v13_0_0_set_mp1_state,
 	.set_df_cstate = smu_v13_0_0_set_df_cstate,
+	.post_init = smu_v13_0_0_post_init,
 	.send_hbm_bad_pages_num = smu_v13_0_0_smu_send_bad_mem_page_num,
 	.send_hbm_bad_channel_flag = smu_v13_0_0_send_bad_mem_channel_flag,
 	.gpo_control = smu_v13_0_gpo_control,
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c
index fcc7646fb55f..e19ff0d8ed7a 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_7_ppt.c
@@ -151,6 +151,7 @@ static struct cmn2asic_msg_mapping smu_v13_0_7_message_map[SMU_MSG_MAX_COUNT] =
 	MSG_MAP(OverridePcieParameters,		PPSMC_MSG_OverridePcieParameters,      0),
 	MSG_MAP(ReenableAcDcInterrupt,		PPSMC_MSG_ReenableAcDcInterrupt,       0),
 	MSG_MAP(AllowIHHostInterrupt,		PPSMC_MSG_AllowIHHostInterrupt,       0),
+	MSG_MAP(EnableAudioStutterWA,		PPSMC_MSG_EnableAudioStutterWA,        0),
 	MSG_MAP(DramLogSetDramAddrHigh,		PPSMC_MSG_DramLogSetDramAddrHigh,      0),
 	MSG_MAP(DramLogSetDramAddrLow,		PPSMC_MSG_DramLogSetDramAddrLow,       0),
 	MSG_MAP(DramLogSetDramSize,		PPSMC_MSG_DramLogSetDramSize,          0),
@@ -2793,6 +2794,27 @@ static int smu_v13_0_7_set_df_cstate(struct smu_context *smu,
 					       NULL);
 }
 
+static int smu_v13_0_7_post_init(struct smu_context *smu)
+{
+	struct amdgpu_device *adev = smu->adev;
+	int ret;
+
+	if (amdgpu_sriov_vf(adev))
+		return 0;
+
+	/*
+	 * Audio stutter may be observed when PMFW puts the memory clock
+	 * into its low power states. Ask PMFW to apply the workaround
+	 * once, right after the SMU is brought up.
+	 */
+	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioStutterWA,
+					      1, NULL);
+	if (ret)
+		dev_err(adev->dev, "Failed to enable audio stutter workaround!\n");
+
+	return ret;
+}
+
 static bool smu_v13_0_7_wbrf_support_check(struct smu_context *smu)
 {
 	return smu->smc_fw_version > 0x00524600;
@@ -3040,6 +3062,7 @@ static const struct pptable_funcs smu_v13_0_7_ppt_funcs = {
 	.mode1_reset = smu_v13_0_7_mode1_reset,
 	.set_mp1_state = smu_v13_0_7_set_mp1_state,
 	.set_df_cstate = smu_v13_0_7_set_df_cstate,
+	.post_init = smu_v13_0_7_post_init,
 	.gpo_control = smu_v13_0_gpo_control,
 	.is_asic_wbrf_supported = smu_v13_0_7_wbrf_support_check,
 	.enable_uclk_shadow = smu_v13_0_enable_uclk_shadow,
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
index 6459d5b7ed9b..8dac4bd28bd9 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_2_ppt.c
@@ -150,6 +150,7 @@ static struct cmn2asic_msg_mapping smu_v14_0_2_message_map[SMU_MSG_MAX_COUNT] =
 			    PPSMC_MSG_SetBadMemoryPagesRetiredFlagsPerChannel,   0),
 	MSG_MAP(AllowIHHostInterrupt,		PPSMC_MSG_AllowIHHostInterrupt,       0),
 	MSG_MAP(ReenableAcDcInterrupt,		PPSMC_MSG_ReenableAcDcInterrupt,       0),
+	MSG_MAP(EnableAudioStutterWA,		PPSMC_MSG_EnableAudioStutterWA,        0),
 };
 
 static struct cmn2asic_mapping smu_v14_0_2_clk_map[SMU_CLK_COUNT] = {
@@ -2221,6 +2222,27 @@ static int smu_v14_0_2_enable_gfx_features(struct smu_context *smu)
 		return -EOPNOTSUPP;
 }
 
+static int smu_v14_0_2_post_init(struct smu_context *smu)
+{
+	struct amdgpu_device *adev = smu->adev;
+	int ret;
+
+	if (amdgpu_sriov_vf(adev))
+		return 0;
+
+	/*
+	 * Audio stutter may be observed when PMFW puts the memory clock
+	 * into its low power states. Ask PMFW to apply the workaround
+	 * once, right after the SMU is brought up.
+	 */
+	ret = smu_cmn_send_smc_msg_with_param(smu, SMU_MSG_EnableAudioStutterWA,
+					      1, NULL);
+	if (ret)
+		dev_err(adev->dev, "Failed to enable audio stutter workaround!\n");
+
+	return ret;
+}
+
 static void smu_v14_0_2_init_msg_ctl(struct smu_context *smu)
 {
 	struct amdgpu_device *adev = smu->adev;
@@ -3098,6 +3120,7 @@ static const struct pptable_funcs smu_v14_0_2_ppt_funcs = {
 	.enable_gfx_features = smu_v14_0_2_enable_gfx_features,
 	.set_mp1_state = smu_v14_0_2_set_mp1_state,
 	.set_df_cstate = smu_v14_0_2_set_df_cstate,
+	.post_init = smu_v14_0_2_post_init,
 #if 0
 	.gpo_control = smu_v14_0_gpo_control,
 #endif
-- 
2.43.0

