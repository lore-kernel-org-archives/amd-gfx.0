Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184FF606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCLZeWzM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9AB210E3E0;
	Fri,  1 Jan 2027 00:28:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDBB910E3E0;
 Fri,  1 Jan 2027 00:28:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0EED6600E3;
 Fri,  1 Jan 2027 00:28:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ED0F1F000CA;
 Fri,  1 Jan 2027 00:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798763304;
 bh=XAA/BEQnEl7lJ6B078U3E12ZuwmzZFqRiJ0IOlkcCaQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hCLZeWzM8/utDdHCrn7U0tSZ/wZhUqhXpfzIJOk+MHUavBuxCu15iGvxqlAKOwHgO
 faINcFL10rhn8GMWW1wIvQm9WOBsWQUmOlbNM4DCrsbgLv0cVoV8stiUbg0jIUaIf0
 RG4T5pVUmDwOU6KyM7P9EUDjIU0+0NoqZE/lgyK960r8OwE2xwCb/fFYFFxS2rtQ5B
 uEQk+LYypzwtQdADXf7g+pytSngYTke3qNJaVz8QgtWvt/3h+WfcYzk21FJaYair6U
 lngJnH+0wC1+qOyYW70fbHUGjLb0tMXU4owZU8lQmCgrysaJqAb/gTCUlTQGxFH7Zp
 sSASRCpNBtOZw==
Message-ID: <sashiko-outbox-294382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 5/5] drm/amdgpu: clear VRAM with the CPU when a
 clear does not run
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101000016.2000279-6-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
 <20270101000016.2000279-6-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:28:24 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdgpu: cpu clear in amdgpu_job_run() triggers TDR NULL
  deref and stalls
- [Medium] drm/amdgpu: TOCTOU VRAM zeroing race in
  amdgpu_fence_driver_cpu_clear()
- [Medium] drm/amdgpu: CPU clear in amdgpu_job_run() violates drm_sched
  pipelining
- [Medium] drm/amdgpu: missing VM stats rollback on ttm_bo_wait_ctx()
  error in amdgpu_bo_move()
- [Medium] drm/amdgpu: amdgpu_fence grows into kmalloc-192 with cold
  3rd-cacheline load
- [Medium] drm/amdgpu: unguarded BAR writes in amdgpu_ttm_cpu_clear() on
  offline PCI device
- [Medium] drm/amdgpu: cascading KIQ/MES HDP flush stalls in
  amdgpu_ttm_cpu_clear() on SR-IOV
--

commit dc3a6f12d8aeb07563db9f81197df9b0d691554a
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: clear VRAM with the CPU when a clear does not run

This commit falls back to clearing VRAM through the CPU aperture when a
clear job does not run on the GPU, and waits for pending kernel fences
before CPU copies in amdgpu_bo_move() and reads in
amdgpu_ttm_access_memory().

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_fence.c
> index faeaa65355eab..09c50acf3adfa 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
> @@ -658,6 +658,44 @@ void amdgpu_fence_driver_set_error(struct amdgpu_rin=
g *ring, int error)

[ ... ]

> +void amdgpu_fence_driver_cpu_clear(struct amdgpu_ring *ring)
> +{
> +	struct amdgpu_fence_driver *drv =3D &ring->fence_drv;
> +	unsigned long flags;
> +	unsigned int i;
> +
> +	for (i =3D 0; i <=3D drv->num_fences_mask; ++i) {
> +		struct amdgpu_fence *af =3D NULL;
> +		struct dma_fence *fence;
> +
> +		spin_lock_irqsave(&drv->lock, flags);
> +		fence =3D rcu_dereference_protected(drv->fences[i],
> +						  lockdep_is_held(&drv->lock));
> +		if (fence && !dma_fence_is_signaled_locked(fence) &&
> +		    to_amdgpu_fence(fence)->cpu_clear_size)
> +			af =3D to_amdgpu_fence(dma_fence_get(fence));
> +		spin_unlock_irqrestore(&drv->lock, flags);
> +
> +		if (!af)
> +			continue;
> +
> +		amdgpu_ttm_cpu_clear(ring->adev, af->cpu_clear_pos,
> +				     af->cpu_clear_size);
> +		dma_fence_put(&af->base);
> +	}
> +}

[Severity: Medium]
Can amdgpu_ttm_cpu_clear() overwrite live VRAM if the fence signals while
the CPU clear is still running?

amdgpu_fence_ops has no .signaled callback, so dma_fence_is_signaled_locked=
()
only checks DMA_FENCE_FLAG_SIGNALED_BIT and not the hardware sequence.  Even
after amdgpu_device_complete_failed_work() masks the fence IRQ and calls
timer_delete_sync(), a waiter calling amdgpu_fence_enable_signaling() re-ar=
ms
fallback_timer (and debugfs amdgpu_debugfs_fence_info_show() invokes
amdgpu_fence_process() directly).

