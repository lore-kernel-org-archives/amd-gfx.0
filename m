Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3B8606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 04:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3oMcQML
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3523410E127;
	Wed,  9 Dec 2026 04:24:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCF7810E127;
 Wed,  9 Dec 2026 04:23:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A0A5443D39;
 Wed,  9 Dec 2026 04:23:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D6A1F00936;
 Wed,  9 Dec 2026 04:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796790238;
 bh=3nfz0QVktn9Qtwzp8/R25KnnydahJaU21sYtAclka7M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O3oMcQMLQ4yjUEKxqITJLnUWFSgkK9F3ZhxQjdAoaYEKEvU9L2ilnd0bwCzgP2kK4
 TkIZbUX9ycd24pUO1D76xfPQUReRyVx3mLlepQRYLtBK81VPVK5O6ZCCvPckftLYvm
 Kmd9ipGelGfwirKk7Qrtkfo9SI88s6KZOWMVgLihC5pnDoEweE0Tpn0zDS6xvYiHwT
 QY/h6iVK+taDVQja/SsbfNKaBfOTb92MF7Dt+xngcie/SEgsNTL+Or1+e0VmVHlXIv
 XFUSHUw8XZ4YA+xw8grcEXMO3aRXvZcsREWIhzchByIeghmpJLjuRGZM0fI0qRCAxU
 T/udO4gN84cTA==
Message-ID: <sashiko-outbox-258038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu: post the card after the S3 suspend
 abort reset on soc15
To: "Rosen Penev" <rosenp@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209040158.12894-2-rosenp@gmail.com>
References: <20261209040158.12894-1-rosenp@gmail.com>
 <20261209040158.12894-2-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 04:23:57 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/amdgpu: unconditional asic_init after soc15_asic_reset() on
  resume
--

commit e04943d09542f539c8d33d04d547845bb4517fbf
Author: Rosen Penev <rosenp@gmail.com>

drm/amdgpu: post the card after the S3 suspend abort reset on soc15

This commit exports amdgpu_device_asic_init() and calls it in
soc15_common_resume() after soc15_asic_reset() succeeds during an S3
suspend abort.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amd=
gpu/soc15.c
> index b2024d05aa5fd..297cda6fc9986 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc15.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
> @@ -1316,10 +1316,24 @@ static int soc15_common_suspend(struct amdgpu_ip_=
block *ip_block)
>  static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
>  {
>  	struct amdgpu_device *adev =3D ip_block->adev;
> +	int r;
> =20
>  	if (soc15_need_reset_on_resume(adev)) {
>  		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
> -		soc15_asic_reset(adev);
> +		r =3D soc15_asic_reset(adev);
> +		if (r) {
> +			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
> +		} else {
> +			/*
> +			 * amdgpu_device_resume() decided whether to post the
> +			 * card before this reset, and the card had kept power,
> +			 * so it did not. The reset undoes the vbios init: post
> +			 * again, as the GPU reset path does.
> +			 */
> +			r =3D amdgpu_device_asic_init(adev);
> +			if (r)
> +				dev_err(adev->dev, "asic init failed (%d)\n", r);
> +		}
>  	}
>  	return soc15_common_hw_init(ip_block);
>  }

[Severity: High]
Can calling amdgpu_device_asic_init() unconditionally whenever
soc15_asic_reset() returns 0 break resume on soc15 platforms that do not
perform a full reset?

On GC 9.4.3/9.4.4/9.5.0 APUs (like MI300A with AMDGPU_VBIOS_SKIP) and
mode2 dGPUs, soc15_asic_reset_method() uses a partial mode2 reset that
leaves PSP SOS running and preserves VRAM, yet amdgpu_device_asic_init()
waits for the PSP bootloader before checking AMDGPU_VBIOS_SKIP:

drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:amdgpu_device_asic_init() {
    ...
	if (amdgpu_ip_version(adev, GC_HWIP, 0) =3D=3D IP_VERSION(9, 4, 3) ||
	    amdgpu_ip_version(adev, GC_HWIP, 0) =3D=3D IP_VERSION(9, 4, 4) ||
	    amdgpu_ip_version(adev, GC_HWIP, 0) =3D=3D IP_VERSION(9, 5, 0) ||
	    amdgpu_ip_version(adev, GC_HWIP, 0) >=3D IP_VERSION(11, 0, 0)) {
		amdgpu_psp_wait_for_bootloader(adev);
		if (optional && !adev->bios)
			return 0;

		ret =3D amdgpu_atomfirmware_asic_init(adev, true);
		return ret;
	}
    ...
}

When PSP SOS is already alive, psp_v13_0_wait_for_bootloader_steady_state()
polls C2PMSG_33 and C2PMSG_35 with udelay(1) for up to 600 seconds per GPU,
stalling resume and causing CPU soft lockups.  On mode2 dGPUs with a VBIOS,
it then calls amdgpu_atomfirmware_asic_init(adev, true) with fb_reset set.

Bypassing amdgpu_device_need_post() also affects other soc15 devices: on
original Raven and 0x15dd Raven2 APUs, soc15_asic_reset() returns 0
without resetting the ASIC, so this posts an already-running GPU.

On CPU-connected Aldebaran and Picasso/Renoir/Green Sardine APUs,
soc15_asic_reset() runs a partial mode2 reset rather than a full reset.
On soc15 SR-IOV VFs where mode1_reset is NULL (such as PSP v13.0 VFs),
soc15_asic_reset() returns 0 and this runs VBIOS post from a guest VF.

Checking amdgpu_device_need_post(adev) and only calling
amdgpu_device_asic_init() after reset methods that clear VBIOS post state
would avoid these regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209040158.1289=
4-1-rosenp@gmail.com?part=3D1
