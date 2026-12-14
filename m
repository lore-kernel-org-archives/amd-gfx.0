Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D728606A33A
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jkug5pMA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFC3A10F926;
	Mon, 14 Dec 2026 17:55:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AE4510F926
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:55:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 01BD6436D2;
 Mon, 14 Dec 2026 17:55:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59D41F01565;
 Mon, 14 Dec 2026 17:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797270935;
 bh=TI7cK0Vf5GwERoLw11eynng0FPYfHSPlFtq382dCQWU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Jkug5pMAMMI9pVhZHbFhuY4yYYxDvQOq/lNqTYVgXLaNC+5SP+I0qP9fr/wm4TP1L
 vR24bN8UU7CNYYb2G4gJNgCxCuJLXnrMspoQ15OBKC4/ZllcVyhWr0Q6WsC7WBECVL
 HB5jEGMdJjOWot4CbVcXe7SnmuJeQ2ekPAuwTOtOsV3+Ps+vFQHuwJ9boiuhlXfUWm
 GOx85k0UuoBbavFofVose37IzRp89+xiEOeI9+VOQrpye9io4J/7Etgwjjtr9VmC7n
 rZ46pUA99nDyQhEZ2f7kyBQmAvYs61HIdIYdg2099r702IMGdnT8C6QzrlMdiAj0sH
 86Vj2dKqh71qQ==
Message-ID: <sashiko-outbox-269211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] drm/amdkfd: fall back to system memory if the
 CWSR buffer is fragmented
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214170515.383611-4-James.Zhu@amd.com>
References: <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261214170515.383611-1-James.Zhu@amd.com>
 <20261214170515.383611-4-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:55:35 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] drm/amdkfd: ignored teardown errors in CWSR fallback cause
  leak and UAF
- [Medium] drm/amdkfd: CWSR fallback and error path retain runtime PM
  reference
- [Low] drm/amdkfd: map-before-pin in kfd_process_alloc_gpuvm() forces
  CWSR retry
- [Low] drm/amdkfd: plain void pointer passed to
  iosys_map_set_vaddr_iomem()
--

commit 8ffc99dfe435f8e1cceae301ed193622a52c2635
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: fall back to system memory if the CWSR buffer is fragmented

After allocating and mapping the CWSR TBA/TMA buffer in VRAM, check
whether the pinned resource is contiguous and, if not, free it and
reallocate the buffer in GTT.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index 81263c9d2e72a..a62e622f872da 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1697,6 +1697,31 @@ static int kfd_process_device_init_cwsr_dgpu(struc=
t kfd_process_device *pdd)
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * The kernel maps a VRAM buffer linearly from its first block, so it
> +	 * must be one contiguous block. When VRAM is too fragmented the buffer
> +	 * is split into separate pages, and the mapping would cover other VRAM.
> +	 * The buffer is pinned now and cannot move, so check here and use
> +	 * system memory instead. Do not ask for a contiguous buffer instead:
> +	 * when none is free the pin would move it after its GPU mapping was
> +	 * set up.
> +	 */
> +	if ((flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) &&
> +	    !(mem->bo->tbo.resource->placement & TTM_PL_FLAG_CONTIGUOUS)) {

[Severity: Low]
Could kfd_process_alloc_gpuvm() pin and kmap the BO before mapping it to
the GPU instead of checking contiguity after the fact?

amdgpu_amdkfd_gpuvm_map_bo_to_kernel() only needs mem->bo and
mem->process_info from amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(), and it
pins the BO before calling amdgpu_bo_kmap().  Moving it ahead of
amdgpu_amdkfd_gpuvm_map_memory_to_gpu() would let this path pass
KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS directly and fall back to GTT if
pinning fails.

With the current check-and-retry approach, amdgpu_ttm_io_mem_reserve()
leaves mem->bus.addr NULL when TTM_PL_FLAG_CONTIGUOUS is unset, so
ttm_bo_ioremap() still transiently calls ioremap_wc() over the fragmented
8 KB range covering an unrelated VRAM page before tearing down and
reusing qpd->cwsr_base.

> +		struct iosys_map map;
> +
> +		iosys_map_set_vaddr_iomem(&map, kaddr);

[Severity: Low]
Does passing plain void *kaddr to iosys_map_set_vaddr_iomem() introduce a
sparse __iomem address-space mismatch warning?

kfd_process_free_gpuvm() in this file takes void **kptr directly and
performs the same unmap and free sequence without needing a temporary
struct iosys_map.

> +		kfd_process_free_gpuvm_map(mem, pdd, &map);

[Severity: Critical]
Can ignoring errors in kfd_process_free_gpuvm_map() leave a stale
attachment on process_info->kfd_bo_list and cause a use-after-free on
struct amdgpu_vm?

Both amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu() and
amdgpu_amdkfd_gpuvm_free_memory_of_gpu() call reserve_bo_and_cond_vms()
with DRM_EXEC_INTERRUPTIBLE_WAIT, so a pending signal under VM lock
contention can fail either call.

If unmap fails, amdgpu_amdkfd_gpuvm_free_memory_of_gpu() returns -EBUSY
and leaves mem mapped at qpd->cwsr_base on process_info->kfd_bo_list.
The GTT retry at qpd->cwsr_base then fails with -EINVAL,
kfd_process_device_init_vm() unwinds, and closing drm_fd frees
struct amdgpu_fpriv (containing the VM) in amdgpu_driver_postclose_kms().
On a multi-VM process, a later amdgpu_amdkfd_gpuvm_restore_process_bos()
walks kfd_bo_list and calls update_gpuvm_pte() -> amdgpu_vm_bo_update()
on the freed amdgpu_vm; on a single-VM process,
amdgpu_amdkfd_gpuvm_destroy_cb() hits
WARN_ON(!list_empty(&process_info->kfd_bo_list)).

If unmap succeeds but amdgpu_amdkfd_gpuvm_free_memory_of_gpu() fails, the
GTT retry succeeds and overwrites mem, leaking the old VRAM kgd_mem,
amdgpu_bo, VRAM reservation, and GEM handle.

> +
> +		flags &=3D ~KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
> +		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_GTT;
> +		ret =3D kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
> +					      KFD_CWSR_TBA_TMA_SIZE, flags,
> +					      &mem, &kaddr);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does falling back to GTT (or returning an allocation error here) retain
the runtime PM reference acquired earlier for VRAM CWSR?

kfd_process_device_runtime_get(pdd) sets pdd->runtime_inuse before the
VRAM allocation, and it is only released in kfd_process_destroy_pdds() on
process exit.  When the buffer moves to GTT or allocation fails, the GPU
is kept out of runtime suspend for the rest of the process lifetime even
though no VRAM CWSR buffer exists.  Taking the runtime PM reference only
after confirming the buffer stays in VRAM would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214170515.3836=
11-1-James.Zhu@amd.com?part=3D3
