Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9366606A680
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz8zBtCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A7B9112A49;
	Wed, 16 Dec 2026 15:51:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B704112A55
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:51:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 68034456E1;
 Wed, 16 Dec 2026 15:51:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CF6C1F00936;
 Wed, 16 Dec 2026 15:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436277;
 bh=1vFhmfUp9xC2bvMSgXukyKC+3tc2rxVU4IT+IE94CqA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Uz8zBtCYXIEE66WQC62JKB7d6hqeCrdG5qDOtohgJOvnp29rAPnL9gm08LRfC4Xf5
 uTYrzmUHyBwHu/K3rcwmFJ+vCJNtkslw+i+Q7Q6Ll5n3QSi5NCAEmeP8EfcZ7v1AYs
 51/ovAka31HOfEx/QTuLUDUoRgIvFm3VahJJRF1IvX2w3gUuje2IRfVvpwHMx1FSGR
 WXyaFGyR1An+wqTJCwDZsYYJGR5OZZTdEJje4xSIbVpSXj7yiGzYhPKgPPGChn93PB
 hUskcLGBBZ2jXiJN0UgM8lTFrZs2bx6NvS4TB2SIZMOvqw5kFuZTPFo9BuKtupWRl4
 iYO9FDtLBuICA==
Message-ID: <sashiko-outbox-273364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] drm/amdkfd: allocate the CWSR buffer in
 contiguous CPU visible VRAM
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216152906.417388-3-James.Zhu@amd.com>
References: <20261216152906.417388-1-James.Zhu@amd.com>
 <20261216152906.417388-3-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:51:16 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdkfd: unsynchronized CWSR buffer access in
  kfd_process_restore_cwsr()
- [Medium] drm/amdkfd: spurious ENOSPC pinning fragmented VRAM CWSR BO
  to kernel
- [Medium] drm/amdkfd: kfd_process_flush_cwsr() drops HDP flush under
  reset_domain->sem
--

commit 53742f929e40c7c6dbd198d20bdfee3dc212705d
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: allocate the CWSR buffer in contiguous CPU visible VRAM

This commit adds KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC and
KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS when allocating a VRAM CWSR buffer in
kfd_process_device_init_cwsr_dgpu().

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index 485b24b30526f..fa3dbc093a5a4 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1673,6 +1673,16 @@ static int kfd_process_device_init_cwsr_dgpu(struc=
t kfd_process_device *pdd)
>  	else
>  		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_GTT;
> =20
> +	/*
> +	 * The kernel writes this buffer through a mapping that is linear from
> +	 * its first block. Ask for CPU visible VRAM, or pinning it for the
> +	 * kernel mapping moves it after the GPU mapping was set up, and for a
> +	 * contiguous buffer, the pin makes it contiguous if VRAM is fragmented.
> +	 */
> +	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM)
> +		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC |
> +			 KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS;
> +
>  	/* Allocate CWSR TBA/TMA buffers */
>  	ret =3D kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>  				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);

[Severity: Medium]
Can amdgpu_amdkfd_gpuvm_map_bo_to_kernel() fail with a spurious -ENOSPC when
pinning a fragmented VRAM CWSR BO?

Because the BO is a ttm_bo_type_device BO, initial placement does not set
TTM_PL_FLAG_CONTIGUOUS, so under fragmented visible VRAM
amdgpu_vram_mgr_new() falls back to two non-contiguous 4 KB pages.  When
kfd_process_alloc_gpuvm() then calls amdgpu_amdkfd_gpuvm_map_bo_to_kernel(),
amdgpu_bo_pin() cannot evict the BO itself because the current thread holds
its reservation, so its own 4 KB pages can block coalescing of an 8 KB buddy
pair and fail AMDKFD_IOC_ACQUIRE_VM even though 8 KB would be available once
those pages are released.

Moving a non-contiguous AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS BO to GTT before
pinning, as amdgpu_amdkfd_gpuvm_pin_bo() does since commit d53ce0235205
("drm/amdkfd: Evict BO itself for contiguous allocation"), would avoid this.

[Severity: High]
In the earlier patch in this series, commit "drm/amdkfd: rebuild CWSR
TBA/TMA in VRAM after resume", can kfd_process_restore_cwsr() race with
kfd_process_device_init_cwsr_dgpu() and its teardown path to perform a
use-after-unmap MMIO write or NULL pointer dereference?

kfd_process_restore_cwsr() holds only kfd_processes_mutex while reading
pdd->qpd.cwsr_map.is_iomem and calling kfd_process_device_fill_cwsr(),
whereas every writer and teardown path holds only p->mutex.  Because
kgd2kfd_resume() runs kfd_process_restore_cwsr() on runtime resume while
userspace is unfrozen, it can race with kfd_process_device_init_vm():

CPU0                                  CPU1
----                                  ----
kfd_process_device_init_vm()
  mutex_lock(&p->mutex)
  kfd_process_device_init_cwsr_dgpu()
    /* cwsr_map.is_iomem =3D true */
  ... /* err_get_pasid */
  kfd_process_free_gpuvm_map()
    amdgpu_amdkfd_gpuvm_unmap_bo_from_kernel()
                                      kgd2kfd_resume()
                                        kfd_process_restore_cwsr()
                                          mutex_lock(&kfd_processes_mutex)
                                          if (pdd->qpd.cwsr_map.is_iomem)
                                            kfd_process_device_fill_cwsr()
                                              <-- use-after-unmap MMIO write
    iosys_map_clear(map)

Similarly, iosys_map_set_vaddr_iomem() in
kfd_process_device_init_cwsr_dgpu() sets vaddr_iomem and is_iomem with plain
stores, so a concurrent kfd_process_restore_cwsr() can observe is_iomem
before vaddr_iomem is visible and dereference NULL in iosys_map_memset().
Concurrent kfd_process_set_trap_handler() or
kfd_process_set_trap_debug_flag() updates can also be clobbered or torn by
kfd_process_device_fill_cwsr(), leaving stale TMA fields in VRAM.

[Severity: Medium]
Also from commit "drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume",
can kfd_process_flush_cwsr() drop a required HDP flush when
adev->reset_domain->sem is write-locked?

kfd_process_flush_cwsr() silently returns when
down_read_trylock(&adev->reset_domain->sem) fails, assuming an ongoing GPU
reset will flush HDP afterward.  In amdgpu_device_gpu_recover(), however,
reset_domain->sem stays write-locked across amdgpu_device_gpu_resume() and
amdgpu_device_sched_resume() after amdgpu_amdkfd_post_reset() has resumed
KFD (and when the hardware reset is skipped because the guilty job already
signaled), with no trailing HDP flush before releasing the lock.

If a VRAM CWSR or TMA write lands in that window, it can remain stranded in
the HDP write cache unseen by the GPU, causing compute waves that hit a trap
or context switch to read stale data and hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216152906.4173=
88-1-James.Zhu@amd.com?part=3D2
