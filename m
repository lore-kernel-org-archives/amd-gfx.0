Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C5E606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 07:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdoJnhwX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8410110E4FE;
	Sun, 27 Dec 2026 07:42:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ED6610E4F7;
 Sun, 27 Dec 2026 07:42:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E315D433C1;
 Sun, 27 Dec 2026 07:42:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A63A81F000D9;
 Sun, 27 Dec 2026 07:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798357349;
 bh=CnVxr53KBmXLPJVeXK7amvrVqlNpreMf3JxpA0fLCqQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QdoJnhwX+gGCboEh9ipIctdVDKcWKzT/caWX+7aHt7a2HiJw6KxO3jDaK76q36oxY
 UcD+3mT2A4moEiOxj8/zB2YdiRHZwZ0SBwzap6XJCmWS4Nrx44cXQR3ai3SvHVawYD
 MmpVfphBi8XAbbRQ08rpSWnwrwy6BMPH0EDhTX/clYeFd+XzlZMLUJk0bjNg+v4YBb
 OqbF29M2ilnYlW555gB6tuu95riGAjXXrSsAdUfDCTlTnVF5UKG7X28D3D5PBnPhW+
 HcxZat6byPkAarywad9M2AWv3Qai7P0fYzqzJGRwfubNjPmbSA0EoXhrz0ZwEXSY6y
 5BW/4YD3N3F9g==
Message-ID: <sashiko-outbox-289465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/amd/display: Restore flip throttling with
 VRR on DCN
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-amdgpu-vrr-flips-v3-1-84bec8993cd8@gmail.com>
References: <20261227-amdgpu-vrr-flips-v3-0-84bec8993cd8@gmail.com>
 <20261227-amdgpu-vrr-flips-v3-1-84bec8993cd8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 07:42:29 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/amd/display: UPDATE_TYPE_FULL flips skip last_flip_vblank
  update
- [Medium] drm/amd/display: amdgpu_dm_commit_planes() can write N+1 in
  front porch
- [Low] drm/amd/display: overlay legacy cursor skips last_flip_vblank
  update
- [Low] drm/amd/display: redundant event_lock and MMIO read on DCN
  vblank IRQs
--

commit 0b369aa5bf1a4eaea19d619f2f05acd4fceec722
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Restore flip throttling with VRR on DCN

