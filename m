Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE87F606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 18:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8eXv7lc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97E8B10EB07;
	Sun, 27 Dec 2026 18:00:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08EA710EAFC;
 Sun, 27 Dec 2026 18:00:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6BDA360DA2;
 Sun, 27 Dec 2026 18:00:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798394406;
 b=3PlNR/XxJAxzCgJC0c8fxg5pCXg4pWN1C8TUsFmVSUHZ8cQ9HB2rK4/HIIPbXFF30Mpx
 vsjdBhnBJ67VoIxLwd4us6mAGOZ7msLhQs70AQY5MIllt9tKv6NBgh42Wn9y0w7E7/8Hr
 3to8FXg1CO5fBcbn+JcQCgYPqp88gYYVEt4waW1rj6mvQ+F+nv8yT/uSGWqpqi8cY2jns
 YDLlmY4fbg6677JhczMwEkCQ9/3IJ5Z6z96GT9Ad6jdrboaAjRN3BMHfYXDpwcaVYrl7t
 kNRikjp2BMSDS/Sd5iJvfIlLXy9kmvNYESUM5IRKgCcVtIXgdo4EmH+1wnKE+Tnl8dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798394406;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=68yxwn8BRdk33xU2mW2vzoEqNkzLWWjBjPir3/MulK8=;
 b=eariwv6RuHPvnD242w9Ksyim8l/5MeiMFWd/4zvPkAia3ZxjSHeP/X1+lDjhw0yxzQoS
 kQ7kxaE/6pRmDXQQZpD8vIQ18TRE20cQblTEW+435qCebnwY9OKLhyG6oXDM1OQSG0BRA
 Ya97fxY9p9gxMMZObBvscKoNu9SbS49VW08FMAcTC0TZiWZsBOUljt/BHOZV2EW4zlEEj
 mi+Cu0Ma0/YpUW2YLNY/YkYitk3VLkVzh/0bgMvt5L/UtmXDKxQbnq5MIZHVn+rOG2Oo9
 eTkQ5aoYuApbynye9ZgvZcMnIGbc6Z9qQHfRd7V06cwTk4QB/FWGcc9h3Ct+LCsebnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9086D1F000DB;
 Sun, 27 Dec 2026 18:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798394406;
 bh=68yxwn8BRdk33xU2mW2vzoEqNkzLWWjBjPir3/MulK8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=D8eXv7lcEzF5hcsgiI/UBxTTc05bqqdhNaBgnc7vSceZ/HCErX8eThjXjyqnmAy1d
 zyIn23LoN+SGmdtyDwsJ3bJI21vK4Qd39hXrTVWgAFi+YFu2JAQeIUnd1lJUwDgoFd
 JnLIX5Kt4tRTLEYAuPgwo1P8ws8Q6HVii8OsURLFzpb9FCUJkpwqypbv0xjtFuSQDt
 jZnu+3T7ejEpdPjiBfU0uSGBgEdTln+pgqsCaCgUn1CiDrrk0IxWY9QqQ3Tvifr1mW
 tLwlhBEIymuoTtUnw6ryaCu/VDPCrxR45R5sDU1gyOKBs1IYmXdqTYTZSNL8k0K9PM
 vHGn6St9UaUaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 19CA058184;
 Sun, 27 Dec 2026 18:00:04 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:00:04 +0500
Subject: [PATCH v6 2/3] drm/amd/display: Restore flip throttling with VRR
 on DCN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-vrr-flips-v6-2-d87f29110c78@gmail.com>
References: <20261227-amdgpu-vrr-flips-v6-0-d87f29110c78@gmail.com>
In-Reply-To: <20261227-amdgpu-vrr-flips-v6-0-d87f29110c78@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798394402; l=10619;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=I2Nb4jeSzV25OLKvzW3d24fzg/impLJ4dNpJjQQT2KE=;
 b=D8jFKbg7oN34WQ7V8PfDqdvvjP5daRH5Tf56DfG24gxE4RNThgLZDArdSLmNjDTU7CO/MvBQk
 6/FZVJSxUTqC274Qr8+fWo7nbgco7FMroBx3w+GROXMpPM876mc3A7a
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: desmitry@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

With VRR, a flip that is programmed after VUPDATE but still in the same
vblank does not end the front porch of the next frame early. It is shown
only after the longest frame of the display: after 33 ms instead of 8 ms
on a 30-120 Hz panel.

amdgpu_dm_commit_planes() knows this and waits for the end of the vblank
in last_flip_vblank. dm_pflip_high_irq() used to record that vblank, but
since the commit below it isn't registered on DCN any more. The value
stays 0, and the driver never waits.

Let dm_crtc_high_irq_handler(), which completes the flips on DCN now,
record the time of every VUPDATE. That includes frames without a flip:
one that comes right after the display has repeated a frame by itself gets
stuck in the same way.

