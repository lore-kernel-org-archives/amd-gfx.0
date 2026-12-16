Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2901606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 19:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRGxQaVu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 214D010EE5E;
	Wed, 16 Dec 2026 19:14:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52F7C10EE5E
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 19:14:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 14CB34128C;
 Wed, 16 Dec 2026 19:14:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13B81F01562;
 Wed, 16 Dec 2026 19:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797448477;
 bh=IAsFYkARpTEz67eYT+twog35rciyUuCfaMyL2JHDskQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GRGxQaVuZLEjGZMrTZkSbzsiVm0DivWS70LFomvhNKfHdAyB8qlq7DRLf88rbmZPO
 Fo218BYlXN9RtrctXKCgOS2FJjc53ToTzrSxH3rAV/kJnyvFWIA9bdf+BOJjrkOX91
 bdoPInhzslaw4gQJ1ogH4ZMjnNISymm3JmDO6G2/OhlI4Ln8kdDrPAEVHCLDb5kbeQ
 OCF4IysHULOj+ja4pvz1Wi4Qp/yGwNn3NXrE9jbPrhMSZiGpp7vBn0g4Pe3Q8KALCH
 2ryNmu5nNgYWE9/Y8D8HMtsvnYqom0+w4qyeLOhuQSgk07N+lTtsxS7IWpxA68Zgk4
 Y0QaXxngMhqCQ==
Message-ID: <sashiko-outbox-273724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216184643.262366-7-ruijing.dong@amd.com>
References: <20261216184643.262366-1-ruijing.dong@amd.com>
 <20261216184643.262366-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:14:36 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] drm/amdgpu: nve_v0_5_stop() runs unclocked MMIO/cmds after
  power-on fail
- [Medium] drm/amdgpu: double-free and WB slot 0 corruption in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: NVE ring/instance resets race with debugfs
  test_ib and PCI AER
- [Medium] drm/amdgpu: in-flight drm_sched workers race with
  nve_v0_5_hw_fini()
- [Medium] drm/amdgpu: nve_v0_5_cold_init() wipes peer ring after ungate
  failure
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  deadlock
- [Medium] drm/amdgpu: NVE v0.5 omits SR-IOV VF guard and late reinit
  handling
- [Low] drm/amdgpu: missing fw->size bounds check in
  amdgpu_nve_early_init()
- [Low] drm/amdgpu: nve_v0_5_resume() leaves sched.ready true on
  cold_init() fail
- [Low] drm/amdgpu: missing U32_MAX disconnect guard in
  nve_check_cmdq_errors()
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
- [Low] drm/amdgpu: missing little-endian conversions in NVE v0.5 DMA
  structs
- [Low] drm/amdgpu: duplicate SOC15_IH_CLIENTID_NVE alias instead of SOC
  v2.1 ID
--

commit 9f38d2e287c489bd6d1fc17f4449c508b4de3ffc
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This patch adds the NVE v0.5 IP block driver, covering firmware boot and
queue management, power-gating and reset sequences, per-engine ring
callbacks, and decode/encode/JPEG/VPP IB tests, along with the NVE IP
block type and IH client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..6e30538f7e6bb
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +static int nve_v0_5_early_init(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int i, r;
> +
> +	if (adev->firmware.load_type !=3D AMDGPU_FW_LOAD_PSP) {
> +		dev_warn(adev->dev, "NVE needs PSP firmware loading, disabled\n");
> +		adev->nve.num_inst =3D 0;
> +		return -ENOENT;
> +	}

[Severity: Medium]
Should this also disable NVE on SR-IOV VFs, or is VF FLR recovery meant to
be supported here?

On an SR-IOV VF, amdgpu_device_reset_sriov() clears status.hw for every IP
block and then runs amdgpu_device_ip_reinit_late_sriov(), whose ip_order[]
omits AMD_IP_BLOCK_TYPE_NVE.  NVE is never re-initialized after FLR while
its rings stay marked sched.ready, so the following amdgpu_ib_ring_tests()
times out on unbooted hardware and later suspend and hw_fini passes skip
NVE because status.hw remains false.

Even if AMD_IP_BLOCK_TYPE_NVE were added to ip_order[], late reinit calls
hw_init() rather than resume(), and nve_v0_5_hw_init() calls nve_v0_5_start=
()
without clearing stale subsys_up and queues_up first.  nve_v0_5_sw_init()
also sets AMDGPU_RESET_TYPE_PER_QUEUE unconditionally instead of gating it
on !amdgpu_sriov_vf(adev).

[ ... ]

> +	for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +		adev->nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;
> +		r =3D amdgpu_nve_early_init(adev, i);
> +		if (r)
> +			return r;
> +	}

