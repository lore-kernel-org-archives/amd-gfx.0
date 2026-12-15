Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A1C606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F8tHQufc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B97E81122D6;
	Tue, 15 Dec 2026 21:21:33 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010010.outbound.protection.outlook.com [52.101.61.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 319A41122E1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:21:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wxTbqnawj/JLLP5TSE3f+wnxNVhkX42jDJhxhbpnZeIf/ulLeu3o9lCHjBVgHxJ8Z42YaVxUOa+j7rL1Fw9IOmARuOy49vA9NTClQHP/CVnAouFhzPbB8WUaQ/Rv8PM5ZWCNOhjk7GkaUNsNEpJVv/HlXpMvJ09/a7RC8pvHtYA4WPNmjX82C5T66l4RPhX5cyrJpDLSLtBL3wLR5Y4QmsrXOuZxPD2sIRF7eS+btguff/PcI1vmX9RaBH7C5WdqAoCDK2xxnoRvuojMmtXdIUfuvnR4lrGkzimWe5S/6jS48IDM1LI0cyNh4gbwz7qIEMB04TvHknWyKiPcVsCZKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oe9gnZjCx8TwsHHi4c/bB/3XRslDkw4KwmZqA+M9eXs=;
 b=YNPl1kcrT/HBpWFlOdHphHupl0IpRgwnuSxazqKITR/NRuuOxTd/TD1QtO9erwqPsHFkf8Atijd3vpKSJHASiXQLwuBCHAo+02qqL+7jbk7wwtJEQbG4pgS1gk/1U4OAs6yDDG0mGJ8uS1oFtoTPtQ8CQ9bqtgWCQMDiRtOtxfDtBJnDYbLLabQ1xe64o2P93VJUhOMC7tNHeNAhpFG0wj9y3lHCZkGfEjb7/zNdoM/CgSqNzJCn2HAjQK1B42zXPn24cpPc1m8z8NZbYhp5k4Iloz8vsv3WbqxAPynehQN5+ID15Nk6UEcdYSWVuvBU1KoWfeIxFXn+TfYD+ohgMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oe9gnZjCx8TwsHHi4c/bB/3XRslDkw4KwmZqA+M9eXs=;
 b=F8tHQufc5utE9gQGNJ3WpkXRNyLjjfbNOpETadLandK7WN+oQBy7am48VXQP+8rL4FSeVi0nycjTvvTAMbnPXX7HjKni8DbHcS+nZf9sz+9TBX+RfUJeW9Lc0urApJe8j6jnPagofyL8UcDT1KPiRcmoJV1t3X72o0q6Ze7KDlM=
Received: from MW4P222CA0004.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::9)
 by SADPR12MB032656.namprd12.prod.outlook.com (2603:10b6:802:107::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:21:23 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:114:cafe::93) by MW4P222CA0004.outlook.office365.com
 (2603:10b6:303:114::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:21:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:21:22 +0000
Received: from MKMAUYOUSOF02.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:21:21 -0600
From: Dmitry Artemenko <dmitry.artemenko@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Taimur Hassan <Syed.Hassan@amd.com>
Subject: [PATCH 22/29] drm/amd/display: Report whether a cursor update is
 waiting for VUPDATE
Date: Tue, 15 Dec 2026 16:15:15 -0500
Message-ID: <657c6ef4aaf2fbe6e52340e37ede5fcbbdaa96a1.1797368165.git.dmitry.artemenko@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|SADPR12MB032656:EE_
X-MS-Office365-Filtering-Correlation-Id: a6e71fde-8eeb-4de7-bd3e-08df5af15e83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: W+h5+anYoOcWanRxQjpNzYFjvcjfZiMwchEKoQenvOxXrN+ASRZPvye5yyhAc1V8kKvvf/pV/fUHOHzlt6ucmulyUwl9VqZL0jGabTb+1UEXxcXrXrZthFkJyy+swkL6MFuScCc51KVFC4ubk4aUMDV2HPgkznHHj05VvLfs7k45q2nm3FF9EQqt4h2JPv7M/GLRaCpUXh+SDrFn+zm12qm8ZpjnO49iEKW9Wy0/hYRUaDOTrxRUJjvhV/pPAB+CxmPoTkeJ2YmecOsHBzXorThT13QtUK2yUAgU0rUODavQnvkNS0hz9xdfQeEmE71DRk2sOOPMRhrhr3jc+QM02m6Z6Y/HDJJDWPxL5iLmE6Yh8BEaj+9SY/7G3hidZrk5aVG23C0Gnsq2YuoAN2aTQliWm4ZCmEw4cpWozeTjcPcRBndAvhszFupphhwucabkirDPa8x8M6KHpku4iMdhq+6XN56zPq7B0T1HnBnuvtVzdimmPPawhnVwTROp1fbULI0j3W4VArwPVDO9nWz2kd9KjbwbsFLrsG66S3o5BUemFdVHkqtmJC1Awa0+SeePTNVn8OBUhk7DM1zPAaRe2J6uD3k/b8DvwwuLmMdKxKqEWjvp6XTkAXLlQjggH6QiqndanjmR2svPsJZy4Tp7Ffvn+FP0U/rMm04C/JSm/k10BePMuKxRF7HYN+ldBA5GFrGYTiQUs+w/c/v2/U0W4g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: v8hqB/IShjbmlTFrwUmMQcB1SJqTQKiEAtAk5kbxF9gyJmmKsnFw8BFl2c7ZbXsSp3dqc2K8B9kg7S0yJdGVjzI3NdYFo5jEipEruFjE0LQyH3lKB28gUb7P4GuFDkasp88kGLzLrs7mv1/V15K6AobMnx9MtGpxThmYMSHziUg39R7GeGj02XdVya+QeV+AsyUv/PxPhRlDUyg2wb8EZ2i4tvjZ2NVrHA4ma6WeLz1m1Ek0B/5GTpJqiDKdagipkHo3NdkKGY9lXh6bvQmL3uHMv7aVoJgbJ0y0GyC4je3Aie5EP6SSZNVKSDrUJz1p6aDeK+ra7hLnYmn9ngWQayC889tEocrQZ+U6xzLVCn7LnPK1WpPK9D9GouOk+PMEnStMMziH0pztciWKyjWwS4YayWIEHZuxcfa+w1BHIyTQOlDHZA5PFwV/2hOl3AAv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:21:22.7763 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6e71fde-8eeb-4de7-bd3e-08df5af15e83
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SADPR12MB032656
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

From: Taimur Hassan <Syed.Hassan@amd.com>

[Why]
Needs to tell whether a cursor update latched at the VUPDATE it was meant
for. OTG reports this in OTG_PIPE_UPDATE_STATUS.OTG_CURSOR_UPDATE_PENDING;
set by a cursor write, including a HUBP-only position write, stays set
while the cursor lock holds the update back, and clears when the update
latches.

[How]
- Add the timing_generator hook get_cursor_update_pending, implemented by
  optc2_get_cursor_update_pending, and wire it into the OTG function
  tables.
- Add OTG_PIPE_UPDATE_STATUS to the OPTC register list for ASICs that
  need it.
- Add dc_stream_get_cursor_update_status(), a read-only query of the
  stream's OTG that also reports whether DMUB cursor offload is on. Like
  dc_stream_get_vblank_counter it exits IPS before the read, and it
  returns false when the ASIC cannot report the bit.

Signed-off-by: Taimur Hassan <Syed.Hassan@amd.com>
Signed-off-by: Dmitry Artemenko <dmitry.artemenko@amd.com>
---
 .../gpu/drm/amd/display/dc/core/dc_stream.c   | 32 +++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_stream.h    | 15 +++++++++
 .../amd/display/dc/inc/hw/timing_generator.h  |  1 +
 .../amd/display/dc/optc/dcn20/dcn20_optc.c    | 14 ++++++++
 .../amd/display/dc/optc/dcn20/dcn20_optc.h    |  1 +
 .../amd/display/dc/optc/dcn30/dcn30_optc.c    |  1 +
 .../amd/display/dc/optc/dcn301/dcn301_optc.c  |  1 +
 .../amd/display/dc/optc/dcn31/dcn31_optc.c    |  1 +
 .../amd/display/dc/optc/dcn314/dcn314_optc.c  |  1 +
 .../amd/display/dc/optc/dcn32/dcn32_optc.c    |  1 +
 .../amd/display/dc/optc/dcn35/dcn35_optc.c    |  1 +
 .../amd/display/dc/optc/dcn401/dcn401_optc.c  |  1 +
 .../amd/display/dc/optc/dcn42/dcn42_optc.c    |  1 +
 .../amd/display/dc/optc/dcn60/dcn60_optc.c    |  1 +
 .../dc/resource/dcn35/dcn35_resource.h        |  1 +
 15 files changed, 73 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_stream.c b/drivers/gpu/drm/amd/display/dc/core/dc_stream.c
index 01b5ddd87289..29e09109f5ec 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_stream.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_stream.c
@@ -876,6 +876,38 @@ uint32_t dc_otg_get_vblank_counter(struct dc *dc, int otg_inst)
 	return tg->funcs->get_frame_count(tg);
 }
 
