Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB86606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aSyYuKpl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8CBE1125A3;
	Wed,  9 Dec 2026 19:09:50 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010053.outbound.protection.outlook.com [52.101.46.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAC581125A1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:09:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dt8WJt7TlhRUjpI4H3DL5c1fL7OgSy5lA8iMVjWO0h91/lbQhwL+zv932FMzGaOMcTaqJ8W658Tq/HOf4OmAMA5D3hQeDzPumuXcnouaScD3rJfkKHuAQpkvGTa0UTYxwR+dGCrZ9ES/qUMM9vok4nuLSIUDfe7N1tFzI+ov2vwS5BaxgXpgGARTgwfP9k2F13wRmkMsvkjp1CLTOxtUIBTGYS3HaIoRMW9EUTrPEzce/Axes78+AZpCggiqekhFd4JzSqZg5IsKZekJuPNpZYzVGoOfgP7YJ2ujZ0Uzmd0N14jEnaLzkNRbOvWLiLZYh2aF0scU4xFAVqMyKczw2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lEqn70vEJztwRuQO/tuQjBNhaAcnYqM6nHBpc2V6y84=;
 b=daMgCY8PnsGNG0PgZjoxq45LyRcTFyht5Z7d7C2Jn3P7kVEp9R7zBcV+vfiSmkZKvEUrZw/RNalTc55GqSjYV8rKp4c+2VbUHWJZPlMhgYsBryDZNlcjvp1a36weZ9C6JmHkE9UP2SM0/V6QdUh+K9QxKAZQ6tXiKpjMJsmEm8lolwGrqK8bm695v/J4v3mXyXhy0jzuZmrE9dDvjQUyCjYuyjUhbwzgvU53Bwf4dDihrPxEimx8OHC8vDk2gwATArbdurIWWX4CXyGxIv0biyws6fjrLnuwtFYjeMLmFR2UW1T61SgWrxmMfXBnD3bGp0eK6hfxxkSVZPa5d8IU0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lEqn70vEJztwRuQO/tuQjBNhaAcnYqM6nHBpc2V6y84=;
 b=aSyYuKplkPBLLGQ5MXQJNQy8lmx4FMuqQBByzg4YTmzUFj/1sbTy79UzZUoxCEsYuCWjOoNZvwEhByZboDsXHL2zw+LM63v+VTs/2HLGoOGOa34jswj/C3fVroicD4jWqgR88JoYPqNKDcKGl8TOA5rfibGpQz2sZjfrrYPjFT8=
Received: from SJ0PR03CA0138.namprd03.prod.outlook.com (2603:10b6:a03:33c::23)
 by SJ2PR12MB9239.namprd12.prod.outlook.com (2603:10b6:a03:55e::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:09:32 +0000
Received: from SJ5PEPF000001E9.namprd05.prod.outlook.com
 (2603:10b6:a03:33c:cafe::72) by SJ0PR03CA0138.outlook.office365.com
 (2603:10b6:a03:33c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.10 via Frontend Transport; Wed, 9
 Dec 2026 19:09:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E9.mail.protection.outlook.com (10.167.242.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:09:28 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:09:26 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:25 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Alvin Lee <Alvin.Lee2@amd.com>, Dillon Varone
 <dillon.varone@amd.com>
Subject: [PATCH 21/52] drm/amd/display: Add Alternate + DRR p-state strategies
 for DCN6
Date: Wed, 9 Dec 2026 14:04:09 -0500
Message-ID: <20261209190716.1867917-22-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E9:EE_|SJ2PR12MB9239:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b995a0b-59fa-45b3-e7df-08df5627f2c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|6133799003|3023799007|261009223027099003|22082099003|18002099003|261102123227099003|10067099003|261026121527099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: vkMI3gcifVBVmx1BIOE4OojIbAK4MZvm2u9eYIUBVIWECr8WtD3pwE66FqCfPL+JjG4FijQfzUYwIIytYca5AjHve2J4LRRreUphqyaeX2NchyFQEX9AywBqKRhxupkSeYSl6TSzQM+4pIGCj6tZFP00VPf6pOCDUV1glzipMJMjY2J8jdt2hv3lDvqPMyf7+3S7c4u4mKYUA5w2mKhZRpu9WtfcqWHp7aVcRUJykwqmNWEYcQVjrbbdBnI/TC9arE3lYbc4umOizrGsIcL4zsGFPs9rB2Rcf2tMCYI0dtM5YFTdNmKyB8+cY7l+H2a+M3NG+21uRd4Y20qQgJtCXMT0c7loo9d1l0CK0+YOhiQUqSTCbDwmUi+KRrdb6l8fMbKs/mMFrsWJgYiBDtMT+/Of+h9meVFF1Yj04tONGmraULnYasjiumD4TBLA2DIppyEwO4I6S/Q6HJqqEq7hmIO8HxDeQHQgc6ZsRmO/VTnOLl6TpmDMIzg3XLhPxZ83hWm34zKbZ6aaM0OPDVxi2epdSN3B0kOZcUg3f0dSUn5uBOFPOfzmeL0IpV2vBLsaxE+QYoKKPyEk0T/Q7RK66mTufkv9LvaJCN1ujDkf5nOolGyrMmPwEchU0uGKlgzcv+vm9zqecQH5okRAFFFZ5JUkG5NoUjSXjy3ZAlAhM3PVg9Cdsht+LYPmdyYlHkdjk2OZIW2XIs0L4/L/Xr1D/g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(3023799007)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026121527099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: x4Xun539hXmdC//ceUSShiVMQr4nZIDJzYks29wO4/WLAaacjpU7Bvi/+hxGyFoocQSG9m8fmt3nbYxDCeLl1s9jBvGTND68GLh+cVXkXTdklcHHNYw7XJeMThwNTTU4rgAbCWaYHsLs5R5ehMg5Hi8VDzPl7ZQ/X71eIFMoo4yUDQ7ttxOd/3gIN2pDiBPUqC/Gp3kCnOXn4hnG7uvVjuttWbGT2i4zpOajeCISPpuJJ3sMKpTDnkrABx2kLxJ1uJDwr0LSNUyhscMsdptBJdb0xf+BohdeFAXW/kUxzvOesAGehCxBvXWjv2a95odg9IZJ5nB6ovAK3eOyN+tV9xjjeh6Mlk+JWxt2vVhn1SZ/JWLpFvQeS7Arvrk6eQjDFJbLRiTCjAKD7WpQIjyO9vSQX3pYpD4ed6JQdZ4i+KTcTO8TfXhdcrWzyuKhUINc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:09:28.5436 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b995a0b-59fa-45b3-e7df-08df5627f2c3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9239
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alvin Lee <Alvin.Lee2@amd.com>

why:
DCN6 could only use the alternate p-state method when every stream used
it, so configs mixing alternate and DRR streams failed uclk p-state
support.

how:
- Add Alternate + DRR strategies for 2-4 displays, after All Alternate.
- Build the DRR meta twice from one formula: method_drr hides one
  blackout, method_drr_with_alt hides svp0 + svp1. When any stream uses
  alternate, DRR streams are validated and programmed with the latter.
- Only copy alternate planes in the alternate copy size and time
  calculations; other planes stay in blank through svp0 + svp1.
- Let the FAMS2 schedule test check alternate streams in mixed configs.
- Rename the Even-Odd strategy comments to Alternate.

Cc: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Alvin Lee <Alvin.Lee2@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../dml2_core/dml2_core_dcn6_calcs_dchub.c    |  17 ++-
 .../dml2_core_dcn6_funcs_mode_programming.c   |  22 +++-
 .../dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c |  50 +++++++-
 .../dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c | 107 +++++++++++++-----
 .../src/inc/dml2_internal_shared_types.h      |  13 ++-
 5 files changed, 166 insertions(+), 43 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
index 7b7fa428958e..95b2754724e2 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
@@ -286,11 +286,17 @@ static unsigned int calculate_ub_copy_size_per_plane_per_dpp(const struct dml2_c
 	return (unsigned int)math_ceil2(copy_width * copy_height * byte_per_pixel, 256);
 }
 
+static bool is_alternate_plane(const struct dml2_display_cfg *display_cfg, unsigned int plane_idx)
+{
+	return display_cfg->plane_descriptors[plane_idx].overrides.uclk_pstate_change_strategy ==
+			dml2_uclk_pstate_change_strategy_force_alternate;
+}
+
 /**
  * *****************************************************************************************************************************
- * calculate_alt_copy_time_us: Calculates a tight upper bound for the copy time over all planes and streams
+ * calculate_alt_copy_time_us: Calculates a tight upper bound for the copy time over all alternate planes and streams
  *
- * This function calculates a tight upper bound for the copy time over all planes and streams. This upper bound is "tight"
+ * This function calculates a tight upper bound for the copy time over all alternate planes and streams. This upper bound is "tight"
  * because it does the calculation assuming SVP0 and SVP1 cannot both overlap with prefetch (which potentially has the "most"
  * amount of bytes to copy per dst line).
  *
@@ -313,7 +319,7 @@ static unsigned int calculate_alt_copy_time_us(const struct dml2_core_calcs_calc
     for (i = 0; i < p->display_cfg->num_streams; i++) {
 		vtotal = p->display_cfg->stream_descriptors[i].timing.v_total;
 		for (j = 0; j < p->display_cfg->num_planes; j++) {
-			if (p->display_cfg->plane_descriptors[j].stream_index != i)
+			if (p->display_cfg->plane_descriptors[j].stream_index != i || !is_alternate_plane(p->display_cfg, j))
 				continue;
 			compute_pre_rec_first_hdl(p, false, i, j, &pre_first_hdl, &rec_first_hdl);
 			rec_hdl_delta = p->recout_hdl_delta[j];
@@ -491,6 +497,8 @@ void dcn6_calculate_alternate_params(struct dml2_core_calcs_calculate_alternate_
 		if (p->svp_req_limit[i] * line_time_us > svp_req_lim_us)
 			svp_req_lim_us = p->svp_req_limit[i] * line_time_us;
 		for (j = 0; j < p->display_cfg->num_planes; j++) {
+			if (!is_alternate_plane(p->display_cfg, j))
+				continue;
 			prefetch_time_us = line_time_us * p->dst_y_prefetch[j];
 			if (prefetch_time_us > max_prefetch_time_us)
 				max_prefetch_time_us = prefetch_time_us;
@@ -504,6 +512,9 @@ void dcn6_calculate_alternate_params(struct dml2_core_calcs_calculate_alternate_
 		p->max_prefetch_in_lines[i] = (unsigned int)math_ceil(max_prefetch_time_us / line_time_us);
 		for (j = 0; j < p->display_cfg->num_planes; j++) {
 			if (p->display_cfg->plane_descriptors[j].stream_index == i) {
+				/* only alternate planes are copied, the others sit in blank through svp0 + svp1 */
+				if (!is_alternate_plane(p->display_cfg, j))
+					continue;
 				calculate_swath_params(p, j, false, &swath_params);
 				p->prefetch_swaths[j] = swath_params.prefetch_swaths;
 				p->total_swaths[j] = swath_params.total_swaths;
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_programming.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_programming.c
index 0bec9baf809e..543da4209c5c 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_programming.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_programming.c
@@ -650,6 +650,18 @@ static uint8_t dml2_swizzle_mode_to_sw_swizzle_mode(enum dml2_swizzle_mode tilin
 	return sw_swizzle_mode;
 }
 
+static bool dcn6_is_alternate_in_use(const struct dml2_display_cfg_programming *programming)
+{
+	unsigned int i;
+
+	for (i = 0; i < programming->display_config.num_streams; i++) {
+		if (programming->stream_programming[i].uclk_pstate_method == dml2_pstate_method_alternate)
+			return true;
+	}
+
+	return false;
+}
+
 static void dcn6_populate_fams2_programming(const struct dml2_core_internal_display_mode_lib *mode_lib,
 		const struct dml2_display_solution *solution,
 		struct dml2_display_cfg_programming *programming,
@@ -662,6 +674,8 @@ static void dcn6_populate_fams2_programming(const struct dml2_core_internal_disp
 	const struct dml2_stream_parameters *stream_descriptor = &disp_cfg->stream_descriptors[main_stream_index];
 	const struct dml2_plane_parameters *plane_descriptor;
 	const struct dml2_pstate_meta *stream_pstate_meta = &uclk_params->stream_pstate_meta[main_stream_index];
+	const struct dml2_pstate_drr_meta *drr_meta = dcn6_is_alternate_in_use(programming) ?
+			&stream_pstate_meta->method_drr_with_alt : &stream_pstate_meta->method_drr;
 
 	struct dmub_fams2_cmd_stream_static_base_state *base_programming = &fams2_base_programming->stream_v1.base;
 	union dmub_fams2_stream_static_sub_state_v2 *sub_programming = &programming->stream_programming[main_stream_index].fams2_sub_params_v2;
@@ -738,13 +752,13 @@ static void dcn6_populate_fams2_programming(const struct dml2_core_internal_disp
 		/* drr */
 		base_programming->type = FAMS2_STREAM_TYPE_DRR;
 		sub_programming->drr.programming_delay_otg_vlines =
-			(uint8_t)stream_pstate_meta->method_drr.programming_delay_otg_vlines;
+			(uint8_t)drr_meta->programming_delay_otg_vlines;
 		sub_programming->drr.nom_stretched_vtotal =
-			(uint16_t)stream_pstate_meta->method_drr.stretched_vtotal;
+			(uint16_t)drr_meta->stretched_vtotal;
 		base_programming->allow_start_otg_vline =
-			(uint16_t)stream_pstate_meta->method_drr.common.allow_start_otg_vline;
+			(uint16_t)drr_meta->common.allow_start_otg_vline;
 		base_programming->allow_end_otg_vline =
-			(uint16_t)stream_pstate_meta->method_drr.common.allow_end_otg_vline;
+			(uint16_t)drr_meta->common.allow_end_otg_vline;
 		/* drr only clamps to vtotal min for single display */
 		base_programming->config.bits.clamp_vtotal_min = disp_cfg->num_streams == 1;
 		sub_programming->drr.only_stretch_if_required = true;
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c
index 23bd073f1889..606949794b9a 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c
@@ -28,7 +28,7 @@ static const struct dml2_pmo_pstate_strategy base_pstate_strategy_list_1_display
 		.allow_state_increase = true,
 	},
 
-	// Even-Odd
+	// Alternate
 	{
 		.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_na, dml2_pstate_method_na, dml2_pstate_method_na },
 		.allow_state_increase = true,
@@ -68,11 +68,17 @@ static const struct dml2_pmo_pstate_strategy base_pstate_strategy_list_2_display
 		.allow_state_increase = true,
 	},
 
-	// Even-Odd
+	// All Alternate
 	{
 		.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_na, dml2_pstate_method_na },
 		.allow_state_increase = true,
 	},
+
+	// Alternate + DRR
+	{
+		.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_fw_drr, dml2_pstate_method_na, dml2_pstate_method_na },
+		.allow_state_increase = true,
+	},
 };
 
 static const int base_pstate_strategy_list_2_display_size = sizeof(base_pstate_strategy_list_2_display) / sizeof(struct dml2_pmo_pstate_strategy);
@@ -102,11 +108,26 @@ static const struct dml2_pmo_pstate_strategy base_pstate_strategy_list_3_display
 		.allow_state_increase = true,
 	},
 
-	// Even-Odd
+	// All Alternate
 	{
 		.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_na },
 		.allow_state_increase = true,
 	},
