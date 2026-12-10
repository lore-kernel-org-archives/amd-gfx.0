Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044F0606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZWOTEiy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9795A10EDAA;
	Thu, 10 Dec 2026 19:48:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C37F410EDAA
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:47:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 67187440D8;
 Thu, 10 Dec 2026 19:47:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC411F00A04;
 Thu, 10 Dec 2026 19:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796932079;
 bh=0P8gff2X5H+UfrkHhyncdlg65Ew3/W8LqO813mDjfy0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RZWOTEiyMfJ0vgWCh/VKxzAfFennLbVA3Jk5NAUBbqyVKuGAAmk+lhYklaWPwe4qw
 2invw0gUwx8l8jkMSN19Lk6nq78t2gm/E7Xu1wGLI3/LjGzM4R2k9EXYhT1SJHiCXA
 ngm/BApu5QarjDu8RCnbLcV96cW0OX31hdHtL3GwkhyW6kuBwbiov93uG3/F7EezBT
 kudGs9sBCTuHa9NJ6SnrgstyUJr4kJydGM19dXMGKG27qACLkzVNLZZMuBKs9TFEsD
 j599Djh2u2pZ+U8qvk18q6Dx7PVipdCi0vJBxVJEBhKV3HzLupWN36bd33OIsqsKg5
 e9QTJNo1wCQxQ==
Message-ID: <sashiko-outbox-261955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210192156.2354487-7-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:47:58 +0000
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

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] drm/amdgpu: missing HDP flushes and barriers for NVE v0.5 VRAM
  BO
