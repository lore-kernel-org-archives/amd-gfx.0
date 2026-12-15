Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010EC606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xFKls7hI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 884B41122CC;
	Tue, 15 Dec 2026 21:19:23 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013020.outbound.protection.outlook.com
 [40.107.201.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81AC41122CA
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:19:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b+twK/JMMJbpB5psZ98qg+C9Y1CLZ76lUMFUCc1GqLNtgcpNibheAK+VLiuun866N8eFHV4W0mP2bhNZiPv90XKreYW2yNe0WvqzT0ivK4xLVrsnAtizzIiw0WjBAqWtZtiXyF9+n5ZPdYz2iYMMEQRjVZPrP/SgldPgEylsslvmwuSAUGBMqPmamuNiRUnO8auG2n35qROjhUldNhuh0dZvbjUsokYI29EHYGZL8nOzo3re2aPBPyAqYXX5C3ddagyXjAn3uCnSsUas4Fo8DzOicNSMzsMC3rsKJXMKGYp1EVuikYmSbHklNLU0GI//BeoQXabtBAI1OI0Hzvh1fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZXxMC7FOw+dMuav1Ca+bTpphd3m87qNRvCue5HvM0M=;
 b=fNr06ms2f6fkwpP4ieCsRbYC3ReIesqWMCD8bcDIwiWeg2fv2wVEFzVW6biUNYnBq69EV0+cjpeD+SlKTTy2D3ELixfcYR6bThhinyu/RePq/lNb1G4Dt8G+Bv0Yr8PAEwLDJM9iLzPT5kY8EK07AQ714VMc2ByDlJTZJXluefoknAbq+Yvk7gnFY4Afs3saYg0DjTeHtKbYQIFhy97xB9pnQRqoD2sLllDSsbFK34udsdrIPihgLCKJnrzAxDgdjAyAyCD8ztghG6vQJepG4syp1Q+2jKH/EuQiEtE/IzQStVV+XF+zOJ8i9daH3PVp1TrzJe+B5Pp2InoozdyQmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZXxMC7FOw+dMuav1Ca+bTpphd3m87qNRvCue5HvM0M=;
 b=xFKls7hIxummSAMEI6dOeOMSDwbWeY1SbTLWUkJ0946l8PgCejErXH4gIBYbMz2qF4uVACzD5jruMxhgDyFq64aDMBEg19STwQtJV+nibpXyNrzdlphk9gsZ42UeAmxJPV/QzLD7uLJY91NQRfJiFG/kYFTI6XjvY9b7roJW/Y4=
Received: from MW4P222CA0016.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::21)
 by LV1PR12MB104611.namprd12.prod.outlook.com (2603:10b6:408:516::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:19:07 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:114:cafe::8f) by MW4P222CA0016.outlook.office365.com
 (2603:10b6:303:114::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:19:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:19:06 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:19:00 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Tomasz Siemek <tomasz.siemek@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>, Piotr Maziarz <piotr.maziarz@amd.com>
Subject: [PATCH 15/29] drm/amd/display: Move info frame programming out of
 ASIC HWSS callbacks
Date: Tue, 15 Dec 2026 16:15:08 -0500
Message-ID: <d41bfba03c6746c47e3eebb6a5d2b00502cc188d.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|LV1PR12MB104611:EE_
X-MS-Office365-Filtering-Correlation-Id: f8b93962-2cd0-4361-e3dc-08df5af10d2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261009221227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 1nvCi7jHxhIZKqxdeML9YskSwUUgcuqc3Kk9+YlZ3mC/0QVSd26LhJTQe/Go88yl6c8bs7cZ1PSumMFVVi0yCKNItv2ars2Dx8P/Ik2FCT0EWmEAKJAllb5aX68OPQgyfKl7L8uP0GMzUKn2qtpkNtABI1z8GRXkawi6eVVNrvOrCCZdnCDOdx67W04mlg6/xIGQwYWi2fPXw4skgcZe+zaq3ZvkPh38X8sjEJBg5S+X55otInK3MW/pmtk1hD9DMhw+UQ6kI2uHiJ2tGRX+VYyn/IRmA5jkufhJGOEWP5thJ6mmCTaXC3rOzFVHs4E1yCWWZ+eabMl9rTTtzWaXlqxkA56KleKKqnnIwGshlnzJiDPuTsgJ5pWPIuco7Yh6jyymMJ55GM4DHdnYz5NZxpP0fUYo8lPgT2abkzNrgLre0fO4jif9wi0rDpTOaOgtvJiUlYYSv2B8kup3nt1S5o5mBUvjsqW77cFzBqtQLARXwVdiXx3pqdOJZGczctsDsV12LUjVSZRtNPlHGLXvAbcv3eNg/inAtb8UGbo2wTxqfttnhTKzX0E7IyLBf4qnqy1YkoP97NWKTAEVl1fWei5xs5BbaaDwpG7Y5XK25ZaOnggBw6F4e4MbLjWNLw/oeVqnGT5IVYCLDF1hIclsoL2U/FIlLDlhlmwYjqBShlbS4oYLHSeuq5oNVtf436dPf1CQbDqLqYCVbwmguwEVKA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009221227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hJ4V1/frVSlOMDRP1AKzx0bEZubX31sRwhZHZPcjr9eUYUn4Ee5OKeSZydRyCp6ZenE+23n1Jt3RFRISzguDVpv6xYfgBAk5DXAS69TyTlelYsD0f+oiQVEsRSuEigFZJUGf2ggzRsKuhXIIomVA1Pnk5BPVe0j0E8kFcxGQD2UUmVeUmWwH+HdvT1acC3N1sgy/GL1EDF45+e5sJ20Ob8cQfPxzG8p06F5jeK+vsKkija6wOF9J2zu9eEDhRdVNlmUXDpcmZBayMemPh6spQyyVOeiyFerYXxbkDU4KCWsbZy3ozk866x2fTLBY1b9YSDA6Ob0sOt9hxNp+KR8oNQCNJ2jdR/fO6BLR8an/AbnnkOPsbOVwkkhkJlI0ShgAZRlLb8+J713NzF2EPAW/e2jN6w2xww1dRCRDi0t96bXcNsL6bKgwAlVUBjz7t/IU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:19:06.3352 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f8b93962-2cd0-4361-e3dc-08df5af10d2f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB104611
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

From: Tomasz Siemek <tomasz.siemek@amd.com>

[Why]
Info frame programming was selected through the ASIC-specific
hwss.update_info_frame callback, which duplicated the signal handling
in dce110, dcn30 and dcn31. The fast update sequence still ran it
inside the composite HWSS_UPDATE_INFO_FRAME step. The six info packet
steps the stream update sequence emits carried only a pipe_ctx, so
their executors looked up the stream encoder and the info frame in
pipe_ctx->stream_res while the sequence ran, against the BLS contract.

[How]
- Carry the stream encoder and a reference to the encoder info frame in
  each info packet step, resolved when the sequence is built. The info
  frame is referenced rather than copied because it is too large to
  embed in every step; it lives in pipe_ctx->stream_res, which outlives
  execution. The adders skip a step whose encoder is missing, which the
  executors already treated as a no-op.
- Move the per-encoder info frame builder from dc.c to
  hwss_add_update_info_frame_sequence(), which detects 128b/132b
  through the link service. Use it in hwss_build_fast_sequence() too,
  and remove HWSS_UPDATE_INFO_FRAME with its params and executor.
- Add hwss_update_info_frame() for the paths that do not build a
  sequence: stream updates without BLS, enable_stream,
  link_set_dpms_on, the DP CRTC test pattern and the HDMI FRL preferred
  link settings. It selects the signal type with the same helper used
  by hwss_add_update_info_frame_sequence() (hwss_get_info_frame_type())
  and calls the matching DIO, HPO FRL or HPO DP stream encoder info
  packet callbacks directly.
- Remove the update_info_frame hook together with
  dce110_update_info_frame(), dcn30_update_info_frame() and
  dcn31_update_info_frame().
- Set firmware_controlled_hdr_info_packet for DP in
  resource_build_info_frame(), so every path sends it as
  dcn31_update_info_frame() did; the stream update sequence skipped it.

Cc: Alvin Lee <alvin.lee2@amd.com>
Co-developed-by: Piotr Maziarz <piotr.maziarz@amd.com>
Signed-off-by: Piotr Maziarz <piotr.maziarz@amd.com>
Signed-off-by: Tomasz Siemek <tomasz.siemek@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/dc/core/dc.c      |  47 +--
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 292 +++++++++++++-----
 .../gpu/drm/amd/display/dc/core/dc_resource.c |   1 +
 .../dc/dio/dcn20/dcn20_stream_encoder.c       |   2 +-
 .../dc/dio/dcn30/dcn30_dio_stream_encoder.c   |   2 +-
 .../dc/dio/dcn30/dcn30_dio_stream_encoder.h   |   2 +-
 .../dc/dio/dcn314/dcn314_dio_stream_encoder.h |   2 +-
 .../dc/dio/dcn35/dcn35_dio_stream_encoder.h   |   2 +-
 .../hpo/dcn31/dcn31_hpo_dp_stream_encoder.c   |   2 +-
 .../amd/display/dc/hwss/dce110/dce110_hwseq.c |  36 +--
 .../amd/display/dc/hwss/dce110/dce110_hwseq.h |   2 -
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.h   |   1 -
 .../amd/display/dc/hwss/dcn10/dcn10_init.c    |   1 -
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   |   2 +-
 .../amd/display/dc/hwss/dcn20/dcn20_init.c    |   1 -
 .../amd/display/dc/hwss/dcn201/dcn201_init.c  |   1 -
 .../amd/display/dc/hwss/dcn21/dcn21_init.c    |   1 -
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |  39 ---
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.h   |   1 -
 .../amd/display/dc/hwss/dcn30/dcn30_init.c    |   1 -
 .../amd/display/dc/hwss/dcn301/dcn301_init.c  |   1 -
 .../amd/display/dc/hwss/dcn31/dcn31_hwseq.c   |  54 ----
 .../amd/display/dc/hwss/dcn31/dcn31_hwseq.h   |   2 -
 .../amd/display/dc/hwss/dcn31/dcn31_init.c    |   1 -
 .../amd/display/dc/hwss/dcn314/dcn314_init.c  |   1 -
 .../amd/display/dc/hwss/dcn32/dcn32_init.c    |   1 -
 .../amd/display/dc/hwss/dcn35/dcn35_init.c    |   1 -
 .../amd/display/dc/hwss/dcn351/dcn351_init.c  |   1 -
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |   2 +-
 .../amd/display/dc/hwss/dcn401/dcn401_init.c  |   1 -
 .../amd/display/dc/hwss/dcn42/dcn42_init.c    |   1 -
 .../amd/display/dc/hwss/dcn60/dcn60_init.c    |   1 -
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  51 +--
 .../amd/display/dc/inc/hw/stream_encoder.h    |   4 +-
 .../display/dc/link/accessories/link_dp_cts.c |   2 +-
 .../drm/amd/display/dc/link/link_dpms_v1.c    |   2 +-
 .../display/dc/link/protocols/link_hdmi_frl.c |   2 +-
 37 files changed, 265 insertions(+), 301 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc.c b/drivers/gpu/drm/amd/display/dc/core/dc.c
index f3c93fd130bf..8b4c1052c1df 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc.c
@@ -4217,49 +4217,6 @@ static void program_cursor_position_sequence(
 	}
 }
 
