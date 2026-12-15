Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6CE606A338
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DznYBXvb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E21510EDB0;
	Tue, 15 Dec 2026 21:47:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0852410EDB0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:47:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B045C443CE;
 Tue, 15 Dec 2026 21:47:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768771F01564;
 Tue, 15 Dec 2026 21:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797371273;
 bh=f6APAg+m+I8PlRFLwYeEVsNds80WyvSp7sGOhZGDRHk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DznYBXvbc5b/68k+uGQaO8+olxEH8tabsp9dgR/CcwPCq/YHUj2MBRUCAEeEgMW9k
 +C9/G9TlfwqZ9yhlL7/4UVrmtohFrqXtqLuqoRsNJW+tLIHt78EHvXmoFyV//bgaBE
 jPNH4kH8NrvidI2b7Pg0CYgJCXEhTpZ8DuYx9SpSJ6fvoaPp6iMB67Yh+Hrtbvszxw
 wDP7+C6259are0sxvTX3kAnuIEksYitLkF7VKe1TLpBlP0yQnLLfydpqFLWJ4UVgzK
 dTUX8bUKvb8MZOB5GUJmULXIC1xPg8KvYAbDp/pJpc6YFNYLx+ch6wznp9BG/aeKOL
 k5l2smpGTojag==
Message-ID: <sashiko-outbox-271496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215212055.2966004-7-ruijing.dong@amd.com>
References: <20261215212055.2966004-1-ruijing.dong@amd.com>
 <20261215212055.2966004-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:47:53 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [Medium] drm/amdgpu: nve_v0_5_stop() runs unclocked MMIO and cmds
  after power-on fail
- [Medium] drm/amdgpu: double-free and WB slot 0 corruption in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: in-flight job and doorbell races in
  nve_v0_5_hw_fini() teardown
- [Medium] drm/amdgpu: NVE reset races and reset_mutex deadlock with
  PCI/debugfs
- [Medium] drm/amdgpu: missing reset_mutex locking in nve_v0_5_resume()
  and hw_init()
- [Medium] drm/amdgpu: nve_v0_5_cold_init() wipes peer ring after ungate
  failure
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  deadlock
- [Low] drm/amdgpu: missing fw->size bounds check in
  amdgpu_nve_early_init()
- [Low] drm/amdgpu: missing U32_MAX disconnect guard in
  nve_check_cmdq_errors()
- [Low] drm/amdgpu: nve_v0_5_start_sss() ignores nve_wait_sss_logging()
  return
- [Low] drm/amdgpu: nve_v0_5_resume() leaves sched.ready true on
  cold_init() fail
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
- [Low] drm/amdgpu: DSS session leak on DESTROY fail in
  nve_v0_5_dss_ring_test_ib()
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
  vinst->queues_up
- [Low] drm/amdgpu: missing little-endian conversions in NVE v0.5 DMA
  structs
- [Low] drm/amdgpu: duplicate SOC15_IH_CLIENTID_NVE alias instead of SOC
  v2.1 ID
--

commit 8d3bea9c74af2df5a95d38a73ca991aa55e4a7a2
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power
gating, reset sequencing, scheduler command queue helpers, ring functions,
and per-engine IB tests, and registers the NVE IP block type and IH client
ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..6f3e4385c910e
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +	for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +		adev->nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;
> +		r =3D amdgpu_nve_early_init(adev, i);
> +		if (r)
> +			return r;
> +	}

[Severity: Low]
Can amdgpu_nve_early_init() read past adev->nve.fw->data if the loaded
firmware binary is truncated?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
without enforcing a minimum size.  When a short firmware file has a matching
size_bytes field, amdgpu_nve_early_init() reads fw_hdr->header_version_major
and the nve_firmware_header_v1_0 subsystem descriptors out of bounds.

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

[Severity: Low]
Does resetting ring->wptr and ring->wptr_old here race with peer queues
calling amdgpu_ring_alloc()?

When one queue wakes a gated instance through nve_v0_5_set_pg_state_full()
-> nve_v0_5_cold_init() -> nve_v0_5_init_inst_ctx(), it writes ring->wptr
and ring->wptr_old for every active queue while peer schedulers are still
running.  A peer queue entering amdgpu_ring_alloc() reads ring->wptr and
writes ring->wptr_old before calling begin_use(), causing a data race on
those fields.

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
Can an amdgpu_ring_init() failure here double-free ring->ring_backup and
corrupt writeback slot 0?

