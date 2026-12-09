Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0359C606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QclPsMol
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 914F91125B7;
	Wed,  9 Dec 2026 19:10:27 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013049.outbound.protection.outlook.com
 [40.107.201.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DF121125B7
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PbW57LXxM4URubVNTxP1ePAwgGlpqdg5wrlCOnuRaMaZyHmYqafAyQfQFbpCVQRlwzjf51LpaFQNE/nOoifu91zReF6gw2XpWemH2UgHM2ahPCtsWB/jyutLhChQnfCzpz927tGcp7iD547AJReVcnFfu8IeYaSpoWBlVPAnxeAj1XMaD09hktlt6ushTxyqX+2IKsBk9144T14mcNBpBvUHYC0XpCX1O6dpFrpdxt+LZDp3h9wCOIyYF3o6i7lTf9R/zfJljY1UBCc8GAMyLfVGZfMsuywhjSPP5oj6p6oUjGglq0L+0Y/WdxRECFTyDlfGaePSX/aRSzVEi826Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Inh9+B6lyZVZ6cO4CF4qC1Kv3dFpvq6MVHSIpeq0ki0=;
 b=Jj/ttlwjQZcY6vxk97hVaj8pehlf4Gpb4tJU2Yf+qSSdy3kO4f/RRfpC0Elg2+oAZhMuRe8m3DQ1ZwEV/V//4THV2UHowR/2jJli85gMnR+hA3vRU6cimWGmaf2EvPgvl0oUSNaOJ9fppMUKPqpk7IEpDrVVfwkIs1QME2gCFwZfiTTZYXUP7ScntDqcUDvpE/JkxKW0+ranpDCiAdIIY8rVbCfMmyxUS8tXQVqiK1pvYk7d1/wipM+pIA7SEYK/LfRatINnXWEHRqm4Z0vvUsE3zKIccAosSZxtR2gqVFD64K7fzldoiwmojoroIHlWwdR3GHb2SpsULom+C6A5lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Inh9+B6lyZVZ6cO4CF4qC1Kv3dFpvq6MVHSIpeq0ki0=;
 b=QclPsMol91DC5tyMJW3IbP+tTZiMSrk6V6bHSAGZ3gUzzrhPjFNLBPbR6D+QwbHcEcttMMOm0sYilPcCXDY1mSo0Vtbjh23OWRbFAohP4XkxMKgqfOyHPd9hc+kRS3oXf6MtLZyUDLeZH8xMFGI9BahURWWr12j4aZydsOL5A8U=
Received: from BYAPR05CA0060.namprd05.prod.outlook.com (2603:10b6:a03:c0::34)
 by CH1PPF0B4A257F6.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::605) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 9 Dec
 2026 19:10:15 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::1e) by BYAPR05CA0060.outlook.office365.com
 (2603:10b6:a03:c0::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:10:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:02 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:01 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:09:56 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 35/52] drm/amd/display: Clamp out-of-order timings when
 filling the stream
