Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51DD606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kEOrzLdq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72F491122C4;
	Tue, 15 Dec 2026 21:17:37 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010005.outbound.protection.outlook.com [52.101.46.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28B071122C0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:17:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ITDK2AmbnPwlHf/2jS7kuIc7obx4auK5TU8ZYBAhjcYUKtH2Y8tnJEPcgY9NWUVrsnTHwQTuNVm6gWAR1q3zkvPZnjslYJXKfYC62dcO1O+nQQfB/tvoENEKqBpvlSjSkuZM1P9MJczqwAGWkfeui4uB99ilpVTG75sMfByg5SKzAmlFPP/5iBD2mpQ2Ie4BYckY9vyDC6HwCuwQjKWzGuyHlGu8WM7UMA6ppmSFClbWzup4ZR3qmWdA6WkrRP+vnBraqqnLuSg0kv5IISuTExMwQFBOBi10IyAO7DLsJij/oLTxV0zlWBxdzcbTXq1To0FNj4OX6bqBy5Couj0YrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IGKd9NSvc3znXhiaF6fxRP99uEGTXz5j114JNHja2EM=;
 b=FNOF4yrxxvB1iYpTZ8mz7VwWr/aWFYOvZpjUlgzR1QGfjq2ejWTGfijqXVuPus8PvwvKlMzi7gSvZiI3E++9GBMjCprYrp/z1TKhrcnH+Z5iCStVG2gAz5QMGVWhIKr1JT/BxRcBjAQi7iUf8PIGvyiehQSscTHjIyGg1gINbJhQniljAaBDcr8X2W3J1ODF2y1003xj0CwyfXJcIsQONYHxUUMNrG/DQY8K6dFYIlixmm8o45l0lrMAJYU77ZzQTepo6tzXGrBzDSkB5nwskQyyWQW0um7uQFbiYl6Od3tlP1Yzd+09Ktc8kmdzepJawUzVcrT7dtczzHy+J27xrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IGKd9NSvc3znXhiaF6fxRP99uEGTXz5j114JNHja2EM=;
 b=kEOrzLdqsOU6AOaXfhEv9XS1USLpSNvF7GsXDLvmmUj4U081wXPySzYoaBpRh9uTVkY1VxpvVMbqD85GmDRCAXMVsnaQRzMizITyidcPcMZQsLpAphXzB1c+loP7k9IxdE8OnCOEXjqZ4Fhz64pHqEGPjqj52ENIHjr9wwVqEeM=
Received: from DM6PR06CA0086.namprd06.prod.outlook.com (2603:10b6:5:336::19)
 by DM4PR12MB8523.namprd12.prod.outlook.com (2603:10b6:8:18e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:17:27 +0000
Received: from DS2PEPF00006E20.namprd05.prod.outlook.com
 (2603:10b6:5:336:cafe::1f) by DM6PR06CA0086.outlook.office365.com
 (2603:10b6:5:336::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:17:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E20.mail.protection.outlook.com (10.167.23.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:17:27 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:17:20 -0600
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
Subject: [PATCH 09/29] drm/amd/display: Split cursor attribute programming
 into BLS block steps
Date: Tue, 15 Dec 2026 16:15:02 -0500
Message-ID: <04dde657218c5026f561d25d1df8b30d19afbce1.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E20:EE_|DM4PR12MB8523:EE_
X-MS-Office365-Filtering-Correlation-Id: f6d11c69-931b-426d-a09d-08df5af0d1fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261009221227099003|261102123227099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: SWGi1HZ+s+DrBbFuguBCm4btmVMbYSoiCtDl73PiAoyHUeuepJiqWVQOdRhlgysPnOLK/EnWbtu4TxZXk30dx/SqVmpyifrQpxB1speKk0jakW6hpj/RF3vKmSb0/OvMc0uZMrkhis83e6iRZ7fJb+dE3L1oB8luBboAhX+WyoWNxjKLqtQTakMnJi6rLL0CQFQa1vprPNWpVTzUJr81A8W+NVvxYnoF1OcXn821OqfIFfUyrDMV4bhkDcEfO5ptaZ7duSpCkLYErcywUpqvaUtkhco20bz5Geb2jvOEVr5kdkTO/4zEBuQK9VlNdrQDliCPvEalo+Hpd4M0Q75suLPzy1HWV/oD3wt5j4JkLwRw9fcnCOCK1M3fOE55ZNxpM8RhWPzwYeLIFoK3np/mPHgy/yb5zFqUJ+HaU9pVqJajq373rWAzwtCStC9tgc5sby76l9gmTv8SngXR/Guxt76p/pl2XDb6jxWtHNrxuVRDzkaf1ILZvHHLBgujWw1KDI0eyivMDdUoma1yQ3WGORKl5t0nes+f4QA2AqPrxt0TexX7fe6AaZSngU+MnfqGpt1qd6ebQnLPBnKDZEF3Cciyuvrd/ZmH0mCvcCWk5JR7Nxif3/9YeIDmvQ8PLDCVgOvzb6U8xV5c2TADsGMifopT+yyyx64NvRboTMkw2fIPDThQmqc9uzMjjumXgMJ7LK2Pojep5KQspJ/iKwKtxA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009221227099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +Z1lH2b1WVY/xRYiwRYRM0t8e1x3i/OU9yVvAOLKW/cqhhw3LN1+EfMafHRoKe9n0KND3sUcIwtHHhlS0Btgu+uvKxiyBNkA4OsQxRsI04BP0ptVJkJHmzMenjY9X5038RWpFah+kkCvy3NloaRVsh4K13CPfYVhK5Y0wrdlJPFhwDVAv4aTStVeSAdhJbOX5qTdaKZKek6wmnDnvP7dxcO5HZ0HvqEu2rQaJkFtB4h8lai8B+23hDl6nBqWg0AQ3+o/3w7Op3gt01O9fxdnPUGvqAYY4sMEYxYgeL3a0a9YLO+np8aaOjJ6NrS1KJmlcIPYSrKeSPE9uAtpRGEceKlBS7121/lMdROz2zzf4X5lezAfJdYjS8HxhuhcS2UEOHU3U5T5JvlMe9TjjA+natG9LbOuMksaiwPUwblDA95MmQEQB7K+HXB2/C1/CK3s
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:17:27.0645 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6d11c69-931b-426d-a09d-08df5af0d1fa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E20.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8523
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
SET_CURSOR_ATTRIBUTE stored pipe_ctx and called hwss.set_cursor_attribute
when the sequence ran, so the attributes were read from the stream at
execution time instead of being captured when the sequence was built.

how:
Replace SET_CURSOR_ATTRIBUTE with per-block HUBP, DPP, MI, IPP and XFM
cursor attribute operations that carry a copy of the attributes.
hwss_add_cursor_attributes copies stream->cursor_attributes, runs the
new prepare_cursor_attributes hook on the copy and emits one step for
each block present on the pipe. In that hook DCN201 converts the
address to UMA and DCN60 takes force_cursor_to_disp_pref from the
pipe's DLG registers. The fast update path uses the same builder, so it
now applies these per-ASIC adjustments, which it skipped before.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Piotr Maziarz <piotr.maziarz@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/dc/core/dc.c      |   2 +-
 .../drm/amd/display/dc/core/dc_hw_sequencer.c | 150 +++++++++++++-----
 .../amd/display/dc/hwss/dcn201/dcn201_hwseq.c |   6 +
 .../amd/display/dc/hwss/dcn201/dcn201_hwseq.h |   2 +
 .../amd/display/dc/hwss/dcn201/dcn201_init.c  |   1 +
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |   2 +-
 .../amd/display/dc/hwss/dcn50/dcn50_hwseq.c   |   2 +-
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.c   |   7 +
 .../amd/display/dc/hwss/dcn60/dcn60_hwseq.h   |   2 +
 .../amd/display/dc/hwss/dcn60/dcn60_init.c    |   1 +
 .../drm/amd/display/dc/hwss/hw_sequencer.h    |  58 +++++--
 .../display/dc/hwss/hw_sequencer_private.h    |   2 +
 12 files changed, 178 insertions(+), 57 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc.c b/drivers/gpu/drm/amd/display/dc/core/dc.c
index 1a91e78f93aa..f3c93fd130bf 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc.c
@@ -4153,7 +4153,7 @@ static void program_cursor_attributes_sequence(
 			}
 		}
 
-		hwss_add_set_cursor_attribute(seq_state, dc, tmp_pipe);
+		hwss_add_cursor_attributes(seq_state, dc, tmp_pipe);
 		if (dc->ctx->dmub_srv)
 			hwss_add_send_update_cursor_info_to_dmu(seq_state, tmp_pipe);
 		hwss_add_set_cursor_sdr_white_level(seq_state, tmp_pipe);
diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index 7eec27a5bc5a..f94d58b445f7 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -35,6 +35,9 @@
 #include "opp.h"
 #include "dsc.h"
 #include "dchubbub.h"
+#include "mem_input.h"
+#include "ipp.h"
+#include "transform.h"
 #include "dccg.h"
 #include "abm.h"
 #include "clk_mgr.h"
@@ -1440,19 +1443,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 				}
 			}
 
-			block_sequence[*num_steps].params.hubp_set_cursor_attributes_params.hubp =
-				current_pipe->plane_res.hubp;
-			block_sequence[*num_steps].params.hubp_set_cursor_attributes_params.attributes =
-				&current_pipe->stream->cursor_attributes;
-			block_sequence[*num_steps].func = HUBP_SET_CURSOR_ATTRIBUTES;
-			(*num_steps)++;
-
-			block_sequence[*num_steps].params.dpp_set_cursor_attributes_params.dpp =
-				current_pipe->plane_res.dpp;
-			block_sequence[*num_steps].params.dpp_set_cursor_attributes_params.attributes =
-				&current_pipe->stream->cursor_attributes;
-			block_sequence[*num_steps].func = DPP_SET_CURSOR_ATTRIBUTES;
-			(*num_steps)++;
+			hwss_add_cursor_attributes(&seq_state, dc, current_pipe);
 
 			if (dc->ctx->dmub_srv)
 				hwss_add_send_update_cursor_info_to_dmu(
@@ -2171,15 +2162,21 @@ void hwss_execute_sequence(struct dc *dc,
 		case DC_SEND_CURSOR_INFO_TO_DMU:
 			hwss_send_cursor_info_to_dmu(params);
 			break;
-		case SET_CURSOR_ATTRIBUTE:
-			hwss_set_cursor_attribute(params);
-			break;
 		case HUBP_SET_CURSOR_ATTRIBUTES:
 			hwss_hubp_set_cursor_attributes(params);
 			break;
 		case DPP_SET_CURSOR_ATTRIBUTES:
 			hwss_dpp_set_cursor_attributes(params);
 			break;
+		case MI_SET_CURSOR_ATTRIBUTES:
+			hwss_mi_set_cursor_attributes(params);
+			break;
+		case IPP_SET_CURSOR_ATTRIBUTES:
+			hwss_ipp_set_cursor_attributes(params);
+			break;
+		case XFM_SET_CURSOR_ATTRIBUTES:
+			hwss_xfm_set_cursor_attributes(params);
+			break;
 		case SET_CURSOR_POSITION:
 			hwss_set_cursor_position(params);
 			break;
@@ -4675,33 +4672,51 @@ void hwss_send_cursor_info_to_dmu(union block_sequence_params *params)
 		params->send_cursor_info_to_dmu_params.panel_inst);
 }
 
-void hwss_set_cursor_attribute(union block_sequence_params *params)
-{
-	struct dc *dc = params->set_cursor_attribute_params.dc;
-	struct pipe_ctx *pipe_ctx = params->set_cursor_attribute_params.pipe_ctx;
-
-	if (dc && dc->hwss.set_cursor_attribute)
-		dc->hwss.set_cursor_attribute(pipe_ctx);
-}
-
 void hwss_hubp_set_cursor_attributes(union block_sequence_params *params)
 {
 	struct hubp *hubp = params->hubp_set_cursor_attributes_params.hubp;
-	const struct dc_cursor_attributes *attributes = params->hubp_set_cursor_attributes_params.attributes;
+	const struct dc_cursor_attributes *attributes = &params->hubp_set_cursor_attributes_params.attributes;
 
-	if (hubp && hubp->funcs->set_cursor_attributes)
+	if (hubp && hubp->funcs && hubp->funcs->set_cursor_attributes)
 		hubp->funcs->set_cursor_attributes(hubp, attributes);
 }
 
 void hwss_dpp_set_cursor_attributes(union block_sequence_params *params)
 {
 	struct dpp *dpp = params->dpp_set_cursor_attributes_params.dpp;
-	struct dc_cursor_attributes *attributes = params->dpp_set_cursor_attributes_params.attributes;
+	struct dc_cursor_attributes *attributes = &params->dpp_set_cursor_attributes_params.attributes;
 
-	if (dpp && dpp->funcs->set_cursor_attributes)
+	if (dpp && dpp->funcs && dpp->funcs->set_cursor_attributes)
 		dpp->funcs->set_cursor_attributes(dpp, attributes);
 }
 
+void hwss_mi_set_cursor_attributes(union block_sequence_params *params)
+{
+	struct mem_input *mi = params->mi_set_cursor_attributes_params.mi;
+	const struct dc_cursor_attributes *attributes = &params->mi_set_cursor_attributes_params.attributes;
+
+	if (mi && mi->funcs && mi->funcs->set_cursor_attributes)
+		mi->funcs->set_cursor_attributes(mi, attributes);
+}
+
+void hwss_ipp_set_cursor_attributes(union block_sequence_params *params)
+{
+	struct input_pixel_processor *ipp = params->ipp_set_cursor_attributes_params.ipp;
+	const struct dc_cursor_attributes *attributes = &params->ipp_set_cursor_attributes_params.attributes;
+
+	if (ipp && ipp->funcs && ipp->funcs->ipp_cursor_set_attributes)
+		ipp->funcs->ipp_cursor_set_attributes(ipp, attributes);
+}
+
+void hwss_xfm_set_cursor_attributes(union block_sequence_params *params)
+{
+	struct transform *xfm = params->xfm_set_cursor_attributes_params.xfm;
+	const struct dc_cursor_attributes *attributes = &params->xfm_set_cursor_attributes_params.attributes;
+
+	if (xfm && xfm->funcs && xfm->funcs->set_cursor_attributes)
+		xfm->funcs->set_cursor_attributes(xfm, attributes);
+}
+
 void hwss_set_cursor_position(union block_sequence_params *params)
 {
 	struct dc *dc = params->set_cursor_position_params.dc;
@@ -6306,23 +6321,38 @@ void hwss_add_hubp_mem_program_viewport(struct block_sequence_state *seq_state,
 	}
 }
 
-void hwss_add_set_cursor_attribute(struct block_sequence_state *seq_state,
+void hwss_add_cursor_attributes(struct block_sequence_state *seq_state,
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
-		seq_state->steps[*seq_state->num_steps].func = SET_CURSOR_ATTRIBUTE;
-		seq_state->steps[*seq_state->num_steps].params.set_cursor_attribute_params.dc = dc;
-		seq_state->steps[*seq_state->num_steps].params.set_cursor_attribute_params.pipe_ctx = pipe_ctx;
-		(*seq_state->num_steps)++;
-	}
+	struct dc_cursor_attributes attributes = pipe_ctx->stream->cursor_attributes;
+
+	if (dc && dc->hwseq && dc->hwseq->funcs.prepare_cursor_attributes)
+		dc->hwseq->funcs.prepare_cursor_attributes(pipe_ctx, &attributes);
+
+	if (pipe_ctx->plane_res.hubp)
+		hwss_add_hubp_set_cursor_attributes(seq_state, pipe_ctx->plane_res.hubp,
+				attributes);
+	if (pipe_ctx->plane_res.dpp)
+		hwss_add_dpp_set_cursor_attributes(seq_state, pipe_ctx->plane_res.dpp,
+				attributes);
+	if (pipe_ctx->plane_res.ipp)
+		hwss_add_ipp_set_cursor_attributes(seq_state, pipe_ctx->plane_res.ipp,
+				attributes);
+	if (pipe_ctx->plane_res.mi)
+		hwss_add_mi_set_cursor_attributes(seq_state, pipe_ctx->plane_res.mi,
+				attributes);
+	if (pipe_ctx->plane_res.xfm)
+		hwss_add_xfm_set_cursor_attributes(seq_state, pipe_ctx->plane_res.xfm,
+				attributes);
 }
 
 void hwss_add_hubp_set_cursor_attributes(struct block_sequence_state *seq_state,
 		struct hubp *hubp,
-		const struct dc_cursor_attributes *attributes)
+		struct dc_cursor_attributes attributes)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && hubp &&
+			hubp->funcs && hubp->funcs->set_cursor_attributes) {
 		seq_state->steps[*seq_state->num_steps].func = HUBP_SET_CURSOR_ATTRIBUTES;
 		seq_state->steps[*seq_state->num_steps].params.hubp_set_cursor_attributes_params.hubp = hubp;
 		seq_state->steps[*seq_state->num_steps].params.hubp_set_cursor_attributes_params.attributes = attributes;
@@ -6332,9 +6362,10 @@ void hwss_add_hubp_set_cursor_attributes(struct block_sequence_state *seq_state,
 
 void hwss_add_dpp_set_cursor_attributes(struct block_sequence_state *seq_state,
 		struct dpp *dpp,
-		struct dc_cursor_attributes *attributes)
+		struct dc_cursor_attributes attributes)
 {
-	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE) {
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && dpp &&
+			dpp->funcs && dpp->funcs->set_cursor_attributes) {
 		seq_state->steps[*seq_state->num_steps].func = DPP_SET_CURSOR_ATTRIBUTES;
 		seq_state->steps[*seq_state->num_steps].params.dpp_set_cursor_attributes_params.dpp = dpp;
 		seq_state->steps[*seq_state->num_steps].params.dpp_set_cursor_attributes_params.attributes = attributes;
@@ -6342,6 +6373,45 @@ void hwss_add_dpp_set_cursor_attributes(struct block_sequence_state *seq_state,
 	}
 }
 
+void hwss_add_mi_set_cursor_attributes(struct block_sequence_state *seq_state,
+		struct mem_input *mi,
+		struct dc_cursor_attributes attributes)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && mi && mi->funcs &&
+			mi->funcs->set_cursor_attributes) {
+		seq_state->steps[*seq_state->num_steps].func = MI_SET_CURSOR_ATTRIBUTES;
+		seq_state->steps[*seq_state->num_steps].params.mi_set_cursor_attributes_params.mi = mi;
+		seq_state->steps[*seq_state->num_steps].params.mi_set_cursor_attributes_params.attributes = attributes;
+		(*seq_state->num_steps)++;
+	}
+}
+
+void hwss_add_ipp_set_cursor_attributes(struct block_sequence_state *seq_state,
+		struct input_pixel_processor *ipp,
+		struct dc_cursor_attributes attributes)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && ipp && ipp->funcs &&
+			ipp->funcs->ipp_cursor_set_attributes) {
+		seq_state->steps[*seq_state->num_steps].func = IPP_SET_CURSOR_ATTRIBUTES;
+		seq_state->steps[*seq_state->num_steps].params.ipp_set_cursor_attributes_params.ipp = ipp;
+		seq_state->steps[*seq_state->num_steps].params.ipp_set_cursor_attributes_params.attributes = attributes;
+		(*seq_state->num_steps)++;
+	}
+}
+
+void hwss_add_xfm_set_cursor_attributes(struct block_sequence_state *seq_state,
+		struct transform *xfm,
+		struct dc_cursor_attributes attributes)
+{
+	if (*seq_state->num_steps < MAX_HWSS_BLOCK_SEQUENCE_SIZE && xfm && xfm->funcs &&
+			xfm->funcs->set_cursor_attributes) {
+		seq_state->steps[*seq_state->num_steps].func = XFM_SET_CURSOR_ATTRIBUTES;
+		seq_state->steps[*seq_state->num_steps].params.xfm_set_cursor_attributes_params.xfm = xfm;
+		seq_state->steps[*seq_state->num_steps].params.xfm_set_cursor_attributes_params.attributes = attributes;
+		(*seq_state->num_steps)++;
+	}
+}
+
 void hwss_add_set_cursor_position(struct block_sequence_state *seq_state,
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx)
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c
index d34f63432c6b..878748d6adde 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.c
@@ -578,6 +578,12 @@ void dcn201_set_cursor_attribute(struct pipe_ctx *pipe_ctx)
 		pipe_ctx->plane_res.dpp, attributes);
 }
 
