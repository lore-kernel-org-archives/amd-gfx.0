Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93FE606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bo2FV62j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 831E51121F7;
	Tue, 15 Dec 2026 19:16:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7D301121F7
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:16:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0742361521;
 Tue, 15 Dec 2026 19:16:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974471F00936;
 Tue, 15 Dec 2026 19:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797362193;
 bh=qhN8NvhiYPzd127YBcvmXtCR3366bHviWR6boVeBB34=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Bo2FV62jkZyGntTxsCeZg6rkdfbVvSKXCDKrA+FZRJIrwjS6UZ7Ablh28QyfrFJWB
 18B4tmlrW53igVkb1ObsRckVUyD9YxJir9xj7HjipuRSJkoJoxmLjFYkjBbxNLxryf
 zCtz3wwMG9iBoTCFDovFXDYU6h16y99ELa7Jqnwxq1X6RmWZTJyrCZDsK6L6/iGRCm
 lxJ0qCJR8zVJnDGqLfePgdlT7cTcJOlyjU3MIbg98ifYLvzoAmia1aIrMDJGq3adcv
 SNitHsNTeyBhzHNsvC5AQ8Gg3/dFU0tB6WCV1IODORLtv0x2KhyDPBdWYcKn0CXn/m
 7nSVfwtONM3Wg==
Message-ID: <sashiko-outbox-271321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215184936.2742365-7-ruijing.dong@amd.com>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:16:33 +0000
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

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE in
  amdgpu_device_ip_reinit_late_sriov()
- [Medium] drm/amdgpu: double-free and WB slot 0 corruption in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: nve_v0_5_cold_init() wipes peer ring after ungate
  failure
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  deadlock
- [Medium] drm/amdgpu: NVE reset races and reset_mutex deadlock on
  PCI/debugfs
- [Medium] drm/amdgpu: nve_v0_5_stop() runs unclocked MMIO and cmds
  after power-on fail
- [Medium] drm/amdgpu: in-flight job and doorbell races in
  nve_v0_5_hw_fini() teardown
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
- [Low] drm/amdgpu: missing firmware size bounds check in
  amdgpu_nve_early_init()
- [Low] drm/amdgpu: coarse 1-2 ms polling sleeps in NVE firmware wait
  helpers
- [Low] drm/amdgpu: nve_add_cmd_header() leaves stale union bytes in
  reused cmd slots
- [Low] drm/amdgpu: nve_v0_5_resume() leaves sched.ready true on
  cold_init() failure
- [Low] drm/amdgpu: missing U32_MAX disconnect guard in
  nve_check_cmdq_errors()
- [Low] drm/amdgpu: DSS session leak on DESTROY fail in
  nve_v0_5_dss_ring_test_ib()
- [Low] drm/amdgpu: uncached VRAM reads and mutex MMIO RMW per NVE ring
  commit
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
  vinst->queues_up
- [Low] drm/amdgpu: missing little-endian conversions in NVE v0.5 DMA
  structs
- [Low] drm/amdgpu: duplicate SOC15_IH_CLIENTID_NVE alias instead of SOC
  v2.1 ID
--