- [High] drm/amdgpu: sleep in atomic in nve_v0_5_ring_doorbell()
- [High] drm/amdgpu: nve_v0_5_cold_init() races with peer ring submit
- [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released
  slices off
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failure
- [Medium] drm/amdgpu: resource leaks on error paths in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: leak of NVE firmware and pg.lock on early init
  failure
- [Medium] drm/amdgpu: missing GPU page alignment in NVE DSS/ENC IB
  tests
- [Medium] drm/amdgpu: stale nve.pg.slices skips slice power-on on
  resume
- [Medium] drm/amdgpu: NVE reset races with debugfs direct IB tests
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() leaves ring->sched.ready set
  after teardown
- [Medium] drm/amdgpu: nve_v0_5_cold_init() races with ring emit after
  ungate failure
- [Medium] drm/amdgpu: AB-BA deadlock and ring races in
  nve_v0_5_reset_instance()
- [Low] drm/amdgpu: NVE MMIO waits treat U32_MAX reads as success
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips missing
  queues
- [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after
  -ETIMEDOUT
--

commit 6de845c73651519a82b43959df69107d9277c891
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, covering power and
reset sequencing, ring buffer and scheduler command queue helpers, and
decode/encode/JPEG/VPP IB tests, and registers the NVE IP block type and
interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..5dfd4f9163169
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +	nve_v0_5_check_queue_info();
> +	amdgpu_nve_pg_init(adev);
> +	adev->nve.set_power =3D nve_v0_5_set_power;
> +
> +	for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +		adev->nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;
> +		r =3D amdgpu_nve_early_init(adev, i);
> +		if (r)
> +			return r;
> +	}

[Severity: Medium]
Does this leak adev->nve.fw and leave adev->nve.pg.lock undestroyed if
device initialization fails before nve_v0_5_sw_init() completes?

If amdgpu_nve_early_init() fails, nve_v0_5_early_init() returns without
calling amdgpu_nve_pg_fini().  More broadly, if nve_v0_5_early_init()
succeeds and a later IP block fails early_init or sw_init,
amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() because status.sw is
still false, and nve_v0_5_ip_funcs has no early_fini callback to release
adev->nve.fw or destroy pg.lock.

[ ... ]

> +static void nve_v0_5_init_ring_ctx(struct amdgpu_nve_inst *nve,
> +				   enum nve_queue_type q)
> +{
> +	struct amdgpu_ring *ring =3D &nve->ring[q];
> +	struct nve_sched_cmd_ring_ctx *ring_ctx =3D nve->cmd_ring_ctrl.ring_ctx=
[q].cpu_addr;
> +
> +	nve->rb_frame_start_wptr[q] =3D 0;
> +
> +	ring_ctx->base_addr_lo =3D lower_32_bits(ring->gpu_addr);
> +	ring_ctx->base_addr_hi =3D upper_32_bits(ring->gpu_addr);
> +	ring_ctx->total_size_bytes =3D ring->ring_size;
> +	ring_ctx->block_size_bytes =3D NVE_RB_ALIGN_DW * sizeof(uint32_t);
> +	ring_ctx->wptr =3D 0;
> +	ring_ctx->rptr =3D 0;
> +	/* scheduler back-fills */
> +	ring_ctx->enable_doorbell_offset =3D 0;
> +	ring_ctx->enable_doorbell_mask =3D 0;
> +
> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;
> +	if (ring->wptr_cpu_addr)
> +		*ring->wptr_cpu_addr =3D 0;
> +	amdgpu_ring_clear_ring(ring);
> +}

[Severity: Medium]
Can nve_v0_5_cold_init() wipe an active peer ring while it is mid-submission
after an ungate failure?

Each active NVE ring has its own drm_gpu_scheduler workqueue.  If a gated
instance fails set_pg_state(AMD_PG_STATE_UNGATE) on ring q1,
amdgpu_nve_ring_begin_use() releases reset_mutex and returns void while
leaving vinst->gated true, so amdgpu_ib_schedule() still runs on q1:

CPU0 (ring q1)                    CPU1 (ring q2)
amdgpu_ib_schedule()
  amdgpu_nve_ring_begin_use()
    set_pg_state(UNGATE) fails
    unlock(reset_mutex)
  nve_v0_5_ring_ib_begin()
                                  amdgpu_nve_ring_begin_use()
                                    lock(reset_mutex)
                                    nve_v0_5_cold_init()
                                      nve_v0_5_init_ring_ctx(q1)
                                        ring->wptr =3D 0;  <-- corrupts q1
  nve_v0_5_close_frame()
  nve_v0_5_ring_set_wptr()

Zeroing ring[q1].wptr and clearing ring[q1].ring mid-frame can trip
WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and
if CPU1's ungate succeeds before CPU0 commits, CPU0 can ring the doorbell
with a torn frame or leave ring_ctx[q1]->wptr non-zero for a later
nve_add_queue().

[ ... ]

> +		r =3D amdgpu_nve_sw_init(adev, i);
> +		if (r)
> +			return r;
> +
> +		amdgpu_nve_setup_ucode(adev, i);
> +
> +		adev->nve.inst[i].internal.data0 =3D mmUVD_GPCOM_VCPU_DATA0;
> +		adev->nve.inst[i].internal.data1 =3D mmUVD_GPCOM_VCPU_DATA1;
> +		adev->nve.inst[i].internal.cmd =3D mmUVD_GPCOM_VCPU_CMD;
> +
> +		for (int q =3D 0; q < NVE_QUEUE_TYPE__MAX; q++) {
> +			if (!nve_v0_5_queue_active(q))
> +				continue;
> +
> +			ring =3D &adev->nve.inst[i].ring[q];
> +			ring->use_doorbell =3D false;
> +			ring->vm_hub =3D AMDGPU_MMHUB0(0);
> +			snprintf(ring->name, sizeof(ring->name), "nve_%s_%u",
> +				 amdgpu_nve_queue_info[q].name, i);
> +			r =3D amdgpu_ring_init(adev, ring, 512, &adev->nve.irq, i,
> +					     AMDGPU_RING_PRIO_DEFAULT,
> +					     &adev->nve.inst[i].sched_score);
> +			if (r)
> +				return r;
> +		}

[Severity: Medium]
Do these error returns leak the kernel BOs, bounce buffers, and rings
already initialized in nve_v0_5_sw_init()?

amdgpu_device_ip_init() only sets status.sw =3D true after sw_init() returns
0, so amdgpu_device_ip_fini() will not call nve_v0_5_sw_fini().  If
amdgpu_ring_init() fails on a later queue or amdgpu_nve_sw_init() fails on
a later instance, previously allocated pinned kernel BOs (context.vcpu_bo,
post_load_mem.vcpu_bo, ring BOs), debugfs log bounce buffers, and
adev->nve.fw are never released.

[ ... ]

> +	while (!(RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1) &
> +		 NVE_SCHED_CMDQ_STATUS1_READY) && timeout--)
> +		usleep_range(1000, 2000);

