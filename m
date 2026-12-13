Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCECA606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYyiUM0W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66E9310E678;
	Sun, 13 Dec 2026 13:35:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 662EB10E678
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:35:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 121AA41855;
 Sun, 13 Dec 2026 13:35:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CECDF1F00936;
 Sun, 13 Dec 2026 13:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797168951;
 bh=V3XbLrwjhSCafX0AuYYRKdPyroeX/bzoKEaKAFR7aug=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UYyiUM0WnWRoubsWbyuXl1g4CwHYMC1t/A9Til38HR/nFeSWuxKYiP0oOVOAe1EuB
 KCzi8SMZjKMNSgidfvCSlfAh9cxO3ZRpH4RK0TnTifi4IryEQdKNgKBldqO1QYfBpA
 EY/YEn7RTloZJAwaBJAccP57Y7AXVinJ3nhxevR4FBISY6jONX0rukIhAWYmRI4Ej9
 /4rXazXAvpNy6b3JirGpIHk1Bq9LVh0Yfd0Pihs07XZffwXLMsT7LN91BgGvGYDkcG
 I3j8FPMUAomL8hv6DC3rzwkGr86zAiYcLWCIpsa22zTE+swEr7u9lr/UteDMtyJppd
 X1dlpUzZ1mrXQ==
Message-ID: <sashiko-outbox-266823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211183129.3936196-7-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:35:50 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/amdgpu: sleep in atomic context in nve_v0_5_ring_doorbell()
- [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released
  slices off
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() ignores slice power-on failure
  before stop
- [Medium] drm/amdgpu: double-free and WB slot 0 corruption on ring init
  fail in nve_v0_5_sw_init()
- [Medium] drm/amdgpu: NVE reset races with direct IB tests and PCI
  error recovery
- [Medium] drm/amdgpu: nve_v0_5_cold_init() races with peer ring emit
  after ungate failure
- [Low] drm/amdgpu: missing cpu_to_le32() in NVE encode and VPP IB tests
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
  vinst->queues_up
- [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after
  -ETIMEDOUT
- [Low] drm/amdgpu: unaligned context buffers over-allocated in NVE v0.5
  IB tests
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
--

commit e2a11651468978ef83650e977b0110676ea0d7e1
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power
gating, reset handling, ring buffer and firmware queue helpers, and the
per-engine IB tests.  It also registers the NVE IP block type and IH
client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..fd843f1ca532a
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
> @@ -0,0 +1,2088 @@

[ ... ]

> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;
> +	if (ring->wptr_cpu_addr)
> +		*ring->wptr_cpu_addr =3D 0;
> +	amdgpu_ring_clear_ring(ring);
> +}
> +
> +static void nve_v0_5_init_inst_ctx(struct amdgpu_device *adev, int insta=
nce)
> +{
> +	struct amdgpu_nve_inst *nve =3D adev->nve.inst + instance;
> +
> +	for (int i =3D 0; i < NVE_QUEUE_TYPE__MAX; ++i) {
> +		nve->rb_frame_start_wptr[i] =3D 0;
> +
> +		if (nve_v0_5_queue_active(i))
> +			nve_v0_5_init_ring_ctx(nve, i);
> +	}

[Severity: Low]
Can nve_v0_5_init_ring_ctx() race with amdgpu_ring_alloc() on a peer queue
during wake-up from idle power-gating?

On NVE 0.5.1, each active queue has its own scheduler workqueue.  When one
queue wakes a gated instance via nve_v0_5_cold_init(),
nve_v0_5_init_inst_ctx() zeroes ring->wptr and ring->wptr_old for every
active queue while a peer queue can enter amdgpu_ring_alloc() before
begin_use() acquires vinst->reset_mutex:

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_ib_schedule()
  amdgpu_nve_ring_begin_use()
    mutex_lock(&vinst->reset_mutex)
    nve_v0_5_cold_init()
      nve_v0_5_init_inst_ctx()
        nve_v0_5_init_ring_ctx(q2)
                                  amdgpu_ib_schedule()
                                    amdgpu_ring_alloc()
          ring->wptr =3D 0;             ring->wptr_old =3D ring->wptr; <-- =
race
          ring->wptr_old =3D 0;
                                      ring->funcs->begin_use()

This causes a data race on ring->wptr and ring->wptr_old under KCSAN,
though wptr_old is not read on NVE rings.  Initializing each queue's ring
context lazily when that queue is added would avoid touching peer rings.

[ ... ]

> +			r =3D amdgpu_ring_init(adev, ring, 512, &adev->nve.irq, i,
> +					     AMDGPU_RING_PRIO_DEFAULT,
> +					     &adev->nve.inst[i].sched_score);
> +			if (r) {
> +				amdgpu_nve_sw_fini(adev, i);
> +				goto err_fini;
> +			}

[Severity: Medium]
Can calling amdgpu_nve_sw_fini(adev, i) on an amdgpu_ring_init() failure
double free ring->ring_backup and corrupt writeback slot 0?

amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] before
allocating writeback slots, ring->ring_backup, and the ring BO.  Because
amdgpu_nve_sw_fini() runs amdgpu_ring_fini() on every ring slot in the
instance, the partially initialized failed ring passes the guard in
amdgpu_ring_fini().

If amdgpu_bo_create_kernel() fails, amdgpu_ring_init() frees
ring->ring_backup without clearing it to NULL, so amdgpu_ring_fini() frees
it a second time.  If an earlier step in amdgpu_ring_init() fails, zeroed
*_offs fields cause amdgpu_ring_fini() to clear bit 0 in adev->wb.used.
In addition, amdgpu_nve_sw_fini() releases adev->nve.fw after
amdgpu_nve_setup_ucode() already stored it in
adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw, leaving a dangling pointer.

[ ... ]

> +	if (!(vinst->subsys_up & BIT(type))) {
> +		r =3D nve_enable_logging(vinst, type);
> +		if (r)
> +			dev_err(adev->dev, "Failed to enable logging for subsystem[%d]!\n",
> +				type);
> +
> +		r =3D nve_boot_subsystem(vinst, type);
> +		if (r) {
> +			*failure =3D "boot";
> +			return r;
> +		}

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
> +		if (stop_rings)
> +			nve_v0_5_stop_rings_for_subsystem(vinst, type);
> +		ret =3D r;
> +	}

[Severity: Low]
Should nve_v0_5_start_subsystem() and nve_v0_5_start_boot_sequence() bail
out once the scheduler command queue returns -ETIMEDOUT?

Unlike nve_v0_5_stop(), which stops issuing commands after a timeout, both
functions keep polling the hung command queue across the remaining
subsystems.  Because multi-subsystem callers like nve_v0_5_reset_instance()
immediately abort and power off the instance on any error, this stacks 3 to
6 seconds of synchronous timeouts while holding vinst->reset_mutex.

[ ... ]

> +	/* A clock-only gate keeps the queues: skip only when nothing is booted=
. */
> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_GATE && !vinst->subsys_up)
> +		return 0;
> +
> +	ret =3D nve_v0_5_stop(vinst);
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);