commit ebc166850da752f798babfbebd6b707b0a9a3462
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including
power-gating and reset sequencing, ring buffer and firmware queue helpers,
per-engine IB tests, and registration of the NVE IP block type and
interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 557292ea265f7..ab743ce04344e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -2697,6 +2697,7 @@ int amdgpu_device_set_cg_state(struct amdgpu_device=
 *adev,
>  		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_VCE &&
>  		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_VCN &&
>  		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_JPEG &&
> +		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_NVE &&
>  		    adev->ip_blocks[i].version->funcs->set_clockgating_state) {
>  			/* enable clockgating to save power */
>  			r =3D adev->ip_blocks[i].version->funcs->set_clockgating_state(&adev-=
>ip_blocks[i],

[Severity: Medium]
Should AMD_IP_BLOCK_TYPE_NVE also be added to ip_order[] in
amdgpu_device_ip_reinit_late_sriov()?

During an SR-IOV VF reset in amdgpu_device_reset_sriov(),
amdgpu_device_ip_reinit_early_sriov() clears block->status.hw on every IP
block, and amdgpu_device_ip_reinit_late_sriov() only re-initializes the
types listed in ip_order[].  Without AMD_IP_BLOCK_TYPE_NVE there,
nve_v0_5_hw_init() is skipped while NVE rings keep sched.ready set, so
amdgpu_ib_ring_tests() runs against unbooted NVE hardware and fails VF
reset recovery; later suspend and hw_fini() passes also skip NVE while
status.hw remains false.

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
Can amdgpu_nve_early_init() read past the end of adev->nve.fw->data if a
truncated firmware image is loaded?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
and does not verify that fw->size covers struct common_firmware_header or
struct nve_firmware_header_v1_0.  When header_version_major is 1,
amdgpu_nve_early_init() casts adev->nve.fw->data to struct
nve_firmware_header_v1_0 and reads the subsystem descriptors without
checking adev->nve.fw->size >=3D sizeof(*nve_hdr).

[ ... ]

> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;
> +	if (ring->wptr_cpu_addr)
> +		*ring->wptr_cpu_addr =3D 0;
> +	amdgpu_ring_clear_ring(ring);
> +}

[Severity: Low]
Is there a data race on ring->wptr and ring->wptr_old when
nve_v0_5_init_inst_ctx() reinitializes peer rings during a runtime wake-up?

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_nve_ring_begin_use()
  lock(reset_mutex)
  nve_v0_5_cold_init()
    nve_v0_5_init_inst_ctx()      amdgpu_ring_alloc(&ring[q2], ...)
      nve_v0_5_init_ring_ctx(q2)    ring->wptr_old =3D ring->wptr;
        ring->wptr =3D 0;                                <-- data race
        ring->wptr_old =3D 0;       ring->funcs->begin_use()

amdgpu_ring_alloc() reads ring->wptr and writes ring->wptr_old before
begin_use() acquires vinst->reset_mutex.  Under CONFIG_KCSAN this triggers
a data-race report on multi-queue wake-up, and it would leave ring->wptr_old
out of sync with ring->wptr if amdgpu_ring_undo() were ever called on an
NVE ring.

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
Can calling amdgpu_nve_sw_fini() on an amdgpu_ring_init() failure double
free ring->ring_backup and corrupt writeback slot 0?

amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] before
allocating fences, writeback slots, ring->ring_backup, and the ring BO, so
amdgpu_ring_fini()'s guard passes on the failed ring when
amdgpu_nve_sw_fini() loops over all num_rings.  If amdgpu_bo_create_kernel()
fails, amdgpu_ring_init() frees ring->ring_backup without clearing it to
NULL, causing a double free in amdgpu_ring_fini(); if an earlier step fails,
unallocated zero offsets cause amdgpu_ring_fini() to clear bit 0 in
adev->wb.used owned by another ring.

In addition, amdgpu_nve_setup_ucode() publishes adev->nve.fw into
adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw before ring initialization,
leaving a dangling pointer once amdgpu_nve_sw_fini(adev, 0) releases
adev->nve.fw.

[ ... ]

> +static struct nve_sched_cmd *
> +nve_add_cmd_header(struct amdgpu_nve_inst *vinst, uint32_t command)
> +{
> +	struct amdgpu_nve_cmd_ring *ctrl =3D &vinst->cmd_ring_ctrl;
> +	struct nve_sched_cmd *pcmd =3D (struct nve_sched_cmd *)ctrl->buf_cpu_ad=
dr +
> +				     ctrl->wptr;
> +
> +	pcmd->header =3D (command << NVE_CMD_HDR_TYPE__SHIFT) |
> +		       (NVE_FIRMWARE_VERSION_MAJOR << NVE_CMD_HDR_MAJOR__SHIFT) |
> +		       (NVE_FIRMWARE_VERSION_MINOR << NVE_CMD_HDR_MINOR__SHIFT);
> +
> +	return pcmd;
> +}

[Severity: Low]
Should nve_add_cmd_header() zero *pcmd before populating the header?

ctrl->wptr wraps every AMDGPU_NVE_SCHED_QUEUE_SIZE (8) commands, so when a
smaller command such as HW_INIT or RESET_ENGINE reuses a slot previously
used by ADD_QUEUE or ENABLE_LOG, stale bytes remain in the unused union and
padding fields.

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

