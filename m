Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B53606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ww39ajES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3C5C10FCD9;
	Tue,  1 Dec 2026 20:26:44 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012044.outbound.protection.outlook.com
 [40.107.200.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B18310FCC6
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LG4Ri+Y1SQBvO62frEofl1Qag+m4NK/HtIvCwv0+0ZnuqRTqB2V1hmWZnnrDuEeBpE6vyLJEKrw/qzpvl1N/c8WZnI0KFoB8Z7IUqarPiOM9qOwMwQYeQOhvz3FJSvvkaYnCTl2GrCNIdSrMkW9gK8grSpyc6TdP9d8fxWmYZspCn2B/K8OsOiDBe0NQf6SEGVtFhLJ/4If5ZdZa4JmrktyqF6LjypBftfEnyh9hAgx9PlRRSilpwfi1gSoDqBKaXK1L9aF9P9IMrU5Sq1XiS+v0Lkb74gVoXAWJYCs2qbBMghks0YndsPcoSp8WZE5K39P74wcSKyT4StmZnbmFVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=StHxSHKOEa/BCqYmF6o1BICVwp2OBWpJBiDJQcALMd0=;
 b=oBdMzoCrYF5LfGMQwFc4uw06qcXJDST4ozAJn9pJuVPmtZrY9HlaT2gmj04QAWrLStqUphptS3dKSBgdHQq7uvw1GBQjAdKSpsACbV5aYTXyIAM/MtlC5HwnqmNfqnp6ZGFC2lZFEdqSf8Up2vwnLC0Mu+IBQg6X00bLuqQU3wBDMwLp9SvgSWv04ScoDRYuvfOf/EfTGpvlCOOar5NCJ9z02zjQjK3OmxsQ2duG9uqxRc4HNsaE7X9hI0VjAko3wqmEZxY7ErpVT5SAq9Zw6k4HvFtlaBMrs/NQ1G++cfqsoEI+eYLQnySZYcz23IWUYGrt1o9XNBfWXnjJ0c7Q5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=StHxSHKOEa/BCqYmF6o1BICVwp2OBWpJBiDJQcALMd0=;
 b=Ww39ajESGHDx/dp9DCmw1d1RBXkatQYoVACwLr6TMbxQgCo6+SnvmzEWSqTOIulDwADMp+C/s2Cg2b7Mgr0Lg2lfpkYJhZdhhlvh7oUu4hoJMvQa2IZ3DNYgrEXeyIrVRILMbo3hwRBgaMrgQGh9P8j2i4VqYwzFajJSGPGQXbY=
Received: from DS1PR06CA0026.namprd06.prod.outlook.com (2603:10b6:8:23e::18)
 by BY5PR12MB4036.namprd12.prod.outlook.com (2603:10b6:a03:210::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:26:31 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::a4) by DS1PR06CA0026.outlook.office365.com
 (2603:10b6:8:23e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:30 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:24 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Wenjing Liu
 <wenjing.liu@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 07/30] drm/amd/display: Account for downspread and DFS in
 clock validation
Date: Tue, 1 Dec 2026 15:22:41 -0500
Message-ID: <20261201202451.463794-9-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|BY5PR12MB4036:EE_
X-MS-Office365-Filtering-Correlation-Id: 00bb4b6e-587a-43b1-c72a-08df4fe9623c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|5023799004|11063799006|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: JSypyJ7pX8eFl70TotWikUBrgKm2IH/v24I6VuhMRVYWESqKvhOPne6ZAEfBDKENTZlm6LVaQm7WzSOT56ThSXVkFcA0zyl33XDeEj9nEgoGqp9e5fkTBnxyIdCT2q4/IuBlWPldTm28140BCHJdLny8wBs1d0jjdvUpi8zsly/Pbk9hVzOLzwB/isDQnwPfBZGh30i455JFGZgIVcGmoLq50FCIEsFzyv2bW9gGwfSU/htLZPd0tPKhxrqOw30AIdz2cg5YWOtNeXBt7uZ8wbXQlCcUyNOEmEfcTi2EHWBIa/zGOEmKqLj8LHYO5552q+So8f3p1idBDtrz2RPN9CvMEYzXVLHvrzL+KIHNOH5SgU0YQuqxIgnjN9q+8sEU7PxF6qEvC8XVS2xJLmcGm0VbFN4p4G6yWPlS9dVb5aiSlXvL8KnEJFz2bulGVnoREckdcGYXq+pA+8PxqqUke048WqqEylA0SFlZKCYdcjcCmNy5x+0oq1vP0BMDXxyHPT+mKng3E7BqMdLd/Uw2xQ6YmYOEBNCCiERsO4kzLed0ED5wz2/SS6fosoLsnNQVdPh3Cf0KC+506mJ4z78jrO6f8rT/rLtA8LmfyXbSR8T+1FFcfjzdjxQHGna5lN5fK/987ChSLMPdCzql4IiOG+LsfNEBVZIxhMBeim8LTyg=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cu8gGrNG53no8G2qTezDT3clBE8bQ2Yg1RBEdOcj2EmAze3zRHhvVUMdUMDuR/TnPYILan2X+1oWCDPCVAi7W4o6RcACCCpxrlHMLXQlYB9emSKa0INyVZ02+mWm0hdGdlhYAcGPxwJUFojute1zjMXk9BrBrDCEMOZcuU5OpPOEboAk7ZS9o+vtcG1xvrva9EgNEJUaCAa1J4pDKqA3PUoq8jGHEIP4WXRJbj3VxuBIPekDU6JCqtOkUSNmISAmgvONRydeYhgiBG3aMh9y72wrEksqKimRPYqotqodgBvTlOMlJkVcH88H4UrftVYp652rTjg63BKf6ISk39Tw/OWAsIS8kuXMtqG5V1vb9UTPWE5GPdwg3T277nvlr00qJB1no866/Featnwz4UDHCB+/wp5XBik8MlSDy8kYBjO65oO6iDWQZQxotU+GBznL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:30.3473 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00bb4b6e-587a-43b1-c72a-08df4fe9623c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4036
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

From: Ilya Bakoulin <Ilya.Bakoulin@amd.com>

[Why]
ODM selection can choose a combine factor that fails the final DISPCLK
check when downspread raises the clock requirement above the limit.
Clamping ramp margin to a cap between DFS steps can also round the
request up past the cap even when the mandatory clock fits.

[How]
Use the highest supported DFS step for the DCN6 ramp-margin clamp and
account for downspread when passing that ceiling to ODM selection.
Preserve the final check for mandatory clock requirements. Derive the
DISPCLK ceiling from the highest DFS step at or below the clock
table's maximum DISPCLK, floored to whole kHz.

Account for downspread in the DCN5 DISPCLK, DPPCLK, and DSCCLK limits.

Cc: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Ilya Bakoulin <Ilya.Bakoulin@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 .../dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c | 43 +++++++++++++++----
 .../dml2_core_dcn5_funcs_mode_support.c       | 11 +++--
 .../dml2_core_dcn6_funcs_mode_support.c       |  5 +--
 .../src/inc/dml2_internal_shared_types.h      |  1 +
 4 files changed, 46 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c
index 43ee8a0b21b3..2817340a0586 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c
@@ -14,6 +14,29 @@ static double cga_dcn6_add_overhead_percent(double clk, double overhead_percent)
 	return clk * (1 + overhead_percent / 100.0);
 }
 
