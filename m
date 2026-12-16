Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAC0606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdWTVezv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3F69112A67;
	Wed, 16 Dec 2026 15:53:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B05FF112A47
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:52:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 93E5A6259F;
 Wed, 16 Dec 2026 15:52:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38EC11F00936;
 Wed, 16 Dec 2026 15:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436325;
 bh=NHXoFicWain9FX7ZciQzee6ojj0YTKo+z9JjUll2LXU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SdWTVezvAjjTJqs1/6CerYhnbYnnqx9vNqP0gCGNVxIVhto3HB//WFU1GLAZVo01D
 kwJZ7V/1cFVgohPJFeUDr8/vrlkNLWe8Ismr9G8eP5JdzP6ktv3PS8IsPdY865OpZP
 lJlpw/tgPdPHQMnd/CdxKlsCohz4K0nFDLc2/vMrivpalFTsTJy/eogAdiMNObVrgY
 x2MLwnNeJz5Pw8BSRY1BRc1vJBnaxi951RXMYp7A442ML3/w/bT6ODsr7dEVuxZm8E
 12ZTtVjFsUZw0Y0cQ6R13QnBla8lp51TGzVjE1s/QS3XO4CbRHW9OpupU6urP/HUIg
 ijgBKZQGdWUbg==
Message-ID: <sashiko-outbox-273369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 resume
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216152906.417388-2-James.Zhu@amd.com>
References: <20261216152906.417388-1-James.Zhu@amd.com>
 <20261216152906.417388-2-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:52:04 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdkfd: AB-BA deadlock from kfd_processes_mutex on runtime
  resume
- [High] drm/amdkfd: use-after-unmap and NULL deref in
  kfd_process_restore_cwsr()
- [High] drm/amdkfd: VRAM CWSR writes and HDP flush without runtime PM
  ref
- [Medium] drm/amdkfd: data race in kfd_process_restore_cwsr() clobbers
  TMA/CWSR
- [Medium] drm/amdkfd: kfd_process_flush_cwsr() skips HDP flush under
  reset_domain->sem
--

commit 8a9f187d2775f05f7f28544d113eacbec9971a11
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume

This commit saves the first-level TMA fields and rebuilds pinned VRAM CWSR
buffers in kgd2kfd_resume() on system and runtime resume, and flushes HDP
after CPU writes to VRAM-resident CWSR buffers.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/am=
d/amdkfd/kfd_device.c
> index 2200f5c7c38d6..282b2ae0afb4b 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
> @@ -1134,6 +1134,15 @@ int kgd2kfd_resume(struct kfd_dev *kfd, bool resum=
e_proc)
>  	if (!kfd->init_complete)
>  		return 0;
> =20
> +	/*
> +	 * A CWSR buffer pinned in VRAM is not saved across suspend, so rewrite
> +	 * it before any queue can be mapped. This runs on system and runtime
> +	 * resume, and in the unwind of a failed suspend, where it is merely
> +	 * redundant.
> +	 */
> +	if (kfd->adev->in_suspend)
> +		kfd_process_restore_cwsr(kfd);
> +

[Severity: High]
Can calling kfd_process_restore_cwsr() on runtime resume cause an ABBA
deadlock on kfd_processes_mutex?

Before this patch, amdgpu_device_resume() passed resume_proc =3D false on
runtime resume (adev->in_runpm), so kgd2kfd_resume() never acquired
kfd_processes_mutex.  Because adev->in_suspend is still true during
runtime resume, pm_runtime_get_sync() now takes kfd_processes_mutex while
callers such as svm_range_set_attr() hold process_info->lock and VM/BO
dma_resv locks:

CPU0                              CPU1
----                              ----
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

This also inverts kfd_processes_mutex against mm->mmap_lock, because
kfd_create_process() holds kfd_processes_mutex across mmu_notifier_get()
(mmap_write_lock), whereas svm_range_set_attr() and
svm_range_restore_pages() hold mm->mmap_lock across pm_runtime_get_sync().

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index a5ec822077b61..485b24b30526f 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1582,6 +1582,74 @@ void kfd_cleanup_processes(void)
>  	mmu_notifier_synchronize();
>  }
> =20
> +/*
> + * Make the GPU see CPU writes to a CWSR buffer in VRAM. A GPU reset flu=
shes
> + * HDP anyway, so skip the flush while one is running.
> + */
> +static void kfd_process_flush_cwsr(struct amdgpu_device *adev)
> +{
> +	if (!down_read_trylock(&adev->reset_domain->sem))
> +		return;
> +
> +	amdgpu_device_flush_hdp(adev, NULL);
> +	up_read(&adev->reset_domain->sem);
> +}