Unlike the other MMIO status helpers in this file, a PCIe disconnect
reading all ones matches NVE_SCHED_CMDQ_STATUS1_ERROR_MASK, logging three
spurious firmware error messages and returning -EINVAL instead of -EIO.
Because nve_v0_5_stop() also only sets dead on -ETIMEDOUT, a mid-stop
disconnect continues submitting the remaining disable-logging and
remove-queue commands to the dead device.

[ ... ]

> +	while (READ_ONCE(*fence_addr) < fence_value) {
> +		r =3D nve_check_cmdq_errors(vinst);
> +		if (r)
> +			return r;
> +
> +		if (time_after(jiffies, deadline)) {
> +			dev_err(adev->dev,
> +				"NVE cmd timeout after %lld us: fence got 0x%llx, expected 0x%llx, S=
TATUS1=3D0x%x STATUS2=3D0x%x\n",
> +				ktime_us_delta(ktime_get(), t_start),
> +				READ_ONCE(*fence_addr), fence_value,
> +				RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1),
> +				RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS2));
> +			return -ETIMEDOUT;
> +		}
> +
> +		usleep_range(1000, 2000);
> +	}

[Severity: Low]
Could the polling waits in nve_wait_cmd_completion(), nve_init_cmd_queue(),
nve_wait_sss_log_status(), and nve_wait_sss_boot() use a shorter initial
sleep instead of usleep_range(1000, 2000)?

Every scheduler command immediately misses the first fence check after
writing mmNVE_SCHED_CMDQ_WPTR and sleeps 1-2 ms, imposing at least 4-8 ms
under vinst->reset_mutex on every full PG wake-up in
amdgpu_nve_ring_begin_use().  In addition, nve_init_cmd_queue() and
nve_wait_sss_log_status() loop with while (timeout--) and timeout =3D 1000,
which stalls up to roughly 2 seconds on timeout instead of using a jiffies
deadline.

[ ... ]

> +	return psp_execute_ip_fw_load(&vinst->adev->psp, &ucode);
> +}

[Severity: Medium]
Can calling psp_execute_ip_fw_load() from the runtime power-gating ungate
path deadlock on adev->psp.mutex?

CPU0                              CPU1
----                              ----
lock(&adev->psp.mutex)
  kvmalloc(..., GFP_KERNEL)
    wait on NVE dma_fence
                                  drm_sched_run_job_work()
                                    ... -> nve_psp_post_load()
                                      lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: amdgpu_psp_vbflash_write()
CPU1: amdgpu_job_run() -> amdgpu_nve_ring_begin_use()

drm_sched_run_job_work() invokes amdgpu_nve_ring_begin_use() ->
nve_v0_5_set_pg_state_full() -> nve_psp_post_load() ->
acquire_psp_cmd_buf() on the dma_fence signaling path.  Meanwhile
amdgpu_psp_vbflash_write() and psp_read_spirom_debugfs_open() hold
adev->psp.mutex across GFP_KERNEL and amdgpu_bo_create_kernel() allocations
that can enter reclaim or TTM eviction and wait on an in-flight NVE fence.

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
Can nve_v0_5_cold_init() wipe an active peer ring buffer and ring context
after an ungate failure?

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_nve_ring_begin_use()
  set_pg_state(UNGATE, BIT(q1))
    nve_v0_5_start() fails
    nve_v0_5_abort_start()
  unlock(reset_mutex)
  return; (gated still true)
amdgpu_ib_schedule()
  writes packets, advances wptr
                                  amdgpu_nve_ring_begin_use()
                                    lock(reset_mutex)
                                    nve_v0_5_cold_init()
                                      memset_io(context)
                                      nve_v0_5_init_ring_ctx(q1)
                                        wptr =3D 0; clear ring  <-- race
nve_v0_5_close_frame()
  WARN_ON_ONCE(total_dw > ...)

