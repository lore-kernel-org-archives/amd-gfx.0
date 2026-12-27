Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D373606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 18:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n9nu6DRj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8E8110EA76;
	Sun, 27 Dec 2026 18:19:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5D1210E5BD;
 Sun, 27 Dec 2026 18:19:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5D2AC42A68;
 Sun, 27 Dec 2026 18:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236A01F000D9;
 Sun, 27 Dec 2026 18:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798395592;
 bh=TS0f6TYaV5Op+YLgeIT7RVC1Nml6nj+c9pVVNBzRcrU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n9nu6DRj9Wny8tPao1VN2oMCFTfgV4rnhle7I0L6XDVKVLOBEaiEzO2po5zpC7nat
 dRFZaNZmb/oyTzyuvNMTI56cybeUbkVcIdByd4cdGsg3ChTx7rwOEA+cYEFHBDOOJe
 WyEB3Hi2o6izfG9jqTmBqQP01/c5IGOGT2hMwuIYv35vm6lySuABwqe484ZFRRsfCQ
 pULOULIND14P6o5UfEvATP2C+QTWerzYNsNBlAuPuf7M8GOQehNFz/1mmDNUqUeZ14
 UMuldYke3zBmf7hz5hc5NmFtfjjmxlYEqkKMpJCegAsNG3x9LrNdpaOLSbkX9CBPlq
 KkqMJxOwkWXoA==
Message-ID: <sashiko-outbox-289735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] drm/amd/display: Restore flip throttling with
 VRR on DCN
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-amdgpu-vrr-flips-v6-2-d87f29110c78@gmail.com>
References: <20261227-amdgpu-vrr-flips-v6-0-d87f29110c78@gmail.com>
 <20261227-amdgpu-vrr-flips-v6-2-d87f29110c78@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 18:19:51 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: single-commit vrr_is_new misses disabled
  VUPDATE in amdgpu_dm_commit_planes()
--

commit aa60d8dd364b7117bee3cca5378fa22dfadbf54f
Author: Dmitry Bakhmatov <desmitry@gmail.com>

drm/amd/display: Restore flip throttling with VRR on DCN

This commit restores VRR pageflip throttling on DCN by recording VUPDATE
and VRR flip timestamps and waiting out the rest of vblank in
dm_throttle_vrr_flip() when a flip arrives too late to end the front porch.

> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/=
gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index ba140812fe7a4..bdc1e75ea4c91 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c

[ ... ]

> @@ -4411,6 +4471,12 @@ static void amdgpu_dm_commit_planes(struct drm_ato=
mic_commit *state,
>  			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);
>  		}
>  		mutex_lock(&dm->dc_lock);
> +		/* Without an event, it can be a cursor ioctl that must not wait */
> +		if (pflip_present && vrr_on_dcn && wait_for_vblank && new_pcrtc_state-=
>event &&
> +		    acrtc_state->freesync_config.state =3D=3D VRR_STATE_ACTIVE_VARIABL=
E)
> +			dm_throttle_vrr_flip(dm, acrtc_attach, acrtc_state->stream,
> +					     !amdgpu_dm_crtc_vrr_active(dm_old_crtc_state) ||
> +					     drm_atomic_crtc_needs_modeset(new_pcrtc_state));

[Severity: Low]
Can computing vrr_is_new only from the current commit miss cases where
VUPDATE_NO_LOCK was recently off?

On a CRTC enable or modeset commit with VRR active, old_plane_state->fb is
NULL, so pflip_present is false, dm_throttle_vrr_flip() is skipped, and
the commit event is sent without waiting for VUPDATE.  On the first flip
afterwards, vrr_is_new is false while last_vupdate_time is still stale.

If that flip lands in the front porch after an unobserved VUPDATE, it does
not wait out the vblank and the frame stretches to the maximum VRR period.
Tracking when VUPDATE_NO_LOCK is enabled (or a flag cleared in
dm_crtc_high_irq_handler()) would also cover multi-commit and reset paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-amdgpu-vrr=
-flips-v6-0-d87f29110c78@gmail.com?part=3D2
