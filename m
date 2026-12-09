Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B36606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WFaH6B9A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6AD41125C6;
	Wed,  9 Dec 2026 19:11:18 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011057.outbound.protection.outlook.com [52.101.57.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5136B1125C5
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BZ1cbGZdK4BtSX3eyw/5WGDmfh/HbXxR6JQFsAP51OZaD3jVImNEYyBE3n6XJ9GBc/a9418Dm70oV8cBuDxi6DLFTvrV7NjPO4G2boqHrZshUA0X40qQFoHi6nHf8YgIuI3i64EyEmSOsUo4LsteRq4SwRNBCfY3Ko7sF5gjXdw9meVhlmzV6s2RTcuAWd3/nNKzKfQS7ah1LkPc++O1gpPgVsbOWRkoZXcCp00evMPu2MfWCclq2IoBvtKPiNArZY4o7YuDN/PTIy+ikVbTIlzx388W5g4egdoLzngra+s/uW6e3UXPq4B3jXiodIOA2VffY+ksiydb2HoNpPzWZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JU6X6rQ4+240YPWEDyjWdVFQK2urFNOtVpei0c+xr1Q=;
 b=xqvj/5aRhWelPM683iMAYEFnL+p4k/KV3zzQN0LY9uXMiI5RbVvvXeVtONQXG1jOoTebPr+DTOSjDvBTXTNDi5frpREaM37oJH0HZFodoLP6v8DRsuJXgNtqS0nUjxYUZEkEShLv8Ax8+AfIPKEOB8sOarKjQ/uwpg4EKu0IROvx7GGxznlWSQf9Hs2chdgHTjmH1tBmLwfBTATWx0tvu/KZbPlNgfyvQYt2vfJ0fXsV4IAjkcLUW63JaS4texrGQRN3/nghYxOpfz3+zuJWU3x8ehWWRdTv6vGdgLOsktD1PK2CpQnthX+9fOwiVziLpN3/4okL7+ZiJnisbRU+JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JU6X6rQ4+240YPWEDyjWdVFQK2urFNOtVpei0c+xr1Q=;
 b=WFaH6B9AfXodvK0ouWW4rn9qjMiLB+JIhidK7sWN/o3TzH2YasiJKOITF4fwqapskHSjS3JXoIUWbeHRg0dv6Wyrl+UN879wsP5BXn7m88nPsQ3meyjmJ24ruxNon9PpgmfOnkFPvxaMdcZYaw8EeHGEHJrKmE08209QlVeZD1A=
Received: from BYAPR05CA0041.namprd05.prod.outlook.com (2603:10b6:a03:c0::25)
 by CH8PR12MB9766.namprd12.prod.outlook.com (2603:10b6:610:2b6::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:11:06 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:a03:c0:cafe::1) by BYAPR05CA0041.outlook.office365.com
 (2603:10b6:a03:c0::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:11:05 +0000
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
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:05 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:56 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:55 -0600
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
 <Chen-Yu.Chen@amd.com>, Ashwin Santhosh <Ashwin.Santhosh@amd.com>, Alvin Lee
 <alvin.lee2@amd.com>
Subject: [PATCH 47/52] drm/amd/display: Make the Adaptive-Sync SDP line ASIC
 specific
Date: Wed, 9 Dec 2026 14:04:35 -0500
Message-ID: <20261209190716.1867917-48-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|CH8PR12MB9766:EE_
X-MS-Office365-Filtering-Correlation-Id: 542f8f8a-f0ed-42dc-d6e4-08df56282c8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|22082099003|18002099003|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009220027099003|261009223327099003|261009221727099003|261009223027099003|11063799006|261009221227099003|3023799007;
X-Microsoft-Antispam-Message-Info: 2U/BEXD6/y3JGYfvXsnoGrrqSB0wUDKuhSA6FAARpUiHObyCzDQaIy3gl3Nukt4jpUd0OjN7ltSTSzGKqg6IcBAmesTQTiDXDeeLVSWqn+wRRIoEV2yoDVMtV6oQMQibFw7epjJisaCfs1Mfd/szd0B4V3hVP/DJL29wS+HsiU5+pj6AVkIGh1EgQT7u+FaZ/dZ+JCKrFvcLsh0bhBzCH3EBT6dbtoksXLRSjUzfrkZgWXNG+3CRr43U3f7L+6322ylmSof+eqD3jmRUTvFXiS1AGgeEcMhxdXYHZX3shzM8tJ44G9oPe4psHD4/yQgxwVQf8B0uL6UwckOoxY4JfA0HXenyG78WFjKp/yX16O+7eWZJafQ9x/U9eF9a0cJ7BWROqeTQ06Zs/dYJW2jw6vcxQ4yc9jTKWv291W0l0uua7MlOdxCjBSkTEse34++J8wt5WnjdL1d1RKMT2Uqou0lzg24+iVLronHr5abd+gk+jA5AqikXSQ0DDn5cj0VYHlI8MymqhqHQy7yDgudAz58/taIvk8ZKgJ7a8W42HDr3RV/30RMkXjXIoKEW1mR9T+7Q+ElsKs5AtPNddCYrNqpi5nwEPfDKtl4oU9paGpCOHvrAzD28xSIiPfxgZuOqoxjXocjSfP36GLJuh+9h7KsPXF3UOuLX5D2A4CA/Xnmh/4z4Zpo2JxsMlRxGgtafiBgA4tE2c9k/hiz8I7vElQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009223027099003)(11063799006)(261009221227099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EooA4IY0+Zc4jcSsLUyL8bF/TeHRvyNp6bdN+syS6ZvOn2Ft98LkL/iM0aTzqgp37D50ol9oZEfcYtnMZgNidoxQ6OW9lYEdOZETV+Prhi99EbPx+uB1OQ0mDKg8apkSN3Pqf95G7q3GEs7Degdi/o6Uf6IU0oNoykYMXyVdm8SplVLVeN5yA91m8VAh10manmABcCk/oIVv+MAMP83dZ2uDlc0awgqL+L/zB50/E/f8EaHxaOMBpPhya9Gdv04vW/oyYSAxnzoyH6V/93MXvFBfGswyHkxMoHyJDas+sCdBNfRg1i2EAlRwBe7qxVn61OQTZzUDGS8TsGdu9pYul0L5OI7vuM04CTuSHAjbYtUyEYFnJYsd8uwdliwlonzDp3nfNsXNiIAyf8pdKjJjvcDdqpD7tsCoZvGTmCLfvzqcW8a1Bn6ZUMO7HY0Z+N7q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:05.5104 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 542f8f8a-f0ed-42dc-d6e4-08df56282c8f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9766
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

From: Ashwin Santhosh <Ashwin.Santhosh@amd.com>

[Why]
DCN6 generates the GSP OTG SOF event at ~VSYNC instead of ~VSTARTUP. The
vstartup-derived AS SDP line, correct on earlier ASICs, puts the SDP
v_front_porch - 2 lines after VSYNC on DCN6 (6 lines at 4K120). DP-HDMI
PCONs in MSA-ignore mode then hit a DSC RC buffer overflow and the
display stays black at 4K120 DSC with FreeSync on.

[How]
Add resource_funcs.get_adaptive_sync_sdp_line_num. DCN1.0-4.x keep the
existing calculation in dcn10_get_adaptive_sync_sdp_line_num. DCN6 sends
the SDP at line 0, the VSYNC leading edge.

Cc: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Ashwin Santhosh <Ashwin.Santhosh@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/dc/core/dc_resource.c | 42 +++++--------------
 .../gpu/drm/amd/display/dc/inc/core_types.h   |  3 ++
 .../dc/resource/dcn10/dcn10_resource.c        | 27 ++++++++++++
 .../dc/resource/dcn10/dcn10_resource.h        |  4 ++
 .../dc/resource/dcn20/dcn20_resource.c        |  1 +
 .../dc/resource/dcn201/dcn201_resource.c      |  1 +
 .../dc/resource/dcn21/dcn21_resource.c        |  1 +
 .../dc/resource/dcn30/dcn30_resource.c        |  1 +
 .../dc/resource/dcn301/dcn301_resource.c      |  1 +
 .../dc/resource/dcn302/dcn302_resource.c      |  1 +
 .../dc/resource/dcn303/dcn303_resource.c      |  1 +
 .../dc/resource/dcn31/dcn31_resource.c        |  1 +
 .../dc/resource/dcn314/dcn314_resource.c      |  1 +
 .../dc/resource/dcn315/dcn315_resource.c      |  1 +
 .../dc/resource/dcn316/dcn316_resource.c      |  1 +
 .../dc/resource/dcn32/dcn32_resource.c        |  1 +
 .../dc/resource/dcn321/dcn321_resource.c      |  1 +
 .../dc/resource/dcn35/dcn35_resource.c        |  1 +
 .../dc/resource/dcn351/dcn351_resource.c      |  1 +
 .../dc/resource/dcn36/dcn36_resource.c        |  1 +
 .../dc/resource/dcn401/dcn401_resource.c      |  1 +
 .../dc/resource/dcn42/dcn42_resource.c        |  1 +
 .../dc/resource/dcn42b/dcn42b_resource.c      |  1 +
 .../dc/resource/dcn60/dcn60_resource.c        | 15 ++++++-
 .../dc/resource/dcn60/dcn60_resource.h        |  4 ++
 25 files changed, 81 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index 4fda2626559f..3930e8e2508b 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -5473,47 +5473,25 @@ static void set_hfvs_info_packet(
 	*info_packet = stream->hfvsif_infopacket;
 }
 
-static void adaptive_sync_override_dp_info_packets_sdp_line_num(
-		const struct dc_crtc_timing *timing,
-		struct enc_sdp_line_num *sdp_line_num,
-		unsigned int vstartup_start)
-{
-	uint32_t asic_blank_start = 0;
-	uint32_t asic_blank_end   = 0;
-	uint32_t v_update = 0;
-
-	const struct dc_crtc_timing *tg = timing;
-
-	/* blank_start = frame end - front porch */
-	asic_blank_start = tg->v_total - tg->v_front_porch;
-
-	/* blank_end = blank_start - active */
-	asic_blank_end = (asic_blank_start - tg->v_border_bottom -
-						tg->v_addressable - tg->v_border_top);
-
-	if (vstartup_start > asic_blank_end) {
-		v_update = (tg->v_total - (vstartup_start - asic_blank_end));
-		sdp_line_num->adaptive_sync_line_num_valid = true;
-		sdp_line_num->adaptive_sync_line_num = (tg->v_total - v_update - 1);
-	} else {
-		sdp_line_num->adaptive_sync_line_num_valid = false;
-		sdp_line_num->adaptive_sync_line_num = 0;
-	}
-}
-
 static void set_adaptive_sync_info_packet(
 		struct dc_info_packet *info_packet,
 		const struct dc_stream_state *stream,
 		struct encoder_info_frame *info_frame,
 		unsigned int vstartup_start)
 {
+	const struct resource_pool *pool = stream->ctx->dc->res_pool;
+
 	if (!stream->adaptive_sync_infopacket.valid)
 		return;
 
-	adaptive_sync_override_dp_info_packets_sdp_line_num(
-			&stream->timing,
-			&info_frame->sdp_line_num,
-			vstartup_start);
+	/* The SDP line depends on where the ASIC's OTG SOF event fires */
+	if (pool->funcs->get_adaptive_sync_sdp_line_num) {
+		pool->funcs->get_adaptive_sync_sdp_line_num(&stream->timing,
+				vstartup_start, &info_frame->sdp_line_num);
+	} else {
+		info_frame->sdp_line_num.adaptive_sync_line_num_valid = false;
+		info_frame->sdp_line_num.adaptive_sync_line_num = 0;
+	}
 
 	*info_packet = stream->adaptive_sync_infopacket;
 }
diff --git a/drivers/gpu/drm/amd/display/dc/inc/core_types.h b/drivers/gpu/drm/amd/display/dc/inc/core_types.h
index 538b82edbb77..22e803401185 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/core_types.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/core_types.h
@@ -227,6 +227,9 @@ struct resource_funcs {
 	int (*get_power_profile)(const struct dc_state *context);
 	unsigned int (*get_det_buffer_size)(const struct dc_state *context);
 	unsigned int (*get_vstartup_for_pipe)(struct pipe_ctx *pipe_ctx);
+	void (*get_adaptive_sync_sdp_line_num)(const struct dc_crtc_timing *timing,
+			unsigned int vstartup_start,
+			struct enc_sdp_line_num *sdp_line_num);
 	unsigned int (*get_max_hw_cursor_size)(const struct dc *dc,
 			struct dc_state *state,
 			const struct dc_stream_state *stream);
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
index 37974c45b44a..8e584c259bca 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
@@ -1306,6 +1306,32 @@ unsigned int dcn10_get_vstartup_for_pipe(struct pipe_ctx *pipe_ctx)
 	return pipe_ctx->pipe_dlg_param.vstartup_start;
 }
 
+/* OTG SOF is ~VSTARTUP: count from it so the AS SDP lands one line before VSYNC */
+void dcn10_get_adaptive_sync_sdp_line_num(const struct dc_crtc_timing *timing,
+		unsigned int vstartup_start,
+		struct enc_sdp_line_num *sdp_line_num)
+{
+	uint32_t asic_blank_start = 0;
+	uint32_t asic_blank_end   = 0;
+	uint32_t v_update = 0;
+
+	/* blank_start = frame end - front porch */
+	asic_blank_start = timing->v_total - timing->v_front_porch;
+
+	/* blank_end = blank_start - active */
+	asic_blank_end = (asic_blank_start - timing->v_border_bottom -
+						timing->v_addressable - timing->v_border_top);
+
+	if (vstartup_start > asic_blank_end) {
+		v_update = (timing->v_total - (vstartup_start - asic_blank_end));
+		sdp_line_num->adaptive_sync_line_num_valid = true;
+		sdp_line_num->adaptive_sync_line_num = (timing->v_total - v_update - 1);
+	} else {
+		sdp_line_num->adaptive_sync_line_num_valid = false;
+		sdp_line_num->adaptive_sync_line_num = 0;
+	}
+}
+
 static const struct dc_cap_funcs cap_funcs = {
 	.get_dcc_compression_cap = dcn10_get_dcc_compression_cap
 };
@@ -1328,6 +1354,7 @@ static const struct resource_funcs dcn10_res_pool_funcs = {
 	.patch_unknown_plane_state = dcn10_patch_unknown_plane_state,
 	.find_first_free_match_stream_enc_for_link = dcn10_find_first_free_match_stream_enc_for_link,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.h b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.h
index c7409298caa9..7253fdac47f6 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.h
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.h
@@ -53,6 +53,10 @@ struct stream_encoder *dcn10_find_first_free_match_stream_enc_for_link(
 
 unsigned int dcn10_get_vstartup_for_pipe(struct pipe_ctx *pipe_ctx);
 
+void dcn10_get_adaptive_sync_sdp_line_num(const struct dc_crtc_timing *timing,
+		unsigned int vstartup_start,
+		struct enc_sdp_line_num *sdp_line_num);
+
 void dcn10_get_default_tiling_info(struct dc_tiling_info *tiling_info);
 
 #endif /* __DC_RESOURCE_DCN10_H__ */
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn20/dcn20_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn20/dcn20_resource.c
index 996fce26941f..ae59896f6825 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn20/dcn20_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn20/dcn20_resource.c
@@ -2287,6 +2287,7 @@ static const struct resource_funcs dcn20_res_pool_funcs = {
 	.populate_dml_pipes = dcn20_populate_dml_pipes_from_context,
 	.find_first_free_match_stream_enc_for_link = dcn10_find_first_free_match_stream_enc_for_link,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn201/dcn201_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn201/dcn201_resource.c
index 765c63513a31..c85fd6f3f2a2 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn201/dcn201_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn201/dcn201_resource.c
@@ -1115,6 +1115,7 @@ static struct resource_funcs dcn201_res_pool_funcs = {
 	.set_mcif_arb_params = dcn20_set_mcif_arb_params,
 	.find_first_free_match_stream_enc_for_link = dcn10_find_first_free_match_stream_enc_for_link,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn21/dcn21_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn21/dcn21_resource.c
index 4095a850ebc6..878f141c25a2 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn21/dcn21_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn21/dcn21_resource.c
@@ -1420,6 +1420,7 @@ static const struct resource_funcs dcn21_res_pool_funcs = {
 	.update_bw_bounding_box = dcn21_update_bw_bounding_box,
 	.get_panel_config_defaults = dcn21_get_panel_config_defaults,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn30/dcn30_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn30/dcn30_resource.c
index dbb8bb7fc20d..dd974d79fd6b 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn30/dcn30_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn30/dcn30_resource.c
@@ -2415,6 +2415,7 @@ static const struct resource_funcs dcn30_res_pool_funcs = {
 	.patch_unknown_plane_state = dcn20_patch_unknown_plane_state,
 	.get_panel_config_defaults = dcn30_get_panel_config_defaults,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn301/dcn301_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn301/dcn301_resource.c
index 29113f518c53..dccfed2fc218 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn301/dcn301_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn301/dcn301_resource.c
@@ -1438,6 +1438,7 @@ static struct resource_funcs dcn301_res_pool_funcs = {
 	.update_bw_bounding_box = dcn301_update_bw_bounding_box,
 	.patch_unknown_plane_state = dcn20_patch_unknown_plane_state,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_default_tiling_info = dcn10_get_default_tiling_info,
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn302/dcn302_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn302/dcn302_resource.c
index 88dcf8166378..f9dfde61ed27 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn302/dcn302_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn302/dcn302_resource.c
@@ -1299,6 +1299,7 @@ static struct resource_funcs dcn302_res_pool_funcs = {
 		.patch_unknown_plane_state = dcn20_patch_unknown_plane_state,
 		.get_panel_config_defaults = dcn302_get_panel_config_defaults,
 		.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+		.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 		.get_default_tiling_info = dcn10_get_default_tiling_info
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn303/dcn303_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn303/dcn303_resource.c
index 50b7c7b85fac..9919c7e03658 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn303/dcn303_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn303/dcn303_resource.c
@@ -1243,6 +1243,7 @@ static struct resource_funcs dcn303_res_pool_funcs = {
 		.patch_unknown_plane_state = dcn20_patch_unknown_plane_state,
 		.get_panel_config_defaults = dcn303_get_panel_config_defaults,
 		.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+		.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 		.get_default_tiling_info = dcn10_get_default_tiling_info
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn31/dcn31_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn31/dcn31_resource.c
index db56e30cf259..0fc36a201424 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn31/dcn31_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn31/dcn31_resource.c
@@ -2016,6 +2016,7 @@ static struct resource_funcs dcn31_res_pool_funcs = {
 	.get_panel_config_defaults = dcn31_get_panel_config_defaults,
 	.get_det_buffer_size = dcn31_get_det_buffer_size,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.update_dc_state_for_encoder_switch = dcn31_update_dc_state_for_encoder_switch,
 	.get_default_tiling_info = dcn10_get_default_tiling_info,
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn314/dcn314_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn314/dcn314_resource.c
index 63f92e9da6d8..bac33952d708 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn314/dcn314_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn314/dcn314_resource.c
@@ -1944,6 +1944,7 @@ static struct resource_funcs dcn314_res_pool_funcs = {
 	.get_preferred_eng_id_dpia = dcn314_get_preferred_eng_id_dpia,
 	.get_det_buffer_size = dcn31_get_det_buffer_size,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.update_dc_state_for_encoder_switch = dcn31_update_dc_state_for_encoder_switch,
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn315/dcn315_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn315/dcn315_resource.c
index 15c1615c5f45..ec1349f488b7 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn315/dcn315_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn315/dcn315_resource.c
@@ -2014,6 +2014,7 @@ static struct resource_funcs dcn315_res_pool_funcs = {
 	.get_power_profile = dcn315_get_power_profile,
 	.get_det_buffer_size = dcn31_get_det_buffer_size,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.update_dc_state_for_encoder_switch = dcn31_update_dc_state_for_encoder_switch,
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn316/dcn316_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn316/dcn316_resource.c
index a5ea35e45791..6956aa48ff55 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn316/dcn316_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn316/dcn316_resource.c
@@ -1887,6 +1887,7 @@ static struct resource_funcs dcn316_res_pool_funcs = {
 	.get_panel_config_defaults = dcn316_get_panel_config_defaults,
 	.get_det_buffer_size = dcn31_get_det_buffer_size,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.update_dc_state_for_encoder_switch = dcn31_update_dc_state_for_encoder_switch,
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn32/dcn32_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn32/dcn32_resource.c
index c22ffbe74d9b..71c7cc586c3d 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn32/dcn32_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn32/dcn32_resource.c
@@ -2302,6 +2302,7 @@ static struct resource_funcs dcn32_res_pool_funcs = {
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.calculate_mall_ways_from_bytes = dcn32_calculate_mall_ways_from_bytes,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_max_hw_cursor_size = dcn32_get_max_hw_cursor_size,
 };
 
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn321/dcn321_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn321/dcn321_resource.c
index 5ee9a5a8ec3c..515e77b7a4ef 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn321/dcn321_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn321/dcn321_resource.c
@@ -1783,6 +1783,7 @@ static struct resource_funcs dcn321_res_pool_funcs = {
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.calculate_mall_ways_from_bytes = dcn32_calculate_mall_ways_from_bytes,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_max_hw_cursor_size = dcn32_get_max_hw_cursor_size,
 	.get_default_tiling_info = dcn10_get_default_tiling_info,
 };
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.c
index 6f095500afd3..8ba2dde1e4d2 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.c
@@ -1966,6 +1966,7 @@ static struct resource_funcs dcn35_res_pool_funcs = {
 	.get_preferred_eng_id_dpia = dcn35_get_preferred_eng_id_dpia,
 	.get_det_buffer_size = dcn31_get_det_buffer_size,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.update_dc_state_for_encoder_switch = dcn31_update_dc_state_for_encoder_switch,
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn351/dcn351_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn351/dcn351_resource.c
index c40d4800194f..6aed335836ff 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn351/dcn351_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn351/dcn351_resource.c
@@ -1939,6 +1939,7 @@ static struct resource_funcs dcn351_res_pool_funcs = {
 	.get_preferred_eng_id_dpia = dcn351_get_preferred_eng_id_dpia,
 	.get_det_buffer_size = dcn31_get_det_buffer_size,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.update_dc_state_for_encoder_switch = dcn31_update_dc_state_for_encoder_switch,
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn36/dcn36_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn36/dcn36_resource.c
index 593eb1d2dffe..dfaf7101ed04 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn36/dcn36_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn36/dcn36_resource.c
@@ -1939,6 +1939,7 @@ static struct resource_funcs dcn36_res_pool_funcs = {
 	.get_panel_config_defaults = dcn35_get_panel_config_defaults,
 	.get_preferred_eng_id_dpia = dcn36_get_preferred_eng_id_dpia,
 	.get_vstartup_for_pipe = dcn10_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.update_dc_state_for_encoder_switch = dcn31_update_dc_state_for_encoder_switch,
 	.build_pipe_pix_clk_params = dcn20_build_pipe_pix_clk_params,
 	.get_default_tiling_info = dcn10_get_default_tiling_info,
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn401/dcn401_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn401/dcn401_resource.c
index 34e218bff078..8e397bd41eea 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn401/dcn401_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn401/dcn401_resource.c
@@ -1988,6 +1988,7 @@ static struct resource_funcs dcn401_res_pool_funcs = {
 	.calculate_mall_ways_from_bytes = dcn32_calculate_mall_ways_from_bytes,
 	.get_power_profile = dcn401_get_power_profile,
 	.get_vstartup_for_pipe = dcn401_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_max_hw_cursor_size = dcn32_get_max_hw_cursor_size,
 	.get_default_tiling_info = dcn401_get_default_tiling_info
 };
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
index 89e40927a0e8..ad250b220306 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn42/dcn42_resource.c
@@ -1983,6 +1983,7 @@ static struct resource_funcs dcn42_res_pool_funcs = {
 	.build_pipe_pix_clk_params = dcn42_build_pipe_pix_clk_params,
 	.get_power_profile = dcn401_get_power_profile,
 	.get_vstartup_for_pipe = dcn401_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_max_hw_cursor_size = dcn42_get_max_hw_cursor_size,
 	.get_default_tiling_info = dcn10_get_default_tiling_info
 };
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
index 497df23095c9..5ade40cc15d4 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn42b/dcn42b_resource.c
@@ -2060,6 +2060,7 @@ static struct resource_funcs dcn42b_res_pool_funcs = {
 	.build_pipe_pix_clk_params = dcn42b_build_pipe_pix_clk_params,
 	.get_power_profile = dcn401_get_power_profile,
 	.get_vstartup_for_pipe = dcn401_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn10_get_adaptive_sync_sdp_line_num,
 	.get_default_tiling_info = dcn401_get_default_tiling_info,
 	.get_max_hw_cursor_size = dcn42b_get_max_hw_cursor_size,
 };
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
index 7fa1bcbd00ef..ae7e4d0a4f9b 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.c
@@ -1933,6 +1933,18 @@ static int dcn60_get_power_profile(const struct dc_state *context)
 	return dpm_level;
 }
 
+/* OTG SOF is ~VSYNC on DCN6, so line 0 is already the VSYNC leading edge */
+void dcn60_get_adaptive_sync_sdp_line_num(const struct dc_crtc_timing *timing,
+		unsigned int vstartup_start,
+		struct enc_sdp_line_num *sdp_line_num)
+{
+	(void)timing;
+	(void)vstartup_start;
+
+	sdp_line_num->adaptive_sync_line_num_valid = true;
+	sdp_line_num->adaptive_sync_line_num = 0;
+}
+
 static struct resource_funcs dcn60_res_pool_funcs = {
 	.destroy = dcn60_destroy_resource_pool,
 	.link_enc_create = dcn60_link_encoder_create,
@@ -1961,7 +1973,8 @@ static struct resource_funcs dcn60_res_pool_funcs = {
 	.get_power_profile = dcn60_get_power_profile,
 	.program_mcache_pipe_config = dcn60_program_mcache_pipe_config,
 	.get_default_tiling_info = dcn401_get_default_tiling_info,
-	.get_vstartup_for_pipe = dcn401_get_vstartup_for_pipe
+	.get_vstartup_for_pipe = dcn401_get_vstartup_for_pipe,
+	.get_adaptive_sync_sdp_line_num = dcn60_get_adaptive_sync_sdp_line_num
 };
 
 static uint32_t read_pipe_fuses(struct dc_context *ctx)
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.h b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.h
index b73f9616b3ee..d680a8fb8eda 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.h
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn60/dcn60_resource.h
@@ -22,6 +22,10 @@ struct resource_pool *dcn60_create_resource_pool(
 bool dcn60_program_mcache_pipe_config(struct dc_state *context,
 	const struct dc_mcache_params *mcache_params);
 
+void dcn60_get_adaptive_sync_sdp_line_num(const struct dc_crtc_timing *timing,
+		unsigned int vstartup_start,
+		struct enc_sdp_line_num *sdp_line_num);
+
 bool dcn50_program_mcache_pipe_config(struct dc_state *context,
 	const struct dc_mcache_params *mcache_params);
 
-- 
2.43.0

