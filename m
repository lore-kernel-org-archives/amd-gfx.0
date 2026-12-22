Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CFA606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 22:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gDY7QOoN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7579C10F0B8;
	Tue, 22 Dec 2026 22:35:00 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B27F310F0B8
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 22:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=JICLOX+HQIe5CKbgQQNUIstu1YuiXxLr2Ayiif2Ae6w=;
 t=1797978894; x=2113338894; b=gDY7QOoNqyFZ0eouDCIbHI9ubWH89/DdFSXtj0PFX6YeeWD
 yoZsAI6eWhrSv+Qku5vGFcJ3eslzzxHovzzkcIokR+B+eqEfej3J3fzOnbUF5DYfRuQPaxBHTmKGg
 I9ym1hd15UzjNSz7mS9au5edDvK37reAUI5u88ZyVbXGJbT9lQb38DQt5WReiW0yjxSMhK9ARtHLA
 VFRcPhj4uVghpj75QWCZ43UFW6ieL0usnsJVCL6s3mIiNSD5WLan6duScxIYdWuMU7d8wMF+reRH5
 Ep1r0moAFjy3zMNHAnjIHOCHGntryQrDrO7lxeZNHJGFHkRghqzDAZB+zY7a1yyw==;
Received: from d209-89-236-181.abhsia.telus.net ([209.89.236.181]
 helo=atmagalia.internal) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <siqueira@igalia.com>) id 1xg8RY-00000009HO5-2xTq;
 Tue, 22 Dec 2026 23:34:53 +0100
From: Rodrigo Siqueira <siqueira@igalia.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Cc: amd-gfx@lists.freedesktop.org, kernel-dev@igalia.com,
 Daniel Wheeler <daniel.wheeler@amd.com>, Melissa Wen <mwen@igalia.com>,
 Rodrigo Siqueira <siqueira@igalia.com>, stable@vger.kernel.org
Subject: [PATCH] drm/amd/display: Only apply a new CRTC regamma in a stream
 update
Date: Tue, 22 Dec 2026 16:32:55 -0600
Message-ID: <20261222223422.1295414-1-siqueira@igalia.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With Gamescope on DCN321/DCN401 driving a 4K DP display at 120Hz or
240Hz, a white flash appears for a few frames when the cursor is hidden.
While the cursor is visible, Gamescope composes on the GPU and outputs
content already encoded in PQ. When the cursor is hidden, it switches to
direct scanout, so the display must now apply the PQ regamma itself.
This transition changes the CRTC regamma without a modeset.

Without a modeset, the old and new CRTC states share the same
dc_stream_state. However, amdgpu_dm_atomic_setup_commit() writes the new
output TF directly into that shared stream before commit_tail runs, so
the stream carries the new regamma while the old planes are still in
use.

To address the issue where the stream is shared with the old state,
build the output TF in a buffer owned by the new dm_crtc_state and pass
it to DC through a new dc_stream_update field, out_tf_update, so DC
applies it with the new CRTC state. This modification avoids the double
PQ regamma and addresses the white flash issue.

Cc: stable@vger.kernel.org
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4877
Signed-off-by: Rodrigo Siqueira <siqueira@igalia.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 18 ++++++++++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |  8 ++++++++
 .../amd/display/amdgpu_dm/amdgpu_dm_color.c    |  2 ++
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c |  2 ++
 4 files changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a15c6..9055e6317213 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4379,6 +4379,7 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			bundle->stream_update.output_csc_transform =
 				&acrtc_state->stream->csc_color_matrix;
 			bundle->stream_update.out_transfer_func =
+				acrtc_state->out_tf_update ? acrtc_state->out_tf_update :
 				&acrtc_state->stream->out_transfer_func;
 			bundle->stream_update.lut3d_func =
 				(struct dc_3dlut *) acrtc_state->stream->lut3d_func;
@@ -5371,6 +5372,23 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_setup_commit(struct drm_atomic_commit *sta
 		    (dm_new_crtc_state->base.color_mgmt_changed ||
 		     dm_old_crtc_state->regamma_tf != dm_new_crtc_state->regamma_tf ||
 		     drm_atomic_crtc_needs_modeset(new_crtc_state))) {
+			/*
+			 * The old and new CRTC streams share the same DC
+			 * stream; therefore, we should preserve the TF in this
+			 * scenario; otherwise, we risk having the wrong TF for
+			 * a couple of frames.
+			 */
+			if (dm_new_crtc_state->stream == dm_old_crtc_state->stream) {
+				struct dc_transfer_func *out_tf;
+
+				out_tf = kvzalloc_obj(*out_tf);
+				if (!out_tf)
+					return -ENOMEM;
+
+				*out_tf = dm_new_crtc_state->stream->out_transfer_func;
+				dm_new_crtc_state->out_tf_update = out_tf;
+			}
+
 			ret = amdgpu_dm_update_crtc_color_mgmt(dm_new_crtc_state);
 			if (ret) {
 				drm_dbg_atomic(state->dev, "Failed to update color state\n");
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc45a..fede4eae54b0 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -1146,6 +1146,14 @@ struct dm_crtc_state {
 	 */
 	enum amdgpu_transfer_function regamma_tf;
 
+	/**
+	 * @out_tf_update:
+	 *
+	 * Keep track of the TF that is used in the commit setup when the new
+	 * and old states share the same DC stream.
+	 */
+	struct dc_transfer_func *out_tf_update;
+
 	enum amdgpu_dm_cursor_mode cursor_mode;
 };
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
index e09a8a686ec9..d5f35ddad325 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
@@ -1308,6 +1308,8 @@ int amdgpu_dm_check_crtc_color_mgmt(struct dm_crtc_state *crtc,
 		out_tf = kvzalloc_obj(*out_tf);
 		if (!out_tf)
 			return -ENOMEM;
+	} else if (crtc->out_tf_update) {
+		out_tf = crtc->out_tf_update;
 	} else {
 		out_tf = &stream->out_transfer_func;
 	}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
index 8d25b034111f..5835463466f6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
@@ -502,6 +502,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_crtc_destroy_state(struct drm_crtc *crtc,
 	if (cur->stream)
 		dc_stream_release(cur->stream);
 
+	kvfree(cur->out_tf_update);
 
 	__drm_atomic_helper_crtc_destroy_state(state);
 
@@ -541,6 +542,7 @@ STATIC_IFN_KUNIT struct drm_crtc_state *amdgpu_dm_crtc_duplicate_state(struct dr
 	state->crc_skip_count = cur->crc_skip_count;
 	state->mpo_requested = cur->mpo_requested;
 	state->cursor_mode = cur->cursor_mode;
+	state->out_tf_update = NULL;
 	/* TODO Duplicate dc_stream after objects are stream object is flattened */
 
 	return &state->base;
-- 
2.53.0