+
+	// Alternate x2 + DRR
+	{
+		.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_fw_drr, dml2_pstate_method_na },
+		.allow_state_increase = true,
+	},
+
+	// Alternate + DRR x2
+	/*
+	 * No modes are lost by removing these combinations. Remove them to reduce the number of base strategies
+	 * {
+	 *	.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_fw_drr, dml2_pstate_method_fw_drr, dml2_pstate_method_na },
+	 *	.allow_state_increase = true,
+	 * },
+	 */
 };
 
 static const int base_pstate_strategy_list_3_display_size = sizeof(base_pstate_strategy_list_3_display) / sizeof(struct dml2_pmo_pstate_strategy);
@@ -136,11 +157,32 @@ static const struct dml2_pmo_pstate_strategy base_pstate_strategy_list_4_display
 		.allow_state_increase = true,
 	},
 
-	// Even-Odd
+	// All Alternate
 	{
 		.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_alternate },
 		.allow_state_increase = true,
 	},
+
+	// Alternate x3 + DRR
+	{
+		.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_fw_drr },
+		.allow_state_increase = true,
+	},
+
+	/*
+	 * No modes are lost by removing these combinations. Remove them to reduce the number of base strategies
+	 * // Alternate x2 + DRR x2
+	 * {
+	 *	.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_alternate, dml2_pstate_method_fw_drr, dml2_pstate_method_fw_drr },
+	 *	.allow_state_increase = true,
+	 * },
+	 *
+	 * // Alternate + DRR x3
+	 * {
+	 *	.per_stream_pstate_method = { dml2_pstate_method_alternate, dml2_pstate_method_fw_drr, dml2_pstate_method_fw_drr, dml2_pstate_method_fw_drr },
+	 *	.allow_state_increase = true,
+	 * },
+	 */
 };
 
 static const int base_pstate_strategy_list_4_display_size = sizeof(base_pstate_strategy_list_4_display) / sizeof(struct dml2_pmo_pstate_strategy);
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c
index 44cc7de4d8dc..2d62460c69e9 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c
@@ -630,6 +630,39 @@ static bool dcn6_all_timings_support_vactive(struct dml2_pmo_stage_optimizer *st
 	return valid;
 }
 
