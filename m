Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB87606A329
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jHQXLF1u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEC5E1125A0;
	Wed,  9 Dec 2026 19:09:54 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011044.outbound.protection.outlook.com [52.101.57.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D0A711259F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vZqvxGvg6i6w7/LbS0fL+r2INsjmTLfamKyAKKC938Yx165JLooJ1Zw4/4xIoVEKRy3L+dhQ3FpOUCeSfgk+prElP1c04k94kVwrHIvxZoYB0AZv2mJwFbX7lE0ov5KaZlBg/qRd1pnY31kWs7Rs9usAXDzIFymhnSEtsaLj+pKMwqm1xXs7y2IbepXTkSbwaO3W3vxkmG6HkMf8pOuayFLs0qA97rrE9jsHtOFmj9iXqvADd9JpY77e+zypDvx590XAxtagp/YYSwHmd9/rDd3YKIbmG1KhxBCMH0XN0OJdqzu9QPJSg73llYDY5SqTipAiso+2mCwKtBmCPzUdHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VuNTp6Avb7JDHslbzmFSwdjBgJ4v3BZx+9MCUwcpSA4=;
 b=D+3lqfiEGbXCSnJ335m7QpDEKr8efMJ82r8rI/yZQFv0E9YleMKp6miYY4luIaObd+7ygz5wfsPTWe7kapqmsFFc/tAsn6dnJaAOaG1e37CWOT1c5+9lGy7chhK1GnzZpyBHDbzEWkpE92PLjIIB5vm2VvQoWtjj9TQ5nm6pVGEvWDEzvw/AKkBlCTEOqwegAB+lC7TuiN2Czret0Rk8PiX+vIRdERY5tJpHoRXMUElDLWF+FmDtibevTgwG+Cw0tKzYZfDqB0Gyq9tWjyKKtZBlz2TWivHCbTjGYeF1LCnYPxNFAPmhDl1VEMBGiGg1CzDiYLlSoqHNna1NvUVUwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VuNTp6Avb7JDHslbzmFSwdjBgJ4v3BZx+9MCUwcpSA4=;
 b=jHQXLF1uXGW+i8gnV+3T7/dhweROFTxD4G7KrUKupbCkA5xGInlqGbwCsV6f2Ba8rcKc0iDhdyUOfK9QRnRdTVq8lXt2Z8V78P9cqLgU0pD8+V5ZTlBzePZ85+SkU2QbFpazNRose1pTBJaJH+V6pzVTsBf5s5L3UoM8JdMQT7Y=
Received: from PH7P222CA0027.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::10)
 by PH7PR12MB6466.namprd12.prod.outlook.com (2603:10b6:510:1f6::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:37 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::16) by PH7P222CA0027.outlook.office365.com
 (2603:10b6:510:33a::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:37 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:27 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:27 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:27 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Rafal Ostrowski <rafal.ostrowski@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 23/52] drm/amd/display: Remove PREPARE_BANDWIDTH block
 sequence opcode
