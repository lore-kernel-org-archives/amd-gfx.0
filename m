Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB1E606A332
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iy44k2ms
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A198910FC29;
	Tue,  1 Dec 2026 19:03:48 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011047.outbound.protection.outlook.com [40.107.208.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 663FB10FC25
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v4zXQsM0LLebeq/vDKSlomTrW/gYL8oHS3YHLMvW8KwdxsfcUzO29slemrGzf4Rv8XP3rDSDM2f2xhvw6hfgNyjz9tkVRAG7gENk9FfXj+UudSIjVc0IXg4I0geI6Igf+DhGIIGzTRofeniGWy3nf9rZzheNY4KnOLtzJKMyyBU76+wXQSa08jPinmnuOfc9fTf999Gx/Tc4kwI+8iIR8YNPrOhiLhPT6O8iR567c3Vy0s6I6Ba4ZbduAhznGpk6q2K7zjkc66MarMsbdP/ozV2Z7MHwgwMq7z8nFsna3oN88wxVQQI9rxg7K9rR2JvWZRmsN0NJbdblFXj0fN9RPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8RXN9v8tB6meQc6eEB/44pN9TK9eaBSv+zfXAQRHb0s=;
 b=OGO79Nuegz7MR8DrWSWChjDpNRM1I6FRNa8jRF63cWDmINJXrD6h/TmpLPb6PeES1LXZhYwGv8z8HaZZgRGxdUf6dTCGuQVyuhv5oVp8RvYFrwpvI25l3qUMvfUP4/MrSuayWcKz+edYxIAUHkqsbYtm2BLltgdWaAusD47JB10IJtSeJdYjWdco2g9FUKjFC2rjCHRcsGOnkMPnXh6AroCS80Pns9prfhzZi3mLCLwGeKFMEmsaqrthaMw8XHoKt0Sy1OLGa81gFhhHw6AOXSshOKmr3Ni9+LzBZZlW+cUexuvyubpT8Lg/pfg1P+Sdo+F5fkYlwf/7cfL+Z6KaIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8RXN9v8tB6meQc6eEB/44pN9TK9eaBSv+zfXAQRHb0s=;
 b=iy44k2ms0XB7y7Yqhk69WiPFfaK4XakToG4BHeYBOyDi/lz4zDodj42UIeCzW6qVISVSmFPNF3C6qcI665WPFTsArMiojsJ+R7exR3/k3Au773jp+bNgFaC9Zvx1nx9986dWQ2D1wKJ4ykDxSfRYPs0dGWRN5YPMAWmq8WdIOXY=
Received: from DS1PR02CA0002.namprd02.prod.outlook.com (2603:10b6:8:452::16)
 by IA0PR12MB8974.namprd12.prod.outlook.com (2603:10b6:208:488::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 19:03:21 +0000
Received: from DM3PEPF000265B0.namprd02.prod.outlook.com
 (2603:10b6:8:452:cafe::9f) by DS1PR02CA0002.outlook.office365.com
 (2603:10b6:8:452::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B0.mail.protection.outlook.com (10.167.23.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:20 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:18 -0600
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
Subject: [PATCH 14/30] drm/amd/display: Program DSC on one stream in DC2
Date: Tue, 1 Dec 2026 13:57:50 -0500
Message-ID: <20261201190245.360906-15-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B0:EE_|IA0PR12MB8974:EE_
X-MS-Office365-Filtering-Correlation-Id: 094704db-d444-4a6c-27e7-08df4fddc3cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261028144727099003|261009221227099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: PdrkXpOzOAN23B7WyXCt53G9t63h1e8LVjhNQNdUVTBLTCzxB/Yue8jcR+W2dlMr/wj4P+QWl+g5hECvGWF4LKNy9lP/zDj2HkjoMBhR6z4R42F9abSy4v7UUY0x0b8dzD79LpmG+NIR3zazN2F47r/5ejOdGlRi6piOyOcEewsQ623Vom4X6TfULtGt7BEBMEAarQK1bm41yV1MxI6+TqnF4VP7j9qM+z3G7r1Vi7K5fc0irthu4oBH9ICHWIer5CkLG34BcMKnAmRL3rw6X0dPfLj3opbeOnnewJUEOefUL1SIN2yNzj2isLG8XBVsAJyF+xSZKsNvaFm5HXuJxhJyZzDJ4b0s12+2O+n9vQ03P5k1CgE/L+kslytmshI5VooKrHEPVX2ahwzUKpG8pbXVExErPi/vV1AZALaSaM7B6YFJqOH+zNpCetijlNEWImFUIzTwS2psm9wGXwTO4pwmQ5gxx4Yto2W1jbdgO19c2YbJllYkr/iFwrcEt3+YAu3rIhcG65tXOAA1YpGDjdBglQ08QF9KAD69U/N0zY0R4ufLftz04Mps8Lmnj7SrXMv/Q+9yeAgEpM2G9xqZW7biiiea5Ho5tdPY5z2KRrxvIuygoakMeeLWclsehfV9bXRBTPX4ScYAz89Ux+hD7HUyya7UhZTARExVpWiFSXRbxuAu65vTfzgsjVCNTYhs
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261028144727099003)(261009221227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pJO0rbTeiuuhKWnSYBKl1TVSADpPYbcIiVhjxGY2SzNMv7ghZWp8DrGZFdytNsnprqwaH+8nap4ANSbhOqcAaUdR7O7c/zsa5iTn/dkhdTMpkdI9g2Fn2gO5Sm+6qP3gwNobh5cupW1+i5Osp9SVd67m3Z6ZWlPe7GQxidYuQJeERbG7ZsyaCjUR+rdMOWxB8fxJQFE3wEZA1pLt7t3zx1TsfijIevl6Wa6aGQBUlsLr7mpsiyd4MQ6Yj85ViRfjfZzlFL7Wv9FnjS2E14CfRyI5Xd7FezwnXSjq3OTfzvdKrkdQnRtW0q8S8HqpIZfhpHnqs/rOqyEwXuwZ9z6JAy8X43UndHwrkFnjOhACOv3oBJLIqN7m5eK7aIsz7+VmKJLubE6yWpuk+VXM9FJbnnScF2CA5IQ9fO/81mn6J4zEmQzzhbe8QnGCUFBsilxj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:20.0414 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 094704db-d444-4a6c-27e7-08df4fddc3cc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8974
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
The DC2 commit on dcn401 rejects every stream with DSC. A DSC display
falls back to the error path.

[How]
Accept a stream with DSC when each OPP head has a DSC and the pixel
clock is above 48 MHz. At 48 MHz or less, DC1 keeps DSCCLK on the
reference clock, and the commit does not emit that path. A stream
without DSC must have no DSC on its OPP heads. Split the timing flag
check into one check for interlace and one check for stereo.

The commit programs DSC as link_set_dsc_on_stream does, after the OTG
output mux and before the link enable. For each OPP head it sets the
DSCCLK DTO, the DSC config and the DSC enable. Then it sets the OPTC
DSC config on the OTG master. The front end programs DSC again after
the OPP format, as dcn32_update_dsc_on_stream does from
dcn401_update_odm. The stream off disables the OPTC DSC config after
the link disable. Then, for each OPP head, it disconnects and
disables the DSC and sets DSCCLK to the reference clock.

The update programs DSC again when it adds a plane, with the same
skip conditions as the OPP ODM steps. A new no_dsc skip condition
removes the DSC steps from a pipe without DSC. The update rejects an
ODM change on a kept DSC stream, because it does not disable the DSC
of a dropped slice.

The builder prepares the DSC config with
hwss_prepare_dsc_config_for_pipe. It does not emit the DSC read
state. The DC2 Executor gets the cases for the seven DSC funcs.

Cc: Jun Lei <jun.lei@amd.com>
Signed-off-by: Tony Cheng <tony.cheng@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../bls_builder/bls_builder_private_types.h   |   4 +
 .../bls_builder/dcn401_non_seamless_builder.c |  56 +++++
 .../dc/bls_builder/dcn401_seamless_builder.c  | 203 ++++++++++++++----
 .../display/dc/bls_executor/bls_executor.c    |  74 +++++++
 4 files changed, 299 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
index 2fdac8415f31..4973ffe65115 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/bls_builder_private_types.h
@@ -121,6 +121,9 @@ struct dcn401_commit_step_meta {
 		struct {
 			bool connect;
 		} link_enc_connect_dig_be_to_fe;
+		struct {
+			bool enable;
+		} tg_set_dsc_config;
 		struct {
 			bool enable;
 		} dc_ip_request_cntl;
@@ -136,6 +139,7 @@ struct dcn401_commit_step_meta {
 		bool no_manual_trigger;
 		/* The OPP MPC tree has no plane yet. */
 		bool opp_tree_empty;
+		bool no_dsc;
 		struct dcn401_pipe_deltas pipe_deltas;
 		/*
 		 * Skip only when each delta named in pipe_deltas is true. Clear,
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
index 2ce37c3aa982..9bf814f70423 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_non_seamless_builder.c
@@ -241,7 +241,19 @@ static const struct dcn401_commit_step stream_off[] = {
 	  .meta.link_enc_connect_dig_be_to_fe.connect = false },
 	{ .func = DCCG_DISABLE_SYMCLK_SE },
 	{ .func = DIO_LINK_ENC_DISABLE_OUTPUT },
+};
+
+static const struct dcn401_commit_step optc_dsc_off[] = {
+	{ .func = TG_SET_DSC_CONFIG, .meta.skip_if.no_dsc = true },
+};
+
+static const struct dcn401_commit_step dsc_off[] = {
+	{ .func = DSC_DISCONNECT, .meta.skip_if.no_dsc = true },
+	{ .func = DSC_DISABLE, .meta.skip_if.no_dsc = true },
+	{ .func = DCCG_SET_REF_DSCCLK, .meta.skip_if.no_dsc = true },
+};
 
+static const struct dcn401_commit_step otg_off[] = {
 	{ .func = TG_DISABLE_CRTC },
 	{ .func = TG_ENABLE_OPTC_CLOCK,
 	  .meta.tg_enable_optc_clock.enable = false },
@@ -302,6 +314,20 @@ static const struct dcn401_commit_step crtc[] = {
 	{ .func = TG_SET_STATIC_SCREEN_CONTROL },
 
 	{ .func = TG_SET_OUT_MUX },
+};
+
+static const struct dcn401_commit_step dsc[] = {
+	{ .func = DCCG_SET_DTO_DSCCLK, .meta.skip_if.no_dsc = true },
+	{ .func = DSC_SET_CONFIG, .meta.skip_if.no_dsc = true },
+	{ .func = DSC_ENABLE, .meta.skip_if.no_dsc = true },
+};
+
+static const struct dcn401_commit_step optc_dsc[] = {
+	{ .func = TG_SET_DSC_CONFIG, .meta.tg_set_dsc_config.enable = true,
+	  .meta.skip_if.no_dsc = true },
+};
+
+static const struct dcn401_commit_step output[] = {
 	{ .func = DIO_LINK_ENC_ENABLE_DP_OUTPUT },
 	{ .func = DCCG_ENABLE_SYMCLK_SE },
 	/* dcn401_enable_stream divides by one unless the signal is HDMI or DVI. */
@@ -373,6 +399,9 @@ static_assert(ARRAY_SIZE(prepare_bandwidth) +
 		ARRAY_SIZE(unlock) +
 		DCN401_MAX_DPP_PIPES * ARRAY_SIZE(dcn401_power_down) +
 		ARRAY_SIZE(stream_off) +
+		ARRAY_SIZE(optc_dsc_off) +
+		DCN401_MAX_OPP_HEADS * ARRAY_SIZE(dsc_off) +
+		ARRAY_SIZE(otg_off) +
 		ARRAY_SIZE(postamble) <=
 		DC2_BLS_MAX_STEPS,
 		"dcn401 commit stream-off head exceeds DC2_BLS_MAX_STEPS");
@@ -380,11 +409,14 @@ static_assert(ARRAY_SIZE(prepare_bandwidth) +
 		ARRAY_SIZE(stream_timing) +
 		ARRAY_SIZE(opp_clock) +
 		ARRAY_SIZE(crtc) +
+		2 * ARRAY_SIZE(optc_dsc) +
+		ARRAY_SIZE(output) +
 		ARRAY_SIZE(front_end_lock) +
 		ARRAY_SIZE(front_end) +
 		DCN401_MAX_OPP_HEADS * (
 		ARRAY_SIZE(odm) +
 		2 * ARRAY_SIZE(blank) +
+		2 * ARRAY_SIZE(dsc) +
 		ARRAY_SIZE(front_end_odm)) +
 		ARRAY_SIZE(postamble) <=
 		DC2_BLS_MAX_STEPS,
@@ -412,6 +444,15 @@ static const struct dcn401_sub_sequence bls_head[] = {
 	{ .flags = DCN401_CURRENT_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
 	  .steps = stream_off,
 	  .count = ARRAY_SIZE(stream_off) },
+	{ .flags = DCN401_CURRENT_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = optc_dsc_off,
+	  .count = ARRAY_SIZE(optc_dsc_off) },
+	{ .flags = DCN401_CURRENT_STATE | DCN401_PER_STREAM_PER_OPP_HEAD,
+	  .steps = dsc_off,
+	  .count = ARRAY_SIZE(dsc_off) },
+	{ .flags = DCN401_CURRENT_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = otg_off,
+	  .count = ARRAY_SIZE(otg_off) },
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
 	  .steps = stream_timing,
 	  .count = ARRAY_SIZE(stream_timing) },
@@ -427,12 +468,27 @@ static const struct dcn401_sub_sequence bls_head[] = {
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
 	  .steps = crtc,
 	  .count = ARRAY_SIZE(crtc) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OPP_HEAD,
+	  .steps = dsc,
+	  .count = ARRAY_SIZE(dsc) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = optc_dsc,
+	  .count = ARRAY_SIZE(optc_dsc) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = output,
+	  .count = ARRAY_SIZE(output) },
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
 	  .steps = front_end_lock,
 	  .count = ARRAY_SIZE(front_end_lock) },
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OPP_HEAD,
 	  .steps = front_end_odm,
 	  .count = ARRAY_SIZE(front_end_odm) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OPP_HEAD,
+	  .steps = dsc,
+	  .count = ARRAY_SIZE(dsc) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = optc_dsc,
+	  .count = ARRAY_SIZE(optc_dsc) },
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OPP_HEAD,
 	  .steps = blank,
 	  .count = ARRAY_SIZE(blank) },
diff --git a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
index bc7dd933e35e..38b40fe8b02b 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_seamless_builder.c
@@ -189,14 +189,19 @@ static bool check_link_encoder(const struct dc *dc,
 	return link->ep_type == DISPLAY_ENDPOINT_PHY && link->link_enc;
 }
 
-static bool check_timing_flags(const struct dc *dc,
+static bool check_no_interlace(const struct dc *dc,
 		const struct dc_state *state, unsigned int i)
 {
-	const struct dc_crtc_timing *timing = &state->streams[i]->timing;
+	(void)dc;
+	return !state->streams[i]->timing.flags.INTERLACE;
+}
 
+static bool check_no_stereo(const struct dc *dc,
+		const struct dc_state *state, unsigned int i)
+{
 	(void)dc;
-	return !timing->flags.DSC && !timing->flags.INTERLACE &&
-			timing->timing_3d_format == TIMING_3D_FORMAT_NONE;
+	return state->streams[i]->timing.timing_3d_format ==
+			TIMING_3D_FORMAT_NONE;
 }
 
 /* The DPG black and the pixel rate divider are fixed for RGB. */
@@ -389,11 +394,26 @@ static bool check_pipe_audio(const struct dc *dc,
 static bool check_pipe_dsc(const struct dc *dc,
 		const struct dc_state *state, unsigned int i)
 {
-	const struct pipe_ctx *pipe = dcn401_otg_master(state,
-			state->streams[i]);
+	const struct dc_stream_state *stream = state->streams[i];
+	struct pipe_ctx *opp_heads[MAX_PIPES];
+	int j, n;
 
 	(void)dc;
-	return pipe && !pipe->stream_res.dsc;
+	n = resource_get_opp_heads_for_stream(stream,
+			(struct resource_context *)&state->res_ctx, opp_heads);
+	for (j = 0; j < n; j++)
+		if (!opp_heads[j]->stream_res.dsc != !stream->timing.flags.DSC)
+			return false;
+	return true;
+}
+
+static bool check_dsc_pixel_clock(const struct dc *dc,
+		const struct dc_state *state, unsigned int i)
+{
+	const struct dc_crtc_timing *timing = &state->streams[i]->timing;
+
+	(void)dc;
+	return !timing->flags.DSC || timing->pix_clk_100hz > 480000;
 }
 
 static bool check_pipe_gsl(const struct dc *dc,
@@ -438,8 +458,10 @@ static enum bls_builder_result dcn401_check_one_stream(const struct dc *dc,
 	CHECK_STREAM_CONDITION(own_link, "streams share a link");
 	CHECK_STREAM_CONDITION(virtual_signal, "signal is not virtual");
 	CHECK_STREAM_RESOURCE(link_encoder, "link encoder is not DIO");
-	CHECK_STREAM_CONDITION(timing_flags,
-			"timing is DSC, interlace, or stereo");
+	CHECK_STREAM_CONDITION(no_interlace, "timing is interlace");
+	CHECK_STREAM_CONDITION(no_stereo, "timing is stereo");
+	CHECK_STREAM_CONDITION(dsc_pixel_clock,
+			"dsc pixel clock is 48 MHz or less");
 	CHECK_STREAM_CONDITION(rgb_srgb, "stream is not RGB sRGB");
 	CHECK_STREAM_CONDITION(no_drr, "DRR is set");
 	CHECK_STREAM_CONDITION(no_boot_dpms_writeback,
@@ -453,7 +475,8 @@ static enum bls_builder_result dcn401_check_one_stream(const struct dc *dc,
 	CHECK_STREAM_RESOURCE(otg_master_blocks,
 			"otg master is missing a stream resource or pixel clock");
 	CHECK_STREAM_CONDITION(pipe_audio, "audio is set");
-	CHECK_STREAM_CONDITION(pipe_dsc, "dsc is set");
+	CHECK_STREAM_RESOURCE(pipe_dsc,
+			"dsc differs from the timing on an opp head");
 	CHECK_STREAM_CONDITION(pipe_gsl, "gsl is set");
 	CHECK_STREAM_CONDITION(link_enc_assignment,
 			"link encoder assignment differs");
@@ -921,6 +944,43 @@ static bool check_no_cursor(const struct dc *dc,
 	return !new_state->streams[i]->cursor_attributes.address.quad_part;
 }
 
+static bool dcn401_same_opp_heads(const struct dc_state *current_state,
+		const struct dc_state *new_state,
+		const struct dc_stream_state *stream)
+{
+	const struct pipe_ctx *cur = dcn401_otg_master(current_state, stream);
+	const struct pipe_ctx *new = dcn401_otg_master(new_state, stream);
+	struct pipe_ctx *cur_heads[MAX_PIPES], *new_heads[MAX_PIPES];
+	int i, n;
+
+	if (!cur || !new)
+		return false;
+	n = resource_get_opp_heads_for_otg_master(cur,
+			(struct resource_context *)&current_state->res_ctx,
+			cur_heads);
+	if (n != resource_get_opp_heads_for_otg_master(new,
+			(struct resource_context *)&new_state->res_ctx,
+			new_heads))
+		return false;
+	for (i = 0; i < n; i++)
+		if (!cur_heads[i]->stream_res.opp ||
+				!new_heads[i]->stream_res.opp ||
+				cur_heads[i]->stream_res.opp->inst !=
+				new_heads[i]->stream_res.opp->inst)
+			return false;
+	return true;
+}
+
+static bool check_dsc_odm_kept(const struct dc *dc,
+		const struct dc_state *current_state,
+		const struct dc_state *new_state, unsigned int i)
+{
+	(void)dc;
+	return !new_state->streams[i]->timing.flags.DSC ||
+			dcn401_same_opp_heads(current_state, new_state,
+			new_state->streams[i]);
+}
+
 static bool check_no_dsc_change(const struct dc *dc,
 		const struct dc_state *current_state,
 		const struct dc_state *new_state, unsigned int i)
@@ -1212,6 +1272,7 @@ enum bls_builder_result dcn401_check_stream_update(const struct dc *dc,
 	/* Not programmed by this update. */
 	CHECK_UPDATE(no_cursor, "cursor is set");
 	CHECK_UPDATE(no_dsc_change, "dsc changes");
+	CHECK_UPDATE(dsc_odm_kept, "odm changes on a dsc stream");
 	return BLS_BUILD_SUCCESS;
 }
 
@@ -1363,6 +1424,40 @@ static const struct dcn401_commit_step opp_odm[] = {
 	  .meta.skip_if.pipe_deltas_all = true },
 };
 
+static const struct dcn401_commit_step dsc[] = {
+	{ .func = DCCG_SET_DTO_DSCCLK,
+	  .meta.skip_if.stream_unchanged = true,
+	  .meta.skip_if.only_addresses_changed = true,
+	  .meta.skip_if.no_dsc = true,
+	  .meta.skip_if.pipe_deltas.hubp_dpp_already_enabled = true,
+	  .meta.skip_if.pipe_deltas.odm_kept = true,
+	  .meta.skip_if.pipe_deltas_all = true },
+	{ .func = DSC_SET_CONFIG,
+	  .meta.skip_if.stream_unchanged = true,
+	  .meta.skip_if.only_addresses_changed = true,
+	  .meta.skip_if.no_dsc = true,
+	  .meta.skip_if.pipe_deltas.hubp_dpp_already_enabled = true,
+	  .meta.skip_if.pipe_deltas.odm_kept = true,
+	  .meta.skip_if.pipe_deltas_all = true },
+	{ .func = DSC_ENABLE,
+	  .meta.skip_if.stream_unchanged = true,
+	  .meta.skip_if.only_addresses_changed = true,
+	  .meta.skip_if.no_dsc = true,
+	  .meta.skip_if.pipe_deltas.hubp_dpp_already_enabled = true,
+	  .meta.skip_if.pipe_deltas.odm_kept = true,
+	  .meta.skip_if.pipe_deltas_all = true },
+};
+
+static const struct dcn401_commit_step optc_dsc[] = {
+	{ .func = TG_SET_DSC_CONFIG, .meta.tg_set_dsc_config.enable = true,
+	  .meta.skip_if.stream_unchanged = true,
+	  .meta.skip_if.only_addresses_changed = true,
+	  .meta.skip_if.no_dsc = true,
+	  .meta.skip_if.pipe_deltas.hubp_dpp_already_enabled = true,
+	  .meta.skip_if.pipe_deltas.odm_kept = true,
+	  .meta.skip_if.pipe_deltas_all = true },
+};
+
 /*
  * Under the lock, each current pipe that the update removes leaves its
  * MPCC and returns its DET segments, as DC1 disconnects a disabled pipe.
@@ -1751,9 +1846,11 @@ static_assert(
 		ARRAY_SIZE(lock) +
 		ARRAY_SIZE(first_hubp) +
 		ARRAY_SIZE(global_sync) +
+		ARRAY_SIZE(optc_dsc) +
 		DCN401_MAX_OPP_HEADS * (
 		ARRAY_SIZE(opp_unblank) +
-		ARRAY_SIZE(opp_odm)) +
+		ARRAY_SIZE(opp_odm) +
+		ARRAY_SIZE(dsc)) +
 		ARRAY_SIZE(unlock) +
 		ARRAY_SIZE(pstate) +
 		ARRAY_SIZE(odm_wait) +
@@ -1848,6 +1945,22 @@ static void dcn401_odm_combine_params(struct pipe_ctx *otg_master,
 			true);
 }
 
+static void dcn401_dsc_config_params(struct pipe_ctx *otg_master,
+		bool enable, struct tg_set_dsc_config_params *p)
+{
+	struct dsc_optc_config optc;
+
+	p->tg = otg_master->stream_res.tg;
+	p->dsc_mode = OPTC_DSC_DISABLED;
+	if (!enable || !hwss_prepare_dsc_config_for_pipe(otg_master,
+			resource_get_odm_slice_count(otg_master), 0, &optc))
+		return;
+	p->dsc_mode = optc.is_pixel_format_444 ? OPTC_DSC_ENABLED_444 :
+			OPTC_DSC_ENABLED_NATIVE_SUBSAMPLED;
+	p->bytes_per_pixel = optc.bytes_per_pixel;
+	p->slice_width = optc.slice_width;
+}
+
 static void dcn401_program_timing_params(const struct pipe_ctx *pipe,
 		struct tg_program_timing_params *p)
 {
@@ -2200,6 +2313,39 @@ static void dcn401_add_step(struct block_sequence_state *sequence,
 		p->opp_program_left_edge_extra_pixel_params.is_otg_master =
 				!pipe->prev_odm_pipe;
 		break;
+	case DCCG_SET_DTO_DSCCLK:
+		p->dccg_set_dto_dscclk_params.dccg = dc->res_pool->dccg;
+		p->dccg_set_dto_dscclk_params.inst = pipe->stream_res.dsc->inst;
+		p->dccg_set_dto_dscclk_params.num_slices_h =
+				pipe->stream->timing.dsc_cfg.num_slices_h /
+				resource_get_odm_slice_count(pipe);
+		break;
+	case DSC_SET_CONFIG:
+		if (!hwss_prepare_dsc_config_for_pipe(pipe,
+				resource_get_odm_slice_count(pipe), 0, NULL)) {
+			(*sequence->num_steps)--;
+			return;
+		}
+		p->dsc_set_config_params.dsc = pipe->stream_res.dsc;
+		break;
+	case DSC_ENABLE:
+		p->dsc_enable_params.dsc = pipe->stream_res.dsc;
+		p->dsc_enable_params.opp_inst = pipe->stream_res.opp->inst;
+		break;
+	case TG_SET_DSC_CONFIG:
+		dcn401_dsc_config_params(pipe, m->tg_set_dsc_config.enable,
+				&p->tg_set_dsc_config_params);
+		break;
+	case DSC_DISCONNECT:
+		p->dsc_disconnect_params.dsc = pipe->stream_res.dsc;
+		break;
+	case DSC_DISABLE:
+		p->dsc_disable_params.dsc = pipe->stream_res.dsc;
+		break;
+	case DCCG_SET_REF_DSCCLK:
+		p->dccg_set_ref_dscclk_params.dccg = dc->res_pool->dccg;
+		p->dccg_set_ref_dscclk_params.dsc = pipe->stream_res.dsc;
+		break;
 	case OPP_PROGRAM_FMT:
 		p->opp_program_fmt_params.opp = pipe->stream_res.opp;
 		p->opp_program_fmt_params.fmt_bit_depth =
@@ -2605,33 +2751,6 @@ static void dcn401_add_step(struct block_sequence_state *sequence,
 	}
 }
 
-static bool dcn401_same_opp_heads(const struct dc_state *current_state,
-		const struct dc_state *new_state,
-		const struct dc_stream_state *stream)
-{
-	const struct pipe_ctx *cur = dcn401_otg_master(current_state, stream);
-	const struct pipe_ctx *new = dcn401_otg_master(new_state, stream);
-	struct pipe_ctx *cur_heads[MAX_PIPES], *new_heads[MAX_PIPES];
-	int i, n;
-
-	if (!cur || !new)
-		return false;
-	n = resource_get_opp_heads_for_otg_master(cur,
-			(struct resource_context *)&current_state->res_ctx,
-			cur_heads);
-	if (n != resource_get_opp_heads_for_otg_master(new,
-			(struct resource_context *)&new_state->res_ctx,
-			new_heads))
-		return false;
-	for (i = 0; i < n; i++)
-		if (!cur_heads[i]->stream_res.opp ||
-				!new_heads[i]->stream_res.opp ||
-				cur_heads[i]->stream_res.opp->inst !=
-				new_heads[i]->stream_res.opp->inst)
-			return false;
-	return true;
-}
-
 static void dcn401_eval_pipe_deltas(const struct dcn401_commit_step_args *args,
 		unsigned int idx, struct dcn401_pipe_deltas *deltas)
 {
@@ -2720,6 +2839,8 @@ static bool dcn401_skip_step(const struct dcn401_commit_step_args *args,
 			(!args->pipe->stream_res.opp ||
 			!args->pipe->stream_res.opp->mpc_tree_params.opp_list))
 		return true;
+	if (step->meta.skip_if.no_dsc && !args->pipe->stream_res.dsc)
+		return true;
 	if (dcn401_pipe_deltas_match(skip, &deltas,
 			step->meta.skip_if.pipe_deltas_all))
 		return true;
@@ -2917,6 +3038,12 @@ static const struct dcn401_sub_sequence bls_stream_update[] = {
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OPP_HEAD,
 	  .steps = opp_odm,
 	  .count = ARRAY_SIZE(opp_odm) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OPP_HEAD,
+	  .steps = dsc,
+	  .count = ARRAY_SIZE(dsc) },
+	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_OTG_MASTER,
+	  .steps = optc_dsc,
+	  .count = ARRAY_SIZE(optc_dsc) },
 	{ .flags = DCN401_NEW_STATE | DCN401_PER_STREAM_PER_DPP_PIPE,
 	  .stages = enable_plane,
 	  .stage_count = ARRAY_SIZE(enable_plane) },
diff --git a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
index 894e498e1ff4..32ff31b17f8d 100644
--- a/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
+++ b/drivers/gpu/drm/amd/display/dc/bls_executor/bls_executor.c
@@ -45,6 +45,7 @@ static noinline_for_stack bool dc2_bls_step_supported(const struct dc2 *dc2,
 	struct hubp *hubp;
 	struct dpp *dpp;
 	struct mpc *mpc;
+	const struct display_stream_compressor *dsc;
 
 	switch (step->func) {
 	case LEGACY_CLK_MGR_INIT_CLOCKS:
@@ -439,6 +440,28 @@ static noinline_for_stack bool dc2_bls_step_supported(const struct dc2 *dc2,
 	case DCCG_SET_DTBCLK_P_SRC:
 		dccg = step->params.dccg_set_dtbclk_p_src_params.dccg;
 		return dccg && dccg->funcs && dccg->funcs->set_dtbclk_p_src;
+	case DCCG_SET_DTO_DSCCLK:
+		dccg = step->params.dccg_set_dto_dscclk_params.dccg;
+		return dccg && dccg->funcs && dccg->funcs->set_dto_dscclk;
+	case DCCG_SET_REF_DSCCLK:
+		dccg = step->params.dccg_set_ref_dscclk_params.dccg;
+		return dccg && dccg->funcs && dccg->funcs->set_ref_dscclk &&
+				step->params.dccg_set_ref_dscclk_params.dsc;
+	case DSC_SET_CONFIG:
+		dsc = step->params.dsc_set_config_params.dsc;
+		return dsc && dsc->funcs && dsc->funcs->dsc_set_config;
+	case DSC_ENABLE:
+		dsc = step->params.dsc_enable_params.dsc;
+		return dsc && dsc->funcs && dsc->funcs->dsc_enable;
+	case DSC_DISCONNECT:
+		dsc = step->params.dsc_disconnect_params.dsc;
+		return dsc && dsc->funcs && dsc->funcs->dsc_disconnect;
+	case DSC_DISABLE:
+		dsc = step->params.dsc_disable_params.dsc;
+		return dsc && dsc->funcs && dsc->funcs->dsc_disable;
+	case TG_SET_DSC_CONFIG:
+		tg = step->params.tg_set_dsc_config_params.tg;
+		return tg && tg->funcs && tg->funcs->set_dsc_config;
 	case CLK_SRC_PROGRAM_PIX_CLK: {
 		const struct clk_src_program_pix_clk_params *p =
 				&step->params.clk_src_program_pix_clk_params;
@@ -1445,6 +1468,57 @@ enum dc2_bls_exec_result dc2_bls_execute(
 					p->otg_inst);
 			break;
 		}
+		case DCCG_SET_DTO_DSCCLK: {
+			const struct dccg_set_dto_dscclk_params *p =
+					&entry->params.dccg_set_dto_dscclk_params;
+
+			p->dccg->funcs->set_dto_dscclk(p->dccg, p->inst,
+					p->num_slices_h);
+			break;
+		}
+		case DCCG_SET_REF_DSCCLK: {
+			const struct dccg_set_ref_dscclk_params *p =
+					&entry->params.dccg_set_ref_dscclk_params;
+
+			p->dccg->funcs->set_ref_dscclk(p->dccg, p->dsc->inst);
+			break;
+		}
+		case DSC_SET_CONFIG: {
+			struct display_stream_compressor *dsc =
+					entry->params.dsc_set_config_params.dsc;
+
+			dsc->funcs->dsc_set_config(dsc);
+			break;
+		}
+		case DSC_ENABLE: {
+			const struct dsc_enable_params *p =
+					&entry->params.dsc_enable_params;
+
+			p->dsc->funcs->dsc_enable(p->dsc, p->opp_inst);
+			break;
+		}
+		case DSC_DISCONNECT: {
+			struct display_stream_compressor *dsc =
+					entry->params.dsc_disconnect_params.dsc;
+
+			dsc->funcs->dsc_disconnect(dsc);
+			break;
+		}
+		case DSC_DISABLE: {
+			struct display_stream_compressor *dsc =
+					entry->params.dsc_disable_params.dsc;
+
+			dsc->funcs->dsc_disable(dsc);
+			break;
+		}
+		case TG_SET_DSC_CONFIG: {
+			const struct tg_set_dsc_config_params *p =
+					&entry->params.tg_set_dsc_config_params;
+
+			p->tg->funcs->set_dsc_config(p->tg, p->dsc_mode,
+					p->bytes_per_pixel, p->slice_width);
+			break;
+		}
 		case CLK_SRC_PROGRAM_PIX_CLK: {
 			const struct clk_src_program_pix_clk_params *p =
 					&entry->params.clk_src_program_pix_clk_params;
-- 
2.56.1