+static bool dcn6_all_timings_support_drr(struct dml2_pmo_stage_optimizer *stage,
+		const struct dml2_optimization_worksheet *worksheet,
+		const struct dml2_display_cfg *display_cfg,
+		unsigned int mask,
+		bool alternate_in_use)
+{
+	unsigned int i;
+
+	if (!dcn5_all_timings_support_drr(stage, worksheet, display_cfg, mask))
+		return false;
+
+	if (!alternate_in_use)
+		return true;
+
+	/* with alternate in use, FW gets the longer method_drr_with_alt stretch */
+	for (i = 0; i < display_cfg->num_streams; i++) {
+		const struct dml2_pstate_meta *stream_pstate_meta = &worksheet->uclk_pstate.stream_pstate_meta[i];
+		unsigned int max_instant_vtotal_delta = display_cfg->stream_descriptors[i].timing.drr_config.max_instant_vtotal_delta;
+
+		if (!is_bit_set_in_bitfield(mask, i))
+			continue;
+
+		if (stream_pstate_meta->method_drr_with_alt.stretched_vtotal > stream_pstate_meta->max_vtotal)
+			return false;
+
+		if (max_instant_vtotal_delta > 0 &&
+				stream_pstate_meta->method_drr_with_alt.stretched_vtotal - stream_pstate_meta->nom_vtotal > (int)max_instant_vtotal_delta)
+			return false;
+	}
+
+	return true;
+}
+
 static bool validate_pstate_support_strategy_cofunctionality(struct dml2_pmo_stage_optimizer *stage,
 		struct dml2_optimization_worksheet *worksheet,
 		const struct dml2_display_cfg *display_cfg,
@@ -689,7 +722,8 @@ static bool validate_pstate_support_strategy_cofunctionality(struct dml2_pmo_sta
 	if (vblank_count > 0 && (pmo->options->disable_vblank || !dcn5_all_timings_support_vblank(stage, display_cfg, vblank_stream_mask)))
 		return false;
 
-	if (drr_count > 0 && (pmo->options->disable_drr_var || !dcn5_all_timings_support_drr(stage, worksheet, display_cfg, drr_stream_mask)))
+	if (drr_count > 0 && (pmo->options->disable_drr_var ||
+			!dcn6_all_timings_support_drr(stage, worksheet, display_cfg, drr_stream_mask, alternate_count > 0)))
 		return false;
 
 	if (alternate_count > 0 && pmo->options->disable_alternate_memory_training)
@@ -704,6 +738,42 @@ static bool validate_pstate_support_strategy_cofunctionality(struct dml2_pmo_sta
 		&stage->func_locals->uclk_pstate_init.scheduling_check_locals);
 }
 
+static void dcn6_build_drr_meta(const struct dml2_display_cfg *display_cfg,
+	const struct dml2_ip_capabilities *ip_caps,
+	const struct dml2_pstate_meta *stream_pstate_meta,
+	int blackout_otg_vlines,
+	/* output */
+	struct dml2_pstate_drr_meta *drr_meta)
+{
+	drr_meta->common.period_us = stream_pstate_meta->nom_frame_time_us;
+	drr_meta->programming_delay_otg_vlines =
+		(int)math_ceil(ip_caps->fams2.drr_programming_delay_us / stream_pstate_meta->otg_vline_time_us);
+	drr_meta->common.allow_start_otg_vline =
+		stream_pstate_meta->vblank_start +
+		stream_pstate_meta->allow_to_target_delay_otg_vlines;
+
+	if (display_cfg->num_streams <= 1) {
+		/* only need to stretch vblank for blackout time */
+		drr_meta->stretched_vtotal =
+			stream_pstate_meta->nom_vtotal +
+			stream_pstate_meta->allow_to_target_delay_otg_vlines +
+			stream_pstate_meta->min_allow_width_otg_vlines +
+			blackout_otg_vlines;
+	} else {
+		/* multi display needs to always be schedulable */
+		drr_meta->stretched_vtotal =
+			stream_pstate_meta->nom_vtotal * 2 +
+			stream_pstate_meta->allow_to_target_delay_otg_vlines +
+			stream_pstate_meta->min_allow_width_otg_vlines +
+			blackout_otg_vlines;
+	}
+	drr_meta->common.allow_end_otg_vline =
+		drr_meta->stretched_vtotal -
+		blackout_otg_vlines;
+
+	dcn5_build_method_scheduling_params(&drr_meta->common, stream_pstate_meta);
+}
+
 static void dcn6_build_pstate_meta_per_stream(const struct dml2_display_cfg *display_cfg,
 	const struct dml2_ip_capabilities *ip_caps,
 	const struct dml2_optimization_worksheet *worksheet,
@@ -718,6 +788,8 @@ static void dcn6_build_pstate_meta_per_stream(const struct dml2_display_cfg *dis
 {
 	const struct dml2_stream_parameters *stream_descriptor = &display_cfg->stream_descriptors[stream_index];
 	const struct dml2_timing_cfg *timing                   = &stream_descriptor->timing;
+	const struct core_stream_support_info *stream_support_info =
+		&worksheet->validation_result.mode_support.cfg_support_info.stream_support_info[stream_index];
 
 	int max_det_fill_delay_otg_vlines;
 	int min_reserved_blank_otg_vlines;
@@ -879,33 +951,14 @@ static void dcn6_build_pstate_meta_per_stream(const struct dml2_display_cfg *dis
 		stream_pstate_meta->method_alternate.common.allow_end_otg_vline = stream_pstate_meta->nom_vtotal;
 
 		/* drr */
-		stream_pstate_meta->method_drr.common.period_us = stream_pstate_meta->nom_frame_time_us;
-		stream_pstate_meta->method_drr.programming_delay_otg_vlines =
-			(int)math_ceil(ip_caps->fams2.drr_programming_delay_us / stream_pstate_meta->otg_vline_time_us);
-		stream_pstate_meta->method_drr.common.allow_start_otg_vline =
-			stream_pstate_meta->vblank_start +
-			stream_pstate_meta->allow_to_target_delay_otg_vlines;
-
-		if (display_cfg->num_streams <= 1) {
-			/* only need to stretch vblank for blackout time */
-			stream_pstate_meta->method_drr.stretched_vtotal =
-				stream_pstate_meta->nom_vtotal +
-				stream_pstate_meta->allow_to_target_delay_otg_vlines +
-				stream_pstate_meta->min_allow_width_otg_vlines +
-				stream_pstate_meta->blackout_otg_vlines;
-		} else {
-			/* multi display needs to always be schedulable */
-			stream_pstate_meta->method_drr.stretched_vtotal =
-				stream_pstate_meta->nom_vtotal * 2 +
-				stream_pstate_meta->allow_to_target_delay_otg_vlines +
-				stream_pstate_meta->min_allow_width_otg_vlines +
-				stream_pstate_meta->blackout_otg_vlines;
-		}
-		stream_pstate_meta->method_drr.common.allow_end_otg_vline =
-			stream_pstate_meta->method_drr.stretched_vtotal -
-			stream_pstate_meta->blackout_otg_vlines;
+		dcn6_build_drr_meta(display_cfg, ip_caps, stream_pstate_meta,
+			stream_pstate_meta->blackout_otg_vlines,
+			&stream_pstate_meta->method_drr);
+		/* alternate streams block both channels in turn, so the blank must outlast svp0 + svp1 */
+		dcn6_build_drr_meta(display_cfg, ip_caps, stream_pstate_meta,
+			(int)(stream_support_info->alternate_svp0_dst_lines + stream_support_info->alternate_svp1_dst_lines),
+			&stream_pstate_meta->method_drr_with_alt);
 
-		dcn5_build_method_scheduling_params(&stream_pstate_meta->method_drr.common, stream_pstate_meta);
 		dcn5_build_method_scheduling_params(&stream_pstate_meta->method_alternate.common, stream_pstate_meta);
 	}
 
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h
index 0e250610c4c7..792e225b8fff 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h
@@ -438,6 +438,12 @@ struct dml2_pstate_per_method_common_meta {
 	double period_us;
 };
 
+struct dml2_pstate_drr_meta {
+	int programming_delay_otg_vlines;
+	int stretched_vtotal;
+	struct dml2_pstate_per_method_common_meta common;
+};
+
 struct dml2_pstate_meta {
 	bool valid;
 	double otg_vline_time_us;
@@ -482,11 +488,8 @@ struct dml2_pstate_meta {
 		int pmfw_throttle_delay_otg_vlines; // PMFW time it takes to throttle other clients + assert DF P-State allow
 		struct dml2_pstate_per_method_common_meta common;
 	} method_alternate;
-	struct {
-		int programming_delay_otg_vlines;
-		int stretched_vtotal;
-		struct dml2_pstate_per_method_common_meta common;
-	} method_drr;
+	struct dml2_pstate_drr_meta method_drr;
+	struct dml2_pstate_drr_meta method_drr_with_alt;
 };
 
 /* mask of synchronized timings by stream index */
-- 
2.43.0

