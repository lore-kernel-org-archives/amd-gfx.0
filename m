Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC74606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 17:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgCJOaWq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4421210EA25;
	Sun, 27 Dec 2026 17:14:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF36610EA20;
 Sun, 27 Dec 2026 17:14:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42899438F8;
 Sun, 27 Dec 2026 17:14:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070A21F000D9;
 Sun, 27 Dec 2026 17:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798391676;
 bh=37UTww7Z+pSuLRvy/UhQ1jPEvWJrKGvnO0iOSNu2b+A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XgCJOaWqenFKs4H8GshsMpX7PR6LsPsY7c4s3y/KG7JbdyhtcBJO0CjUEze7vYRjo
 7Pe5EtkjHX9mV4xHSgijcyxPN4BGmojRUCu2QxztzGle/n3+bdLPhHwjGd1U+LhAL6
 qnbp/aHP73OAkAFGaQH9RVIWpBnKhWTQ0M0eN98fjzshYwof3iB3ce2oJ3SnZIP3i/
 ULiI0sbCrYCGFsr6oNwmgaTFdD13V7vY03XDfJD5FuhdPSRUKEXzBlFM9iG0DzKiAJ
 NR30NObBtkrlDUJi2GGpwgIoF4Tg+N7ejvRrn9NkrsPFiCjn4bL63v/yB4RlJ9CXQt
 nCIrAFLZCoy8Q==
Message-ID: <sashiko-outbox-289690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] drm/amd/display: Restore flip throttling with
 VRR on DCN
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-amdgpu-vrr-flips-v5-1-9562975b0fbe@gmail.com>
References: <20261227-amdgpu-vrr-flips-v5-0-9562975b0fbe@gmail.com>
 <20261227-amdgpu-vrr-flips-v5-1-9562975b0fbe@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 17:14:35 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amd/display: vupdate_recorded reset in
  amdgpu_dm_commit_planes() races IRQ
- [Medium] drm/amd/display: dm_throttle_vrr_flip() reads MMIO without
  reset_domain->sem
- [Low] drm/amd/display: stale vupdate_recorded across GPU reset in
  dm_resume()
- [Low] drm/amd/display: stale last_vrr_flip_vblank never invalidated in
  VRR
- [Low] drm/amd/display: redundant OTG MMIO and lock traffic on DCN VRR
  flips
--

commit 49dd2af8b5bbbd5dafaf32a08de2b307d79fe65a
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Restore flip throttling with VRR on DCN

