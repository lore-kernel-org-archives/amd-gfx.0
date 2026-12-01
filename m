Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13930606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=446+ooXX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A027C10FC35;
	Tue,  1 Dec 2026 19:03:52 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010021.outbound.protection.outlook.com [52.101.56.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E47A10FC03
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XqXL0PO4lGYTcToG3W+1SDkYr3xFDjzrH5c83lK/jBWJqdMwsdcNvaUb9wG/46r+QyNoYYPRmNBnsWkg91GbV2vn9CtnoWKaVePOpLAceBzk8PvkU3XJ0PDa3iK09Orjq/pZ+y5Xd72oh4DLy7tBn8I+kDyFePBpzNWjTgK+rjCScB4wcZoThV9HsAdSQpd4++eq0sbLFY7eptxJG/fuN/mxM5l9xhw01USVHheHgg+VmrMJsuY39Ofo8boC84hkm1GjpSHHooOgwXrt6TwlIj6CasobmESuicP6HtXL4bypmj7Q3pTsUdveqH30vwzd4cTXXz8ZcNqdjgDeOFz5gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qSTj/gPGJGzZvvwKFb/XFtbs4ZeiULVbcc65Lj0xpsc=;
 b=YDVDhWCNyd7Vo9PJik6DiNtj2KwWQOSRqnSn5vpfa68LUpPJfdP88eTu/0Izvm9JwcYU3ccVcsPWC564u6qZ5626+xrRQXdX54m7xaHjriYrOpxoYay0+azlNI2uvih9pjfEOpCawqn0+4GLyHNBFdOwcvnx+z/xRvA/lJJhO5dnjmXXZvb2NksvcTuQ2iDXeqju/44qjBljb7zeRheUHqzFLRy5ektJVYa36qopenmJ4q7T8f3ydOfci718YdMK/yupx0iOO18TubgQ9pUu6PhyF6v9cesarZOmZp0IPT+QavMaivZtWLKMiLmA/9/RY51Q8e9hv+LhnjqT7LiMbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qSTj/gPGJGzZvvwKFb/XFtbs4ZeiULVbcc65Lj0xpsc=;
 b=446+ooXXtyXm0ZmGMpWXzjdU5OxFycphTev84BgjVyRTGgeAtZIm92nR8AfudawZkhz5HrI4McSEgNU5leC+4IMmb+aIOQR5ooLdt7U7fyz4Ioi7VJAFRR4BeKcdB3PVo9MYemHjATuvUVncM2wASlNchXri7+FpywOgHhXa5mA=
Received: from DM6PR02CA0131.namprd02.prod.outlook.com (2603:10b6:5:1b4::33)
 by IA3PR12MB807852.namprd12.prod.outlook.com (2603:10b6:208:715::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 19:03:38 +0000
Received: from DM3PEPF000265AD.namprd02.prod.outlook.com
 (2603:10b6:5:1b4:cafe::68) by DM6PR02CA0131.outlook.office365.com
 (2603:10b6:5:1b4::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265AD.mail.protection.outlook.com (10.167.23.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:38 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:25 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tony Cheng <tony.cheng@amd.com>, Jun Lei
 <jun.lei@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH 23/30] drm/amd/display: Report a DC2 BLS step overflow behind
 a debug option
Date: Tue, 1 Dec 2026 13:57:59 -0500
Message-ID: <20261201190245.360906-24-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201190245.360906-1-george.zhang@amd.com>
References: <20261201190245.360906-1-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265AD:EE_|IA3PR12MB807852:EE_
X-MS-Office365-Filtering-Correlation-Id: 4209115b-4ab5-428d-9540-08df4fddced5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|82310400026|23010399003|1800799024|56012099006|10067099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261102123227099003|261026140227099003|18002099003|22082099003|11063799006|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: w6qJ2uevYUmnka48FcN0rg1E73og6qt3P5BqT9276/2c3AWZhyPWo0V1SmRe6dyHAxPxO9/SFRhm12qK1Wh5wKgo98kTh+BmZP0JdiVyc+2NiFAHC3vVk2679m/QSAr1svfMTDE2AgsrelksWSp7IGXsSU2mA5xYJjkXLt3hhNBzRM6uszekF2Ce+Mn7+p54gU77OGh/a68ITdeJdcYo7G0Z1DodhjeXq2Oom+Kl2Nb4R5iDog04NurAhwRDVGL6P6Quq48bVCixET3TC6KVEmfhQSaqQvFIDspXa13/bxRV43A4oKbbPTiw6VrsUJ/OSAl3mU/WYNWLOeGP5y03sSH9JHzQz2MF6p2qcfsXZaEr9tpdpMFdX6gRmkTOjXelFLrg1M30NYTJnO5z5xMgfVwUAYxvIcU9k0iheK8EP4OaCEeyq5XhtGFolDECVs8VAW6czCT7EKhiELT6lLR/3tHEwOnHjw9E5YFMaxHeuCAcVL1QjVW9t8SIX17zD9botmfrCcPv/u6B1jq9oj/6HRgpa4Bz1wMG/aMqFUtDWJW8BCQXurARYEaLniQjq62AYPbEVZWGrYiM3b/8USJQ9NRGscNQ3MyUEbCyHFG11oQImQ6LZu0f7cochX888z4lPY2v3ReHptYnuGuA24hNxaE1xU6gblt4Da57No96KMSJ5xBKGGMBZw4dAq6YOtNeXQS/pQ+wkyRQ+28BqkBbCw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(82310400026)(23010399003)(1800799024)(56012099006)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261102123227099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(6133799003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 27zKDsclJFR2/7zn7EMoY322jCKU3klCQXvdDV8z+gxXYJsLniA8ne7CpCyAxGDCh4wjsucHIE0HEbf4TxhQI2iTCjXcOAvYTXhrGDFTgyHZCrdJVYvWqrHyuMMZ2AiDHTqZ/JzhL0CXhfBb8OZI7HIX135nrc3/+/yhKKV5XzWSvccHkTYpYdNZ2fsdW8YU31R06l9n2LoY8h1FFgf04rNCQFslT5fmIMB+9fuXzu/mT1d2DClAfRiLleRqZlKwOzeADOADHLX0rzkdbidVF0jIPpyKU2dhQ7HMDlFRbCBj70MnKhAybh9KKZZ7/0ItWQYdPxRHw5XHQ1S0BmekvpxUkrUy5YI66hTsgClmZWW2K6HJKtxcBn8VHUTQUcCXLPAnu5eJuhDpbHwp6UWN7BRzWveeFzY7a/yMUjvGJ+5YWg/iH6rRmNtOlJJs1Bah
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:38.5760 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4209115b-4ab5-428d-9540-08df4fddced5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265AD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB807852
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tony Cheng <tony.cheng@amd.com>

[Why]
The dcn401 DC2 builders bound each sequence with a hand-counted
static_assert that every table change must update. The builder already
stops writing at the bound, and the commit rejects the longer sequence.

[How]
Drop the static_asserts. With dc->debug.dc2_bls_report_step_overflow
set, the builder logs an error and breaks to the debugger at the first
step past the bound.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../bls_builder/dcn401_non_seamless_builder.c | 31 -------------
 .../dc/bls_builder/dcn401_seamless_builder.c  | 45 +++----------------
 drivers/gpu/drm/amd/display/dc/dc.h           |  2 +
 3 files changed, 9 insertions(+), 69 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
index 9bf814f70423..8400c3ad6e81 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
@@ -391,37 +391,6 @@ static const struct dcn401_commit_step postamble[] = {
 	  .meta.clk_mgr_update_clocks_for_state.safe_to_lower = true },
 };
 
-/* Bounds on what build adds for one stream in either state. */
-static_assert(ARRAY_SIZE(prepare_bandwidth) +
-		ARRAY_SIZE(lock) +
-		DCN401_MAX_OPP_HEADS * ARRAY_SIZE(blank) +
-		DCN401_MAX_DPP_PIPES * ARRAY_SIZE(dcn401_disconnect) +
-		ARRAY_SIZE(unlock) +
-		DCN401_MAX_DPP_PIPES * ARRAY_SIZE(dcn401_power_down) +
-		ARRAY_SIZE(stream_off) +
-		ARRAY_SIZE(optc_dsc_off) +
-		DCN401_MAX_OPP_HEADS * ARRAY_SIZE(dsc_off) +
-		ARRAY_SIZE(otg_off) +
-		ARRAY_SIZE(postamble) <=
-		DC2_BLS_MAX_STEPS,
-		"dcn401 commit stream-off head exceeds DC2_BLS_MAX_STEPS");
-static_assert(ARRAY_SIZE(prepare_bandwidth) +
-		ARRAY_SIZE(stream_timing) +
-		ARRAY_SIZE(opp_clock) +
-		ARRAY_SIZE(crtc) +
-		2 * ARRAY_SIZE(optc_dsc) +
-		ARRAY_SIZE(output) +
-		ARRAY_SIZE(front_end_lock) +
-		ARRAY_SIZE(front_end) +
-		DCN401_MAX_OPP_HEADS * (
-		ARRAY_SIZE(odm) +
-		2 * ARRAY_SIZE(blank) +
-		2 * ARRAY_SIZE(dsc) +
-		ARRAY_SIZE(front_end_odm)) +
-		ARRAY_SIZE(postamble) <=
-		DC2_BLS_MAX_STEPS,
-		"dcn401 commit enable head exceeds DC2_BLS_MAX_STEPS");
-
 static const struct dcn401_sub_sequence bls_head[] = {
 	{ .flags = DCN401_NEW_STATE,
 	  .steps = prepare_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
index 69d6c55e78e8..402217cec1b5 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
@@ -1786,11 +1786,6 @@ static const struct dcn401_stage enable_plane[] = {
 	{ setup_pipe_3, ARRAY_SIZE(setup_pipe_3) },
 };
 
-#define DCN401_ENABLE_PLANE_STEPS (ARRAY_SIZE(ungate_hw) + \
-		ARRAY_SIZE(setup_pipe_1) + ARRAY_SIZE(reconfigure_mpc) + \
-		ARRAY_SIZE(setup_pipe_2) + ARRAY_SIZE(program_flip) + \
-		ARRAY_SIZE(setup_pipe_3))
-
 /*
  * The pipe unlock, then dcn401_post_unlock_program_front_end: the
  * flip-pending wait, the p-state release and the MALL selection. Last,
@@ -1834,39 +1829,6 @@ static const struct dcn401_commit_step trigger[] = {
 	  .meta.skip_if.no_manual_trigger = true },
 };
 
-/*
- * The update programs one stream. A pipe that leaves the stream emits
- * fewer steps than a pipe the update programs, so the bound counts every
- * pipe as programmed. dcn401_add_step catches a longer sequence.
- */
-static_assert(ARRAY_SIZE(dcn401_disconnect) + ARRAY_SIZE(dcn401_power_down) <=
-		ARRAY_SIZE(dpp_lock) + DCN401_ENABLE_PLANE_STEPS +
-		ARRAY_SIZE(dpp_flip) + ARRAY_SIZE(dpp_mall),
-		"a removed pipe emits more than a programmed pipe");
-static_assert(
-		ARRAY_SIZE(preamble) +
-		ARRAY_SIZE(global_preamble) +
-		ARRAY_SIZE(prepare_bandwidth) +
-		ARRAY_SIZE(pending) +
-		ARRAY_SIZE(lock) +
-		ARRAY_SIZE(first_hubp) +
-		ARRAY_SIZE(global_sync) +
-		ARRAY_SIZE(optc_dsc) +
-		DCN401_MAX_OPP_HEADS * (
-		ARRAY_SIZE(opp_unblank) +
-		ARRAY_SIZE(opp_odm) +
-		ARRAY_SIZE(dsc)) +
-		ARRAY_SIZE(unlock) +
-		ARRAY_SIZE(pstate) +
-		ARRAY_SIZE(odm_wait) +
-		ARRAY_SIZE(trigger) +
-		DCN401_MAX_DPP_PIPES * (
-		ARRAY_SIZE(dpp_lock) +
-		DCN401_ENABLE_PLANE_STEPS +
-		ARRAY_SIZE(dpp_flip) +
-		ARRAY_SIZE(dpp_mall)) <= DC2_BLS_MAX_STEPS,
-		"dcn401 seamless update head exceeds DC2_BLS_MAX_STEPS");
-
 /* enable_stream_timing_calc: manual mode unless every span is even. */
 static bool dcn401_h_timing_div_manual_mode(
 		const struct dc_crtc_timing *timing)
@@ -2127,6 +2089,13 @@ static void dcn401_add_step(struct block_sequence_state *sequence,
 	const struct dcn401_commit_step_meta *m = &step->meta;
 
 	if (*sequence->num_steps >= DC2_BLS_MAX_STEPS) {
+		if (*sequence->num_steps == DC2_BLS_MAX_STEPS &&
+				dc->debug.dc2_bls_report_step_overflow &&
+				dc->ctx && dc->ctx->logger) {
+			DC_LOG_ERROR("%s: more than %u BLS steps\n", __func__,
+					DC2_BLS_MAX_STEPS);
+			BREAK_TO_DEBUGGER();
+		}
 		(*sequence->num_steps)++;
 		return;
 	}
diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
index 14703c0e0224..134204f4b051 100644
--- a/drivers/gpu/drm/amd/display/dc/dc.h
+++ b/drivers/gpu/drm/amd/display/dc/dc.h
@@ -1349,6 +1349,8 @@ struct dc_debug_options {
 	bool disable_dynamic_expansion_for_test_pattern;
 	bool psr_phy_force_phy_power_down_up_level_2;
 	bool dmub_send_az_pme_restore;
+	/* Log and break when a DC2 builder emits more than DC2_BLS_MAX_STEPS. */
+	bool dc2_bls_report_step_overflow;
 	uint32_t dml21_custom_derate_num_dpms;
 	uint32_t dml21_custom_derate_at_dpm[DML2_MAX_NUM_DPM_LVL];
 	bool override_utm_client_qc_profile;
-- 
2.56.1

