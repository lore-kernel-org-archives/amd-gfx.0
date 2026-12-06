Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140C1606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDMrexJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42E8D10EAC9;
	Mon,  7 Dec 2026 04:11:55 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F74610EA37
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 19:50:30 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1576766f8f.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 11:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796586629; x=1797191429; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ffd1MBa/g1BTC+6ckbQNPVWC3mgSNJB5Tr0BOZQ0fCI=;
 b=vDMrexJQa8dqwSOX+3SZH9C9Cv+eOHfhsI5AERu2V53qECSUSvxbJ6lM5TQFaakgXi
 S4Rta1h0rYo/N6flFnGA50/4Ivb2aHPHYxQ3to7tc630EQ8Ole2+Lr9Je+X7hEn+n7ds
 T7pzjNj8xzwi8sISNe6hpaYFVYxY/4g1XHqwBO9eGw8/gzK8D9l0LsdgmTWbrFAuQ7Mj
 IzYNGqgTq6wkgaBgDGUgaesHRvD05nEjQhrzTdKW4mmPEoXnOlARAXr1V6qRVJM7PMdF
 MhX5cGZwP7W/zGmaVzU8mR1XuMpSg7YutizoZUHpsVaWjU6Q7NW6/DW0dpvv224Yg7FN
 k0BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796586629; x=1797191429;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ffd1MBa/g1BTC+6ckbQNPVWC3mgSNJB5Tr0BOZQ0fCI=;
 b=dho09Vv9+h02NrX5s4nIakFlMmyb621V+Tep2EG2pnvmA3iYfC4exLoXLF2x7zWWeo
 KrlOTuZEsBHd52Ik+xpEyEWNbjYmGpDbI1DiAcUWFchKmtjMitAWpXTb8HHpmdHczWhy
 jAglMnqnyzFdcbHzChbF6+se8GETQQBw9SLFysMJYyvn6P2MD2Ul6l9GL/JHaPNGim9u
 DdYPqHPy/nZnUL+5junOJEVUU2irSLj27p7urYJW7EaWUNOJQiODYAQMFCi3EERbC9Dy
 ooZq+6t3zE8TBDfHOR+VLGtDHqEowDoYTpz1Xt8FAfOvYs+5iX/t8tHKYnZyELEiK5P6
 teIw==
X-Gm-Message-State: AB4q+uG0HVddXtQ971Ida3El/Pj6hTmEytbaXqH0uHeUfdQmPg5yuUg4
 Yyrw6DYfp1/clug63/ONVNMK8FxnO8LwyraIN/0lNIm/4fCqhBBmDBC9XF5ZNuzv4PE=
X-Gm-Gg: AZFdTZf3U4y4Lg6bJHtayCR1z3LXqyXoB5GhPGAwMyvJiyPF5BMW6UmNBoQuRfd5R0C
 yZTrPbLbY7JUxpmGBQ7+ao1Gd0g7a2yvJRIxjjRXSzbYtay3XmZUk7ZLb6bA2K+ep7vURIWDgnD
 TX6cKvRcq4J1Ahlw++Tj8sTHN1S5vduzDfqTi41bfX/lAw2ic9MnZHCiyYWdbXe0XhvqRrzMb9n
 JWM48g2ARrAJXJWOT7utR2tPuytFdHaXrwpxH5AE1i1NwhF3UxvAQzKhaQDdHhCAz7jO180rheC
 rueUYZFcAeosVu6o/V98METU8vlwSFO9RSS5xMwqqmAoRsEyfuy7qF1bW+z6+HhbmuYQaQ9jpcn
 0QAEygjtpINXP5zEIMharC8Rq6yhIyrmmZJETc2ZIbhc7KXEox1gY0m2jh7a55ptZz7JEcpw4BM
 am/PG54Vb7PK53SwLkSmTHVo9zgMjGRSFNzTxC7EUf1criJsDaHM1W1DCQPe70DMZofvPBJ2CkE
 Kr4lHhOR4Yad7QTY5Tc571L2RQNPqHqr+7uQ1z5DFWoK+cywNa2mzxxJvifktcIS9C2yRzkah46
 DQAqWqm1+K4Pu/vXvJ0Z3ctbTs00P12ck11XuFoY922gJFZxxisqndceQxg+GQ1GhKHoJYmusdc
 IrnUTOjSbjXaXqg2nywKL
