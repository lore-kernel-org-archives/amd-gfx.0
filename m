Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB419606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KWxJUafG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 656781125CB;
	Wed,  9 Dec 2026 19:11:16 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012058.outbound.protection.outlook.com [52.101.48.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C0811125C4
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lx6ycglyYPBs/WpbPe5btdH/ZtiRw8sT38FCJNRhqtN6KRwqVxOF+fugoy7CtDCBDGalru76mShYcv9NAGxMQrr+6TbRyhPv2/vTJ/+Ur4/dcyiKy9jHrQjf+L7Vnf+uiHZq/Jq04k/TrcvAJGX3+guP7cy75s9dFzPzk2ZX/sRcdz4iTloiJSBjWL/LZGvInT06Ifk2Q0TM3LvYyB3VZdsGTSO1i5CxsVjOs4pe6nW7BhvqhjT06pfd4Q0LasweY9+jVIr7vPtrmoJxc0BfEziQ76FrR1G4gUkvsz7vhmneEWGvCnbfD4mZMjGXMIC/2tAckuha0aZRmQ0ZKyizcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6kWHKXOe+LmlqQR9SCmZDkRcwfZjHzdkyB/xaiIcGMs=;
 b=N4P+0BUXjPgmXy7p6guwe2gUIoHRwmn5qqF6BC7aPt4lfRceeJ162v/ZODyfw59kuZHSfWaKjLd63nVgBi01q/oz4DwItnmK8kJiwfViJP3/mNR4Y52KhSaxZ6XQhDhwH/oNd/RRXhRT75vFULFlRf/6+s+tkhCNN4FMbDHEZdIxkx8Tlk3cgcgu6azlyftWiz7M+am7O9zEVY+Ef0MC0iOOQ13c7GRc6fR8ku82NgFp5cZeqt9m4Sg/Uu2zw7yq25wCBzlpGDNcMy6lVNPLJPcnF/ySgLqSZ6eHYpMgvavjkKbgMxKmXxEDP8iUtlaAnFf0NulL3VG8fc8ZVlykIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6kWHKXOe+LmlqQR9SCmZDkRcwfZjHzdkyB/xaiIcGMs=;
 b=KWxJUafGSN6LbwqvlMNEiHNFnYfzz4Lx/CtLmg/1Nrvk7QPcFyWK5oEw+5tZ15MPKLKxXADrvOVXKjPXGCDsuRzPUAqfmfzvQcxACCdnc2R9ywiDT4MdSmV45EktNG1tbpcTJCGsBjV0l+mbSgJamcm6TvCjdVdkC8lCrsGc21Y=
Received: from PH7P220CA0152.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:33b::10)
 by SN7PR12MB8770.namprd12.prod.outlook.com (2603:10b6:806:34b::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:11:06 +0000
Received: from SJ1PEPF000026C9.namprd04.prod.outlook.com
 (2603:10b6:510:33b:cafe::51) by PH7P220CA0152.outlook.office365.com
 (2603:10b6:510:33b::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:11:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C9.mail.protection.outlook.com (10.167.244.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:06 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:56 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:56 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:55 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Deshui Guo <deshui.guo@amd.com>, Charlene Liu
 <charlene.liu@amd.com>
Subject: [PATCH 48/52] drm/amd/display: Add set_low_power_state for DCN315
 clk_mgr
Date: Wed, 9 Dec 2026 14:04:36 -0500
Message-ID: <20261209190716.1867917-49-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C9:EE_|SN7PR12MB8770:EE_
X-MS-Office365-Filtering-Correlation-Id: 62683eed-dcd2-40fc-e758-08df56282d30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 01FtjHAEU1Fi4zFW0VXK8TNvZhj0BloFWGOrlVbKuIH25CdKLOkSq24g8PXCHR4H23qmm++/wFzL5Affg3F1sX8OS8etw1V3HKXYZRtgZPwr2H9tBSV0v47+l8FweZykLusKJASkwEaGEN23xqzZ9bH9gTsZ3pv2vHXJNmFMX6X7tHeR2SA4zkjaJEhDvRMSGAFeuJBU9oxPYpoQ6L+CoTp14k3mjMzJVBzFeC4P9wPGL1ZZ5Ogc3LskjI+U8GKaDEp5lQQJrjycX2hwbhGOxkYklGuuBrNpOxntQ1waiEyNH36LA8ZnAn5EvUajzzO48myEYgVCcyrrLhJvp4xCOhPnH5DDdcevRhezxDkxwGJqUFIECZuQk+G9BwXf3avu1YTXCDtZQGJZ0E0XL5gZrQtjnpMMSkgZedDdbghQtKJHRFRGYVrX48zX+fdSi9PikQewQgnta0y+f/gybB+rF+bRo+rfdV11DRtCpmIxbX0g1cCbKeHOP/JeQ9ZEo8Qaltw8EurXlCraxVL3ONo5zUB9dbcfdE5KkXC/JT28WyZcX7zEFR3tn8NBzMVRYK4pdeZebVjYDSemU1SMauBhcSCLPApkgDc1W7b1XJAv0Yop9LxD47nHQbmry9NDth9f/BiNjus8TwGw5vClKLm7PucmCtPeK2O8FZeX4rQYcdx0KruNPf50hQ6683lW2BiaS3dA2pJIAqOhawjiHZSPyA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pYSs/k3PKUIXFf6w5Nts+5FHch3/N30A3Ii8yEs2OZQiWyMkJK+waRQyR2BeLkIDfgxeLum85rYiV8QnCpuHwALX4oSgvacrCAJfI0gIiaf6Qa49f09jZzFOy3JSAX67csOlLmkZaLDICLIuhCcEGamAQPtYJo6gsdQsMa9Psetrs8wa5f3kvkLbOzKjqzcxCqcR3QAYL+wYx4ab8AZT75aETPoZLrVYWSc2FenqoUVK+rSx72ik52RFmBR7uKOmSNpXig71UK7KdmiYde3UxqkyAnQZnf7LWkkZ8GWo4W39TbnqgvvyonM3As6q/mS2xVN1EoBCyPArmNobpMdFg3SYAoDgdG4aIocIPdnEaDvPkCN2TlnKn6J3mKAtOUu3t9D4GA4kPe5GGB/zB5x9K5/T0TLUM+8CcRBVZtPpAUtp4oQK11WQ5yaZFaqOf507
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:06.5920 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 62683eed-dcd2-40fc-e758-08df56282d30
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8770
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

From: Deshui Guo <deshui.guo@amd.com>

[WHY]
DCN315 clk_mgr does not implement set_low_power_state, while DCN31,
DCN35 and DCN42 do. When power_down_on_boot runs with no active
display (e.g. the 30s power down timeout when the iGPU drives no
display), the clk_mgr low power hook is skipped and PMFW is never
told that display is idle. The idle optimization is only sent from
update_clocks, which does not run without a commit.

[HOW]
Add dcn315_set_low_power_state, aligned with the DCN31 version and
the existing safe_to_lower path in dcn315_update_clocks: when there
is no active display and the state is not already low power, send
SetDisplayIdleOptimizations and mark pwr_state as low power. The
existing update_clocks path restores mission mode when a display
becomes active.

Cc: Charlene Liu <charlene.liu@amd.com>
Signed-off-by: Deshui Guo <deshui.guo@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../dc/clk_mgr/dcn315/dcn315_clk_mgr.c        | 26 ++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
index 8ca367b72325..374b4fc092e6 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
@@ -599,6 +599,29 @@ static void dcn315_enable_pme_wa(struct clk_mgr *clk_mgr_base)
 	dcn315_smu_enable_pme_wa(clk_mgr);
 }
 
+static void dcn315_set_low_power_state(struct clk_mgr *clk_mgr_base)
+{
+	int display_count;
+	struct clk_mgr_internal *clk_mgr = TO_CLK_MGR_INTERNAL(clk_mgr_base);
+	struct dc *dc = clk_mgr_base->ctx->dc;
+	struct dc_state *context = dc->current_state;
+
+	if (clk_mgr_base->clks.pwr_state != DCN_PWR_STATE_LOW_POWER) {
+		display_count = dcn315_get_active_display_cnt_wa(dc, context);
+		/* if we can go lower, go lower */
+		if (display_count == 0) {
+			union display_idle_optimization_u idle_info = { 0 };
+
+			idle_info.idle_info.df_request_disabled = 1;
+			idle_info.idle_info.phy_ref_clk_off = 1;
+			idle_info.idle_info.s0i2_rdy = 1;
+			dcn315_smu_set_display_idle_optimization(clk_mgr, idle_info.data);
+			/* update power state */
+			clk_mgr_base->clks.pwr_state = DCN_PWR_STATE_LOW_POWER;
+		}
+	}
+}
+
 static struct clk_mgr_funcs dcn315_funcs = {
 	.get_dp_ref_clk_frequency = dcn10_get_dp_ref_freq_khz,
 	.get_dtb_ref_clk_frequency = dcn31_get_dtb_ref_freq_khz,
@@ -606,7 +629,8 @@ static struct clk_mgr_funcs dcn315_funcs = {
 	.init_clocks = dcn31_init_clocks,
 	.enable_pme_wa = dcn315_enable_pme_wa,
 	.are_clock_states_equal = dcn31_are_clock_states_equal,
-	.notify_wm_ranges = dcn315_notify_wm_ranges
+	.notify_wm_ranges = dcn315_notify_wm_ranges,
+	.set_low_power_state = dcn315_set_low_power_state
 };
 extern struct clk_mgr_funcs dcn3_fpga_funcs;
 
-- 
2.43.0