Date: Wed, 9 Dec 2026 14:04:11 -0500
Message-ID: <20261209190716.1867917-24-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|PH7PR12MB6466:EE_
X-MS-Office365-Filtering-Correlation-Id: 03c0d734-7720-4dc7-b951-08df5627f80c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|261021123027099003|10067099003|261102123227099003|56012099006|261021121427099003;
X-Microsoft-Antispam-Message-Info: o6aIaDTN027Wyb2AdFkU0LlX6D+HdLph5Wg9ziM9Cc7RKSMOGS22fi6n5XnWZIUEDR/7wANcdJL9I30BCRwl+H8RNzvN+l1vnt/a/5pntaOkPEAfdAXGXot+aQNWE6eBgeqc7ToLzaiQnQt4Ibs96viXiL5kdfhgBZ+NwLdtiuguebufVvGKvzDnd9MQT3wtSNIoaDjxeUVJBjPWnBwupFxtX7AiwpNnt4Ry2E5yFFOnAQkTAV2+gqJeJxSwS5wk2YXDBRgFrOg//kKnFLRsjzXmrMJYuX4ZljzmsyHy8frJlgPp26cAtIfYOxC51lZwl/P6+NhTcIx/i6yLAAAWwVxaOk5pPlYN5PvhfqBQQpfcdiftNs56kcipK7xyia3rhnAbyxdRcOzZt7dKrXb8Gwy7G50mNOm+YdqCRtB8NC9UBBM8zJG4sAvoA6TomZl0cys513dC4NFJ2+gvYKqgu8MQBkwHcugr/4V/Q0eu6yCRRNSCHlVh2U/ybXDs+rXmvEQcpw3EOIzG2A3DIP2T7/XgGzWdSQDAorCfC4e3iGb39ppGLqBP4aT2YMDDA67N92HZLAyasMYnv+dVphst9zAmvEkfM9btA0uX314M+rWtoHJQhV0ruh9QQn4e8N3rfNbYuZpQm0xYYuN8gokkshJKsedkFF4jUsDkYuF3zCUs/GfGZDVtIwC3Trs9xq3qlv0WSs5jtlE0UteerrHADg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: X1zHnXPjppr4Kr44XrZP2j5TxgFLXrthlfW0X3XTsUNc+wsGE16HfW0/q0tKHPLFUx7TOBbABsCrsgRtR1dCh28H9RqkJVOqVzCdRn0gqFSv8q7qSUlUkKoa3o3PzjAAC3D09HP+YHo+hwqC1Ms+VQ5Thw1hZeampQM91RlcSEBKzGHz0gpDcpQXvhZAUD9yu+F9pIR77Dv10ewKqtpBILhd6nliZ+VVyd7nXbCbweB7FoFQYhCvEcX8Bej/C7+D/mWShtHpTLqQOqOaEZZPTsl3ZbAQg5oERgMN+Ln2wRitEVN3Q58cFtBWqiawXXkn+N6T3g88Mg/mj4vzkAH3LMSs0iIR4nyT05mEj6y0sLzoM+M8c0T9skfE5HcpsgeXVVa4QbtgZ2Hw6/Px0zUrIOrypWPUYoreEK5PYfXEGvLnJBCGSXaIIsgd1udZuWiG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:37.4370 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03c0d734-7720-4dc7-b951-08df5627f80c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6466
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

From: Rafal Ostrowski <rafal.ostrowski@amd.com>

[Why]
- PREPARE_BANDWIDTH wrapped the whole hwss.prepare_bandwidth hook. Its
  params carried dc and dc_state; one step covered the clock manager,
  HUBBUB and DMUB, and the executor hid all policy behind the hook.
- Nothing emits it: hwss_add_prepare_bandwidth has no caller.
- dcn401 and dcn60 already prepare bandwidth in a sequence of flat
  opcodes via hwss.prepare_bandwidth_sequence (dc.c dpms on path), so the
  functionality is covered elsewhere.

[How]
- Remove the params struct, union member, enumerator, executor, adder and
  dispatcher case. hwss.prepare_bandwidth stays for the immediate path.
- No behavior change. Opcodes after PREPARE_BANDWIDTH shift by one.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Rafal Ostrowski <rafal.ostrowski@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 22 -------------------
 .../drm/amd/display/dc/hwss/hw_sequencer.h    | 13 -----------
 2 files changed, 35 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 5aad3fe79191..a1f6bcf06389 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -2243,9 +2243,6 @@ void hwss_execute_sequence(struct dc *dc,
 		case AUDIO_AZ_DISABLE:
 			hwss_audio_az_disable(params);
 			break;
-		case PREPARE_BANDWIDTH:
-			hwss_prepare_bandwidth(dc, params);
-			break;
 		case LINK_SET_DPMS_ON:
 			hwss_link_set_dpms_on(params);
 			break;
@@ -4980,13 +4977,6 @@ void hwss_dpp_set_input_transfer_func(union block_sequence_params *params)
 	itf_params->hws->funcs.set_input_transfer_func(itf_params);
 }
 
