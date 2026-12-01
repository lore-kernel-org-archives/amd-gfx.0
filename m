Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE28606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QkFCho9/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1A3710FCF8;
	Tue,  1 Dec 2026 20:27:17 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012063.outbound.protection.outlook.com [52.101.48.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B787510FCE0
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y4F7y2trh0h++1THYwNxYNbm6g5tM7qJemlz+7M7gfEBpTf634opoMHlNDxdsdFoqksWq0EWk7GXF9cewXMFo9BWSdUrvJlk1uEM3GYDPBpT2ppcqC8totFFXrRUTjdbZ8UoihecF+ztgycAd0a2o8WFSIGy5ySctlfOxGHDXtEpdtiaoqJKzi32cupilBfYAFPckWwEQfSfdiargoZ+Yp/TUbEPPN60jKZniiBUiwswK7sRyyLkqVLNNwfHRsxU60KecNnHvO34ILGTMCtRRREdI3JZlqK79Hno74gFr/+BZTOjsDyxzIfTkuDqx8h32yvzFV2bt9YeJtQysT6imw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VA4VmihssbpwivU1L56kWuyjdFedqf7MZ96z/X0NvtU=;
 b=PA0k5ZdSVE4YfheQQhtga94Dwk3BXjtorm7m2LUDGPhaqQbvXqoSEoqkkulIcXDVWJbg0LpeZRUs3LDpjuyj/M8ykn+zpoi5I8meiTtrJFm6iIq7IFHw7oSgEn/K5rNuc2nSxvZtgtWoRlFa50Ue1afQz2MfEUF81gYVViDmy0frHyTHb4qp4rtfjJcyQ8dN5iQpC80m+gPIobRRalIHDOj3Ytd1WY8Yf3OKPxWLWmnhgtFpjY0RexO6FbScmXzEJuonmKQ2dbEbOPCT7KhL8770Sy/Z0hbOHBIfsTmtYajOjd5oYV2AiNAUOI6qXrtq3tRb75CmRdNxanhyxt3ioA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VA4VmihssbpwivU1L56kWuyjdFedqf7MZ96z/X0NvtU=;
 b=QkFCho9/5BkZKNlT1tczlcbc2vUmU+UrFzGQxIrDRShKzyIX5Ife7C9j0ob4YZ3cPJuCM84DhS6h+1YaA0Xrw0MfsI/hy+g2Kn/9ue8GZoLYO+JvbvUGNMGQLexM5g281Qem9syh+CBSv+2NbS58J0yV23xjkqJIqTpqphL9TeI=
Received: from CH2PR08CA0025.namprd08.prod.outlook.com (2603:10b6:610:5a::35)
 by DM6PR12MB4371.namprd12.prod.outlook.com (2603:10b6:5:2a3::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:27:05 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::4c) by CH2PR08CA0025.outlook.office365.com
 (2603:10b6:610:5a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.13 via Frontend Transport; Tue, 1
 Dec 2026 20:27:05 +0000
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
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 20:27:05 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:38 -0600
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
Subject: [PATCH v2 25/30] drm/amd/display: Program YCbCr output in DC2
Date: Tue, 1 Dec 2026 15:22:59 -0500
Message-ID: <20261201202451.463794-27-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|DM6PR12MB4371:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ebcf4c7-b0ee-49af-4dc7-08df4fe97753
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|261009223027099003|3023799007|261021121427099003|261021123027099003|261102123227099003|261026121527099003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: uh1o0Oq5n3b+U6n7JT3wd+slghd13qTo8X3aZqoLAFGAUK0Wqe3zRfoBpY+L8EcX4sfUaCEv0EbmSyGjia2wNbOxuvXRqD34OIqUweoE2EWG4vOFM/qDiqe5bmF6Efn/r5eA+lYohQPU5gsnQ1PJGyQqlE22v8sjQIi8SO/ojg2VobS1Cy1jvV4OYMHiixivgkDsQbFOgr9k3f1WVMELhe4diebtiDFIcKjYDdWVLZPBLs2NpECnKcSv0N7YyuT+yK4Cx3AkZ0Nj4SNlAJnDAtW7RylcxoqL3zorFXxBCSm5JWVYcMr1Cw7vxMhbkMLs69nwfkaXHrM5+q4LWjFJ2ThCIGvhWfhBiJLbQkmhGYjRrfWNzMGvtNiAEtqL1ZSddrq8FppYJqDq5snQv04TZsbTItDcVBO+YDRUYUGl1HYfIKHunmqN4+pbpE3GFfVmtsubqirJAJnJ4Q/YES6L1OwSWfao0AfsLgVn8VIgixTONZdsA7ahH+GZHKJT2xZmuYlZlseFshtATl+4OKx59q73DWgCRaFMwSowuDy3EHYlU5L954cClrjcZ+qfsmimg1xEetS2cxCaRPLWk1pcaw+xRoo5ofNcXVBBFCTHzpnL+oJByDSA7ePgzs7Tg1xU5lzsZG2eTCqCNPhoX1wkGgPNPR5mvXjW9h5JQog7IzPpc6fhwpxVTXVhBtJ8L9yJCS15QCH94T+jlQTbmIoKxw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(261009223027099003)(3023799007)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GxRR/oNJTRnRp8+3UFTCD2J/hIYicu6Wue2C0rU+GE3so+gkCy/zWXlyD0zV2ZDeNT1eY/TD0hsE9TQpNnONea1fNnBYutuhcbENvJlZ2OV5VN1+WZJM9PI2YulJyhIPy+2Fd0AYpMFx/zo/HfOSn0kL16Za1Udre2VVCgMfc4milwgYJH6lrUqEpjHzV0vbVwqyQnaZFLnqjerjQnfdXw3H+cXsDgjXXr2CyWDtrvN5/gACKlvcR8UXzdPmOrkjp3AMl9avE3qGesZSUudB2ya4mRzyFiEIOYgp10minjV5rwFu9Gq+1kB7js6YI3Zk9WWtDoEc3rxtV1bjgJQxPwcjDWCNk4EiDgVBKvBVfKxVNSHmh6m/lj+A8lb9UfZThoUJ1kIiW/CiwF6Tn9b4cM4wIMw0ZeNPHOPGKnZ5bm7Lf+aWD9wpBipJnn/pG9gB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:27:05.7015 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ebcf4c7-b0ee-49af-4dc7-08df4fe97753
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4371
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
The DC2 commit on dcn401 rejects every stream that is not RGB in sRGB.
A YCbCr display falls back to the error path.

[How]
Remove the RGB sRGB stream check. Two steps had fixed RGB sRGB values.
Make them follow the stream, as DC1 does:

- The DPG blank takes the black of the output color space from
  color_space_to_black_color, as dcn20_blank_pixel_data does.
- Every pixel rate divider step takes its divider from the timing.
  The divider is 2 for 4:2:0 and 4 for other encodings. This is the
  value that dcn401_enable_stream_timing sets for the virtual signal.
  dccg401_set_pixel_rate_div accepts only 2 and 4. Thus the divide by
  one from dcn401_enable_stream does not change the register.
  Remove the step meta that held a fixed divider.
- The builder calculates the divider itself. The build includes the
  dcn401 hwseq only with DC_FP, and it includes the builder without
  DC_FP.

The FMT, the dynamic expansion, the left edge extra pixel and the
output CSC already follow the stream, as in DC1.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../bls_builder/bls_builder_private_types.h   |  3 --
 .../bls_builder/dcn401_non_seamless_builder.c |  7 ++--
 .../dc/bls_builder/dcn401_seamless_builder.c  | 33 ++++++++++---------
 3 files changed, 20 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
index 4973ffe65115..e410cb35d0e8 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
@@ -115,9 +115,6 @@ struct dcn401_commit_step_meta {
 		struct {
 			enum streamclk_source src;
 		} dccg_set_dtbclk_p_src;
-		struct {
-			enum pixel_rate_div k1;
-		} dccg_set_pixel_rate_div;
 		struct {
 			bool connect;
 		} link_enc_connect_dig_be_to_fe;
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
index 8400c3ad6e81..6eeec90d4298 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
@@ -282,8 +282,7 @@ static const struct dcn401_commit_step stream_timing[] = {
 
 	{ .func = OPP_PROGRAM_FMT },
 	{ .func = OPP_SET_DYN_EXPANSION },
-	{ .func = DCCG_SET_PIXEL_RATE_DIV,
-	  .meta.dccg_set_pixel_rate_div.k1 = PIXEL_RATE_DIV_BY_4 },
+	{ .func = DCCG_SET_PIXEL_RATE_DIV },
 	{ .func = OPTC_SET_ODM_COMBINE },
 	{ .func = DCCG_SET_DTBCLK_P_SRC,
 	  .meta.dccg_set_dtbclk_p_src.src = DPREFCLK },
@@ -330,9 +329,7 @@ static const struct dcn401_commit_step optc_dsc[] = {
 static const struct dcn401_commit_step output[] = {
 	{ .func = DIO_LINK_ENC_ENABLE_DP_OUTPUT },
 	{ .func = DCCG_ENABLE_SYMCLK_SE },
-	/* dcn401_enable_stream divides by one unless the signal is HDMI or DVI. */
-	{ .func = DCCG_SET_PIXEL_RATE_DIV,
-	  .meta.dccg_set_pixel_rate_div.k1 = PIXEL_RATE_DIV_BY_1 },
+	{ .func = DCCG_SET_PIXEL_RATE_DIV },
 	{ .func = DIO_LINK_ENC_CONNECT_DIG_BE_TO_FE,
 	  .meta.link_enc_connect_dig_be_to_fe.connect = true },
 	{ .func = TG_SET_EARLY_CONTROL },
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
index 402217cec1b5..401062ec3a0c 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
@@ -204,17 +204,6 @@ static bool check_no_stereo(const struct dc *dc,
 			TIMING_3D_FORMAT_NONE;
 }
 
-/* The DPG black and the pixel rate divider are fixed for RGB. */
-static bool check_rgb_srgb(const struct dc *dc,
-		const struct dc_state *state, unsigned int i)
-{
-	const struct dc_stream_state *stream = state->streams[i];
-
-	(void)dc;
-	return stream->timing.pixel_encoding == PIXEL_ENCODING_RGB &&
-			stream->output_color_space == COLOR_SPACE_SRGB;
-}
-
 static bool check_no_drr(const struct dc *dc,
 		const struct dc_state *state, unsigned int i)
 {
@@ -462,7 +451,6 @@ static enum bls_builder_result dcn401_check_one_stream(const struct dc *dc,
 	CHECK_STREAM_CONDITION(no_stereo, "timing is stereo");
 	CHECK_STREAM_CONDITION(dsc_pixel_clock,
 			"dsc pixel clock is 48 MHz or less");
-	CHECK_STREAM_CONDITION(rgb_srgb, "stream is not RGB sRGB");
 	CHECK_STREAM_CONDITION(no_drr, "DRR is set");
 	CHECK_STREAM_CONDITION(no_boot_dpms_writeback,
 			"seamless boot, dpms, or writeback is set");
@@ -1870,8 +1858,8 @@ static uint32_t dcn401_early_cntl(const struct pipe_ctx *pipe)
 }
 
 /*
- * dcn20_blank_pixel_data: sRGB black over the ODM slice of this OPP head,
- * or the video on unblank.
+ * dcn20_blank_pixel_data: the black of the output color space over the ODM
+ * slice of this OPP head, or the video on unblank.
  */
 static void dcn401_opp_blank_params(const struct dc *dc,
 		struct pipe_ctx *pipe, bool unblank,
@@ -1885,6 +1873,8 @@ static void dcn401_opp_blank_params(const struct dc *dc,
 			CONTROLLER_DP_TEST_PATTERN_SOLID_COLOR;
 	p->color_space = CONTROLLER_DP_COLOR_SPACE_UDEFINED;
 	p->color_depth = timing->display_color_depth;
+	color_space_to_black_color(dc, pipe->stream->output_color_space,
+			&p->solid_color);
 	p->use_solid_color = true;
 	p->width = slice.width;
 	p->height = slice.height;
@@ -2074,6 +2064,19 @@ static enum dc_cm_lut_size dcn401_lut_mode_size(
 			CM_LUT_SIZE_999 : CM_LUT_SIZE_171717;
 }
 
+/*
+ * The divider dcn401_enable_stream_timing sets for the virtual signal. The
+ * divide by one dcn401_enable_stream passes later is a no-op, because
+ * dccg401_set_pixel_rate_div accepts only 2 and 4. The hwseq is built only
+ * with DC_FP; the builder is built without it.
+ */
+static enum pixel_rate_div dcn401_pixel_rate_div(
+		const struct pipe_ctx *pipe)
+{
+	return pipe->stream->timing.pixel_encoding == PIXEL_ENCODING_YCBCR420 ?
+			PIXEL_RATE_DIV_BY_2 : PIXEL_RATE_DIV_BY_4;
+}
+
 /* Writes one entry; build sized every sequence before adding to it. */
 static void dcn401_add_step(struct block_sequence_state *sequence,
 		const struct dcn401_commit_step_args *args,
@@ -2365,7 +2368,7 @@ static void dcn401_add_step(struct block_sequence_state *sequence,
 		p->dccg_set_pixel_rate_div_params.otg_inst =
 				pipe->stream_res.tg->inst;
 		p->dccg_set_pixel_rate_div_params.k1 =
-				m->dccg_set_pixel_rate_div.k1;
+				dcn401_pixel_rate_div(pipe);
 		p->dccg_set_pixel_rate_div_params.k2 = PIXEL_RATE_DIV_NA;
 		break;
 	case CLK_SRC_PROGRAM_PIX_CLK:
-- 
2.56.1

