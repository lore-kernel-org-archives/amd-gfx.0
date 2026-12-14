Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC23F606A332
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+8Qt0w6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 964B910EC47;
	Mon, 14 Dec 2026 19:05:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA91710EC47
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:05:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8BF5F40C1F;
 Mon, 14 Dec 2026 19:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAB51F01564;
 Mon, 14 Dec 2026 19:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797275143;
 bh=LoVYVw9jNyX/S0r48CBMwpR7n7LhIAOoNOgJDGrg/HY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=E+8Qt0w6+rD5sdbPvH1a5/HghXuAmZh5XF7vMoBzUxcHSCFP7HoKnNgTUGXlgED5p
 su3hHA7a3mHSjzQ18gZQ7W8VhhO1hotoSOF6314YtZW2TcTGJaztFdw8W1LXWWdcTs
 rAYPgaM5vvSLlrbiGMftlXyipEb7JI3WM1Yp3M37Q0WeZOQ0jr2kBPFzn/n/d/ru92
 W5eIL3LBdH/yAlH96yYQwMKinlIihtPrADz/pZNDGpS4CjIWuUi5fwYvAgnoEcb/na
 ZhRCPk5V4TQAw640xHzcqc1zltknSeyl9G4fnl53SuILJ72DgaEyQ4pOatz5f9tQ2r
 xsEjWYsAs7YHg==
Message-ID: <sashiko-outbox-269323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] drm/amdkfd: ask for a contiguous CWSR buffer in
 VRAM
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214185027.390012-4-James.Zhu@amd.com>
References: <20261214185027.390012-1-James.Zhu@amd.com>
 <20261214185027.390012-4-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:05:43 +0000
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
- [Critical] drm/amdkfd: ignored unwind errors in
  kfd_process_alloc_gpuvm() cause UAF
- [Medium] drm/amdkfd: CWSR GTT fallback misses -EINTR from
  interruptible drm_exec
- [Medium] drm/amdkfd: retain runtime PM ref on CWSR GTT fallback or
  alloc failure
- [Medium] drm/amdkfd: contiguous CWSR pin triggers uninterruptible VRAM
  eviction storm
--

commit 96242d3fbd23ae97365f73f705d7cf11bf49f55e
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: ask for a contiguous CWSR buffer in VRAM

This patch adds KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS when allocating the
CWSR TBA/TMA buffer in VRAM and falls back to a GTT allocation if the
VRAM allocation fails with an error other than -ERESTARTSYS.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index 81263c9d2e72a..886aa84a642d9 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1689,11 +1689,29 @@ static int kfd_process_device_init_cwsr_dgpu(stru=
ct kfd_process_device *pdd)
>  		 * mapping was set up.
>  		 */
>  		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
> +
> +		/*
> +		 * The kernel maps a VRAM buffer linearly from its first block,
> +		 * so it must be one contiguous block. The pin for the kernel
> +		 * mapping makes it contiguous if VRAM was too fragmented.
> +		 */
> +		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
>  	}

[Severity: Medium]
Can setting KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS trigger an uninterruptible
VRAM eviction storm before falling back to GTT?

Because amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu() creates a
ttm_bo_type_device BO, fragmented VRAM still yields non-contiguous pages
that kfd_process_alloc_gpuvm() maps and syncs before calling
amdgpu_amdkfd_gpuvm_map_bo_to_kernel() -> amdgpu_bo_pin().

amdgpu_bo_pin() runs an uninterruptible ttm_bo_validate() with
TTM_PL_FLAG_CONTIGUOUS while holding mem->process_info->lock and p->mutex,
and TTM_PL_FLAG_CONTIGUOUS bypasses the same-process eviction guard in
amdgpu_ttm_bo_eviction_valuable().

Under fragmentation, ttm_bo_evict_cb() walks the VRAM LRU and evicts active
KFD BOs (preempting compute queues) until an 8 KB contiguous hole opens or
all evictable VRAM is drained, potentially still failing with -ENOMEM and
falling back to GTT anyway.

>
>  	/* Allocate CWSR TBA/TMA buffers */
>  	ret =3D kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>  				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);
> +	if (ret && ret !=3D -ERESTARTSYS &&
> +	    (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)) {

[Severity: Medium]
Should this check also exclude -EINTR?

reserve_bo_and_vm() and kfd_mem_attach() use DRM_EXEC_INTERRUPTIBLE_WAIT,
which returns -EINTR directly from ww_mutex_lock_interruptible() when a
signal arrives under VM or BO lock contention.

With only -ERESTARTSYS filtered out, -EINTR falls back to GTT instead of
aborting, and the interruptible reserve_bo_and_cond_vms() cleanup in
amdgpu_amdkfd_gpuvm_free_memory_of_gpu() can also fail with -EINTR and leak
the VRAM BO before the retry.

> +		/* VRAM cannot give a contiguous buffer, use system memory */
> +		flags &=3D ~(KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
> +			   KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
> +			   KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS);
> +		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_GTT;
> +		ret =3D kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
> +					      KFD_CWSR_TBA_TMA_SIZE, flags,
> +					      &mem, &kaddr);
> +	}

[Severity: Critical]
Can retrying at qpd->cwsr_base leave a leaked VRAM kgd_mem on kfd_bo_list
and cause a use-after-free of struct amdgpu_vm?

When amdgpu_bo_pin() fails with -ENOMEM under fragmented VRAM,
kfd_process_alloc_gpuvm() ignores errors from both unwind calls:

drivers/gpu/drm/amd/amdkfd/kfd_process.c:kfd_process_alloc_gpuvm() {
	...
sync_memory_failed:
	amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(kdev->adev, *mem, pdd->drm_priv);

err_map_mem:
	amdgpu_amdkfd_gpuvm_free_memory_of_gpu(kdev->adev, *mem, pdd->drm_priv,
					       NULL);
	...
}

Because TTM_PL_FLAG_CONTIGUOUS allows amdgpu_bo_pin() to evict the
process's own VM PD/PT BOs before failing,
amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu() can fail in
vm_validate_pt_pd_bos() (or with -EINTR in reserve_bo_and_cond_vms()).

mem->mapped_to_gpu_memory then stays non-zero, so
amdgpu_amdkfd_gpuvm_free_memory_of_gpu() returns -EBUSY without detaching
the BO or unlinking it from process_info->kfd_bo_list.  The GTT retry at
qpd->cwsr_base collides in amdgpu_vm_bo_map() and fails with -EINVAL.

On a multi-VM process, closing the failed drm_fd frees struct amdgpu_vm in
amdgpu_vm_fini() while the leaked kgd_mem remains on kfd_bo_list; a later
amdgpu_amdkfd_gpuvm_restore_process_bos() walks kfd_bo_list and
dereferences the freed amdgpu_vm via attachment->bo_va->base.vm.

>  	if (ret)
>  		return ret;

[Severity: Medium]
Does falling back to GTT or returning an error here leak the runtime PM
reference acquired earlier by kfd_process_device_runtime_get(pdd)?

pdd->runtime_inuse is only cleared in kfd_process_destroy_pdds(), so the
GPU stays out of runtime suspend for the lifetime of the process even when
the CWSR buffer ends up in GTT or allocation fails.

Since profiler ioctls can set pdd->runtime_inuse beforehand, acquiring the
reference only after the VRAM allocation succeeds (or releasing it only if
acquired here) would avoid leaking it without breaking existing holders.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214185027.3900=
12-1-James.Zhu@amd.com?part=3D3