[Severity: Medium]
Can nve_v0_5_full_gate() call nve_v0_5_stop() while ENC or DEC slices are
already powered off?

On NVE 0.5.1, when one slice idles past AMDGPU_NVE_GATE_DELAY before the
other, amdgpu_nve_idle_release() powers off the idle slice via
amdgpu_nve_pg_release() while leaving its bits set in vinst->subsys_up and
vinst->queues_up.  When the remaining slice later idles,
nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly without
powering the released slice back on, unlike nve_v0_5_hw_fini().

Running NVE_SCHED_CMD__DISABLE_LOG or NVE_SCHED_CMD__REMOVE_QUEUE with a
slice unclocked can stall nve_v0_5_stop() for NVE_WAIT_COMPLETION while
holding vinst->reset_mutex and adev->reset_domain->sem, blocking NVE
submissions and GPU reset.  Powering on AMD_NVE_SLICE_ALL before calling
nve_v0_5_stop() when vinst->subsys_up is non-zero would keep the idle path
consistent with nve_v0_5_hw_fini().

[ ... ]

> +	ret =3D nve_v0_5_cold_init(vinst);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D nve_v0_5_start(vinst, false, queues);
> +	if (ret) {
> +		nve_v0_5_abort_start(vinst);
> +		return ret;
> +	}

[Severity: Medium]
Can nve_v0_5_cold_init() wipe a peer ring that is still emitting a job
after an ungate failure?

Because amdgpu_nve_ring_begin_use() returns void, if
set_pg_state(AMD_PG_STATE_UNGATE) fails on queue q1, begin_use() releases
vinst->reset_mutex with vinst->gated still true and amdgpu_ib_schedule()
continues writing packets to ring[q1].  A concurrent submission on peer
queue q2 then enters nve_v0_5_cold_init() without checking peer
submit_cnt[], zeroing context.cpu_addr and resetting ring[q1]:

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_nve_ring_begin_use()
  set_pg_state(UNGATE) -> err
  mutex_unlock(&vinst->reset_mutex)