Because begin_use() returns void, queue q1 proceeds into
amdgpu_ib_schedule() after set_pg_state() fails, while peer queue q2 enters
nve_v0_5_cold_init() without checking peer submit_cnt[] and zeroes q1's
ring buffer, wptr, rb_frame_start_wptr, and ring_ctx.  Resetting pointers
mid-frame corrupts frame headers, can trip WARN_ON_ONCE(total_dw >
NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and can ring a live doorbell on
a torn frame if q2 finishes ungating first.

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Should nve_v0_5_set_pg_state_clk_only() check vinst->queues_up when
vinst->cur_state is already AMD_PG_STATE_UNGATE?

If nve_v0_5_reset_queue() fails after clearing BIT(q) in vinst->queues_up,
cur_state remains AMD_PG_STATE_UNGATE.  A concurrent direct IB test from
amdgpu_debugfs_test_ib_show() then receives 0 here and submits to an
unregistered queue, causing the IB test to time out and clear
ring->sched.ready.

[ ... ]

> +static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32_t =
inst,
> +				   struct nve_sched_cmd_ring_ctx *ring_ctx)
> +{
> +	struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[inst];
> +	uint32_t fw_off =3D READ_ONCE(ring_ctx->enable_doorbell_offset);
> +	uint32_t mask =3D READ_ONCE(ring_ctx->enable_doorbell_mask);
> +	uint32_t off, val;

[ ... ]

> +	guard(mutex)(&vinst->doorbell_lock);
> +	/* No register access while NVE is off; the job times out and the reset=
 retries. */
> +	if (READ_ONCE(vinst->cur_state) !=3D AMD_PG_STATE_UNGATE)
> +		return;
> +
> +	val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
> +	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +			    val | mask);
> +}

[Severity: Low]
Could enable_doorbell_offset and enable_doorbell_mask be cached in host
memory after nve_add_queue() instead of reading them from VRAM on every
ring commit?

Because ring_ctx sits in the VRAM-preferred context BO, every submission
performs two uncached PCIe reads of static doorbell metadata, a per-commit
HDP flush in nve_v0_5_ring_set_wptr(), and a cross-engine doorbell_lock
hold across synchronous RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET()
(two KIQ round-trips under SR-IOV runtime).

[ ... ]

> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +	scoped_guard(mutex, &vinst->doorbell_lock)
> +		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);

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

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with PCI
error recovery or debugfs amdgpu_test_ib, and self-deadlock on
vinst->reset_mutex?

CPU0 (work_tdr)                   CPU1 (PCI slot reset)
nve_v0_5_reset_instance()
  lock(reset_mutex)
  ...
  nve_v0_5_start()
                                  amdgpu_pci_slot_reset()
                                    down_write(reset_domain->sem)
                                    nve_v0_5_resume()
                                      nve_v0_5_cold_init()
                                        queues_up =3D 0
  nve_v0_5_validate_queue()
    amdgpu_nve_ring_begin_use()
      !amdgpu_nve_queue_ready()
      lock(reset_mutex)  <-- self-deadlock

amdgpu_job_timedout() invokes the NVE reset callbacks without
adev->reset_domain->sem, while amdgpu_pci_slot_reset() and
amdgpu_debugfs_test_ib_show() hold down_write(&adev->reset_domain->sem)
without canceling an in-flight work_tdr.  Because nve_v0_5_resume() runs
nve_v0_5_cold_init() without vinst->reset_mutex, it races on the context BO
and ring state and can clear queues_up right before
nve_v0_5_validate_queue() enters amdgpu_nve_ring_begin_use(), deadlocking
on vinst->reset_mutex.

nve_v0_5_reset_instance() also does not drain in-flight submit_cnt[] before
wiping rings, clears gated before force-completion and validation finish,
and restarts all active NVE schedulers while debugfs test_ib or PCI
recovery expects them stopped.  nve_v0_5_reset_queue() similarly lacks
reset_domain->sem and submit_cnt[q] draining, and restores BIT(q) in
queues_up before force-completion and validation.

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
Does nve_v0_5_stop_all() fall through into unclocked MMIO and scheduler
commands if amdgpu_nve_pg_power_switch_on() fails?

On NVE 0.5.0 after clock-only idle gating, vinst->subsys_up is non-zero
while adev->nve.pg.slices is 0; if powering slices on fails, r is discarded
and nve_v0_5_full_gate() calls nve_v0_5_stop() anyway.  nve_v0_5_stop()
then reads mmNVE_SCHED_SYS_STATUS1 without checking AMD_NVE_SLICE_BASE,
computes need =3D=3D 0 for NVE_SUB_SYSTEM__SSS (bypassing the slice guard
before nve_disable_logging()), and submits REMOVE_QUEUE commands that trip
WARN_ON_ONCE in nve_submit_cmd() and stall up to 1000 ms.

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
nve_v0_5_hw_fini() teardown to ring doorbells on powered-off hardware or
touch unmapped MMIO on hot-unplug?

