Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CF2606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzeGKFWq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F68B10E371;
	Tue,  8 Dec 2026 16:49:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8426610FD14
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:49:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 530A642495;
 Tue,  8 Dec 2026 16:49:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249EF1F00A04;
 Tue,  8 Dec 2026 16:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796748554;
 bh=NcoHhVgMgfggDte8xOJOwIgRdSOaE2S3qpSnaCJmOM0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bzeGKFWqtTyJuP3yj5MH+Uzm4EC8/kPfTLQOL6SAYGF0jQmE/pQCdLin43wcqGT5d
 nr4VDNl3a2AswAN2QkWZogshqZDD5J4l+4IjAjhMF9pV8cf9CHmcMQF7aR44W32jUL
 vKD8Fvfmh4immZPNDO+O65qSPRH7Wh9Hd4Aq7zP1xZMfiaqH0uxYIs+HDPGd9pi5PG
 T2Ki4Ap6RNrgUavDAJTM1zZu9ME6Ey6dJ8R/jxgx72rHfGUTtO5yW28zSKzwQQ5mCT
 NX2058njSsaGHoSrGbJpzooipxjclkI9gzBZT1ON2+IGA1icEjzXNR+mORky8UCKXw
 jxclEqTnYL3bA==
Message-ID: <sashiko-outbox-257098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/amdgpu: Fix system aperture size for gfx13
To: "Frank Min" <Frank.Min@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208162921.1228495-2-Frank.Min@amd.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
 <20261208162921.1228495-2-Frank.Min@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:49:13 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: fb_start change double-counts VRAM offset in
  dm_dmub_hw_init()
- [Medium] drm/amdgpu: gmc_v13_0_vram_gtt_location() breaks DMUB FB
  offset translation
- [Low] drm/amdgpu: missing Fixes trailer for gfx13 aperture fix
--

commit 122dbb328a81c4fb662bcd4bde6b39baa8f5f95c
Author: Frank Min <Frank.Min@amd.com>

> drm/amdgpu: Fix system aperture size for gfx13
>
> Gfx13 vram layout introduced vram offset, but aperture space should
> not be affected. So fix system aperture size to align with it.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-by: Kevin Wang <kevin.wang@amd.com>

[Severity: Low]
This looks like a bug fix for the GFX13 GMC initialization.  Should this
include:

  Fixes: 41a7a8f5012e ("drm/amdgpu: Add gmc v13_0 support")

> diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gmc_v13_0.c
> index 49fee18eb5253..b548b748d670e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
> @@ -618,10 +618,14 @@ static int gmc_v13_0_late_init(struct amdgpu_ip_blo=
ck *ip_block)
>  	return amdgpu_irq_get(adev, &adev->gmc.vm_fault, 0);
>  }
> =20
> -static void gmc_v13_0_vram_gtt_location(struct amdgpu_device *adev, stru=
ct amdgpu_gmc *mc, u64 base, u64 offset)
> +static void gmc_v13_0_vram_gtt_location(struct amdgpu_device *adev,
> +					struct amdgpu_gmc *mc, u64 base)
>  {
>  	amdgpu_gmc_set_agp_default(adev, mc);
>  	amdgpu_gmc_vram_location(adev, mc, base);
> +
> +	if (!amdgpu_sriov_vf(adev))
> +		mc->fb_start =3D adev->mmhub.funcs->get_fb_location(adev);
>  	amdgpu_gmc_gart_location(adev, mc, AMDGPU_GART_PLACEMENT_LOW);
>  	if (!amdgpu_sriov_vf(adev) && (amdgpu_agp =3D=3D 1))
>  		amdgpu_gmc_agp_location(adev, mc);
> @@ -630,7 +634,9 @@ static void gmc_v13_0_vram_gtt_location(struct amdgpu=
_device *adev, struct amdgp
>  	if (amdgpu_sriov_vf(adev))
>  		adev->vm_manager.vram_base_offset =3D 0;
>  	else
> -		adev->vm_manager.vram_base_offset =3D adev->mmhub.funcs->get_mc_fb_off=
set(adev) + offset;
> +		adev->vm_manager.vram_base_offset =3D
> +			adev->mmhub.funcs->get_mc_fb_offset(adev) +
> +			mc->vram_start - mc->fb_start;
>  }

[Severity: Medium]
Does resetting mc->fb_start while keeping mc->vram_start - mc->fb_start in
adev->vm_manager.vram_base_offset double-count the VRAM offset in DMUB
address translation?

In dm_dmub_hw_init(), DM passes adev->gmc.fb_start as soc_fb_info.fb_base
and adev->vm_manager.vram_base_offset as soc_fb_info.fb_offset:

drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c:dm_dmub_hw_init() {
    ...
	hw_params.soc_fb_info.fb_base =3D adev->gmc.fb_start;
	hw_params.soc_fb_info.fb_offset =3D adev->vm_manager.vram_base_offset;
    ...
}

When firmware backdoor loading runs (for example with
amdgpu.fw_load_type=3D0), dmub_dcn60_backdoor_load() uses soc_fb_info via
dmub_dcn60_get_fb_base_offset() and dmub_dcn60_translate_addr() computes
addr_in - fb_base + fb_offset.

Because addr_in is based on mc->vram_start, subtracting the unshifted
mc->fb_start and adding the shifted vram_base_offset adds
mc->vram_start - mc->fb_start twice, programming CW0 and CW1 past the DMUB
BO and breaking DMUB boot.

mmhub_read_system_context() in
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c pairs adev->gmc.fb_start
with adev->vm_manager.vram_base_offset in the same way, which would
misprogram DCN_VM_FB_LOCATION_BASE and DCN_VM_FB_OFFSET on a GFX13 APU.

Should both display callers pair adev->gmc.vram_start with
adev->vm_manager.vram_base_offset, or pair adev->gmc.fb_start with the
unshifted hardware MC_VM_FB_OFFSET?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208162921.1228=
495-1-Frank.Min@amd.com?part=3D2