-void hwss_prepare_bandwidth(struct dc *dc, union block_sequence_params *params)
-{
-	if (dc && dc->hwss.prepare_bandwidth)
-		dc->hwss.prepare_bandwidth(dc,
-			params->prepare_bandwidth_params.context);
-}
-
 void hwss_link_set_dpms_on(union block_sequence_params *params)
 {
 	struct dc_state *state = params->link_set_dpms_on_params.state;
@@ -7167,18 +7157,6 @@ void hwss_add_hubbub_program_compbuf_segments(struct block_sequence_state *seq_s
 	}
 }
 
-void hwss_add_prepare_bandwidth(struct block_sequence_state *seq_state,
-		struct dc *dc,
-		struct dc_state *context)
-{
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = PREPARE_BANDWIDTH;
-		seq_state->steps[*seq_state->num_steps].params.prepare_bandwidth_params.dc = dc;
-		seq_state->steps[*seq_state->num_steps].params.prepare_bandwidth_params.context = context;
-		(*seq_state->num_steps)++;
-	}
-}
-
 void hwss_add_link_set_dpms_on(struct block_sequence_state *seq_state,
 		struct dc_state *state,
 		struct pipe_ctx *pipe_ctx)
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 1f1fce2aad50..47913b0dcbd3 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -1499,11 +1499,6 @@ struct hubbub_program_compbuf_segments_params {
 	bool safe_to_lower;
 };
 
-struct prepare_bandwidth_params {
-	struct dc *dc;
-	struct dc_state *context;
-};
-
 struct link_set_dpms_on_params {
 	struct dc_state *state;
 	struct pipe_ctx *pipe_ctx;
@@ -1675,7 +1670,6 @@ union block_sequence_params {
 	struct dp_set_test_pattern_params dp_set_test_pattern_params;
 	struct link_set_dpms_off_params link_set_dpms_off_params;
 	struct audio_az_disable_params audio_az_disable_params;
-	struct prepare_bandwidth_params prepare_bandwidth_params;
 	struct link_set_dpms_on_params link_set_dpms_on_params;
 	struct clk_mgr_set_max_memclk_params clk_mgr_set_max_memclk_params;
 	struct clk_mgr_update_clocks_params clk_mgr_update_clocks_params;
@@ -1921,7 +1915,6 @@ enum block_sequence_func {
 	DP_SET_TEST_PATTERN,
 	LINK_SET_DPMS_OFF,
 	AUDIO_AZ_DISABLE,
-	PREPARE_BANDWIDTH,
 	LINK_SET_DPMS_ON,
 	CLK_MGR_SET_MAX_MEMCLK,
 	CLK_MGR_UPDATE_CLOCKS,
@@ -2606,8 +2599,6 @@ void hwss_link_set_dpms_off(union block_sequence_params *params);
 
 void hwss_audio_az_disable(union block_sequence_params *params);
 
-void hwss_prepare_bandwidth(struct dc *dc, union block_sequence_params *params);
-
 void hwss_link_set_dpms_on(union block_sequence_params *params);
 
 void hwss_tg_program_global_sync(union block_sequence_params *params);
@@ -3490,10 +3481,6 @@ void hwss_add_link_set_dpms_off(struct block_sequence_state *seq_state,
 bool hwss_add_audio_az_disable(struct block_sequence_state *seq_state,
 		struct audio *audio);
 
-void hwss_add_prepare_bandwidth(struct block_sequence_state *seq_state,
-		struct dc *dc,
-		struct dc_state *context);
-
 void hwss_add_link_set_dpms_on(struct block_sequence_state *seq_state,
 		struct dc_state *state,
 		struct pipe_ctx *pipe_ctx);
-- 
2.43.0