[Severity: Low]
Can amdgpu_nve_early_init() read past adev->nve.fw->data if the firmware
file is truncated?

amdgpu_ucode_validate() only checks that fw->size equals hdr->size_bytes,
not that fw->size covers sizeof(struct common_firmware_header) or
sizeof(struct nve_firmware_header_v1_0).  A short firmware image whose
size_bytes matches its file length causes amdgpu_nve_early_init() to read
fw_hdr->header_version_major and the four nve_fw_bin_desc entries out of
bounds.

[ ... ]

> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;
> +	if (ring->wptr_cpu_addr)
> +		*ring->wptr_cpu_addr =3D 0;
> +	amdgpu_ring_clear_ring(ring);
> +}

[Severity: Low]
Is there a data race on ring->wptr and ring->wptr_old when one queue wakes
a gated instance while a peer queue enters amdgpu_ring_alloc()?

When queue q1 runs nve_v0_5_cold_init() -> nve_v0_5_init_inst_ctx(), it
resets ring->wptr and ring->wptr_old for every active queue under
vinst->reset_mutex.  At the same time, peer queue q2 runs
amdgpu_ring_alloc(), which reads ring->wptr and writes ring->wptr_old
before calling begin_use() where vinst->reset_mutex is acquired:

CPU0 (q1 scheduler)               CPU1 (q2 scheduler)
amdgpu_nve_ring_begin_use()
  mutex_lock(&vinst->reset_mutex)
  nve_v0_5_cold_init()
    nve_v0_5_init_ring_ctx(q2)    amdgpu_ring_alloc(q2)
      ring->wptr =3D 0;               ring->wptr_old =3D ring->wptr;
      ring->wptr_old =3D 0;  <-- data race

This triggers KCSAN splats and can leave ring->wptr_old inconsistent with
ring->wptr.

[ ... ]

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
> +			if (r) {
> +				amdgpu_nve_sw_fini(adev, i);
> +				goto err_fini;
> +			}
> +		}

[Severity: Medium]
Can an amdgpu_ring_init() failure here double free ring->ring_backup and
corrupt writeback slot 0?

amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] early and
leaves them populated on error, so amdgpu_nve_sw_fini() ->
amdgpu_ring_fini() does not skip the failed ring.  If
amdgpu_bo_create_kernel() fails, amdgpu_ring_init() frees ring->ring_backup
without clearing it and amdgpu_ring_fini() frees it a second time; if an
earlier step fails, unallocated *_offs fields are 0 and amdgpu_ring_fini()
clears bit 0 of adev->wb.used owned by another ring.

amdgpu_nve_setup_ucode() also publishes adev->nve.fw into
adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw before ring init succeeds,
leaving a dangling pointer after amdgpu_nve_sw_fini() releases
adev->nve.fw.

[ ... ]

> +static int nve_check_cmdq_errors(struct amdgpu_nve_inst *vinst)
> +{
> +	struct amdgpu_device *adev =3D vinst->adev;
> +	uint32_t status1 =3D RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_ST=
ATUS1);
> +
> +	if (status1 & NVE_SCHED_CMDQ_STATUS1_ERROR_MASK)
> +		return nve_decode_cmdq_error(adev, status1);
> +
> +	return 0;
> +}

[Severity: Low]
Should nve_check_cmdq_errors() and nve_submit_cmd() check for
status1 =3D=3D U32_MAX like the other MMIO waits?