[Severity: Medium]
Can kfd_process_flush_cwsr() silently drop the HDP flush when no later GPU
reset or HDP flush will run?

amdgpu_device_gpu_recover() keeps reset_domain->sem write-locked across
amdgpu_device_gpu_resume() (and amdgpu_device_reset_sriov() on SR-IOV)
after amdgpu_amdkfd_post_reset() restarts KFD, and also skips the hardware
reset when the guilty job has already signaled.  A KFD process writing
CWSR/TMA in VRAM during that window skips the HDP flush, leaving writes
unseen by the GPU and risking a hang or missed trap on context switch.

amdgpu_debugfs_test_ib_show() also write-locks reset_domain->sem while KFD
queues remain active and unlocks without resetting the GPU or flushing HDP.

> +
> +/*
> + * Write the CWSR trap handler and the TMA fields. Only the kernel write=
s this
> + * buffer, so this also rebuilds it after VRAM lost its contents. For a =
buffer
> + * in VRAM the caller flushes HDP.
> + */
> +static void kfd_process_device_fill_cwsr(struct kfd_process_device *pdd)
> +{
> +	struct qcm_process_device *qpd =3D &pdd->qpd;
> +	struct kfd_dev *kfd =3D pdd->dev->kfd;
> +
> +	iosys_map_memset(&qpd->cwsr_map, 0, 0, KFD_CWSR_TBA_TMA_SIZE);
> +	iosys_map_memcpy_to(&qpd->cwsr_map, 0, kfd->cwsr_isa,
> +			    kfd->cwsr_isa_size);
> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET,
> +		     uint64_t, qpd->user_tba_addr);
> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + sizeof(uint64_t),
> +		     uint64_t, qpd->user_tma_addr);
> +	iosys_map_wr(&qpd->cwsr_map, KFD_CWSR_TMA_OFFSET + 2 * sizeof(uint64_t),
> +		     uint64_t, qpd->trap_debug_flag);
> +}

[Severity: Medium]
Can kfd_process_device_fill_cwsr() race with
kfd_process_set_trap_debug_flag() and clobber the TMA debug flag in VRAM?

kfd_process_restore_cwsr() holds only kfd_processes_mutex, while
kfd_dbg_trap_activate() holds only target->mutex and takes no runtime PM
reference on unbound pdds.  Because kfd_ioctl_acquire_vm() leaves
pdd->runtime_inuse false, runtime resume can overlap the debug trap
update (and debugger teardown via mmput_async() ->
kfd_process_notifier_release_internal() can even overlap system resume):

CPU0                              CPU1
kfd_process_restore_cwsr()        kfd_dbg_trap_activate()
  lock(&kfd_processes_mutex)        lock(&target->mutex)
  kfd_process_device_fill_cwsr()
    read trap_debug_flag (false)
                                    kfd_process_set_trap_debug_flag()
                                      qpd->trap_debug_flag =3D true
                                      iosys_map_wr(..., true)
                                      kfd_process_flush_cwsr()
    iosys_map_wr(..., false)  <-- clobbers TMA debug flag
    kfd_process_flush_cwsr()

In addition, kfd_process_device_init_cwsr_dgpu() publishes qpd->cwsr_map
before setting qpd->trap_debug_flag and calling
kfd_process_device_fill_cwsr(), so a concurrent restore can interleave its
iosys_map_memset(0) with the initial ISA copy and leave a partially zeroed
trap handler in VRAM.

> +
> +/*
> + * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
> + * VRAM. kfd_processes_mutex keeps the processes in the table from being=
 torn
> + * down. Nothing serializes this with the ioctls that write the buffers,=
 user
> + * space is not frozen on runtime resume.
> + */
> +void kfd_process_restore_cwsr(struct kfd_dev *kfd)
> +{
> +	struct kfd_process *p;
> +	bool rebuilt =3D false;
> +	unsigned int temp;
> +	int i;
> +
> +	mutex_lock(&kfd_processes_mutex);
> +	hash_for_each(kfd_processes_table, temp, p, kfd_processes) {
> +		for (i =3D 0; i < p->n_pdds; i++) {
> +			struct kfd_process_device *pdd =3D p->pdds[i];
> +
> +			if (pdd->dev->kfd !=3D kfd)
> +				continue;
> +
> +			if (pdd->qpd.cwsr_map.is_iomem) {
> +				kfd_process_device_fill_cwsr(pdd);
> +				rebuilt =3D true;
> +			}
> +		}
> +	}
> +	mutex_unlock(&kfd_processes_mutex);
> +
> +	/* The GPU must see the CPU writes to VRAM before queues are mapped */
> +	if (rebuilt)
> +		kfd_process_flush_cwsr(kfd->adev);
> +}