-static void add_update_info_frame_sequence(
-		struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx)
-{
-	bool is_hdmi_tmds;
-	bool is_dp;
-	bool is_hdmi_frl;
-
-	if (!pipe_ctx || !pipe_ctx->stream)
-		return;
-
-	if (pipe_ctx->stream_res.stream_enc == NULL &&
-			pipe_ctx->stream_res.hpo_frl_stream_enc == NULL)
-		return;
-
-	is_hdmi_tmds = dc_is_hdmi_tmds_signal(pipe_ctx->stream->signal);
-	is_dp = dc_is_dp_signal(pipe_ctx->stream->signal);
-
-	is_hdmi_frl = dc_is_hdmi_frl_signal(pipe_ctx->stream->signal);
-	if (!is_hdmi_tmds && !is_dp && !is_hdmi_frl)
-		return;
-
-	if (is_hdmi_tmds) {
-		hwss_add_stream_enc_update_hdmi_info_packets(seq_state, pipe_ctx);
-		return;
-	}
-
-	if (is_hdmi_frl) {
-		hwss_add_hpo_frl_stream_enc_update_hdmi_info_packets(seq_state, pipe_ctx);
-		return;
-	}
-
-	if (is_dp) {
-		if (dp_is_128b_132b_signal(pipe_ctx)) {
-			hwss_add_hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num(seq_state, pipe_ctx);
-			hwss_add_hpo_dp_stream_enc_update_dp_info_packets(seq_state, pipe_ctx);
-		} else {
-			hwss_add_stream_enc_update_dp_info_packets_sdp_line_num(seq_state, pipe_ctx);
-			hwss_add_stream_enc_update_dp_info_packets(seq_state, pipe_ctx);
-		}
-	}
-}
-
 static void add_link_update_dsc_config_sequence(
 		struct block_sequence_state *seq_state,
 		struct pipe_ctx *pipe_ctx)
