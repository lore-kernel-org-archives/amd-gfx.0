Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E521606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mtWm37GN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B42441125AD;
	Wed,  9 Dec 2026 19:09:56 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB31A1125A0
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uu8qxgwn/CzwCnuJVobldZlP/+rblw1colmuFjxsRiq1a2rRVPd6cnWQ1jo2wk8YT715ciGDiWn0fJawZ/JcywVoC6mcBtl7z6SXpJiX1fmNtGZ/mMnr3URAQYjdl8/LHhHL4rDq4O66z0EhAEw2L5zBourOjJEpCXDaUD5tN2Qx30D/PAvdM+JCiBZQSrpw4ZjljmVB8f22eP5mI2LYzNRbi5qUhAy4zVMp9koyb4SGJHxYrSJRSWTCOE4JLbxoPtx5HSTVpFKWAZEJMp1WaBXC5ggFgxw5XAbMtynTcCkIOxcmKVUcvJlHAxiybwwyc6fko2weARm6KQm0XevhhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3P1G965tTur3one/rgbXRIbcrWu3FLxtB1SuLwfw5WQ=;
 b=JAdRle9l1bwAqsLbbusz59oiyWHxbNGLmwgIqiM0Wsr4snhX+duP5fzUuzA+cbIqtDTco+AXyv6/A2OppCJWyDsH/T4+4ufKjpxYPs8JrvnkkcYOvx8V0IvjTzXBfA0DPMHE2gcyY814G55OekySczMWIGBLCHjCd+23Qh9RjIrbW4MX0/UgNZKBvFHX3fiwPTK8WeG8vVj6AH2AHu277J9h2ajEy5kYFberUpx1+VLf9fo6Pyr07DFSvP/Bsr79iGh+PSvK/8lb4freTaMJgp7BKAvhCYLJCLxaDfsBbApZezerCcXLl5ugrSJ3oFxHGfFM8wHBqiAtmLfDbmpZkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3P1G965tTur3one/rgbXRIbcrWu3FLxtB1SuLwfw5WQ=;
 b=mtWm37GNIvhigOujY7T8u2s7vRvbRmI30AJCeXkU7NLHxQ3rlDDeZH/VeBO9uW40WIjSNQb5JXwsIOD+DfE2QLLnOugOEvIwIu9r+aJPxqTlBhNTr/dvlt8LgqV+9ipDH95faGIWlv0/sipmdhY+ZFMXtb7R5o9ypGJ14GM62lc=
