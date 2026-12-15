Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBB2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=epclIwpi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C510E1122D7;
	Tue, 15 Dec 2026 21:21:20 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011001.outbound.protection.outlook.com
 [40.93.194.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B3961122D7
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:21:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q1irwKaCiCNWBoGOsR4kAB86Oxb2X0/BDxmeDbaAP/9Pppl14JegUf1d8W6eR6hLW4vp2VRj75Q/HJ3BlSG2xNM0VUBkHnXU9kYu36DMtK3u+6nWgE405h8UyASFV+i3KpomoVNGoJ6Oj0VVpopgJG8gQhtgzRM5ztbw/GkIeh1HrxAJf4oA/ge0CcL8iTvM06VJATkPG97eEKQyKv0CA9N2lgq47ojLA6rhzrshOBcfITAxZDTji9L2NZpbbd/Nfjc68atXfDElmh+7hPTVUdEt1wsYh89J+ARRjrUVkzgl7IIBK9+mlGan6UU9uoeY9r8vTXqoLpii+WCr2J/M0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xm5KbYgxYLIzmqPRMkL0jTOj2K9OgJDWQ9ONoJxHCe0=;
 b=A+TagdGpV+YcEAoxurrfVX71rNHehJGAKedaH3v8qeFmpNqw807NlRz8PeTmoAJyxOx4t51NsnhwAOChB3Pq6M59FUXkDO1+ekPDCH+8VrDcbnZMPPyy5AJR+pjpb3t/UKsstg4+191UmOPAyq4VJbb1C7aAQlrx094bmpGNmaebJbnqjxxDwv0o352RkoSrvuTGhCdYbCACNA8yMbzYwyErkmch+h0I2V77DCUK1gJ98Ta9bNXb1hEbfV7/4VT6J+C/zK0W4HIWijSOGPITTXBXpMGEO9Q/0+py7HP+Vtl/cUa13UYpFfajJMF0/wNhLm5NeSjCf36JQnStuuf4qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xm5KbYgxYLIzmqPRMkL0jTOj2K9OgJDWQ9ONoJxHCe0=;
 b=epclIwpi3wwvjWJkyGldcrbyygovzqFgxee6g3QP8xil+UuSGC6BbVCK0uyvaWvopUmFx2/FG9nITm9TcismVXeshDzD8zfou/MTurdtS50U3vNSAsM0/4swhFXaS+3HUCWD1y9JztJwpqSb3sYYSm7GjscwXX9ATl4rMVhZ1qg=
Received: from CY5PR15CA0183.namprd15.prod.outlook.com (2603:10b6:930:81::29)
 by DS0PR12MB8197.namprd12.prod.outlook.com (2603:10b6:8:f1::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:20:59 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::3e) by CY5PR15CA0183.outlook.office365.com
 (2603:10b6:930:81::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:20:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD311.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:20:58 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:20:57 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Piotr Maziarz <piotr.maziarz@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 21/29] drm/amd/display: Split cursor position programming into
 BLS block steps
Date: Tue, 15 Dec 2026 16:15:14 -0500
Message-ID: <122a9c69ff95888bfa86294fc299e217584c47fa.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|DS0PR12MB8197:EE_
X-MS-Office365-Filtering-Correlation-Id: aa8de95e-d798-47e0-2c7c-08df5af15055
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|5023799004|11063799006|6133799003|261021123027099003|261009223027099003|261021121427099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: E4QVS25nH0SmGPf4uFBA90CFMmmEZGUmUbXU7uLEAeSz2EzYf5iTIuRsXS/VPPkwDhqp5WUrHwcu0FeWolAPV3y/5tuaVnJJMZA8m2X+DvPrBWVlNFEWyV0YIzs5OAvu19nQRqGAh9YG5vlYkSmwiRZsU/Tg/2H+5+HOl5u9zSATn2FpIGtKDfXjrkINfyRflg82NEa8gb02r1YNZTPqPnJm7kM8iIS96SRV8dYhmCOFQ7EndCQ2JoHBYsIZQPn8IGOLSXox1XWEu4rZpn7RbviE0hnQvnm0NqfC0jja/rhO645pj7LYnHu02WybTrlKprZ59CRmvajShCgj7QOPt/e25q4/RAGQHcri6RygQXposl1tdeFcBBreJskXvObxSmRVv3O83sn3BNffqjD0yWq/Lg9twFKshYHG1TKSGuogaEvwjlUEJ3umDXOA56J2U0eudIi5kZ43UIQrdkK1ui60eg30toY49JvbXCMozC2ZjLvwWHRzNfHC/8U+dkh+JpHJoEDXHLoQAu/9/rJBkTRMou13OmwI9SwDgJLCdJrHZ36W8nXUVAqALqt2skmoJU3e9FH8BsgG6TSQX52TNMyHp2wj9xN5rkC7yb389iFpSP8MCbjd4vkVhZgJOKejjfEnkzW23HqVXD8+3BLFF5i3WdCIAhxYjYldRmuTjVxNQu3Xm/kMirGdC8z909fb
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(5023799004)(11063799006)(6133799003)(261021123027099003)(261009223027099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FvbgJDvlpDD9TU6tTVbvYKR36JJjByf53CqhjC5nokWTom+VkJOtxmaOT7OjHFs7K7CdULZ9K0/vMFiIEOCXMCscPWT0QaHenV5qRDVx/MYDX5OhEwY+gxajD7WT9NoKbX+Jv5Xk0MyrVro/+7sEB771K1IomLu+3jJ6PzGWpmGpgQyjGvS9j/9Yz7lEZg1B4mGpMmqdoiX8LpOszu8CzGirERDeZEGh+6IrBxvOCFIN8VMf3LBkCS+JvhaH1Bx8pt3l1S/M7lVdGwWP/G3HmD2Q+aErjXjaum3qMkRIeTf/Sl2TdoIInwGNEiM507Tj5pGyoMcTubhktalC5bxAZSxbB3M2qi7YyGxJddh6EtZ0az07H1i4Jh5df15nkXBuHy7oAN57iCbD6MZDDEkmV4k7ZoSbGrknG948aQWbJp7rJVvSAp2uHHjYuhmFlwSI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:20:58.9801 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa8de95e-d798-47e0-2c7c-08df5af15055
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8197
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

From: Piotr Maziarz <piotr.maziarz@amd.com>

why:
SET_CURSOR_POSITION carried a dc pointer only to call
hwss.set_cursor_position, which programs both HUBP and DPP. The DPP part
read the cursor size from hubp->curs_attr while the sequence ran, so one
step touched two blocks and read another block's SW state.

how:
Replace SET_CURSOR_POSITION with HUBP_SET_CURSOR_POSITION and
DPP_SET_CURSOR_POSITION, which carry the block instance and copies of the
cursor position and MI parameters and call the block functions directly.
The DPP step also carries the cursor width and height, taken from
stream->cursor_attributes when the sequence is built, the same size the
attribute steps program into HUBP. hwss_add_cursor_position replaces
hwss_add_set_cursor_position and the inline steps in
hwss_build_fast_sequence.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Piotr Maziarz <piotr.maziarz@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/dc/core/dc.c      |   2 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 104 ++++++++++++------
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |   2 +-
 .../amd/display/dc/hwss/dcn50/dcn50_hwseq.c   |   2 +-
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  34 +++++-
 5 files changed, 99 insertions(+), 45 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc.c b/drivers/gpu/drm/amd/display/dc/core/dc.c
index 8b4c1052c1df..6d3956e24b01 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc.c
@@ -4201,7 +4201,7 @@ static void program_cursor_position_sequence(
 				hwss_add_cursor_lock(seq_state, dc, pipe_to_program, true);
 		}
 
-		hwss_add_set_cursor_position(seq_state, dc, tmp_pipe);
+		hwss_add_cursor_position(seq_state, dc, tmp_pipe);
 		if (enable_cursor_offload && dc->hwss.update_cursor_offload_pipe)
 			hwss_add_update_cursor_offload_pipe(seq_state, dc, tmp_pipe);
 
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 8abe3e3a0056..5817b5e78a82 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -1469,9 +1469,6 @@ void hwss_build_fast_sequence(struct dc *dc,
 		struct pipe_ctx *cursor_pipe_to_program = NULL;
 
 		for (i = 0; i < MAX_PIPES; i++) {
-			struct dc_cursor_position pos;
-			struct dc_cursor_mi_param param;
-
 			current_pipe = &context->res_ctx.pipe_ctx[i];
 
 			if (current_pipe->stream != stream ||
@@ -1491,15 +1488,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 				}
 			}
 
-			dc->hwseq->funcs.build_cursor_pos_update_params(current_pipe, &pos, &param);
-
-			block_sequence[*num_steps].params.set_cursor_position_params.dc = dc;
-			block_sequence[*num_steps].params.set_cursor_position_params.hubp = current_pipe->plane_res.hubp;
-			block_sequence[*num_steps].params.set_cursor_position_params.dpp = current_pipe->plane_res.dpp;
-			block_sequence[*num_steps].params.set_cursor_position_params.pos = pos;
-			block_sequence[*num_steps].params.set_cursor_position_params.param = param;
-			block_sequence[*num_steps].func = SET_CURSOR_POSITION;
-			(*num_steps)++;
+			hwss_add_cursor_position(&seq_state, dc, current_pipe);
 
 			if (enable_cursor_offload && dc->hwss.update_cursor_offload_pipe) {
 				hwss_add_update_cursor_offload_pipe(&seq_state, dc, current_pipe);
@@ -2175,8 +2164,11 @@ void hwss_execute_sequence(struct dc *dc,
 		case XFM_SET_CURSOR_ATTRIBUTES:
 			hwss_xfm_set_cursor_attributes(params);
 			break;
-		case SET_CURSOR_POSITION:
-			hwss_set_cursor_position(params);
+		case HUBP_SET_CURSOR_POSITION:
+			hwss_hubp_set_cursor_position(params);
+			break;
+		case DPP_SET_CURSOR_POSITION:
+			hwss_dpp_set_cursor_position(params);
 			break;
 		case SET_CURSOR_SDR_WHITE_LEVEL:
 			hwss_set_cursor_sdr_white_level(params);
@@ -4799,17 +4791,20 @@ void hwss_xfm_set_cursor_attributes(union block_sequence_params *params)
 		xfm->funcs->set_cursor_attributes(xfm, attributes);
 }
 
-void hwss_set_cursor_position(union block_sequence_params *params)
+void hwss_hubp_set_cursor_position(union block_sequence_params *params)
+{
+	struct hubp_set_cursor_position_params *p = &params->hubp_set_cursor_position_params;
+
+	if (p->hubp && p->hubp->funcs && p->hubp->funcs->set_cursor_position)
+		p->hubp->funcs->set_cursor_position(p->hubp, &p->pos, &p->param);
+}
+
+void hwss_dpp_set_cursor_position(union block_sequence_params *params)
 {
-	struct dc *dc = params->set_cursor_position_params.dc;
-	struct hubp *hubp = params->set_cursor_position_params.hubp;
-	struct dpp *dpp = params->set_cursor_position_params.dpp;
-	const struct dc_cursor_position *pos = &params->set_cursor_position_params.pos;
-	const struct dc_cursor_mi_param *param = &params->set_cursor_position_params.param;
+	struct dpp_set_cursor_position_params *p = &params->dpp_set_cursor_position_params;
 
-	/* DCN path: SW logic ran in the builder; just invoke the BLCs */
-	if (dc && dc->hwss.set_cursor_position)
-		dc->hwss.set_cursor_position(hubp, dpp, pos, param);
+	if (p->dpp && p->dpp->funcs && p->dpp->funcs->set_cursor_position)
+		p->dpp->funcs->set_cursor_position(p->dpp, &p->pos, &p->param, p->width, p->height);
 }
 
 void hwss_program_cursor_position(struct dc *dc, struct pipe_ctx *pipe_ctx)
@@ -6486,24 +6481,61 @@ void hwss_add_xfm_set_cursor_attributes(struct block_sequence_state *seq_state,
 	}
 }
 
-void hwss_add_set_cursor_position(struct block_sequence_state *seq_state,
+void hwss_add_cursor_position(struct block_sequence_state *seq_state,
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE &&
-			dc->hwseq && dc->hwseq->funcs.build_cursor_pos_update_params &&
-			dc->hwss.set_cursor_position) {
-		struct dc_cursor_position pos;
-		struct dc_cursor_mi_param param;
+	struct dc_cursor_position pos;
+	struct dc_cursor_mi_param param;
 
-		dc->hwseq->funcs.build_cursor_pos_update_params(pipe_ctx, &pos, &param);
+	if (!dc->hwseq || !dc->hwseq->funcs.build_cursor_pos_update_params)
+		return;
+
+	dc->hwseq->funcs.build_cursor_pos_update_params(pipe_ctx, &pos, &param);
+
+	hwss_add_hubp_set_cursor_position(seq_state, pipe_ctx->plane_res.hubp, &pos, &param);
+	/* Same size the attribute steps program into HUBP, which may run earlier in this sequence */
+	hwss_add_dpp_set_cursor_position(seq_state, pipe_ctx->plane_res.dpp, &pos, &param,
+			pipe_ctx->stream->cursor_attributes.width,
+			pipe_ctx->stream->cursor_attributes.height);
+}
+
+void hwss_add_hubp_set_cursor_position(struct block_sequence_state *seq_state,
+		struct hubp *hubp,
+		const struct dc_cursor_position *pos,
+		const struct dc_cursor_mi_param *param)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && hubp &&
+			hubp->funcs && hubp->funcs->set_cursor_position) {
+		struct hubp_set_cursor_position_params *p =
+			&seq_state->steps[*seq_state->num_steps].params.hubp_set_cursor_position_params;
+
+		seq_state->steps[*seq_state->num_steps].func = HUBP_SET_CURSOR_POSITION;
+		p->hubp = hubp;
+		p->pos = *pos;
+		p->param = *param;
+		(*seq_state->num_steps)++;
+	}
+}
 
-		seq_state->steps[*seq_state->num_steps].func = SET_CURSOR_POSITION;
-		seq_state->steps[*seq_state->num_steps].params.set_cursor_position_params.dc = dc;
-		seq_state->steps[*seq_state->num_steps].params.set_cursor_position_params.hubp = pipe_ctx->plane_res.hubp;
-		seq_state->steps[*seq_state->num_steps].params.set_cursor_position_params.dpp = pipe_ctx->plane_res.dpp;
-		seq_state->steps[*seq_state->num_steps].params.set_cursor_position_params.pos = pos;
-		seq_state->steps[*seq_state->num_steps].params.set_cursor_position_params.param = param;
+void hwss_add_dpp_set_cursor_position(struct block_sequence_state *seq_state,
+		struct dpp *dpp,
+		const struct dc_cursor_position *pos,
+		const struct dc_cursor_mi_param *param,
+		uint32_t width,
+		uint32_t height)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && dpp &&
+			dpp->funcs && dpp->funcs->set_cursor_position) {
+		struct dpp_set_cursor_position_params *p =
+			&seq_state->steps[*seq_state->num_steps].params.dpp_set_cursor_position_params;
+
+		seq_state->steps[*seq_state->num_steps].func = DPP_SET_CURSOR_POSITION;
+		p->dpp = dpp;
+		p->pos = *pos;
+		p->param = *param;
+		p->width = width;
+		p->height = height;
 		(*seq_state->num_steps)++;
 	}
 }
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
index 88e96639c21b..346cb3b094d0 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
@@ -3894,7 +3894,7 @@ void dcn401_update_dchubp_dpp_sequence(struct dc *dc,
 		hwss_add_cursor_attributes(seq_state, dc, pipe_ctx);
 
 		/* Step 15: Cursor position setup */
-		hwss_add_set_cursor_position(seq_state, dc, pipe_ctx);
+		hwss_add_cursor_position(seq_state, dc, pipe_ctx);
 
 		/* Step 16: Cursor SDR white level */
 		hwss_add_set_cursor_sdr_white_level(seq_state, pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c
index 8a34dc12481e..90e718d992ea 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c
@@ -376,7 +376,7 @@ void dcn50_update_dchubp_dpp_sequence(struct dc *dc,
 		hwss_add_cursor_attributes(seq_state, dc, pipe_ctx);
 
 		/* Step 14: Cursor position setup */
-		hwss_add_set_cursor_position(seq_state, dc, pipe_ctx);
+		hwss_add_cursor_position(seq_state, dc, pipe_ctx);
 
 		/* Step 15: Cursor SDR white level */
 		hwss_add_set_cursor_sdr_white_level(seq_state, pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 922b3c7a0fa5..485114af0449 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -1312,12 +1312,18 @@ struct xfm_set_cursor_attributes_params {
 	struct dc_cursor_attributes attributes;
 };
 
-struct set_cursor_position_params {
-	struct dc *dc;
+struct hubp_set_cursor_position_params {
 	struct hubp *hubp;
+	struct dc_cursor_position pos;
+	struct dc_cursor_mi_param param;
+};
+
+struct dpp_set_cursor_position_params {
 	struct dpp *dpp;
 	struct dc_cursor_position pos;
 	struct dc_cursor_mi_param param;
+	uint32_t width;
+	uint32_t height;
 };
 
 struct set_cursor_sdr_white_level_params {
@@ -1663,7 +1669,8 @@ union block_sequence_params {
 	struct mi_set_cursor_attributes_params mi_set_cursor_attributes_params;
 	struct ipp_set_cursor_attributes_params ipp_set_cursor_attributes_params;
 	struct xfm_set_cursor_attributes_params xfm_set_cursor_attributes_params;
-	struct set_cursor_position_params set_cursor_position_params;
+	struct hubp_set_cursor_position_params hubp_set_cursor_position_params;
+	struct dpp_set_cursor_position_params dpp_set_cursor_position_params;
 	struct set_cursor_sdr_white_level_params set_cursor_sdr_white_level_params;
 	struct hubp_set_blank_params hubp_set_blank_params;
 	struct phantom_hubp_post_enable_params phantom_hubp_post_enable_params;
@@ -1911,7 +1918,7 @@ enum block_sequence_func {
 	DC_SEND_CURSOR_INFO_TO_DMU,
 	HUBP_SET_CURSOR_ATTRIBUTES,
 	DPP_SET_CURSOR_ATTRIBUTES,
-	SET_CURSOR_POSITION,
+	HUBP_SET_CURSOR_POSITION,
 	SET_CURSOR_SDR_WHITE_LEVEL,
 	HUBP_SET_LEGACY_TILING_COMPAT_LEVEL,
 	HUBP_SET_BLANK,
@@ -2049,6 +2056,7 @@ enum block_sequence_func {
 	DPP_SET_OUTPUT_CSC,
 	XFM_SET_OUTPUT_CSC,
 	DPP_SET_CSC_DEFAULT,
+	DPP_SET_CURSOR_POSITION,
 	/* This must be the last value in this enum, add new ones above */
 	HWSS_BLOCK_SEQUENCE_FUNC_COUNT
 };
@@ -2822,7 +2830,9 @@ void hwss_ipp_set_cursor_attributes(union block_sequence_params *params);
 
 void hwss_xfm_set_cursor_attributes(union block_sequence_params *params);
 
-void hwss_set_cursor_position(union block_sequence_params *params);
+void hwss_hubp_set_cursor_position(union block_sequence_params *params);
+
+void hwss_dpp_set_cursor_position(union block_sequence_params *params);
 
 void hwss_program_cursor_position(struct dc *dc, struct pipe_ctx *pipe_ctx);
 
@@ -3372,10 +3382,22 @@ void hwss_add_xfm_set_cursor_attributes(struct block_sequence_state *seq_state,
 		struct transform *xfm,
 		struct dc_cursor_attributes attributes);
 
-void hwss_add_set_cursor_position(struct block_sequence_state *seq_state,
+void hwss_add_cursor_position(struct block_sequence_state *seq_state,
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx);
 
+void hwss_add_hubp_set_cursor_position(struct block_sequence_state *seq_state,
+		struct hubp *hubp,
+		const struct dc_cursor_position *pos,
+		const struct dc_cursor_mi_param *param);
+
+void hwss_add_dpp_set_cursor_position(struct block_sequence_state *seq_state,
+		struct dpp *dpp,
+		const struct dc_cursor_position *pos,
+		const struct dc_cursor_mi_param *param,
+		uint32_t width,
+		uint32_t height);
+
 void hwss_add_set_cursor_sdr_white_level(struct block_sequence_state *seq_state,
 		struct pipe_ctx *pipe_ctx);
 
-- 
2.53.0