CPU0                                CPU1
amdgpu_fence_driver_cpu_clear()
  spin_lock_irqsave(&drv->lock)
  !dma_fence_is_signaled_locked(f)
  dma_fence_get(f)
  spin_unlock_irqrestore(&drv->lock)
  amdgpu_ttm_cpu_clear(...)
                                    amdgpu_fence_enable_signaling()
                                      amdgpu_fence_schedule_fallback()
                                    ...
                                    amdgpu_fence_process(ring)
                                      dma_fence_signal(f)
                                    /* BO written or VRAM reallocated */
    memset_io(..., 0, len)          <-- overwrites live VRAM

On an SDMA ring that is still active after a failed recovery, signaling the
fence unblocks BO writers or returns the freed VRAM block to the buddy
allocator while memset_io() is still zeroing that range.

Separately, rcu_dereference_protected(drv->fences[i], ...) omits READ_ONCE(=
),
creating a data race with lockless RCU_INIT_POINTER(*ptr, NULL) in
amdgpu_fence_process().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index 3c2c09e8629de..1515696cb64e3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c

[ ... ]

> @@ -501,6 +513,15 @@ static struct dma_fence *amdgpu_job_run(struct drm_s=
ched_job *sched_job)
>  				ring->name);
>  	}
> =20
> +	/*
> +	 * A clear of VRAM that does not reach the ring is done by the CPU
> +	 * before its fence signals, so that its buffer, or the buffer that gets
> +	 * the memory next, does not read the previous contents.
> +	 */
> +	if (!fence && job->hw_fence->cpu_clear_size)
> +		amdgpu_ttm_cpu_clear(adev, job->hw_fence->cpu_clear_pos,
> +				     job->hw_fence->cpu_clear_size);
> +
>  	job->job_run_counter++;
>  	amdgpu_job_free_resources(job);

[Severity: High]
Can running amdgpu_ttm_cpu_clear() inside amdgpu_job_run() trigger a NULL
pointer dereference in amdgpu_device_gpu_recover() if the job times out?

drm_sched_run_job_work() calls drm_sched_job_begin() and arms work_tdr
before invoking run_job().  When fence is NULL here, dma_fence_init() has
not been called on job->hw_fence->base, so DMA_FENCE_FLAG_INLINE_LOCK_BIT
is clear and extern_lock is NULL.  If the CPU clear outlasts the 2 s SDMA
timeout while reset_domain->reset_res is 0 (for example, on a hung SR-IOV VF
where amdgpu_kiq_hdp_flush() stalls for ~10 s per 256 MiB chunk, or a slow
BAR clear), work_tdr fires on the uninitialized fence:

submit_wq                   work_tdr
drm_sched_run_job_work()
  drm_sched_job_begin()
  amdgpu_job_run()
    /* hw_fence uninit */
    amdgpu_ttm_cpu_clear()
                            drm_sched_job_timedout()
                              amdgpu_job_timedout()
                                amdgpu_device_gpu_recover()
                                  dma_fence_get_status(&job->hw_fence->base)
                                    spin_lock_irqsave(NULL)  <-- NULL deref

When per-queue reset is supported, amdgpu_job_timedout() also passes the
uninitialized job->hw_fence to amdgpu_ring_reset(), leaving a dangling
ring->guilty_fence pointer once amdgpu_job_free() frees it.  Running up to
256 MiB of memset_io() and HDP flushes here also stalls the single-threaded
ordered submit_wq for the duration of the clear.

[Severity: Medium]
Does running amdgpu_ttm_cpu_clear() directly in amdgpu_job_run() break
drm_sched pipelining against earlier GPU jobs on the same ring?

drm_sched_entity_add_dependency_cb() ignores same-entity dependencies and
downgrades same-scheduler dependencies to s_fence->scheduled, relying on
GPU ring FIFO ordering.  In amdgpu_move_blit(), the copy and the old_mem
wipe are queued on the same entity with resv =3D NULL.  If amdgpu_ib_schedu=
le()
rejects the clear job on a running device (for example when ring->sched.rea=
dy
is cleared via debugfs amdgpu_sdma_sched_mask, with no force completion),
amdgpu_ttm_cpu_clear() zeroes old_mem while SDMA is still copying it into
new_mem, silently corrupting the moved buffer.

Similarly, in amdgpu_bo_release_notify(), a trailing pipelined SDMA write on
the same scheduler can complete after amdgpu_ttm_cpu_clear() and leave
non-zero data in blocks already marked DRM_BUDDY_CLEARED.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.h
> index 7e343b94ed827..27c57bbad0e9b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
> @@ -152,6 +152,9 @@ struct amdgpu_fence {
>  	u64				context;
>  	/* idx for ring backups */
>  	unsigned int			backup_idx;
> +	/* VRAM range of a clear, cleared by the CPU if the GPU does not run it=
 */
> +	u64				cpu_clear_pos;
> +	u64				cpu_clear_size;
>  };

[Severity: Medium]
Is it intentional that appending cpu_clear_pos and cpu_clear_size here push=
es
struct amdgpu_fence into kmalloc-192?

