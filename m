Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9BF606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BV31hvDu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08B381122BF;
	Tue, 15 Dec 2026 21:18:21 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012015.outbound.protection.outlook.com
 [40.107.200.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C58911122BF
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:18:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ieGNBX3HfV1sUpkwOKq3kEDIE2Vu+cuBvHGImcd/lf5YshfyRITGS0jzMHGsxwaI6rC3iAucfCThy//k87U7WKMrsvrDhlZf3qZEiKLNmITtIq2bbeC9yLnPbZcElYIJR6KFrIyvWnfqEGpuC/GMtsfkHK6w0L2fg2UDrpOTYGuquXwr6l6Y/Yg3vmSUz/Y7XcIfnFZ8VQLbefVGbBAhwko8VHE3+AXndxmAjzskPYIDQYgEvycy8tCvGPE0qwXzH9aAVvoTvrFHOjQihtvpXOiXjuCyn6QHJMw5BXWmxLy7fNX5wsmWgyeokO87yJ45UtUYmEeE8F4IyTlCMe0KdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2NRerdJZi9Fcvw32vPXi9fWvVI0uNOEWU/5yYbQx0To=;
 b=IuJevZqpghDwFHssGEEGd7R2wtJzlZ0NH97qF3fxrQQwxA80WOM7Qz1utyo5lBGEni9PorG7L54y7fCTQpMe9vNd0XchyYlkksLESf4Td/NhXG03EZ1NwEWS8gxj7LK47UtuhOe1P9VwLgDfViXptnfQUs27S9c0QJsqH755EPNeCwbBf2mEbEQfJutRxsVQlwkwB7dDvFSRRstDC19y/J1XzhmaIbyBsHPw0R1vHii6rjawfdWsfQQfr7hV3uEmkDDASpm7AgJhwT2YmJ41kaH66vxEsi7XGc5JF9t5Jib6CTdA4HPF5IO8tI4aoepG2fss4afqtSHo0yhdfGmfbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2NRerdJZi9Fcvw32vPXi9fWvVI0uNOEWU/5yYbQx0To=;
 b=BV31hvDublxLytnJjnvxLU65KqokuutmzGsG/rP/NKXtSHtS2lAAp9Kiz1rMc3q7n1Eva8TsQ1szyTjOjew3F9m7v0TEnwelOMdWvjlD+k7ONhBAGw6AJ4W6rudyaFUPBgsZDhE1KLthuDlVadif/MIGdp98kVAgkwkvGc2rbwg=
Received: from DSZP220CA0019.NAMP220.PROD.OUTLOOK.COM (2603:10b6:5:281::11) by
 IA1PR12MB7662.namprd12.prod.outlook.com (2603:10b6:208:425::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 21:18:04 +0000
Received: from MWH0EPF000DD310.namprd05.prod.outlook.com
 (2603:10b6:5:281:cafe::14) by DSZP220CA0019.outlook.office365.com
 (2603:10b6:5:281::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:18:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD310.mail.protection.outlook.com (10.167.249.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:18:02 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:18:00 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Deshui Guo <deshui.guo@amd.com>, Nicholas Kazlauskas
 <nicholas.kazlauskas@amd.com>, Ian Chen <ian.chen@amd.com>, Zhikai Zhai
 <zhikai.zhai@amd.com>
Subject: [PATCH 11/29] drm/amd/display: Add Smart Power OLED pause command
Date: Tue, 15 Dec 2026 16:15:04 -0500
Message-ID: <0b964b12fea8c4f6d24c8fc94f52c2c748475a47.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD310:EE_|IA1PR12MB7662:EE_
X-MS-Office365-Filtering-Correlation-Id: dfb71fc9-b7b0-4d8a-456a-08df5af0e727
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261028144727099003|261022113327099003|261021135927099003|261021123027099003|261021121427099003|261021130227099003|261021133027099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261026135527099003|261022115727099003|261026140227099003|261026121527099003|261026130827099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: qhF0O7LMl7muqCt9kTFWLWoKbOSiiwc8xqlp56Bj4p+afPqCjJ4WiUmX1iU7ZeiILJvfa8Uy/m8XEuBfEwY5303cu6yuJbGPfcmtiy7wkRJ6XhMzKt9dBm+mqy5iu4F6y+zv4jdBaXee4lIyReJde6ulv5y9izpa/WZ1B89OG+uD7BTw+X5jSM5cbQT5ySQMrz7L1zMyedx870i7CAm4ZmK93lOL1bzc6WYx1RYFL77Vv3y49svW9IirCzPbmSyDfsnYqeGxFWo0zrXkBnYIQMdgYhDI/L6Fjm8x9/N2ulNRhRBT3jzvmYXKwisI1P9Ytxl8E0CGnysqaA0pqpctQeHqY5FEsn8kxu2YMEgr3/g9pHX7bSCUJEj+2iSxLQpz/pVkXcnNUzeE4spa9j/QcD5BqXFA6Ck7A7Tge3dVgWFkmZlT/OvGGZrCG5Z5xVw8Lnq3c3ujssEwzwij+HUw3IwS28PQYVHZG3FI1yRCyHmzXjqiOpcbIaV1roK5RnzZLvp2b0HJmssjoeGxF+30VfyJs0pkU1Z4xAXjXyj9vF6v9qazAYL6MtBHmr7cwr7mmdo50F1NdmvVp//Ne5UasgXqebroiuSBA0qE/1UMWDZfw1xgM3Q6jvvAlVJQ5n0pLFlzMSeL+NH9LujA9UfvAHclV1rxgRsk06giEUKoTmw7SoC4PGyNkelTzJAp5nKVIAqG3DEJL0ChnOqDbNdMdQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022113327099003)(261021135927099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026135527099003)(261022115727099003)(261026140227099003)(261026121527099003)(261026130827099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DN1D9l4ACZ11Kg+Ysu4QllHUacSXoqP9K32gz7iyT8UChcTelFfl5EWHXRVNumlNTf3qdnppeQgzMYYX2RzvnWv2AqURMkuy/gRBHHFfLj+bHegxazJZCHp0bWOUuAGohTxouRcKH14JTY/d5biFadiSnhpkUQ+mIwF0oeeBYbdH2JOwZ6/LxP5e/bv2sHTwpLDgDr7eMMK4QKFnvvelhbDfsRvQKaKtsTUUAqyxy/zf29A+tFaHMHZaREHUueq0guAMjy1t9VjJseGBmqNKr5qiBG9swyfs0+xTWLeubxXapk4yHLhRlz9lQa0ti28twUNv5bkMCHaNSQsKraqjOTBLLLtp4ADbduLMPbDT/doiBD4vfLSbhwPgTwpKuMnzL1aGe9TzAcqHjJrp9RvN5yaUSg3w9ilwCkkxwAYoUz9X+OBGdjAoUpHXIJw5QJ+/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:18:02.5892 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dfb71fc9-b7b0-4d8a-456a-08df5af0e727
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD310.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7662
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

From: Deshui Guo <deshui.guo@amd.com>

[WHY]
Driver SDP writes can race with DMCUB HDR SDP updates through the
shared VPG index/data registers.

[HOW]
Pause Smart Power OLED HDR SDP updates before driver packet
programming and resume afterward. Preserve firmware ownership of
the HDR SDP.

Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Signed-off-by: Deshui Guo <deshui.guo@amd.com>
Signed-off-by: Ian Chen <ian.chen@amd.com>
Signed-off-by: Zhikai Zhai <zhikai.zhai@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c  | 30 +++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h  | 13 +++++++
 .../dc/dio/dcn35/dcn35_dio_stream_encoder.c   | 37 ++++++++++++++++++-
 .../dc/dio/dcn42/dcn42_dio_stream_encoder.c   | 24 +++++++++++-
 4 files changed, 101 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
index 220e3fc34f3f..61720efb299c 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
@@ -2625,3 +2625,33 @@ void dc_dmub_srv_nbif_az_pme_restore(const struct dc_context *ctx, uint32_t az_i
 	/* AZ must be out of D3 before the endpoint is accessed, so wait for completion */
 	dc_wake_and_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT);
 }
+
+void dc_dmub_srv_smart_power_oled_pause(const struct dc_context *ctx, bool pause)
+{
+	struct dc_link *edp_links[MAX_NUM_EDP];
+	unsigned int edp_num = 0;
+	unsigned int panel_inst;
+	unsigned int i;
+	union dmub_rb_cmd cmd;
+
+	if (!ctx || !ctx->dmub_srv)
+		return;
+
+	dc_get_edp_links(ctx->dc, edp_links, &edp_num);
+
+	for (i = 0; i < edp_num; i++) {
+		if (!dc_get_edp_link_panel_inst(ctx->dc, edp_links[i], &panel_inst))
+			continue;
+
+		memset(&cmd, 0, sizeof(cmd));
+
+		cmd.smart_power_oled_pause.header.type = DMUB_CMD__SMART_POWER_OLED;
+		cmd.smart_power_oled_pause.header.sub_type = DMUB_CMD__SMART_POWER_OLED_PAUSE;
+		cmd.smart_power_oled_pause.header.payload_bytes = sizeof(cmd.smart_power_oled_pause.data);
+		cmd.smart_power_oled_pause.data.panel_inst = (uint8_t)panel_inst;
+		cmd.smart_power_oled_pause.data.pause = pause ? 1 : 0;
+
+		/* Pause must be acked before the driver touches the shared VPG index/data port */
+		dc_wake_and_execute_dmub_cmd(ctx, &cmd, DM_DMUB_WAIT_TYPE_WAIT);
+	}
+}
diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h
index 6c1e1b8f6d9b..0948c6de16b0 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h
@@ -508,4 +508,17 @@ void dc_dmub_srv_hubbub_set_riommu_pctrl(const struct dc_context *ctx, uint32_t
  */
 void dc_dmub_srv_nbif_az_pme_restore(const struct dc_context *ctx, uint32_t az_inst);
 
+/**
+ * dc_dmub_srv_smart_power_oled_pause() - Pause or resume Smart Power OLED HDR SDP updates.
+ *
+ * VPG packets are written through one shared index/data port; if DMUB updates the HDR SDP
+ * while the driver writes any other infopacket, both writes get corrupted. Driver VPG writes
+ * on a stream with firmware controlled HDR infopacket must be bracketed by pause and resume.
+ * Applies to every eDP panel instance.
+ *
+ * @ctx: DC context
+ * @pause: true to pause, false to resume
+ */
+void dc_dmub_srv_smart_power_oled_pause(const struct dc_context *ctx, bool pause);
+
 #endif /* _DMUB_DC_SRV_H_ */
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.c
index dabcb45840a7..4ca3bae9ef84 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn35/dcn35_dio_stream_encoder.c
@@ -31,6 +31,7 @@
 #include "hw_shared.h"
 #include "link_service.h"
 #include "dpcd_defs.h"
+#include "dc_dmub_srv.h"
 
 #define DC_LOGGER \
 		enc1->base.ctx->logger
@@ -441,6 +442,38 @@ static uint32_t enc35_get_pixels_per_cycle(struct stream_encoder *enc)
 	}
 }
 
+static void enc35_stream_encoder_update_dp_info_packets(
+	struct stream_encoder *enc,
+	const struct encoder_info_frame *info_frame)
+{
+	bool pause = info_frame->firmware_controlled_hdr_info_packet;
+
+	/* DMUB writes the HDR SDP through the same VPG index/data port */
+	if (pause)
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, true);
+
+	enc3_stream_encoder_update_dp_info_packets(enc, info_frame);
+
+	if (pause)
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, false);
+}
+
+static void enc35_dp_set_dsc_pps_info_packet(
+	struct stream_encoder *enc,
+	bool enable,
+	uint8_t *dsc_packed_pps,
+	bool immediate_update)
+{
+	/* Smart Power OLED state is not known here; pausing while it is off is harmless */
+	if (enable)
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, true);
+
+	enc3_dp_set_dsc_pps_info_packet(enc, enable, dsc_packed_pps, immediate_update);
+
+	if (enable)
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, false);
+}
+
 static const struct stream_encoder_funcs dcn35_str_enc_funcs = {
 	.dp_set_odm_combine =
 		enc314_dp_set_odm_combine,
@@ -459,7 +492,7 @@ static const struct stream_encoder_funcs dcn35_str_enc_funcs = {
 	.update_dp_info_packets_sdp_line_num =
 		enc3_stream_encoder_update_dp_info_packets_sdp_line_num,
 	.update_dp_info_packets =
-		enc3_stream_encoder_update_dp_info_packets,
+		enc35_stream_encoder_update_dp_info_packets,
 	.stop_dp_info_packets =
 		enc1_stream_encoder_stop_dp_info_packets,
 	.dp_blank =
@@ -483,7 +516,7 @@ static const struct stream_encoder_funcs dcn35_str_enc_funcs = {
 
 	.enc_read_state = enc314_read_state,
 	.dp_set_dsc_config = enc314_dp_set_dsc_config,
-	.dp_set_dsc_pps_info_packet = enc3_dp_set_dsc_pps_info_packet,
+	.dp_set_dsc_pps_info_packet = enc35_dp_set_dsc_pps_info_packet,
 	.set_dynamic_metadata = enc2_set_dynamic_metadata,
 	.hdmi_reset_stream_attribute = enc1_reset_hdmi_stream_attribute,
 	.enable_stream = enc35_stream_encoder_enable,
diff --git a/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_stream_encoder.c
index 98dc158e7094..3219d9cd5aa4 100644
--- a/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/dio/dcn42/dcn42_dio_stream_encoder.c
@@ -14,6 +14,7 @@
 #include "hw_shared.h"
 #include "link_service.h"
 #include "dpcd_defs.h"
+#include "dc_dmub_srv.h"
 
 #define DC_LOGGER \
 		enc1->base.ctx->logger
@@ -200,6 +201,22 @@ static void enc42_stream_encoder_update_hdmi_info_packets(
 	enc3_update_hdmi_info_packet(enc1, 6, &info_frame->vtem);
 }
 
+static void enc42_stream_encoder_update_dp_info_packets(
+	struct stream_encoder *enc,
+	const struct encoder_info_frame *info_frame)
+{
+	bool pause = info_frame->firmware_controlled_hdr_info_packet;
+
+	/* DMUB writes the HDR SDP through the same VPG index/data port */
+	if (pause)
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, true);
+
+	enc3_stream_encoder_update_dp_info_packets(enc, info_frame);
+
+	if (pause)
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, false);
+}
+
 static void enc42_dp_set_dsc_pps_info_packet(struct stream_encoder *enc,
 					bool enable,
 					uint8_t *dsc_packed_pps,
@@ -221,6 +238,9 @@ static void enc42_dp_set_dsc_pps_info_packet(struct stream_encoder *enc,
 		pps_sdp.hb2 = 127;
 		pps_sdp.hb3 = 0;
 
+		/* Smart Power OLED state is not known here; pausing while it is off is harmless */
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, true);
+
 		for (i = 0; i < 4; i++) {
 			memcpy(pps_sdp.sb, &dsc_packed_pps[i * 32], 32);
 			enc1->base.vpg->funcs->update_generic_info_packet(
@@ -230,6 +250,8 @@ static void enc42_dp_set_dsc_pps_info_packet(struct stream_encoder *enc,
 							immediate_update);
 		}
 
+		dc_dmub_srv_smart_power_oled_pause(enc->ctx, false);
+
 		/* SW should make sure VBID[6] update line number is bigger
 		 * than PPS transmit line number
 		 */
@@ -525,7 +547,7 @@ static const struct stream_encoder_funcs dcn42_str_enc_funcs = {
 	.update_dp_info_packets_sdp_line_num =
 		enc3_stream_encoder_update_dp_info_packets_sdp_line_num,
 	.update_dp_info_packets =
-		enc3_stream_encoder_update_dp_info_packets,
+		enc42_stream_encoder_update_dp_info_packets,
 	.stop_dp_info_packets =
 		enc42_stream_encoder_stop_dp_info_packets,
 	.dp_blank =
-- 
2.53.0

