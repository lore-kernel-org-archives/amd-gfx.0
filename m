Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86629606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HRK0axdm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2807A112576;
	Wed,  9 Dec 2026 19:09:05 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013038.outbound.protection.outlook.com
 [40.107.201.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9275C112576
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U843OsBlJGkgXqj+lWzvG767HJwgpKkTHxeoPOx1copYgY0kCNG3GpHO8jIh3k1AzlsJrGfHK3UtyJfrhAqoLOPx5ZJlXJixBwDzw+FIBgOkvZDshdkYYzliEgY0EGqYcR3GhYekuoC+P2exWMFQUDl58aFfGX5RN+9HQ119Z2/4pbGnGd4Z6+KwA6i7aRwPzquE1JLzB0RjdC5jkyE9/bP15vJ/tQZv2LL7fC/eBtAL9/wDjicQTxTtehvaZzRzwkIcn3hQ1H31tvYeQiuDA2BhfN0PtDSpUt1tJ/x3YM0MWugtE6yAZW4ziKPQo5zttUfI9LO3S14N0Yf60WdR+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tNHamTKFpkzm7ZAaBqGj2ZAB8Ce+E1goSFoUchUVMW4=;
 b=Jd7AEP3GhN5NsrV4ZFxC2iwmwiiyszyRHrPm7JomxGss6hSVwxbSxvtgxWhdY1Llq9TMnJOpd8s6jQSAhQ/nzqgNkrhFvvMwg8y5ln4J7krxanzDVtra8zh8vqsJ5eHe3qSOnfQxx7/2n/hZgdMOYWOwijVJn9pqC/tGaV9CCj+O17bSzbTIqbSgTgppifgVBpAYxERlHMnMY4KhYrj9cXTTfqUqxTb64/s7gau5XUeyIgOtnkuAoNj8hcm1xoZypcTgSvVc2szr/ukqEOKSeZqFkOWaefwgcI1uzNskoJ+doJzns5++XvzGOTkpbSeWvrxuimFN7SG9gFnLpEZ80w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tNHamTKFpkzm7ZAaBqGj2ZAB8Ce+E1goSFoUchUVMW4=;
 b=HRK0axdmzIr3X9jc79qYRR8YqR4ikhjF8siWcLtBero6RWN2EQ3umMqkXowln5oEfIJ/nzt4olveA6XuCvVydZG3TBAp2pRAQw7ESvB6A/9kItzzb2FzXYdBkX4pUkeX/udeINxQJU7lUiO3ej2KFMqBjtI0lplydrk63C2PBWA=
Received: from SJ0PR03CA0132.namprd03.prod.outlook.com (2603:10b6:a03:33c::17)
 by DS2PR12MB320397.namprd12.prod.outlook.com (2603:10b6:8:70d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:08:57 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:a03:33c:cafe::75) by SJ0PR03CA0132.outlook.office365.com
 (2603:10b6:a03:33c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.8 via Frontend Transport; Wed, 9
 Dec 2026 19:08:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:57 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:55 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:49 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 13/52] drm/amd/display: Compute FRL MST DSC bandwidth in 64
 bits
Date: Wed, 9 Dec 2026 14:04:01 -0500
Message-ID: <20261209190716.1867917-14-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|DS2PR12MB320397:EE_
X-MS-Office365-Filtering-Correlation-Id: eda448e7-676d-437f-5678-08df5627e031
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|11063799006|18002099003|22082099003|261022105027099003|10067099003|261022075727099003|56012099006|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: aE3uKE4sWXmutZmiACQpCJtWfpf9UbVycVyEgonllbZhi2AiV0eVYY766BRVyBOVE6srKSFSK3TloQkr1WqeNFt0p8OneW16NHUCIwOD68jj8gtLzwcM4stGb5LBLqErrWMxC+M25Ry86X1BGecDshhJx66vcegSix+5WXzBwY4KJE9mGH6f3ssSYGz1MlteL9R8vcDfBpW2UiOcfnyLasG6Dxsn+oquOmnl2qvfR4x2f0IE+12DwGub54psSImpKGuYINhle5oXbq3/+nqvxFgBmfKXAzY5vppNJDH7aKA5K03eofvsfV1dQjJ0fHtkvkxsrVCEh2dLWB7F4QkesZWrEhIT9HUOoCEvAY1KYHPraO1YP873Y2gXfrrxpV+ZNPc6UxBNVCY4pTWvCy9Vyqcl7xaL7DkWT3vP0XZCQiR2irjx55vHfbIzMJ8/EbbIaPRvcuBohm/7CXucvILca7LwjVZlukdJ/34frrT6tKh9OrAQEzoF51OmZk++wwONHeJVNjNJkNzZ6Xx/G3Z9MLuVDTJ9VB/KqOgbJgLd/qk2Ayq5bAgFIQ4dOz2u2aJq4g/FklLZxvuCoqWt/m/zdvjkFwbbrDc9NnGxCccKCrESLdynQfFltsSQdJHgElTeBw5q/aLSFSZdCNu6S2gXABKEjjzRIgrh9B7VDYxoDk9WhONHrFZBXn2dToL9EGO7D9t1gpv5hSWxfCgbBynjWw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(11063799006)(18002099003)(22082099003)(261022105027099003)(10067099003)(261022075727099003)(56012099006)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: X6NW3M2MU9tgbqaMmNJDJE845UOQbJ82yh+341EHRhC5oEya86ZWfNwHIo9ArDqSQEnbVSTxijoL6i46bZRfu6/ksqdv5UOn6pbNfuNTdTBPHJWebhbEWuqQNWPP89PR4skbydLYP84864KAJYI2DBdQaRrapv245hWG/+EfKUow8ze3rlzNMuOCTUl++33NtLt+QRFuX5xTdyUEF2+9+/xJ5nN2LkT4q8npbqrN3j34YF7Pi4kxhG3OPjKsu+9J4mkWqz6tLUi61Q1cVmel36V822dKiI/ikDHc2QTbnOKT0WmYltxpugjOjQQ+sYK0lyD/grVjdBjFLE8q+cRwjkIriFB5jswQqUgIe5Gdglk5/yU/ri5oZwH3gvDbJUK55QTqSXloRsmOYi/YArTeAgC355frmPzYJZhJYgvbCyx0GUgk2oVJnmepVxobF/M+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:57.3934 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eda448e7-676d-437f-5678-08df5627e031
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB320397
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
build_frl_mst_dsc_params() computes the DSC bandwidth range as
(bpp_x16 * pix_clk_100hz + 159) / 160 in 32 bits. The product wraps
for pixel clocks above about 1.68 GHz, so 8K60 RGB behind an HDMI 2.1
FRL PCON gets a max_kbps far below the real bandwidth, and the MST DSC
fairness loop can allocate time slots for that value.

[how]
Do the multiplication in 64 bits with DIV_ROUND_UP_ULL(), which rounds
the same way.

Found by CodeQL (CERT-C INT30-C).

Fixes: 5c9b8b27a883 ("drm/amd/display: Tie FRL support into amdgpu_dm")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c  | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 75c4f73b7ff3..75dde02dcc06 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1297,14 +1297,20 @@ static void build_frl_mst_dsc_params(struct amdgpu_dm_connector *aconnector,
 			// with all supported bpp within the range limit
 			params->bw_range.max_target_bpp_x16 = min(stream->timing.dsc_cfg.bits_per_pixel, dsc_policy->max_target_bpp * 16);
 			params->bw_range.min_target_bpp_x16 = min_bpp_x16;
-			params->bw_range.max_kbps = (params->bw_range.max_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
-			params->bw_range.min_kbps = (params->bw_range.min_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
+			params->bw_range.max_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.max_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
+			params->bw_range.min_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.min_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
 		} else if (!stream->sink->dsc_caps.dsc_dec_caps.is_vic_all_bpp &&
 				min_bpp_x16 <= stream->timing.dsc_cfg.bits_per_pixel &&
 				max_bpp_x16 >= stream->timing.dsc_cfg.bits_per_pixel) {
 			// with selected bpp only within the range limit
 			params->bw_range.max_target_bpp_x16 = stream->timing.dsc_cfg.bits_per_pixel;
-			params->bw_range.max_kbps = (params->bw_range.max_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
+			params->bw_range.max_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.max_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
 			params->bw_range.min_target_bpp_x16 = params->bw_range.max_target_bpp_x16;
 			params->bw_range.min_kbps = params->bw_range.max_kbps;
 		}
-- 
2.43.0