amdgpu_nve_sw_fini() calls amdgpu_ring_fini() on every ring in the instance,
including the ring whose amdgpu_ring_init() just failed.  Because
amdgpu_ring_init() populates ring->adev and adev->rings[ring->idx] early,
amdgpu_ring_fini() runs on that failed ring, double-freeing ring->ring_back=
up
if amdgpu_bo_create_kernel() failed (amdgpu_ring_init() frees it without
clearing the pointer) and calling amdgpu_wb_free(..., 0) on unallocated zero
offsets.

Calling amdgpu_nve_setup_ucode() before ring init also leaves a dangling
firmware pointer in adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw once
amdgpu_nve_sw_fini(adev, 0) releases adev->nve.fw.  In addition, if
early_init or sw_init fails so status.sw stays false, nve_v0_5_early_fini()
never calls amdgpu_nve_pg_fini(adev) to destroy adev->nve.pg.lock.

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
Should nve_check_cmdq_errors() check for status1 =3D=3D U32_MAX before deco=
ding
error bits?

On a PCIe link loss, an all-ones read matches every bit in
NVE_SCHED_CMDQ_STATUS1_ERROR_MASK, logging three spurious firmware error
messages and returning -EINVAL instead of -EIO.  nve_submit_cmd() likewise
writes 0xfffffff1 back to mmNVE_SCHED_CMDQ_STATUS1 on an all-ones read, and
nve_v0_5_stop() / nve_v0_5_start_subsystem() only abort on -ETIMEDOUT rather
than stopping on a disconnect error.

[ ... ]

> +static int nve_psp_post_load(struct amdgpu_nve_inst *vinst)
> +{
> +	struct nve_cmd_buffer *cmd =3D vinst->post_load_mem.cpu_addr;
> +
> +	struct amdgpu_firmware_info ucode =3D {
> +		.ucode_id   =3D AMDGPU_UCODE_ID_NVE_POST_LOAD,
> +		.mc_addr    =3D vinst->post_load_mem.gpu_addr,
> +		.ucode_size =3D sizeof(*cmd),
> +	};
> +
> +	*cmd =3D (struct nve_cmd_buffer){
> +		.cookie         =3D NVE_CMD_BUFFER_COOKIE,
> +		.stack_at_index =3D NVE_AT_INDEX_STACK,
> +		.code_at_index  =3D NVE_AT_INDEX_CODE,
> +		.data_at_index  =3D NVE_AT_INDEX_DATA,
> +	};
> +
> +	return psp_execute_ip_fw_load(&vinst->adev->psp, &ucode);
> +}

[Severity: Medium]
Can calling psp_execute_ip_fw_load() during runtime power-gating ungate
cause an ABBA deadlock with dma_fence signaling?

When a gated NVE queue wakes from amdgpu_nve_ring_begin_use() inside
drm_sched_run_job_work(), nve_v0_5_set_pg_state_full() calls
nve_psp_post_load() -> psp_execute_ip_fw_load() -> acquire_psp_cmd_buf(),
which locks adev->psp.mutex on the dma_fence signaling path.  Meanwhile,
amdgpu_psp_vbflash_write() and psp_read_spirom_debugfs_open() hold
adev->psp.mutex across GFP_KERNEL allocations and amdgpu_bo_create_kernel(),
which can enter reclaim or TTM eviction and wait on an NVE dma_fence:

CPU0                              CPU1
----                              ----
lock(&adev->psp.mutex)
                                  dma_fence_signalling()
kvmalloc(..., GFP_KERNEL)
  wait on NVE dma_fence
                                  lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: amdgpu_psp_vbflash_write() -> kvmalloc(..., GFP_KERNEL)
CPU1: drm_sched_run_job_work() -> amdgpu_job_run() -> ...
      -> nve_v0_5_set_pg_state_full() -> nve_psp_post_load()
      -> psp_execute_ip_fw_load() -> acquire_psp_cmd_buf()

[ ... ]

> +	/* PSP boots the scheduler core; the driver only waits for it. */
> +	r =3D nve_wait_sss_boot(vinst);
> +	if (r)
> +		return r;
> +	nve_wait_sss_logging(vinst);
> +	r =3D nve_init_cmd_queue(vinst);

[Severity: Low]
Should nve_v0_5_start_sss() check the return value of
nve_wait_sss_logging()?

Ignoring -EIO or -ETIMEDOUT here falls through into nve_init_cmd_queue(),
issuing redundant MMIO writes or stalling for a second polling timeout
while holding reset_mutex.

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
Can a peer queue wipe an active ring mid-submission if nve_v0_5_start()
fails here?

