Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9386606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 16:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4c5LJSp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D65910EA13;
	Sun, 27 Dec 2026 16:55:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37ED810EA05;
 Sun, 27 Dec 2026 16:55:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0BBFC60120;
 Sun, 27 Dec 2026 16:55:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798390521;
 b=PGKl2hOqWcH7MbkMwOQ+H3m27TUxcYWhb62mMLzDzbw4sM5IDJCzxLVYDWF/ghEObVlr
 Rf0/+pS3fLl0+PTzkvXccnH85l/yAdQ53yFZ2OWk+ZXqREgrBBvS94r9c0WFYH25jZp1D
 /tCuWvfGUKIaCpEdvgUc9UVg8+vTBgK332rpC3AvZIjcqoLIaVHz2Yjhc70wzz66c54iR
 pV9JybkfCnY0uRmzzvwEqGJ92hY6yOg1NNqaNqdFWyNrR+IJSbxNNXlbnZeGobaKNprJj
 4uKhiL2EuDzlRPdb7V+jD82ix/HdxJyIf81R5Vz3e3J7aRyx/oujzHLaGsFgy7HwoqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798390521;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=fl+yKHjM20Wwnw3uMGjPlhOuIDEi79XpCJz8vH7Um8s=;
 b=rrO5FZ2jl7u3On6nPSXX+SLeMR4iyb8T8N7eXWCELD3jKuDdF3hX1HcH2v9f8Xb3xmfF
 3j9NBiqGvROLr39+cBdmibWQJbzZSWw2y8S8FZMsyo1S69lStCKK5DtLN0UfP1arRGOKA
 2o0XEVeC5oopCLacGpYAX9mT05grhvagyNgWB4i8gcG/JXuzbh4eatMBep6BOe7PrThcO
 REzSB2wiED1l/KC23qBGdyAyLm7NWF0jSz/I9RcmHeYyQSBQd60nBkndLFxIcC5Tku5ps
 9QgH/BmFRxwFBeehShgArN/nlWjreS4/V+742H6i6nHYhRlBWVcsodr2uKMKmGO+Fqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D414F1F000D9;
 Sun, 27 Dec 2026 16:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798390521;
 bh=fl+yKHjM20Wwnw3uMGjPlhOuIDEi79XpCJz8vH7Um8s=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=O4c5LJSp74GZFiR4swRVi2rDi1+YGR+yvZvpi+uCdNEGLPoFnRve38WK85TPeWzLb
 dSYrY6wpqLyTWrdu3kfe57XBo5Ue9jF6XgIAVDqPwiX3bD/GLhvsc+SlicL4TwN1yA
 03ts/iqINiqSn5uEVcNseeItmbxuSJ2LnFp5oAZKXPQqEMrqisis9JVDuZnQFxGpYo
 NMf8c/tBIZsAgzhRuTnSi8CmqVZmNukV66p5H3Aqm7PIjGHRUzqTtFX3tWwuaVGpXP
 MBjWD1Cqs1St1h0MLG3kF09rJB24VqwHLgBbvtW0BuF8Vdmmvu3NhtFZZs2vUK7Bvu
 S3G7KRzylSfOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 588815815F;
 Sun, 27 Dec 2026 16:55:20 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 21:55:19 +0500
Subject: [PATCH v5 1/3] drm/amd/display: Restore flip throttling with VRR
 on DCN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-vrr-flips-v5-1-9562975b0fbe@gmail.com>
References: <20261227-amdgpu-vrr-flips-v5-0-9562975b0fbe@gmail.com>
In-Reply-To: <20261227-amdgpu-vrr-flips-v5-0-9562975b0fbe@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798390519; l=8865;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=p5sx5DHyvth4+eWj7NYCyaaHNXgSCbncn5wyAA7085k=;
 b=mwgLUDWKLx/xXH9uowbCIqPaipPpiWvOZKeXfkiT904GVu1VH/wn2KzlebBswjYuNHMKPDNF7
 BdpQPl2zqkuDwZa7nlpsgwke5+ex9H0asRBd8YhlCvyqBF0WlMt64yP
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
record the vblank of every VUPDATE. That includes frames without a flip:
one that comes right after the display has repeated a frame by itself gets
stuck in the same way.