+void dcn201_prepare_cursor_attributes(const struct pipe_ctx *pipe_ctx,
+		struct dc_cursor_attributes *attributes)
+{
+	gpu_addr_to_uma(pipe_ctx->stream->ctx->dc->hwseq, &attributes->address);
+}
+
 void dcn201_set_dmdata_attributes(struct pipe_ctx *pipe_ctx)
 {
 	struct dc_dmdata_attributes attr = { 0 };
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h
index dbcaa0a3a02c..d19ef9fcba90 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_hwseq.h
@@ -38,6 +38,8 @@ void dcn201_prepare_plane_addr_update(const struct dc *dc, struct pipe_ctx *pipe
 void dcn201_plane_atomic_disconnect(struct dc *dc, struct dc_state *state, struct pipe_ctx *pipe_ctx);
 void dcn201_update_mpcc(struct dc *dc, struct pipe_ctx *pipe_ctx);
 void dcn201_set_cursor_attribute(struct pipe_ctx *pipe_ctx);
+void dcn201_prepare_cursor_attributes(const struct pipe_ctx *pipe_ctx,
+		struct dc_cursor_attributes *attributes);
 void dcn201_tg_lock(struct tg_lock_params *params);
 void dcn201_init_blank(
 		struct dc *dc,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
index f8bf32dba39e..d71b26898979 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn201/dcn201_init.c
@@ -101,6 +101,7 @@ static const struct hw_sequencer_funcs dcn201_funcs = {
 
 static const struct hwseq_private_funcs dcn201_private_funcs = {
 	.build_cursor_pos_update_params = dcn10_build_cursor_pos_update_params,
+	.prepare_cursor_attributes = dcn201_prepare_cursor_attributes,
 	.init_pipes = NULL,
 	.plane_atomic_disconnect = dcn201_plane_atomic_disconnect,
 	.program_pipe = dcn10_program_pipe,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
index 01ee57c88ca7..ef01541027a5 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
@@ -3900,7 +3900,7 @@ void dcn401_update_dchubp_dpp_sequence(struct dc *dc,
 
 		hwss_add_abort_cursor_offload_update(seq_state, dc, pipe_ctx);
 
-		hwss_add_set_cursor_attribute(seq_state, dc, pipe_ctx);
+		hwss_add_cursor_attributes(seq_state, dc, pipe_ctx);
 
 		/* Step 15: Cursor position setup */
 		hwss_add_set_cursor_position(seq_state, dc, pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c
index 2986eaa73eae..8a34dc12481e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c
@@ -373,7 +373,7 @@ void dcn50_update_dchubp_dpp_sequence(struct dc *dc,
 
 		hwss_add_abort_cursor_offload_update(seq_state, dc, pipe_ctx);
 
-		hwss_add_set_cursor_attribute(seq_state, dc, pipe_ctx);
+		hwss_add_cursor_attributes(seq_state, dc, pipe_ctx);
 
 		/* Step 14: Cursor position setup */
 		hwss_add_set_cursor_position(seq_state, dc, pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
index e69d8771a2ab..79a075183ab1 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c
@@ -916,6 +916,13 @@ void dcn60_set_cursor_attribute(struct pipe_ctx *pipe_ctx)
 		pipe_ctx->plane_res.dpp, attributes);
 }
 
+void dcn60_prepare_cursor_attributes(const struct pipe_ctx *pipe_ctx,
+		struct dc_cursor_attributes *attributes)
+{
+	attributes->force_cursor_to_disp_pref =
+			pipe_ctx->hubp_regs.dlg_regs.force_cursor_to_disp_pref;
+}
+
 void dcn60_update_cursor_offload_pipe(struct dmub_srv *dmub, uint32_t stream_idx,
 		uint8_t pipe_idx, const struct dpp *dpp, const struct hubp *hubp)
 {
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.h b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.h
index d37d9f47c223..1854ddf6d379 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.h
@@ -24,6 +24,8 @@ enum dc_status dcn60_apply_single_controller_ctx_to_hw(
 
 void dcn60_init_hw(struct dc *dc);
 void dcn60_set_cursor_attribute(struct pipe_ctx *pipe_ctx);
+void dcn60_prepare_cursor_attributes(const struct pipe_ctx *pipe_ctx,
+		struct dc_cursor_attributes *attributes);
 void dcn60_update_cursor_offload_pipe(struct dmub_srv *dmub, uint32_t stream_idx,
 	uint8_t pipe_idx, const struct dpp *dpp, const struct hubp *hubp);
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
index 649c8ea5150c..4ab17fa0ad2e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c
@@ -130,6 +130,7 @@ static const struct hw_sequencer_funcs dcn60_funcs = {
 
 static const struct hwseq_private_funcs dcn60_private_funcs = {
 	.build_cursor_pos_update_params = dcn401_build_cursor_pos_update_params,
+	.prepare_cursor_attributes = dcn60_prepare_cursor_attributes,
 	.init_pipes = dcn10_init_pipes,
 	.plane_atomic_disconnect = dcn10_plane_atomic_disconnect,
 	.plane_atomic_disconnect_sequence = dcn401_plane_atomic_disconnect_sequence,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
index 47913b0dcbd3..a74c005c9a72 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h
@@ -1281,19 +1281,29 @@ struct send_cursor_info_to_dmu_params {
 	uint8_t panel_inst;
 };
 
-struct set_cursor_attribute_params {
-	struct dc *dc;
-	struct pipe_ctx *pipe_ctx;
-};
-
 struct hubp_set_cursor_attributes_params {
 	struct hubp *hubp;
-	const struct dc_cursor_attributes *attributes;
+	struct dc_cursor_attributes attributes;
 };
 
 struct dpp_set_cursor_attributes_params {
 	struct dpp *dpp;
-	struct dc_cursor_attributes *attributes;
+	struct dc_cursor_attributes attributes;
+};
+
+struct mi_set_cursor_attributes_params {
+	struct mem_input *mi;
+	struct dc_cursor_attributes attributes;
+};
+
+struct ipp_set_cursor_attributes_params {
+	struct input_pixel_processor *ipp;
+	struct dc_cursor_attributes attributes;
+};
+
+struct xfm_set_cursor_attributes_params {
+	struct transform *xfm;
+	struct dc_cursor_attributes attributes;
 };
 
 struct set_cursor_position_params {
@@ -1642,9 +1652,11 @@ union block_sequence_params {
 	struct dmub_hw_lock_mgr_cmd_params dmub_hw_lock_mgr_cmd_params;
 	struct setup_periodic_interrupt_params setup_periodic_interrupt_params;
 	struct send_cursor_info_to_dmu_params send_cursor_info_to_dmu_params;
-	struct set_cursor_attribute_params set_cursor_attribute_params;
 	struct hubp_set_cursor_attributes_params hubp_set_cursor_attributes_params;
 	struct dpp_set_cursor_attributes_params dpp_set_cursor_attributes_params;
+	struct mi_set_cursor_attributes_params mi_set_cursor_attributes_params;
+	struct ipp_set_cursor_attributes_params ipp_set_cursor_attributes_params;
+	struct xfm_set_cursor_attributes_params xfm_set_cursor_attributes_params;
 	struct set_cursor_position_params set_cursor_position_params;
 	struct set_cursor_sdr_white_level_params set_cursor_sdr_white_level_params;
 	struct program_output_csc_params program_output_csc_params;
@@ -1890,7 +1902,6 @@ enum block_sequence_func {
 	HWSS_COMMIT_CURSOR_OFFLOAD_UPDATE,
 	HWSS_UPDATE_CURSOR_OFFLOAD_PIPE,
 	DC_SEND_CURSOR_INFO_TO_DMU,
-	SET_CURSOR_ATTRIBUTE,
 	HUBP_SET_CURSOR_ATTRIBUTES,
 	DPP_SET_CURSOR_ATTRIBUTES,
 	SET_CURSOR_POSITION,
@@ -2026,6 +2037,9 @@ enum block_sequence_func {
 	TG_WAIT_FOR_RESET_TRIGGER,
 	TG_DISABLE_RESET_TRIGGER,
 	OPP_PROGRAM_DPG_DIMENSIONS,
+	MI_SET_CURSOR_ATTRIBUTES,
+	IPP_SET_CURSOR_ATTRIBUTES,
+	XFM_SET_CURSOR_ATTRIBUTES,
 	/* This must be the last value in this enum, add new ones above */
 	HWSS_BLOCK_SEQUENCE_FUNC_COUNT
 };
@@ -2786,12 +2800,16 @@ void hwss_hubp_mem_program_viewport(union block_sequence_params *params);
 
 void hwss_send_cursor_info_to_dmu(union block_sequence_params *params);
 
-void hwss_set_cursor_attribute(union block_sequence_params *params);
-
 void hwss_hubp_set_cursor_attributes(union block_sequence_params *params);
 
 void hwss_dpp_set_cursor_attributes(union block_sequence_params *params);
 
+void hwss_mi_set_cursor_attributes(union block_sequence_params *params);
+
+void hwss_ipp_set_cursor_attributes(union block_sequence_params *params);
+
+void hwss_xfm_set_cursor_attributes(union block_sequence_params *params);
+
 void hwss_set_cursor_position(union block_sequence_params *params);
 
 void hwss_program_cursor_position(struct dc *dc, struct pipe_ctx *pipe_ctx);
@@ -3310,17 +3328,29 @@ void hwss_add_abort_cursor_offload_update(struct block_sequence_state *seq_state
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx);
 
-void hwss_add_set_cursor_attribute(struct block_sequence_state *seq_state,
+void hwss_add_cursor_attributes(struct block_sequence_state *seq_state,
 		struct dc *dc,
 		struct pipe_ctx *pipe_ctx);
 
 void hwss_add_hubp_set_cursor_attributes(struct block_sequence_state *seq_state,
 		struct hubp *hubp,
-		const struct dc_cursor_attributes *attributes);
+		struct dc_cursor_attributes attributes);
 
 void hwss_add_dpp_set_cursor_attributes(struct block_sequence_state *seq_state,
 		struct dpp *dpp,
-		struct dc_cursor_attributes *attributes);
+		struct dc_cursor_attributes attributes);
+
+void hwss_add_mi_set_cursor_attributes(struct block_sequence_state *seq_state,
+		struct mem_input *mi,
+		struct dc_cursor_attributes attributes);
+
+void hwss_add_ipp_set_cursor_attributes(struct block_sequence_state *seq_state,
+		struct input_pixel_processor *ipp,
+		struct dc_cursor_attributes attributes);
+
+void hwss_add_xfm_set_cursor_attributes(struct block_sequence_state *seq_state,
+		struct transform *xfm,
+		struct dc_cursor_attributes attributes);
 
 void hwss_add_set_cursor_position(struct block_sequence_state *seq_state,
 		struct dc *dc,
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h
index af29d36ae0cc..491483be83f2 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h
+++ b/drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer_private.h
@@ -244,6 +244,8 @@ struct hwseq_private_funcs {
 	void (*build_cursor_pos_update_params)(const struct pipe_ctx *pipe_ctx,
 		struct dc_cursor_position *pos,
 		struct dc_cursor_mi_param *param);
+	void (*prepare_cursor_attributes)(const struct pipe_ctx *pipe_ctx,
+		struct dc_cursor_attributes *attributes);
 };
 
 struct dce_hwseq {
-- 
2.53.0

