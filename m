Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEED606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 06:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BId6hQX0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8508710E066;
	Sun, 27 Dec 2026 06:13:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6B0110E010;
 Sun, 27 Dec 2026 06:13:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 717494352C;
 Sun, 27 Dec 2026 06:13:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 387441F000D9;
 Sun, 27 Dec 2026 06:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798351983;
 bh=eP9djfvUaWSBFC8IQ+m5pG24Q8BP3/W1WPsNGKeTDW0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BId6hQX0bigWF7DqPji8bdTVRDnEnqK9QavLY9R9Am+fMbP2zZ/75bt9Pu/FLbUc1
 4n0+jWxwLowZRPP4N0TLSv2qSqoZdPVjQSvAEebQx5kaSsCnuoIbgRzFzISq+GnFaH
 pxbTYJZUhzslbkQDgBcRmn4uvpDCGS0QKc2dTSlBMXeKctYVdrtPfYp3+xG8YjCrhJ
 ZpcYMdUZbgLpsmu4Q1Df2o8d7EsIVzzjBtqKJAME5rsixGBjaBVYvQ4/ZvHW13NcDW
 gIIDZWtvvkv69T9jDHoAsZ6sKMgLzob799JzYU3zbMfpEUaFk0HuyTGV+dwrp8p/WJ
 nAAQfVPEuWNQA==
Message-ID: <sashiko-outbox-289436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/amd/display: Restore flip throttling with
 VRR on DCN
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-amdgpu-vrr-flips-v2-1-973f2eac8335@gmail.com>
References: <20261227-amdgpu-vrr-flips-v2-0-973f2eac8335@gmail.com>
 <20261227-amdgpu-vrr-flips-v2-1-973f2eac8335@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 06:13:02 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amd/display: racy read of DRM-internal vblank->last under
  event_lock
- [Medium] drm/amd/display: non-VUPDATE vblank->last updates stall VRR
  flips
--

commit d063810df4ad79d2b5b4b27080fdb6cc0318e143
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Restore flip throttling with VRR on DCN

This commit restores VRR flip throttling on DCN by reading
drm_crtc_vblank_crtc(pcrtc)->last as last_flip_vblank in
amdgpu_dm_commit_planes() instead of
acrtc_attach->dm_irq_params.last_flip_vblank.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index ba140812fe7a4..e95cf70871ec2 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -4306,7 +4306,17 @@ static void amdgpu_dm_commit_planes(struct drm_ato=
mic_commit *state,
>  			 * on late submission of flips.
>  			 */
>  			spin_lock_irqsave(&pcrtc->dev->event_lock, flags);
> -			last_flip_vblank =3D acrtc_attach->dm_irq_params.last_flip_vblank;
> +			/*
> +			 * DCN doesn't use the pageflip irq, which records that
> +			 * vblank. Take the last one that DRM has counted there,
> +			 * at VUPDATE: a flip programmed after VUPDATE but in
> +			 * the same vblank doesn't end the front porch of the
> +			 * next frame early, even if no flip has latched in it.
> +			 */
> +			if (amdgpu_ip_version(dm->adev, DCE_HWIP, 0) !=3D 0)
> +				last_flip_vblank =3D drm_crtc_vblank_crtc(pcrtc)->last;
> +			else
> +				last_flip_vblank =3D acrtc_attach->dm_irq_params.last_flip_vblank;
>  			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);

[Severity: Medium]
Can reading drm_crtc_vblank_crtc(pcrtc)->last under event_lock race with
DRM core updates to vblank->last?

struct drm_vblank_crtc::last is an internal DRM wraparound field updated
with a plain store under dev->vblank_time_lock in store_vblank(), not
under dev->event_lock.  With CRC capture active, dm_crtc_high_irq_handler()
calls amdgpu_dm_crtc_handle_crc_irq() without holding event_lock:

CPU0                              CPU1
amdgpu_dm_commit_planes()         dm_crtc_high_irq_handler()
  lock(&dev->event_lock)            amdgpu_dm_crtc_handle_crc_irq()
                                      drm_crtc_accurate_vblank_count()
                                        lock(&dev->vblank_time_lock)
                                        ... -> store_vblank()
  read vblank->last                       vblank->last =3D last  <-- data r=
ace

This causes a data race (and KCSAN splat) with a potentially stale or torn
read, and reaches directly into DRM core private state.  Recording a
driver-owned counter under event_lock (or taking vblank_time_lock via a
DRM core helper) would avoid both issues.

[Severity: Medium]
Can non-VUPDATE updates to vblank->last stall VRR flips for the entire
extended front porch?

amdgpu_get_vblank_counter_kms() increments the hardware counter by 1 as
soon as scanout enters the front porch (vpos >=3D 0), before VSYNC and
VUPDATE.  Any drm_update_vblank_count() call during the front porch stores
the next frame's counter N + 1 into vblank->last before VUPDATE fires.

For example, an immediate flip with VRR active calls
drm_crtc_accurate_vblank_count() in amdgpu_dm_commit_planes(), advancing
vblank->last to N + 1.  On an overlay flip, commit_planes_for_stream()
skips program_manual_trigger(), leaving scanout in the front porch.

A subsequent synchronous flip then computes target_vblank =3D N + 2 and
stalls in the usleep_range(1000, 1100) polling loop until hardware reaches
the maximum vblank duration, delaying the commit by up to 25-33 ms on a
30-120 Hz panel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-amdgpu-vrr=
-flips-v2-0-973f2eac8335@gmail.com?part=3D1
