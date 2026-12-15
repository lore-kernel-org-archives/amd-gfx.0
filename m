Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FA1606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WKA+oKOn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F6381122F1;
	Tue, 15 Dec 2026 21:21:55 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011052.outbound.protection.outlook.com [52.101.57.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B73E112306
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:21:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wwN8Z/v9QjyKkN3ajyJrYB9SSNHg1cUwwFtkBVZBJzZczqo1ZdObNM8NMtVMgITlgyG9Mg8n56akKI23xTHlJFIDedwGYPNQxJ6eA5pBiou+4orvx97pnlfssKzwxnAzw4TNJdsPAl63eZEEXVPHw3dO8AcMgjFnbjqiQR3CKfsY22ZzSQnk3UXrhxrGt+OSw5ihXsdtZW3SJV4G302G4cjplgFG/pd8ye1+40hsNAolaeDExWL/z4xIO/2QEksIFMNVLFzJnzRntB6RgjHhEuRU/CmH96qrGByBpfhXXY4AvZbj/EtK+N8OmcROrrpV9tyljZLe4sbg9uUwe07fvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tagcd3g5agyeM5catzLHVh2HK3suTJTi0Pqut3aTQO4=;
 b=PHOYZMDk+vk+qKvABw7OmNTY13Dvx3IEphxBdLZK8u9raFD0tVEZZTd2UyQKQPNsD5PtTECHQ5T6bEIC25Em6jo9bGQ/JXfmCb/TxGqJL0aaxDr3V+avFECMR2p43CzdXDpAEK/L+LfjBE5Af5z0UCOMFCYO5RcGEdsLPGCja8Bz7s34D1lQwksW+72AMj+pzyv5xq+xKKhkAQv2gBf4ikiKq1aoGFlgBnDbYDS5ftMbfl+76xhTJ17X93CrzCBty3w7cy3QHxP8CDR1RyAmScPJSzDqPfUM/4F5J47eMi5x1v510szoBoHbpF5rhu1Y7nica79IlEZRsV9KFrabIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tagcd3g5agyeM5catzLHVh2HK3suTJTi0Pqut3aTQO4=;
 b=WKA+oKOn156w4fO1KhNoNCaL/dH1eMHbXJzF/wo0cRCdFI9C+7Vd/dpDTPPled4uyGIWo5nLfDh7TkIVEPJBrWxnQRjb9DJjJ22APUFhdsD5koPy4mjsj8M226U+H/Zyl2/mhM0k/oD18FHUtKJWlBbfDOhGa9NchOnZbGBBTfM=
Received: from BY3PR05CA0053.namprd05.prod.outlook.com (2603:10b6:a03:39b::28)
 by MW3PR12MB4443.namprd12.prod.outlook.com (2603:10b6:303:2d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:21:38 +0000
Received: from MWH0EPF000DD30E.namprd05.prod.outlook.com
 (2603:10b6:a03:39b:cafe::26) by BY3PR05CA0053.outlook.office365.com
 (2603:10b6:a03:39b::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 21:21:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30E.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:21:37 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:21:32 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Taimur Hassan <Syed.Hassan@amd.com>
Subject: [PATCH 23/29] drm/amd/display: Read the cursor update status through
 the hardware sequencer
Date: Tue, 15 Dec 2026 16:15:16 -0500
Message-ID: <3d8b1f022c2fa39cfb75cae931bd155264b554fa.1797368165.git.dmitry.artemenko@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797368165.git.dmitry.artemenko@amd.com>
References: <cover.1797368165.git.dmitry.artemenko@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30E:EE_|MW3PR12MB4443:EE_
X-MS-Office365-Filtering-Correlation-Id: 584b95f8-d85c-4390-7984-08df5af16748
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|5023799004|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1JP8Lme0srqljG/IyaAMlGn4vQcmhC7UsTH/Ad4bHFH+kRdRqkw7Qx9+lK83lYCsJ1kyrzpJtN6kWC5iHJMUk3Y3z5bBzTVY/yZ5/78lWsbJyW4acou8XGse1Gt5OnVZmcGcJrSXP2HTe8YIzsTv2k4dKe/1VmULobXXwrNMU97wny1DEcG1UMsFtEKPOSgVAbbcbQrGtx1sy/pBxIw+gcqr9GeiDqVf5skOocNTcn6Ynq2XKKyDJoF/q9kvidfMqouqqeZG5cWaYJHdjhA2mrQ9YWRxf7w8VGBvKNPlt+nCYc5RzgI6+FYz4qee/1Och7enqbJZXXT5zxqGVf29Vz3sMmj0Yr3xYVC8jTY6vm51Sk4wDZs4y4qaRwQuUK+isR7kFniL22nlqdHXtJbgKy0sv0N4rjZoahShpMChx8d14OQS++NWOmRtHakr+486Y+cDEdkGbMU1KenpGPjrks2SWzSR3pQT4/fmQjixA6EptynJViG+yZXoqHTH8m1TFuvWzaEENCTwC7VCv5cegGt3mBDgm4PeuM2pcQ7h8Ntlno4gvPTejmAvQXd8jCi535zpIATV4AJsiZlz2x/mJbxNFPdNmZ+Xv8R5/Bqbdq6r7B8IkMM41pjNlNgRiukllYvwUU4/7IQ4s0m7k1fVDq4xxfNM2X4rHwn3riyCQJz5z2eYORm0FELbX/H5k9JHsHJSmLWWjehEXffYWLlENg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(5023799004)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261021123027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FiNONzVMLnFegkTgOqYgevVclds7+lvlYDWxquXRihYOmN4Axic94Pw/dcDu5oVUOEu2Ss/V35ZccrDCJnumb3Q8ScXKETgWuyF5sn3knlvorX6/PzdfSQirMmbUG/Ljf8TFSADrXMmeattKsRBsOG8M6Z/UfIz0hfi6pt69JiFaScg/aG028KA9/8ZyY2Y+Ye7BJJ6SrmQZ1e7RqdWkIX5CHaJ4nxUezwKgDQfP3fS/QdfCmw1Q3ubCtqv5nXoIDWcBeXrDgCIyI8zYxpVVTVhvJoJYfIHJaoRa5+WVSplvPYDqGt4Gg5YeSlTvJbQRNEjePG690cAL8+7nttgVjJJHxEY/BkCOpK0jZoGS410vUYrQKsWaU8ldqYOVond5P9XJI6EjWepfrN+fGjAA7SpMa9K1K8id2tV3RhLN+hnyoU3KEb6+Kwdr+iuZYvx8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:21:37.4901 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 584b95f8-d85c-4390-7984-08df5af16748
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30E.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4443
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Taimur Hassan <Syed.Hassan@amd.com>

[Why]
dc_stream_get_cursor_update_status() called the timing generator directly.
Hardware access from DC core goes through the hardware sequencer.

[How]
- Add the hw_sequencer hook get_cursor_update_pending, implemented by
  dcn10_get_cursor_update_pending. It fills the step parameters and calls
  the block sequence executor directly, so the legacy hook and the
  build/execute step share the read. Wire it into the hardware sequencer
  tables of the ASICs whose OPTC implements the read.
- Add the block sequence step TG_GET_CURSOR_UPDATE_PENDING with
  hwss_add_tg_get_cursor_update_pending() and its executor, for the
  build/execute path. Nothing builds it yet.
- dc_stream_get_cursor_update_status() finds the stream's OTG master pipe,
  exits IPS and reads through the hook. It returns false when the ASIC has
  no hook.

Signed-off-by: Taimur Hassan <Syed.Hassan@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 27 ++++++++++++-
 .../gpu/drm/amd/display/dc/core/dc_stream.c   | 40 ++++++++++---------
 drivers/gpu/drm/amd/display/dc/dc_stream.h    | 13 +++---
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   | 14 +++++++
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |  1 +
 .../amd/display/dc/hwss/dcn20/dcn20_init.c    |  1 +
 .../amd/display/dc/hwss/dcn21/dcn21_init.c    |  1 +
 .../amd/display/dc/hwss/dcn30/dcn30_init.c    |  1 +
 .../amd/display/dc/hwss/dcn301/dcn301_init.c  |  1 +
 .../amd/display/dc/hwss/dcn31/dcn31_init.c    |  1 +
 .../amd/display/dc/hwss/dcn314/dcn314_init.c  |  1 +
 .../amd/display/dc/hwss/dcn32/dcn32_init.c    |  1 +
 .../amd/display/dc/hwss/dcn35/dcn35_init.c    |  1 +
 .../amd/display/dc/hwss/dcn351/dcn351_init.c  |  1 +
 .../amd/display/dc/hwss/dcn401/dcn401_init.c  |  1 +
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |  1 +
 .../amd/display/dc/hwss/dcn60/dcn60_init.c    |  1 +
 .../drm/amd/display/dc/hwss/hw_sequencer.h    | 21 +++++++++-
 18 files changed, 101 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 5817b5e78a82..c2b889afd952 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -1708,7 +1708,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 }
 
 void hwss_execute_sequence(struct dc *dc,
-		struct block_sequence block_sequence[MAX_HWSS_BLOCK_SEQUENCE_SIZE],
+		struct block_sequence *block_sequence,
 		int num_steps)
 {
 	int i;
@@ -2254,6 +2254,9 @@ void hwss_execute_sequence(struct dc *dc,
 		case MPC_CURSOR_LOCK:
 			hwss_mpc_cursor_lock(params);
 			break;
+		case TG_GET_CURSOR_UPDATE_PENDING:
+			hwss_tg_get_cursor_update_pending(params);
+			break;
 		case DMUB_HW_LOCK_MGR_CMD:
 			hwss_dmub_hw_lock_mgr_cmd(params);
 			break;
@@ -4684,6 +4687,13 @@ void hwss_mpc_cursor_lock(union block_sequence_params *params)
 	p->mpc->funcs->cursor_lock(p->mpc, p->opp_inst, p->lock);
 }
 
+void hwss_tg_get_cursor_update_pending(union block_sequence_params *params)
+{
+	struct tg_get_cursor_update_pending_params *p = &params->tg_get_cursor_update_pending_params;
+
+	*p->out_pending = p->tg->funcs->get_cursor_update_pending(p->tg);
+}
+
 void hwss_dmub_hw_lock_mgr_cmd(union block_sequence_params *params)
 {
 	struct dmub_hw_lock_mgr_cmd_params *p = &params->dmub_hw_lock_mgr_cmd_params;
@@ -6742,6 +6752,21 @@ void hwss_add_mpc_cursor_lock(struct block_sequence_state *seq_state,
 	}
 }
 
+void hwss_add_tg_get_cursor_update_pending(struct block_sequence_state *seq_state,
+		struct pipe_ctx *pipe_ctx,
+		bool *out_pending)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
+		struct tg_get_cursor_update_pending_params *p =
+			&seq_state->steps[*seq_state->num_steps].params.tg_get_cursor_update_pending_params;
+
+		seq_state->steps[*seq_state->num_steps].func = TG_GET_CURSOR_UPDATE_PENDING;
+		p->tg = pipe_ctx->stream_res.tg;
+		p->out_pending = out_pending;
+		(*seq_state->num_steps)++;
+	}
+}
+
 void hwss_add_dmub_hw_lock_mgr_cmd(struct block_sequence_state *seq_state,
 		const struct dmub_hw_lock_mgr_cmd_params *params)
 {
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_stream.c b/drivers/gpu/drm/amd/display/dc/core/dc_stream.c
index 29e09109f5ec..653eb412c5a4 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_stream.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_stream.c
@@ -876,36 +876,40 @@ uint32_t dc_otg_get_vblank_counter(struct dc *dc, int otg_inst)
 	return tg->funcs->get_frame_count(tg);
 }
 
+/**
+ * dc_stream_get_cursor_update_status() - Read whether a cursor update is pending
+ * @stream: The stream whose OTG to read.
+ * @status: Filled with the cursor update state of the stream's OTG.
+ *
+ * Read only. Exits IPS for the register access, like
+ * dc_stream_get_vblank_counter(). The read goes through the
+ * get_cursor_update_pending hardware sequencer hook.
+ *
+ * Return: true if @status was filled, false if the stream has no OTG or the
+ * ASIC has no hook for it.
+ */
 bool dc_stream_get_cursor_update_status(const struct dc_stream_state *stream,
 		struct dc_cursor_update_status *status)
 {
-	uint8_t i;
 	struct dc *dc;
-	struct resource_context *res_ctx;
+	struct pipe_ctx *otg_master;
 
 	if (!stream || !stream->ctx || !status)
 		return false;
 
 	dc = stream->ctx->dc;
-	res_ctx = &dc->current_state->res_ctx;
-
-	for (i = 0; i < MAX_PIPES; i++) {
-		struct timing_generator *tg = res_ctx->pipe_ctx[i].stream_res.tg;
-
-		if (res_ctx->pipe_ctx[i].stream != stream || !tg)
-			continue;
-
-		if (!tg->funcs->get_cursor_update_pending)
-			return false;
+	if (!dc->hwss.get_cursor_update_pending)
+		return false;
 
-		dc_exit_ips_for_hw_access(dc);
+	otg_master = resource_get_otg_master_for_stream(&dc->current_state->res_ctx, stream);
+	if (!otg_master || !otg_master->stream_res.tg)
+		return false;
 
-		status->update_pending = tg->funcs->get_cursor_update_pending(tg);
-		status->fw_offload = dc_dmub_srv_is_cursor_offload_enabled(dc);
-		return true;
-	}
+	dc_exit_ips_for_hw_access(dc);
 
-	return false;
+	status->update_pending = dc->hwss.get_cursor_update_pending(dc, otg_master);
+	status->fw_offload = dc_dmub_srv_is_cursor_offload_enabled(dc);
+	return true;
 }
 
 bool dc_stream_send_dp_sdp(const struct dc_stream_state *stream,
diff --git a/drivers/gpu/drm/amd/display/dc/dc_stream.h b/drivers/gpu/drm/amd/display/dc/dc_stream.h
index 951091a549fb..692770511a0f 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_stream.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_stream.h
@@ -454,18 +454,17 @@ struct dc_stream_state *dc_get_stream_at_index(struct dc *dc, uint8_t i);
 uint32_t dc_stream_get_vblank_counter(const struct dc_stream_state *stream);
 uint32_t dc_otg_get_vblank_counter(struct dc *dc, int otg_inst);
 
+/**
+ * struct dc_cursor_update_status - Cursor update state of a stream's OTG
+ * @update_pending: A cursor update is programmed and waiting for VUPDATE.
+ * @fw_offload: DMUB firmware programs the cursor, so an update may not have
+ *              reached the hardware yet.
+ */
 struct dc_cursor_update_status {
-	/* a cursor write is waiting for VUPDATE */
 	bool update_pending;
-	/* DMUB firmware programs the cursor, so a write may not have reached the hardware yet */
 	bool fw_offload;
 };
 
-/*
- * Read whether a cursor update of the stream's OTG is waiting for VUPDATE.
- * Read only; exits IPS like dc_stream_get_vblank_counter. Returns false if the
- * ASIC cannot report it or the stream has no OTG.
- */
 bool dc_stream_get_cursor_update_status(const struct dc_stream_state *stream,
 		struct dc_cursor_update_status *status);
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
index cac132ab552a..b7e2fcfcdc76 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
@@ -2311,6 +2311,20 @@ void dcn10_cursor_lock(struct dc *dc, struct pipe_ctx *pipe, bool lock)
 	}
 }
 