On a PCIe disconnect mid-command, an all-ones read of
mmNVE_SCHED_CMDQ_STATUS1 matches all error bits, causing
nve_decode_cmdq_error() to log three spurious firmware protocol errors and
return -EINVAL instead of -EIO, and nve_submit_cmd() to write 0xfffffff1
back to the register.  Because nve_v0_5_stop() and
nve_v0_5_start_subsystem() only abort early on -ETIMEDOUT, they also keep
submitting commands for the remaining queues after the disconnect.

[ ... ]

> +	return psp_execute_ip_fw_load(&vinst->adev->psp, &ucode);
> +}

[Severity: Medium]
Can taking adev->psp.mutex here from the runtime ungate path deadlock with
dma_fence signaling?

When a gated NVE queue wakes in amdgpu_nve_ring_begin_use(),
drm_sched_run_job_work() runs on the dma_fence signaling path and calls
nve_v0_5_start_sss() -> nve_psp_post_load() -> psp_execute_ip_fw_load() ->
acquire_psp_cmd_buf(), which locks adev->psp.mutex.  Meanwhile,
amdgpu_psp_vbflash_write() and psp_read_spirom_debugfs_open() hold
adev->psp.mutex across GFP_KERNEL allocations and
amdgpu_bo_create_kernel(), which can enter direct reclaim or TTM eviction
and wait on an NVE dma_fence:

CPU0                              CPU1
----                              ----
lock(dma_fence_signaling)
                                  lock(&adev->psp.mutex)
                                  lock(dma_fence_signaling)  (reclaim/TTM)
lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: drm_sched_run_job_work() -> amdgpu_nve_ring_begin_use() ->
      nve_psp_post_load() -> acquire_psp_cmd_buf()
CPU1: psp_read_spirom_debugfs_open() -> amdgpu_bo_create_kernel()

[ ... ]

> +	ret =3D nve_v0_5_cold_init(vinst);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D nve_v0_5_start(vinst, queues);
> +	if (ret) {
> +		nve_v0_5_abort_start(vinst);
> +		return ret;
> +	}

[Severity: Medium]
Can a peer queue wipe an active ring buffer in nve_v0_5_cold_init() after
an ungate failure on another queue?

When set_pg_state(AMD_PG_STATE_UNGATE) fails on queue q1,
nve_v0_5_abort_start() leaves cur_state at AMD_PG_STATE_GATE and
amdgpu_nve_ring_begin_use() releases reset_mutex and returns void.  Because
begin_use() cannot fail amdgpu_ring_alloc(), q1 continues emitting packets
into ring[q1] while peer queue q2 can acquire reset_mutex and re-enter
nve_v0_5_cold_init():

CPU0 (q1 scheduler)               CPU1 (q2 scheduler)
amdgpu_nve_ring_begin_use()
  nve_v0_5_start() fails
  nve_v0_5_abort_start()
  unlock(&vinst->reset_mutex)
amdgpu_ib_schedule(q1)
  nve_v0_5_ring_ib_begin()        amdgpu_nve_ring_begin_use()
  nve_v0_5_ring_emit_ib()           lock(&vinst->reset_mutex)
                                    nve_v0_5_cold_init()
                                      amdgpu_nve_resume() (zeroes ctx BO)
                                      nve_v0_5_init_ring_ctx(q1) <-- wipes =
q1
  nve_v0_5_close_frame()  <-- corrupts frame / WARN_ON_ONCE

This corrupts q1's frame header, can trip WARN_ON_ONCE(total_dw >
NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and can ring a live doorbell on
a torn frame if q2's wake-up succeeds before q1 commits.

[ ... ]

> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +	scoped_guard(mutex, &vinst->doorbell_lock)
> +		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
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
> +	} else {

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with debugfs
amdgpu_test_ib or PCI AER recovery?

amdgpu_job_timedout() invokes NVE resets without holding
adev->reset_domain->sem, whereas amdgpu_debugfs_test_ib_show() and
amdgpu_pci_error_detected() hold down_write(&adev->reset_domain->sem), stop
all schedulers, and (in debugfs) submit direct IBs bypassing the
schedulers.  nve_v0_5_reset_instance() neither drains in-flight direct
submissions (vinst->submit_cnt[]) before powering off slices and wiping
rings/context nor holds reset_domain->sem before restarting schedulers:

CPU0 (timeout reset)              CPU1 (debugfs test_ib)
                                  down_write(&reset_domain->sem)
                                  drm_sched_wqueue_stop()
                                  amdgpu_nve_ring_begin_use()
                                    /* passes fast path */
nve_v0_5_reset_instance()
  lock(&vinst->reset_mutex)
  vinst->gated =3D true
  pg_power_switch_off()
                                    pg_power_switch_on()  <-- re-powers
  nve_v0_5_cold_init()              writes ring / ring_ctx  <-- races
  ...
  drm_sched_wqueue_start()  <-- unparks while write lock held

Reopening the lockless fast path by clearing vinst->gated before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue() also
lets a concurrent direct IB submitter race with queue validation and have
its fence canceled.  nve_v0_5_reset_queue() has the same gaps: it does not
acquire reset_domain->sem or drain submit_cnt[q], leaves BIT(q) set in
vinst->queues_up during nve_reset_engine(), and restores BIT(q) before
force-completion and validation.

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
Does falling through into nve_v0_5_full_gate() after
amdgpu_nve_pg_power_switch_on() fails cause nve_v0_5_stop() to issue
unclocked MMIO and scheduler commands?

When clock-only idle gating on NVE 0.5.0 has powered off all slices while
keeping subsys_up and queues_up set, a power-on failure here leaves
adev->nve.pg.slices cleared and overwrites r without saving it into ret.
nve_v0_5_full_gate() then calls nve_v0_5_stop(), which reads
mmNVE_SCHED_SYS_STATUS1 without checking AMD_NVE_SLICE_BASE and calls
nve_v0_5_remove_queue() -> nve_submit_cmd(), tripping
WARN_ON_ONCE(!(READ_ONCE(adev->nve.pg.slices) & AMD_NVE_SLICE_BASE)) and
stalling up to NVE_WAIT_COMPLETION on unclocked registers.

For NVE_SUB_SYSTEM__SSS, need in nve_v0_5_stop() also evaluates to 0
because no active queue maps to SSS, bypassing the pg.slices guard before
nve_disable_logging() (which also ignores -EIO returns).

[ ... ]

> +static int nve_v0_5_hw_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +
> +	/* Before the stop: a late job must fail, not wake NVE. */
> +	for (int i =3D 0; i < adev->nve.num_inst; ++i)
> +		nve_v0_5_set_rings_ready(&adev->nve.inst[i], false);
> +
> +	return nve_v0_5_stop_all(adev);
> +}

[Severity: Medium]
Can an in-flight drm_sched_run_job_work() worker race with
nve_v0_5_hw_fini() and nve_v0_5_stop_all() to wake NVE or fault on unmapped
MMIO?

Clearing ring->sched.ready does not stop running scheduler workers or drain
vinst->submit_cnt[], and amdgpu_ib_schedule() checks ring->sched.ready only
once before calling begin_use().  Because nve_v0_5_stop_all() cancels
idle_work before submissions drain and sets vinst->gated =3D true only after
nve_v0_5_full_gate(), a worker that already passed the sched.ready check
can race through teardown:

CPU0 (hw_fini / unplug)           CPU1 (drm_sched_run_job_work)
                                  amdgpu_ib_schedule()
                                    if (!ring->sched.ready) /* passes */
nve_v0_5_hw_fini()
  set_rings_ready(..., false)
  nve_v0_5_stop_all()
    cancel_idle_work()
    nve_v0_5_full_gate()
    vinst->gated =3D true
amdgpu_device_unmap_mmio()
                                    amdgpu_nve_ring_begin_use()
                                      set_pg_state(UNGATE)  <-- wakes NVE
                                    nve_v0_5_ring_set_wptr()  <-- BAR fault
                                    amdgpu_nve_ring_end_use()
                                      queue_delayed_work()  <-- re-arms

