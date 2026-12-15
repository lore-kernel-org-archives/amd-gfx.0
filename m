Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C479606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wcHbKmdQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD7FD1122C0;
	Tue, 15 Dec 2026 21:17:54 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012035.outbound.protection.outlook.com [52.101.43.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 400981122C0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:17:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ibgqwSOcx9Khf3d+w9vve70GaOYo9PecnxXOGWLLk3OGkRTZKpurv2aH/e0Jno2ZKqFOt0tD8NaDmrrTnyDhOSaVdM5ZrqD7P+HKRAZuK1huQN0/xytI4zMrgsJA3aJrP97SFVOH5xOiQhpa7w644a4HAOt62PMhkwD46Qq3AL2TRHTiPGi9raHW2tC7n0vU4MnAJiqsrxb3vTKALx3NYcoKk9my/y3bYLGTZIzhhwES8ApXKKGQhvDMuTu4hZIPkZg/JE9qU9LN9iITOF/95us0p5rWzdcMWbVpp0Crn/6vxHRXU7mMqvAtMsG0ThPu4hUSJ6kYhTHRpfX9tynICA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ePBqiDejFr3K8w0lSatyEDBqC1hRc/sa7fgyBtUnmk=;
 b=OphWD8hcnCLWgpvR62N+qIN4ahIun4nXex2YJgjVsg2LUo4qbPx+h7GpZJht+7Yr2IKSKd64vpU7AIZxomLXCKSv4vEd8DgBWtU/xWbvXLGAf20Ztbv04cBPX4WWrY2vs7+D9rex/IkSTG31RvizvnFdtuAv8y5pZv+YFxjhrkZIGiDF8hj1Kzbk7hAHCnnMhm7C51HO1qy2bZvrI2xmpSrvmRcKWBg+3HgLiPwhRnzsnEIEbKWW5UUEIPLhu0alBIFbFeqpcRXO4IXoL/OOetb98OYQRy4l6iYw5Y/JL+2p9iNU3/vsFLOgMt4aRQt9GJTokTAqDLEFNYQt7Ipexw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ePBqiDejFr3K8w0lSatyEDBqC1hRc/sa7fgyBtUnmk=;
 b=wcHbKmdQPybIPv/+qN3+p02R/CWwV0nc3Zeh9jvwN+MPPqn+GgG2bJnYLNInDknFCsrMAb5mzgJIYRHQ/4qZ1TI/TqGgNiIPqXAX0NZsKKBMnf6cDvSfBjiXzPhUUMkFOTn8uiUoq/O/lgKl5nzyXCUT5smohvNzu/8qC6Q7S/M=
Received: from MW4PR03CA0265.namprd03.prod.outlook.com (2603:10b6:303:b4::30)
 by IA0PR12MB7556.namprd12.prod.outlook.com (2603:10b6:208:43c::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:17:39 +0000
Received: from MWH0EPF000DD30D.namprd05.prod.outlook.com
 (2603:10b6:303:b4:cafe::11) by MW4PR03CA0265.outlook.office365.com
 (2603:10b6:303:b4::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:17:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30D.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:17:38 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:17:36 -0600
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
Subject: [PATCH 10/29] drm/amd/display: Split output CSC programming into BLS
 block steps
Date: Tue, 15 Dec 2026 16:15:03 -0500
Message-ID: <e33173656322e2b9ec6ff04f4259b6f3df829d5a.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30D:EE_|IA0PR12MB7556:EE_
X-MS-Office365-Filtering-Correlation-Id: dc5d5943-2b46-444f-b5cc-08df5af0d8d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|22082099003|261021133027099003|261021135927099003|261022115727099003|261021121427099003|10067099003|261028144727099003|261026135527099003|261021130227099003|261026121527099003|261026130827099003|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261022113327099003|261009221227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 8xLFV+Ga7kYIwPzUWNjyORkNjV6QIZ6hDT6+MrtEBwyIhRT40WhDbSm3IKJSbLSxMPdsy7NvnKLtK2725Sjj2lrZQJaVxkIIZMFKU4TwcQKdhQDtIzkTXpjijAGVmUWhoKmoxlObwwBrvoMbESPnEITJJhYlC4LLzoeqbZ2p9zslwI0R7uv9k5Zw0UZLc/7ZPYXdTjzXl9W/i9npOR5Uihv1V+VTwMV/yTayDHJizLb3Ar8YC4beg6WycSrubVorG7IHPBBr9ntXdjQqt75I1SCN2TlLp4Htzi2UkuoeBWLTOyj3jGNPoJsMIkpuLQvBTbGH6Wz72Z9Ygz77BYwWIAO3e5OROOsbiF9UYYM+9cUpFjsUN6PGxl0OiR/z0S/7IzmnUpCNwg0hTerjuG0/D2sHVeIQLcvOYzyk/qfVkB1Z9M87C4sN/Dx/JqcZSZ5apwLLqQP0UxmPKBJIDGv2K4tuOfa9CfgNLhF0puYsAaF9dZOaeAuj6u54JKV66MFspyTnS8Yt92ZtgnAEgqNq3WGbbqziNgC8km31d9eanBjMnuvjiYwTOCLiVFDGHwr4+IzxUIkeXfxi+de8UiCvmfSY1/p5BoNx6lWv7K3boX8zkPhQPs98WI4pP0bhTZjNi5gjezF7+cjs1Sdi7GHsaMEsRQEPgoTd5GTBG/mwCes3iuF1pIS8qP8KPp78bWEW41O0s2SwdHh2mz8OceTwCQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(261021133027099003)(261021135927099003)(261022115727099003)(261021121427099003)(10067099003)(261028144727099003)(261026135527099003)(261021130227099003)(261026121527099003)(261026130827099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261022113327099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: a19mT1sw9HIupPbDePPnWouIAEe3Dy70FAPhgkbd0xGABlMrCJ564WtCic0INb1iaaf3FkGoN4GF67GlL/yqqThGPrqOIEi+G+coHYyN8b8xJGmnjg4cLnxBZEBZkJt8r1fsE2q6UESfl00ePCxIrOmsB4BBaeBoKWd5JMLf7HrX/GhyYVvb4GtoZReX8hsGCUd6UmFO/LMQQY3w/JGXUJeABtp4ovnehkGVJB2hSLrwJUZjdR0+97x/A2t3UP01WiMK0wWKYlRxpXJxbthdVOkgyJgsd+/mhIKvNHfBNeHTTcyFBWN4adcpinhs+M39zNW3PwiNIjGFf9/CDqU/XoMRZ6bt7LGOn18xFhH/XYxKMxq0ntVIMpisJpCBS1em+PTh5MxmasWkoijlcKenWbJGibG7uG1Oe8OKc3TlBoGkW72pe1+e43rmTl+rSEsd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:17:38.5029 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc5d5943-2b46-444f-b5cc-08df5af0d8d5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7556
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Maziarz <piotr.maziarz@amd.com>

why:
PROGRAM_OUTPUT_CSC stored pipe_ctx and a pointer to the stream matrix
and called hwss.program_output_csc when the sequence ran. The values it
programmed depended on stream state at execution time, and the step
hid which hardware block it wrote.

how:
Replace PROGRAM_OUTPUT_CSC with per-block operations:
DPP_SET_OUTPUT_CSC and DPP_SET_CSC_DEFAULT for DCN1,
MPC_POWER_ON_MPC_MEM_PWR followed by MPC_SET_OUTPUT_CSC or
MPC_SET_OCSC_DEFAULT for DCN2+, and XFM_SET_OUTPUT_CSC for DCE.
hwss_add_program_output_csc picks the block and the custom or default
path at build time and copies the matrix into the step. The DCN1
rear-plane MPO bias workaround is applied to that copy.
MPC_SET_OUTPUT_CSC now copies its coefficients as well, including on
the fast path. Add NULL checks to the MPC output CSC helpers, and
remove PROGRAM_OUTPUT_CSC and its parameters.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Piotr Maziarz <piotr.maziarz@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 178 +++++++++++++++---
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  53 ++++--
 2 files changed, 189 insertions(+), 42 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index f94d58b445f7..5c48bee3caac 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -1680,7 +1680,9 @@ void hwss_build_fast_sequence(struct dc *dc,
 				if (current_mpc_pipe->stream->csc_color_matrix.enable_adjustment == true) {
 					block_sequence[*num_steps].params.set_output_csc_params.mpc = dc->res_pool->mpc;
 					block_sequence[*num_steps].params.set_output_csc_params.opp_id = current_mpc_pipe->stream_res.opp->inst;
-					block_sequence[*num_steps].params.set_output_csc_params.regval = current_mpc_pipe->stream->csc_color_matrix.matrix;
+					memcpy(block_sequence[*num_steps].params.set_output_csc_params.regval,
+							current_mpc_pipe->stream->csc_color_matrix.matrix,
+							sizeof(block_sequence[*num_steps].params.set_output_csc_params.regval));
 					block_sequence[*num_steps].params.set_output_csc_params.ocsc_mode = MPC_OUTPUT_CSC_COEF_A;
 					block_sequence[*num_steps].func = MPC_SET_OUTPUT_CSC;
 					(*num_steps)++;
@@ -1816,6 +1818,15 @@ void hwss_execute_sequence(struct dc *dc,
 		case MPC_SET_OCSC_DEFAULT:
 			hwss_set_ocsc_default(params);
 			break;
+		case DPP_SET_OUTPUT_CSC:
+			hwss_dpp_set_output_csc(params);
+			break;
+		case XFM_SET_OUTPUT_CSC:
+			hwss_xfm_set_output_csc(params);
+			break;
+		case DPP_SET_CSC_DEFAULT:
+			hwss_dpp_set_csc_default(params);
+			break;
 		case DMUB_SEND_DMCUB_CMD:
 			hwss_send_dmcub_cmd(params);
 			break;
@@ -2183,9 +2194,6 @@ void hwss_execute_sequence(struct dc *dc,
 		case SET_CURSOR_SDR_WHITE_LEVEL:
 			hwss_set_cursor_sdr_white_level(params);
 			break;
-		case PROGRAM_OUTPUT_CSC:
-			hwss_program_output_csc(params);
-			break;
 		case HUBP_SET_BLANK:
 			hwss_hubp_set_blank(params);
 			break;
@@ -2571,7 +2579,8 @@ void hwss_add_mpc_set_output_csc(struct block_sequence_state *seq_state,
 	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
 		seq_state->steps[*seq_state->num_steps].params.set_output_csc_params.mpc = mpc;
 		seq_state->steps[*seq_state->num_steps].params.set_output_csc_params.opp_id = opp_id;
-		seq_state->steps[*seq_state->num_steps].params.set_output_csc_params.regval = regval;
+		memcpy(seq_state->steps[*seq_state->num_steps].params.set_output_csc_params.regval,
+				regval, sizeof(seq_state->steps[*seq_state->num_steps].params.set_output_csc_params.regval));
 		seq_state->steps[*seq_state->num_steps].params.set_output_csc_params.ocsc_mode = ocsc_mode;
 		seq_state->steps[*seq_state->num_steps].func = MPC_SET_OUTPUT_CSC;
 		(*seq_state->num_steps)++;
@@ -3133,7 +3142,7 @@ void hwss_power_on_mpc_mem_pwr(union block_sequence_params *params)
 	int mpcc_id = params->power_on_mpc_mem_pwr_params.mpcc_id;
 	bool power_on = params->power_on_mpc_mem_pwr_params.power_on;
 
-	if (mpc->funcs->power_on_mpc_mem_pwr)
+	if (mpc && mpc->funcs && mpc->funcs->power_on_mpc_mem_pwr)
 		mpc->funcs->power_on_mpc_mem_pwr(mpc, mpcc_id, power_on);
 }
 
@@ -3144,7 +3153,7 @@ void hwss_set_output_csc(union block_sequence_params *params)
 	const uint16_t *matrix = params->set_output_csc_params.regval;
 	enum mpc_output_csc_mode ocsc_mode = params->set_output_csc_params.ocsc_mode;
 
-	if (mpc->funcs->set_output_csc != NULL)
+	if (mpc && mpc->funcs && mpc->funcs->set_output_csc)
 		mpc->funcs->set_output_csc(mpc,
 				opp_id,
 				matrix,
@@ -3158,13 +3167,40 @@ void hwss_set_ocsc_default(union block_sequence_params *params)
 	enum dc_color_space colorspace = params->set_ocsc_default_params.color_space;
 	enum mpc_output_csc_mode ocsc_mode = params->set_ocsc_default_params.ocsc_mode;
 
-	if (mpc->funcs->set_ocsc_default != NULL)
+	if (mpc && mpc->funcs && mpc->funcs->set_ocsc_default)
 		mpc->funcs->set_ocsc_default(mpc,
 				opp_id,
 				colorspace,
 				ocsc_mode);
 }
 
+void hwss_dpp_set_output_csc(union block_sequence_params *params)
+{
+	struct dpp_set_output_csc_params *p =
+			&params->dpp_set_output_csc_params;
+
+	if (p->dpp && p->dpp->funcs && p->dpp->funcs->dpp_set_csc_adjustment)
+		p->dpp->funcs->dpp_set_csc_adjustment(p->dpp, p->regval);
+}
+
+void hwss_dpp_set_csc_default(union block_sequence_params *params)
+{
+	struct dpp_set_csc_default_params *p =
+			&params->dpp_set_csc_default_params;
+
+	if (p->dpp && p->dpp->funcs && p->dpp->funcs->dpp_set_csc_default)
+		p->dpp->funcs->dpp_set_csc_default(p->dpp, p->colorspace);
+}
+
+void hwss_xfm_set_output_csc(union block_sequence_params *params)
+{
+	struct xfm_set_output_csc_params *p =
+			&params->xfm_set_output_csc_params;
+
+	if (p->xfm && p->xfm->funcs && p->xfm->funcs->opp_set_csc_adjustment)
+		p->xfm->funcs->opp_set_csc_adjustment(p->xfm, &p->matrix);
+}
+
 void hwss_subvp_save_surf_addr(union block_sequence_params *params)
 {
 	struct dc_dmub_srv *dc_dmub_srv = params->subvp_save_surf_addr.dc_dmub_srv;
@@ -4768,18 +4804,6 @@ void hwss_program_gamut_remap(struct pipe_ctx *pipe_ctx)
 		});
 }
 
-void hwss_program_output_csc(union block_sequence_params *params)
-{
-	struct dc *dc = params->program_output_csc_params.dc;
-	struct pipe_ctx *pipe_ctx = params->program_output_csc_params.pipe_ctx;
-	enum dc_color_space colorspace = params->program_output_csc_params.colorspace;
-	uint16_t *matrix = params->program_output_csc_params.matrix;
-	int opp_id = params->program_output_csc_params.opp_id;
-
-	if (dc && dc->hwss.program_output_csc)
-		dc->hwss.program_output_csc(dc, pipe_ctx, colorspace, matrix, opp_id);
-}
-
 void hwss_hubp_set_blank(union block_sequence_params *params)
 {
 	struct hubp *hubp = params->hubp_set_blank_params.hubp;
@@ -6454,16 +6478,114 @@ void hwss_add_program_output_csc(struct block_sequence_state *seq_state,
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx,
 		enum dc_color_space colorspace,
-		uint16_t *matrix,
+		const uint16_t *matrix,
 		int opp_id)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = PROGRAM_OUTPUT_CSC;
-		seq_state->steps[*seq_state->num_steps].params.program_output_csc_params.dc = dc;
-		seq_state->steps[*seq_state->num_steps].params.program_output_csc_params.pipe_ctx = pipe_ctx;
-		seq_state->steps[*seq_state->num_steps].params.program_output_csc_params.colorspace = colorspace;
-		seq_state->steps[*seq_state->num_steps].params.program_output_csc_params.matrix = matrix;
-		seq_state->steps[*seq_state->num_steps].params.program_output_csc_params.opp_id = opp_id;
+	struct dpp *dpp;
+	struct mpc *mpc;
+	struct transform *xfm;
+	struct dc_stream_state *stream;
+	int mpcc_id;
+	bool adjustment;
+
+	if (!seq_state || !seq_state->steps || !seq_state->num_steps || !dc ||
+			!dc->ctx || !dc->res_pool || !pipe_ctx || !pipe_ctx->stream ||
+			!matrix)
+		return;
+
+	dpp = pipe_ctx->plane_res.dpp;
+	mpc = dc->res_pool->mpc;
+	xfm = pipe_ctx->plane_res.xfm;
+	stream = pipe_ctx->stream;
+	mpcc_id = pipe_ctx->plane_res.hubp ? pipe_ctx->plane_res.hubp->inst : 0;
+	adjustment = stream->csc_color_matrix.enable_adjustment;
+
+	if (dpp && dpp->funcs &&
+			((adjustment && dpp->funcs->dpp_set_csc_adjustment) ||
+			(!adjustment && dpp->funcs->dpp_set_csc_default))) {
+		if (adjustment) {
+			uint16_t csc_matrix[12];
+
+			memcpy(csc_matrix, matrix, sizeof(csc_matrix));
+			if ((int16_t)csc_matrix[3] > 0 && pipe_ctx->plane_state &&
+					pipe_ctx->plane_state->layer_index > 0 &&
+					is_rgb_cspace(colorspace)) {
+				struct pipe_ctx *top = pipe_ctx->top_pipe;
+
+				while (top && top->top_pipe)
+					top = top->top_pipe;
+				if (top && top->plane_state &&
+						top->plane_state->layer_index == 0 &&
+						!top->plane_state->global_alpha) {
+					csc_matrix[3] = 0;
+					csc_matrix[7] = 0;
+					csc_matrix[11] = 0;
+				}
+			}
+			hwss_add_dpp_set_output_csc(seq_state, dpp, csc_matrix);
+		} else if (dpp->funcs->dpp_set_csc_default) {
+			hwss_add_dpp_set_csc_default(seq_state, dpp, colorspace);
+		}
+	} else if (mpc && mpc->funcs && mpc->funcs->power_on_mpc_mem_pwr &&
+			((adjustment && mpc->funcs->set_output_csc) ||
+			(!adjustment && mpc->funcs->set_ocsc_default))) {
+		hwss_add_mpc_power_on_mpc_mem_pwr(seq_state, mpc, mpcc_id, true);
+		if (adjustment) {
+			hwss_add_mpc_set_output_csc(seq_state, mpc, opp_id, matrix,
+					MPC_OUTPUT_CSC_COEF_A);
+		} else if (mpc->funcs->set_ocsc_default) {
+			hwss_add_mpc_set_ocsc_default(seq_state, mpc, opp_id, colorspace,
+					MPC_OUTPUT_CSC_COEF_A);
+		}
+	} else if (xfm && xfm->funcs && xfm->funcs->opp_set_csc_adjustment &&
+			adjustment) {
+		hwss_add_xfm_set_output_csc(seq_state, xfm, colorspace, matrix);
+	}
+}
+
+void hwss_add_dpp_set_csc_default(struct block_sequence_state *seq_state,
+		struct dpp *dpp, enum dc_color_space colorspace)
+{
+	if (seq_state && seq_state->steps && seq_state->num_steps &&
+			*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && dpp &&
+			dpp->funcs && dpp->funcs->dpp_set_csc_default) {
+		seq_state->steps[*seq_state->num_steps].func = DPP_SET_CSC_DEFAULT;
+		seq_state->steps[*seq_state->num_steps].params.dpp_set_csc_default_params.dpp = dpp;
+		seq_state->steps[*seq_state->num_steps].params.dpp_set_csc_default_params.colorspace = colorspace;
+		(*seq_state->num_steps)++;
+	}
+}
+
+void hwss_add_dpp_set_output_csc(struct block_sequence_state *seq_state,
+		struct dpp *dpp, const uint16_t *matrix)
+{
+	if (seq_state && seq_state->steps && seq_state->num_steps &&
+			*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && dpp &&
+			dpp->funcs && dpp->funcs->dpp_set_csc_adjustment) {
+		struct dpp_set_output_csc_params *params =
+				&seq_state->steps[*seq_state->num_steps].params.dpp_set_output_csc_params;
+
+		params->dpp = dpp;
+		memcpy(params->regval, matrix, sizeof(params->regval));
+		seq_state->steps[*seq_state->num_steps].func = DPP_SET_OUTPUT_CSC;
+		(*seq_state->num_steps)++;
+	}
+}
+
+void hwss_add_xfm_set_output_csc(struct block_sequence_state *seq_state,
+		struct transform *xfm, enum dc_color_space colorspace,
+		const uint16_t *matrix)
+{
+	if (seq_state && seq_state->steps && seq_state->num_steps &&
+			*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && xfm &&
+			xfm->funcs && xfm->funcs->opp_set_csc_adjustment) {
+		struct xfm_set_output_csc_params *params =
+				&seq_state->steps[*seq_state->num_steps].params.xfm_set_output_csc_params;
+
+		params->xfm = xfm;
+		params->matrix.color_space = colorspace;
+		memcpy(params->matrix.regval, matrix, sizeof(params->matrix.regval));
+		seq_state->steps[*seq_state->num_steps].func = XFM_SET_OUTPUT_CSC;
 		(*seq_state->num_steps)++;
 	}
 }
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index a74c005c9a72..53a8cc2f4fe6 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -626,7 +626,7 @@ struct power_on_mpc_mem_pwr_params {
 struct set_output_csc_params {
 	struct mpc *mpc;
 	int opp_id;
-	const uint16_t *regval;
+	uint16_t regval[12];
 	enum mpc_output_csc_mode ocsc_mode;
 };
 
@@ -637,6 +637,21 @@ struct set_ocsc_default_params {
 	enum mpc_output_csc_mode ocsc_mode;
 };
 
+struct dpp_set_output_csc_params {
+	struct dpp *dpp;
+	uint16_t regval[12];
+};
+
+struct dpp_set_csc_default_params {
+	struct dpp *dpp;
+	enum dc_color_space colorspace;
+};
+
+struct xfm_set_output_csc_params {
+	struct transform *xfm;
+	struct out_csc_color_matrix matrix;
+};
+
 struct subvp_save_surf_addr {
 	struct dc_dmub_srv *dc_dmub_srv;
 	const struct dc_plane_address *addr;
@@ -1319,14 +1334,6 @@ struct set_cursor_sdr_white_level_params {
 	struct dpp_cursor_attributes attr;
 };
 
-struct program_output_csc_params {
-	struct dc *dc;
-	struct pipe_ctx *pipe_ctx;
-	enum dc_color_space colorspace;
-	uint16_t *matrix;
-	int opp_id;
-};
-
 struct hubp_set_blank_params {
 	struct hubp *hubp;
 	bool blank;
@@ -1537,6 +1544,9 @@ union block_sequence_params {
 	struct power_on_mpc_mem_pwr_params power_on_mpc_mem_pwr_params;
 	struct set_output_csc_params set_output_csc_params;
 	struct set_ocsc_default_params set_ocsc_default_params;
+	struct dpp_set_output_csc_params dpp_set_output_csc_params;
+	struct dpp_set_csc_default_params dpp_set_csc_default_params;
+	struct xfm_set_output_csc_params xfm_set_output_csc_params;
 	struct subvp_save_surf_addr subvp_save_surf_addr;
 	struct wait_for_dcc_meta_propagation_params wait_for_dcc_meta_propagation_params;
 	struct dmub_hw_control_lock_fast_params dmub_hw_control_lock_fast_params;
@@ -1659,7 +1669,6 @@ union block_sequence_params {
 	struct xfm_set_cursor_attributes_params xfm_set_cursor_attributes_params;
 	struct set_cursor_position_params set_cursor_position_params;
 	struct set_cursor_sdr_white_level_params set_cursor_sdr_white_level_params;
-	struct program_output_csc_params program_output_csc_params;
 	struct hubp_set_blank_params hubp_set_blank_params;
 	struct phantom_hubp_post_enable_params phantom_hubp_post_enable_params;
 	struct begin_cursor_offload_update_params begin_cursor_offload_update_params;
@@ -1906,7 +1915,6 @@ enum block_sequence_func {
 	DPP_SET_CURSOR_ATTRIBUTES,
 	SET_CURSOR_POSITION,
 	SET_CURSOR_SDR_WHITE_LEVEL,
-	PROGRAM_OUTPUT_CSC,
 	HUBP_SET_LEGACY_TILING_COMPAT_LEVEL,
 	HUBP_SET_BLANK,
 	PHANTOM_HUBP_POST_ENABLE,
@@ -2040,6 +2048,9 @@ enum block_sequence_func {
 	MI_SET_CURSOR_ATTRIBUTES,
 	IPP_SET_CURSOR_ATTRIBUTES,
 	XFM_SET_CURSOR_ATTRIBUTES,
+	DPP_SET_OUTPUT_CSC,
+	XFM_SET_OUTPUT_CSC,
+	DPP_SET_CSC_DEFAULT,
 	/* This must be the last value in this enum, add new ones above */
 	HWSS_BLOCK_SEQUENCE_FUNC_COUNT
 };
@@ -2549,6 +2560,12 @@ void hwss_set_output_csc(union block_sequence_params *params);
 
 void hwss_set_ocsc_default(union block_sequence_params *params);
 
+void hwss_dpp_set_output_csc(union block_sequence_params *params);
+
+void hwss_dpp_set_csc_default(union block_sequence_params *params);
+
+void hwss_xfm_set_output_csc(union block_sequence_params *params);
+
 void hwss_subvp_save_surf_addr(union block_sequence_params *params);
 
 void hwss_program_surface_config(union block_sequence_params *params);
@@ -2818,8 +2835,6 @@ void hwss_set_cursor_sdr_white_level(union block_sequence_params *params);
 
 void hwss_program_gamut_remap(struct pipe_ctx *pipe_ctx);
 
-void hwss_program_output_csc(union block_sequence_params *params);
-
 void hwss_hubp_set_legacy_tiling_compat_level(union block_sequence_params *params);
 
 void hwss_hubp_set_blank(union block_sequence_params *params);
@@ -2897,6 +2912,16 @@ void hwss_add_mpc_set_output_csc(struct block_sequence_state *seq_state,
 void hwss_add_mpc_set_ocsc_default(struct block_sequence_state *seq_state,
 		struct mpc *mpc, int opp_id, enum dc_color_space colorspace, enum mpc_output_csc_mode ocsc_mode);
 
+void hwss_add_dpp_set_output_csc(struct block_sequence_state *seq_state,
+		struct dpp *dpp, const uint16_t *matrix);
+
+void hwss_add_dpp_set_csc_default(struct block_sequence_state *seq_state,
+		struct dpp *dpp, enum dc_color_space colorspace);
+
+void hwss_add_xfm_set_output_csc(struct block_sequence_state *seq_state,
+		struct transform *xfm, enum dc_color_space colorspace,
+		const uint16_t *matrix);
+
 void hwss_add_dmub_send_dmcub_cmd(struct block_sequence_state *seq_state,
 		struct dc_context *ctx, union dmub_rb_cmd *cmd, enum dm_dmub_wait_type wait_type);
 
@@ -3363,7 +3388,7 @@ void hwss_add_program_output_csc(struct block_sequence_state *seq_state,
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx,
 		enum dc_color_space colorspace,
-		uint16_t *matrix,
+		const uint16_t *matrix,
 		int opp_id);
 
 void hwss_add_phantom_hubp_post_enable(struct block_sequence_state *seq_state,
-- 
2.53.0

