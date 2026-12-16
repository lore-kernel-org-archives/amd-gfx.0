Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46E4606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1DM+OJd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DB8F112A59;
	Wed, 16 Dec 2026 15:53:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B30DE112A5A
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3765E62B55;
 Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CECD91F00936;
 Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436383;
 bh=77Llmym5YUvupwlhMbQX39C5fB2Awbm6D5Wsoimci4g=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=T1DM+OJdkzIruu58Nq+/4uaibHRFlCyb5nx9TUKbc6S+tuRfbg1sz+mglXSDtXV/Y
 +RPlwXlr3n0KeyPKHSflYdus8gzu1HgdQHm0uWS+UqekdzUcJILWrqpUPbWZUGBaDg
 UKdGsVc4wWSt9azNX6WbySHTmZZCZf+Qw+Qv9XMBeib8mkSnOmOGKVBpq+7d1+1oFE
 Ziehrc+ajkE2+tL0AmNUjQ4Bwne4iaMRoFvGbX7KX9oempbDIqLUjuSuFCuAsW2bqc
 yzZdQkjocJ1WgEKfm+BKd02GrQju5CKWN+gx8l2Rxi/X2Uje1J2myw4ycI2mF69rOt
 8smNJUpNX0jPg==
Message-ID: <sashiko-outbox-273374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] Revert "drm/amdkfd: move TBA/TMA back to system
 memory"
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216152906.417388-4-James.Zhu@amd.com>
References: <20261216152906.417388-1-James.Zhu@amd.com>
 <20261216152906.417388-4-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:53:03 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdkfd: unsynchronized CWSR/TMA access in
  kfd_process_restore_cwsr()
- [High] drm/amdkfd: VRAM BAR and HDP MMIO access without runtime PM
  reference
- [High] drm/amdkfd: lock inversion via kfd_process_restore_cwsr() on
  runtime resume
- [Medium] drm/amdkfd: kfd_process_device_init_cwsr_dgpu() pins
  small-BAR visible VRAM
--

commit 104915a4170b252a5a9ffe484bced706b43eea7c
Author: James Zhu <James.Zhu@amd.com>

Revert "drm/amdkfd: move TBA/TMA back to system memory"