On 64-bit kernels without lockdep or PREEMPT_RT, struct amdgpu_fence had two
4-byte padding holes (after skip_ib_dw_end_offset and backup_idx) at 120
bytes total, so appending two u64 fields grows it to 136 bytes and puts
cpu_clear_size in a third cacheline.  amdgpu_job_alloc() allocates two
amdgpu_fence objects per job (+128 bytes of slab overhead per submission),
and amdgpu_job_prepare_job() and amdgpu_job_run() now dereference
job->hw_fence to load that third cacheline on every GPU job.

Moving backup_idx next to skip_ib_dw_end_offset packs struct amdgpu_fence
back into 128 bytes (kmalloc-128), and keeping a flag on struct amdgpu_job
would avoid the hw_fence pointer chase in amdgpu_job_prepare_job().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index 59d53328eb6e5..cceaf43919ca5 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -643,6 +643,11 @@ static int amdgpu_bo_move(struct ttm_buffer_object *=
bo, bool evict,
>  			return r;
>  		}
> =20
> +		/* ttm_bo_move_memcpy() waits only after the copy */
> +		r =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (r)
> +			return r;
> +
>  		r =3D ttm_bo_move_memcpy(bo, ctx, new_mem);
>  		if (r)
>  			return r;

[Severity: Medium]
Does returning early on a ttm_bo_wait_ctx() error here leave per-VM memory
accounting corrupted?

amdgpu_bo_move_notify() has already run amdgpu_vm_bo_move(), subtracting
old_mem and adding new_mem in vm->stats.  When ttm_bo_wait_ctx() returns
-EBUSY (for example with ctx->no_wait_gpu) or -ERESTARTSYS, bo->resource
stays on old_mem without rolling back amdgpu_bo_move_notify(), causing
permanent underflow of old_mem and inflation of new_mem fdinfo counters on
later retries or amdgpu_vm_bo_del().

Unlike radeon (which waits before move notify) and nouveau (which rolls back
nouveau_bo_move_ntfy(bo, bo->resource) on error), amdgpu_bo_move() does not
undo the notification here.

[ ... ]

> @@ -2746,6 +2769,50 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buff=
er_entity *entity,

[ ... ]

> +void amdgpu_ttm_cpu_clear(struct amdgpu_device *adev, u64 pos, u64 size)
> +{
> +	u64 end =3D pos + size;
> +	u64 visible =3D min(end, adev->gmc.visible_vram_size);
> +	u64 len;
> +	int idx;
> +
> +	/* After an unplug the memory can no longer be reached */
> +	if (!drm_dev_enter(adev_to_drm(adev), &idx))
> +		return;
> +
> +	if (adev->mman.aper_base_kaddr && pos < visible) {
> +		for (; pos < visible; pos +=3D len) {
> +			len =3D min(visible - pos, (u64)SZ_2M);
> +			memset_io(adev->mman.aper_base_kaddr + pos, 0, len);
> +			cond_resched();
> +		}

[Severity: Medium]
Should amdgpu_ttm_cpu_clear() check amdgpu_device_skip_hw_access() and
pci_dev_is_disconnected() before writing to aper_base_kaddr?

amdgpu_pci_remove() calls amdgpu_device_complete_failed_work() before
drm_dev_unplug(), so drm_dev_enter() still succeeds during a surprise
hot-unplug; permanent PCIe AER/DPC failure also sets adev->no_hw_access and
reset_res without unplugging the DRM device.  Issuing up to 256 MiB of
memset_io() writes to an offline BAR can trigger PCIe Unsupported Request
faults (or fatal SError/EEH faults on non-x86 architectures) and advances
pos to visible, suppressing the uncleared-VRAM warning even when
no_hw_access is set.

> +		/* As amdgpu_device_aper_access(): flush the HDP write cache */
> +		mb();
> +		amdgpu_device_flush_hdp(adev, NULL);
> +	}
> +	drm_dev_exit(idx);

[Severity: Medium]
Can amdgpu_device_flush_hdp(adev, NULL) cause cascading ~30 s KIQ/MES stalls
on an SR-IOV VF when called from amdgpu_job_run()?

Under amdgpu_sriov_runtime(adev), amdgpu_device_flush_hdp() first calls
amdgpu_kiq_hdp_flush(), which does not check kiq->ring.sched.ready and polls
and sleeps for MAX_KIQ_REG_TRY iterations (~10 s) while amdgpu_in_reset(ade=
v)
is false.  When that times out, it falls through to amdgpu_hdp_generic_flus=
h(),
whose WREG32() and nbio.funcs->get_memsize() omit AMDGPU_REGS_NO_KIQ; becau=
se
amdgpu_job_run() does not hold reset_domain->sem for write, down_read_trylo=
ck()
succeeds and routes both accesses back through the hung KIQ/MES ring for two
more full timeout cycles, stalling the ordered SDMA workqueue well past the
2 s sdma_timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101000016.2000=
279-1-aaron.p.dyck@gmail.com?part=3D5