+bool dc_stream_get_cursor_update_status(const struct dc_stream_state *stream,
+		struct dc_cursor_update_status *status)
+{
+	uint8_t i;
+	struct dc *dc;
+	struct resource_context *res_ctx;
+
+	if (!stream || !stream->ctx || !status)
+		return false;
+
+	dc = stream->ctx->dc;
+	res_ctx = &dc->current_state->res_ctx;
+
+	for (i = 0; i < MAX_PIPES; i++) {
+		struct timing_generator *tg = res_ctx->pipe_ctx[i].stream_res.tg;
+
+		if (res_ctx->pipe_ctx[i].stream != stream || !tg)
+			continue;
+
+		if (!tg->funcs->get_cursor_update_pending)
+			return false;
+
+		dc_exit_ips_for_hw_access(dc);
+
+		status->update_pending = tg->funcs->get_cursor_update_pending(tg);
+		status->fw_offload = dc_dmub_srv_is_cursor_offload_enabled(dc);
+		return true;
+	}
+
+	return false;
+}
+
 bool dc_stream_send_dp_sdp(const struct dc_stream_state *stream,
 		const uint8_t *custom_sdp_message,
 		unsigned int sdp_message_size)
diff --git a/drivers/gpu/drm/amd/display/dc/dc_stream.h b/drivers/gpu/drm/amd/display/dc/dc_stream.h
index e507d334d598..951091a549fb 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_stream.h
+++ b/drivers/gpu/drm/amd/display/dc/dc_stream.h
@@ -454,6 +454,21 @@ struct dc_stream_state *dc_get_stream_at_index(struct dc *dc, uint8_t i);
 uint32_t dc_stream_get_vblank_counter(const struct dc_stream_state *stream);
 uint32_t dc_otg_get_vblank_counter(struct dc *dc, int otg_inst);
 