[Severity: High]
Can kfd_process_restore_cwsr() write through an unmapped or freed
qpd->cwsr_map, or dereference a NULL vaddr_iomem?

kfd_ioctl_acquire_vm() holds only p->mutex without kfd_processes_mutex or
a runtime PM reference.  Because amdgpu_driver_open_kms() leaves
vm.pasid =3D 0 when PASID allocation is exhausted, kfd_process_device_init_=
vm()
can hit err_get_pasid and tear down cwsr_map while p is live in
kfd_processes_table.  kfd_process_free_gpuvm_map() unmaps and unpins the
BO before clearing cwsr_map:

CPU0                              CPU1
kfd_ioctl_acquire_vm()            kgd2kfd_resume()
  lock(&p->mutex)                   kfd_process_restore_cwsr()
  kfd_process_device_init_vm()        lock(&kfd_processes_mutex)
    ...init_cwsr_dgpu()
      cwsr_map.is_iomem =3D true
    !avm->pasid -> err_get_pasid      if (pdd->qpd.cwsr_map.is_iomem)
    kfd_process_free_gpuvm_map()
      unmap_bo_from_kernel(mem)
      iosys_map_clear(map)
      free BO
                                        kfd_process_device_fill_cwsr()
                                          iosys_map_memset()
                                            <-- use-after-free

The 8 KiB write either faults on an unmapped ioremap or corrupts
reallocated VRAM pages through the persistent adev->mman.aper_base_kaddr
mapping.  In addition, iosys_map_set_vaddr_iomem() stores vaddr_iomem and
is_iomem without ordering or a shared lock, so kfd_process_restore_cwsr()
can observe is_iomem =3D=3D true with vaddr_iomem =3D=3D NULL and panic in
memset_io().

Because ioctls hold p->mutex across pm_runtime_get_sync(),
kfd_process_restore_cwsr() cannot take p->mutex; a leaf lock nested below
both locks is needed to serialize cwsr_map setup, teardown, and writes.

[ ... ]

> @@ -1619,14 +1687,13 @@ static int kfd_process_device_init_cwsr_dgpu(stru=
ct kfd_process_device *pdd)
>  	else
>  		iosys_map_set_vaddr(&qpd->cwsr_map, kaddr);
> =20
> -	qpd->tba_addr =3D qpd->cwsr_base;
> +	qpd->trap_debug_flag =3D pdd->process->debug_trap_enabled;
> +	kfd_process_device_fill_cwsr(pdd);
> =20
> -	/* Copy CWSR ISA to buffer using appropriate accessor */
> -	iosys_map_memcpy_to(&qpd->cwsr_map, 0, dev->kfd->cwsr_isa,
> -			    dev->kfd->cwsr_isa_size);
> +	if (qpd->cwsr_map.is_iomem)
> +		kfd_process_flush_cwsr(dev->adev);
> =20
> -	kfd_process_set_trap_debug_flag(&pdd->qpd,
> -					pdd->process->debug_trap_enabled);
> +	qpd->tba_addr =3D qpd->cwsr_base;

[Severity: High]
Can kfd_process_device_init_cwsr_dgpu() and
kfd_process_set_trap_debug_flag() write to VRAM and flush HDP while the
GPU is runtime-suspended?

Neither kfd_ioctl_acquire_vm() nor criu_restore_devices() (which calls
kfd_process_device_init_vm() before kfd_bind_process_to_device()) holds a
runtime PM reference, and amdgpu_driver_open_kms() drops its reference
before returning.  If the GPU has autosuspended,
kfd_process_device_fill_cwsr() writes to the VRAM BAR and
kfd_process_flush_cwsr() issues an HDP flush against a powered-down
device, which can trigger PCIe bus timeouts, AER errors, or dropped writes.

Even when the GPU is awake during acquire, pdd->runtime_inuse remains
false until bind, so kfd_dbg_trap_activate() and kfd_dbg_trap_deactivate()
can later call kfd_process_set_trap_debug_flag() and flush HDP on a
runtime-suspended GPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216152906.4173=
88-1-James.Zhu@amd.com?part=3D1
