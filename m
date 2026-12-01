Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B5C606A322
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OGgj4EU4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30D0B10FCF0;
	Tue,  1 Dec 2026 20:27:21 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011008.outbound.protection.outlook.com
 [40.93.194.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 880FF10FCF0
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XXHdzTVwSbw7hT+D/9M0o5dJDuPEegStLUamw2xBPc/IckRKsB3JwIu7cDk4sF4D7Y9Hxw07w3OtCxXvmbsC62HU8XrFnmMAYaXbzuHyWzA3bqfiLBtrtqIn/gpttkCnALSTjrfoZ4GybzSovKjq8f+8UWrX2lhpm/fFjynh0V3CUHvRpSFD5TBhHJS0vh5paXGEajkZeQcmi/Tdq2rf/yOic9DST/KoBeYa0b20rfsUqKiaYP5TBpbuaFkO4RfA4Ndd2JjR8fa3tWNaFzqBNhwFp1eDAGgqTR9tWWvPlpNQ/tO1F1gsA1NWZbwRxKfmf6qAv8wNiQIAsTkBQ0g/PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8qPn8OWiuGLLUG5asSgf2Oo2fonY4kiBtRNxvAf5oUo=;
 b=I4LSzpzDYDzrVrRvZPDFp8cBA//Qv/mM9yjB3ZzLZxfQCt6/5pr5TUcP2FH6hR4hATOkhrjNbzHRjmLkTtxu8AztGPHy+vAeH61tvcMOxQdkbod0yCjbt4kdAkw/0zFPKgCoZLkBIemdU1hqtx4FSSGedzyRt8LKzrFRvckGT9vqfs/nUcK8sW15sPiTHRBOsr6J7hrRVTXOoxaAdQa5n8NohBCia2sQDY6a5r8UqK1LGTdONvkszhneW9ddCaF4qyQL4fh++RYGt7Naelbniq9jxuI7RRkoV/yKmZJDGGKw9Y3Fbr8LWuAYlNEiZ4nrCIW7UCWRYabsItGEzPxfkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8qPn8OWiuGLLUG5asSgf2Oo2fonY4kiBtRNxvAf5oUo=;
 b=OGgj4EU41DmPF5nus5ys7+qr8n1M3nW/sjR8jnolryo6phTt9dTBkn3O7M/JqRCdRqFx28L2LiZHvFh0da5VK1sQ0areMK9HSB5QBwNQu9rJrTwPkzrlLGQqZj/qCTmjCoK/h/0C03l0Oc9sGzcQb5anXKHV8c9g+6+dKRfc0Ek=
Received: from CH2PR08CA0008.namprd08.prod.outlook.com (2603:10b6:610:5a::18)
 by IA0PR12MB7650.namprd12.prod.outlook.com (2603:10b6:208:436::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 20:27:08 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::43) by CH2PR08CA0008.outlook.office365.com
 (2603:10b6:610:5a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.13 via Frontend Transport; Tue, 1
 Dec 2026 20:27:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:27:06 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:40 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tony Cheng <tony.cheng@amd.com>, Jun Lei
 <jun.lei@amd.com>, Dillon Varone <dillon.varone@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 27/30] drm/amd/display: Sync OTG timing in the DC2
 non-seamless commit
Date: Tue, 1 Dec 2026 15:23:01 -0500
Message-ID: <20261201202451.463794-29-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|IA0PR12MB7650:EE_
X-MS-Office365-Filtering-Correlation-Id: 3eedc688-81ea-4cbe-3b84-08df4fe977fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|261021123027099003|56012099006|10067099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261009223327099003|261009221727099003|261009220027099003|261009221227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: UAsPR7l/MxeG6SbTktn640vaQ/ZlBdh1oA4X05Z2vsuBfmRhAnKcakmwUcIU4LFPShPPQh7haf0zVQpyXwZQMgemvt3DRGU4mc9o1BNRl4SWj43BmsFeyHycnCt+3HvrXVHeJWHYgkwBA8tBI75ZwTedTYShBgXBE6o1JFYyR06DR4QLt200DWEMieJyCOMB5AqMJu9deUupj3KdcVSGoh0rPoosAi5XVvv2c/8/W/QRn/Bws03DMdMVSLlnDFLehebLcjjhh3YQWHl5HEpdu8q1H6qUioIJcA3u6pSVXGBY3qQSANph91Ac7R//lI3OboeojbS+E7py/pCTSCTxFG8FLJPJ25xleGURQFY66N79l1r9bTnXaIN4VnpqxXf96zagTz++HN0L8pfNa7lsOVG+UgTRrem2krYI1avcvvEny8R0kDeoEc/gVUFy0x79IwP0s1U0mWrLSDYX5ggRHI4c7VP2ve6Rx3mMb9MgPiojOhjHLa4BAW6yrkSiL/DVRn3KVbJm4IToq1MtY290NAIAmpNpqKjT8UqqH7X1tJRzH900VVUUTnKYguGXPxRB2kvIuEDuf6h3c1LIKAa0ItouptIr+D9FlKq6+B//+7IK5uNZ5NR6CLIw5Rt/5hFPAPr/p6VQ3dq2sVsdAbYtkNKsfX8V7lUdSFrp3/WqWXG7ahMwnygDBBvPDxy19NyAyu6fMBXmpkV7hYWwhCIOTw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(261021123027099003)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261009223327099003)(261009221727099003)(261009220027099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T/jOwm4OCtYNm0xptYP8+KcPG0MXA8goGBzjyt0skz6MPtJDLkmpxeD6c0qw/zlVmFRAtYQIaYWNC0b0djncG6PGZ2Y+PRzFgYNtp0UgN9v+Q4BCTqAQ114/k0MChiCZ/vNI22/3u0Q/hVb9Pp7awbqg0CmA/jNehlgD/fOZXaXAdfQIHPS8dXIJTti7uyVWwyYAl9Hn/j/9EMMyYXHvNO2e+I93Krw3r8vALBk1MklW8/ZyRQEeGVuhl3aOstgsmzx/TYcc9X8bNpp5g8I1RumYP9kutk5HTmrbN+AX3w2ZROtDoI7k0p31ZcWLX/vCOiumnIJblXTNZ4/uXnXj/0bQLYk4+Uko3XuN4vjQ84SAQQ0H1Iyyh+Syx/jpweG7fw6latlGaUCbvTVplOzBC+K4FNiifVUEp79o13K1oTxLjiSs+3Y/BcOlA7DKOXh8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:27:06.7952 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eedc688-81ea-4cbe-3b84-08df4fe977fa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7650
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
When a commit enables a second stream with the same timing, DC calls
dc_trigger_sync. The new OTG resets to the OTG that shows a plane, so
the two OTGs start at the same position. DC runs the sync again after
optimize_bandwidth, because the clock update can move the OTGs. The
dcn401 DC2 non-seamless builder does neither, so the second OTG starts
without a reset.

[How]
Add the BLS functions that DC uses for the sync: enable the reset
trigger, wait for the reset and disable the reset trigger. The executor
wait polls for a limited number of frames and returns whether the reset
occurred. The builder lets the sequence continue on a missed reset.

The walker finds the OTG to reset to for each OTG master: the first OTG
master with the same timing that shows a plane, else the first one.
The builder adds the sync for each new OTG master that has an OTG to
reset to, after the stream enable and again after the postamble.

DC raises the DPG height while the OTGs reset only as a workaround, so
the workaround manager adds the DPG height steps around each run of
reset trigger steps from the target state.

Cc: Jun Lei <jun.lei@amd.com>
Cc: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../bls_builder/bls_builder_private_types.h   |   2 +
 .../dc/bls_builder/dcn401_builder_internal.h  |   2 +
 .../bls_builder/dcn401_non_seamless_builder.c |  43 ++++++
 .../dc/bls_builder/dcn401_seamless_builder.c  |  57 ++++++++
 .../display/dc/bls_executor/bls_executor.c    |  59 +++++++++
 .../gpu/drm/amd/display/dc/core2/dc_core2.c   |   6 +-
 .../gpu/drm/amd/display/dc/core2/dc_core2.h   |   1 +
 .../drm/amd/display/dc/core2/dc_core2_init.c  |   2 +-
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  31 +++++
 .../workaround_manager/workaround_manager.c   | 122 +++++++++++++++++-
 10 files changed, 316 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
index e410cb35d0e8..d7879c9d034e 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
@@ -137,6 +137,8 @@ struct dcn401_commit_step_meta {
 		/* The OPP MPC tree has no plane yet. */
 		bool opp_tree_empty;
 		bool no_dsc;
+		/* The OTG master of the pipe has no OTG to reset to. */
+		bool no_timing_sync_source;
 		struct dcn401_pipe_deltas pipe_deltas;
 		/*
 		 * Skip only when each delta named in pipe_deltas is true. Clear,
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
index ee829acb3c78..d48330fcc64d 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.h
@@ -129,6 +129,8 @@ struct dcn401_commit_step_args {
 	bool hardware_remapped;
 	/* update_flags: a stream change or a non-address plane change. */
 	bool pipe_configs_changed;
+	/* The new state OTG master that pipe resets its timing to, or NULL. */
+	const struct pipe_ctx *timing_sync_source;
 };
 
 /*
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
index 6eeec90d4298..a222e48cb381 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
@@ -338,6 +338,31 @@ static const struct dcn401_commit_step output[] = {
 	  .meta.bios_set_scratch_critical_state.state = false },
 };
 
+/*
+ * Net effect: dc_trigger_sync after apply_ctx_to_hw and again after
+ * optimize_bandwidth, which is dcn10_enable_timing_synchronization for
+ * each new OTG master that resets to another OTG master with the same
+ * timing. Each table runs for every such OTG master before the next
+ * table, as DC1 runs each loop for every pipe of the group. The wait
+ * returns at once on an OTG that has already reset, so each OTG master
+ * can wait. The DPG height that DC1 raises around the reset is a
+ * workaround, which the workaround manager adds.
+ */
+static const struct dcn401_commit_step sync_trigger_on[] = {
+	{ .func = TG_ENABLE_RESET_TRIGGER,
+	  .meta.skip_if.no_timing_sync_source = true },
+};
+
+static const struct dcn401_commit_step sync_wait[] = {
+	{ .func = TG_WAIT_FOR_RESET_TRIGGER,
+	  .meta.skip_if.no_timing_sync_source = true },
+};
+
+static const struct dcn401_commit_step sync_trigger_off[] = {
+	{ .func = TG_DISABLE_RESET_TRIGGER,
+	  .meta.skip_if.no_timing_sync_source = true },
+};
+
 /*
  * Net effect: finish the head for the new OTG master. program_front_end
  * for a master with no plane: update_odm, which programs each plane-less
@@ -443,6 +468,21 @@ static const struct dcn401_sub_sequence bls_head[] = {
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
 	  .steps = output,
 	  .count = ARRAY_SIZE(output) },
+};
+
+static const struct dcn401_sub_sequence bls_sync[] = {
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = sync_trigger_on,
+	  .count = ARRAY_SIZE(sync_trigger_on) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = sync_wait,
+	  .count = ARRAY_SIZE(sync_wait) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = sync_trigger_off,
+	  .count = ARRAY_SIZE(sync_trigger_off) },
+};
+
+static const struct dcn401_sub_sequence bls_front_end[] = {
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
 	  .steps = front_end_lock,
 	  .count = ARRAY_SIZE(front_end_lock) },
@@ -487,6 +527,8 @@ static enum bls_builder_result dcn401_build_non_seamless_commit(
 
 	dcn401_init_and_unpack_params(params, &state_args, &head);
 	DCN401_ADD_SUB_SEQUENCES(&head, &state_args, bls_head);
+	DCN401_ADD_SUB_SEQUENCES(&head, &state_args, bls_sync);
+	DCN401_ADD_SUB_SEQUENCES(&head, &state_args, bls_front_end);
 	for (i = 0; i < state_args.new_state->stream_count; i++) {
 		state_args.stream = state_args.new_state->streams[i];
 		if (!dcn401_stream_kept(params->dc, params->current_state,
@@ -500,6 +542,7 @@ static enum bls_builder_result dcn401_build_non_seamless_commit(
 	state_args.stream = NULL;
 	state_args.stream_unchanged = false;
 	DCN401_ADD_SUB_SEQUENCES(&head, &state_args, bls_postamble);
+	DCN401_ADD_SUB_SEQUENCES(&head, &state_args, bls_sync);
 
 	return BLS_BUILD_SUCCESS;
 }
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
index 6ee61bea0c0b..9ad9081b1b9a 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
@@ -55,6 +55,7 @@
 #define DCN401_STATIC_SCREEN_NUM_FRAMES 2
 #define DCN401_PENDING_UPDATE_POLL_INTERVAL_US 1
 #define DCN401_PENDING_UPDATE_TIMEOUT_US 100000
+#define DCN401_RESET_TRIGGER_WAIT_FRAMES 10
 #define DCN401_FLIP_PENDING_POLL_INTERVAL_US 100
 #define DCN401_PLANE_ENABLE_DELAY_US 500
 /* 1.0 in the HDR multiplier and MPCC gain format. */
@@ -2218,6 +2219,20 @@ static void dcn401_add_step(struct block_sequence_state *sequence,
 		p->tg_wait_odm_doublebuffer_pending_clear_params.tg =
 				pipe->stream_res.tg;
 		break;
+	case TG_ENABLE_RESET_TRIGGER:
+		p->tg_enable_reset_trigger_params.tg = pipe->stream_res.tg;
+		p->tg_enable_reset_trigger_params.source_tg_inst =
+				args->timing_sync_source->stream_res.tg->inst;
+		break;
+	case TG_WAIT_FOR_RESET_TRIGGER:
+		p->tg_wait_for_reset_trigger_params.tg = pipe->stream_res.tg;
+		p->tg_wait_for_reset_trigger_params.frames =
+				DCN401_RESET_TRIGGER_WAIT_FRAMES;
+		p->tg_wait_for_reset_trigger_params.continue_on_error = true;
+		break;
+	case TG_DISABLE_RESET_TRIGGER:
+		p->tg_disable_reset_trigger_params.tg = pipe->stream_res.tg;
+		break;
 	case TG_ENABLE_OPTC_CLOCK:
 		p->tg_enable_optc_clock_params.tg = pipe->stream_res.tg;
 		p->tg_enable_optc_clock_params.enable =
@@ -2818,6 +2833,9 @@ static bool dcn401_skip_step(const struct dcn401_commit_step_args *args,
 		return true;
 	if (step->meta.skip_if.no_dsc && !args->pipe->stream_res.dsc)
 		return true;
+	if (step->meta.skip_if.no_timing_sync_source &&
+			!args->timing_sync_source)
+		return true;
 	if (dcn401_pipe_deltas_match(skip, &deltas,
 			step->meta.skip_if.pipe_deltas_all))
 		return true;
@@ -2853,6 +2871,42 @@ static bool dcn401_walks_stream(const struct dcn401_commit_step_args *args,
 			args->new_state, stream);
 }
 
+/*
+ * The OTG master that pipe resets to, chosen as program_timing_sync does:
+ * the first OTG master with the same timing that shows a plane, else the
+ * first one. NULL when that is pipe.
+ */
+static const struct pipe_ctx *dcn401_timing_sync_source(
+		const struct dcn401_commit_step_args *args,
+		const struct pipe_ctx *pipe)
+{
+	const struct dc_state_update_flags *flags = args->update_flags;
+	const struct pipe_ctx *source = NULL;
+	const struct pipe_ctx *member;
+	unsigned int i;
+
+	if (args->dc->debug.disable_timing_sync)
+		return NULL;
+	for (i = 0; i < args->dc->res_pool->pipe_count; i++) {
+		member = &args->new_state->res_ctx.pipe_ctx[i];
+		if (!member->stream || member->top_pipe ||
+				member->prev_odm_pipe ||
+				!resource_are_streams_timing_synchronizable(
+				member->stream, pipe->stream))
+			continue;
+		if (flags->cur_pipes[i].has_plane &&
+				flags->new_pipes[i].has_plane) {
+			source = member;
+			break;
+		}
+		if (!source)
+			source = member;
+	}
+	if (!source || source->pipe_idx == pipe->pipe_idx)
+		return NULL;
+	return source;
+}
+
 static void dcn401_add_per_otg_master(struct block_sequence_state *sequence,
 		const struct dcn401_commit_step_args *state_args,
 		struct dc_state *state,
@@ -2868,6 +2922,8 @@ static void dcn401_add_per_otg_master(struct block_sequence_state *sequence,
 				&state->res_ctx, state->streams[i]);
 		if (!args.pipe)
 			continue;
+		args.timing_sync_source = dcn401_timing_sync_source(&args,
+				args.pipe);
 		dcn401_add_steps(sequence, &args, steps, count);
 	}
 }
@@ -2964,6 +3020,7 @@ void dcn401_init_and_unpack_params(
 	state_args->stream_unchanged = false;
 	state_args->hardware_remapped = true;
 	state_args->pipe_configs_changed = true;
+	state_args->timing_sync_source = NULL;
 
 	params->head_num_steps = 0;
 	params->tail_num_steps = 0;
diff --git a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
index 32ff31b17f8d..f5f1aea3ab82 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
@@ -358,6 +358,21 @@ static noinline_for_stack bool dc2_bls_step_supported(const struct dc2 *dc2,
 		tg = step->params.tg_wait_odm_doublebuffer_pending_clear_params.tg;
 		return tg && tg->funcs &&
 				tg->funcs->wait_odm_doublebuffer_pending_clear;
+	case TG_ENABLE_RESET_TRIGGER:
+		tg = step->params.tg_enable_reset_trigger_params.tg;
+		return tg && tg->funcs && tg->funcs->enable_reset_trigger;
+	case TG_WAIT_FOR_RESET_TRIGGER:
+		tg = step->params.tg_wait_for_reset_trigger_params.tg;
+		return tg && tg->funcs && tg->funcs->is_counter_moving &&
+				tg->funcs->did_triggered_reset_occur &&
+				tg->funcs->wait_for_state;
+	case TG_DISABLE_RESET_TRIGGER:
+		tg = step->params.tg_disable_reset_trigger_params.tg;
+		return tg && tg->funcs && tg->funcs->disable_reset_trigger;
+	case OPP_PROGRAM_DPG_DIMENSIONS:
+		opp = step->params.opp_program_dpg_dimensions_params.opp;
+		return opp && opp->funcs &&
+				opp->funcs->opp_program_dpg_dimensions;
 	case TG_PROGRAM_STEREO:
 		tg = step->params.tg_program_stereo_params.tg;
 		return tg && tg->funcs && tg->funcs->program_stereo &&
@@ -789,6 +804,24 @@ static noinline_for_stack bool dc2_bls_wait_for_blank_complete(
 	return w->opp->funcs->dpg_is_blanked(w->opp);
 }
 
+static noinline_for_stack bool dc2_bls_wait_for_reset_trigger(
+		const struct tg_wait_for_reset_trigger_params *w)
+{
+	struct timing_generator *tg = w->tg;
+	unsigned int i;
+
+	for (i = 0; i < w->frames; i++) {
+		if (!tg->funcs->is_counter_moving(tg))
+			return false;
+		if (tg->funcs->did_triggered_reset_occur(tg))
+			return true;
+		tg->funcs->wait_for_state(tg, CRTC_STATE_VACTIVE);
+		tg->funcs->wait_for_state(tg, CRTC_STATE_VBLANK);
+	}
+
+	return false;
+}
+
 static noinline_for_stack void dc2_bls_wait_for_all_pending_updates(
 		const struct tg_wait_for_all_pending_updates_params *w)
 {
@@ -1299,6 +1332,32 @@ enum dc2_bls_exec_result dc2_bls_execute(
 					.tg_wait_odm_doublebuffer_pending_clear_params.tg;
 			tg->funcs->wait_odm_doublebuffer_pending_clear(tg);
 			break;
+		case TG_ENABLE_RESET_TRIGGER:
+			tg = entry->params.tg_enable_reset_trigger_params.tg;
+			tg->funcs->enable_reset_trigger(tg, entry->params
+					.tg_enable_reset_trigger_params.source_tg_inst);
+			break;
+		case TG_WAIT_FOR_RESET_TRIGGER:
+			if (dc2_bls_wait_for_reset_trigger(&entry->params
+					.tg_wait_for_reset_trigger_params))
+				break;
+			if (!entry->params.tg_wait_for_reset_trigger_params
+					.continue_on_error)
+				return DC2_BLS_EXEC_ERROR;
+			result = DC2_BLS_EXEC_CONTINUED_ON_ERROR;
+			break;
+		case TG_DISABLE_RESET_TRIGGER:
+			tg = entry->params.tg_disable_reset_trigger_params.tg;
+			tg->funcs->disable_reset_trigger(tg);
+			break;
+		case OPP_PROGRAM_DPG_DIMENSIONS: {
+			const struct opp_program_dpg_dimensions_params *p =
+					&entry->params.opp_program_dpg_dimensions_params;
+
+			p->opp->funcs->opp_program_dpg_dimensions(p->opp,
+					p->width, p->height);
+			break;
+		}
 		case TG_PROGRAM_STEREO: {
 			const struct tg_program_stereo_params *p =
 					&entry->params.tg_program_stereo_params;
diff --git a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c
index c06735054eea..8c155298d822 100644
--- a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c
+++ b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.c
@@ -58,6 +58,7 @@ void core2_destruct(struct dc *dc)
 bool core2_run_sequence(struct dc *dc,
 		const struct bls_builder *builder,
 		const struct workaround_manager *wam,
+		const struct dc_state *target,
 		struct block_sequence *steps, unsigned int *num_steps)
 {
 	struct workaround_context wa_ctx = {0};
@@ -67,6 +68,7 @@ bool core2_run_sequence(struct dc *dc,
 	sequence.steps = steps;
 	sequence.num_steps = num_steps;
 	wa_ctx.current_state = dc->current_state;
+	wa_ctx.target = target;
 	wa_ctx.builder_name = builder->name;
 	wa_ctx.dcn_version = dc->ctx->dce_version;
 	wa_ctx.bug_wa = &dc->work_arounds;
@@ -109,7 +111,7 @@ static bool core2_query_accelerated_mode(struct dc *dc)
 
 	if (builder->build.declarative(params) != BLS_BUILD_SUCCESS ||
 			params->tail_num_steps ||
-			!core2_run_sequence(dc, builder, wam,
+			!core2_run_sequence(dc, builder, wam, NULL,
 			params->head_sequence, &params->head_num_steps))
 		accelerated_mode = false;
 
@@ -202,7 +204,7 @@ static enum dc_status core2_build_and_run(struct dc *dc,
 			status = DC_NOT_SUPPORTED;
 			goto out;
 		}
-		if (!core2_run_sequence(dc, builder, wam,
+		if (!core2_run_sequence(dc, builder, wam, new_state,
 				params->head_sequence, &params->head_num_steps))
 			goto out;
 
diff --git a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h
index e97097829c80..594ba0438b48 100644
--- a/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h
+++ b/drivers/gpu/drm/amd/display/dc/core2/dc_core2.h
@@ -25,6 +25,7 @@ void core2_destruct(struct dc *dc);
 /* Applies workarounds to a built head sequence and executes it. */
 bool core2_run_sequence(struct dc *dc, const struct bls_builder *builder,
 		const struct workaround_manager *wam,
+		const struct dc_state *target,
 		struct block_sequence *steps, unsigned int *num_steps);
 
 #endif /* DC_CORE2_H_ */
diff --git a/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c b/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c
index 0e8e2d299bd3..f5fa46ef5160 100644
--- a/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c
+++ b/drivers/gpu/drm/amd/display/dc/core2/dc_core2_init.c
@@ -293,7 +293,7 @@ static void core2_run_wrapped_hardware_init(struct dc *dc)
 		if (build_result != BLS_BUILD_SUCCESS &&
 				build_result != BLS_BUILD_MORE_STAGES)
 			goto out;
-		if (!core2_run_sequence(dc, builder, wam,
+		if (!core2_run_sequence(dc, builder, wam, NULL,
 				params->head_sequence, &params->head_num_steps))
 			goto out;
 		if (builder->postprocess)
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 68f7bb01bdd3..c348b461caf8 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -416,6 +416,27 @@ struct tg_wait_odm_doublebuffer_pending_clear_params {
 	struct timing_generator *tg;
 };
 
+struct tg_enable_reset_trigger_params {
+	struct timing_generator *tg;
+	int source_tg_inst;
+};
+
+struct tg_wait_for_reset_trigger_params {
+	struct timing_generator *tg;
+	unsigned int frames;
+	bool continue_on_error;
+};
+
+struct tg_disable_reset_trigger_params {
+	struct timing_generator *tg;
+};
+
+struct opp_program_dpg_dimensions_params {
+	struct output_pixel_processor *opp;
+	uint32_t width;
+	uint32_t height;
+};
+
 struct tg_program_stereo_params {
 	struct timing_generator *tg;
 	const struct dc_crtc_timing *timing;
@@ -1710,6 +1731,12 @@ union block_sequence_params {
 	struct tg_disable_crtc_params tg_disable_crtc_params;
 	struct tg_wait_odm_doublebuffer_pending_clear_params
 			tg_wait_odm_doublebuffer_pending_clear_params;
+	struct tg_enable_reset_trigger_params tg_enable_reset_trigger_params;
+	struct tg_wait_for_reset_trigger_params
+			tg_wait_for_reset_trigger_params;
+	struct tg_disable_reset_trigger_params tg_disable_reset_trigger_params;
+	struct opp_program_dpg_dimensions_params
+			opp_program_dpg_dimensions_params;
 	struct tg_program_stereo_params tg_program_stereo_params;
 	struct opp_program_stereo_params opp_program_stereo_params;
 	struct opp_wait_for_blank_complete_params
@@ -2002,6 +2029,10 @@ enum block_sequence_func {
 	FPGA_SET_DTBCLK,
 	FPGA_SET_DPREFCLK,
 	FPGA_SET_REFCLK,
+	TG_ENABLE_RESET_TRIGGER,
+	TG_WAIT_FOR_RESET_TRIGGER,
+	TG_DISABLE_RESET_TRIGGER,
+	OPP_PROGRAM_DPG_DIMENSIONS,
 	/* This must be the last value in this enum, add new ones above */
 	HWSS_BLOCK_SEQUENCE_FUNC_COUNT
 };
diff --git a/drivers/gpu/drm/amd/display/dc/workaround_manager/workaround_manager.c b/drivers/gpu/drm/amd/display/dc/workaround_manager/workaround_manager.c
index 067a7069186b..7e7e29d2530a 100644
--- a/drivers/gpu/drm/amd/display/dc/workaround_manager/workaround_manager.c
+++ b/drivers/gpu/drm/amd/display/dc/workaround_manager/workaround_manager.c
@@ -4,19 +4,129 @@
  */
 
 #include "dm_services.h"
+#include "core_types.h"
 #include "workaround_manager/workaround_manager.h"
 
-static const struct workaround_manager dc2_wam_empty = {
-	.registry = NULL,
-	.count = 0,
-};
-
 /* BSS, not the stack: 64 block_sequence entries exceed the kernel frame limit. */
 static struct block_sequence dc2_wam_saved_steps[DC2_BLS_MAX_STEPS];
+static struct block_sequence dc2_wam_input_steps[DC2_BLS_MAX_STEPS];
+
+static bool wa_dpg_height_is_applicable(const struct block_sequence_state *bls,
+		const struct workaround_context *ctx)
+{
+	unsigned int i = 0;
+
+	if (!ctx->target)
+		return false;
+	for (i = 0; i < *bls->num_steps; i++)
+		if (bls->steps[i].func == TG_ENABLE_RESET_TRIGGER)
+			return true;
+	return false;
+}
+
+static struct timing_generator *wa_reset_trigger_tg(
+		const struct block_sequence *step)
+{
+	if (step->func == TG_ENABLE_RESET_TRIGGER)
+		return step->params.tg_enable_reset_trigger_params.tg;
+	return step->params.tg_disable_reset_trigger_params.tg;
+}
+
+static const struct pipe_ctx *wa_otg_master(const struct dc_state *state,
+		const struct timing_generator *tg)
+{
+	const struct pipe_ctx *pipe = NULL;
+	unsigned int i = 0;
+
+	for (i = 0; i < MAX_PIPES; i++) {
+		pipe = &state->res_ctx.pipe_ctx[i];
+		if (pipe->stream && !pipe->top_pipe && !pipe->prev_odm_pipe &&
+				pipe->stream_res.tg == tg)
+			return pipe;
+	}
+	return NULL;
+}
+
+/*
+ * The DPG spans twice the active height plus one while the OTGs reset, so
+ * the reset does not trip the underflow counter.
+ */
+static bool wa_dpg_height_add(struct block_sequence *steps, unsigned int *n,
+		const struct dc_state *target, const struct block_sequence *run,
+		unsigned int count, bool raise)
+{
+	const struct pipe_ctx *pipe = NULL;
+	const struct dc_crtc_timing *t = NULL;
+	struct opp_program_dpg_dimensions_params *p = NULL;
+	unsigned int i = 0;
+	uint32_t height = 0;
+
+	for (i = 0; i < count; i++) {
+		pipe = wa_otg_master(target, wa_reset_trigger_tg(&run[i]));
+		if (!pipe || !pipe->stream_res.opp ||
+				!pipe->stream_res.opp->funcs ||
+				!pipe->stream_res.opp->funcs->opp_program_dpg_dimensions)
+			continue;
+		if (*n >= DC2_BLS_MAX_STEPS)
+			return false;
+		t = &pipe->stream->timing;
+		height = t->v_addressable + t->v_border_top + t->v_border_bottom;
+		p = &steps[*n].params.opp_program_dpg_dimensions_params;
+		p->opp = pipe->stream_res.opp;
+		p->width = t->h_addressable + t->h_border_left +
+				t->h_border_right;
+		p->height = raise ? 2 * height + 1 : height;
+		steps[(*n)++].func = OPP_PROGRAM_DPG_DIMENSIONS;
+	}
+	return true;
+}
+
+static enum workaround_manager_result wa_dpg_height_apply(
+		struct block_sequence_state *bls,
+		const struct workaround_context *ctx)
+{
+	struct block_sequence *in = dc2_wam_input_steps;
+	unsigned int num = *bls->num_steps;
+	unsigned int n = 0;
+	unsigned int i = 0;
+	unsigned int j = 0;
+
+	memmove(in, bls->steps, num * sizeof(in[0]));
+	for (i = 0; i < num; i = j) {
+		for (j = i + 1; j < num && in[j].func == in[i].func; j++)
+			;
+		if (in[i].func == TG_ENABLE_RESET_TRIGGER &&
+				!wa_dpg_height_add(bls->steps, &n, ctx->target,
+				&in[i], j - i, true))
+			return WAM_SIZE_EXCEEDED;
+		if (n + j - i > DC2_BLS_MAX_STEPS)
+			return WAM_SIZE_EXCEEDED;
+		memmove(&bls->steps[n], &in[i], (j - i) * sizeof(in[0]));
+		n += j - i;
+		if (in[i].func == TG_DISABLE_RESET_TRIGGER &&
+				!wa_dpg_height_add(bls->steps, &n, ctx->target,
+				&in[i], j - i, false))
+			return WAM_SIZE_EXCEEDED;
+	}
+	*bls->num_steps = n;
+	return WAM_OK;
+}
+
+static const struct workaround dc2_wam_registry[] = {
+	{ .name = "dpg_height_otg_reset",
+	  .enabled = true,
+	  .is_applicable = wa_dpg_height_is_applicable,
+	  .apply = wa_dpg_height_apply },
+};
+
+static const struct workaround_manager dc2_wam = {
+	.registry = dc2_wam_registry,
+	.count = ARRAY_SIZE(dc2_wam_registry),
+};
 
 const struct workaround_manager *dc2_workaround_manager_get(void)
 {
-	return &dc2_wam_empty;
+	return &dc2_wam;
 }
 
 enum workaround_manager_result workaround_manager_apply(
-- 
2.56.1

