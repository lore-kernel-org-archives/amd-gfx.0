Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6583A606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 06:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvAJP5Ud
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0669610E6EE;
	Wed, 30 Dec 2026 06:41:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3AD310E671;
 Wed, 30 Dec 2026 06:41:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D4B77434F4;
 Wed, 30 Dec 2026 06:41:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A54D1F000D9;
 Wed, 30 Dec 2026 06:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612897;
 bh=xSuu5O8Z7qoI3pacxUSLL8OUjcDwpVUlL86ERGby3rw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mvAJP5UdaeaEvMamJ+0xDuA9vMS9S0/WGTYWNChtTPBdtBgCANxcNCiPL9EidV5l0
 cb3Wt5ictCzNmyVNoV6j5QCwepZqa5OB6yGU4jscf8GJNIPjfRXbsPUWkF2gD0wN6c
 ys2TMm4zfV4AyqGhXZUtrIGZLEpkDP7c6HTgSIdr/006zW/BfKPS5nJ5n6Xm5t5IcR
 LEk61sG9jZuB40C67bMkbbz7ZV326ubcWDCgGSO4qItqABZfg5cQP7O3v+juQls+Uy
 NjW+piBBJ0RhwY0qDJi8z3n2MhqBuULj1e/fatqK6H68We5cCVFPWcBpHpPQxFjiui
 d+YwX682W1mfA==
Message-ID: <sashiko-outbox-292373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] drm/amd/display: Restore flip throttling with
 VRR on DCN
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-amdgpu-vrr-flips-v7-2-6fc6881b138c@gmail.com>
References: <20261230-amdgpu-vrr-flips-v7-0-6fc6881b138c@gmail.com>
 <20261230-amdgpu-vrr-flips-v7-2-6fc6881b138c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:41:37 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/amd/display: late last_vrr_flip_time capture stalls
  dm_throttle_vrr_flip()
- [Low] drm/amd/display: late-biased timing boundaries in
  dm_throttle_vrr_flip()
- [Low] drm/amd/display: optimistic flip completion skips
  last_vupdate_time update
- [Low] drm/amd/display: high-frequency lock/MMIO polling in
  dm_throttle_vrr_flip()
- [Low] drm/amd/display: vpos > v_front_porch bypasses
  vupdate_irq_on_time in FP2
- [Low] drm/amd/display: vupdate_irq_on_time misses reset resume and
  refcount>1 IRQs
--

commit 9602999b559d37aef1586aa2a55d93b07de29134
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Restore flip throttling with VRR on DCN