That is not enough after an immediate flip or an update without an event,
as the next flip can come before VUPDATE then. Both end the front porch,
too, and then it is too late for the next flip. If they come in the front
porch: 473 of 600 ordinary flips up to 50 us later got stuck. If they come
during the picture, the next front porch isn't stretched, and nearly all
ordinary flips got stuck that were programmed between the start of that
vblank and VUPDATE. So record also the vblank whose front porch a flip
ends.

Wait right before programming, with dc_lock held, as VUPDATE can pass
while the commit waits for the lock. What was recorded before VRR was
switched on or before a modeset is old, so the first flip afterwards waits
for the end of the vblank, unless the front porch is stretched already. No
flip waits longer than the shortest frame takes.

What remains is a flip that passes the check and is too late all the same.
In the last 0.1 ms before the longest frame ends by itself, or before a
vblank that isn't stretched, VUPDATE can come while the flip is being
programmed, or before its interrupt is handled. And a change of the
scaling, the ABM level or the HDR metadata ends the front porch before the
flip of the same commit is programmed.

On a Radeon 880M (DCN 3.5) with a 30-120 Hz eDP panel, flips queued by a
test program 0 and 50 us after the flip event, stuck ones before: 60 and
47 of 140. After: none of 1680, and 2 of 10920 with thirteen delays from 0
to 4 ms.

Fixes: 8382cd234981 ("drm/amd/display: consolidate DCN vblank/flip handling onto vupdate_no_lock")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 85 ++++++++++++++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  | 12 +++
 .../amd/display/amdgpu_dm/amdgpu_dm_irq_params.h   |  4 +
 3 files changed, 101 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index ba140812fe..1352e4da03 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4032,6 +4032,79 @@ static void dm_release_self_refresh(struct amdgpu_display_manager *dm,
 		amdgpu_dm_replay_set_event(dm, stream, false, replay_event_hw_programming, false);
 }
 
+static bool dm_is_same_vblank(u32 a, u32 b)
+{
+	/* The hardware counts to 24 bits */
+	return !((a ^ b) & 0xffffff);
+}
+
+/*
+ * With VRR, a flip ends the front porch if it is programmed before VUPDATE. It
+ * is too late for that after VUPDATE, and also when an earlier flip has ended
+ * the front porch, as VUPDATE follows soon. A late flip is shown only after the
+ * longest frame, so wait until the vblank is over. For DCN with dc_lock held.
+ */
+static void dm_throttle_vrr_flip(struct amdgpu_display_manager *dm,
+				 struct amdgpu_crtc *acrtc,
+				 const struct dc_stream_state *stream,
+				 bool wait_for_vblank)
+{
+	struct dm_irq_params *params = &acrtc->dm_irq_params;
+	int vpos, hpos, stat;
+	ktime_t timeout;
+	bool too_late;
+	u32 vblank;
+
+	/* It is over sooner than the shortest frame, but don't wait forever */
+	timeout = ktime_add_ns(ktime_get(),
+			       drm_crtc_vblank_crtc(&acrtc->base)->framedur_ns);
+
+	for (;;) {
+		/* As in amdgpu_get_vblank_counter_kms(), but keep the position */
+		do {
+			vblank = amdgpu_display_vblank_get_counter(dm->adev,
+								   acrtc->crtc_id);
+			stat = amdgpu_display_get_crtc_scanoutpos(dm->ddev,
+								  acrtc->crtc_id,
+								  GET_DISTANCE_TO_VBLANKSTART,
+								  &vpos, &hpos,
+								  NULL, NULL,
+								  &acrtc->base.hwmode);
+		} while (vblank != amdgpu_display_vblank_get_counter(dm->adev,
+								     acrtc->crtc_id));
+
+		/*
+		 * The hardware counts at the end of the front porch. During the
+		 * picture, this flip ends the next one.
+		 */
+		if (vpos >= 0 || !(stat & DRM_SCANOUTPOS_IN_VBLANK))
+			vblank++;
+
+		if (!(stat & DRM_SCANOUTPOS_IN_VBLANK) || !wait_for_vblank ||
+		    ktime_after(ktime_get(), timeout))
+			break;
+
+		/* Without a record, VUPDATE is still to come if it is stretched */
+		if (smp_load_acquire(&params->vupdate_recorded))
+			too_late = dm_is_same_vblank(vblank,
+						     READ_ONCE(params->last_vupdate_vblank));
+		else
+			too_late = vpos <= (int)stream->timing.v_front_porch;
+
+		if (!too_late && !dm_is_same_vblank(vblank, params->last_vrr_flip_vblank))
+			break;
+
+		/* The rest of the vblank is short, but its length isn't known */
+		mutex_unlock(&dm->dc_lock);
+		usleep_range(100, 200);
+		mutex_lock(&dm->dc_lock);
+	}
+
+	/* A flip doesn't end a frame of fixed length, such as those of BTR */
+	if (stream->adjust.v_total_min != stream->adjust.v_total_max)
+		params->last_vrr_flip_vblank = vblank;
+}
+
 static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 				    struct drm_device *dev,
 				    struct amdgpu_display_manager *dm,