[Severity: Low]
Can an all-ones (U32_MAX) MMIO read from a dropped PCIe link make
nve_init_cmd_queue() return 0 as if the command queue were ready?

Unlike nve_wait_sss_boot(), which explicitly rejects status1 =3D=3D U32_MAX
with -EIO, this loop, nve_wait_sss_log_status(), and
nve_disable_sss_logging() treat 0xffffffff as matching their status masks
and report success on a dead bus.

[ ... ]

> +	pcmd->completion.fence_addr_lo =3D lower_32_bits(ctrl->fence_gpu_addr);
> +	pcmd->completion.fence_addr_hi =3D upper_32_bits(ctrl->fence_gpu_addr);
> +
> +	fence_val =3D ++ctrl->fence_seq;
> +	pcmd->completion.fence_value_lo =3D lower_32_bits(fence_val);
> +	pcmd->completion.fence_value_hi =3D upper_32_bits(fence_val);
> +
> +	ctrl->wptr =3D (ctrl->wptr + 1) % AMDGPU_NVE_SCHED_QUEUE_SIZE;
> +	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_WPTR,
> +		     ctrl->wptr * sizeof(struct nve_sched_cmd));

[Severity: High]
Are mb() and amdgpu_device_flush_hdp(adev, NULL) missing before notifying
firmware of writes to the VRAM-backed context BO?

amdgpu_nve_sw_init() allocates vinst->context.vcpu_bo with
AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT, which places the scheduler
command ring, completion fence, log headers, and per-queue ring_ctx in
VRAM behind HDP.  On dGPUs, passthrough APUs, or non-x86_64 hosts, MMIO
writes do not flush the HDP write buffer, so firmware can read stale pcmd
entries here (or stale ring_ctx->wptr in nve_v0_5_ring_set_wptr(), which
also lacks WRITE_ONCE(), as well as stale fence/log setup in
nve_init_cmd_queue() and nve_enable_logging()), causing boot timeouts or
missed doorbells.

On the read side, nve_wait_cmd_completion() polls *fence_addr without
amdgpu_device_invalidate_hdp(adev, NULL) or dma_rmb(), and
nve_v0_5_ring_get_rptr() reads ring_ctx->rptr without READ_ONCE() or HDP
invalidation.

[ ... ]

> +	for (int i =3D 0; i < NVE_SUB_SYSTEM__MAX; i++) {
> +		enum nve_subsystem_type type =3D i;
> +		const char *subsystem_name;
> +		const char *failure;
> +		uint32_t to_add =3D nve_subsys_queues(type, queues) & ~vinst->queues_u=
p;
> +
> +		if (!to_add)
> +			continue;
> +
> +		r =3D nve_v0_5_start_subsystem(vinst, type, to_add, &failure);
> +		if (!r)
> +			continue;
> +
> +		subsystem_name =3D amdgpu_nve_get_subsys_name(type);
> +		dev_err(adev->dev,
> +			"%s subsystem failed to %s (%d); stopping rings for upper-layer escal=
ation\n",
> +			subsystem_name, failure, r);
> +		if (!wake)
> +			nve_v0_5_stop_rings_for_subsystem(vinst, type);
> +		ret =3D r;
> +	}