This commit restores VRR flip throttling on DCN by adding
dm_throttle_vrr_flip() to wait out the rest of vblank when a VUPDATE or
earlier flip has already occurred in the current frame, using timestamps
recorded on VUPDATE, VUPDATE IRQ enable, and VRR flip commits.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index ba140812fe7a4..c8b242a6c86bd 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -4032,6 +4032,64 @@ static void dm_release_self_refresh(struct amdgpu_=
display_manager *dm,
>  		amdgpu_dm_replay_set_event(dm, stream, false, replay_event_hw_programm=
ing, false);
>  }
> =20
> +/*
> + * With VRR, a flip ends the front porch if it is programmed before VUPD=
ATE. It
> + * is too late for that after VUPDATE, and also when an earlier flip has=
 ended
> + * the front porch, as VUPDATE follows soon. A late flip is shown only a=
fter the
> + * longest frame, so wait until the vblank is over. For DCN with dc_lock=
 held.
> + */
> +static void dm_throttle_vrr_flip(struct amdgpu_display_manager *dm,
> +				 struct amdgpu_crtc *acrtc,
> +				 const struct dc_stream_state *stream)
> +{
> +	const struct dc_crtc_timing *timing =3D &stream->timing;
> +	struct dm_irq_params *params =3D &acrtc->dm_irq_params;
> +	u32 line_ns =3D div_u64(timing->h_total * 10000000ULL, timing->pix_clk_=
100hz);
> +	ktime_t now, timeout, vblank_start, picture_start;
> +	int vpos, hpos, stat;
> +
> +	/* It is over sooner than the shortest frame, but don't wait forever */
> +	timeout =3D ktime_add_ns(ktime_get(), (u64)timing->v_total * line_ns);
> +
> +	for (;;) {
> +		/* Leave the hardware alone during a GPU reset */
> +		if (!down_read_trylock(&dm->adev->reset_domain->sem))
> +			break;
> +		stat =3D amdgpu_display_get_crtc_scanoutpos(dm->ddev, acrtc->crtc_id,
> +							  GET_DISTANCE_TO_VBLANKSTART,
> +							  &vpos, &hpos, &now, NULL,
> +							  &acrtc->base.hwmode);
> +		up_read(&dm->adev->reset_domain->sem);
> +
> +		if (!(stat & DRM_SCANOUTPOS_IN_VBLANK) || ktime_after(now, timeout))
> +			break;
> +
> +		/* It is negative once the front porch is over */
> +		if (vpos >=3D 0) {
> +			vblank_start =3D ktime_sub_ns(now, (u64)vpos * line_ns);
> +			picture_start =3D ktime_sub_ns(vblank_start,
> +						     (u64)timing->v_addressable * line_ns);

[Severity: Low]
Can vblank_start and picture_start be biased late by up to one scanline
plus rounding error?

amdgpu_display_get_crtc_scanoutpos() with GET_DISTANCE_TO_VBLANKSTART
returns only an integer scanline count in vpos and overwrites hpos, so
subtracting vpos * line_ns drops the fractional scanline progress (up to
nearly one line_ns).  Floor division in div_u64() also underestimates
line_ns by up to 1 ns per line, shifting picture_start further late by
up to v_addressable ns.

When an unthrottled flip occurs on the first scanline of active picture,
or vupdate_irq_on_time is recorded on the first scanline of vblank, the
ktime_before() checks below can evaluate true and let a late flip stall
for the longest VRR frame.  Rounding line_ns up with DIV64_U64_ROUND_UP
and subtracting (u64)(vpos + 1) * line_ns avoids biasing the boundaries
late.

> +			/*
> +			 * If the interrupt was switched on in this vblank, VUPDATE
> +			 * may have passed unnoticed, unless the front porch is
> +			 * stretched.
> +			 */
> +			if (ktime_before(atomic64_read(&params->last_vupdate_time), vblank_st=
art) &&
> +			    ktime_before(params->last_vrr_flip_time, picture_start) &&
> +			    (vpos > (int)timing->v_front_porch ||
> +			     ktime_before(atomic64_read(&params->vupdate_irq_on_time),
> +					  vblank_start)))
> +				break;
> +		}

[Severity: Low]
Can vpos > (int)timing->v_front_porch bypass the vupdate_irq_on_time
guard after VUPDATE has already fired in FP2?

When optc1_set_vtg_params() programs a non-zero FP2 before VSYNC (as
DML2 CalculateMaxVStartup() does on DCN 3.5+, and
dcn20_adjust_freesync_v_startup() does on DCN 2.x/3.0), VUPDATE_NO_LOCK
fires before the vertical counter wraps to 0 at VSYNC.  In a stretched
VRR frame, vpos stays greater than timing->v_front_porch throughout FP2
even after VUPDATE_NO_LOCK has passed.

If vupdate_irq is enabled during FP2 after VUPDATE_NO_LOCK fired while
the interrupt was off, this short-circuit exits dm_throttle_vrr_flip()
early and lets the flip stall until v_total_max.

> +		/* The rest of the vblank is short, but its length isn't known */
> +		mutex_unlock(&dm->dc_lock);
> +		usleep_range(100, 200);
> +		mutex_lock(&dm->dc_lock);
> +	}
> +}

[Severity: Low]
Is the 100-200 us polling loop needed once scanout is past the front
porch?

VRR only stretches the front porch (vpos >=3D 0); VSYNC and VBP (vpos < 0)
have a fixed scanline count, and line_ns is already known.  Polling
every 100-200 us repeatedly bounces dm->dc_lock (contending with async
cursor updates and other CRTC commits), takes reset_domain->sem and
sw_counter_lock with IRQs disabled, and reads OTG registers via MMIO on
every iteration.

Sleeping once for the known remaining VSYNC+VBP duration (and at least
the full VSYNC+VBP duration when waiting from vpos >=3D 0) would avoid
most of those wakeups and lock acquisitions.

[ ... ]

> @@ -4432,6 +4498,16 @@ static void amdgpu_dm_commit_planes(struct drm_ato=
mic_commit *state,
>  					 acrtc_state->stream,
>  					 stream_update_needed ? &bundle->stream_update : NULL,
>  					 bundle->surface_updates);
> +		/*
> +		 * A flip doesn't end a frame of fixed length, such as those of
> +		 * BTR. The time is taken late rather than early: if this thread is
> +		 * interrupted here, the next flip may wait for nothing, but not
> +		 * longer than the shortest frame. Too early, it could get stuck.
> +		 */
> +		if (pflip_present && vrr_on_dcn &&
> +		    acrtc_state->stream->adjust.v_total_min !=3D
> +		    acrtc_state->stream->adjust.v_total_max)
> +			acrtc_attach->dm_irq_params.last_vrr_flip_time =3D ktime_get();

[Severity: Medium]
Can capturing last_vrr_flip_time after update_planes_and_stream_adapter()
stall the next front-porch flip for a full minimum frame?

On non-fast updates (such as enabling or disabling an MPO or overlay
cursor plane while the primary plane flips), DC synchronously waits
inside update_planes_and_stream_adapter() until hardware latches at
VUPDATE (for example in dcn20_post_unlock_program_front_end() polling
hubp_is_flip_pending()).  update_planes_and_stream_adapter() then
returns at or after frame N+1's picture_start even though the flip
already latched for frame N.