@@ -4347,7 +4304,7 @@ static void commit_planes_do_stream_update_sequence(struct dc *dc,
 					stream_update->vtem_infopacket ||
 					stream_update->avi_infopacket) {
 				resource_build_info_frame(pipe_ctx);
-				add_update_info_frame_sequence(&seq_state, pipe_ctx);
+				hwss_add_update_info_frame_sequence(&seq_state, dc, pipe_ctx);
 
 				/* The step only writes DPCD when the debug flag is set, so gate emission on it here. */
 				if (dc_is_dp_signal(pipe_ctx->stream->signal) &&
@@ -4524,7 +4481,7 @@ static void commit_planes_do_stream_update(struct dc *dc,
 					stream_update->vtem_infopacket ||
 					stream_update->avi_infopacket) {
 				resource_build_info_frame(pipe_ctx);
-				dc->hwss.update_info_frame(pipe_ctx);
+				hwss_update_info_frame(pipe_ctx);
 
 				if (dc_is_dp_signal(pipe_ctx->stream->signal))
 					dc->link_srv->dp_trace_source_sequence(
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 60e0d327610e..8abe3e3a0056 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -1382,10 +1382,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 
 	if (stream->update_flags.bits.info_frame) {
 		resource_build_info_frame(pipe_ctx);
-		block_sequence[*num_steps].params.update_info_frame_params.dc = dc;
-		block_sequence[*num_steps].params.update_info_frame_params.pipe_ctx = pipe_ctx;
-		block_sequence[*num_steps].func = HWSS_UPDATE_INFO_FRAME;
-		(*num_steps)++;
+		hwss_add_update_info_frame_sequence(&seq_state, dc, pipe_ctx);
 
 		/* The step only writes DPCD when the debug flag is set, so gate emission on it here. */
 		if (dc_is_dp_signal(pipe_ctx->stream->signal) && dc->debug.enable_driver_sequence_debug)
@@ -1777,9 +1774,6 @@ void hwss_execute_sequence(struct dc *dc,
 						params->setup_periodic_interrupt_params.start_line,
 						params->setup_periodic_interrupt_params.end_line);
 			break;
-		case HWSS_UPDATE_INFO_FRAME:
-			hwss_update_info_frame(dc, params);
-			break;
 		case HUBP_SET_DMDATA_ATTRIBUTES:
 			hwss_set_dmdata_attributes(params);
 			break;
@@ -3756,12 +3750,81 @@ void hwss_hubp_enable_3dlut_fl(union block_sequence_params *params)
 		hubp->funcs->hubp_enable_3dlut_fl(hubp, true);
 }
 
-void hwss_update_info_frame(struct dc *dc, union block_sequence_params *params)
+enum hwss_info_frame_type {
+	HWSS_INFO_FRAME_TYPE_NONE,
+	HWSS_INFO_FRAME_TYPE_HDMI_TMDS,
+	HWSS_INFO_FRAME_TYPE_HDMI_FRL,
+	HWSS_INFO_FRAME_TYPE_DP_128B_132B,
+	HWSS_INFO_FRAME_TYPE_DP_8B_10B,
+};
+
+static enum hwss_info_frame_type hwss_get_info_frame_type(struct dc *dc,
+		struct pipe_ctx *pipe_ctx)
+{
+	enum signal_type signal;
+
+	if (!pipe_ctx || !pipe_ctx->stream)
+		return HWSS_INFO_FRAME_TYPE_NONE;
+
+	if (pipe_ctx->stream_res.stream_enc == NULL &&
+			pipe_ctx->stream_res.hpo_frl_stream_enc == NULL)
+		return HWSS_INFO_FRAME_TYPE_NONE;
+
+	signal = pipe_ctx->stream->signal;
+	if (dc_is_hdmi_tmds_signal(signal))
+		return HWSS_INFO_FRAME_TYPE_HDMI_TMDS;
+	if (dc_is_hdmi_frl_signal(signal))
+		return HWSS_INFO_FRAME_TYPE_HDMI_FRL;
+	if (!dc_is_dp_signal(signal))
+		return HWSS_INFO_FRAME_TYPE_NONE;
+
+	return dc->link_srv->dp_is_128b_132b_signal(pipe_ctx) ?
+			HWSS_INFO_FRAME_TYPE_DP_128B_132B : HWSS_INFO_FRAME_TYPE_DP_8B_10B;
+}
+
+void hwss_update_info_frame(struct pipe_ctx *pipe_ctx)
 {
-	struct pipe_ctx *pipe_ctx = params->update_info_frame_params.pipe_ctx;
+	const struct encoder_info_frame *info_frame;
+	struct stream_encoder *dio;
+	struct hpo_frl_stream_encoder *hpo_frl;
+	struct hpo_dp_stream_encoder *hpo_dp;
 
-	if (dc->hwss.update_info_frame)
-		dc->hwss.update_info_frame(pipe_ctx);
+	if (!pipe_ctx || !pipe_ctx->stream)
+		return;
+
+	info_frame = &pipe_ctx->stream_res.encoder_info_frame;
+	dio = pipe_ctx->stream_res.stream_enc;
+	hpo_frl = pipe_ctx->stream_res.hpo_frl_stream_enc;
+	hpo_dp = pipe_ctx->stream_res.hpo_dp_stream_enc;
+
+	switch (hwss_get_info_frame_type(pipe_ctx->stream->ctx->dc, pipe_ctx)) {
+	case HWSS_INFO_FRAME_TYPE_HDMI_TMDS:
+		if (dio && dio->funcs->update_hdmi_info_packets)
+			dio->funcs->update_hdmi_info_packets(dio, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_HDMI_FRL:
+		if (hpo_frl && hpo_frl->funcs->update_hdmi_info_packets)
+			hpo_frl->funcs->update_hdmi_info_packets(hpo_frl, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_DP_128B_132B:
+		if (!hpo_dp)
+			break;
+		if (hpo_dp->funcs->update_dp_info_packets_sdp_line_num)
+			hpo_dp->funcs->update_dp_info_packets_sdp_line_num(hpo_dp, info_frame);
+		if (hpo_dp->funcs->update_dp_info_packets)
+			hpo_dp->funcs->update_dp_info_packets(hpo_dp, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_DP_8B_10B:
+		if (!dio)
+			break;
+		if (dio->funcs->update_dp_info_packets_sdp_line_num)
+			dio->funcs->update_dp_info_packets_sdp_line_num(dio, info_frame);
+		if (dio->funcs->update_dp_info_packets)
+			dio->funcs->update_dp_info_packets(dio, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_NONE:
+		break;
+	}
 }
 
 void hwss_setup_periodic_interrupt(struct dc *dc, struct pipe_ctx *pipe_ctx)
@@ -4806,56 +4869,60 @@ void hwss_phantom_hubp_post_enable(union block_sequence_params *params)
 
 void hwss_stream_enc_update_hdmi_info_packets(union block_sequence_params *params)
 {
-	if (params->stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.stream_enc &&
-	    params->stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.stream_enc->funcs->update_hdmi_info_packets)
-		params->stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.stream_enc->funcs->update_hdmi_info_packets(
-			params->stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.stream_enc,
-			&params->stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.encoder_info_frame);
+	const struct stream_enc_update_hdmi_info_packets_params *p =
+			&params->stream_enc_update_hdmi_info_packets_params;
+
+	if (p->stream_enc && p->stream_enc->funcs->update_hdmi_info_packets)
+		p->stream_enc->funcs->update_hdmi_info_packets(p->stream_enc, p->info_frame);
 }
 
 void hwss_hpo_frl_stream_enc_update_hdmi_info_packets(union block_sequence_params *params)
 {
-	if (params->hpo_frl_stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.hpo_frl_stream_enc &&
-	    params->hpo_frl_stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.hpo_frl_stream_enc->funcs->update_hdmi_info_packets)
-		params->hpo_frl_stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.hpo_frl_stream_enc->funcs->update_hdmi_info_packets(
-			params->hpo_frl_stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.hpo_frl_stream_enc,
-			&params->hpo_frl_stream_enc_update_hdmi_info_packets_params.pipe_ctx->stream_res.encoder_info_frame);
+	const struct hpo_frl_stream_enc_update_hdmi_info_packets_params *p =
+			&params->hpo_frl_stream_enc_update_hdmi_info_packets_params;
+
+	if (p->hpo_frl_stream_enc && p->hpo_frl_stream_enc->funcs->update_hdmi_info_packets)
+		p->hpo_frl_stream_enc->funcs->update_hdmi_info_packets(p->hpo_frl_stream_enc,
+				p->info_frame);
 }
 
 void hwss_hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num(union block_sequence_params *params)
 {
-	if (params->hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.hpo_dp_stream_enc &&
-	    params->hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.hpo_dp_stream_enc->funcs->update_dp_info_packets_sdp_line_num)
-		params->hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.hpo_dp_stream_enc->funcs->update_dp_info_packets_sdp_line_num(
-			params->hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.hpo_dp_stream_enc,
-			&params->hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.encoder_info_frame);
+	const struct hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params *p =
+			&params->hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params;
+
+	if (p->hpo_dp_stream_enc && p->hpo_dp_stream_enc->funcs->update_dp_info_packets_sdp_line_num)
+		p->hpo_dp_stream_enc->funcs->update_dp_info_packets_sdp_line_num(p->hpo_dp_stream_enc,
+				p->info_frame);
 }
 
 void hwss_hpo_dp_stream_enc_update_dp_info_packets(union block_sequence_params *params)
 {
-	if (params->hpo_dp_stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.hpo_dp_stream_enc &&
-	    params->hpo_dp_stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.hpo_dp_stream_enc->funcs->update_dp_info_packets)
-		params->hpo_dp_stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.hpo_dp_stream_enc->funcs->update_dp_info_packets(
-			params->hpo_dp_stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.hpo_dp_stream_enc,
-			&params->hpo_dp_stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.encoder_info_frame);
+	const struct hpo_dp_stream_enc_update_dp_info_packets_params *p =
+			&params->hpo_dp_stream_enc_update_dp_info_packets_params;
+
+	if (p->hpo_dp_stream_enc && p->hpo_dp_stream_enc->funcs->update_dp_info_packets)
+		p->hpo_dp_stream_enc->funcs->update_dp_info_packets(p->hpo_dp_stream_enc,
+				p->info_frame);
 }
 
 void hwss_stream_enc_update_dp_info_packets_sdp_line_num(union block_sequence_params *params)
 {
-	if (params->stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.stream_enc &&
-	    params->stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num)
-		params->stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num(
-			params->stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.stream_enc,
-			&params->stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx->stream_res.encoder_info_frame);
+	const struct stream_enc_update_dp_info_packets_sdp_line_num_params *p =
+			&params->stream_enc_update_dp_info_packets_sdp_line_num_params;
+
+	if (p->stream_enc && p->stream_enc->funcs->update_dp_info_packets_sdp_line_num)
+		p->stream_enc->funcs->update_dp_info_packets_sdp_line_num(p->stream_enc,
+				p->info_frame);
 }
 
 void hwss_stream_enc_update_dp_info_packets(union block_sequence_params *params)
 {
-	if (params->stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.stream_enc &&
-	    params->stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets)
-		params->stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets(
-			params->stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.stream_enc,
-			&params->stream_enc_update_dp_info_packets_params.pipe_ctx->stream_res.encoder_info_frame);
+	const struct stream_enc_update_dp_info_packets_params *p =
+			&params->stream_enc_update_dp_info_packets_params;
+
+	if (p->stream_enc && p->stream_enc->funcs->update_dp_info_packets)
+		p->stream_enc->funcs->update_dp_info_packets(p->stream_enc, p->info_frame);
 }
 
 void hwss_stream_enc_dp_set_dsc_config(union block_sequence_params *params)
@@ -6809,46 +6876,71 @@ void hwss_add_program_cursor_update_now(struct block_sequence_state *seq_state,
 }
 
 void hwss_add_stream_enc_update_hdmi_info_packets(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx)
+		struct stream_encoder *stream_enc,
+		const struct encoder_info_frame *info_frame)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = STREAM_ENC_UPDATE_HDMI_INFO_PACKETS;
-		seq_state->steps[*seq_state->num_steps].params.stream_enc_update_hdmi_info_packets_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
-	}
+	struct stream_enc_update_hdmi_info_packets_params *p;
+
+	if (!stream_enc || !info_frame || *seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return;
+
+	p = &seq_state->steps[*seq_state->num_steps].params.stream_enc_update_hdmi_info_packets_params;
+	p->stream_enc = stream_enc;
+	p->info_frame = info_frame;
+	seq_state->steps[*seq_state->num_steps].func = STREAM_ENC_UPDATE_HDMI_INFO_PACKETS;
+	(*seq_state->num_steps)++;
 }
 
 void hwss_add_hpo_frl_stream_enc_update_hdmi_info_packets(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx)
+		struct hpo_frl_stream_encoder *hpo_frl_stream_enc,
+		const struct encoder_info_frame *info_frame)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = HPO_FRL_STREAM_ENC_UPDATE_HDMI_INFO_PACKETS;
-		seq_state->steps[*seq_state->num_steps].params.hpo_frl_stream_enc_update_hdmi_info_packets_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
-	}
+	struct hpo_frl_stream_enc_update_hdmi_info_packets_params *p;
+
+	if (!hpo_frl_stream_enc || !info_frame || *seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return;
+
+	p = &seq_state->steps[*seq_state->num_steps].params.hpo_frl_stream_enc_update_hdmi_info_packets_params;
+	p->hpo_frl_stream_enc = hpo_frl_stream_enc;
+	p->info_frame = info_frame;
+	seq_state->steps[*seq_state->num_steps].func = HPO_FRL_STREAM_ENC_UPDATE_HDMI_INFO_PACKETS;
+	(*seq_state->num_steps)++;
 }
 
 void hwss_add_hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx)
+		struct hpo_dp_stream_encoder *hpo_dp_stream_enc,
+		const struct encoder_info_frame *info_frame)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = HPO_DP_STREAM_ENC_UPDATE_DP_INFO_PACKETS_SDP_LINE_NUM;
-		seq_state->steps[*seq_state->num_steps].params.hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
-	}
+	struct hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params *p;
+
+	if (!hpo_dp_stream_enc || !info_frame || *seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return;
+
+	p = &seq_state->steps[*seq_state->num_steps]
+			.params.hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params;
+	p->hpo_dp_stream_enc = hpo_dp_stream_enc;
+	p->info_frame = info_frame;
+	seq_state->steps[*seq_state->num_steps].func = HPO_DP_STREAM_ENC_UPDATE_DP_INFO_PACKETS_SDP_LINE_NUM;
+	(*seq_state->num_steps)++;
 }
 
 /*
  * Clock manager helper functions
  */
 void hwss_add_hpo_dp_stream_enc_update_dp_info_packets(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx)
+		struct hpo_dp_stream_encoder *hpo_dp_stream_enc,
+		const struct encoder_info_frame *info_frame)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = HPO_DP_STREAM_ENC_UPDATE_DP_INFO_PACKETS;
-		seq_state->steps[*seq_state->num_steps].params.hpo_dp_stream_enc_update_dp_info_packets_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
-	}
+	struct hpo_dp_stream_enc_update_dp_info_packets_params *p;
+
+	if (!hpo_dp_stream_enc || !info_frame || *seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return;
+
+	p = &seq_state->steps[*seq_state->num_steps].params.hpo_dp_stream_enc_update_dp_info_packets_params;
+	p->hpo_dp_stream_enc = hpo_dp_stream_enc;
+	p->info_frame = info_frame;
+	seq_state->steps[*seq_state->num_steps].func = HPO_DP_STREAM_ENC_UPDATE_DP_INFO_PACKETS;
+	(*seq_state->num_steps)++;
 }
 
 void hwss_add_clk_mgr_set_max_memclk(struct block_sequence_state *seq_state,
@@ -6874,22 +6966,72 @@ void hwss_add_clk_mgr_update_clocks(struct block_sequence_state *seq_state,
 }
 
 void hwss_add_stream_enc_update_dp_info_packets_sdp_line_num(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx)
+		struct stream_encoder *stream_enc,
+		const struct encoder_info_frame *info_frame)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = STREAM_ENC_UPDATE_DP_INFO_PACKETS_SDP_LINE_NUM;
-		seq_state->steps[*seq_state->num_steps].params.stream_enc_update_dp_info_packets_sdp_line_num_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
-	}
+	struct stream_enc_update_dp_info_packets_sdp_line_num_params *p;
+
+	if (!stream_enc || !info_frame || *seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return;
+
+	p = &seq_state->steps[*seq_state->num_steps].params.stream_enc_update_dp_info_packets_sdp_line_num_params;
+	p->stream_enc = stream_enc;
+	p->info_frame = info_frame;
+	seq_state->steps[*seq_state->num_steps].func = STREAM_ENC_UPDATE_DP_INFO_PACKETS_SDP_LINE_NUM;
+	(*seq_state->num_steps)++;
 }
 
 void hwss_add_stream_enc_update_dp_info_packets(struct block_sequence_state *seq_state,
+		struct stream_encoder *stream_enc,
+		const struct encoder_info_frame *info_frame)
+{
+	struct stream_enc_update_dp_info_packets_params *p;
+
+	if (!stream_enc || !info_frame || *seq_state->num_steps >= MAX_HWSS_BLOCK_SEQUENCE_SIZE)
+		return;
+
+	p = &seq_state->steps[*seq_state->num_steps].params.stream_enc_update_dp_info_packets_params;
+	p->stream_enc = stream_enc;
+	p->info_frame = info_frame;
+	seq_state->steps[*seq_state->num_steps].func = STREAM_ENC_UPDATE_DP_INFO_PACKETS;
+	(*seq_state->num_steps)++;
+}
+
+void hwss_add_update_info_frame_sequence(struct block_sequence_state *seq_state,
+		struct dc *dc,
 		struct pipe_ctx *pipe_ctx)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = STREAM_ENC_UPDATE_DP_INFO_PACKETS;
