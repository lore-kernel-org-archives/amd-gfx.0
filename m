Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DE7606A696
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 20:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNfI/qS3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8FE110E622;
	Mon,  7 Dec 2026 20:30:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E584610E622
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 20:30:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E99E461F60;
 Mon,  7 Dec 2026 20:30:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9631F00A04;
 Mon,  7 Dec 2026 20:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796675403;
 bh=v68FaKRwhjbOqmcHgZOZCVd5pueOu9rJM0xu3Splywc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LNfI/qS3PFIsJEbcqMrD37TkJ5Sa6uf7PyTv/wmHUA82tA8vZLKO+zfDWHTGbEim4
 6sAsYOVeGUJEEsi6ZBljzYJ2N8Z5sQo3Z2PCrcyzDb3qmWa1u4JzKv8vyVne7FIbTv
 DpPRCqKVBcEoEL/CMjZhitd/XIkv0MSIqDCE6G0Tu5UEOGzYWSmgo4Pb65fPYqmR69
 26JYZoB9ruDMNvqkhSAzuHgEBg3Bvs9m3n8UNL/4/7P9LlgY0NdvbUvimf21mWjtyJ
 ebuuhIXwXdbQV6MBtOE2shuCyhjRbbnSPx46uhsVO/UbpP5gJkqrBy5T1mcbuLE9R9
 z7NU3ya7aflCQ==
Message-ID: <sashiko-outbox-255021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] Revert "drm/amdkfd: move TBA/TMA back to system
 memory"
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207181319.4089368-5-James.Zhu@amd.com>
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261207181319.4089368-5-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:30:03 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdkfd: non-contiguous VRAM CWSR BO ioremapped linearly
- [Medium] drm/amdkfd: kfd_process_device_init_cwsr_dgpu() pins
  small-BAR visible VRAM
- [Low] drm/amdkfd: revert commit message cites non-ancestor SHA
  e5e12a10e817
--

commit 4988124b2902291e536a556bff65c36d57229b55
Author: James Zhu <James.Zhu@amd.com>

Revert "drm/amdkfd: move TBA/TMA back to system memory"

This commit moves the CWSR TBA/TMA buffer back to VRAM for all GFX 9.4.2
and newer devices that do not set apu_prefer_gtt.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116

> This reverts commit e5e12a10e817.

[Severity: Low]
Should this reference ec2bd41d3c1f ("drm/amdkfd: move TBA/TMA back to
system memory") instead?  The cited commit is not an ancestor of this
branch or mainline (the mainline cherry-pick is c62502667469 ("drm/amdkfd:
move TBA/TMA back to system memory")).

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index 28890746164c9..a5bf9d3d3b1b0 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1663,12 +1663,7 @@ static int kfd_process_device_init_cwsr_dgpu(struc=
t kfd_process_device *pdd)
>  	if (!dev->kfd->cwsr_enabled || !iosys_map_is_null(&qpd->cwsr_map) || !q=
pd->cwsr_base)
>  		return 0;
> =20
> -	if ((KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 4, 2) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 4, 3) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 4, 4) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(9, 5, 0) ||
> -	     KFD_GC_VERSION(dev) =3D=3D IP_VERSION(12, 1, 0)) &&
> -	    !dev->adev->apu_prefer_gtt)
> +	if (KFD_GC_VERSION(dev) >=3D IP_VERSION(9, 4, 2) && !dev->adev->apu_pre=
fer_gtt)
>  		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
>  	else
>  		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_GTT;

[Severity: High]
Can this corrupt an unrelated VRAM page when CPU-visible VRAM is
fragmented?

kfd_process_device_init_cwsr_dgpu() allocates the 8 KiB CWSR buffer with
KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC without KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS.
When no 8 KiB block is free, amdgpu_vram_mgr_new() splits it into two
4 KiB blocks and sets vres->base.start to the page before the higher one.

Without TTM_PL_FLAG_CONTIGUOUS, amdgpu_amdkfd_gpuvm_map_bo_to_kernel() ->
amdgpu_bo_kmap() -> ttm_bo_ioremap() linearly maps 8 KiB from mem->start.
kfd_process_device_fill_cwsr() then overwrites that unrelated VRAM page
and leaves one CWSR page uninitialized, hanging the GPU on CWSR trap.

Just adding KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS still allows a
discontiguous fallback at creation for ttm_bo_type_device BOs, so
contiguity should be enforced before GPU mapping and kmap.

[Severity: Medium]
Does widening VRAM placement without a kfd_dev_is_large_bar(dev) check let
an unprivileged user exhaust CPU-visible VRAM on small-BAR dGPUs?

With commit "drm/amdkfd: allocate the CWSR buffer in CPU visible VRAM",
kfd_process_alloc_gpuvm() permanently pins each context's CWSR BO in
visible VRAM.  Unlike kfd_ioctl_alloc_memory_of_gpu(), this bypasses the
small-BAR check, and amdgpu_bo_pin() enforces no visible-VRAM pin limit.

A local user can create thousands of contexts via AMDKFD_IOC_CREATE_PROCESS
and AMDKFD_IOC_ACQUIRE_VM to exhaust or fragment a 256 MiB BAR, causing
dm_plane_helper_prepare_fb() to fail with -ENOMEM.  Requiring
kfd_dev_is_large_bar(dev) before placing CWSR in VRAM would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207181319.4089=
368-1-James.Zhu@amd.com?part=3D4
