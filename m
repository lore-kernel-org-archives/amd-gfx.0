Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDC2606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWf4YoZL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E87B710E0C1;
	Thu, 10 Dec 2026 04:58:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E88810ED2D
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:58:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 75A6560617;
 Thu, 10 Dec 2026 04:58:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FFD81F0092B;
 Thu, 10 Dec 2026 04:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878685;
 bh=2qY0tIBR/eSny/LDTFbtSHlz74F4wtBJMy58K4cgnxg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PWf4YoZLOyODATc/4v9OL6ycqWEDcTPztxLjK3LqcoCbDxO4VhC3arsY1y30cQ8LN
 j5f956xtGFW7LAVnOz/uo4TtbCTgjMgBPdKIO7V1eRI4WruboJuLF2Jwg77x82QIlO
 eZCiesxoDgQugOvarWrYDeBcF1AeLCTjHiCQenIitG3LQI6rfabmZuJeBPCUZX1ERk
 pFZpyxHO2QoaByMQ5iweFVj5K5Rq28XrOspbaFyt3hKjaWo4Fvl3/oOeWUDpL6G3rM
 wM7gfouCyBi7KSBJs2V9mXbEV1WHTUm7ZBLUNCwThquPuU6OEHL+ReNgJcqgYNrwZz
 brfF7EyXo5d2A==
Message-ID: <sashiko-outbox-260215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210042743.1253273-7-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
 <20261210042743.1253273-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:58:04 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/amdgpu: sleep in atomic in nve_v0_5_ring_doorbell()
- [High] drm/amdgpu: nve_v0_5_cold_init() races with peer ring submit
- [High] drm/amdgpu: missing HDP flushes for VRAM-backed NVE v0.5
  context BO
- [Medium] drm/amdgpu: missing GPU page alignment in NVE DSS/ENC IB
  tests
- [Medium] drm/amdgpu: resource leaks on error paths in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failure
- [Medium] drm/amdgpu: nve_v0_5_full_gate() stops subsystems with slices
  powered off
- [Medium] drm/amdgpu: NVE reset races with debugfs direct IB tests
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() leaves ring->sched.ready set
- [Medium] drm/amdgpu: leak of NVE firmware and pg.lock on init failure
- [Medium] drm/amdgpu: NVE reset AB-BA deadlock and concurrent ring race
- [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with gated slice
  clocks
- [Low] drm/amdgpu: NVE MMIO waits treat U32_MAX reads as success
--

commit 6a0d049f5d9b162b4307bc433e878f0ea6e7b343
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power
sequencing, ring buffer and firmware command queue helpers, reset paths,
and per-engine IB tests. It also registers the NVE IP block type and
interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..5dfd4f9163169
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
> @@ -0,0 +1,2019 @@

[ ... ]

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
Can this leak adev->nve.fw and leave adev->nve.pg.lock undestroyed if
driver initialization fails before nve_v0_5_sw_init() completes?

If amdgpu_nve_early_init() fails, nve_v0_5_early_init() returns without
calling amdgpu_nve_pg_fini(adev). If nve_v0_5_early_init() succeeds and
a later step fails before nve_v0_5_sw_init() finishes, status.sw stays
false so amdgpu_device_ip_fini() skips nve_v0_5_sw_fini(), and
nve_v0_5_ip_funcs has no early_fini callback to release adev->nve.fw or
destroy adev->nve.pg.lock.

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
Do these error returns leak the kernel BOs, bounce buffers, rings, and
firmware allocated for earlier queues and instances?

When nve_v0_5_sw_init() returns an error, amdgpu_device_ip_init() never
sets status.sw to true, so amdgpu_device_ip_fini() skips
nve_v0_5_sw_fini(). Unwinding via amdgpu_nve_sw_fini() and
amdgpu_nve_pg_fini() on failure would avoid leaving pinned kernel BOs
and partially initialized rings behind during teardown.

[ ... ]

> +	while (!(RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1) &
> +		 NVE_SCHED_CMDQ_STATUS1_READY) && timeout--)
> +		usleep_range(1000, 2000);

[Severity: Low]
Will an all-ones MMIO read (U32_MAX) on a lost PCIe link or hot-unplug
make this loop exit immediately and report success?

Unlike nve_wait_sss_boot(), neither nve_init_cmd_queue(),
nve_wait_sss_log_status(), nor nve_disable_sss_logging() checks for
U32_MAX before testing status bits, so a dead read satisfies
NVE_SCHED_CMDQ_STATUS1_READY, status_mask, or NVE_LOG_CONFIG_READY and
returns 0 instead of -EIO.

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
Are mb() and amdgpu_device_flush_hdp(adev, NULL) missing before the MMIO
kicks for the VRAM-backed context BO?