That is not enough after an immediate flip or an update without an event,
as the next flip can come before VUPDATE then. Both end the front porch,
too, and then it is too late for the next flip. If they come in the front
porch: 473 of 600 ordinary flips up to 50 us later got stuck. If they come
during the picture, the next front porch isn't stretched, and nearly all
ordinary flips got stuck that were programmed between the start of that
vblank and VUPDATE. So record also the time of every such flip.

Compare both with the start of the vblank and of the picture before it,
which follow from the scanout position. Unlike vblank counts, times don't
become valid again after a modeset or a reset.

Wait right before programming, with dc_lock held, as VUPDATE can pass
while the commit waits for the lock. The interrupt may have been off until
VRR was switched on or until a modeset, so that flip waits for the end of
the vblank, unless the front porch is stretched already. No flip waits
longer than the shortest frame takes.

The wait before that, in last_flip_vblank, never waited on DCN with VRR, so
skip it there.

What remains is a flip that passes the check and is too late all the same.
In the last 0.1 ms before the longest frame ends by itself, or before a
vblank that isn't stretched, VUPDATE can come while the flip is being
programmed, or before its interrupt is handled. And a change of the
scaling, the ABM level or the HDR metadata ends the front porch before the
flip of the same commit is programmed.

On a Radeon 880M (DCN 3.5) with a 30-120 Hz eDP panel, flips queued by a
test program 0 and 50 us after the flip event, stuck ones before: 60 and
47 of 140. After: none of 3640 with thirteen delays from 0 to 4 ms.

Fixes: 8382cd234981 ("drm/amd/display: consolidate DCN vblank/flip handling onto vupdate_no_lock")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 82 +++++++++++++++++++++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  |  8 +++
 .../amd/display/amdgpu_dm/amdgpu_dm_irq_params.h   |  3 +
 3 files changed, 90 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index ba140812fe..bdc1e75ea4 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4032,6 +4032,62 @@ static void dm_release_self_refresh(struct amdgpu_display_manager *dm,
 		amdgpu_dm_replay_set_event(dm, stream, false, replay_event_hw_programming, false);
 }
 
+/*
+ * With VRR, a flip ends the front porch if it is programmed before VUPDATE. It
+ * is too late for that after VUPDATE, and also when an earlier flip has ended
+ * the front porch, as VUPDATE follows soon. A late flip is shown only after the
+ * longest frame, so wait until the vblank is over. For DCN with dc_lock held.
+ */
+static void dm_throttle_vrr_flip(struct amdgpu_display_manager *dm,
+				 struct amdgpu_crtc *acrtc,
+				 const struct dc_stream_state *stream,
+				 bool vrr_is_new)
+{
+	const struct dc_crtc_timing *timing = &stream->timing;
+	struct dm_irq_params *params = &acrtc->dm_irq_params;
+	u32 line_ns = div_u64(timing->h_total * 10000000ULL, timing->pix_clk_100hz);
+	ktime_t now, timeout, vblank_start, picture_start;
+	int vpos, hpos, stat;
+
+	/* It is over sooner than the shortest frame, but don't wait forever */
+	timeout = ktime_add_ns(ktime_get(), (u64)timing->v_total * line_ns);
+
+	for (;;) {
+		/* Leave the hardware alone during a GPU reset */
+		if (!down_read_trylock(&dm->adev->reset_domain->sem))
+			break;
+		stat = amdgpu_display_get_crtc_scanoutpos(dm->ddev, acrtc->crtc_id,
+							  GET_DISTANCE_TO_VBLANKSTART,
+							  &vpos, &hpos, &now, NULL,
+							  &acrtc->base.hwmode);
+		up_read(&dm->adev->reset_domain->sem);
+
+		if (!(stat & DRM_SCANOUTPOS_IN_VBLANK) || ktime_after(now, timeout))
+			break;
+
+		/* It is negative once the front porch is over */
+		if (vpos >= 0) {
+			vblank_start = ktime_sub_ns(now, (u64)vpos * line_ns);
+			picture_start = ktime_sub_ns(vblank_start,
+						     (u64)timing->v_addressable * line_ns);
+
+			/*
+			 * VUPDATE may have passed unnoticed if VRR has just been
+			 * switched on, unless the front porch is stretched.
+			 */
+			if (ktime_before(atomic64_read(&params->last_vupdate_time), vblank_start) &&
+			    ktime_before(params->last_vrr_flip_time, picture_start) &&
+			    (!vrr_is_new || vpos > (int)timing->v_front_porch))
+				break;
+		}
+
+		/* The rest of the vblank is short, but its length isn't known */
+		mutex_unlock(&dm->dc_lock);
+		usleep_range(100, 200);
+		mutex_lock(&dm->dc_lock);
+	}
+}
+
 static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 				    struct drm_device *dev,
 				    struct amdgpu_display_manager *dm,
