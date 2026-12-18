Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A5F606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verwilst.be header.i=@verwilst.be header.a=rsa-sha256 header.s=protonmail3 header.b=QU6D38wl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E02D10E62C;
	Sun, 20 Dec 2026 11:04:28 +0000 (UTC)
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch
 [109.224.244.107])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 301E110EA28
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 21:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verwilst.be;
 s=protonmail3; t=1797628799; x=1797887999;
 bh=jlw2gl0hRvEy1PFmnd7wVJd4t7QJZSBTRAJ3/ATk6yw=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=QU6D38wl58N31u40djf2LeS4nYpdsTRBkEgPlPEyiFZNLKRe3SobDNfpvV6uF6tNJ
 gpoFnwh1nNO+cfRZRBnr8TXpeoCiuUnS+eCzPG0pPy/AP4RFIreSlvPD+5gEYrF83+
 tSvP2ziPH7yfiQsIygJVxFUFQ8POfbcc+HD1sFfAejUmxxSsrs4fv54V2K/KqPEWyg
 4u18XVZupUaSpszsfOHfqFn73/xVA3QUfwu0o75PMVYa9mQf+aXbmW+ojBq4H36g3u
 sB6fd81YEVygXBvClDnxUJsE+qHeFL8Y2AJfRYc5XHVbMGL3NbdnIphzrAHS9OoGFX
 EZEKywMA1a4KA==
X-Pm-Submission-Id: 4jrgXV4hJSz1DDqy
From: Bart Verwilst <bart@verwilst.be>
To: amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 alexander.deucher@amd.com, Wayne.Lin@amd.com
Subject: [PATCH v5] drm/amd/display: don't tear down a link again for a
 DPMS-off stream
Date: Fri, 18 Dec 2026 22:18:50 +0100
Message-ID: <20261218211850.25613-1-bart@verwilst.be>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217202644.10361-1-bart@verwilst.be>
References: <20261217202644.10361-1-bart@verwilst.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

reset_back_end_for_pipe() calls link_set_dpms_off() for a stream that is
already DPMS off when link->link_status.link_active is set. That fallback
covers a link lit up by VBIOS that DC thinks is off (fastboot, resume from
S4). It also fires when the link is active because a different stream is
now using it, and then it powers the sink down and turns the PHY off under
that stream.

This happens when a sink switches between SST and MST on the same link.
The Samsung Odyssey Neo G9 57" does that when Picture-by-Picture is
toggled in its OSD: PbP is a 3840x2160 SST stream over HBR2 (8b/10b),
fullscreen is a 7680x2160 MST stream with DSC over UHBR13.5 (128b/132b).
On PbP off, link detection turns the old SST stream DPMS off and trains
the link for MST. Userspace commits the new MST stream while the old SST
stream is still in the state. When it then disables the old CRTC,
reset_back_end_for_pipe() tears the link down a second time for the
already-off stream:

  all_streams_dpms_off link=2: stream A sig=20 dpms_off now=1
  commit_streams: stream A sig=20 dpms_off=1, stream B sig=40 dpms_off=0
  DPCD 0x001c0 AUX <- 01 00 3e     (MST payload for stream B, ACT ok)
  reset_back_end: stream A sig=20 dpms_off=1 link_active=1
  link_set_dpms_off ... signal=20 link=2 sink_count=1
  DPCD 0x00600 AUX <- 02           (sink to D3 under stream B)

On Navi 48 (DCN 4.0.1) the GPU locks up about 2.5 s later and needs a
hard reset.

Skip the link_active fallback when another stream that is not DPMS off
uses the same link. That stream owns the link now. A stream that is not
DPMS off is still torn down as before.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5671
Signed-off-by: Bart Verwilst <bart@verwilst.be>
---
v5: different approach, replaces both patches of v4. Logging on the
affected system showed that the stale stream is already DPMS off after
link detection and is torn down a second time only through the
link_active fallback in reset_back_end_for_pipe(). Fix that instead of
adding a partial teardown path to link_set_dpms_off_v1(), so v4 1/2 is
not needed either: the MST payload is released once. This also makes
the issues raised by the Sashiko reviews of v2-v4 moot, as that code is
gone.

Tested on 7.3.9 (RX 9070 XT, DCN 4.0.1, Odyssey Neo G9 57"): PbP off and
on, and DPMS sleep/wake in fullscreen, with logging of dpms_off,
link_active and the MST payload state at each teardown. No hangs, the
MST payload always starts at slot 0 and is released exactly once.

Not covered: if link detection does not turn the stale stream DPMS off
(non-destructive verification, e.g. 8b/10b with an MST-capable sink),
the stale stream is still enabled and gets a regular teardown. This
monitor always takes the destructive path, so I could not test that
case.

v4: https://lore.kernel.org/amd-gfx/20261217202644.10361-1-bart@verwilst.be/
v3: https://lore.kernel.org/amd-gfx/20261126173156.13147-1-bart@verwilst.be/
v2: https://lore.kernel.org/amd-gfx/20261126110042.14612-1-bart@verwilst.be/
v1: https://lore.kernel.org/amd-gfx/20261125184208.36789-1-bart@verwilst.be/

 .../gpu/drm/amd/display/dc/core/dc_resource.c | 26 +++++++++++++++++++
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   |  4 ++-
 .../amd/display/dc/hwss/dcn20/dcn20_hwseq.c   |  4 ++-
 .../amd/display/dc/hwss/dcn31/dcn31_hwseq.c   |  4 ++-
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |  4 ++-
 drivers/gpu/drm/amd/display/dc/inc/resource.h |  3 +++
 6 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index 3930e8e..61e15d7 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -6454,3 +6454,29 @@ bool resource_is_hpo_acquired(struct dc_state *context)
 
 	return false;
 }