amdgpu_nve_sw_init() allocates vinst->context.vcpu_bo with
AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT, which places it in
CPU-visible VRAM. On discrete GPUs, passthrough APUs, or non-x86_64
hosts, CPU writes to pcmd here, to *ctrl->fence_cpu_addr in
nve_init_cmd_queue(), to the log headers before nve_enable_logging(),
and to ring_ctx->wptr in nve_v0_5_ring_set_wptr() can remain in the HDP
write buffer when the MMIO kick reaches NVE firmware, causing command
timeouts or hung jobs.

Also, nve_v0_5_ring_get_rptr() reads firmware-updated ring_ctx->rptr
without READ_ONCE(). Moving context.vcpu_bo to AMDGPU_GEM_DOMAIN_GTT
(if firmware permits) or flushing HDP before the MMIO kicks would avoid
this.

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

[Severity: Medium]
Does nve_v0_5_full_gate() call nve_v0_5_stop() while some engine slices
are already powered off?

When both DEC and ENC have been booted on NVE 0.5.1 and one slice idles
out first, amdgpu_nve_idle_release() powers that slice off via
amdgpu_nve_pg_release() while leaving its subsystem in vinst->subsys_up
and its queue in vinst->queues_up. When the remaining slice later idles
out, nve_v0_5_full_gate() sends DISABLE_LOG and REMOVE_QUEUE for the
powered-off slice without turning it back on first, risking stop errors
or a 1-second timeout under vinst->reset_mutex.

[ ... ]

> +	if (state =3D=3D AMD_PG_STATE_GATE)
> +		return nve_v0_5_full_gate(vinst);

[Severity: Medium]
Should the idle AMD_PG_STATE_GATE path turn on the clocks for booted
slices before nve_v0_5_full_gate() runs nve_v0_5_stop()?

nve_v0_5_hw_fini() powers on AMD_NVE_SLICE_ALL before calling
nve_v0_5_full_gate() because the stop commands require every clock on,
but nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly
after amdgpu_nve_idle_release() may have gated AMD_NVE_SLICE_DEC or
AMD_NVE_SLICE_ENC. Moving the pre-stop slice clock enable into
nve_v0_5_full_gate() when vinst->subsys_up is non-zero would keep both
paths consistent and avoid stalling under reset_mutex and
reset_domain->sem.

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
Can nve_v0_5_cold_init() corrupt a peer queue's ring state and context
BO while another NVE scheduler is submitting a job?

Each active NVE queue has its own drm_gpu_scheduler whose run_job worker
runs amdgpu_ring_alloc() concurrently. amdgpu_ring_alloc() reads
ring->wptr and writes ring->wptr_old before calling begin_use(), and
begin_use() returns void so a failed power-on still falls through into
amdgpu_ib_schedule():

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_ring_alloc(&ring[q1])      amdgpu_ring_alloc(&ring[q2])
  begin_use()                       ring[q2].wptr_old =3D ring[q2].wptr
    lock(&vinst->reset_mutex)       begin_use() -> set_pg_state() fails
    nve_v0_5_cold_init()            amdgpu_ib_schedule(&ring[q2])
      memset_io(context, 0)           writes ring[q2].ring[] / wptr
      nve_v0_5_init_ring_ctx(q2)      <-- concurrent ring/ctx corruption
        ring[q2].wptr =3D 0
        amdgpu_ring_clear_ring()

Even without a power-on failure, nve_v0_5_init_ring_ctx() resets
ring->wptr and ring->wptr_old for every active queue without stopping
peer schedulers, racing with amdgpu_ring_alloc() on concurrent wake-ups.

[ ... ]

> +	spin_lock_irqsave(&vinst->doorbell_lock, flags);
> +	val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
> +	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +			    val | mask);
> +	spin_unlock_irqrestore(&vinst->doorbell_lock, flags);

[Severity: High]
Can RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET() sleep while
vinst->doorbell_lock is held with IRQs disabled?

Both macros pass acc_flags =3D 0 (without AMDGPU_REGS_NO_KIQ). When
amdgpu_sriov_runtime(adev) is true, amdgpu_device_rreg() and
amdgpu_device_wreg() route through amdgpu_kiq_rreg()/amdgpu_kiq_wreg(),
which either takes mes->mutex_hidden via amdgpu_mes_rreg() or calls
might_sleep()/msleep() in process context. Using NO_KIQ accessors under
the spinlock or replacing doorbell_lock with a mutex would avoid
sleeping in atomic context.

[ ... ]

> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);

[Severity: Medium]
Can nve_v0_5_reset_instance() power off NVE and zero the context BO and
ring buffers while a debugfs direct IB test is mid-submission?

amdgpu_job_timedout() calls amdgpu_ring_reset() without holding
adev->reset_domain->sem, so amdgpu_debugfs_test_ib_show() can run
amdgpu_ib_ring_tests() concurrently. Setting vinst->gated does not drain
in-flight vinst->submit_cnt[] or change vinst->cur_state from
AMD_PG_STATE_UNGATE:

CPU0 (timeout reset)              CPU1 (debugfs test_ib)
nve_v0_5_reset_instance()         amdgpu_ib_ring_tests()
                                    amdgpu_nve_ring_begin_use()
                                      fast path (gated =3D=3D false)
  WRITE_ONCE(vinst->gated, true)
  pg_power_switch_off(SLICE_ALL)
  nve_v0_5_cold_init()
    memset_io(context, 0)           writes ring[] / ring_ctx->wptr
    amdgpu_ring_clear_ring()        nve_v0_5_ring_set_wptr()
                                      cur_state =3D=3D UNGATE
                                      ring_doorbell() <-- slices off

On success, nve_v0_5_reset_instance() also calls
drm_sched_wqueue_start() on all active rings (even those with
sched.ready =3D=3D false) while amdgpu_debugfs_test_ib_show() expects them
stopped.

[ ... ]

> +	r =3D nve_v0_5_start(vinst, false, NVE_V0_5_ACTIVE_QUEUES);
> +	if (r) {
> +		dev_err(adev->dev, "reset: cold init failed (%d)\n", r);
> +		goto unlock;
> +	}
> +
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

[Severity: Medium]
Can passing wake =3D false to nve_v0_5_start() while holding
vinst->reset_mutex cause an ABBA deadlock with work_run_job?

When a subsystem fails to start, nve_v0_5_start_boot_sequence() calls
nve_v0_5_stop_rings_for_subsystem() -> drm_sched_wqueue_stop() ->
cancel_work_sync(&sched->work_run_job) under vinst->reset_mutex. Because
nve_v0_5_reset_instance() does not hold adev->reset_domain->sem,
amdgpu_debugfs_test_ib_show() or PCI recovery can restart work_run_job
(or a concurrent submission can queue it after cancel_work_sync() in
drm_sched_run_job_queue()):

CPU0                              CPU1
----                              ----
lock(&vinst->reset_mutex)
                                  work_run_job (sched->work_run_job)
                                  lock(&vinst->reset_mutex)
cancel_work_sync(&work_run_job)

 *** DEADLOCK ***

CPU0: nve_v0_5_reset_instance() -> nve_v0_5_start(..., false, ...)
      -> nve_v0_5_stop_rings_for_subsystem() -> drm_sched_wqueue_stop()
CPU1: drm_sched_run_job_work() -> amdgpu_nve_ring_begin_use()

All active rings were already stopped before taking reset_mutex, so
passing wake =3D true here avoids the inversion.

Also, clearing vinst->gated before amdgpu_fence_driver_force_completion()
and nve_v0_5_validate_queue() (and keeping BIT(q) set in queues_up during
nve_reset_engine() and before validation in nve_v0_5_reset_queue()) opens
the lockless begin_use() fast path to concurrent direct IB tests on the
same ring.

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
Should nve_v0_5_hw_fini() clear ring->sched.ready for the active NVE
rings?

nve_v0_5_hw_init() sets ring->sched.ready =3D true, but nve_v0_5_hw_fini()
leaves it set until amdgpu_ring_fini() runs in sw_fini. During shutdown
or PCI remove with queued NVE jobs, amdgpu_ib_schedule() still passes
its readiness check and calls amdgpu_nve_ring_begin_use(), which can
re-power NVE and access SMU/PSP/MMIO after NVE teardown or re-arm
vinst->idle_work after it was cancelled.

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
If amdgpu_nve_pg_power_switch_on() fails here, does falling through into
nve_v0_5_full_gate() issue stop commands while AMD_NVE_SLICE_BASE is off?

On an idle clock-gated NVE 0.5.0 instance, adev->nve.pg.slices is 0
while vinst->subsys_up is still non-zero. Proceeding into
nve_v0_5_stop() triggers the WARN_ON_ONCE in nve_submit_cmd(), accesses
MMIO on an unclocked block, stalls up to NVE_WAIT_COMPLETION, and can
drop the power-on error if nve_v0_5_full_gate() returns 0.

[ ... ]

> +	r =3D amdgpu_ib_get(ring->adev, NULL,
> +			  AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE +
> +			  AMDGPU_GPU_PAGE_SIZE,
> +			  AMDGPU_IB_POOL_DIRECT, &session_buf);
> +	if (r)
> +		return r;
> +
> +	ctx_gpu_addr =3D session_buf.gpu_addr;

[Severity: Medium]
Should ctx_gpu_addr apply AMDGPU_GPU_PAGE_ALIGN(session_buf.gpu_addr)
here, and AMDGPU_GPU_PAGE_ALIGN(sw_ctx_buf.gpu_addr) in
nve_v0_5_enc_ring_test_ib()?

Both tests over-allocate by AMDGPU_GPU_PAGE_SIZE, but
AMDGPU_IB_POOL_DIRECT only guarantees 256-byte alignment in
amdgpu_sa_bo_manager_init(), so passing the raw gpu_addr gives firmware
a non-4KB-aligned address (unlike nve_v0_5_dss_submit_msg()) and risks
failing the IB tests or misaligned DMA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042743.1253=
273-1-ruijing.dong@amd.com?part=3D6
