Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53CE606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 14:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=id0TCENs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E75A10E99A;
	Sun, 27 Dec 2026 14:06:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9704110E3EB;
 Sun, 27 Dec 2026 14:06:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6023640DDD;
 Sun, 27 Dec 2026 14:06:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230981F000D9;
 Sun, 27 Dec 2026 14:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798380399;
 bh=XMGrhhxHtcytFsTTyP+MFNQS2eak04X8LHj2hT2DwXU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=id0TCENs+H6kgU3NTSl3Tc0Jpzesq5cbHz9EoPpAaQ/1JPnhy9OKJyhHgW7dakT4X
 ZAQR+ZHKT2FqYq69uake2m03Q8XZXPfW2+d1BBWmSlFGE022JPaRpHVKNihym3xVzt
 Gf75byZ+ZiJwCyl9aHSTAuueeZxVaV9uLEO9VPgTixocdzMNRR30IcfzQDJr5lJJg6
 9vozT6IRIR12Hc5QeImLi+qjp63KnthU032OZFqy40391DuW+IO9s3mBtUPyc6PA4E
 h7JC60uWe3a8PN+VQh4iTMIx4gpYT+jr7zTNa7JksbMF1vx5Q78+J9Mo40SSbPmKJ9
 YofFqkROQVKDw==
Message-ID: <sashiko-outbox-289597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] drm/amd/display: Restore flip throttling with
 VRR on DCN
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-amdgpu-vrr-flips-v4-1-a89a17af9bf2@gmail.com>
References: <20261227-amdgpu-vrr-flips-v4-0-a89a17af9bf2@gmail.com>
 <20261227-amdgpu-vrr-flips-v4-1-a89a17af9bf2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 14:06:37 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amd/display: MMIO and dc_lock poll overhead in
  dm_throttle_vrr_flip()
- [Low] drm/amd/display: VRR CRTC enable without pflip skips throttling
  on next flip
- [Low] drm/amd/display: DRR update before dm_throttle_vrr_flip() stalls
  VRR enable
--

commit cc3a8ce9b77149b35e100f5a842b0436f77fe254
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Restore flip throttling with VRR on DCN

