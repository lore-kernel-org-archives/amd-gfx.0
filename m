Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3495606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=R8uNcUUI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4812D10FC37;
	Tue,  1 Dec 2026 19:03:54 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012051.outbound.protection.outlook.com
 [40.107.200.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF25310FC2A
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wm+Uv/izswp5CkNNYN0iRThQx4VEPvFh1VBho3ErCXngL494/MkMKN20JFlDFUSXKX3qVEzQC/iacC7TLaYd29mzgoVSzpoKY7u9bMU+p7NhTHyhb7P9HjvvnaOA5A91ki7jYgVpgPCrFGnWQuLGHRySZK0yZzQNF8+zlTxIStwU4DBy2IXVVzYKe1Hd9wQaCHbb0J1h8e4mORAL5F+04Wws0CJWfKzxY0tTmyeivWWCTJ2oaXWIo2I8CCDmJ6Vs+SDtcO8ASVTDYa2H3bXk+unZDZMCWZb/Bl6/bcZ5/knhbk4ZEJflSCBbKTNuOaC+KezxHW/z4CLmM52cGRhiHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VA4VmihssbpwivU1L56kWuyjdFedqf7MZ96z/X0NvtU=;
 b=RZFNGMw+P/vzkkymaiGElXaKezcWh8LeM7NbH7xMQQlfYJWE2hhEtG/0osWvkYNqf7q3NbJrzJ2u/+FLNgrJw2G5fJJWvcSUjqnplG0o+ArdcSYXHpH0EHu+Fb3KPKL9hnbaYnCT2yF5tJ+/6o16ShxxuRfWiONaixW0bo4f9XWaEQGmSNvtQfHwp7dfdPjxUEWhhl9lk4+82DRcQNlKgSPxrbLa3c/Avc2Sm+AwYsXa7BhHGAD16IgWt2jnLu7dUjkcLyqP7E4yh7V1nGHjBlQ72FVB9JTHRv462xoii5sGLHygQRFy5CqJ6WWqGVRL09nCy0aFnjo/8duIpuiliw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VA4VmihssbpwivU1L56kWuyjdFedqf7MZ96z/X0NvtU=;
 b=R8uNcUUIWc/LblNB96tj752wyNtMzHHoWFoFqPlVXmbkga08BiyUAJVJBkZnUmPn+fQbpe2cH7/KeIbTKNGGSB2YAunnld5qjJLGaOmNko5AI8KKscbY611fa6FzTKvkzVd8IP4KTYGy2uW77ogiKuAviQWDd3RNhVoBZf/X8Fk=
Received: from DM2PR03CA0027.namprd03.prod.outlook.com (2603:10b6:5:385::13)
 by SJ1PR12MB6073.namprd12.prod.outlook.com (2603:10b6:a03:488::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 19:03:41 +0000
Received: from DM3PEPF000265B4.namprd02.prod.outlook.com
 (2603:10b6:5:385:cafe::27) by DM2PR03CA0027.outlook.office365.com
 (2603:10b6:5:385::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 19:03:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B4.mail.protection.outlook.com (10.167.23.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:40 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:26 -0600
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
Subject: [PATCH 25/30] drm/amd/display: Program YCbCr output in DC2
Date: Tue, 1 Dec 2026 13:58:01 -0500
Message-ID: <20261201190245.360906-26-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B4:EE_|SJ1PR12MB6073:EE_
X-MS-Office365-Filtering-Correlation-Id: bf5141a0-9ebb-4d0c-48ec-08df4fddcfd5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: qqIwD/BesjlVpgSh9VWxpXvTk97juyoce3QQovTIktOiK0m7w8RgYT1Z35AquLuurylV6xkkhlnARPvGOzgKo1xeD53FDz7bdQnPb6wRXPsA2b56/ygQCfOltLtpG4MA0p0i/mio2r/Eh0D7Z/+86MJxK2jHeiifYcOhqVfSceGWa3QSpPMkLxFBpbRxH98ElKmh1TPgpVqLMMBSeEQVvF7i7f5zU7KPS5IFOhKwX+PvZWFfNfxQNJykwzMmj6qQRB4Nn2+AHmcg2Eeg4xzz3WV16Bs+/A2FNLe72iZftz45SjHGP8gJNVGFTOEag6xbQcha1bhcDVTA0Xc4xmWrHnLW9StNUyfpiik6X6TwMMGAO9+Hc2UGfDgfa81Ba47b7nBa+CHeSttUCn3R9T0yGgiBFns/8U8NjJXYkiAI/pGjjVsxWdDRnhOCXlZX2AZKOB00l7U+/E/H7gyXzb4qXSCew6voLpNDe4vRQLL3MAC4NzA1Eq/j29804nq/9IOJWQKQ3VcqA3nSuztcMmqYrImKm6mh/MMp5wHj6qvG3mVBI145Pg61D2rZtzBnZRGxTI9kiWr61O3SX+pqcvmBtFRFUAZ8zpZQongMDWJFf3YUgSe+vBRbfoftYSm1GHbZMc0/4yQsjYgnpRauRakfHyDr/tlz6c8sw3JUdVdOGBL2D0qKUzCqPdNkjmvulMT9TfGqwZ1o3H/j6RBKiDIwHw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: q5mOKiWOLGFBfcuroORhhbkyRpeF9Z52HPXbtgKpiyBRyWBETmkJoSdT3duJEm74jJqLY492QterD9DyC5XIsj0zJwFKHL99ip1SQtNBtkeM8eOgmlRFAUpEynB/3n7RZ325XQDEo8hehj6SnSZuqQOLQaqvfE0frM1kvPqURm7ICoRUwn0ieg+g70p9wcMOS9PwetJPbVZHDqK5ogt67MOef67Spk11skRiyGG5rEC68t5RqXRkKLSySFDJTwPhiqys0e6zK472yqT9wFLdF51eTUwLcmi9Nl7yj1sRs7lSpdqS+K+LIJn/bqi6i7T69DJ3dlLZ01vf8G0F56fmHwdMDTLiBqbEJWeBowpKp8wlVZqO3npadU5wfF3AgD5A/k5wBgQVpBf86EmKxnA6DUF65qpU062DAulPq+rmpD4urNbni/+mlW4rAfjTVl+G
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:40.2317 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf5141a0-9ebb-4d0c-48ec-08df4fddcfd5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B4.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6073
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