[Severity: Low]
Should this loop and nve_v0_5_start_subsystem() bail out on -ETIMEDOUT
instead of continuing to poll a hung command queue?

Unlike nve_v0_5_stop(), which stops issuing commands once a command times
out, nve_v0_5_start_subsystem() still submits HW_INIT after
nve_enable_logging() returns -ETIMEDOUT, and this loop keeps iterating
through DSS, ESS, and VPP.  Every multi-subsystem caller aborts the whole
instance on error anyway, so this stacks 3 seconds (or up to 6 seconds
with amdgpu_nvefw_log) of synchronous polling while holding reset_mutex.

[ ... ]

> +static int nve_v0_5_full_gate(struct amdgpu_nve_inst *vinst)
> +{
> +	int ret, r;
> +
> +	lockdep_assert_held(&vinst->reset_mutex);
> +
> +	/* A clock-only gate keeps the queues: skip only when nothing is booted=
. */
> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_GATE && !vinst->subsys_up)
> +		return 0;
> +
> +	ret =3D nve_v0_5_stop(vinst);
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
> +	/* Queues are gone even if power-off failed: next power-on starts cold.=
 */
> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
> +
> +	return ret ? ret : r;
> +}

[Severity: Medium]
Can nve_v0_5_full_gate() call nve_v0_5_stop() while some engine slices are
already powered off on NVE 0.5.1?

During staggered idle gating, amdgpu_nve_idle_release() turns off an idle
slice (such as AMD_NVE_SLICE_ENC while DEC stays busy) via
amdgpu_nve_pg_release() without clearing vinst->subsys_up or
vinst->queues_up.  When the last active slice later goes idle,
nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly without
powering those slices back on first (unlike nve_v0_5_hw_fini()), sending
DISABLE_LOG and REMOVE_QUEUE to a clock-gated subsystem and risking a
1-second stall under reset_mutex and reset_domain->sem.

[ ... ]

> +	ret =3D nve_v0_5_cold_init(vinst);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D nve_v0_5_start(vinst, true, queues);
> +	if (ret) {
> +		nve_v0_5_abort_start(vinst);
> +		return ret;
> +	}

[Severity: High]
Can nve_v0_5_cold_init() race with a concurrent amdgpu_ring_alloc() on a
peer ring during wake-up from idle power-gating?

amdgpu_ring_alloc() sets ring->wptr_old =3D ring->wptr before calling
ring->funcs->begin_use(), which is where vinst->reset_mutex is acquired:

CPU0 (ring q1)                    CPU1 (ring q2)
amdgpu_nve_ring_begin_use()       amdgpu_ring_alloc(&ring[q2])
  lock(reset_mutex)                 ring->wptr_old =3D ring->wptr;
  nve_v0_5_cold_init()              amdgpu_nve_ring_begin_use()
    nve_v0_5_init_ring_ctx(q2)
      ring->wptr =3D 0;  <-- data race on wptr / wptr_old
      ring->wptr_old =3D 0;

Because nve_v0_5_cold_init() resets every active ring's wptr, wptr_old,
and ring buffer without stopping peer schedulers, concurrent multi-queue
wake-up on NVE 0.5.1 (or after a failed reset on NVE 0.5.0) races directly
with amdgpu_ring_alloc() on the other queues.

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Should nve_v0_5_set_pg_state_clk_only() check whether the requested queues
are actually up in vinst->queues_up before returning 0?

If nve_v0_5_reset_queue() fails after clearing BIT(q) from queues_up, it
releases reset_mutex while cur_state is still AMD_PG_STATE_UNGATE.  A
concurrent direct IB test entering amdgpu_nve_ring_begin_use() before
nve_v0_5_reset_instance() takes over will get 0 back here and submit to a
queue that is not added in firmware, causing a timeout.

[ ... ]