This commit restores VRR page-flip throttling on DCN by recording the
vblank counter on VUPDATE in dm_crtc_high_irq_handler() and adding
dm_throttle_vrr_flip() to wait out the current vblank before programming
a flip in amdgpu_dm_commit_planes().

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index ba140812fe7a4..66890872b9e3b 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -4032,6 +4032,70 @@ static void dm_release_self_refresh(struct amdgpu_=
display_manager *dm,

[ ... ]

> +static void dm_throttle_vrr_flip(struct amdgpu_display_manager *dm,
> +				 struct amdgpu_crtc *acrtc,
> +				 const struct dc_crtc_timing_adjust *adjust,
> +				 bool vrr_was_active, bool wait_for_vblank)
> +{
> +	struct dm_irq_params *params =3D &acrtc->dm_irq_params;
> +	struct drm_crtc *crtc =3D &acrtc->base;
> +	int vpos, hpos, stat;
> +	ktime_t timeout;
> +	u32 vblank;
> +
> +	/* It is over sooner than the shortest frame, but don't wait forever */
> +	timeout =3D ktime_add_ns(ktime_get(),
> +			       drm_crtc_vblank_crtc(crtc)->framedur_ns);
> +
> +	for (;;) {
> +		/* Repeat if the vblank starts in between */
> +		do {
> +			vblank =3D amdgpu_get_vblank_counter_kms(crtc);
> +			stat =3D amdgpu_display_get_crtc_scanoutpos(crtc->dev,
> +								  acrtc->crtc_id,
> +								  0, &vpos,
> +								  &hpos, NULL,
> +								  NULL,
> +								  &crtc->hwmode);
> +		} while (vblank !=3D amdgpu_get_vblank_counter_kms(crtc));
> +
> +		if (!(stat & DRM_SCANOUTPOS_IN_VBLANK)) {
> +			/* This flip ends the next front porch */
> +			vblank++;
> +			break;
> +		}
> +
> +		if (!wait_for_vblank || ktime_after(ktime_get(), timeout))
> +			break;
> +
> +		/* Nothing is recorded as long as VRR is off */
> +		if (vrr_was_active &&
> +		    !dm_is_same_vblank(vblank, params->last_vrr_flip_vblank) &&
> +		    !dm_is_same_vblank(vblank, READ_ONCE(params->last_vupdate_vblank)))
> +			break;
> +
> +		mutex_unlock(&dm->dc_lock);
> +		usleep_range(100, 200);
> +		mutex_lock(&dm->dc_lock);
> +	}

[Severity: Medium]
Can the nested counter/scanoutpos reads and 100-200 us polling loop in
dm_throttle_vrr_flip() be simplified to cut MMIO and dc_lock overhead?

Each pass calls amdgpu_get_vblank_counter_kms() twice and
amdgpu_display_get_crtc_scanoutpos() once.  Because
amdgpu_get_vblank_counter_kms() already runs its own retry loop with two
counter reads and one scanoutpos read, every non-retried pass does 13 MMIO
reads, 7 sw_counter_lock irqsave cycles, and 2 reset_domain->sem cycles
under dc_lock, even on high-FPS tearing flips where wait_for_vblank is
false.

When waiting for vblank to end, the loop also discards the scanline
countdown in vpos and polls every 100-200 us while dropping and
reacquiring dm->dc_lock, repeating those reads and contending on dc_lock
on every tick.  A single counter/scanoutpos retry loop and sleeping based
on vpos would avoid most of this overhead.

[ ... ]

> @@ -4411,6 +4478,14 @@ static void amdgpu_dm_commit_planes(struct drm_ato=
mic_commit *state,
>  			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);
>  		}
>  		mutex_lock(&dm->dc_lock);
> +		/* Without an event, it can be a cursor ioctl that must not wait */
> +		if (pflip_present && amdgpu_ip_version(dm->adev, DCE_HWIP, 0) !=3D 0 &&
> +		    acrtc_state->freesync_config.state =3D=3D VRR_STATE_ACTIVE_VARIABL=
E)
> +			dm_throttle_vrr_flip(dm, acrtc_attach,
> +					     &acrtc_state->stream->adjust,
> +					     amdgpu_dm_crtc_vrr_active(dm_old_crtc_state) &&
> +					     !drm_atomic_crtc_needs_modeset(new_pcrtc_state),
> +					     wait_for_vblank && new_pcrtc_state->event);

[Severity: Low]
Can the first page flip after enabling a disabled CRTC with VRR active
bypass dm_throttle_vrr_flip()?

On the enabling commit, old_plane_state->fb is NULL so pflip_present is
false.  dm_throttle_vrr_flip() is skipped, last_vrr_flip_vblank is not
recorded, and amdgpu_dm_atomic_commit_tail() sends the commit event
immediately via drm_send_event_locked() without waiting for VUPDATE.

If userspace submits the first flip in that same vblank, vrr_was_active is
now true while both last_vrr_flip_vblank and last_vupdate_vblank are still
stale (VUPDATE happened before the IRQ was enabled).  dm_throttle_vrr_flip()
then breaks out immediately instead of waiting for vblank to end, stalling
that flip for a full longest VRR frame.

[Severity: Low]
On a VRR off-to-on transition without a modeset, can calling
dc_stream_adjust_vmin_vmax() right before dm_throttle_vrr_flip() stall
the flip until the framedur_ns timeout expires?

DCN OPTC double-buffering (mode 2) latches DRR v_total_min/v_total_max at
V_BLANK_START.  If dc_stream_adjust_vmin_vmax() runs during active video
and scanout crosses V_BLANK_START before dm_throttle_vrr_flip() checks
scanout position (for example while waiting on dc_lock), hardware
stretches the front porch waiting for the flip.

Because vrr_was_active is false, dm_throttle_vrr_flip() skips the early
break and cannot see vblank end while the flip itself is blocked behind
it, so it spins until the framedur_ns timeout fires.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-amdgpu-vrr=
-flips-v4-0-a89a17af9bf2@gmail.com?part=3D1
