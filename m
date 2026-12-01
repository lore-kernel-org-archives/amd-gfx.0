Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E918606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JrU98sZt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3AC810FCE9;
	Tue,  1 Dec 2026 20:27:07 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010022.outbound.protection.outlook.com [52.101.56.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93A4910FCE4
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kj3llB0HCtZdIc7aDjqhs29odtdyGz+YByvlVFyYK1QFls2/pk7iFr59UnX+5kiIxgtPg8OoW8kDk938ZDjo7zTfJYpwbkNAIq2SS8lm70/yf9vnVbG1/duFojea7quwb4fyCNZEgN+zdzUnUiBq/GAW6DISUc0+ttAftBdCHgP1KZGQ8pgfoHZZY01S9Vdv0GB04JxoCNC9S2mHHn4VsRfx9ubGgBZ0LK7PDV+nMGXMIYoCfzIYO0Febs9ZA3dlUQsGiBs0UzkmD8x0+jq8J93Ft/ShjBWN7Xe13TpyhN2gz6L10LCd/GwMk7PDtwJaRDWv8jW8qi5qKUkHDz40Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ZQSZa3RWYLFd4LWxYa4k9j8m8/FHBpeNnn7aJ92ArA=;
 b=Cj81OA9HIOCg8WfVFXltAs3krpA7yryyaJz7w2mcFIuWK+RQAICyFu7rA8H8X4WRrgPTgRMZVPPVXms47icS7CpuZ9AJFBvhWZsYwaajwUL87WjAJf2AEPTgODOfQXybHfMk2WqHxWpyCaLDVdneQ21ja5gjLtfejIUITqA0pBXkPlTLwYTdOKQBJ+fJWgTMyJY2KJWomhWM9nLqycO/pbmdgFEVv7RvNWaogprkr5UOzSjPZekLvJeLXYGUsbMtxjJaJxkLEZbyN9W2bKf5sr/09/PmAeYfXaZkH4G07H6gTZLNRR4rWGwVAZSJAUh+EzBS9/4jQj2OqBdej8kffw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ZQSZa3RWYLFd4LWxYa4k9j8m8/FHBpeNnn7aJ92ArA=;
 b=JrU98sZt0AQTiGlx2/s5Yab2V885R1U5Yunx6N9up7fTEe3O3+CyWZTRNrk/SAjqGxpkG4HOV7HNNWW/wOnFs/TW6FI/4xbEHFNVnwhky4WrEhdFruCXWbfnTpwNe9TaViA6rzpFSXf7PtCeZpyYgwjp04biUrU0U0DHOpBbddY=
Received: from DS1PR06CA0018.namprd06.prod.outlook.com (2603:10b6:8:23e::10)
 by PH8PR12MB6939.namprd12.prod.outlook.com (2603:10b6:510:1be::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 20:26:49 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::1c) by DS1PR06CA0018.outlook.office365.com
 (2603:10b6:8:23e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:48 +0000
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
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:47 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:31 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, George Zhang <george.zhang@amd.com>
Subject: [PATCH v2 16/30] drm/amd/display: cover gamma 2.4 and 2.6 on the wide
 curve
Date: Tue, 1 Dec 2026 15:22:50 -0500
Message-ID: <20261201202451.463794-18-george.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|PH8PR12MB6939:EE_
X-MS-Office365-Filtering-Correlation-Id: 991c68e7-2cc0-40e1-49b2-08df4fe96cb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|10067099003|11063799006|56012099006|261021123027099003|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: G0KfS6rVnws5ynBj6W0EQLGMEwCr9KqwRlEyHpuDV/qgz9/H73OwUj7Z/qkmTA2oxABSyPtXC6XdeIt/ea18FCJ2i9Y00xl7ksEdiZahyvlXAf8EE5TMc4QmF7M3rYz1HF8lAJuE4/vzsYHnLhtFbe6agSmsy1zvw0E84MKv8ZSm0ixZD8xm+Vi0KdO3hW98Nl2icbxjkgybV+62P1AKuqVBTABX7U53TsfdJEQEoDfYxTO62ceqoIla9qBSEOVR40er5alTIdUH3RPih6c0tx+3BV35mClB9x+jDcPtA+55LJq7iXKyEoNQy3mCFisq4BZvKn+f0+eakIBtuPa+ciSn47M1qjkVLXMb3tHZwmLJXlM/q+tA0QIaWnRTNAnJij9oBZ9DiJrzWsp+BRAZs+g0Xd2wIGUFWAnCJgsr9iPEMb8pky+Fn92O1RLI3CwmxJA96xOTAuLCc1uS16Iyts4LaB9FpjuN9tgZ42wt8IhCIOACKTGBwRWEf9t1mXLGPPtfNNINWIK+APFeKDbtMXSri14dFSF/I28sZYKDYmuiMRrj97TU7Z0k8LgGisROPhAa/ZIx7hY6AFLQ/cxyO5xc/eQMfWJgISayMTfrT3COigS5aRtuMn83w/yek5q4WUNwixtT9n0GnBhMupxLZ9MaEqho5WG7Vo59J31f/i4=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(10067099003)(11063799006)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: g4m8LRhdmseyYroyzSUGvXwJhmWqD4hiBgxKaY8smmW6DprOZFQVOWZWP75BHKHPENZRqZnpNzzN5cyHqNBXW5nghf0aC0KtKiRh7rYMByVztcNln4HyBSCOteN3nQFpKoy4No5BeA6K+bqzIC7cLewaSy91ymq+nnzHKi5BN9FBk4Zz20rAh3dnBJI22kZgAlJWZ31aqYm6/uFB5I9owFAkDsY6Qk44vW4zftarPobrydCLDZvsqOYlmWmXytuFyu6NAoHpiMzbquam5ehsItOJuOAUFRK7bJbsHOgzJk51Lv5AG28PPknhsDSyCK8tdv+zmSPgrOoONHCLN6WTRvzAiBcS1ocRhYyJYSCjEHIIesh4vn5z5Yyk8ousfJShTQ/RjQy3IApkWxz3rb81oNc21ba0Y25h8yUxWza/MiosbQ0Eqij7aR2r5iKtcXSj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:47.9407 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 991c68e7-2cc0-40e1-49b2-08df4fe96cb9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6939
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

From: Harry Wentland <harry.wentland@amd.com>

cm3_helper_translate_curve_to_hw_format() puts PQ, gamma 2.2, and HLG
on 32 regions from 2^-25 to 2^7. Gamma 2.4 and 2.6 used the other
layout, 12 regions from 2^-12 to 2^0.

cm_helper_translate_curve_to_hw_format() has the same split, for PQ
and gamma 2.2 only. DCN 2.0, 2.01, 2.1, 3.0, 3.01, 3.1, and 3.14
program the plane shaper through dcn20_set_shaper_3dlut(), which calls
that helper. The same helper also programs stream output regamma on
DCN 1.0, output gamma and the blend LUT on DCN 2.x, the DCN 3.0
writeback (DWB) path, and the stream shaper on DCN 3.0 and 3.2.

The inverse curve is the shaper, and its input is linear light from
degamma. A 10-bit code v becomes (v/1023)^g. That is below 2^-12 for
v = 1..31 at gamma 2.4 and v = 1..41 at gamma 2.6, so those codes come
back as 0. On a gray ramp the round trip then misses the IGT bracket
of 13. Gamma 2.4 needs a bracket of 33 and gamma 2.6 needs 41. Gamma
2.2 already uses the wide curve and its round trip is exact.

Use the 32-region curve for gamma 2.4 and 2.6 in both helpers. Its low
end is 2^-25, which covers those dark codes. On DCN 4.0.1 the gamma
2.4 round trip is exact and gamma 2.6 is off by one 10-bit code, so
the original bracket of 13 passes. Only the DCN 4.0.1 plane shaper
path was tested; the DCN 1.x, 2.x and 3.x paths listed above were not.

Cc: Alex Hung <alex.hung@amd.com>
Signed-off-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/dc/dcn10/dcn10_cm_common.c | 4 +++-
 drivers/gpu/drm/amd/display/dc/dcn30/dcn30_cm_common.c | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_cm_common.c b/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_cm_common.c
index 502a2d9b155f..6b3cc0d81e34 100644
--- a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_cm_common.c
+++ b/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_cm_common.c
@@ -355,7 +355,9 @@ bool cm_helper_translate_curve_to_hw_format(struct dc_context *ctx,
 	memset(lut_params, 0, sizeof(struct pwl_params));
 	memset(seg_distr, 0, sizeof(seg_distr));
 
-	if (output_tf->tf == TRANSFER_FUNCTION_PQ || output_tf->tf == TRANSFER_FUNCTION_GAMMA22) {
+	if (output_tf->tf == TRANSFER_FUNCTION_PQ || output_tf->tf == TRANSFER_FUNCTION_GAMMA22 ||
+		output_tf->tf == TRANSFER_FUNCTION_GAMMA24 ||
+		output_tf->tf == TRANSFER_FUNCTION_GAMMA26) {
 		/* 32 segments
 		 * segments are from 2^-25 to 2^7
 		 */
diff --git a/drivers/gpu/drm/amd/display/dc/dcn30/dcn30_cm_common.c b/drivers/gpu/drm/amd/display/dc/dcn30/dcn30_cm_common.c
index eb299f7f9c41..8a76e985d359 100644
--- a/drivers/gpu/drm/amd/display/dc/dcn30/dcn30_cm_common.c
+++ b/drivers/gpu/drm/amd/display/dc/dcn30/dcn30_cm_common.c
@@ -133,6 +133,8 @@ bool cm3_helper_translate_curve_to_hw_format(struct dc_context *ctx,
 	memset(seg_distr, 0, sizeof(seg_distr));
 
 	if (output_tf->tf == TRANSFER_FUNCTION_PQ || output_tf->tf == TRANSFER_FUNCTION_GAMMA22 ||
+		output_tf->tf == TRANSFER_FUNCTION_GAMMA24 ||
+		output_tf->tf == TRANSFER_FUNCTION_GAMMA26 ||
 		output_tf->tf == TRANSFER_FUNCTION_HLG) {
 		/* 32 segments
 		 * segments are from 2^-25 to 2^7
-- 
2.56.1