CPU0 (pci_remove / hw_fini)       CPU1 (drm_sched_run_job_work)
amdgpu_fence_driver_hw_fini()
  force_completion()  ----------> wakes scheduler worker
                                  amdgpu_ib_schedule()
                                    passes ring->sched.ready check
nve_v0_5_hw_fini()
  sched.ready =3D false
  nve_v0_5_stop_all()
    nve_v0_5_full_gate()
      nve_v0_5_stop()
      pg_power_switch_off(ALL)
                                    amdgpu_nve_ring_begin_use()
                                      fast path (gated =3D=3D false)
                                    nve_v0_5_ring_doorbell()
                                      cur_state still UNGATE
                                      RREG32/WREG32 DOORBELL <-- off
      cur_state =3D GATE
    gated =3D true
amdgpu_device_unmap_mmio()
                                    ... or NULL adev->rmmio oops

Unlike nve_v0_5_reset_instance(), nve_v0_5_hw_fini() clears sched.ready
without calling drm_sched_wqueue_stop() or draining submit_cnt[],
nve_v0_5_stop_all() sets vinst->gated =3D true only after nve_v0_5_full_gat=
e(),
and nve_v0_5_full_gate() powers slices off before updating cur_state and
without holding vinst->doorbell_lock.  A racing worker can access
mmNVE_SCHED_DOORBELL_SET while NVE is off, dereference unmapped VRAM or
NULL adev->rmmio after amdgpu_device_unmap_mmio() on hot-unplug, or
re-power NVE slices in amdgpu_nve_ring_begin_use() and re-arm idle_work in
amdgpu_nve_ring_end_use().

Stopping the active ring schedulers with drm_sched_wqueue_stop() in
nve_v0_5_hw_fini() and setting gated and cur_state under
vinst->doorbell_lock before powering slices off in nve_v0_5_full_gate()
would close this window.

[ ... ]

> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		r =3D nve_v0_5_cold_init(&adev->nve.inst[i]);
> +		if (r)
> +			return r;
> +	}
> +
> +	return nve_v0_5_hw_init(ip_block);

[Severity: Low]
Should nve_v0_5_resume() clear ring->sched.ready when nve_v0_5_cold_init()
fails?

nve_v0_5_suspend() leaves sched.ready set across suspend and reset, relying
on nve_v0_5_hw_init() to clear it on failure.  Returning early here skips
nve_v0_5_set_rings_ready(..., false), leaving sched.ready true on an
uninitialized, gated instance whose status.hw stays false so
nve_v0_5_hw_fini() is also skipped later.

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
Can a failure building or submitting the DESTROY message leak DSS session
handle 0 and free session_buf while firmware still references it?

After NVE_MSG_CREATE completes, fence is cleared to NULL, so if
nve_v0_5_dss_build_msg() or nve_v0_5_dss_submit_msg() fails for
NVE_MSG_DESTROY, the error path returns session_buf immediately to
AMDGPU_IB_POOL_DIRECT with a NULL fence while DSS firmware still holds an
open session pointing to ctx_gpu_addr.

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
Should the DMA-shared firmware control structures use __le32 and endianness
helpers?

While the IB test helpers in nve_v0_5.c convert words with cpu_to_le32(),
struct nve_sched_cmd_ring_ctx, struct nve_sched_cmd, struct nve_cmd_buffer,
the 64-bit completion fence in nve_wait_cmd_completion(), and struct
amdgpu_nve_fw_log all use native host-endian accesses, which breaks NVE
boot and ring tracking on big-endian hosts.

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
Could nve_v0_5_sw_init() reuse SOC_v2_1_IH_CLIENTID_NVE instead of adding a
duplicate SOC15_IH_CLIENTID_NVE alias?

drivers/gpu/drm/amd/include/soc_v2_0_ih_clientid.h (already included by
amdgpu_irq.h) defines SOC_v2_1_IH_CLIENTID_NVE =3D 0x0c with a matching ent=
ry
in soc_v2_0_ih_clientid_name[], whereas adding an alias to enum
soc15_ih_clientid leaves soc15_ih_clientid_name[0x0c] at "SE2SH".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184936.2742=
365-1-ruijing.dong@amd.com?part=3D6