+bool dcn10_get_cursor_update_pending(struct dc *dc, struct pipe_ctx *pipe)
+{
+	union block_sequence_params params = { 0 };
+	bool pending = false;
+
+	(void)dc;
+
+	params.tg_get_cursor_update_pending_params.tg = pipe->stream_res.tg;
+	params.tg_get_cursor_update_pending_params.out_pending = &pending;
+	hwss_tg_get_cursor_update_pending(&params);
+
+	return pending;
+}
+
 static bool wait_for_reset_trigger_to_occur(
 	struct dc_context *dc_ctx,
 	struct timing_generator *tg)
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
index 5f90b66994d3..2ce7f1454d3e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
@@ -61,6 +61,7 @@ void dcn10_tg_lock(struct tg_lock_params *params);
 bool dcn10_build_cursor_lock_sequence(struct dc *dc, struct pipe_ctx *pipe, bool lock,
 		struct cursor_lock_sequence_params *params);
 void dcn10_cursor_lock(struct dc *dc, struct pipe_ctx *pipe, bool lock);
+bool dcn10_get_cursor_update_pending(struct dc *dc, struct pipe_ctx *pipe);
 void dcn10_blank_pixel_data(
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
index 89f750a10539..37c6a737f6ca 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
@@ -61,6 +61,7 @@ static const struct hw_sequencer_funcs dcn20_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn20_prepare_bandwidth,
 	.optimize_bandwidth = dcn20_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
index 30bc6b50511a..cf9bb59e017c 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
@@ -61,6 +61,7 @@ static const struct hw_sequencer_funcs dcn21_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn20_prepare_bandwidth,
 	.optimize_bandwidth = dcn20_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
index 9b99bdc63407..4dd84fc3f799 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
@@ -62,6 +62,7 @@ static const struct hw_sequencer_funcs dcn30_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn30_prepare_bandwidth,
 	.optimize_bandwidth = dcn20_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
index fb904b7821dc..afef2d9ee01b 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
@@ -63,6 +63,7 @@ static const struct hw_sequencer_funcs dcn301_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn20_prepare_bandwidth,
 	.optimize_bandwidth = dcn20_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
index ff01f2aa8da1..b86f721b32a2 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
@@ -65,6 +65,7 @@ static const struct hw_sequencer_funcs dcn31_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn20_prepare_bandwidth,
 	.optimize_bandwidth = dcn20_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
index a8a4a907a1c2..4ee31eaf3b3a 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
@@ -67,6 +67,7 @@ static const struct hw_sequencer_funcs dcn314_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn20_prepare_bandwidth,
 	.optimize_bandwidth = dcn20_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
index 8053d3dd85bd..36104683ff50 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
@@ -65,6 +65,7 @@ static const struct hw_sequencer_funcs dcn32_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn32_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn32_prepare_bandwidth,
 	.optimize_bandwidth = dcn20_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
index 1fa868defe98..c5b0407e8df6 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
@@ -69,6 +69,7 @@ static const struct hw_sequencer_funcs dcn35_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn35_prepare_bandwidth,
 	.optimize_bandwidth = dcn35_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
index 60e73ca22843..2fb3ef43157d 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
@@ -68,6 +68,7 @@ static const struct hw_sequencer_funcs dcn351_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn10_lock_all_pipes,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn35_prepare_bandwidth,
 	.optimize_bandwidth = dcn35_optimize_bandwidth,
 	.update_bandwidth = dcn20_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
index 6f868d859258..af287faa697c 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
@@ -45,6 +45,7 @@ static const struct hw_sequencer_funcs dcn401_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn401_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn401_prepare_bandwidth,
 	.prepare_bandwidth_sequence = dcn401_prepare_bandwidth_sequence,
 	.optimize_bandwidth = dcn401_optimize_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
index a38882bb309b..6784ad426f77 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
@@ -47,6 +47,7 @@ static const struct hw_sequencer_funcs dcn42_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn401_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn42_prepare_bandwidth,
 	.optimize_bandwidth = dcn42_optimize_bandwidth,
 	.update_bandwidth = dcn401_update_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
index cdaa60b7ff03..2feb276e1ff0 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
@@ -47,6 +47,7 @@ static const struct hw_sequencer_funcs dcn60_funcs = {
 	.tg_lock = dcn20_tg_lock,
 	.interdependent_update_lock = dcn401_interdependent_update_lock,
 	.cursor_lock = dcn10_cursor_lock,
+	.get_cursor_update_pending = dcn10_get_cursor_update_pending,
 	.prepare_bandwidth = dcn401_prepare_bandwidth,
 	.prepare_bandwidth_sequence = dcn401_prepare_bandwidth_sequence,
 	.optimize_bandwidth = dcn401_optimize_bandwidth,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 485114af0449..dab8f0e09b3a 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -1272,6 +1272,16 @@ struct cursor_lock_sequence_params {
 	struct mpc_cursor_lock_params mpc_lock;
 };
 
+/**
+ * struct tg_get_cursor_update_pending_params - Read whether a cursor update waits for VUPDATE
+ * @tg: Timing generator of the stream's OTG master pipe.
+ * @out_pending: Receives true if a cursor update is waiting for VUPDATE.
+ */
+struct tg_get_cursor_update_pending_params {
+	struct timing_generator *tg;
+	bool *out_pending;
+};
+
 struct setup_periodic_interrupt_params {
 	struct timing_generator *tg;
 	uint32_t start_line;
@@ -1662,6 +1672,7 @@ union block_sequence_params {
 	struct tg_delay_cursor_until_vupdate_params tg_delay_cursor_until_vupdate_params;
 	struct mpc_cursor_lock_params mpc_cursor_lock_params;
 	struct dmub_hw_lock_mgr_cmd_params dmub_hw_lock_mgr_cmd_params;
+	struct tg_get_cursor_update_pending_params tg_get_cursor_update_pending_params;
 	struct setup_periodic_interrupt_params setup_periodic_interrupt_params;
 	struct send_cursor_info_to_dmu_params send_cursor_info_to_dmu_params;
 	struct hubp_set_cursor_attributes_params hubp_set_cursor_attributes_params;
@@ -2057,6 +2068,7 @@ enum block_sequence_func {
 	XFM_SET_OUTPUT_CSC,
 	DPP_SET_CSC_DEFAULT,
 	DPP_SET_CURSOR_POSITION,
+	TG_GET_CURSOR_UPDATE_PENDING,
 	/* This must be the last value in this enum, add new ones above */
 	HWSS_BLOCK_SEQUENCE_FUNC_COUNT
 };
@@ -2136,6 +2148,7 @@ struct hw_sequencer_funcs {
 	void (*set_flip_control_gsl)(struct pipe_ctx *pipe_ctx,
 			bool flip_immediate);
 	void (*cursor_lock)(struct dc *dc, struct pipe_ctx *pipe, bool lock);
+	bool (*get_cursor_update_pending)(struct dc *dc, struct pipe_ctx *pipe);
 
 	/* Timing Related */
 	void (*get_position)(struct pipe_ctx **pipe_ctx, int num_pipes,
@@ -2499,7 +2512,7 @@ void set_drr_and_clear_adjust_pending(
 struct dpp_cursor_attributes calc_sdr_cursor_attributes(struct pipe_ctx *pipe_ctx);
 
 void hwss_execute_sequence(struct dc *dc,
-		struct block_sequence block_sequence[MAX_HWSS_BLOCK_SEQUENCE_SIZE],
+		struct block_sequence *block_sequence,
 		int num_steps);
 
 void hwss_build_fast_sequence(struct dc *dc,
@@ -2850,6 +2863,8 @@ void hwss_tg_delay_cursor_until_vupdate(union block_sequence_params *params);
 
 void hwss_mpc_cursor_lock(union block_sequence_params *params);
 
+void hwss_tg_get_cursor_update_pending(union block_sequence_params *params);
+
 void hwss_dmub_hw_lock_mgr_cmd(union block_sequence_params *params);
 
 void hwss_begin_cursor_offload_update(struct dc *dc, union block_sequence_params *params);
@@ -3446,6 +3461,10 @@ void hwss_add_tg_delay_cursor_until_vupdate(struct block_sequence_state *seq_sta
 void hwss_add_mpc_cursor_lock(struct block_sequence_state *seq_state,
 		const struct mpc_cursor_lock_params *params);
 
+void hwss_add_tg_get_cursor_update_pending(struct block_sequence_state *seq_state,
+		struct pipe_ctx *pipe_ctx,
+		bool *out_pending);
+
 void hwss_add_dmub_hw_lock_mgr_cmd(struct block_sequence_state *seq_state,
 		const struct dmub_hw_lock_mgr_cmd_params *params);
 
-- 
2.53.0