> +static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32_t =
inst,
> +				   struct nve_sched_cmd_ring_ctx *ring_ctx)
> +{
> +	struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[inst];
> +	uint32_t fw_off =3D READ_ONCE(ring_ctx->enable_doorbell_offset);
> +	uint32_t mask =3D READ_ONCE(ring_ctx->enable_doorbell_mask);
> +	unsigned long flags;
> +	uint32_t off, val;
> +
> +	if (!fw_off || !mask)
> +		return;
> +
> +	off =3D (fw_off - NVE_FW_DOORBELL_SET_BASE) >> 2;
> +	if (off >=3D NVE_DOORBELL_REGISTERS) {
> +		dev_err_once(adev->dev, "NVE: bad doorbell offset 0x%x\n", fw_off);
> +		return;
> +	}
> +
> +	spin_lock_irqsave(&vinst->doorbell_lock, flags);
> +	val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
> +	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +			    val | mask);
> +	spin_unlock_irqrestore(&vinst->doorbell_lock, flags);
> +}

[Severity: High]
Can RREG32_SOC15_OFFSET() / WREG32_SOC15_OFFSET() sleep here while
vinst->doorbell_lock is held with IRQs disabled?

Under SR-IOV runtime, these non-NO_KIQ accessors route through
amdgpu_device_rreg()/wreg() -> amdgpu_kiq_rreg()/wreg(), which calls
amdgpu_mes_rreg()/wreg() (taking mes->mutex_hidden) or executes msleep(),
causing a sleep-in-atomic bug on every NVE submission.

Separately, doorbell_lock is never acquired in interrupt context, so
disabling local IRQs around a synchronous PCIe MMIO read-modify-write is
unnecessary; converting doorbell_lock to a mutex (or using NO_KIQ
accessors if safe) and caching the validated doorbell offset and mask
after nve_add_queue() would also avoid two uncached VRAM reads per
submission.

[ ... ]

> +	/* Before reset_mutex: a run-job worker can wait for it in begin_use. */
> +	for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +		if (nve_v0_5_queue_active(j))
> +			drm_sched_wqueue_stop(&vinst->ring[j].sched);
> +	}
> +
> +	mutex_lock(&vinst->reset_mutex);
> +
> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
> +	if (r) {
> +		dev_err(adev->dev, "reset: power off failed (%d)\n", r);
> +		goto unlock;
> +	}
> +
> +	r =3D nve_v0_5_cold_init(vinst);
> +	if (r) {
> +		dev_err(adev->dev, "reset: image reload failed (%d)\n", r);
> +		goto unlock;
> +	}
> +
> +	r =3D nve_v0_5_start(vinst, false, NVE_V0_5_ACTIVE_QUEUES);
> +	if (r) {
> +		dev_err(adev->dev, "reset: cold init failed (%d)\n", r);
> +		goto unlock;
> +	}

[Severity: Medium]
Can passing wake =3D false to nve_v0_5_start() while holding
vinst->reset_mutex cause an AB-BA deadlock with sched->work_run_job?

On subsystem failure, wake =3D false calls nve_v0_5_stop_rings_for_subsyste=
m()
-> drm_sched_wqueue_stop() -> cancel_work_sync(&sched->work_run_job) under
vinst->reset_mutex, inverting the lock order from amdgpu_nve_ring_begin_use=
():

CPU0                              CPU1
----                              ----
lock(&vinst->reset_mutex)
                                  work_run_job (running)
cancel_work_sync(work_run_job)
                                  lock(&vinst->reset_mutex)

 *** DEADLOCK ***

CPU0: nve_v0_5_reset_instance() -> nve_v0_5_start(..., false, ...)
      -> nve_v0_5_stop_rings_for_subsystem() -> drm_sched_wqueue_stop()
CPU1: drm_sched_run_job_work() -> amdgpu_job_run() -> amdgpu_ib_schedule()
      -> amdgpu_nve_ring_begin_use()