Date: Wed, 9 Dec 2026 14:04:23 -0500
Message-ID: <20261209190716.1867917-36-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|CH1PPF0B4A257F6:EE_
X-MS-Office365-Filtering-Correlation-Id: 0527d163-1eb7-413e-ceb0-08df56280e1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|261021123027099003|56012099006|10067099003|261026121527099003|261021121427099003|261102123227099003|18002099003|261009223027099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: AxICDlPGfj+a/xhN4Rs+xNvDIbL0IRdQH1lpDVfjznGywLohZbNnODCarlErgQcstBLgkUtGkJM9o8AVnodUG/v0tnKK5mVdNoZWA57vrpsK6BUeDbkmPq3qRSkaWDgLteyDYhMhC6AMqXm4Gecfvbt4EppZhkmojH9TKpnSdptXaPl6xob3bO9icv8sN0Rrd7bbx0ISiYSut3xs61YGSXSDn6SeAVajcIJPqhbY8IK/wvfSuumnZClM7x9H8JlkEZnJ/tO7PHzZv6pFK000PElfyGFDup/NlLwXR+7/hzOsYFqf40LTzq0w2LmGLWSFgPNSznntQu3bxCWs8b9Wucj0z/3tMT0qLEMih1tY0c/vR+nkHQ1VOs2pCjR/b2zIf2T0oRiJfg0dQ3crtrNUouEzOluO2lkTG9kpugIePx7eyvSBqW+KUfkXgpPJIrj/ybf2h0sL50PrY9Zgwl+SMzzDx5E4qZocamp4rtEemspCYNmQvxVNn7TClQ1j35JyMqd7DsKNUesGgcxVfw2Cn67bjpyhJjWZkGL9s7tQ2Y+qXOoQI75n1qp7XI8lZxkY7du6Efrd+JiK2qBkDUqn7VAO6lKV6cSAHiBTWdilsnYNfkKrUyb0gNL8GJE6ueZQEa6BVWdJjNfRXt4YCgsvvp9oejI5HPJQiqeLlA95dGVGEt00aWJaFavqigtNrpE0BIoNz7Tps1ngfsT2sRGndg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(261021123027099003)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(18002099003)(261009223027099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dsGYVoD4fdX1b5Fz0mX73XQ/FhGL/B9xYdPHm+HGOGGWnrqTVtgLe+q7vBSnct9472OCYerD52+KduvP8OknaO77UAQUixbc0zJACwI9Kl92vqYHYLyGpN3bnOedyxXR7xORRzlObUJoV5gNGTNTEn7ArGKEvzmOZRSSwI2q1a1d7jr/K2Ufx/QMnmhQJ9Q3jGGG29EBBCloG7c75GYZOfETC3o/GFes9Rwdhe2fDOEb0ffGqwO8UtwGNPxGQvQxEe9QMoEUEm+k0/ovFJe1nJoZxqGMy04bYWRmJ4NTY3FNUf7l6wpAeQhkBjUKOY/n4ojR4WQIZZztjLW+nS5wmSyhwJ0JfGRkOKpQ83mBqxqx6NfXGUYLy6cWvySruTMyLbhNvX6MWpT2Lapk/kzKZ4TqttqOmExlN7qeFtbXcYTnk2d9suDSEk99vyyyXoOv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:14.4459 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0527d163-1eb7-413e-ceb0-08df56280e1f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF0B4A257F6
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
fill_stream_properties_from_drm_display_mode() stores timing
differences in u32 fields. In an atomic modeset drm_mode_set_crtcinfo()
doubles the u16 crtc vertical timings for doublescan and multiplies
them by vscan without a check, so crtc_vsync_start can wrap below
crtc_vdisplay and the porch becomes about 4e9. The freesync base mode
is cached from the probed modes before mode validation, so its
vsync_start can also sit below vdisplay. crtc_clock * 10 overflows int
for a clock above INT_MAX / 10.

[how]
Compute the vertical front porch in u32 and use 0 when the timings are
out of order. For the crtc timings do the same for the vertical sync
width, and clamp the clock to [0, INT_MAX / 10] before the
multiplication. Valid timings are unchanged.

Found by CodeQL (CERT-C INT31-C, INT32-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 6422ff86cf4e..9f9ec11fcd74 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -897,6 +897,8 @@ STATIC_IFN_KUNIT void fill_stream_properties_from_drm_display_mode(
 	struct hdmi_vendor_infoframe hv_frame;
 	struct hdmi_avi_infoframe avi_frame;
 	ssize_t err;
+	u32 v_start, v_end, v_disp;
+	int crtc_clock;
 
 	if (connector->connector_type != DRM_MODE_CONNECTOR_WRITEBACK)
 		aconnector = to_amdgpu_dm_connector(connector);
@@ -963,7 +965,9 @@ STATIC_IFN_KUNIT void fill_stream_properties_from_drm_display_mode(
 		timing_out->h_front_porch = mode_in->hsync_start - mode_in->hdisplay;
 		timing_out->v_total = mode_in->vtotal;
 		timing_out->v_addressable = mode_in->vdisplay;
-		timing_out->v_front_porch = mode_in->vsync_start - mode_in->vdisplay;
+		v_start = mode_in->vsync_start;
+		v_disp = mode_in->vdisplay;
+		timing_out->v_front_porch = v_start >= v_disp ? v_start - v_disp : 0;
 		timing_out->v_sync_width = mode_in->vsync_end - mode_in->vsync_start;
 		timing_out->pix_clk_100hz = mode_in->clock * 10;
 	} else {
@@ -973,9 +977,17 @@ STATIC_IFN_KUNIT void fill_stream_properties_from_drm_display_mode(
 		timing_out->h_front_porch = mode_in->crtc_hsync_start - mode_in->crtc_hdisplay;
 		timing_out->v_total = mode_in->crtc_vtotal;
 		timing_out->v_addressable = mode_in->crtc_vdisplay;
-		timing_out->v_front_porch = mode_in->crtc_vsync_start - mode_in->crtc_vdisplay;
-		timing_out->v_sync_width = mode_in->crtc_vsync_end - mode_in->crtc_vsync_start;
-		timing_out->pix_clk_100hz = mode_in->crtc_clock * 10;
+		v_start = mode_in->crtc_vsync_start;
+		v_end = mode_in->crtc_vsync_end;
+		v_disp = mode_in->crtc_vdisplay;
+		timing_out->v_front_porch = v_start >= v_disp ? v_start - v_disp : 0;
+		timing_out->v_sync_width = v_end >= v_start ? v_end - v_start : 0;
+		crtc_clock = mode_in->crtc_clock;
+		if (crtc_clock < 0)
+			crtc_clock = 0;
+		if (crtc_clock > INT_MAX / 10)
+			crtc_clock = INT_MAX / 10;
+		timing_out->pix_clk_100hz = crtc_clock * 10;
 	}
 
 	timing_out->aspect_ratio = get_aspect_ratio(mode_in);
-- 
2.43.0

