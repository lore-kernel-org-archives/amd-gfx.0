Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFFA606A336
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfFXpC4l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2FBF10E7E7;
	Tue, 22 Dec 2026 20:32:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EAE110E7E7;
 Tue, 22 Dec 2026 20:32:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6F17E40833;
 Tue, 22 Dec 2026 20:32:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379821F000D9;
 Tue, 22 Dec 2026 20:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971536;
 bh=JwrxpgzdH5qhPnZuj41ky9cmrqWM1Xl+qdNcSDF8fp0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZfFXpC4lIT12/0c8gbxRzWIzA/2GyP7DR7DhaqvJ+wy4M5ypgS/gQcKNmPXQRmj7a
 oiXiAyKV2kuslOPwT28M39wJhGDLHE2stEX4+UCnPHZaP4LOVnMuQs/6IfVyZUfIXy
 rRkV3N/vbqfDwEphH+4f67a0Uu1DdABrsBY4y9bmFLUsfyu6DyeKjEXntVPNnqraHv
 dRF6ocFPwmRYnBUIXexJd/N+BHMomGhe9jxk5ziSKqmTHrO3a8s2ZGW1OMVaVxgAUY
 nWx6MWCd0nIBaD0OeTov0qchPUlLPYrFkM3TnHZNRZ9fjQhx//0l5h7RIWfcw2AY6R
 8nGjUw4Ekxq5w==
Message-ID: <sashiko-outbox-284935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] drm/radeon: always soft reset GFX when resetting an
 r600-r700 GPU
To: "Matt Turner" <mattst88@gmail.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222-b4-radeon-reset-v1-4-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
 <20261222-b4-radeon-reset-v1-4-7ad648958880@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:32:15 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/radeon: unconditional GFX reset in r600_asic_reset()
  risks idle hangs
- [Low] drm/radeon: r600_asic_reset() skips hung scratch bit before
  forced reset
--

commit f4b9d51097ac995c64b59a11a318049bbb11c528
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: always soft reset GFX when resetting an r600-r700 GPU

This commit unconditionally adds RADEON_RESET_GFX to reset_mask in
r600_asic_reset() so r600_gpu_soft_reset() always resets the GFX blocks even
when r600_gpu_check_soft_reset() reports all engines idle.

> diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
> index 8b62f7faa5b99..57c351887e27e 100644
> --- a/drivers/gpu/drm/radeon/r600.c
> +++ b/drivers/gpu/drm/radeon/r600.c
> @@ -1892,6 +1892,12 @@ int r600_asic_reset(struct radeon_device *rdev, bo=
ol hard)
>  	if (reset_mask)
>  		r600_set_bios_scratch_engine_hung(rdev, true);
> =20
> +	/*
> +	 * Reset GFX even if it looks idle: restarting the CP without it left
> +	 * an RV730 sampling stale texture data.
> +	 */
> +	reset_mask |=3D RADEON_RESET_GFX;
> +
>  	/* try soft reset */
>  	r600_gpu_soft_reset(rdev, reset_mask);

[Severity: Medium]
Can unconditionally setting RADEON_RESET_GFX hang or hard-lock idle GPUs on
other r600-r700 ASICs?

r600_asic_reset() is shared by r600_asic, rv6xx_asic, rs780_asic, and
rv770_asic.  When r600_gpu_check_soft_reset() returns 0, r600_gpu_soft_rese=
t()
now always halts the CP and RLC, runs rv515_mc_stop(), and resets all GFX
blocks (including SOFT_RESET_CR and SOFT_RESET_SMX on pre-RV770 parts).

The idle-engine guard was added to avoid hangs and hard locks from resetting
idle blocks or running MC shutdown when nothing is hung; see 8d96fe9381fa
("drm/radeon/kms: match r6xx/r7xx/evergreen asic_reset with previous asics")
and 19fc42ed9950 ("drm/radeon: clear reset flags if engines are idle").

Because r600_asic_reset() is the only caller of r600_gpu_soft_reset(), the
if (reset_mask =3D=3D 0) early return in r600_gpu_soft_reset() also becomes=
 dead
code.

[Severity: Low]
Should reset_mask |=3D RADEON_RESET_GFX happen before setting
ATOM_S3_ASIC_GUI_ENGINE_HUNG?

When r600_gpu_check_soft_reset() returns 0, the hung scratch bit is skipped
even though r600_gpu_soft_reset() now runs.  If that forced reset hangs or
leaves an engine busy (with radeon_hard_reset =3D=3D 0), the bit stays clea=
r when
radeon_resume() runs atom_asic_init().

Moving reset_mask |=3D RADEON_RESET_GFX above if (reset_mask) keeps the scr=
atch
bit set whenever a reset runs, and the post-reset check still clears it on a
clean reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-radeon-=
reset-v1-0-7ad648958880@gmail.com?part=3D4