+struct dc_cursor_update_status {
+	/* a cursor write is waiting for VUPDATE */
+	bool update_pending;
+	/* DMUB firmware programs the cursor, so a write may not have reached the hardware yet */
+	bool fw_offload;
+};
+
+/*
+ * Read whether a cursor update of the stream's OTG is waiting for VUPDATE.
+ * Read only; exits IPS like dc_stream_get_vblank_counter. Returns false if the
+ * ASIC cannot report it or the stream has no OTG.
+ */
+bool dc_stream_get_cursor_update_status(const struct dc_stream_state *stream,
+		struct dc_cursor_update_status *status);
+
 /*
  * Send dp sdp message.
  */
diff --git a/drivers/gpu/drm/amd/display/dc/inc/hw/timing_generator.h b/drivers/gpu/drm/amd/display/dc/inc/hw/timing_generator.h
index c538e89bfac4..799f729a635d 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/hw/timing_generator.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/hw/timing_generator.h
@@ -516,6 +516,7 @@ struct timing_generator_funcs {
 	bool (*get_optc_double_buffer_pending)(struct timing_generator *tg);
 	bool (*get_otg_double_buffer_pending)(struct timing_generator *tg);
 	bool (*get_pipe_update_pending)(struct timing_generator *tg);
+	bool (*get_cursor_update_pending)(struct timing_generator *tg);
 	void (*set_vupdate_keepout)(struct timing_generator *tg, bool enable);
 	bool (*wait_update_lock_status)(struct timing_generator *tg, bool locked);
 	void (*read_otg_state)(struct timing_generator *tg, struct dcn_otg_state *s);
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.c
index 2cdfe3d7a0ea..211d4642d501 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.c
@@ -506,6 +506,19 @@ void optc2_get_last_used_drr_vtotal(struct timing_generator *optc, uint32_t *ref
 	REG_GET(OTG_DRR_CONTROL, OTG_V_TOTAL_LAST_USED_BY_DRR, refresh_rate);
 }
 
+/* A cursor write of this OTG is waiting for VUPDATE: VUPDATE has not come yet, or the cursor lock
+ * held it back.
+ */
+bool optc2_get_cursor_update_pending(struct timing_generator *optc)
+{
+	struct optc *optc1 = DCN10TG_FROM_TG(optc);
+	uint32_t cursor_update_pending = 0;
+
+	REG_GET(OTG_PIPE_UPDATE_STATUS, OTG_CURSOR_UPDATE_PENDING, &cursor_update_pending);
+
+	return cursor_update_pending == 1;
+}
+
 static const struct timing_generator_funcs dcn20_tg_funcs = {
 		.validate_timing = optc1_validate_timing,
 		.program_timing = optc1_program_timing,
@@ -567,6 +580,7 @@ static const struct timing_generator_funcs dcn20_tg_funcs = {
 		.align_vblanks = optc2_align_vblanks,
 		.is_two_pixels_per_container = optc1_is_two_pixels_per_container,
 		.read_otg_state = optc1_read_otg_state,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 };
 
 void dcn20_timing_generator_init(struct optc *optc1)
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.h b/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.h
index 928e110b95fb..7ca43f0c9e89 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.h
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn20/dcn20_optc.h
@@ -123,6 +123,7 @@ void optc2_lock_doublebuffer_disable(struct timing_generator *optc);
 void optc2_lock_doublebuffer_enable(struct timing_generator *optc);
 void optc2_setup_manual_trigger(struct timing_generator *optc);
 void optc2_program_manual_trigger(struct timing_generator *optc);
+bool optc2_get_cursor_update_pending(struct timing_generator *optc);
 bool optc2_configure_crc(struct timing_generator *optc,
 			  const struct crc_params *params);
 #endif /* __DC_OPTC_DCN20_H__ */
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn30/dcn30_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn30/dcn30_optc.c
index 90ec4cb8a9dd..e7478de5a96f 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn30/dcn30_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn30/dcn30_optc.c
@@ -377,6 +377,7 @@ static const struct timing_generator_funcs dcn30_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn301/dcn301_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn301/dcn301_optc.c
index 38f85bc2681a..7c7072c75fef 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn301/dcn301_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn301/dcn301_optc.c
@@ -122,6 +122,7 @@ static const struct timing_generator_funcs dcn30_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c
index 7706f5f16a68..c009df9cbf59 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn31/dcn31_optc.c
@@ -470,6 +470,7 @@ static const struct timing_generator_funcs dcn31_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c
index 5ec70e849cce..1ca4633340d8 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn314/dcn314_optc.c
@@ -207,6 +207,7 @@ static const struct timing_generator_funcs dcn314_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn32/dcn32_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn32/dcn32_optc.c
index f9e05efcad98..60cc2b5543af 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn32/dcn32_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn32/dcn32_optc.c
@@ -308,6 +308,7 @@ static const struct timing_generator_funcs dcn32_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c
index b4b4792167dd..834d62749ba8 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn35/dcn35_optc.c
@@ -570,6 +570,7 @@ static const struct timing_generator_funcs dcn35_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn401/dcn401_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn401/dcn401_optc.c
index 5fcdd74eb4a0..8be70e2ac5eb 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn401/dcn401_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn401/dcn401_optc.c
@@ -476,6 +476,7 @@ static const struct timing_generator_funcs dcn401_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn42/dcn42_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn42/dcn42_optc.c
index 1e4f2051d732..1905d8000c22 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn42/dcn42_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn42/dcn42_optc.c
@@ -212,6 +212,7 @@ static struct timing_generator_funcs dcn42_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/optc/dcn60/dcn60_optc.c b/drivers/gpu/drm/amd/display/dc/optc/dcn60/dcn60_optc.c
index 1257a540bc59..6a59cbb5dd8c 100644
--- a/drivers/gpu/drm/amd/display/dc/optc/dcn60/dcn60_optc.c
+++ b/drivers/gpu/drm/amd/display/dc/optc/dcn60/dcn60_optc.c
@@ -119,6 +119,7 @@ static const struct timing_generator_funcs dcn60_tg_funcs = {
 		.is_counter_moving = optc1_is_counter_moving,
 		.get_position = optc1_get_position,
 		.get_frame_count = optc1_get_vblank_counter,
+		.get_cursor_update_pending = optc2_get_cursor_update_pending,
 		.get_scanoutpos = optc1_get_crtc_scanoutpos,
 		.get_otg_active_size = optc1_get_otg_active_size,
 		.set_early_control = optc1_set_early_control,
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.h b/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.h
index 6c2c61c711b9..001905344345 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.h
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn35/dcn35_resource.h
@@ -250,6 +250,7 @@ struct resource_pool *dcn35_create_resource_pool(
 	SRI_ARR(OTG_STATUS, OTG, inst),\
 	SRI_ARR(OTG_STATUS_POSITION, OTG, inst),\
 	SRI_ARR(OTG_NOM_VERT_POSITION, OTG, inst),\
+	SRI_ARR(OTG_PIPE_UPDATE_STATUS, OTG, inst),\
 	SRI_ARR(OTG_M_CONST_DTO0, OTG, inst),\
 	SRI_ARR(OTG_M_CONST_DTO1, OTG, inst),\
 	SRI_ARR(OTG_CLOCK_CONTROL, OTG, inst),\
-- 
2.53.0