-		seq_state->steps[*seq_state->num_steps].params.stream_enc_update_dp_info_packets_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
+	enum hwss_info_frame_type type = hwss_get_info_frame_type(dc, pipe_ctx);
+	const struct encoder_info_frame *info_frame;
+
+	if (type == HWSS_INFO_FRAME_TYPE_NONE)
+		return;
+
+	info_frame = &pipe_ctx->stream_res.encoder_info_frame;
+
+	switch (type) {
+	case HWSS_INFO_FRAME_TYPE_HDMI_TMDS:
+		hwss_add_stream_enc_update_hdmi_info_packets(seq_state,
+				pipe_ctx->stream_res.stream_enc, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_HDMI_FRL:
+		hwss_add_hpo_frl_stream_enc_update_hdmi_info_packets(seq_state,
+				pipe_ctx->stream_res.hpo_frl_stream_enc, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_DP_128B_132B:
+		hwss_add_hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num(seq_state,
+				pipe_ctx->stream_res.hpo_dp_stream_enc, info_frame);
+		hwss_add_hpo_dp_stream_enc_update_dp_info_packets(seq_state,
+				pipe_ctx->stream_res.hpo_dp_stream_enc, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_DP_8B_10B:
+		hwss_add_stream_enc_update_dp_info_packets_sdp_line_num(seq_state,
+				pipe_ctx->stream_res.stream_enc, info_frame);
+		hwss_add_stream_enc_update_dp_info_packets(seq_state,
+				pipe_ctx->stream_res.stream_enc, info_frame);
+		break;
+	case HWSS_INFO_FRAME_TYPE_NONE:
+		break;
 	}
 }
 
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index 8b24830f3893..ebe527c3121d 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -5582,6 +5582,7 @@ void resource_build_info_frame(struct pipe_ctx *pipe_ctx)
 										pipe_ctx->stream,
 										info,
 										vstartup_start);
+		info->firmware_controlled_hdr_info_packet = pipe_ctx->stream->firmware_controlled_hdr_info_packet;
 	}
 
 	patch_gamut_packet_checksum(&info->gamut);
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn20/dcn20_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/dio/dcn20/dcn20_stream_encoder.c
index ac6ca7771d2f..ee9784956ea8 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn20/dcn20_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn20/dcn20_stream_encoder.c
@@ -425,7 +425,7 @@ void enc2_set_dynamic_metadata(struct stream_encoder *enc,
 
 static void enc2_stream_encoder_update_dp_info_packets_sdp_line_num(
 		struct stream_encoder *enc,
-		struct encoder_info_frame *info_frame)
+		const struct encoder_info_frame *info_frame)
 {
 	struct dcn10_stream_encoder *enc1 = DCN10STRENC_FROM_STRENC(enc);
 
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.c
index 9757d3bcdf32..72d38308fdf1 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.c
@@ -404,7 +404,7 @@ static void enc3_read_state(struct stream_encoder *enc, struct enc_state *s)
 
 void enc3_stream_encoder_update_dp_info_packets_sdp_line_num(
 		struct stream_encoder *enc,
-		struct encoder_info_frame *info_frame)
+		const struct encoder_info_frame *info_frame)
 {
 	struct dcn10_stream_encoder *enc1 = DCN10STRENC_FROM_STRENC(enc);
 
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.h b/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.h
index 830ce7e47035..774cc7b64277 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.h
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn30/dcn30_dio_stream_encoder.h
@@ -294,7 +294,7 @@ void enc3_stream_encoder_stop_hdmi_info_packets(
 
 void enc3_stream_encoder_update_dp_info_packets_sdp_line_num(
 		struct stream_encoder *enc,
-		struct encoder_info_frame *info_frame);
+		const struct encoder_info_frame *info_frame);
 
 void enc3_stream_encoder_update_dp_info_packets(
 	struct stream_encoder *enc,
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn314/dcn314_dio_stream_encoder.h b/drivers/gpu/drm/amd/display/dc/dio/dcn314/dcn314_dio_stream_encoder.h
index 86548be591be..4b6694b23e9d 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn314/dcn314_dio_stream_encoder.h
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn314/dcn314_dio_stream_encoder.h
@@ -282,7 +282,7 @@ void enc3_stream_encoder_stop_hdmi_info_packets(
 
 void enc3_stream_encoder_update_dp_info_packets_sdp_line_num(
 		struct stream_encoder *enc,
-		struct encoder_info_frame *info_frame);
+		const struct encoder_info_frame *info_frame);
 
 void enc3_stream_encoder_update_dp_info_packets(
 	struct stream_encoder *enc,
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.h b/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.h
index ddb33fdfb4ee..dea1aebdf951 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.h
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.h
@@ -292,7 +292,7 @@ void enc3_stream_encoder_stop_hdmi_info_packets(
 
 void enc3_stream_encoder_update_dp_info_packets_sdp_line_num(
 		struct stream_encoder *enc,
-		struct encoder_info_frame *info_frame);
+		const struct encoder_info_frame *info_frame);
 
 void enc3_stream_encoder_update_dp_info_packets(
 	struct stream_encoder *enc,
diff --git a/drivers/gpu/drm/amd/display/dc/hpo/dcn31/dcn31_hpo_dp_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/hpo/dcn31/dcn31_hpo_dp_stream_encoder.c
index 79d6ab8ed71c..80c8f7151e11 100644
--- a/drivers/gpu/drm/amd/display/dc/hpo/dcn31/dcn31_hpo_dp_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/hpo/dcn31/dcn31_hpo_dp_stream_encoder.c
@@ -433,7 +433,7 @@ static void dcn31_hpo_dp_stream_enc_set_stream_attribute(
 
 static void dcn31_hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num(
 		struct hpo_dp_stream_encoder *enc,
-		struct encoder_info_frame *info_frame)
+		const struct encoder_info_frame *info_frame)
 {
 	struct dcn31_hpo_dp_stream_encoder *enc3 = DCN3_1_HPO_DP_STREAM_ENC_FROM_HPO_STREAM_ENC(enc);
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
index 3db6a408129d..d5a516529798 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
@@ -636,38 +636,6 @@ dce110_set_output_transfer_func(struct set_output_transfer_func_params *params)
 
 #endif
 
-void dce110_update_info_frame(struct pipe_ctx *pipe_ctx)
-{
-	bool is_hdmi_tmds;
-	bool is_dp;
-
-	ASSERT(pipe_ctx->stream);
-
-	if (pipe_ctx->stream_res.stream_enc == NULL)
-		return;  /* this is not root pipe */
-
-	is_hdmi_tmds = dc_is_hdmi_tmds_signal(pipe_ctx->stream->signal);
-	is_dp = dc_is_dp_signal(pipe_ctx->stream->signal);
-
-	if (!is_hdmi_tmds && !is_dp)
-		return;
-
-	if (is_hdmi_tmds)
-		pipe_ctx->stream_res.stream_enc->funcs->update_hdmi_info_packets(
-			pipe_ctx->stream_res.stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	else {
-		if (pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num)
-			pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num(
-				pipe_ctx->stream_res.stream_enc,
-				&pipe_ctx->stream_res.encoder_info_frame);
-
-		pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets(
-			pipe_ctx->stream_res.stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	}
-}
-
 static void
 dce110_external_encoder_control(enum bp_external_encoder_control_action action,
 				struct dc_link *link,
@@ -731,7 +699,6 @@ void dce110_enable_stream(struct pipe_ctx *pipe_ctx)
 		pipe_ctx->stream->link->cur_link_settings.lane_count;
 	struct dc_crtc_timing *timing = &pipe_ctx->stream->timing;
 	struct dc_link *link = pipe_ctx->stream->link;
-	const struct dc *dc = link->dc;
 	const struct link_hwss *link_hwss = get_link_hwss(link, &pipe_ctx->link_res);
 	uint32_t active_total_with_borders;
 	uint32_t early_control = 0;
@@ -739,7 +706,7 @@ void dce110_enable_stream(struct pipe_ctx *pipe_ctx)
 
 	link_hwss->setup_stream_encoder(pipe_ctx);
 
-	dc->hwss.update_info_frame(pipe_ctx);
+	hwss_update_info_frame(pipe_ctx);
 
 	/* enable early control to avoid corruption on DP monitor*/
 	active_total_with_borders =
@@ -3665,7 +3632,6 @@ static const struct hw_sequencer_funcs dce110_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dce110_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dce110_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dce110_update_info_frame,
 	.enable_stream = dce110_enable_stream,
 	.disable_stream = dce110_disable_stream,
 	.unblank_stream = dce110_unblank_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.h
index 9c032e449481..b7c199104575 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.h
@@ -56,8 +56,6 @@ void dce110_blank_stream(struct pipe_ctx *pipe_ctx);
 void dce110_enable_audio_stream(struct pipe_ctx *pipe_ctx);
 void dce110_disable_audio_stream(struct pipe_ctx *pipe_ctx);
 
-void dce110_update_info_frame(struct pipe_ctx *pipe_ctx);
-
 void dce110_set_avmute(struct pipe_ctx *pipe_ctx, bool enable);
 void dce110_enable_accelerated_mode(struct dc *dc, struct dc_state *context);
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
index e62d7b38166a..5f90b66994d3 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h
@@ -139,7 +139,6 @@ void dcn10_enable_per_frame_crtc_position_reset(
 		struct dc *dc,
 		int group_size,
 		struct pipe_ctx *grouped_pipes[]);
-void dce110_update_info_frame(struct pipe_ctx *pipe_ctx);
 void dcn10_send_immediate_sdp_message(struct pipe_ctx *pipe_ctx,
 		const uint8_t *custom_sdp_message,
 		unsigned int sdp_message_size);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
index 58cca5facdec..3738a614d95e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c
@@ -47,7 +47,6 @@ static const struct hw_sequencer_funcs dcn10_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dce110_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dce110_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
index 0f88195a5487..28fea63bc9eb 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
@@ -3186,7 +3186,7 @@ void dcn20_enable_stream(struct pipe_ctx *pipe_ctx)
 			dc->hwss.program_dmdata_engine(pipe_ctx);
 	}
 
-	dc->hwss.update_info_frame(pipe_ctx);
+	hwss_update_info_frame(pipe_ctx);
 
 	if (dc_is_dp_signal(pipe_ctx->stream->signal))
 		dc->link_srv->dp_trace_source_sequence(link, DPCD_SOURCE_SEQ_AFTER_UPDATE_INFO_FRAME);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
index 660ffe71060b..89f750a10539 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c
@@ -48,7 +48,6 @@ static const struct hw_sequencer_funcs dcn20_funcs = {
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_vblanks_synchronization = dcn10_enable_vblanks_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dce110_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
index d71b26898979..e4e827971bd9 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
@@ -48,7 +48,6 @@ static const struct hw_sequencer_funcs dcn201_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dce110_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dce110_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
index 85947c59c249..30bc6b50511a 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c
@@ -48,7 +48,6 @@ static const struct hw_sequencer_funcs dcn21_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dce110_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c
index 7c873e5c48fa..ff6efeeb977e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c
@@ -867,45 +867,6 @@ void dcn30_set_avmute(struct pipe_ctx *pipe_ctx, bool enable)
 	}
 }
 
-void dcn30_update_info_frame(struct pipe_ctx *pipe_ctx)
-{
-	bool is_hdmi_tmds;
-	bool is_dp;
-	bool is_hdmi_frl;
-
-	ASSERT(pipe_ctx->stream);
-
-	if (pipe_ctx->stream_res.stream_enc == NULL &&
-			pipe_ctx->stream_res.hpo_frl_stream_enc == NULL)
-		return;  /* this is not root pipe */
-
-	is_hdmi_tmds = dc_is_hdmi_tmds_signal(pipe_ctx->stream->signal);
-	is_dp = dc_is_dp_signal(pipe_ctx->stream->signal);
-
-	is_hdmi_frl = dc_is_hdmi_frl_signal(pipe_ctx->stream->signal);
-	if (!is_hdmi_tmds && !is_dp && !is_hdmi_frl)
-		return;
-
-	if (is_hdmi_tmds)
-		pipe_ctx->stream_res.stream_enc->funcs->update_hdmi_info_packets(
-			pipe_ctx->stream_res.stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	else if (is_hdmi_frl)
-		pipe_ctx->stream_res.hpo_frl_stream_enc->funcs->update_hdmi_info_packets(
-			pipe_ctx->stream_res.hpo_frl_stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	else {
-		if (pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num)
-			pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num(
-				pipe_ctx->stream_res.stream_enc,
-				&pipe_ctx->stream_res.encoder_info_frame);
-
-		pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets(
-			pipe_ctx->stream_res.stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	}
-}
-
 void dcn30_program_dmdata_engine(struct pipe_ctx *pipe_ctx)
 {
 	struct dc_stream_state    *stream     = pipe_ctx->stream;
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.h
index 70cf1f6fe904..8d4c6561979f 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.h
@@ -65,7 +65,6 @@ void dcn30_program_gamut_remap(struct program_gamut_remap_params *params);
 
 bool dcn30_set_output_transfer_func(struct set_output_transfer_func_params *params);
 void dcn30_set_avmute(struct pipe_ctx *pipe_ctx, bool enable);
-void dcn30_update_info_frame(struct pipe_ctx *pipe_ctx);
 void dcn30_program_dmdata_engine(struct pipe_ctx *pipe_ctx);
 
 enum dc_status dcn30_setup_hdmi_frl_link(
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
index 2e3937750a29..9b99bdc63407 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c
@@ -48,7 +48,6 @@ static const struct hw_sequencer_funcs dcn30_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn30_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
index 11109c29782f..fb904b7821dc 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn301/dcn301_init.c
@@ -50,7 +50,6 @@ static const struct hw_sequencer_funcs dcn301_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn30_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c
index e90afdd6f1c9..e769d0e83979 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c
@@ -378,60 +378,6 @@ void dcn31_enable_power_gating_plane(
 		REG_SET(DC_IP_REQUEST_CNTL, 0, IP_REQUEST_EN, 0);
 }
 
-void dcn31_update_info_frame(struct pipe_ctx *pipe_ctx)
-{
-	bool is_hdmi_tmds;
-	bool is_dp;
-	bool is_hdmi_frl;
-
-	ASSERT(pipe_ctx->stream);
-
-	if (pipe_ctx->stream_res.stream_enc == NULL &&
-			pipe_ctx->stream_res.hpo_frl_stream_enc == NULL)
-		return;  /* this is not root pipe */
-
-	is_hdmi_tmds = dc_is_hdmi_tmds_signal(pipe_ctx->stream->signal);
-	is_dp = dc_is_dp_signal(pipe_ctx->stream->signal);
-
-	is_hdmi_frl = dc_is_hdmi_frl_signal(pipe_ctx->stream->signal);
-	if (!is_hdmi_tmds && !is_dp && !is_hdmi_frl)
-		return;
-
-	if (is_hdmi_tmds)
-		pipe_ctx->stream_res.stream_enc->funcs->update_hdmi_info_packets(
-			pipe_ctx->stream_res.stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	else if (is_hdmi_frl)
-		pipe_ctx->stream_res.hpo_frl_stream_enc->funcs->update_hdmi_info_packets(
-			pipe_ctx->stream_res.hpo_frl_stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	else if (pipe_ctx->stream->ctx->dc->link_srv->dp_is_128b_132b_signal(pipe_ctx)) {
-		if (pipe_ctx->stream_res.hpo_dp_stream_enc->funcs->update_dp_info_packets_sdp_line_num)
-			pipe_ctx->stream_res.hpo_dp_stream_enc->funcs->update_dp_info_packets_sdp_line_num(
-				pipe_ctx->stream_res.hpo_dp_stream_enc,
-				&pipe_ctx->stream_res.encoder_info_frame);
-
-		pipe_ctx->stream_res.encoder_info_frame.firmware_controlled_hdr_info_packet
-			= pipe_ctx->stream->firmware_controlled_hdr_info_packet;
-
-		pipe_ctx->stream_res.hpo_dp_stream_enc->funcs->update_dp_info_packets(
-				pipe_ctx->stream_res.hpo_dp_stream_enc,
-				&pipe_ctx->stream_res.encoder_info_frame);
-		return;
-	} else {
-		if (pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num)
-			pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets_sdp_line_num(
-				pipe_ctx->stream_res.stream_enc,
-				&pipe_ctx->stream_res.encoder_info_frame);
-
-		pipe_ctx->stream_res.encoder_info_frame.firmware_controlled_hdr_info_packet
-			= pipe_ctx->stream->firmware_controlled_hdr_info_packet;
-
-		pipe_ctx->stream_res.stream_enc->funcs->update_dp_info_packets(
-			pipe_ctx->stream_res.stream_enc,
-			&pipe_ctx->stream_res.encoder_info_frame);
-	}
-}
 void dcn31_z10_save_init(struct dc *dc)
 {
 	union dmub_rb_cmd cmd;
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.h
index 5aebb31fe2ec..b6efe7bd085e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.h
@@ -41,8 +41,6 @@ void dcn31_enable_power_gating_plane(
 	struct dce_hwseq *hws,
 	bool enable);
 
-void dcn31_update_info_frame(struct pipe_ctx *pipe_ctx);
-
 void dcn31_z10_restore(const struct dc *dc);
 void dcn31_z10_save_init(struct dc *dc);
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
index 55c61abc0ef8..ff01f2aa8da1 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c
@@ -51,7 +51,6 @@ static const struct hw_sequencer_funcs dcn31_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
index ff2a4c1a6050..a8a4a907a1c2 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn314/dcn314_init.c
@@ -53,7 +53,6 @@ static const struct hw_sequencer_funcs dcn314_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
index aea2875d8fb7..8053d3dd85bd 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c
@@ -51,7 +51,6 @@ static const struct hw_sequencer_funcs dcn32_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
index 8795b1a3e6c5..1fa868defe98 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c
@@ -55,7 +55,6 @@ static const struct hw_sequencer_funcs dcn35_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
index 29bd9de00d4e..60e73ca22843 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn351/dcn351_init.c
@@ -54,7 +54,6 @@ static const struct hw_sequencer_funcs dcn351_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn20_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
index 817bd25db1bb..88e96639c21b 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
@@ -957,7 +957,7 @@ void dcn401_enable_stream(struct pipe_ctx *pipe_ctx)
 			dc->hwss.program_dmdata_engine(pipe_ctx);
 	}
 
-	dc->hwss.update_info_frame(pipe_ctx);
+	hwss_update_info_frame(pipe_ctx);
 
 	if (dc_is_dp_signal(pipe_ctx->stream->signal))
 		dc->link_srv->dp_trace_source_sequence(link, DPCD_SOURCE_SEQ_AFTER_UPDATE_INFO_FRAME);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
index 7da504fc05b0..6f868d859258 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_init.c
@@ -31,7 +31,6 @@ static const struct hw_sequencer_funcs dcn401_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn401_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
index d3acec8b12ec..a38882bb309b 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c
@@ -34,7 +34,6 @@ static const struct hw_sequencer_funcs dcn42_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn401_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
index 4ab17fa0ad2e..cdaa60b7ff03 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
@@ -33,7 +33,6 @@ static const struct hw_sequencer_funcs dcn60_funcs = {
 	.enable_accelerated_mode = dce110_enable_accelerated_mode,
 	.enable_timing_synchronization = dcn10_enable_timing_synchronization,
 	.enable_per_frame_crtc_position_reset = dcn10_enable_per_frame_crtc_position_reset,
-	.update_info_frame = dcn31_update_info_frame,
 	.send_immediate_sdp_message = dcn10_send_immediate_sdp_message,
 	.enable_stream = dcn401_enable_stream,
 	.disable_stream = dce110_disable_stream,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 569504ffba67..fee32c125496 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -64,6 +64,7 @@ struct vm_system_aperture_param;
 struct stream_encoder;
 struct hpo_dp_stream_encoder;
 struct hpo_frl_stream_encoder;
+struct encoder_info_frame;
 struct link_training_settings;
 struct dc_link;
 struct dc_crtc_timing;
@@ -175,11 +176,6 @@ struct tg_setup_vertical_interrupt0_params {
 	uint32_t end_line;
 };
 
-struct update_info_frame_params {
-	struct dc *dc;
-	struct pipe_ctx *pipe_ctx;
-};
-
 struct program_manual_trigger_params {
 	struct timing_generator *tg;
 };
@@ -1370,28 +1366,35 @@ struct abort_cursor_offload_update_params {
 	uint32_t stream_idx;
 };
 
+/* Info packet steps reference the info frame in pipe_ctx->stream_res; it is too large to copy. */
 struct stream_enc_update_hdmi_info_packets_params {
-	struct pipe_ctx *pipe_ctx;
+	struct stream_encoder *stream_enc;
+	const struct encoder_info_frame *info_frame;
 };
 
 struct hpo_frl_stream_enc_update_hdmi_info_packets_params {
-	struct pipe_ctx *pipe_ctx;
+	struct hpo_frl_stream_encoder *hpo_frl_stream_enc;
+	const struct encoder_info_frame *info_frame;
 };
 
 struct hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num_params {
-	struct pipe_ctx *pipe_ctx;
+	struct hpo_dp_stream_encoder *hpo_dp_stream_enc;
+	const struct encoder_info_frame *info_frame;
 };
 
 struct hpo_dp_stream_enc_update_dp_info_packets_params {
-	struct pipe_ctx *pipe_ctx;
+	struct hpo_dp_stream_encoder *hpo_dp_stream_enc;
+	const struct encoder_info_frame *info_frame;
 };
 
 struct stream_enc_update_dp_info_packets_sdp_line_num_params {
-	struct pipe_ctx *pipe_ctx;
+	struct stream_encoder *stream_enc;
+	const struct encoder_info_frame *info_frame;
 };
 
 struct stream_enc_update_dp_info_packets_params {
-	struct pipe_ctx *pipe_ctx;
+	struct stream_encoder *stream_enc;
+	const struct encoder_info_frame *info_frame;
 };
 
 struct stream_enc_dp_set_dsc_config_params {
@@ -1526,7 +1529,6 @@ union block_sequence_params {
 	struct program_gamut_remap_params program_gamut_remap_params;
 	struct hubp_enable_3dlut_fl_params hubp_enable_3dlut_fl_params;
 	struct tg_setup_vertical_interrupt0_params tg_setup_vertical_interrupt0_params;
-	struct update_info_frame_params update_info_frame_params;
 	struct program_manual_trigger_params program_manual_trigger_params;
 	struct send_dmcub_cmd_params send_dmcub_cmd_params;
 	struct send_dmcub_cmd2_params send_dmcub_cmd2_params;
@@ -1797,7 +1799,6 @@ enum block_sequence_func {
 	HUBP_ENABLE_3DLUT_FL,
 	OTG_SETUP_VERTICAL_INTERRUPT,
 	HWSS_SETUP_PERIODIC_INTERRUPT,
-	HWSS_UPDATE_INFO_FRAME,
 	HUBP_SET_DMDATA_ATTRIBUTES,
 	OPTC_PROGRAM_MANUAL_TRIGGER,
 	DMUB_SEND_DMCUB_CMD,
@@ -2175,7 +2176,6 @@ struct hw_sequencer_funcs {
 			struct pipe_ctx *pipe_ctx,
 			const uint8_t *custom_sdp_message,
 			unsigned int sdp_message_size);
-	void (*update_info_frame)(struct pipe_ctx *pipe_ctx);
 	void (*set_dmdata_attributes)(struct pipe_ctx *pipe);
 	void (*program_dmdata_engine)(struct pipe_ctx *pipe_ctx);
 	bool (*dmdata_status_done)(struct pipe_ctx *pipe_ctx);
@@ -2637,7 +2637,7 @@ void hwss_tg_set_vtg_params(union block_sequence_params *params);
 
 void hwss_hubp_enable_3dlut_fl(union block_sequence_params *params);
 
-void hwss_update_info_frame(struct dc *dc, union block_sequence_params *params);
+void hwss_update_info_frame(struct pipe_ctx *pipe_ctx);
 
 void hwss_tg_setup_vertical_interrupt0(union block_sequence_params *params);
 
@@ -3439,21 +3439,32 @@ void hwss_add_program_cursor_update_now(struct block_sequence_state *seq_state,
 		uint32_t otg_inst);
 
 void hwss_add_stream_enc_update_hdmi_info_packets(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx);
+		struct stream_encoder *stream_enc,
+		const struct encoder_info_frame *info_frame);
 
 void hwss_add_hpo_frl_stream_enc_update_hdmi_info_packets(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx);
+		struct hpo_frl_stream_encoder *hpo_frl_stream_enc,
+		const struct encoder_info_frame *info_frame);
 
 void hwss_add_hpo_dp_stream_enc_update_dp_info_packets_sdp_line_num(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx);
+		struct hpo_dp_stream_encoder *hpo_dp_stream_enc,
+		const struct encoder_info_frame *info_frame);
 
 void hwss_add_hpo_dp_stream_enc_update_dp_info_packets(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx);
+		struct hpo_dp_stream_encoder *hpo_dp_stream_enc,
+		const struct encoder_info_frame *info_frame);
 
 void hwss_add_stream_enc_update_dp_info_packets_sdp_line_num(struct block_sequence_state *seq_state,
-		struct pipe_ctx *pipe_ctx);
+		struct stream_encoder *stream_enc,
+		const struct encoder_info_frame *info_frame);
 
 void hwss_add_stream_enc_update_dp_info_packets(struct block_sequence_state *seq_state,
+		struct stream_encoder *stream_enc,
+		const struct encoder_info_frame *info_frame);
+
+/* Info packet steps for the stream's signal: HDMI TMDS, HDMI FRL, or DP 8b/10b or 128b/132b. */
+void hwss_add_update_info_frame_sequence(struct block_sequence_state *seq_state,
+		struct dc *dc,
 		struct pipe_ctx *pipe_ctx);
 
 bool hwss_add_dsc_set_config(struct block_sequence_state *seq_state,
diff --git a/drivers/gpu/drm/amd/display/dc/inc/hw/stream_encoder.h b/drivers/gpu/drm/amd/display/dc/inc/hw/stream_encoder.h
index 5b8688b3aaef..0b9fa0b91922 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/hw/stream_encoder.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/hw/stream_encoder.h
@@ -178,7 +178,7 @@ struct stream_encoder_funcs {
 
 	void (*update_dp_info_packets_sdp_line_num)(
 		struct stream_encoder *enc,
-		struct encoder_info_frame *info_frame);
+		const struct encoder_info_frame *info_frame);
 
 	void (*update_dp_info_packets)(
 		struct stream_encoder *enc,
@@ -556,7 +556,7 @@ struct hpo_dp_stream_encoder_funcs {
 
 	void (*update_dp_info_packets_sdp_line_num)(
 		struct hpo_dp_stream_encoder *enc,
-		struct encoder_info_frame *info_frame);
+		const struct encoder_info_frame *info_frame);
 
 	void (*update_dp_info_packets)(
 		struct hpo_dp_stream_encoder *enc,
diff --git a/drivers/gpu/drm/amd/display/dc/link/accessories/link_dp_cts.c b/drivers/gpu/drm/amd/display/dc/link/accessories/link_dp_cts.c
index 2fe7ceff1f50..6f03088c9ab4 100644
--- a/drivers/gpu/drm/amd/display/dc/link/accessories/link_dp_cts.c
+++ b/drivers/gpu/drm/amd/display/dc/link/accessories/link_dp_cts.c
@@ -877,7 +877,7 @@ bool dp_set_test_pattern(
 				pipe_ctx->stream->vsc_infopacket.sb[16] |= 1;
 
 			resource_build_info_frame(pipe_ctx);
-			link->dc->hwss.update_info_frame(pipe_ctx);
+			hwss_update_info_frame(pipe_ctx);
 		}
 
 		/* CRTC Patterns */
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c b/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
index 09162d56b350..6ae350d171a7 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c
@@ -2673,7 +2673,7 @@ static enum dc_status link_set_dpms_on_pre_enable_link(
 		vpg->funcs->vpg_poweron(vpg);
 
 	resource_build_info_frame(pipe_ctx);
-	dc->hwss.update_info_frame(pipe_ctx);
+	hwss_update_info_frame(pipe_ctx);
 
 	if (dc_is_dp_signal(stream->signal))
 		dp_trace_source_sequence(link, DPCD_SOURCE_SEQ_AFTER_UPDATE_INFO_FRAME);
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
index 235588174940..e83b6c56752e 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -1145,7 +1145,7 @@ void hdmi_frl_set_preferred_link_settings(struct dc *dc,
 				pipe->stream_res.hpo_frl_stream_enc,
 				pipe->stream_res.tg->inst);
 			resource_build_info_frame(pipe);
-			link_stream->ctx->dc->hwss.update_info_frame(pipe);
+			hwss_update_info_frame(pipe);
 
 			if (link_stream->timing.flags.DSC)
 				link_set_dsc_on_stream(pipe, true);
-- 
2.53.0

