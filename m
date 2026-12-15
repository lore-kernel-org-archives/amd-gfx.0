Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FD2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vfPPE8Hs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5BDE1122C7;
	Tue, 15 Dec 2026 21:19:08 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013027.outbound.protection.outlook.com
 [40.107.201.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47C8A1122C8
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:19:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GFy/39j7V6v5LWyTAjqjnuOjTg9wToX15bxbrf//bswmU5D95ie4gDJyWUw/8RomznnOLHG/Y5tfLTXkkDg2qMAVuqS+GZhmvw+EGTNxJdd1r8N5Yr33lMaOd67uc4dgUXUwLGOnTKhjS4ME8w43YnqXk/wygcStvEO/uY3vEV2KKgT/837l6rmFkpkDG8wFxe9ny7RFdnw2aN7dXlMOQuRdZ43A/RZ3neXTWiEEotjr0oFgWetzPRL0OG3FapVze8JeExyRgy92U4n0NWriS3P3NuaSmq3bn0ZuJDtjU2PWQubZhzOMUUpt+lnGUu+4aql8pFQvVnwsh9mAtZ6obA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7OJ/4a23YHVIdscOCDHQg88wfrtKpAwxFTKPGNKqMiQ=;
 b=onRkOtZxi6A5ZQ9jm4r09I7x+wQva4q1WQ+YhXLSo87d5i4VYPtm13wUqM88hHAeKIXxCVAYBKUBw5xS/x8r2Nu6q6k2avqT6D3fwZpH0uK+Dif5z+UmpuIvJZpjZO90SZnnbslC6UZp+w5LR3IckA7PxBgqwTjR1eezukgAd8QC8WAe8GG6PfYK5d7Z6y/AX2Tcx4SUkxZxGrP3d04qvmdO5BmD3Uao7gmu3kEcEhgWyq8EVpCfkW7E2Osq83ElOUII7E/nnsvR8VMHno3UyymAhx3UcwnkMNzdfX1J6wd6c4t5+wzkfOsTz4DyEXSBIJhoVcLbxk9732Db5R9jYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7OJ/4a23YHVIdscOCDHQg88wfrtKpAwxFTKPGNKqMiQ=;
 b=vfPPE8HsF+rho4E9BR1p09h40bMciOZe4AvGd6/kr7Oq0aeVCQgIR1dYZv58l30uhJGJsJDZeeIM74SgCl4L6TpKSOmQhzonsU+Wbyyofv+0IFTJ/v1iHXcck90KgSBfg1m2cuaH2vOZ18mYm5OWLdXlV9PJ2a0ciwL77xpTZVo=
Received: from CY5PR15CA0172.namprd15.prod.outlook.com (2603:10b6:930:81::15)
 by CYXPR12MB9386.namprd12.prod.outlook.com (2603:10b6:930:de::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 21:18:51 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::7c) by CY5PR15CA0172.outlook.office365.com
 (2603:10b6:930:81::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:18:50 +0000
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
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:18:50 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:18:47 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Gabe Teeger <gabe.teeger@amd.com>, Charlene Liu
 <charlene.liu@amd.com>
Subject: [PATCH 14/29] drm/amd/display: Fix DCN42B resource count mismatches
Date: Tue, 15 Dec 2026 16:15:07 -0500
Message-ID: <06619b68c0653adc6c2cdcf154b8c0c1307f5354.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|CYXPR12MB9386:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f49e9c8-7d2b-4728-7672-08df5af10380
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|5023799004|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: GO0Yk54TlJaIr22KEbrH8JWOaJuLXvwLisMqOp8beJO8Q1jLFduQUHDbHWbqaa4n1z42BRqYdtug9vXiRYdfXNsByMXksLqWxGxMMXCvHYaAKQNGSkZwi4sNyBsWR9dU4cpc8oN03NEMBpX2ztX4KOvIt7JcZQoBhEbsf6YigZENvH/SnEuyLthVYkfabZfnMhICF48NIWD4rQcZntOndWY3VV4/cMm+M19NHY1l7PYp38zFcc5BkZme6/9nl0p/1nXaqSZdNHXLcjoB4S/qnXBt4AzywHqDk/PkqmAkgZZTa/eNAruhqt9H20iKhF0S+2PY60uZQu3NNyL85wPVT8Y+rEAeL75AGvCm1qPHcmzYDMmBoyx4iWsbWSB3QqFnafKC+TbYM2n5TVfBUOi3shnIq7FAm9ij4U32SAhrbBsD4syASfHpS7U2R1nSiolnjjCcnulmZwR/QC1vrXl3VAnax7S+RDIN+B4jZ0PFlyv2K7GpRLyT3OWFw+yK4oO8znehKNBdTTFoVrbt+/REAFENoDCPtOHA9bT20A8sPBPdhsUKJf5FSJXJmAsRqO5tFiPgBHiFldFFQ2mUdd57PHpbR+MbNS7PTkjjWTdlgsycLuKaCD5nf8fllmpvwP5/O/Ok6UzAZHNkfeIc52oWF44fp7I0IcFBCgEv/sV60ZdtN5CFDbb6xgqDuz4Unmf7EGWlGlj/bxVDF3LF+4Gvsg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AHgunjGIiBH2E64aNQiTMhaLTzw0+SLxzo03NsmExqEqalLdt0tjGLcPVc3NplA2dIzntKOoGQfVBxQNuFfVDeirGv8p1Yb8XHjzlqaIZGTJd4b4ptzPuTz7+AJkgWngsfySMAAQrKm0BUm2MNX8RrxASWCSdY1mBAHI6IbCEGnGAK1jvKGUHhNvvgaVUCB14ITqXWJeWiMxLGWXIVC1++LyZFJNrLlesarm3hjMbZzpbKVp1DwwW81sJiDyG6ke8e45VanyN/FbhvFpkyhEexzWrCC5EucIIQF3qpGa8SUoK2Zrdv0Vd/A7Zz2oDhSTOIMrbJOZTAmEgDpVRUdzDPulM2TFJkYTmsWbsDCtVK/vphcHlntzNRg3J4M+fXD/CWuiK3GfkMECN+gQDZxgc7C+IC3Y5eys8S0dcWAVai9aNWQMp8ciCkx98U6xN0+d
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:18:50.0847 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f49e9c8-7d2b-4728-7672-08df5af10380
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9386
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

From: Gabe Teeger <gabe.teeger@amd.com>

[Why]
DCN42B has 4 HUBP/DPP/MPCC pipes but only 3 OTGs, OPPs and
DSCs, 3 DIG/AUX/HPD instances and 3 audio endpoints. Several
paths assumed these counts match:
- dcn42b_init_pipes() reset only MPCCs 0-2 and never reset or
  disabled HUBP3/DPP3, so MPCC3 and HUBP3 kept stale state
  across a driver reload or GPU reset with an MPO plane on
  pipe 3.
- acquire_first_split_pipe() could pick pipe 3, which has no
  OTG, as the OTG master of a new stream. Validation then
  failed, but only after tearing down another stream's MPC
  split.
- num_audio = 4 exposed a 4th audio endpoint that does not
  exist, and find_first_free_audio() could assign it to a
  stream.
- MPC_OUT3 and the audio/link encoder register sets for
  instances 3-4 were initialized although those instances do
  not exist.
- max_odm_combine_factor advertised 4:1 ODM with only 3 OPPs.

[How]
- Skip pipes that cannot be OTG masters in
  acquire_first_split_pipe().
- In dcn42b_init_pipes(), reset all MPCCs, and reset, blank
  and disable the HUBP/DPP of pipes without an OTG. Under
  seamless boot, keep MPCC3 and its HUBP if MPCC3 still feeds
  the OPP of a boot display.
- Drop the MPC_OUT3 registers, set num_audio to 3, size the
  audio and link encoder register arrays to 3 with bounds
  checks, and set max_odm_combine_factor to 3.

Cc: Charlene Liu <charlene.liu@amd.com>
Signed-off-by: Gabe Teeger <gabe.teeger@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../gpu/drm/amd/display/dc/core/dc_resource.c |  40 ++++--
 .../amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c | 128 +++++++++++++++++-
 .../amd/display/dc/pg/dcn42/dcn42_pg_cntl.h   |   2 +-
 .../dc/resource/dcn42b/dcn42b_resource.c      |  79 +++++++++--
 4 files changed, 221 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index 3930e8e2508b..8b24830f3893 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -2749,6 +2749,18 @@ static bool update_pipe_params_after_mpc_slice_count_change(
 	return result;
 }
 
+/*
+ * Some ASICs (e.g. DCN 2.0.1 and DCN 4.2B) have more pipes than OTGs. A pipe
+ * without its own OTG can only be a secondary DPP pipe. As an OTG master it
+ * would share the OTG and OPP of another stream.
+ */
+static bool can_pipe_be_otg_master(const struct resource_pool *pool,
+		int pipe_idx)
+{
+	return pipe_idx >= 0 &&
+			(unsigned int)pipe_idx < pool->timing_generator_count;
+}
+
 static int acquire_first_split_pipe(
 		struct resource_context *res_ctx,
 		const struct resource_pool *pool,
@@ -2759,6 +2771,22 @@ static int acquire_first_split_pipe(
 	for (i = 0; i < pool->pipe_count; i++) {
 		struct pipe_ctx *split_pipe = &res_ctx->pipe_ctx[i];
 
+		/*
+		 * The split pipe taken here becomes the OTG master of the new
+		 * stream, so it needs its own OTG and OPP. On ASICs with more
+		 * pipes than OTGs (DCN 4.2B: 4 pipes, 3 OTGs), the last pipe is
+		 * a likely MPC split secondary, but timing_generators[] and
+		 * opps[] are NULL at its index. Such a pipe can never be used:
+		 * resource_map_pool_resources() rejects the NULL stream_res.tg
+		 * with DC_NO_CONTROLLER_RESOURCE. Taking it would still first
+		 * tear down another stream's MPC split in the new state for
+		 * nothing, so skip it. If no other split pipe exists, this
+		 * returns FREE_PIPE_INDEX_NOT_FOUND and the stream fails the
+		 * same way without touching the other stream.
+		 */
+		if (!can_pipe_be_otg_master(pool, (int)i))
+			continue;
+
 		if (split_pipe->top_pipe &&
 				split_pipe->top_pipe->plane_state == split_pipe->plane_state) {
 			split_pipe->top_pipe->bottom_pipe = split_pipe->bottom_pipe;
@@ -4295,18 +4323,6 @@ static void mark_seamless_boot_stream(const struct dc  *dc,
 	}
 }
 
-/*
- * Some ASICs (e.g. DCN 2.0.1 and DCN 4.2B) have more pipes than OTGs. A pipe
- * without its own OTG can only be a secondary DPP pipe. As an OTG master it
- * would share the OTG and OPP of another stream.
- */
-static bool can_pipe_be_otg_master(const struct resource_pool *pool,
-		int pipe_idx)
-{
-	return pipe_idx >= 0 &&
-			(unsigned int)pipe_idx < pool->timing_generator_count;
-}
-
 /*
  * Remove the ODM slices of the first stream that has more than one and return
  * the first free pipe. DML re-evaluates the ODM slice count of that stream
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c
index f9aed877a12d..0e2b1b2c5efe 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c
@@ -30,6 +30,36 @@
 #define FN(reg_name, field_name) \
 	hws->shifts->field_name, hws->masks->field_name
 
+/*
+ * dcn42b_is_mpcc_in_seamless_boot_tree - Check if an MPCC feeds a boot display
+ *
+ * @dc: DC instance
+ * @context: state passed to init_pipes
+ * @mpcc_id: MPCC to check
+ *
+ * Read which OPP @mpcc_id is attached to in hardware. Return true if that OPP
+ * drives a stream that keeps its hardware state for seamless boot. Pipe i owns
+ * OPP i when the boot state is read back from hardware, so the OPP belongs to
+ * a seamless boot stream when pipe_ctx[opp_id] has a stream.
+ *
+ * Return: true if resetting @mpcc_id would disturb a seamless boot display.
+ */
+static bool dcn42b_is_mpcc_in_seamless_boot_tree(struct dc *dc,
+		struct dc_state *context, unsigned int mpcc_id)
+{
+	struct mpc *mpc = dc->res_pool->mpc;
+	struct mpcc_state s = {0};
+
+	if (!mpc->funcs->read_mpcc_state)
+		return false;
+
+	mpc->funcs->read_mpcc_state(mpc, (int)mpcc_id, &s);
+
+	/* opp_id reads back as 0xf when the MPCC is not attached to any OPP */
+	return s.opp_id < (unsigned int)dc->res_pool->res_cap->num_opp &&
+			context->res_ctx.pipe_ctx[s.opp_id].stream != NULL;
+}
+
 /*
  * dcn42b_init_pipes - Initialize pipes for dcn42b
  *
@@ -37,11 +67,13 @@
  * where num_timing_generator != num_pipes (e.g., 3 TGs but 4 pipes).
  *
  * For dcn42b:
- * - num_timing_generator = 3
- * - num_pipes (num_dpp) = 4
+ * - num_timing_generator = num_opp = 3
+ * - num_pipes (num_dpp) = mpcc_count = 4
  *
  * The key difference is that we iterate over timing generators separately
  * from pipes to avoid accessing timing_generators[i] when i >= num_timing_generator.
+ * Pipe 3 has a HUBP, a DPP and an MPCC but no OTG or OPP, so its front end is
+ * reset by its own loop that does not touch timing_generators[] or opps[].
  */
 void dcn42b_init_pipes(struct dc *dc, struct dc_state *context)
 {
@@ -101,14 +133,34 @@ void dcn42b_init_pipes(struct dc *dc, struct dc_state *context)
 		}
 	}
 
-	/* num_opp will be equal to number of mpcc */
-	for (i = 0; i < dc->res_pool->res_cap->num_opp; i++) {
+	/*
+	 * Reset every MPCC. Other DCNs loop over num_opp here because they have
+	 * one MPCC per OPP. DCN42B has one MPCC per DPP (mpcc_count = 4) but only
+	 * 3 OPPs, so a num_opp loop would never reset MPCC3. If the driver is
+	 * re-initialized while pipe 3 is in use (e.g. a driver restart or GPU reset
+	 * with an MPO plane on pipe 3), MPCC3 would keep a stale
+	 * TOP_SEL/BOT_SEL/OPP_ID and stay linked into an OPP's blend tree.
+	 */
+	for (i = 0; i < dc->res_pool->mpcc_count; i++) {
 		struct pipe_ctx *pipe_ctx = &context->res_ctx.pipe_ctx[i];
 
 		/* Cannot reset the MPC mux if seamless boot */
 		if (pipe_ctx->stream != NULL && can_apply_seamless_boot)
 			continue;
 
+		/*
+		 * An MPCC without a same-index OPP (MPCC3) can only be a bottom
+		 * MPCC in another OPP's tree, so pipe_ctx[i] above never tells
+		 * whether it is in use. Resetting it also resets the output mux
+		 * of the OPP it is attached to (see mpc1_mpc_init_single_inst()),
+		 * which would blank that OPP's display. Skip it if that OPP
+		 * drives a seamless boot stream.
+		 */
+		if (can_apply_seamless_boot &&
+				i >= dc->res_pool->res_cap->num_opp &&
+				dcn42b_is_mpcc_in_seamless_boot_tree(dc, context, i))
+			continue;
+
 		dc->res_pool->mpc->funcs->mpc_init_single_inst(
 				dc->res_pool->mpc, i);
 	}
@@ -182,6 +234,74 @@ void dcn42b_init_pipes(struct dc *dc, struct dc_state *context)
 		tg->funcs->tg_init(tg);
 	}
 
+	/*
+	 * The loop above only covers pipes that have an OTG, because it needs
+	 * timing_generators[i] and opps[i]. Pipes past timing_generator_count
+	 * (pipe 3 on DCN42B) still have a HUBP and DPP that must be reset and
+	 * disabled. Otherwise a HUBP left enabled by the previous driver
+	 * instance (e.g. an MPO plane on pipe 3 before a driver restart or GPU reset)
+	 * keeps fetching a surface that may no longer be valid.
+	 */
+	for (i = (uint8_t)dc->res_pool->timing_generator_count;
+			i < dc->res_pool->pipe_count; i++) {
+		struct hubp *hubp = dc->res_pool->hubps[i];
+		struct dpp *dpp = dc->res_pool->dpps[i];
+		struct pipe_ctx *pipe_ctx;
+
+		if (!hubp || !dpp)
+			continue;
+
+		/*
+		 * Such a pipe can only be a secondary DPP pipe, so a boot display
+		 * normally never uses it. Keep it anyway if seamless boot claims
+		 * it, the same as the loop above does for pipes with an OTG. Also
+		 * keep it if the MPCC loop above left its MPCC in a seamless boot
+		 * tree, because blanking the HUBP would blank that part of the
+		 * boot display. The pipe's MPCC has the same index as its DPP
+		 * (mpcc_inst = dpp->inst). If that MPCC was reset above, it reads
+		 * back as unattached, so this check passes.
+		 */
+		if (can_apply_seamless_boot &&
+				(context->res_ctx.pipe_ctx[i].stream != NULL ||
+				 dcn42b_is_mpcc_in_seamless_boot_tree(dc, context,
+						(unsigned int)dpp->inst)))
+			continue;
+
+		/* Disable on the current state so the new one isn't cleared. */
+		pipe_ctx = &dc->current_state->res_ctx.pipe_ctx[i];
+
+		hubp->funcs->hubp_reset(hubp);
+		dpp->funcs->dpp_reset(dpp);
+
+		/*
+		 * No OTG or OPP sits behind this pipe. Clear any stream resources
+		 * left in the state, so the disable path below sees
+		 * stream_res.tg/opp as NULL and does not touch another pipe's OTG
+		 * or OPP.
+		 */
+		memset(&pipe_ctx->stream_res, 0, sizeof(pipe_ctx->stream_res));
+		pipe_ctx->pipe_idx = i;
+		pipe_ctx->plane_res.hubp = hubp;
+		pipe_ctx->plane_res.dpp = dpp;
+		pipe_ctx->plane_res.mpcc_inst = (uint8_t)dpp->inst;
+		hubp->mpcc_id = dpp->inst;
+		hubp->opp_id = OPP_ID_INVALID;
+		hubp->power_gated = false;
+
+		/*
+		 * For pipes with an OPP, the disable path blanks the HUBP in
+		 * wait_for_mpcc_disconnect(), triggered by
+		 * opp->mpcc_disconnect_pending. With no OPP that step returns
+		 * early, so blank the HUBP here to drain its outstanding requests
+		 * before disable_plane() gates its clock.
+		 */
+		hubp->funcs->set_blank(hubp, true);
+
+		dc->hwss.disable_plane(dc, context, pipe_ctx);
+
+		pipe_ctx->plane_res.hubp = NULL;
+	}
+
 	/* Clean up MPC tree */
 	for (i = 0; i < dc->res_pool->pipe_count; i++) {
 		if (tg_enabled[i]) {
diff --git a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h
index 794edd41a425..ea1603158c0a 100644
--- a/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h
+++ b/drivers/gpu/drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h
@@ -67,7 +67,7 @@ enum dcn42_pgfsm_pwr_status {
 	SR(DOMAIN16_PG_STATUS), \
 	SR(DOMAIN17_PG_STATUS), \
 	SR(DOMAIN18_PG_STATUS), \
-	/* SR(DOMAIN19_PG_CONFIG), */ \
+	/* SR(DOMAIN19_PG_STATUS), */ \
 	SR(DOMAIN22_PG_STATUS), \
 	SR(DOMAIN23_PG_STATUS), \
 	SR(DOMAIN24_PG_STATUS), \
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
index 5ade40cc15d4..eebd49fce2a1 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
@@ -302,7 +302,12 @@ static const struct dce_abm_mask abm_mask = {
 #define audio_regs_init(id) \
 	AUD_COMMON_REG_LIST_RI(id)
 
-static struct dce_audio_registers audio_regs[5];
+/*
+ * One register set per audio endpoint. DCN42B has 3 audio endpoints (one per
+ * DIG), so the array is sized to match. dcn42b_create_audio() bounds-checks
+ * against it.
+ */
+static struct dce_audio_registers audio_regs[3];
 
 /* DTO2 not present for DCN42b */
 #define DCE120_AUD_COMMON_MASK_SH_LIST(mask_sh)                                             \
@@ -362,17 +367,23 @@ static const struct dcn10_stream_encoder_mask se_mask = {
 #define aux_regs_init(id) \
 	DCN2_AUX_REG_LIST_RI(id)
 
-static struct dcn10_link_enc_aux_registers link_enc_aux_regs[5];
+/*
+ * The link encoder register arrays below are sized to the 3 PHYs (DIG, AUX
+ * and HPD 0-2) that DCN42B has. dcn42b_link_encoder_create() bounds-checks
+ * against them, so a VBIOS connector that names a missing instance is
+ * rejected instead of getting zero-filled register addresses.
+ */
+static struct dcn10_link_enc_aux_registers link_enc_aux_regs[3];
 
 #define hpd_regs_init(id) \
 	HPD_REG_LIST_RI(id)
 
-static struct dcn10_link_enc_hpd_registers link_enc_hpd_regs[5];
+static struct dcn10_link_enc_hpd_registers link_enc_hpd_regs[3];
 
 #define link_regs_init(id, phyid) \
 	LE_DCN401_REG_LIST_RI(id)
 
-static struct dcn10_link_enc_registers link_enc_regs[5];
+static struct dcn10_link_enc_registers link_enc_regs[3];
 
 static const struct dcn10_link_enc_shift le_shift = {
 	LINK_ENCODER_MASK_SH_LIST_DCN42B(__SHIFT)};
@@ -478,6 +489,14 @@ static const struct dcn401_dsc_mask dsc_mask = {
 
 static struct dcn42_mpc_registers mpc_regs;
 
+/*
+ * DCN42B has 4 MPCCs (one per DPP) but only 3 OPPs, so there are only 3
+ * MPC_OUT instances (output mux, OCSC, denorm, CUR_VUPDATE_LOCK_SET).
+ * MPC_OUT3 is left out on purpose. Its registers are still defined in the
+ * DCN 4.2.1 headers, but the instance does not exist. With MUX[3] left 0,
+ * the REG(MUX[...]) checks in mpc1/mpc3_mpc_init_single_inst() skip it when
+ * MPCC3 is reset (see dcn42b_init_pipes()).
+ */
 #define dcn_mpc_regs_init()                \
 	MPC_REG_LIST_DCN42(0),                 \
 		MPC_REG_LIST_DCN42(1),             \
@@ -486,7 +505,6 @@ static struct dcn42_mpc_registers mpc_regs;
 		MPC_OUT_MUX_REG_LIST_DCN3_0_RI(0), \
 		MPC_OUT_MUX_REG_LIST_DCN3_0_RI(1), \
 		MPC_OUT_MUX_REG_LIST_DCN3_0_RI(2), \
-		MPC_OUT_MUX_REG_LIST_DCN3_0_RI(3), \
 		MPC_DWB_MUX_REG_LIST_DCN3_0_RI(0)
 
 static const struct dcn42_mpc_shift mpc_shift = {
@@ -758,7 +776,17 @@ static const struct resource_caps res_cap_dcn42b = {
 	.num_opp = 3,
 	.num_dpp = 4,
 	.num_video_plane = 4,
-	.num_audio = 4,
+	/*
+	 * Audio objects map 1:1 to AZ endpoints (audio->inst selects
+	 * AZF0ENDPOINT<inst>). DCN42B has 3 endpoints, one per DIG. The IP's
+	 * 4 audio streams are not endpoints. With num_audio = 4, endpoint 3
+	 * still passes the PORT_CONNECTIVITY check in resource_construct()
+	 * (audio_count ends up as 4), and find_first_free_audio() can hand it
+	 * to a stream through its first-come-first-served fallback. That
+	 * stream then has no audio. With only 3 OTGs, 3 endpoints cover every
+	 * possible audio stream.
+	 */
+	.num_audio = 3,
 	.num_stream_encoder = 3,
 	.num_dig_link_enc = 3,
 	// .num_usb4_dpia = 6,
@@ -1238,9 +1266,25 @@ static struct link_encoder *dcn42b_link_encoder_create(
 	struct dcn20_link_encoder *enc20 =
 		kzalloc(sizeof(struct dcn20_link_encoder), GFP_KERNEL);
 
-	if (!enc20 || enc_init_data->hpd_source >= ARRAY_SIZE(link_enc_hpd_regs))
+	if (!enc20)
 		return NULL;
 
+	/*
+	 * Only PHY/DIG, AUX and HPD instances 0-2 exist on DCN42B, and the
+	 * register arrays below are sized to match. Reject a connector that
+	 * names any other instance. Without this, transmitter, channel and
+	 * hpd_source would index past the arrays or into zero-filled entries.
+	 * The casts make TRANSMITTER_UNKNOWN (-1) and CHANNEL_ID_UNKNOWN (0,
+	 * which gives channel - 1 = -1) wrap to large values, so they are
+	 * rejected too. Free enc20 here, since the caller only gets NULL back.
+	 */
+	if ((unsigned int)enc_init_data->transmitter >= ARRAY_SIZE(link_enc_regs) ||
+			(unsigned int)enc_init_data->channel - 1 >= ARRAY_SIZE(link_enc_aux_regs) ||
+			(unsigned int)enc_init_data->hpd_source >= ARRAY_SIZE(link_enc_hpd_regs)) {
+		kfree(enc20);
+		return NULL;
+	}
+
 #undef REG_STRUCT
 #define REG_STRUCT link_enc_aux_regs
 	aux_regs_init(0),
@@ -1294,14 +1338,20 @@ static void read_dce_straps(
 static struct audio *dcn42b_create_audio(
 	struct dc_context *ctx, unsigned int inst)
 {
+	/* Only endpoints 0-2 exist, see res_cap_dcn42b.num_audio */
+	if (inst >= ARRAY_SIZE(audio_regs))
+		return NULL;
 
 #undef REG_STRUCT
 #define REG_STRUCT audio_regs
 	audio_regs_init(0),
 		audio_regs_init(1),
-		audio_regs_init(2),
-		audio_regs_init(3),
-		audio_regs_init(4);
+		audio_regs_init(2);
+		/*
+		 * Not included in DCN42B:
+		 * audio_regs_init(3),
+		 * audio_regs_init(4);
+		 */
 
 	return dce_audio_create(ctx, inst,
 							&audio_regs[inst], &audio_shift, &audio_mask);
@@ -2490,7 +2540,14 @@ static bool dcn42b_resource_construct(
 	for (i = 0; i < (int)dc->caps.max_planes; ++i)
 		dc->caps.planes[i] = plane_cap;
 
-	dc->caps.max_odm_combine_factor = 4;
+	/*
+	 * Each ODM slice needs its own OPP, and DCN42B has 3, so 3:1 is the
+	 * largest ODM combine it can do (DML21 likewise caps max_num_opp at
+	 * otg_count = 3). This does not change today's DSC slice caps, because
+	 * dc_dsc.c already clamps this value to num_dsc (also 3). But the cap
+	 * must not advertise 4:1 to other users.
+	 */
+	dc->caps.max_odm_combine_factor = 3;
 
 	dc->cap_funcs = cap_funcs;
 	dc->dcn_ip->max_num_dpp = pool->base.pipe_count;
-- 
2.53.0