X-Received: by 2002:a05:6000:1865:b0:4b9:15d1:46c9 with SMTP id
 ffacd0b85a97d-4d1e23601d0mr17549247f8f.5.1796586628568; 
 Sun, 06 Dec 2026 11:50:28 -0800 (PST)
Received: from chris-950XGK.powerhub ([2a0a:ef40:7a7:b801:a15b:61be:399a:6bd1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17445284esm20592398f8f.44.2026.12.06.11.50.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:50:28 -0800 (PST)
From: Chris Dixon <chris.dixon.78.burnbridge@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 alexander.deucher@amd.com, jerry.zuo@amd.com
Subject: [PATCH] drm/amd/display: Request ALLM for game content
Date: Sun,  6 Dec 2026 19:50:18 +0000
Message-ID: <20261206195018.2405891-1-chris.dixon.78.burnbridge@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Dixon <meischris39@hotmail.com>

An HDMI sink switches to its low latency (game) mode when the HDMI Forum
vendor specific infoframe sets ALLM_Mode. amdgpu_dm only sets it while
Gaming-VRR is active, so a game shown at a fixed refresh rate never gets
it, even when userspace marks the connector's content type as Game.
Request ALLM as well while the content type is Game.

A change of content type forced a modeset, but with unchanged timing DC
keeps the pipe and never reprograms its infoframes, so neither the AVI
content type nor ALLM reached the sink. Don't force the modeset; send
the change to the running stream as a stream update, as is done for HDR
metadata.

Tested with this change on Linux 7.4-rc4, on a Radeon 780M (DCN 3.1.4)
driving an LG G4 through a Denon AVR: the TV enters its game mode when
Kodi sets the content type to Game for a full screen game, and leaves it
for video.

Signed-off-by: Chris Dixon <meischris39@hotmail.com>
---
Only the VRR case sets ALLM today (b8c5253316c1). Userspace that marks a
full screen game with the Game content type, such as Kodi on GBM, gets
no ALLM when VRR is off or not supported.

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c    | 16 +++++++++++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c  |  8 +++++---
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.h  |  4 ++--
 .../amd/display/amdgpu_dm/amdgpu_dm_freesync.c   |  6 ++++--
 4 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index f3fe64288312..fd2d9ae3d3b8 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -5501,6 +5501,7 @@ static void amdgpu_dm_atomic_commit_tail(struct drm_atomic_commit *state)
 		struct dc_info_packet hdr_packet;
 		struct dc_stream_status *status = NULL;
 		bool abm_changed, hdr_changed, scaling_changed, output_color_space_changed = false;
+		bool content_type_changed;
 		struct dm_sr_hold sr_hold = {};
 		bool updated;
 
@@ -5534,7 +5535,10 @@ static void amdgpu_dm_atomic_commit_tail(struct drm_atomic_commit *state)
 		hdr_changed =
 			!drm_connector_atomic_hdr_metadata_equal(old_con_state, new_con_state);
 
-		if (!scaling_changed && !abm_changed && !hdr_changed && !output_color_space_changed)
+		content_type_changed = new_con_state->content_type != old_con_state->content_type;
+
+		if (!scaling_changed && !abm_changed && !hdr_changed &&
+		    !output_color_space_changed && !content_type_changed)
 			continue;
 
 		stream_update.stream = dm_new_crtc_state->stream;
@@ -5566,6 +5570,16 @@ static void amdgpu_dm_atomic_commit_tail(struct drm_atomic_commit *state)
 			stream_update.hdr_static_metadata = &hdr_packet;
 		}
 
+		if (content_type_changed) {
+			struct dc_stream_state *stream = dm_new_crtc_state->stream;
+
+			stream->content_type = get_output_content_type(new_con_state);
+			/* ALLM follows the content type; this commit may not flip. */
+			amdgpu_dm_update_freesync_state_on_stream(dm, dm_new_crtc_state,
+								  stream, NULL, 0);
+			stream_update.vsp_infopacket = &stream->vsp_infopacket;
+		}
+
 		status = dc_stream_get_status(dm_new_crtc_state->stream);
 
 		if (WARN_ON(!status))
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 1acc2b44c968..913c6686088f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -820,7 +820,7 @@ amdgpu_dm_get_output_color_space(const struct dc_crtc_timing *dc_crtc_timing,
 }
 EXPORT_IF_KUNIT(amdgpu_dm_get_output_color_space);
 
-STATIC_IFN_KUNIT enum display_content_type
+enum display_content_type
 get_output_content_type(const struct drm_connector_state *connector_state)
 {
 	switch (connector_state->content_type) {
@@ -2732,12 +2732,14 @@ amdgpu_dm_connector_atomic_check(struct drm_connector *conn,
 		new_crtc_state->mode_changed = true;
 	}
 
+	/*
+	 * A modeset with unchanged timing keeps the old infoframes, so the
+	 * content type is sent with a stream update in commit_tail instead.
+	 */
 	if (new_con_state->content_type != old_con_state->content_type) {
 		new_crtc_state = drm_atomic_get_crtc_state(state, crtc);
 		if (IS_ERR(new_crtc_state))
 			return PTR_ERR(new_crtc_state);
-
-		new_crtc_state->mode_changed = true;
 	}
 
 	if (!drm_connector_atomic_hdr_metadata_equal(old_con_state, new_con_state)) {
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h
index 496d2037e0c0..eeb4fc75f4e3 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.h
@@ -131,6 +131,8 @@ enum dc_color_space
 amdgpu_dm_get_output_color_space(const struct dc_crtc_timing *dc_crtc_timing,
 		       const struct drm_connector_state *connector_state,
 		       enum signal_type signal);
+enum display_content_type
+get_output_content_type(const struct drm_connector_state *connector_state);
 
 struct drm_display_mode *
 amdgpu_dm_get_highest_refresh_rate_mode(struct amdgpu_dm_connector *aconnector,
@@ -209,8 +211,6 @@ amdgpu_dm_connector_detect(struct drm_connector *connector, bool force);
 void amdgpu_dm_connector_unregister(struct drm_connector *connector);
 int amdgpu_dm_connector_late_register(struct drm_connector *connector);
 void amdgpu_dm_connector_destroy(struct drm_connector *connector);
-enum display_content_type
-get_output_content_type(const struct drm_connector_state *connector_state);
 bool adjust_colour_depth_from_display_info(struct dc_crtc_timing *timing_out,
 					   const struct drm_display_info *info);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
index 318b0c5c1dcb..6c3f09607520 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
@@ -348,7 +348,8 @@ void amdgpu_dm_update_freesync_state_on_stream(
 	/*
 	 * HDMI ALLM: when Gaming-VRR is active (VRR_EN=1) and the sink
 	 * advertises ALLM in the SCDS, the Source shall transmit the HF-VSIF
-	 * with ALLM_Mode=1 (HDMI 2.1 Section 7.6.6).
+	 * with ALLM_Mode=1 (HDMI 2.1 Section 7.6.6). Game content asks for it
+	 * too, so that a sink lowers its latency for a game shown without VRR.
 	 */
 	if (new_stream->signal == SIGNAL_TYPE_HDMI_TYPE_A ||
 	    new_stream->signal == SIGNAL_TYPE_HDMI_FRL) {
@@ -356,7 +357,8 @@ void amdgpu_dm_update_freesync_state_on_stream(
 		bool sink_allm = aconn && aconn->base.display_info.hdmi.allm;
 		bool allm = sink_allm &&
 			(vrr_params.state == VRR_STATE_ACTIVE_VARIABLE ||
-			 vrr_params.state == VRR_STATE_ACTIVE_FIXED);
+			 vrr_params.state == VRR_STATE_ACTIVE_FIXED ||
+			 new_stream->content_type == DISPLAY_CONTENT_TYPE_GAME);
 		bool allm_changed;
 
 		mod_build_hf_vsif_infopacket(new_stream, &vsp_infopacket, allm, allm);
-- 
2.53.0