+
+/*
+ * Returns true if another stream that is not DPMS off drives the link of
+ * @pipe_ctx's stream in the current state.
+ */
+bool resource_is_link_in_use_by_other_stream(const struct dc *dc,
+					     const struct pipe_ctx *pipe_ctx)
+{
+	const struct dc_link *link = pipe_ctx->stream->link;
+	int i;
+
+	for (i = 0; i < dc->res_pool->pipe_count; i++) {
+		const struct pipe_ctx *pipe =
+				&dc->current_state->res_ctx.pipe_ctx[i];
+
+		if (pipe == pipe_ctx || !pipe->stream ||
+		    pipe->stream == pipe_ctx->stream ||
+		    !resource_is_pipe_type(pipe, OTG_MASTER))
+			continue;
+
+		if (pipe->stream->link == link && !pipe->stream->dpms_off)
+			return true;
+	}
+
+	return false;
+}
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
index cac132a..e4d030e 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c
@@ -1372,7 +1372,9 @@ static void dcn10_reset_back_end_for_pipe(
 	 * screen only, the dpms_off would be true but
 	 * VBIOS lit up eDP, so check link status too.
 	 */
-	if (!pipe_ctx->stream->dpms_off || link->link_status.link_active)
+	if (!pipe_ctx->stream->dpms_off ||
+	    (link->link_status.link_active &&
+	     !resource_is_link_in_use_by_other_stream(dc, pipe_ctx)))
 		dc->link_srv->set_dpms_off(pipe_ctx);
 	else if (pipe_ctx->stream_res.audio)
 		dc->hwss.disable_audio_stream(pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
index 0f88195..9808022 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c
@@ -2930,7 +2930,9 @@ void dcn20_reset_back_end_for_pipe(
 	 * screen only, the dpms_off would be true but
 	 * VBIOS lit up eDP, so check link status too.
 	 */
-	if (!pipe_ctx->stream->dpms_off || link->link_status.link_active)
+	if (!pipe_ctx->stream->dpms_off ||
+	    (link->link_status.link_active &&
+	     !resource_is_link_in_use_by_other_stream(dc, pipe_ctx)))
 		dc->link_srv->set_dpms_off(pipe_ctx);
 	else if (pipe_ctx->stream_res.audio)
 		dc->hwss.disable_audio_stream(pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c
index e90afdd..be7eddf 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c
@@ -592,7 +592,9 @@ static void dcn31_reset_back_end_for_pipe(
 	 * screen only, the dpms_off would be true but
 	 * VBIOS lit up eDP, so check link status too.
 	 */
-	if (!pipe_ctx->stream->dpms_off || link->link_status.link_active)
+	if (!pipe_ctx->stream->dpms_off ||
+	    (link->link_status.link_active &&
+	     !resource_is_link_in_use_by_other_stream(dc, pipe_ctx)))
 		dc->link_srv->set_dpms_off(pipe_ctx);
 	else if (pipe_ctx->stream_res.audio)
 		dc->hwss.disable_audio_stream(pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
index 01ee57c..904e6cd 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
@@ -2136,7 +2136,9 @@ void dcn401_reset_back_end_for_pipe(
 		/* Forced psr is active for seamless switch; skip dpms-off. */
 		if (pipe_ctx->stream_res.audio)
 			dc->hwss.disable_audio_stream(pipe_ctx);
-	} else if (!pipe_ctx->stream->dpms_off || link->link_status.link_active)
+	} else if (!pipe_ctx->stream->dpms_off ||
+		   (link->link_status.link_active &&
+		    !resource_is_link_in_use_by_other_stream(dc, pipe_ctx)))
 		dc->link_srv->set_dpms_off(pipe_ctx);
 	else if (pipe_ctx->stream_res.audio)
 		dc->hwss.disable_audio_stream(pipe_ctx);
diff --git a/drivers/gpu/drm/amd/display/dc/inc/resource.h b/drivers/gpu/drm/amd/display/dc/inc/resource.h
index 5dc6173..ddf7fe0 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/resource.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/resource.h
@@ -129,6 +129,9 @@ enum upsp_mode resource_is_upsp_required(bool upsp_pre_scaler,
 
 bool resource_build_scaling_params(struct pipe_ctx *pipe_ctx);
 
+bool resource_is_link_in_use_by_other_stream(const struct dc *dc,
+					     const struct pipe_ctx *pipe_ctx);
+
 enum dc_status resource_build_scaling_params_for_context(
 		const struct dc *dc,
 		struct dc_state *context);
-- 
2.56.1