Received: from PH7P222CA0028.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::11)
 by SA5PPFF1E6547B5.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8ea) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 19:09:36 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::58) by PH7P222CA0028.outlook.office365.com
 (2603:10b6:510:33a::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:36 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:36 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:26 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:26 -0600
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
Subject: [PATCH 22/52] drm/amd/display: Replace DISABLE_AUDIO_STREAM with
 AUDIO_AZ_DISABLE
Date: Wed, 9 Dec 2026 14:04:10 -0500
Message-ID: <20261209190716.1867917-23-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|SA5PPFF1E6547B5:EE_
X-MS-Office365-Filtering-Correlation-Id: 060c07d1-dcbf-48c3-5a81-08df5627f771
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|82310400026|36860700016|376014|261026140227099003|261022105027099003|261026121527099003|261021123027099003|261022075727099003|261021121427099003|261028144727099003|261102123227099003|11063799006|5023799004|56012099006|10067099003|6133799003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 9u7xLmmfK2Hp6Hs0SyK6tRJA43vaXFM4adhiquPfu/vBCtXFIMHKMWIzwhh/OrC5/o4DLVuocupcMymZ5dvBLZsBEb9Ty7R+f47s1eHEAU7tt53Jmypob2CeaGJPae5T/cHzeiLnffDZZ0IpaxhFBq9uExN7Nc647U2XAx987GF37jxahJPTGXRbESGlAfyR1HY4gTfMr+gfmdDgGZF5fLekHCy5HKIXyoTeEsnJk+XdHPMJU0VugbrXBQlpUGMH+vYOKcXc6kIi+K8oG5Kl/A2oFvtIwvu5z5q5Lk71eNB/UztGQYtAtW5B+waeubimm8xXSw95MTIRU5CbbvKf6umXg7XPWJJqLTM8Ax8mkDSlGn4GLegAYroyxO45DLuuB3YV3tfdLx4A9CjxNYsr7nI5jFbFaK1LAmHfDnChtZ89z++S0fC3q370wWE9fLfXWzrl/R+BkLmoITuZDvmGkQp4olyCqJ48so8+chAO/QDZ7kkIuegQFe/OyLFpYZI5L5lHCf1ZofB9ApPEvesaLEvoWo049B793VK/hReP8hXNot37MgBmXDnD3O7K6m9m/pA2PdCxlmrSQ/fwg+5QrKlesdY406y9qQeznFsk4sjUP2AJfIRvK9tRAELaLWUpyOjeByoV6q4gTZHeOm0qXi20Ot9qjE+tNwKmF/nQ4mOTPZJIOs0Y/KVl0grmalzvMX4WjhpKOLg9JTS6k5zzFA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(82310400026)(36860700016)(376014)(261026140227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(56012099006)(10067099003)(6133799003)(22082099003)(18002099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nvfQAIWAt/g5xqng2LiziA1M+fbo5olpc0lXEfnB18KXKsB5r4vYKAmSpnRVrrloKCA1fJw9beI2GfiM3DDDjo99ful+WrKGsoxAW8Fv+fwwF3jlatkKVUxe4kO0oQlfEYdGMlFFYWGYIK0fxfvFx1m7VYVq0aday83VKSsaEFmW8XWS3gDIAj+puML/iO/1wJWyNVoFQjmlQy34ZKTsGqVA2E1W7pzdhU72t/16zM9bZnIrLpR4ze23xu8bPWopwx5eTa+CQHjcMM8+Tsu6hZtYcnxx0OE2yj+vh3SwaSLtfFAVCz/pzQKilRnbNA8qDFv9980ogtuCLu9YbyZJ6ICeaVNiTWZSIjVwMsfCjZWp85b2L/n380Sy1rYEC+LgNwRv9sYC6sPr3vDgpWjg5QBwOAxlgrDRNArlOq5mZfSQGNgrjXPseLpcHaRm1RJh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:36.3661 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 060c07d1-dcbf-48c3-5a81-08df5627f771
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFF1E6547B5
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
- On DPMS off the block sequence ran disable_audio_stream(), which
  link_set_dpms_off_v1() had already done, so the step did nothing.
  The legacy path releases the audio endpoint with az_disable().
- The step carried a pipe_ctx.

[How]
- Add AUDIO_AZ_DISABLE with a struct audio handle in the enum slot of
  DISABLE_AUDIO_STREAM. The adder returns false without a handle or
  hook.
- Emit it on DPMS off when the stream has an audio instance and
  az_endpoint_mute_only is clear.
- Leave LINK_SET_DPMS_ON/OFF unchanged: they run the whole link
  sequence from a pipe_ctx and wait for DPMS v2.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Rafal Ostrowski <rafal.ostrowski@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/dc/core/dc.c      |  2 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 35 ++++++++++++-------
 .../drm/amd/display/dc/hwss/hw_sequencer.h    | 16 ++++-----
 3 files changed, 31 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc.c b/drivers/gpu/drm/amd/display/dc/core/dc.c
index 032ce62c810e..1a91e78f93aa 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc.c
@@ -4443,7 +4443,7 @@ static void commit_planes_do_stream_update_sequence(struct dc *dc,
 					hwss_add_link_set_dpms_off(&seq_state, dpms_pipe_ctx);
 					/* for dpms, keep acquired resources*/
 					if (dpms_pipe_ctx->stream_res.audio && !dc->debug.az_endpoint_mute_only)
-						hwss_add_disable_audio_stream(&seq_state, dpms_pipe_ctx);
+						hwss_add_audio_az_disable(&seq_state, dpms_pipe_ctx->stream_res.audio);
 
 					hwss_add_dc_set_optimized_required(&seq_state, true);
 
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 4107648cc88c..5aad3fe79191 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -2240,8 +2240,8 @@ void hwss_execute_sequence(struct dc *dc,
 		case LINK_SET_DPMS_OFF:
 			hwss_link_set_dpms_off(params);
 			break;
-		case DISABLE_AUDIO_STREAM:
-			hwss_disable_audio_stream(dc, params);
+		case AUDIO_AZ_DISABLE:
+			hwss_audio_az_disable(params);
 			break;
 		case PREPARE_BANDWIDTH:
 			hwss_prepare_bandwidth(dc, params);
@@ -4955,11 +4955,12 @@ void hwss_link_set_dpms_off(union block_sequence_params *params)
 		pipe_ctx->stream->link->dc->link_srv->set_dpms_off(pipe_ctx);
 }
 
-void hwss_disable_audio_stream(struct dc *dc, union block_sequence_params *params)
+void hwss_audio_az_disable(union block_sequence_params *params)
 {
-	if (dc->hwss.disable_audio_stream)
-		dc->hwss.disable_audio_stream(
-			params->disable_audio_stream_params.pipe_ctx);
+	struct audio *audio = params->audio_az_disable_params.audio;
+
+	if (audio && audio->funcs && audio->funcs->az_disable)
+		audio->funcs->az_disable(audio);
 }
 
 void hwss_set_input_transfer_func(struct dc *dc, struct pipe_ctx *pipe_ctx)
@@ -7135,15 +7136,23 @@ void hwss_add_link_set_dpms_off(struct block_sequence_state *seq_state,
 	}
 }
 
-void hwss_add_disable_audio_stream(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx)
+bool hwss_add_audio_az_disable(struct block_sequence_state *seq_state,
+		struct audio *audio)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = DISABLE_AUDIO_STREAM;
-		seq_state->steps[*seq_state->num_steps].params.disable_audio_stream_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
-	}
+	if (!seq_state || !seq_state->steps || !seq_state->num_steps ||
+	    !audio || !audio->funcs || !audio->funcs->az_disable)
+		return false;
+
+	if (*seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return false;
+
+	seq_state->steps[*seq_state->num_steps].func = AUDIO_AZ_DISABLE;
+	seq_state->steps[*seq_state->num_steps].params.audio_az_disable_params.audio = audio;
+	(*seq_state->num_steps)++;
+
+	return true;
 }
+
 void hwss_add_hubbub_program_compbuf_segments(struct block_sequence_state *seq_state,
 		struct hubbub *hubbub,
 		unsigned int compbuf_size,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index c348b461caf8..1f1fce2aad50 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -1442,8 +1442,8 @@ struct link_set_dpms_off_params {
 	struct pipe_ctx *pipe_ctx;
 };
 
-struct disable_audio_stream_params {
-	struct pipe_ctx *pipe_ctx;
+struct audio_az_disable_params {
+	struct audio *audio;
 };
 
 struct clk_mgr_set_max_memclk_params {
@@ -1674,7 +1674,7 @@ union block_sequence_params {
 	struct link_reduce_mst_payload_params link_reduce_mst_payload_params;
 	struct dp_set_test_pattern_params dp_set_test_pattern_params;
 	struct link_set_dpms_off_params link_set_dpms_off_params;
-	struct disable_audio_stream_params disable_audio_stream_params;
+	struct audio_az_disable_params audio_az_disable_params;
 	struct prepare_bandwidth_params prepare_bandwidth_params;
 	struct link_set_dpms_on_params link_set_dpms_on_params;
 	struct clk_mgr_set_max_memclk_params clk_mgr_set_max_memclk_params;
@@ -1920,7 +1920,7 @@ enum block_sequence_func {
 	DP_TRACE_SOURCE_SEQUENCE,
 	DP_SET_TEST_PATTERN,
 	LINK_SET_DPMS_OFF,
-	DISABLE_AUDIO_STREAM,
+	AUDIO_AZ_DISABLE,
 	PREPARE_BANDWIDTH,
 	LINK_SET_DPMS_ON,
 	CLK_MGR_SET_MAX_MEMCLK,
@@ -2604,6 +2604,8 @@ void hwss_dp_set_test_pattern(union block_sequence_params *params);
 
 void hwss_link_set_dpms_off(union block_sequence_params *params);
 
+void hwss_audio_az_disable(union block_sequence_params *params);
+
 void hwss_prepare_bandwidth(struct dc *dc, union block_sequence_params *params);
 
 void hwss_link_set_dpms_on(union block_sequence_params *params);
@@ -2831,8 +2833,6 @@ void hwss_abort_cursor_offload_update(struct dc *dc, union block_sequence_params
 
 void hwss_setup_periodic_interrupt(struct dc *dc, struct pipe_ctx *pipe_ctx);
 
-void hwss_disable_audio_stream(struct dc *dc, union block_sequence_params *params);
-
 void hwss_hubp_wait_for_dcc_meta_prop(struct dc *dc, struct pipe_ctx *top_pipe_to_program);
 
 void hwss_set_input_transfer_func(struct dc *dc, struct pipe_ctx *pipe_ctx);
@@ -3487,8 +3487,8 @@ void hwss_add_dp_set_test_pattern(struct block_sequence_state *seq_state,
 void hwss_add_link_set_dpms_off(struct block_sequence_state *seq_state,
 		struct pipe_ctx *pipe_ctx);
 
-void hwss_add_disable_audio_stream(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx);
+bool hwss_add_audio_az_disable(struct block_sequence_state *seq_state,
+		struct audio *audio);
 
 void hwss_add_prepare_bandwidth(struct block_sequence_state *seq_state,
 		struct dc *dc,
-- 
2.43.0