When frame N+1 enters its stretched VRR front porch,
ktime_before(params->last_vrr_flip_time, picture_start) in
dm_throttle_vrr_flip() evaluates false.  Because the OTG stays in the
stretched front porch rather than exiting vblank, dm_throttle_vrr_flip()
polls until timeout (a full v_total * line_ns frame stall, e.g. 8.3 ms
at 120 Hz).

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c b/dri=
vers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
> index 914b0ecc2033b..b7b975b65a98f 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c

[ ... ]

> @@ -271,6 +273,8 @@ static int amdgpu_dm_program_vblank_irq(struct amdgpu=
_crtc *acrtc, bool enable)
>  		if (enable) {
>  			rc =3D amdgpu_irq_get(adev, &adev->vupdate_irq, irq_type);
>  			drm_dbg_vbl(crtc->dev, "Get vupdate_irq ret=3D%d\n", rc);
> +			atomic64_set(&acrtc->dm_irq_params.vupdate_irq_on_time,
> +				     ktime_get());
>  		} else {
>  			rc =3D amdgpu_irq_put(adev, &adev->vupdate_irq, irq_type);
>  			drm_dbg_vbl(crtc->dev, "Put vupdate_irq ret=3D%d\n", rc);

[Severity: Low]
Does tracking vupdate_irq_on_time in amdgpu_dm_program_vblank_irq() and
amdgpu_dm_crtc_set_vupdate_irq() miss GPU reset resume and overwrite the
timestamp when the IRQ was already enabled?

During GPU reset recovery, dm_gpureset_toggle_interrupts() skips
amdgpu_dm_crtc_set_vupdate_irq() for active CRTCs with plane_count =3D=3D 0,
and amdgpu_irq_gpu_reset_resume_helper() later re-enables the hardware
IRQ directly via amdgpu_dm_set_vupdate_irq_state().  vupdate_irq_on_time
stays stale from before the reset, so a post-reset flip in the first
vblank can bypass dm_throttle_vrr_flip() and stall for the longest VRR
frame.

Conversely, on DCN 3.0.0/3.0.2/3.0.3/3.2.0, manage_dm_interrupts() keeps
an extra reference on adev->vupdate_irq while the CRTC is active, so
amdgpu_irq_get() only bumps the refcount from 1 to 2 without toggling
hardware; unconditionally updating vupdate_irq_on_time here can trigger
an unnecessary wait.  Recording vupdate_irq_on_time inside
amdgpu_dm_set_vupdate_irq_state() on AMDGPU_IRQ_STATE_ENABLE (and only
when !rc in amdgpu_dm_crtc_set_vupdate_irq()) covers actual hardware
enable transitions.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/driv=
ers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> index 58470dd5a074b..dd847794edb60 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
> @@ -2030,6 +2030,14 @@ static void dm_crtc_high_irq_handler(struct amdgpu=
_device *adev,
>  		    "crtc:%d, vupdate-vrr:%d, planes:%d\n", acrtc->crtc_id,
>  		    vrr_active, acrtc->dm_irq_params.active_planes);
> =20
> +	/*
> +	 * From now on it is too late for a flip in this vblank, see
> +	 * dm_throttle_vrr_flip(). Record that before anyone who waits for the
> +	 * vblank is woken up.
> +	 */
> +	if (is_dcn)
> +		atomic64_set(&acrtc->dm_irq_params.last_vupdate_time, ktime_get());
> +

[Severity: Low]
Can optimistic flip completion in amdgpu_dm_commit_planes() wake
userspace before dm_crtc_high_irq_handler() updates last_vupdate_time?

When stream->adjust.v_total_min =3D=3D stream->adjust.v_total_max (such as
during BTR fixed-length frames), amdgpu_dm_commit_planes() does not
update last_vrr_flip_time, leaving last_vupdate_time as the only guard
against a same-vblank late flip:

CPU0 (commit thread)                 CPU1 (<hardirq>)
amdgpu_dm_commit_planes()
  update_planes_and_stream_adapter()
  /* HW hits VUPDATE and latches */
  /* flip_latched_during_prog=3Dtrue */
  drm_crtc_send_vblank_event()
  /* wakes userspace -> next flip */
  dm_throttle_vrr_flip()
    last_vupdate_time < vblank_start <-- breaks out early in FP2
                                     dm_crtc_high_irq_handler()
                                       last_vupdate_time =3D ktime_get()

The next flip is then programmed after VUPDATE in the same vblank and
stalls until v_total_max.  Updating last_vupdate_time when
amdgpu_dm_commit_planes() completes a flip via flip_latched_during_prog
closes this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-amdgpu-vrr=
-flips-v7-0-6fc6881b138c@gmail.com?part=3D2
