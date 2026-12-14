Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B4C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7Qcn4xF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48FE310F8E5;
	Mon, 14 Dec 2026 17:29:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FEF610F8E5
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:29:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D902C418B5;
 Mon, 14 Dec 2026 17:29:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8AEF1F01564;
 Mon, 14 Dec 2026 17:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269352;
 bh=+BaEkPQDGX9xDq+HAw0VFNpXlKbFp5zaKgzezWbkyz4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S7Qcn4xFE1L8ZRWMKhk5jYw3JUnuzKdVmUciSz9QnKUAlsQ7HET2rONu6jfPgXebz
 BF7o4la30Gs0mZuJTw0ga7UYEgvDBP3Xj67WR29ATbuhBsLF80dktntJzRnFChWmel
 /xiVyjh7Q+yCvW7sCneBgHJNaJQ0gEaQHgZBC7RbQWBjUi2ms31O1R+u7QL+rEpJc9
 8VP1HpaPD3Cj7ap5mZ3yPNFZweZGmCYMWozx8gNrEHnIopM2Y4Ui2yJvSkxMX8nfcY
 lHuB1GMeo1QNt79UZgOTrXtSpzByBobcZpsSa/9Gs7HQ3ZCqJDPBZo2FQYopyif0w1
 idW8CRAQTjs9g==
Message-ID: <sashiko-outbox-269151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after
 system resume
To: "James Zhu" <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214170515.383611-2-James.Zhu@amd.com>
References: <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261214170515.383611-1-James.Zhu@amd.com>
 <20261214170515.383611-2-James.Zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:29:12 +0000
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
- [Medium] drm/amdkfd: runtime PM hold left set on CWSR or VM init
  failure
- [Medium] drm/amdkfd: unsynchronized CWSR buffer access in
  kfd_process_restore_cwsr()
- [Medium] drm/amdkfd: kfd_process_flush_cwsr() skips HDP flush under
  reset_domain->sem
--

commit e3b177d1d5c74462cbc8589773de7ced9888965d
Author: James Zhu <James.Zhu@amd.com>

drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume

This commit caches the TMA fields written to the CWSR buffer, rebuilds
VRAM-backed CWSR buffers during system resume, takes a runtime PM
reference when a CWSR buffer is placed in VRAM, and flushes HDP after
CPU writes to VRAM CWSR buffers.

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
Can down_read_trylock(&adev->reset_domain->sem) drop a required HDP flush
when no reset will follow?

In amdgpu_device_gpu_recover(), reset_domain->sem remains write-locked
after amdgpu_device_asic_reset() finishes (or is skipped when the guilty
job already signaled), across amdgpu_device_gpu_resume() and
amdgpu_device_sched_resume().  Because amdgpu_amdkfd_post_reset()
re-enables KFD inside amdgpu_device_gpu_resume(), a concurrent CWSR init
or trap-handler update can fail the trylock and leave CPU writes in the
HDP cache invisible to the GPU, causing waves to execute stale or
uninitialized trap handler or TMA data.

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
> +
> +	/* The GPU must see the CPU writes to VRAM before queues are mapped */
> +	if (rebuilt)
> +		kfd_process_flush_cwsr(kfd->adev);
> +}

[Severity: Medium]
Can kfd_process_restore_cwsr() race with concurrent writers or teardown of
qpd->cwsr_map and the TMA fields?

All writers and teardowns of the CWSR buffer synchronize under p->mutex
rather than kfd_processes_mutex.  Even during system resume with user
space frozen, mmput_async() runs on the non-freezable system_wq, so an
exiting debugger process can clear trap_debug_flag on a target process
under target->mutex and kfd_processes_srcu without taking
kfd_processes_mutex:

CPU0 (resume)                     CPU1 (kworker)
kfd_process_restore_cwsr()        mmput_async_fn()
  lock(&kfd_processes_mutex)        ...
                                    kfd_process_notifier_release_internal()
                                      srcu_read_lock(&kfd_processes_srcu)
                                      lock(&target->mutex)
                                      kfd_dbg_trap_disable()
                                        kfd_process_set_trap_debug_flag()
  kfd_process_device_fill_cwsr()  <-- writes stale trap_debug_flag

On paths where user space is not frozen, such as
amdgpu_switcheroo_set_state() or the suspend failure unwind of
amdgpu_pci_shutdown(), kfd_process_restore_cwsr() can also race with
kfd_process_device_init_vm() unwinding via kfd_process_free_gpuvm_map(),
which unmaps the BO before clearing qpd->cwsr_map, resulting in a
use-after-unmap write to VRAM.

Serializing CWSR buffer access (for example with a per-qpd lock or by
walking kfd_processes_table under kfd_processes_srcu and taking p->mutex)
and clearing qpd->cwsr_map before unmapping would close these races.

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
Does this leak the runtime PM reference on pdd when CWSR or VM
initialization fails?

If kfd_process_alloc_gpuvm() fails (for example, -ERESTARTSYS from
amdgpu_amdkfd_gpuvm_sync_memory()), kfd_process_device_init_cwsr_dgpu()
returns without clearing pdd->runtime_inuse or calling
pm_runtime_put_autosuspend().  The same happens if
kfd_process_device_init_vm() later hits err_get_pasid and unwinds via
kfd_process_device_destroy_cwsr_dgpu().  Because kfd_ioctl_acquire_vm()
keeps pdd alive until process exit, the GPU stays pinned out of runtime
suspend even though no VRAM CWSR buffer exists.

Since pdd->runtime_inuse may already have been set earlier, tracking
whether this path newly acquired it and dropping the reference on error
would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214170515.3836=
11-1-James.Zhu@amd.com?part=3D1