amdgpu_ib_schedule()
  writes packets to ring[q1]
                                  amdgpu_nve_ring_begin_use()
                                    mutex_lock(&vinst->reset_mutex)
                                    nve_v0_5_cold_init()
                                      zeroes ring[q1] & ring_ctx[q1]
                                      <-- corrupts in-flight frame
  nve_v0_5_close_frame()
  nve_v0_5_ring_set_wptr()

Zeroing ring[q1].wptr mid-frame trips WARN_ON_ONCE(total_dw >
NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and if CPU1 finishes ungating
before CPU0 reaches nve_v0_5_ring_set_wptr(), CPU0 rings the doorbell on a
torn frame.

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Should nve_v0_5_set_pg_state_clk_only() check (queues & ~vinst->queues_up)
when cur_state is AMD_PG_STATE_UNGATE, as nve_v0_5_set_pg_state_full()
does?

If nve_v0_5_reset_queue() fails after clearing BIT(q) from
vinst->queues_up, it releases vinst->reset_mutex while cur_state stays
AMD_PG_STATE_UNGATE.  Before the fallback nve_v0_5_reset_instance() runs,
a concurrent direct IB test entering amdgpu_nve_ring_begin_use() gets 0
here and submits to a queue that is not registered with firmware, causing
that IB to time out.

[ ... ]

> +	spin_lock_irqsave(&vinst->doorbell_lock, flags);
> +	val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
> +	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +			    val | mask);
> +	spin_unlock_irqrestore(&vinst->doorbell_lock, flags);

[Severity: High]
Can these register accesses sleep while holding vinst->doorbell_lock with
interrupts disabled under SR-IOV runtime?

RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET() do not pass
AMDGPU_REGS_NO_KIQ, so when amdgpu_sriov_runtime(adev) is true the call
chain goes through amdgpu_device_rreg() -> amdgpu_kiq_rreg(), which either
calls amdgpu_mes_rreg() (acquiring mes->mutex_hidden) or invokes
might_sleep() and msleep() in process context.  vinst->doorbell_lock is
never acquired in interrupt context, so either using
RREG32_NO_KIQ()/WREG32_NO_KIQ() or converting doorbell_lock to a mutex
would avoid sleeping in atomic context.

[ ... ]

> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);

[ ... ]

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

[ ... ]