This patch restores VRR pageflip throttling on DCN by recording the vblank
counter at VUPDATE_NO_LOCK in dm_crtc_high_irq_handler() and waiting in
dm_throttle_vrr_flip() when a flip arrives too late in the same vblank.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index ba140812fe7a4..1352e4da03aca 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -4032,6 +4032,79 @@ static void dm_release_self_refresh(struct amdgpu_=
display_manager *dm,
>  		amdgpu_dm_replay_set_event(dm, stream, false, replay_event_hw_programm=
ing, false);
>  }
> =20
> +static bool dm_is_same_vblank(u32 a, u32 b)
> +{
> +	/* The hardware counts to 24 bits */
> +	return !((a ^ b) & 0xffffff);
> +}
> +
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
> +				 const struct dc_stream_state *stream,
> +				 bool wait_for_vblank)
> +{
> +	struct dm_irq_params *params =3D &acrtc->dm_irq_params;
> +	int vpos, hpos, stat;
> +	ktime_t timeout;
> +	bool too_late;
> +	u32 vblank;
> +
> +	/* It is over sooner than the shortest frame, but don't wait forever */
> +	timeout =3D ktime_add_ns(ktime_get(),
> +			       drm_crtc_vblank_crtc(&acrtc->base)->framedur_ns);
> +
> +	for (;;) {
> +		/* As in amdgpu_get_vblank_counter_kms(), but keep the position */
> +		do {
> +			vblank =3D amdgpu_display_vblank_get_counter(dm->adev,
> +								   acrtc->crtc_id);
> +			stat =3D amdgpu_display_get_crtc_scanoutpos(dm->ddev,
> +								  acrtc->crtc_id,
> +								  GET_DISTANCE_TO_VBLANKSTART,
> +								  &vpos, &hpos,
> +								  NULL, NULL,
> +								  &acrtc->base.hwmode);
> +		} while (vblank !=3D amdgpu_display_vblank_get_counter(dm->adev,
> +								     acrtc->crtc_id));

[Severity: Medium]
Can this polling loop read display MMIO concurrently with a GPU reset or IP
soft reset?

Unlike amdgpu_get_vblank_counter_kms(), dm_throttle_vrr_flip() calls
amdgpu_display_vblank_get_counter() and amdgpu_display_get_crtc_scanoutpos()
in task context without down_read_trylock(&adev->reset_domain->sem).  Those
helpers reach RREG32() -> amdgpu_device_skip_hw_access(), which trips
lockdep_assert_held(&adev->reset_domain->sem) whenever a reset holds the
write lock after dm_resume() drops dm->dc_lock or during an IP soft reset
that never takes dm->dc_lock.

Because dm_suspend() establishes lock order reset_domain->sem -> dc_lock,
guarding these reads with down_read_trylock(&adev->reset_domain->sem) and
bailing out when it fails avoids both the lockdep warning and unsynchronized
MMIO during reset.

[ ... ]

> +		if (!too_late && !dm_is_same_vblank(vblank, params->last_vrr_flip_vbla=
nk))
> +			break;

[Severity: Low]
Can a stale or zero-initialized last_vrr_flip_vblank cause a spurious stall
here?

Unlike last_vupdate_vblank, last_vrr_flip_vblank has no validity flag and is
never invalidated across modesets, VRR off-to-on transitions, S3 resume, or
GPU resets.  When the 24-bit OTG frame counter resets to low values or wraps
and matches that stale value during a stretched front porch, no earlier flip
actually ended the front porch, so dm_throttle_vrr_flip() loops in
usleep_range(100, 200) until the framedur_ns timeout expires.

[ ... ]

> @@ -4304,6 +4377,9 @@ static void amdgpu_dm_commit_planes(struct drm_atom=
ic_commit *state,
>  			 * variable vrr vblank interval for fine-grained flip
>  			 * timing control and more opportunity to avoid stutter
>  			 * on late submission of flips.
> +			 *
> +			 * This is only recorded on DCE. For DCN see
> +			 * dm_throttle_vrr_flip().
>  			 */
>  			spin_lock_irqsave(&pcrtc->dev->event_lock, flags);
>  			last_flip_vblank =3D acrtc_attach->dm_irq_params.last_flip_vblank;

[Severity: Low]
Should this legacy DCE throttling path be skipped on DCN?

Even though last_flip_vblank is only recorded on DCE, every DCN VRR commit
still takes dev->event_lock and polls amdgpu_display_get_crtc_scanoutpos()
(and amdgpu_get_vblank_counter_kms() while in vblank) before
dm_throttle_vrr_flip() repeats the same MMIO and sw_counter_lock sequence
under dm->dc_lock.

Similarly, dm_throttle_vrr_flip() can return early when !wait_for_vblank and
stream->adjust.v_total_min =3D=3D stream->adjust.v_total_max instead of run=
ning
ktime_get() and the counter/scanoutpos loop under dm->dc_lock only to disca=
rd
the result.

[ ... ]

> @@ -4411,6 +4487,15 @@ static void amdgpu_dm_commit_planes(struct drm_ato=
mic_commit *state,
>  			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);
>  		}
>  		mutex_lock(&dm->dc_lock);
> +		/* VUPDATE isn't recorded without VRR, what is there is old */
> +		if (!amdgpu_dm_crtc_vrr_active(dm_old_crtc_state) ||
> +		    drm_atomic_crtc_needs_modeset(new_pcrtc_state))
> +			WRITE_ONCE(acrtc_attach->dm_irq_params.vupdate_recorded, false);
> +		/* Without an event, it can be a cursor ioctl that must not wait */
> +		if (pflip_present && amdgpu_ip_version(dm->adev, DCE_HWIP, 0) !=3D 0 &&
> +		    acrtc_state->freesync_config.state =3D=3D VRR_STATE_ACTIVE_VARIABL=
E)
> +			dm_throttle_vrr_flip(dm, acrtc_attach, acrtc_state->stream,
> +					     wait_for_vblank && new_pcrtc_state->event);

[Severity: Medium]
Can clearing vupdate_recorded here race with dm_crtc_high_irq_handler() and
discard a valid post-transition VUPDATE?

CPU0 (commit thread)                      CPU1 (<hardirq>)
amdgpu_dm_atomic_commit_tail()
  amdgpu_dm_update_stream_irq_parameters()
    /* publishes VRR active */
  manage_dm_interrupts()
  amdgpu_dm_handle_vrr_transition()
    /* waits on PSR/Replay, dc_lock */
                                          dm_crtc_high_irq_handler()
                                            last_vupdate_vblank =3D ...
                                            vupdate_recorded =3D true
  amdgpu_dm_commit_planes()
    vupdate_recorded =3D false  <-- clobbers valid record

Until the next VUPDATE IRQ fires, a flip arriving during an unstretched fro=
nt
porch falls into the else branch in dm_throttle_vrr_flip() and stalls in
usleep_range(100, 200) instead of programming immediately.  Clearing
vupdate_recorded before publishing freesync_config under dev->event_lock
avoids the race.

[Severity: Low]
Does vupdate_recorded also stay stale across a GPU reset?

During GPU recovery, dm_suspend() disables VUPDATE_NO_LOCK and tears down
streams, and dm_resume() restarts OTGs via dc_commit_streams() and re-enabl=
es
VUPDATE_NO_LOCK via dm_gpureset_toggle_interrupts() without clearing
vupdate_recorded.  Because GPU reset is transparent to DRM atomic state,
neither check above triggers on the first post-reset VRR flip, so
dm_throttle_vrr_flip() compares the restarted OTG counter against the
pre-reset last_vupdate_vblank instead of using the vpos fallback, either
missing throttling on a late flip or stalling up to framedur_ns on a counter
match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-amdgpu-vrr=
-flips-v5-0-9562975b0fbe@gmail.com?part=3D1