This commit restores recording last_flip_vblank on DCN by updating it in
dm_crtc_high_irq_handler() on VUPDATE_NO_LOCK and in
amdgpu_dm_commit_planes() when a fast flip completes or latches before the
IRQ handler runs.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index ba140812fe7a4..eda476de66b8a 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -4565,6 +4565,19 @@ static void amdgpu_dm_commit_planes(struct drm_ato=
mic_commit *state,
>  		if ((immediate_flip || flip_latched_during_prog) &&
>  		    acrtc_attach->pflip_status =3D=3D AMDGPU_FLIP_SUBMITTED &&
>  		    acrtc_attach->event) {
> +			/*
> +			 * The next flip can come as soon as the event is sent,
> +			 * and the VUPDATE handler may not have run yet. An
> +			 * immediate flip ends the front porch, too, and the
> +			 * next one has to wait until that vblank is over. A
> +			 * full update can end in the front porch of a later
> +			 * frame, but by then the handler has run.
> +			 */
> +			if (vrr_active &&
> +			    acrtc_state->update_type =3D=3D UPDATE_TYPE_FAST)
> +				acrtc_attach->dm_irq_params.last_flip_vblank =3D
> +					amdgpu_get_vblank_counter_kms(pcrtc);
> +
>  			drm_crtc_accurate_vblank_count(&acrtc_attach->base);
>  			drm_crtc_send_vblank_event(&acrtc_attach->base,
>  						   acrtc_attach->event);

[Severity: Medium]
Does restricting this update to UPDATE_TYPE_FAST miss UPDATE_TYPE_FULL
commits that latch before dm_crtc_high_irq_handler() runs?

amdgpu_dm_atomic_check() sets dm_new_crtc_state->update_type for every
CRTC from the commit-wide needs_dc_state_realloc flag.  A multi-CRTC
atomic commit where another CRTC triggers reallocation marks a VRR CRTC
doing a fast flip as UPDATE_TYPE_FULL, and commit_planes_for_stream()
returns without waiting a frame when the pipe is already enabled.

CPU0 (commit thread)              CPU1 (<hardirq>)
amdgpu_dm_commit_planes()
  update_planes_and_stream_adapter()
                                  [HW latches at VUPDATE]
  spin_lock_irqsave(&event_lock)
  dc_get_flip_pending_on_otg() =3D=3D 0
  /* UPDATE_TYPE_FULL: skip update */
  drm_crtc_send_vblank_event()
  spin_unlock_irqrestore(&event_lock)
                                  dm_crtc_high_irq_handler()
                                    spin_lock_irqsave(&event_lock)
                                    /* too late for next flip */

If userspace queues the next flip on receiving that event before CPU1
updates last_flip_vblank, amdgpu_dm_commit_planes() reads the stale
value, skips the vblank wait loop, and stalls until V_TOTAL_MAX.

[Severity: Medium]
Can this write N+1 into last_flip_vblank during the next frame's front
porch and cause a regression?

Between update_planes_and_stream_adapter() and acquiring event_lock,
amdgpu_dm_commit_planes() is preemptible.  If a flip latches at VUPDATE
of frame N and this thread is preempted across active scanout into frame
N+1's VRR front porch, dc_get_flip_pending_on_otg() is still false.

In that front porch (vpos >=3D 0), amdgpu_get_vblank_counter_kms() bumps
the count to N+1 and overwrites the N recorded by the IRQ handler before
VUPDATE of frame N+1 occurs.

When the next synchronous flip arrives in that front porch,
amdgpu_dm_commit_planes() computes target_vblank =3D N+2, sees
DRM_SCANOUTPOS_IN_VBLANK with target_vblank - (N+1) > 0, and sleeps
until V_TOTAL_MAX instead of ending the front porch early.

[Severity: Low]
Will nesting the last_flip_vblank update inside the acrtc_attach->event
check skip it for legacy cursor updates in DM_CURSOR_OVERLAY_MODE?

In DM_CURSOR_OVERLAY_MODE, amdgpu_dm_plane_atomic_async_check() rejects
the async path and drm_atomic_helper_setup_commit() completes flip_done
without creating commit->event, leaving new_crtc_state->event NULL.

amdgpu_dm_commit_planes() still performs a fast plane flip, but
dm_arm_vblank_event() returns early on the NULL event so last_flip_vblank
is not updated.  If VUPDATE latches before dm_crtc_high_irq_handler()
runs, a follow-up flip reads a stale value and stalls until V_TOTAL_MAX.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074b..4d43f6c308370 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -2030,6 +2030,22 @@ static void dm_crtc_high_irq_handler(struct amdgpu=
_device *adev,
>  		    "crtc:%d, vupdate-vrr:%d, planes:%d\n", acrtc->crtc_id,
>  		    vrr_active, acrtc->dm_irq_params.active_planes);
> =20
> +	/*
> +	 * With VRR, a flip that is programmed after VUPDATE but in the same
> +	 * vblank does not end the front porch of the next frame early, and is
> +	 * shown only after the longest frame of the display. Let
> +	 * amdgpu_dm_commit_planes() wait for the end of this vblank, also when
> +	 * no flip has latched in it. Record it before anyone who waits for the
> +	 * vblank is woken up.
> +	 */
> +	if (is_dcn) {
> +		spin_lock_irqsave(&adev_to_drm(adev)->event_lock, flags);
> +		if (acrtc->dm_irq_params.vrr_params.supported)
> +			acrtc->dm_irq_params.last_flip_vblank =3D
> +				amdgpu_get_vblank_counter_kms(&acrtc->base);
> +		spin_unlock_irqrestore(&adev_to_drm(adev)->event_lock, flags);
> +	}

[Severity: Low]
Is it necessary to take event_lock on every DCN vblank IRQ and call
amdgpu_get_vblank_counter_kms() under it when VRR is inactive?

dm_crtc_high_irq_handler() runs in hardirq context under
irq_handler_list_table_lock.  This block adds an extra device-wide
event_lock on non-VRR monitors, and VRR-capable displays in
VRR_STATE_INACTIVE still have vrr_params.supported set.

Each amdgpu_get_vblank_counter_kms() call runs at least three
timing-generator MMIO reads under both spinlocks right before
amdgpu_dm_crtc_handle_vblank() queries the counter again, even though
amdgpu_dm_commit_planes() only reads last_flip_vblank when vrr_active.

Gating this on vrr_active (with initialization on VRR enable) and
reading the counter outside event_lock would avoid the extra lock
contention and MMIO reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-amdgpu-vrr=
-flips-v3-0-84bec8993cd8@gmail.com?part=3D1