Because nve_v0_5_reset_instance() does not hold adev->reset_domain->sem,
amdgpu_debugfs_test_ib_show() or PCI resume can call
drm_sched_wqueue_start() while reset_mutex is held (and
drm_sched_run_job_queue() can also enqueue work_run_job across
drm_sched_wqueue_stop()).  Passing wake =3D true avoids the lock inversion
since nve_v0_5_reset_instance() already stops all active rings before
locking and leaves them stopped on error.

> +	/* The queue tests below go through begin_use: take its fast path. */
> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
> +	/* Pairs with smp_load_acquire() of ->gated. */
> +	smp_store_release(&vinst->gated, false);
> +
> +	/* Queues are wiped: fail stale fences before validation IBs signal the=
m. */
> +	for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +		if (nve_v0_5_queue_active(j))
> +			amdgpu_fence_driver_force_completion(&vinst->ring[j], guilty);
> +	}
> +
> +	for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +		/* Skip rings that failed their boot IB test. */
> +		if (!nve_v0_5_queue_active(j) || !vinst->ring[j].sched.ready)
> +			continue;
> +		r =3D nve_v0_5_validate_queue(&vinst->ring[j]);
> +		if (r) {
> +			dev_err(adev->dev, "reset: queue %d validation failed (%d)\n",
> +				j, r);
> +			goto unlock;
> +		}
> +	}
> +
> +unlock:
> +	if (!r) {
> +		for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +			if (nve_v0_5_queue_active(j))
> +				drm_sched_wqueue_start(&vinst->ring[j].sched);
> +		}

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with
amdgpu_debugfs_test_ib_show() on the same rings?

amdgpu_job_timedout() calls amdgpu_ring_reset() without holding
adev->reset_domain->sem, while amdgpu_debugfs_test_ib_show() holds
reset_domain->sem and submits direct IBs bypassing the schedulers:

CPU0 (reset)                      CPU1 (debugfs test_ib)
nve_v0_5_reset_instance()         amdgpu_debugfs_test_ib_show()
  smp_store_release(gated, false)   amdgpu_ib_ring_tests()
  amdgpu_fence_driver_force_...()     amdgpu_nve_ring_begin_use()
  nve_v0_5_validate_queue(ring)       amdgpu_ib_schedule(ring) <-- race

Earlier in nve_v0_5_reset_instance(), WRITE_ONCE(vinst->gated, true) also
leaves cur_state at AMD_PG_STATE_UNGATE without draining submit_cnt[], so
an in-flight direct IB can write into a ring being cleared by
nve_v0_5_cold_init() or ring the doorbell while slices are off; on
success, drm_sched_wqueue_start() also unpauses schedulers while debugfs
holds reset_domain->sem expecting them stopped.  nve_v0_5_reset_queue()
similarly leaves queues_up set during nve_reset_engine() and restores it
before force-completion and validation.

[ ... ]

> +static int nve_v0_5_hw_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int i, r, ret =3D 0;
> +
> +	for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +		struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[i];
> +
> +		amdgpu_nve_cancel_idle_work(vinst);
> +		guard(mutex)(&vinst->reset_mutex);

[Severity: Medium]
Should nve_v0_5_hw_fini() clear ring->sched.ready on active NVE rings?

nve_v0_5_hw_init() sets ring->sched.ready =3D true, but nve_v0_5_hw_fini()
leaves it set.  During shutdown or PCI remove with an open DRM fd, queued
jobs pass the ring->sched.ready check in amdgpu_ib_schedule() and enter
amdgpu_nve_ring_begin_use(), which can trigger post-teardown SMU power-on
and MMIO writes, emit permanently unsignaled fences that leak runtime PM
references, or re-arm idle_work after it was cancelled.