+static double cga_dcn6_scaled_vco_mhz(const struct dml2_clock_granularity_adjuster *adjuster)
+{
+	return math_floor2(adjuster->dispclk_dppclk_vco_speed_mhz, CLOCK_UNIT_GRANULARITY) *
+			DFS_DIVIDER_RANGE_SCALE_FACTOR;
+}
+
+static unsigned int cga_dcn6_max_dfs_dispclk_khz(const struct dml2_clock_granularity_adjuster *adjuster,
+		unsigned int max_dispclk_khz)
+{
+	unsigned int scaled_vco_khz;
+	unsigned int divider;
+
+	if (adjuster->dispclk_dppclk_vco_speed_mhz == 0.0)
+		return max_dispclk_khz;
+
+	scaled_vco_khz = (unsigned int)(cga_dcn6_scaled_vco_mhz(adjuster) * 1000.0 + 0.5);
+	/* The reported DFS clock is floored to kHz. Find the smallest divider
+	 * for which the exact clock is strictly below max_dispclk_khz + 1.
+	 */
+	divider = scaled_vco_khz / (max_dispclk_khz + 1) + 1;
+	return scaled_vco_khz / divider;
+}
+
 static double cga_dcn6_calculate_refclk_mhz(const struct dml2_clock_granularity_adjuster *adjuster,
 		const double *clks_mhz, unsigned int count)
 {
@@ -40,11 +63,11 @@ static double cga_dcn6_calculate_actual_dispclk_mhz(const struct dml2_clock_gran
 	dispclk_with_downspread_mhz = cga_dcn6_add_overhead_percent(dispclk_mhz, adjuster->dcn_downspread_percent);
 	dispclk_with_ramp_margin_mhz = cga_dcn6_add_overhead_percent(
 			dispclk_with_downspread_mhz, adjuster->dispclk_ramp_margin_percent);
-	if (dispclk_with_downspread_mhz <= adjuster->max_dispclk_mhz &&
-			dispclk_with_ramp_margin_mhz > adjuster->max_dispclk_mhz)
-		/* when dispclk with ramp margin is slightly over max, clamp the ramp margin to the max dispclk */
-		return math_floor2(adjuster->max_dispclk_mhz, CLOCK_UNIT_GRANULARITY);
-	else if (dispclk_with_downspread_mhz > adjuster->max_dispclk_mhz)
+	if (dispclk_with_downspread_mhz <= adjuster->max_adjusted_dispclk_mhz &&
+			dispclk_with_ramp_margin_mhz > adjuster->max_adjusted_dispclk_mhz)
+		/* Clamp optional ramp margin to the highest reachable DFS clock. */
+		return adjuster->max_adjusted_dispclk_mhz;
+	else if (dispclk_with_downspread_mhz > adjuster->max_adjusted_dispclk_mhz)
 		return math_floor2(dispclk_with_downspread_mhz, CLOCK_UNIT_GRANULARITY);
 	else
 		return math_floor2(dispclk_with_ramp_margin_mhz, CLOCK_UNIT_GRANULARITY);
@@ -63,8 +86,7 @@ static double cga_dcn6_adjust_to_dfs_clock_value_mhz(const struct dml2_clock_gra
 		/* There are cases when a clock is not needed */
 		return 0;
 
-	vco_speed_scaled_mhz = math_floor2(adjuster->dispclk_dppclk_vco_speed_mhz, 0.001);
-	vco_speed_scaled_mhz *= DFS_DIVIDER_RANGE_SCALE_FACTOR;
+	vco_speed_scaled_mhz = cga_dcn6_scaled_vco_mhz(adjuster);
 	vco_divider = vco_speed_scaled_mhz / clk_mhz;
 	vco_divider = math_floor(vco_divider);
 	adjusted_clock_mhz = vco_speed_scaled_mhz / vco_divider;
@@ -137,11 +159,16 @@ static double cga_dcn6_adjust_dcfclk_deepsleep_mhz(const struct dml2_clock_granu
 
 static void cga_dcn6_initialize(const struct dml2_cga_initialize_in_out *in_out)
 {
+	const struct dml2_clk_table *dispclk = &in_out->soc_bb->clk_table.dispclk;
+
 	in_out->adjuster->dcn_downspread_percent = in_out->soc_bb->dcn_downspread_percent;
 	in_out->adjuster->dispclk_dppclk_vco_speed_mhz = in_out->soc_bb->dispclk_dppclk_vco_speed_mhz;
 	in_out->adjuster->dispclk_ramp_margin_percent = in_out->ip->dispclk_ramp_margin_percent;
+	in_out->adjuster->max_adjusted_dispclk_mhz =
+		cga_dcn6_max_dfs_dispclk_khz(in_out->adjuster,
+				dispclk->clk_values_khz[dispclk->num_clk_values - 1]) / 1000.0;
 	in_out->adjuster->max_dispclk_mhz =
-		in_out->soc_bb->clk_table.dispclk.clk_values_khz[in_out->soc_bb->clk_table.dispclk.num_clk_values - 1] / 1000.0;
+		in_out->adjuster->max_adjusted_dispclk_mhz / (1.0 + in_out->soc_bb->dcn_downspread_percent / 100.0);
 }
 
 void cga_dcn6_create(struct dml2_clock_granularity_adjuster *adjuster)
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c
index b9aef66d722d..8cfa0f712ad4 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c
@@ -2485,6 +2485,11 @@ static void dcn5_ms_get_stream_support_info(const struct dml2_display_cfg *displ
 	DML_LOG_VERBOSE("DML::%s: vblank_reserved_time_us = %u\n", __func__, out->vblank_reserved_time_us);
 }
 
+static double dcn5_ms_subtract_dcn_overhead_percent(double clk, const struct dml2_utm_soc_bb *utm_soc_bb)
+{
+	return clk / (1.0 + utm_soc_bb->dcn_downspread_percent / 100.0);
+}
+
 static void dcn5_ms_setup_mode_lib_constants(struct dml2_core_calcs_mode_support_ex *in_out_params)
 {
 	struct dml2_core_internal_display_mode_lib *mode_lib = in_out_params->mode_lib;
@@ -2503,9 +2508,9 @@ static void dcn5_ms_setup_mode_lib_constants(struct dml2_core_calcs_mode_support
 			sizeof(struct dml2_core_internal_mode_support));
 	mode_lib->ms.use_legacy_dsc_delay_formula = mode_lib->ip.use_legacy_dsc_delay_formula;
 	mode_lib->ms.num_active_planes = display_cfg->num_planes;
-	mode_lib->ms.max_dispclk_freq_mhz = (double) utm_soc_bb->max_dispclk_khz / 1000;
-	mode_lib->ms.max_dscclk_freq_mhz = (double) utm_soc_bb->max_dscclk_khz / 1000;
-	mode_lib->ms.max_dppclk_freq_mhz = (double) utm_soc_bb->max_dppclk_khz / 1000;
+	mode_lib->ms.max_dispclk_freq_mhz = dcn5_ms_subtract_dcn_overhead_percent((double) utm_soc_bb->max_dispclk_khz / 1000, utm_soc_bb);
+	mode_lib->ms.max_dscclk_freq_mhz = dcn5_ms_subtract_dcn_overhead_percent((double) utm_soc_bb->max_dscclk_khz / 1000, utm_soc_bb);
+	mode_lib->ms.max_dppclk_freq_mhz = dcn5_ms_subtract_dcn_overhead_percent((double) utm_soc_bb->max_dppclk_khz / 1000, utm_soc_bb);
 
 	DML_LOG_VERBOSE("DML::%s: --- START --- \n", __func__);
 	DML_LOG_VERBOSE("DML::%s: num_active_planes = %u\n", __func__,
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
index bd81e02e462f..290557d87b0d 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
@@ -860,7 +860,6 @@ void dcn6_ms_calculate_odm_mode(
 {
 	const struct dml2_display_cfg *display_cfg = ctx->display_cfg;
 	const struct dml2_core_ip_params *ip = ctx->ip;
-	const struct dml2_utm_soc_bb *soc_bb = ctx->soc_bb;
 	struct dml2_core_internal_mode_support *inputs = states;
 	struct dml2_core_internal_mode_support *outputs = states;
 	const struct dml2_stream_parameters *stream;
@@ -880,7 +879,7 @@ void dcn6_ms_calculate_odm_mode(
 				stream->output.output_format,
 				stream->output.output_encoder,
 				stream->overrides.odm_mode,
-				((double) soc_bb->max_dispclk_khz / 1000),
+				ctx->clock_adjuster->max_dispclk_mhz,
 				inputs->RequiresDSC[k], // DSCEnable
 				totalNumberOfActiveDPP,
 				ip->max_num_dpp,
@@ -1176,7 +1175,7 @@ bool dcn6_ms_check_dispclk_and_dppclk_support(
 	struct dml2_core_internal_mode_support *outputs = states;
 
 	DML_LOG_FUNC_ENTER();
-	outputs->support.DISPCLK_DPPCLK_Support = (inputs->RequiredDISPCLK <= ((double) soc_bb->max_dispclk_khz / 1000))
+	outputs->support.DISPCLK_DPPCLK_Support = (inputs->RequiredDISPCLK <= ctx->clock_adjuster->max_adjusted_dispclk_mhz)
 			&& (inputs->GlobalDPPCLK <= ((double) soc_bb->max_dppclk_khz / 1000));
 
 	DML_LOG_DEBUG_BOOL(outputs->support.DISPCLK_DPPCLK_Support);
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h
index 3f51c26dc238..d64705b9f976 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/inc/dml2_internal_shared_types.h
@@ -163,6 +163,7 @@ struct dml2_clock_granularity_adjuster {
 	double dispclk_dppclk_vco_speed_mhz;
 	double dispclk_ramp_margin_percent;
 	double max_dispclk_mhz;
+	double max_adjusted_dispclk_mhz;
 	void (*initialize)(const struct dml2_cga_initialize_in_out *in_out);
 	double (*adjust_dispclk_mhz)(const struct dml2_clock_granularity_adjuster *adjuster, double dispclk_mhz);
 	void (*adjust_dppclks_mhz)(const struct dml2_clock_granularity_adjuster *adjuster, unsigned int count,
-- 
2.56.1