Stopping the active NVE scheduler workqueues before nve_v0_5_stop_all() and
checking ring->sched.ready under reset_mutex in begin_use() would prevent
workers from racing with teardown.

[ ... ]

> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		scoped_guard(mutex, &adev->nve.inst[i].reset_mutex)
> +			r =3D nve_v0_5_cold_init(&adev->nve.inst[i]);
> +		if (r)
> +			return r;
> +	}
> +
> +	return nve_v0_5_hw_init(ip_block);

[Severity: Low]
Does this early return leave ring->sched.ready set to true if
nve_v0_5_cold_init() fails?

nve_v0_5_suspend() keeps sched.ready true and relies on nve_v0_5_hw_init()'s
error path to clear it on a failed resume.  Returning early here skips
nve_v0_5_set_rings_ready(..., false), and because amdgpu_ip_block_resume()
leaves status.hw false on error, nve_v0_5_hw_fini() is also skipped during
later teardown.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h b/drivers/gpu/dr=
m/amd/amdgpu/nve_v0_5_fw_if.h
> new file mode 100644
> index 0000000000000..db556db427a5c
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5_fw_if.h

[ ... ]

> +struct nve_sched_cmd_ring_ctx {
> +	uint32_t	rptr;
> +	uint32_t	wptr;
> +	uint32_t	enable_doorbell_offset;	/* back-filled by scheduler */
> +	uint32_t	enable_doorbell_mask;	/* back-filled by scheduler */
> +	uint32_t	base_addr_lo;
> +	uint32_t	base_addr_hi;
> +	uint32_t	total_size_bytes;
> +	uint32_t	block_size_bytes;	/* one frame slot */
> +} __packed;

[Severity: Low]
Should the DMA-shared firmware control structures in nve_v0_5_fw_if.h use
__le32 fields with cpu_to_le32()/le32_to_cpu() conversions?

While the IB tests in nve_v0_5.c use __le32 and cpu_to_le32(), struct
nve_sched_cmd_ring_ctx, struct nve_sched_cmd, struct nve_cmd_buffer, the
64-bit completion fence in nve_wait_cmd_completion(), and the log headers
in nve_v0_5_init_inst_ctx() all use native host-endian accesses.  On
big-endian hosts, PSP and NVE firmware will see byte-swapped command
headers, GPU addresses, ring pointers, doorbell fields, and completion
fences.

> diff --git a/drivers/gpu/drm/amd/include/soc15_ih_clientid.h b/drivers/gp=
u/drm/amd/include/soc15_ih_clientid.h
> index d249b8407259f..43ed53813a119 100644
> --- a/drivers/gpu/drm/amd/include/soc15_ih_clientid.h
> +++ b/drivers/gpu/drm/amd/include/soc15_ih_clientid.h
> @@ -75,6 +75,7 @@ enum soc15_ih_clientid {
>  	SOC15_IH_CLIENTID_SDMA6		=3D SOC15_IH_CLIENTID_XDMA,
>  	SOC15_IH_CLIENTID_SDMA7		=3D SOC15_IH_CLIENTID_VCE1,
>  	SOC15_IH_CLIENTID_VMC1		=3D SOC15_IH_CLIENTID_PCIE0,
> +	SOC15_IH_CLIENTID_NVE		=3D SOC15_IH_CLIENTID_SE2SH,
>  };

[Severity: Low]
Can nve_v0_5_sw_init() reuse the existing SOC_v2_1_IH_CLIENTID_NVE from
soc_v2_0_ih_clientid.h instead of adding a duplicate alias here?

soc_v2_0_ih_clientid.h is already included by amdgpu_irq.h, defines
SOC_v2_1_IH_CLIENTID_NVE =3D 0x0c with a matching entry in
soc_v2_0_ih_clientid_name[], and is used by sibling SOC v2.x drivers.
Adding SOC15_IH_CLIENTID_NVE to the legacy enum also leaves
soc15_ih_clientid_name[0x0c] as "SE2SH", out of sync with the comment at
the top of soc15_ih_clientid.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184643.2623=
66-1-ruijing.dong@amd.com?part=3D6
