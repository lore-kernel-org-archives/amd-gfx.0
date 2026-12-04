Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C31606A681
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByLWS1L8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAA7911306F;
	Fri,  4 Dec 2026 16:01:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1667E11306F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:01:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C2A61406FD;
 Fri,  4 Dec 2026 16:01:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938B61F000C2;
 Fri,  4 Dec 2026 16:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796400085;
 bh=pOIGbyD4XDOctCqjNeAPJyOy38YJh0ruLoVy4ve0RJQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ByLWS1L83ENBFinw5AhVr0jCLAJHif4NAEgQvMMGb2T1SCWZ2N0ehAlFHnFKpzwYQ
 bfb+XYOYB/6s5iYZ/X08E9V2PlrNEbnAeCfAuAkzYjN0RSqNgYcuYibozKsL7CgA9K
 pJzgL77lIa8g4o7yA3bNfptJF6MWRlzrUA8XMdTxKTUBGk2Gn9ovB20TJv5Zf1ovES
 OsWMNNSiBPYE/XykDUR3XLpvWwPt74CQnK2krhvbLg9I3EHoY+RplgUAk7AdiQERka
 eIe7p9CIlsl/jyD2vtuuH2BC+mYWPDquCm9aiUIAcIFrEM9yqo/9BQO9kwNVdTYe4K
 f4jhe0vObV4DA==
Message-ID: <sashiko-outbox-250149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/9] drm/amdgpu: Fix system aperture size for gfx13
To: "Frank Min" <Frank.Min@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261204142408.988734-6-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-6-Frank.Min@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:01:25 +0000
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: fb_start split in gmc_v13_0_vram_gtt_location()
  breaks DMUB
- [Low] drm/amdgpu: missing Fixes trailer for
  gmc_v13_0_vram_gtt_location() bug fix
--

commit 161a9a2ab1dbbfb524cfebbbafa5623789e83c80
Author: Frank Min <Frank.Min@amd.com>

> drm/amdgpu: Fix system aperture size for gfx13
>
> Gfx13 vram layout introduced vram offset, but aperture space should
> not be affected. So fix system aperture size to align with it.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-by: Kevin Wang <kevin.wang@amd.com>

[Severity: Low]
This looks like a bug fix for the GFX13 aperture setup.  Should this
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
Does splitting mc->fb_start from mc->vram_start here break DMUB address
translation during backdoor firmware loading?

dm_dmub_hw_init() pairs adev->gmc.fb_start with
adev->vm_manager.vram_base_offset:

drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c:dm_dmub_hw_init() {
	...
	hw_params.soc_fb_info.fb_base =3D adev->gmc.fb_start;
	hw_params.soc_fb_info.fb_offset =3D adev->vm_manager.vram_base_offset;
	...
}

On bare-metal GFX13 with a non-zero HDP VRAM offset, mc->fb_start is now
the unshifted FB location while adev->vm_manager.vram_base_offset stays
shifted by (mc->vram_start - mc->fb_start).  When
adev->firmware.load_type is not AMDGPU_FW_LOAD_PSP,
dmub_dcn60_backdoor_load() translates CW0 and CW1 VRAM addresses via
dmub_dcn60_translate_addr() (addr_in - fb_base + fb_offset), which
double-counts that offset.

This shifts DMCUB_REGION3_CW0_OFFSET and DMCUB_REGION3_CW1_OFFSET outside
the DMUB VRAM BO, causing backdoor boot to fail or stack DMA writes to
corrupt VRAM.  Should dm_dmub_hw_init() pair adev->gmc.vram_start with
adev->vm_manager.vram_base_offset instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204142408.9887=
34-1-Frank.Min@amd.com?part=3D6