> +unlock:
> +	if (!r) {
> +		for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +			if (nve_v0_5_queue_active(j))
> +				drm_sched_wqueue_start(&vinst->ring[j].sched);
> +		}
> +	} else {

[ ... ]

> +	r =3D nve_reset_engine(vinst, amdgpu_nve_queue_info[q].reset_target);
> +	if (r)
> +		return r;
> +
> +	WRITE_ONCE(vinst->queues_up, vinst->queues_up & ~BIT(q));
> +	r =3D nve_v0_5_remove_queue(vinst, q);
> +	if (r)
> +		return r;
> +
> +	nve_v0_5_init_ring_ctx(vinst, q);
> +	r =3D nve_add_queue(vinst, q, 0);
> +	if (r)
> +		return r;
> +	WRITE_ONCE(vinst->queues_up, vinst->queues_up | BIT(q));
> +
> +	amdgpu_fence_driver_force_completion(ring, guilty);
> +
> +	return nve_v0_5_validate_queue(ring);

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with direct
IB tests in amdgpu_debugfs_test_ib_show() and PCI error recovery?

amdgpu_job_timedout() invokes amdgpu_ring_reset() without holding
adev->reset_domain->sem, whereas amdgpu_debugfs_test_ib_show() and
amdgpu_pci_error_detected() hold it for write and expect schedulers to stay
stopped.  In nve_v0_5_reset_instance(), setting vinst->gated does not drain
in-flight submit_cnt[] or change cur_state before powering off and zeroing
the rings, and vinst->gated is cleared before force-completion and
validation:

CPU0 (job timeout)                CPU1 (debugfs test_ib)
amdgpu_job_timedout()             down_write(&adev->reset_domain->sem)
  nve_v0_5_reset_instance()       drm_sched_wqueue_stop()
    WRITE_ONCE(vinst->gated, true)
    ...                           amdgpu_ib_ring_tests()
    smp_store_release(gated, 0)     amdgpu_nve_ring_begin_use()
                                      takes lockless fast path
    force_completion()              writes to resetting ring <-- race
    nve_v0_5_validate_queue()       concurrent ring access   <-- race
    drm_sched_wqueue_start()      <-- unparks schedulers under write lock

Similarly, nve_v0_5_reset_queue() leaves BIT(q) set during
nve_reset_engine() and restores BIT(q) before force-completion and
validation.  On success, nve_v0_5_reset_instance() also calls
drm_sched_wqueue_start() on all active rings without checking sched.ready,
which unparks rings that failed boot IB tests or were stopped by
reset_domain->sem holders.

[ ... ]

> +		/* The stop commands run with every clock on. */
> +		if (vinst->subsys_up) {
> +			r =3D amdgpu_nve_pg_power_switch_on(vinst, AMD_NVE_SLICE_ALL);
> +			if (r)
> +				dev_err(adev->dev, "NVE[%d]: clock on before stop failed (%d)\n",
> +					vinst->inst, r);
> +		}
> +
> +		r =3D nve_v0_5_full_gate(vinst);
> +		if (r && !ret)
> +			ret =3D r;

[Severity: Medium]
If amdgpu_nve_pg_power_switch_on() fails here, should nve_v0_5_hw_fini()
preserve the error and skip nve_v0_5_stop()?

Right now, r is overwritten by nve_v0_5_full_gate(), which still calls
nve_v0_5_stop() with the slices powered off.  On a clock-only-gated NVE
0.5.0 instance where vinst->subsys_up is still set and AMD_NVE_SLICE_BASE
is off, this runs unclocked MMIO accesses, trips WARN_ON_ONCE in
nve_submit_cmd(), and stalls up to NVE_WAIT_COMPLETION; if
nve_v0_5_full_gate() returns 0, the power-on error is also masked.

[ ... ]

> +	r =3D amdgpu_ib_get(ring->adev, NULL,
> +			  AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE +
> +			  AMDGPU_GPU_PAGE_SIZE,
> +			  AMDGPU_IB_POOL_DIRECT, &session_buf);
> +	if (r)
> +		return r;
> +
> +	ctx_gpu_addr =3D session_buf.gpu_addr;

[ ... ]

> +	r =3D amdgpu_ib_get(adev, NULL,
> +			  AMDGPU_NVE_ENC_CONTEXT_BUF_SIZE +
> +			  AMDGPU_GPU_PAGE_SIZE,
> +			  AMDGPU_IB_POOL_DIRECT, &sw_ctx_buf);
> +	if (r)
> +		return r;
> +
> +	sw_ctx_addr =3D sw_ctx_buf.gpu_addr;

[Severity: Low]
Should ctx_gpu_addr and sw_ctx_addr be aligned with AMDGPU_GPU_PAGE_ALIGN()
to match the extra AMDGPU_GPU_PAGE_SIZE allocated for both buffers?

AMDGPU_IB_POOL_DIRECT only guarantees 256-byte alignment.  If firmware
requires 4 KiB alignment as the extra page suggests, passing the raw
gpu_addr can fail the IB test or overwrite adjacent direct-pool
suballocations; if 256-byte alignment is sufficient, the extra
AMDGPU_GPU_PAGE_SIZE on both buffers is unused padding in the 512 KiB
direct pool.

[ ... ]

> +	/* SESSION_PACKAGE: {size, type, sw_ctx_hi, sw_ctx_lo, version, fresh} =
*/
> +	*ptr++ =3D 24;
> +	*ptr++ =3D NVE_ENC_IB_PARAM__SESSION_PACKAGE;
> +	*ptr++ =3D upper_32_bits(sw_ctx_addr);
> +	*ptr++ =3D lower_32_bits(sw_ctx_addr);
> +	*ptr++ =3D NVE_ENC_IB_INTERFACE_VERSION;
> +	*ptr++ =3D 1;					/* is_fresh_session */

[ ... ]

> +	*ptr++ =3D 2 * 4; /* 2 dw */
> +	*ptr++ =3D NVE_VPP_INVALID_IB_TYPE;

[Severity: Low]
Should the dwords written to ib->ptr in nve_v0_5_enc_ring_test_ib() and
nve_v0_5_vpp_video_ring_test_ib() use cpu_to_le32() like the DSS IB test
above?

Without cpu_to_le32(), big-endian hosts write byte-swapped headers and
addresses into the DMA IB buffer, causing the encoder and VPP IB tests to
fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183129.3936=
196-1-ruijing.dong@amd.com?part=3D6