This commit reverts c62502667469 ("drm/amdkfd: move TBA/TMA back to system
memory") so that CWSR TBA/TMA buffers are allocated in VRAM again on GFX
9.4.2 and newer GPUs unless apu_prefer_gtt is set.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index fa3dbc093a5a4..967b23683998b 100644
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
Can kfd_process_restore_cwsr() write through an unmapped or freed
qpd->cwsr_map when runtime resume races with CWSR teardown on GFX 10/11/12
dGPUs?

kfd_process_restore_cwsr() holds only kfd_processes_mutex and tests
pdd->qpd.cwsr_map.is_iomem without checking !iosys_map_is_null(), while all
CWSR and TMA mutators hold only p->mutex.  Because kgd2kfd_resume() calls
kfd_process_restore_cwsr() during runtime resume while userspace is unfroze=
n,
AMDKFD_IOC_ACQUIRE_VM hitting err_get_pasid (when PASID exhaustion in
amdgpu_driver_open_kms() leaves avm->pasid =3D=3D 0) can race with it:

CPU0                                  CPU1
kfd_process_device_init_vm()
  mutex_lock(&p->mutex)
  kfd_process_device_init_cwsr_dgpu()
    iosys_map_set_vaddr_iomem(...)
  err_get_pasid:
  kfd_process_free_gpuvm_map()
    ..._unmap_bo_from_kernel(mem)
                                      kgd2kfd_resume()
                                        kfd_process_restore_cwsr()
                                          lock(&kfd_processes_mutex)
                                          if (cwsr_map.is_iomem)
                                            kfd_process_device_fill_cwsr()
                                              <-- use-after-unmap write
    iosys_map_clear(&qpd->cwsr_map)

This can perform an 8 KiB MMIO write through an unmapped kernel BAR mapping,
a NULL vaddr_iomem, or freed VRAM.

In addition, torn stores in iosys_map_set_vaddr_iomem() during
kfd_process_device_init_cwsr_dgpu() can expose is_iomem =3D=3D true with a =
NULL
vaddr_iomem and crash in iosys_map_memset().  Concurrent updates from
kfd_process_set_trap_debug_flag() (including debugger exit via mmput_async()
on system_wq during system resume) or kfd_process_set_trap_handler() can al=
so
be overwritten with stale TMA values by kfd_process_restore_cwsr().

Since kfd_bind_process_to_device() calls pm_runtime_get_sync() under
p->mutex, kfd_process_restore_cwsr() cannot acquire p->mutex without
deadlocking; a dedicated leaf lock nested inside both p->mutex and
kfd_processes_mutex would serialize CWSR and TMA access safely.

[Severity: High]
Can kfd_process_device_init_cwsr_dgpu() and kfd_process_set_trap_debug_flag=
()
now access PCIe VRAM BAR and HDP MMIO registers while a dGPU is
runtime-suspended?

Placing CWSR buffers in VRAM on GFX 10/11/12 dGPUs enables 8 KiB of VRAM BAR
writes in kfd_process_device_fill_cwsr() and HDP MMIO register writes in
kfd_process_flush_cwsr().  amdgpu_driver_open_kms() drops its runtime PM
reference before returning, and neither kfd_ioctl_acquire_vm() (nor
criu_restore_devices(), which calls kfd_process_device_init_vm() before
kfd_bind_process_to_device()) nor kfd_dbg_trap_activate() takes a runtime PM
reference when pdd->runtime_inuse is false.

Issuing BAR and HDP MMIO accesses to a suspended dGPU can trigger PCIe AER
errors or silently drop writes, leaving the CWSR trap handler uninitialized.

[Severity: High]
Does re-enabling VRAM CWSR on runtime-PM-capable dGPUs expose an ABBA
deadlock on kfd_processes_mutex?

In commit "drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume",
kgd2kfd_resume() calls kfd_process_restore_cwsr() whenever adev->in_suspend
is true, which includes runtime resume invoked synchronously from
pm_runtime_get_sync():

CPU0                                  CPU1
----                                  ----
lock(&process_info->lock)
                                      lock(&kfd_processes_mutex)
lock(&kfd_processes_mutex)
                                      lock(&process_info->lock)

 *** DEADLOCK ***

CPU0: svm_range_set_attr() -> svm_range_map_to_gpus() ->
      kfd_bind_process_to_device() -> pm_runtime_get_sync() ->
      kgd2kfd_resume() -> kfd_process_restore_cwsr()
CPU1: kgd2kfd_resume_process() -> kfd_resume_all_processes() ->
      amdgpu_amdkfd_gpuvm_restore_process_bos()

CPU0 also holds mm->mmap_lock and VM PD dma_resv locks across
kfd_bind_process_to_device(), while kgd2kfd_resume_process() (for example
during an SDMA reset) acquires VM PD dma_resv under kfd_processes_mutex and
kfd_create_process() acquires mm->mmap_lock under kfd_processes_mutex via
mmu_notifier_get().

[Severity: Medium]
Should VRAM CWSR allocation be gated on kfd_dev_is_large_bar(dev) to avoid
pinning small-BAR visible VRAM?

Widening the check to all GFX 9.4.2+ dGPUs includes small-BAR consumer and
workstation GPUs.  Together with commit "drm/amdkfd: allocate the CWSR buff=
er
in contiguous CPU visible VRAM", kfd_process_device_init_cwsr_dgpu()
permanently pins a contiguous CPU-visible VRAM buffer per KFD process with =
no
GTT fallback, bypassing the small-BAR restriction in
kfd_ioctl_alloc_memory_of_gpu().

An unprivileged user can create secondary KFD contexts with
AMDKFD_IOC_CREATE_PROCESS and AMDKFD_IOC_ACQUIRE_VM to exhaust or fragment
the visible BAR (which neither __get_available_memory() nor amdgpu_bo_pin()
caps), causing KMS cursor and framebuffer pinning in
dm_plane_helper_prepare_fb() and subsequent AMDKFD_IOC_ACQUIRE_VM calls to
fail with -ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216152906.4173=
88-1-James.Zhu@amd.com?part=3D3
