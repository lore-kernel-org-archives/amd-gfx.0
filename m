Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8204D606A68A
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSr9j+4/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 160F810EC2B;
	Mon, 14 Dec 2026 19:05:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65D4110EC2B
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:05:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9674362367;
 Mon, 14 Dec 2026 19:05:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A36A1F00936;
 Mon, 14 Dec 2026 19:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797275127;
 bh=Qp5t5fNpyKyOwn9nQFXaSYO1Q5oNyWBn3QXObWCZsn0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=oSr9j+4/yAYcZ9n+PcuQyjXp0Q9cdgqejk0AxSYybAPRyYMmUcYnR1chGBdGOhCpM
 N3DWvkbz+hihIVdK+2AC1fqtNuaOJtrXeLIRSGinVtBWxJv4ySOg/A5LXbGshoEcx0
 JsscbqgeNqu1dEy6+MvXKiA0+NFAcPw2e5SbxAxRJm8bqOTSGqAKXfuYhEAzHSWw/Q
 8H0PGnSU5EQ80DMf/T+G1y2McwO4prHbB6Y3tamdsDVOmoWfizjQdOTqZvwsniQCVL
 6hfjG3DxcvsR+oPmIDnQExECaB7JQmPGWysHYz8lEU0AJs8G21yOl0/gv1OJwHpICp
 BOaxJR5FpX5pw==
Message-ID: <sashiko-outbox-269322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 system resume
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214185027.390012-2-James.Zhu@amd.com>
References: <20261214185027.390012-1-James.Zhu@amd.com>
 <20261214185027.390012-2-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:05:26 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdkfd: unsynchronized CWSR buffer access in
  kfd_process_restore_cwsr()
- [Medium] drm/amdkfd: runtime PM hold left set on CWSR or VM init
  failure
- [Medium] drm/amdkfd: kfd_process_flush_cwsr() drops HDP flush under
  reset_domain->sem
--

commit d8b5151cd4e5a1893a6b48b8d265cd9266635513
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume

This commit caches the TMA fields, rebuilds pinned VRAM CWSR buffers on
system resume from kgd2kfd_resume(), holds a runtime PM reference while a
CWSR buffer lives in VRAM, and flushes HDP after writing VRAM CWSR buffers.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_process.c
> index a5ec822077b61..8bf50c653305d 100644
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
Can skipping amdgpu_device_flush_hdp() when reset_domain->sem is write-lock=
ed
leave CWSR or TMA writes stranded in the HDP write cache?

In amdgpu_device_gpu_recover(), reset_domain->sem stays write-locked across
amdgpu_device_gpu_resume() after amdgpu_amdkfd_post_reset() has already
unlocked KFD and restarted DQM, with no trailing HDP flush before unlock
(and the hardware reset is skipped when job_signaled is true).

A KFD process initializing a VRAM CWSR buffer or updating its trap handler
during that window drops its HDP flush, leaving the GPU to read stale or
uninitialized trap handler contents on the next trap or context switch.

[ ... ]

> +/*
> + * Rebuild the CWSR buffers that the nodes of this kfd_dev keep pinned in
> + * VRAM. This runs on system resume, when user space is frozen, so nothi=
ng
> + * else writes the buffers. kfd_processes_mutex keeps the processes in t=
he
> + * table from being torn down.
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

[Severity: Medium]
Can kfd_process_restore_cwsr() race with concurrent CWSR teardown or TMA
updates because it holds only kfd_processes_mutex while writers and teardown
paths hold p->mutex?

kgd2kfd_resume() also runs when userspace is not frozen, such as in
amdgpu_switcheroo_set_state().  On kfd_process_device_init_vm() error unwin=
d,
kfd_process_free_gpuvm_map() unmaps the kernel BO before clearing cwsr_map
while p is still in kfd_processes_table:

CPU0 (resume)                    CPU1 (ioctl)
kfd_process_restore_cwsr()       kfd_process_device_init_vm()
  mutex_lock(&kfd_processes_mutex)
                                   mutex_lock(&p->mutex)
                                   ... err_get_pasid ...
                                   kfd_process_free_gpuvm_map()
                                     ..._unmap_bo_from_kernel(mem)
  if (qpd.cwsr_map.is_iomem)
    kfd_process_device_fill_cwsr()
      iosys_map_memset(...)      <-- write to unmapped VRAM
                                     iosys_map_clear(map)

Even on normal system resume with userspace frozen, mmput_async() runs on
non-freezable system_wq, so kfd_process_notifier_release_internal() can call
kfd_dbg_trap_disable() under target->mutex and have its trap_debug_flag cle=
ar
overwritten in VRAM.

A per-qpd leaf lock nested below both p->mutex and kfd_processes_mutex,
clearing cwsr_map before unmapping in kfd_process_free_gpuvm_map(), would
close both races without inverting lock order against p->mutex.

[ ... ]

> @@ -1605,6 +1673,17 @@ static int kfd_process_device_init_cwsr_dgpu(struc=
t kfd_process_device *pdd)
>  	else
>  		flags |=3D KFD_IOC_ALLOC_MEM_FLAGS_GTT;
> =20
> +	/*
> +	 * The buffer is pinned, so it is not evicted and its contents are lost
> +	 * when VRAM loses power. Keep the device out of runtime suspend from
> +	 * here until the pdd is destroyed; system resume rebuilds the buffer.
> +	 */
> +	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
> +		ret =3D kfd_process_device_runtime_get(pdd);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	/* Allocate CWSR TBA/TMA buffers */
>  	ret =3D kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
>  				      KFD_CWSR_TBA_TMA_SIZE, flags, &mem, &kaddr);

[Severity: Medium]
Does this leave pdd->runtime_inuse set and a runtime PM reference held if
kfd_process_alloc_gpuvm() fails?

If kfd_process_alloc_gpuvm() returns an error (such as -ERESTARTSYS from
amdgpu_amdkfd_gpuvm_sync_memory()), or if kfd_process_device_init_vm() later
unwinds through err_get_pasid and destroys the CWSR buffer, the pdd remains
attached to the process and prevents runtime suspend until process exit.

Tracking whether this call transitioned pdd->runtime_inuse from false to tr=
ue
would allow releasing the runtime PM reference on those error paths without
disturbing a pre-existing hold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214185027.3900=
12-1-James.Zhu@amd.com?part=3D1