> +		/* The stop commands run with every clock on. */
> +		if (vinst->subsys_up) {
> +			r =3D amdgpu_nve_pg_power_switch_on(vinst, AMD_NVE_SLICE_ALL);
> +			if (r)
> +				dev_err(adev->dev, "NVE[%d]: clock on before stop failed (%d)\n",
> +					vinst->inst, r);
> +		}
> +
> +		r =3D nve_v0_5_full_gate(vinst);

[Severity: Medium]
If amdgpu_nve_pg_power_switch_on() fails on an idle clock-gated instance,
should nve_v0_5_hw_fini() skip nve_v0_5_stop() instead of falling through
into nve_v0_5_full_gate()?

On NVE 0.5.0, idle gating turns off AMD_NVE_SLICE_ALL while leaving
vinst->subsys_up non-zero.  If powering the slices back on fails here,
nve_v0_5_full_gate() calls nve_v0_5_stop() with AMD_NVE_SLICE_BASE still
powered off, tripping WARN_ON_ONCE(!(READ_ONCE(adev->nve.pg.slices) &
AMD_NVE_SLICE_BASE)) in nve_submit_cmd(), accessing unclocked MMIO
registers, stalling up to 1 second, and potentially masking the power-on
error.

[ ... ]

> +static int nve_v0_5_suspend(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int r, i;
> +
> +	/* Do not fail suspend or a GPU reset on a stop error. */
> +	r =3D nve_v0_5_hw_fini(ip_block);
> +	if (r)
> +		dev_warn(adev->dev, "NVE: stop failed (%d), left gated\n", r);
> +
> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		r =3D amdgpu_nve_suspend(ip_block->adev, i);
> +		if (r)
> +			return r;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * nve_v0_5_resume - resume NVE block
> + *
> + * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
> + *
> + * Resume firmware and hw init NVE block
> + */
> +static int nve_v0_5_resume(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int r, i;
> +
> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		r =3D nve_v0_5_cold_init(&adev->nve.inst[i]);
> +		if (r)
> +			return r;
> +	}
> +
> +	return nve_v0_5_hw_init(ip_block);
> +}

[Severity: Medium]
Can stale bits in adev->nve.pg.slices cause nve_v0_5_resume() to skip
powering NVE slices back on after a failed suspend or GPU reset?

When amdgpu_nve_pg_power_switch_off() fails during nve_v0_5_suspend(), it
restores the failed slice bits into adev->nve.pg.slices, while
smu_hw_init() and smu_resume() reset smu->nve_slices.on to 0 across GPU
reset or non-S0ix resume.  Because nve_v0_5_resume() never clears
adev->nve.pg.slices, amdgpu_nve_pg_power_switch_on() sees
(slices & ~pg->slices) =3D=3D 0 and returns without powering NVE on, leaving
NVE unpowered during nve_v0_5_start_boot_sequence().

[ ... ]

> +	memset(&session_buf, 0, sizeof(session_buf));
> +	r =3D amdgpu_ib_get(ring->adev, NULL,
> +			  AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE +
> +			  AMDGPU_GPU_PAGE_SIZE,
> +			  AMDGPU_IB_POOL_DIRECT, &session_buf);
> +	if (r)
> +		return r;
> +
> +	ctx_gpu_addr =3D session_buf.gpu_addr;

[Severity: Medium]
Should ctx_gpu_addr here and sw_ctx_addr in nve_v0_5_enc_ring_test_ib()
use AMDGPU_GPU_PAGE_ALIGN()?

Both functions over-allocate their context buffers by AMDGPU_GPU_PAGE_SIZE
for page alignment, but AMDGPU_IB_POOL_DIRECT only guarantees 256-byte
alignment.  Passing the unaligned gpu_addr risks IB test failures or
misaligned firmware writes into adjacent direct-pool suballocations if
firmware expects 4 KiB page alignment, unlike nve_v0_5_dss_submit_msg()
which aligns ib_msg->gpu_addr.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192156.2354=
487-1-ruijing.dong@amd.com?part=3D6