When queue q1 fails to ungate, nve_v0_5_abort_start() leaves cur_state at
AMD_PG_STATE_GATE and amdgpu_nve_ring_begin_use() returns void with
vinst->gated still true, so q1 continues through amdgpu_ib_schedule()
writing packets into ring[q1].  A concurrent submission on peer queue q2
then acquires reset_mutex without checking peer submit_cnt[] and calls
nve_v0_5_cold_init() -> nve_v0_5_init_ring_ctx(q1):

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_nve_ring_begin_use()
  set_pg_state(UNGATE) fails
  cur_state =3D GATE, returns void
amdgpu_ib_schedule()
  writes packets to ring[q1]
                                  amdgpu_nve_ring_begin_use()
                                    mutex_lock(&vinst->reset_mutex)
                                    nve_v0_5_cold_init()
                                      nve_v0_5_init_ring_ctx(q1)
                                        wptr =3D 0, clears ring[q1]
  nve_v0_5_close_frame()          <-- corrupted frame / WARN_ON_ONCE

Clearing ring_ctx[q1], rb_frame_start_wptr[q1], and ring[q1] mid-frame
corrupts the frame header and can trip WARN_ON_ONCE(total_dw >
NVE_RB_ALIGN_DW) in nve_v0_5_close_frame().

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Can nve_v0_5_set_pg_state_clk_only() return 0 when a requested queue is
missing from vinst->queues_up?

On NVE v0.5.0, if nve_v0_5_reset_queue() fails after clearing BIT(q) from
vinst->queues_up, cur_state remains AMD_PG_STATE_UNGATE.  A concurrent
direct IB test entering amdgpu_nve_ring_begin_use() then gets 0 here
without re-adding the queue, causing the test IB to time out and
amdgpu_ib_ring_tests() to clear ring->sched.ready.

[ ... ]

> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +	scoped_guard(mutex, &vinst->doorbell_lock)
> +		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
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
> +	r =3D nve_v0_5_start(vinst, NVE_V0_5_ACTIVE_QUEUES);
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
Can nve_v0_5_reset_instance() race with PCI error recovery or debugfs
amdgpu_test_ib and self-deadlock on vinst->reset_mutex?

Neither nve_v0_5_reset_instance() nor nve_v0_5_reset_queue() takes
adev->reset_domain->sem or drains in-flight vinst->submit_cnt[].  During
PCI slot reset recovery, nve_v0_5_resume() runs nve_v0_5_cold_init()
without reset_mutex and zeroes vinst->queues_up:

CPU0 (work_tdr)                   CPU1 (PCI slot reset)
nve_v0_5_reset_instance()         down_write(&reset_domain->sem)
  mutex_lock(&vinst->reset_mutex)
  ...
  smp_store_release(&gated, 0)
                                  nve_v0_5_resume()
                                    nve_v0_5_cold_init()
                                      queues_up =3D 0
  nve_v0_5_validate_queue()
    amdgpu_nve_ring_begin_use()
      !amdgpu_nve_queue_ready()
      mutex_lock(&vinst->reset_mutex)  <-- self-deadlock

In addition, clearing vinst->gated before force-completion and validation
lets concurrent direct IB tests from amdgpu_debugfs_test_ib_show() race on
the resetting rings, and drm_sched_wqueue_start() unparks NVE schedulers
while debugfs test_ib or PCI recovery holds reset_domain->sem expecting
them stopped.  nve_v0_5_reset_queue() similarly leaves BIT(q) set during
nve_reset_engine() and restores it before force-completion and validation.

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
Can nve_v0_5_stop() access unclocked registers and submit commands when
amdgpu_nve_pg_power_switch_on() fails here?

On NVE v0.5.0 after clock-only idle gating, vinst->subsys_up is non-zero
while adev->nve.pg.slices is 0.  If power-on fails, the error is logged
without saving it in ret and nve_v0_5_full_gate() still calls
nve_v0_5_stop() with AMD_NVE_SLICE_BASE off.

nve_v0_5_stop() then reads mmNVE_SCHED_SYS_STATUS1 unclocked, evaluates
need =3D=3D 0 for NVE_SUB_SYSTEM__SSS (since no active queues belong to SSS=
) so
nve_disable_logging() polls unclocked registers and ignores -EIO, and
submits REMOVE_QUEUE commands that trip WARN_ON_ONCE in nve_submit_cmd()
and stall up to 1000 ms.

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
Can an in-flight scheduler job race with nve_v0_5_hw_fini() teardown and
touch powered-off or unmapped MMIO?

nve_v0_5_hw_fini() clears ring->sched.ready without stopping drm_sched
workqueues or draining submit_cnt[], nve_v0_5_stop_all() sets vinst->gated
only after nve_v0_5_full_gate(), and nve_v0_5_full_gate() powers off slices
before setting vinst->cur_state =3D AMD_PG_STATE_GATE without holding
vinst->doorbell_lock:

CPU0 (hw_fini)                    CPU1 (drm_sched_run_job_work)
sched.ready =3D false
                                  amdgpu_ib_schedule()
                                    (already passed sched.ready check)
                                    amdgpu_nve_ring_begin_use()
                                      !gated -> fast path
nve_v0_5_full_gate()
  nve_v0_5_stop()
  pg_power_switch_off(ALL)
                                    nve_v0_5_ring_doorbell()
                                      cur_state =3D=3D UNGATE
                                      RREG32/WREG32  <-- unclocked MMIO
  cur_state =3D GATE

A racing worker can also power slices back on in begin_use() and re-arm
idle_work in end_use() after cancellation, or fault on unmapped VRAM/MMIO
after amdgpu_device_unmap_mmio() on surprise hot-unplug.

[ ... ]

> +static int nve_v0_5_resume(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int r, i;
> +
> +	/* The SMU resets the slice state on a non-S0ix resume. */
> +	if (!adev->in_s0ix) {
> +		guard(mutex)(&adev->nve.pg.lock);
> +
> +		WRITE_ONCE(adev->nve.pg.slices, 0);
> +	}
> +
> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		r =3D nve_v0_5_cold_init(&adev->nve.inst[i]);
> +		if (r)
> +			return r;
> +	}

[Severity: Low]
Does returning early when nve_v0_5_cold_init() fails leave
ring->sched.ready set to true on active rings?

nve_v0_5_suspend() keeps sched.ready true and relies on nve_v0_5_hw_init()'s
error path to clear it, which is bypassed here; because ip_block->status.hw
stays false after a failed resume, nve_v0_5_hw_fini() is also skipped on
teardown.

> +
> +	return nve_v0_5_hw_init(ip_block);
> +}

[Severity: Medium]
Should nve_v0_5_resume() and nve_v0_5_hw_init() hold vinst->reset_mutex
while reinitializing and starting each instance?

Because nve_v0_5_suspend() keeps ring->sched.ready true and runtime PM
resume does not stop drm_sched workqueues, a queued job waiting on an
external dma_fence can become runnable during runtime resume, enter
amdgpu_nve_ring_begin_use(), acquire vinst->reset_mutex, and run
nve_v0_5_cold_init() + nve_v0_5_start() concurrently with nve_v0_5_resume(),
corrupting cmd_ring_ctrl, subsys_up, queues_up, and mailbox state.

[ ... ]

> +	dma_fence_put(fence);
> +	fence =3D NULL;
> +
> +	/* DESTROY session */
> +	r =3D nve_v0_5_dss_build_msg(ring, &ib, NVE_MSG_DESTROY,
> +				    codec, 0, 1920, 1080);
> +	if (r)
> +		goto error;
> +
> +	r =3D nve_v0_5_dss_submit_msg(ring, &ib, ctx_gpu_addr, &fence);
> +	if (r)
> +		goto error;
> +
> +	r =3D dma_fence_wait_timeout(fence, false, timeout);
> +	if (r =3D=3D 0)
> +		r =3D -ETIMEDOUT;
> +	else if (r > 0)
> +		r =3D 0;
> +
> +error:
> +	amdgpu_ib_free(&session_buf, fence);
> +	dma_fence_put(fence);
> +	return r;

[Severity: Low]
Does a failure building or submitting NVE_MSG_DESTROY leak the DSS firmware
session while freeing session_buf immediately?

Because fence was cleared to NULL after NVE_MSG_CREATE completed, jumping
to error: returns session_buf to AMDGPU_IB_POOL_DIRECT immediately even
though DSS firmware still holds open session handle 0 referencing
ctx_gpu_addr.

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
Should the DMA-shared firmware structures here use __le32 with
cpu_to_le32()/le32_to_cpu() conversions?

Unlike the IB test helpers in nve_v0_5.c, struct nve_sched_cmd_ring_ctx,
struct nve_sched_cmd, struct nve_cmd_buffer, the 64-bit completion fence,
and the firmware log headers all use host-endian accesses, which will be
byte-swapped on big-endian hosts.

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
Can nve_v0_5_sw_init() reuse the existing SOC_v2_1_IH_CLIENTID_NVE (0x0c)
from drivers/gpu/drm/amd/include/soc_v2_0_ih_clientid.h instead of adding a
duplicate alias here?

soc_v2_0_ih_clientid.h is already included via amdgpu_irq.h and has a
matching entry in soc_v2_0_ih_clientid_name[], whereas adding this alias to
enum soc15_ih_clientid leaves soc15_ih_clientid_name[0x0c] as "SE2SH",
contrary to the comment at the top of soc15_ih_clientid.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215212055.2966=
004-1-ruijing.dong@amd.com?part=3D6