@@ -4051,8 +4107,9 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			to_dm_crtc_state(drm_atomic_get_old_crtc_state(state, pcrtc));
 	int planes_count = 0, vpos, hpos;
 	unsigned long flags;
-	u32 target_vblank, last_flip_vblank;
+	u32 target_vblank, last_flip_vblank = 0;
 	bool vrr_active = amdgpu_dm_crtc_vrr_active(acrtc_state);
+	bool vrr_on_dcn = vrr_active && amdgpu_ip_version(dm->adev, DCE_HWIP, 0) != 0;
 	bool cursor_update = false;
 	bool pflip_present = false;
 	bool immediate_flip = false;
@@ -4296,7 +4353,7 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			 * DRI3/Present extension with defined target_msc.
 			 */
 			last_flip_vblank = amdgpu_get_vblank_counter_kms(pcrtc);
-		} else {
+		} else if (!vrr_on_dcn) {
 			/* For variable refresh rate mode only:
 			 * Get vblank of last completed flip to avoid > 1 vrr
 			 * flips per video frame by use of throttling, but allow
@@ -4304,6 +4361,9 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			 * variable vrr vblank interval for fine-grained flip
 			 * timing control and more opportunity to avoid stutter
 			 * on late submission of flips.
+			 *
+			 * This is only recorded on DCE. DCN waits later, in
+			 * dm_throttle_vrr_flip().
 			 */
 			spin_lock_irqsave(&pcrtc->dev->event_lock, flags);
 			last_flip_vblank = acrtc_attach->dm_irq_params.last_flip_vblank;
@@ -4316,7 +4376,7 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 		 * Wait until we're out of the vertical blank period before the one
 		 * targeted by the flip
 		 */
-		while ((acrtc_attach->enabled &&
+		while ((!vrr_on_dcn && acrtc_attach->enabled &&
 			(amdgpu_display_get_crtc_scanoutpos(dm->ddev, acrtc_attach->crtc_id,
 							    0, &vpos, &hpos, NULL,
 							    NULL, &pcrtc->hwmode)
@@ -4411,6 +4471,12 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);
 		}
 		mutex_lock(&dm->dc_lock);
+		/* Without an event, it can be a cursor ioctl that must not wait */
+		if (pflip_present && vrr_on_dcn && wait_for_vblank && new_pcrtc_state->event &&
+		    acrtc_state->freesync_config.state == VRR_STATE_ACTIVE_VARIABLE)
+			dm_throttle_vrr_flip(dm, acrtc_attach, acrtc_state->stream,
+					     !amdgpu_dm_crtc_vrr_active(dm_old_crtc_state) ||
+					     drm_atomic_crtc_needs_modeset(new_pcrtc_state));
 		/*
 		 * Tearing (immediate) flips cannot work with panel self-refresh
 		 * features. The event is cleared by
@@ -4432,6 +4498,16 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 					 acrtc_state->stream,
 					 stream_update_needed ? &bundle->stream_update : NULL,
 					 bundle->surface_updates);
+		/*
+		 * A flip doesn't end a frame of fixed length, such as those of
+		 * BTR. The time is taken late rather than early: if this thread is
+		 * interrupted here, the next flip may wait for nothing, but not
+		 * longer than the shortest frame. Too early, it could get stuck.
+		 */
+		if (pflip_present && vrr_on_dcn &&
+		    acrtc_state->stream->adjust.v_total_min !=
+		    acrtc_state->stream->adjust.v_total_max)
+			acrtc_attach->dm_irq_params.last_vrr_flip_time = ktime_get();
 		dm_release_self_refresh(dm, acrtc_state->stream, sr_hold);
 		updated_planes_and_streams = true;
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a0..dd847794ed 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -2030,6 +2030,14 @@ static void dm_crtc_high_irq_handler(struct amdgpu_device *adev,
 		    "crtc:%d, vupdate-vrr:%d, planes:%d\n", acrtc->crtc_id,
 		    vrr_active, acrtc->dm_irq_params.active_planes);
 
+	/*
+	 * From now on it is too late for a flip in this vblank, see
+	 * dm_throttle_vrr_flip(). Record that before anyone who waits for the
+	 * vblank is woken up.
+	 */
+	if (is_dcn)
+		atomic64_set(&acrtc->dm_irq_params.last_vupdate_time, ktime_get());
+
 	/**
 	 * Core vblank handling.
 	 *
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h
index 94a3e2f416..531cdf49d9 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h
@@ -31,6 +31,9 @@
 
 struct dm_irq_params {
 	u32 last_flip_vblank;
+	/* For DCN, see dm_throttle_vrr_flip() */
+	atomic64_t last_vupdate_time;
+	ktime_t last_vrr_flip_time;
 	struct mod_vrr_params vrr_params;
 	struct dc_stream_state *stream;
 	int active_planes;

-- 
2.56.1