@@ -4304,6 +4377,9 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			 * variable vrr vblank interval for fine-grained flip
 			 * timing control and more opportunity to avoid stutter
 			 * on late submission of flips.
+			 *
+			 * This is only recorded on DCE. For DCN see
+			 * dm_throttle_vrr_flip().
 			 */
 			spin_lock_irqsave(&pcrtc->dev->event_lock, flags);
 			last_flip_vblank = acrtc_attach->dm_irq_params.last_flip_vblank;
@@ -4411,6 +4487,15 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);
 		}
 		mutex_lock(&dm->dc_lock);
+		/* VUPDATE isn't recorded without VRR, what is there is old */
+		if (!amdgpu_dm_crtc_vrr_active(dm_old_crtc_state) ||
+		    drm_atomic_crtc_needs_modeset(new_pcrtc_state))
+			WRITE_ONCE(acrtc_attach->dm_irq_params.vupdate_recorded, false);
+		/* Without an event, it can be a cursor ioctl that must not wait */
+		if (pflip_present && amdgpu_ip_version(dm->adev, DCE_HWIP, 0) != 0 &&
+		    acrtc_state->freesync_config.state == VRR_STATE_ACTIVE_VARIABLE)
+			dm_throttle_vrr_flip(dm, acrtc_attach, acrtc_state->stream,
+					     wait_for_vblank && new_pcrtc_state->event);
 		/*
 		 * Tearing (immediate) flips cannot work with panel self-refresh
 		 * features. The event is cleared by
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a0..3f32ad7df2 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -2030,6 +2030,18 @@ static void dm_crtc_high_irq_handler(struct amdgpu_device *adev,
 		    "crtc:%d, vupdate-vrr:%d, planes:%d\n", acrtc->crtc_id,
 		    vrr_active, acrtc->dm_irq_params.active_planes);
 
+	/*
+	 * From now on it is too late for a flip in this vblank, see
+	 * dm_throttle_vrr_flip(). Record that before anyone who waits for the
+	 * vblank is woken up.
+	 */
+	if (is_dcn && vrr_active) {
+		WRITE_ONCE(acrtc->dm_irq_params.last_vupdate_vblank,
+			   amdgpu_get_vblank_counter_kms(&acrtc->base));
+		/* Pairs with smp_load_acquire() in dm_throttle_vrr_flip() */
+		smp_store_release(&acrtc->dm_irq_params.vupdate_recorded, true);
+	}
+
 	/**
 	 * Core vblank handling.
 	 *
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h
index 94a3e2f416..b260c1d164 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq_params.h
@@ -31,6 +31,10 @@
 
 struct dm_irq_params {
 	u32 last_flip_vblank;
+	/* For DCN, see dm_throttle_vrr_flip() */
+	u32 last_vupdate_vblank;
+	u32 last_vrr_flip_vblank;
+	bool vupdate_recorded;
 	struct mod_vrr_params vrr_params;
 	struct dc_stream_state *stream;
 	int active_planes;

-- 
2.56.1


