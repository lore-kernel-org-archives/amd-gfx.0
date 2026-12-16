Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1C1606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmrGQe9V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 016BB10E6B7;
	Wed, 16 Dec 2026 00:49:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A333D10E144
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:49:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9296662619;
 Wed, 16 Dec 2026 00:49:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2ED1F00936;
 Wed, 16 Dec 2026 00:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797382175;
 bh=d+aYtNUOLj4JcoOKGHtwynCDYEPD/bpv0JCzeFzk9ow=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VmrGQe9Vgg9uf1xNffzVC4OgwawPJ6eio+NlEZtV53EYaDxUqTHNc7bnqt9ULBWO6
 hzXtzRzbJlVcfsYhKoHA2D/Lfqcbw6JN2oi/jafBcMuhh6wuP2uXjT34gaDwftrbeA
 hOPdc/Gqsr3wnDWXowSXN1EAzqjOd5lv0yd1PqDDzAeEMU/0epfb1Y4iQ+Fo/pITKW
 FL08+B3Ibe6foXA9Z9P1rmUOCyWVl0w4D9GYq4QgwROzEmq+3EmHMpMAR+4a0+scGl
 UdUv9XI3qv+/wY0uCcnoK8u5MFml+8vslQjMrqWLgaF87XtbVzXtFgDzMa+Iowbtql
 /g205aUGMKOQw==
Message-ID: <sashiko-outbox-271732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216002138.3243686-7-ruijing.dong@amd.com>
References: <20261216002138.3243686-1-ruijing.dong@amd.com>
 <20261216002138.3243686-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 00:49:34 +0000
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

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Medium] drm/amdgpu: nve_v0_5_stop() runs unclocked MMIO and cmds
  after power-on fail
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
- [Low] drm/amdgpu: missing fw->size bounds check in
  amdgpu_nve_early_init()
- [Low] drm/amdgpu: nve_v0_5_resume() leaves sched.ready true on
  cold_init() fail
- [Low] drm/amdgpu: missing U32_MAX disconnect guard in
  nve_check_cmdq_errors()
- [Low] drm/amdgpu: unbalanced amdgpu_nve_pg_init()/fini() leaks pg.lock
  on error
- [Low] drm/amdgpu: missing little-endian conversions in NVE v0.5 DMA
  structs
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
- [Low] drm/amdgpu: DSS session leak on DESTROY fail in
  nve_v0_5_dss_ring_test_ib()
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
  vinst->queues_up
- [Low] drm/amdgpu: duplicate SOC15_IH_CLIENTID_NVE alias instead of SOC
  v2.1 ID
--

commit b7c2661a44fa1fa581746f0796036c7d648b5926
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power
gating, reset, ring, firmware command queue, and IB test support, and
registers the NVE IP block type and interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..bf4aec4b58fe6
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +	nve_v0_5_check_queue_info();
> +	amdgpu_nve_pg_init(adev);
> +	adev->nve.set_power =3D nve_v0_5_set_power;

[Severity: Low]
Is adev->nve.pg.lock leaked on early_init and sw_init error paths?

amdgpu_nve_pg_init() initializes pg.lock here, but nve_v0_5_early_init()
returns without calling amdgpu_nve_pg_fini() if amdgpu_nve_early_init()
fails.  amdgpu_nve_pg_fini() is also only called from nve_v0_5_sw_fini(), so
if nve_v0_5_sw_init() fails or another IP block fails before
ip_block->status.sw is set, nve_v0_5_early_fini() releases adev->nve.fw
without destroying pg.lock.

> +	for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +		adev->nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;
> +		r =3D amdgpu_nve_early_init(adev, i);
> +		if (r)
> +			return r;
> +	}

[Severity: Low]
Can amdgpu_nve_early_init() read past adev->nve.fw->data on a truncated
firmware image?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
without enforcing minimum header sizes.  A short firmware file whose
size_bytes matches its length passes validation, and amdgpu_nve_early_init()
then reads struct common_firmware_header and struct nve_firmware_header_v1_0
fields past the end of adev->nve.fw->data.

[ ... ]

> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;
> +	if (ring->wptr_cpu_addr)
> +		*ring->wptr_cpu_addr =3D 0;
> +	amdgpu_ring_clear_ring(ring);

[Severity: Low]
Can nve_v0_5_init_ring_ctx() race with amdgpu_ring_alloc() on peer rings?

When one queue wakes a gated instance via nve_v0_5_cold_init(),
nve_v0_5_init_inst_ctx() resets every active ring without stopping peer
schedulers:

CPU0 (queue q1)                   CPU1 (queue q2)
nve_v0_5_cold_init()              amdgpu_ring_alloc()
  ...                               ring->wptr_old =3D ring->wptr; <-- race
  nve_v0_5_init_ring_ctx(q2)
    ring->wptr =3D 0;  <-- race
    ring->wptr_old =3D 0;
                                    ring->funcs->begin_use(ring)

Because amdgpu_ring_alloc() reads ring->wptr and writes ring->wptr_old
before begin_use() acquires vinst->reset_mutex, this causes a data race
under KCSAN and can leave ring->wptr_old inconsistent with ring->wptr.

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
free ring->ring_backup or corrupt writeback slot 0?

amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] before
allocating writeback slots, ring_backup, and the ring BO.  Because
amdgpu_nve_sw_fini() calls amdgpu_ring_fini() on every ring slot in the
instance, it also runs on the failed ring:

- if amdgpu_bo_create_kernel() failed, amdgpu_ring_init() already called
  kvfree(ring->ring_backup) without clearing ring->ring_backup, so
  amdgpu_ring_fini() double frees it;
- if an earlier allocation failed, zero *_offs fields cause
  amdgpu_ring_fini() to call amdgpu_wb_free(adev, 0), clearing bit 0 of
  adev->wb.used owned by another subsystem.

Calling amdgpu_nve_setup_ucode() before ring init also leaves a dangling
pointer in adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw once
amdgpu_nve_sw_fini(adev, 0) releases adev->nve.fw.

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
Should nve_check_cmdq_errors() and nve_submit_cmd() guard against an
all-ones status1 read?

Unlike the other MMIO polls in this file, nve_check_cmdq_errors() does not
check status1 =3D=3D U32_MAX.  On PCIe link loss, 0xffffffff matches all bi=
ts of
NVE_SCHED_CMDQ_STATUS1_ERROR_MASK, causing nve_decode_cmdq_error() to log
three spurious firmware protocol errors and return -EINVAL instead of -EIO.

nve_submit_cmd() also writes 0xfffffff1 back to mmNVE_SCHED_CMDQ_STATUS1 on
an all-ones read, and because nve_v0_5_stop() and nve_v0_5_start_subsystem()
only abort early on -ETIMEDOUT, they continue submitting remaining commands
to the disconnected device.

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
Can calling psp_execute_ip_fw_load() during runtime ungate deadlock on
adev->psp.mutex against dma_fence signaling?

When a gated NVE queue wakes in amdgpu_nve_ring_begin_use(), it runs on the
drm_sched run_job() dma_fence signaling path and calls nve_psp_post_load()
-> psp_execute_ip_fw_load() -> acquire_psp_cmd_buf(), which locks
adev->psp.mutex.  Elsewhere in amdgpu_psp.c, amdgpu_psp_vbflash_write() and
psp_read_spirom_debugfs_open() hold adev->psp.mutex across GFP_KERNEL
allocations and amdgpu_bo_create_kernel(), which can enter direct reclaim or
TTM eviction waiting on an in-flight NVE dma_fence:

CPU0                              CPU1
----                              ----
dma_fence_signaling (NVE)
                                  lock(&adev->psp.mutex)
lock(&adev->psp.mutex)
                                  wait(NVE dma_fence)

 *** DEADLOCK ***

CPU0: drm_sched_run_job_work() -> ... -> amdgpu_nve_ring_begin_use() ->
      nve_v0_5_start_sss() -> nve_psp_post_load() -> acquire_psp_cmd_buf()
CPU1: psp_read_spirom_debugfs_open() -> amdgpu_bo_create_kernel() ->
      TTM eviction / direct reclaim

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
Can a failed ungate let a peer queue's nve_v0_5_cold_init() wipe an active
ring mid-submission?

Because amdgpu_nve_ring_begin_use() returns void, a ring whose ungate fails
still proceeds through amdgpu_ib_schedule(), while cur_state remains
AMD_PG_STATE_GATE and vinst->gated remains true:

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_nve_ring_begin_use(q1)
  nve_v0_5_set_pg_state_full()
    nve_v0_5_start() fails
    nve_v0_5_abort_start()
  unlock(reset_mutex), return
amdgpu_ib_schedule(q1)
  nve_v0_5_ring_ib_begin()        amdgpu_nve_ring_begin_use(q2)
  emit packets / advance wptr       lock(reset_mutex)
                                    nve_v0_5_cold_init()
                                      memset_io(context) <-- wipes q1
                                      nve_v0_5_init_ring_ctx(q1)
  nve_v0_5_close_frame()  <-- corrupted wptr / WARN_ON_ONCE

This corrupts the in-flight frame, can trip WARN_ON_ONCE(total_dw >
NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and can expose a torn frame to
firmware if queue q2's wake-up succeeds.

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Should nve_v0_5_set_pg_state_clk_only() check vinst->queues_up when already
ungated?

If nve_v0_5_reset_queue() fails on NVE v0.5.0 after clearing BIT(q) from
vinst->queues_up, cur_state stays AMD_PG_STATE_UNGATE.  Before the fallback
instance reset runs, a concurrent direct IB from
amdgpu_debugfs_test_ib_show() enters amdgpu_nve_ring_begin_use(), gets 0
from nve_v0_5_set_pg_state_clk_only(), and submits to an unregistered queue,
causing the test IB to time out and clear ring->sched.ready.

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
> +	}

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with
amdgpu_debugfs_test_ib_show() and PCI AER recovery?

Neither reset path takes adev->reset_domain->sem or drains in-flight direct
submissions (vinst->submit_cnt[]).  amdgpu_debugfs_test_ib_show() and
amdgpu_pci_error_detected() hold down_write(&adev->reset_domain->sem)
outside reset_domain->wq and stop schedulers without canceling an
already-running timeout worker:

CPU0 (job timeout reset)          CPU1 (debugfs test_ib)
nve_v0_5_reset_instance()         down_write(&reset_domain->sem)
  lock(reset_mutex)               drm_sched_wqueue_stop(...)
  ...                             amdgpu_ib_ring_tests()
  smp_store_release(&gated, 0)
                                    amdgpu_nve_ring_begin_use() (fast path)
  nve_v0_5_validate_queue(j)        amdgpu_ib_schedule(j) <-- corrupts ring
  drm_sched_wqueue_start(j)  <-- unparks sched under reset_domain->sem

Direct submissions already in flight before gated =3D true also race with
nve_v0_5_cold_init() wiping the rings and context BO.  Similarly,
nve_v0_5_reset_queue() does not drain submit_cnt[q], leaves BIT(q) set
during nve_reset_engine(), and restores BIT(q) before force-completion and
validation.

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
Can a slice power-on failure here cause nve_v0_5_stop() to issue unclocked
MMIO accesses and scheduler commands?

On NVE v0.5.0, clock-only idle gating clears adev->nve.pg.slices to 0 while
leaving vinst->subsys_up non-zero.  If amdgpu_nve_pg_power_switch_on() fails
here, the error is dropped and nve_v0_5_full_gate() calls nve_v0_5_stop()
with AMD_NVE_SLICE_BASE still off:

- nve_v0_5_stop() reads mmNVE_SCHED_SYS_STATUS1 without checking
  AMD_NVE_SLICE_BASE;
- for NVE_SUB_SYSTEM__SSS, need evaluates to 0 because no active queue in
  NVE_V0_5_ACTIVE_QUEUES belongs to SSS, bypassing the slice guard and
  calling nve_disable_logging() on unclocked registers (and ignoring -EIO);
- nve_v0_5_remove_queue() -> nve_submit_cmd() then trips
  WARN_ON_ONCE(!(READ_ONCE(adev->nve.pg.slices) & AMD_NVE_SLICE_BASE)),
  writes unclocked MMIO registers, and stalls up to NVE_WAIT_COMPLETION.

Overwriting r also hides the power-on error if nve_v0_5_full_gate() returns
0.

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
Can an in-flight drm_sched worker race with nve_v0_5_hw_fini() to re-power
NVE or access unmapped MMIO?

During amdgpu_device_fini_hw(), amdgpu_fence_driver_hw_fini() force-complet=
es
fences on unplug without stopping schedulers, and nve_v0_5_hw_fini() only
clears sched.ready without calling drm_sched_wqueue_stop() or draining
vinst->submit_cnt[] (nve_v0_5_suspend() leaves sched.ready set as well):

CPU0 (unload / unplug)            CPU1 (drm_sched_run_job_work)
                                  amdgpu_ib_schedule()
                                    check ring->sched.ready (true)
nve_v0_5_hw_fini()
  set_rings_ready(false)
  nve_v0_5_stop_all()
    nve_v0_5_full_gate()
    unlock(reset_mutex)
                                    amdgpu_nve_ring_begin_use()
                                      set_pg_state(UNGATE) <-- re-powers NVE
amdgpu_device_unmap_mmio()
                                    nve_v0_5_ring_set_wptr() <-- unmapped B=
AR

A worker that takes the fast path before vinst->gated is set to true after
nve_v0_5_full_gate() can also power slices back on outside reset_mutex and
re-arm vinst->idle_work in amdgpu_nve_ring_end_use() after cancellation.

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
Does an early return on nve_v0_5_cold_init() failure leave ring->sched.ready
set to true?

nve_v0_5_suspend() preserves sched.ready and relies on nve_v0_5_hw_init() to
clear it on a failed resume.  If nve_v0_5_cold_init() fails (for example
with -ENODEV on an unplugged device), nve_v0_5_resume() returns before
nve_v0_5_hw_init(), leaving active rings marked ready while
ip_block->status.hw stays false and teardown skips nve_v0_5_hw_fini().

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
If building or submitting NVE_MSG_DESTROY fails after NVE_MSG_CREATE
succeeded, does this leak DSS session handle 0 and free session_buf while
firmware still references it?

Because fence is cleared to NULL before building NVE_MSG_DESTROY, jumping to
error: calls amdgpu_ib_free(&session_buf, NULL) immediately while DSS
firmware still holds open session handle 0 pointing at ctx_gpu_addr.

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
Should the DMA-shared firmware control structures use __le32/__le64 and
little-endian conversions?

Unlike the IB test helpers in nve_v0_5.c (which use __le32 and
cpu_to_le32()), struct nve_cmd_buffer, struct nve_sched_cmd, struct
nve_sched_cmd_ring_ctx, the 64-bit completion fence in
nve_wait_cmd_completion(), and struct amdgpu_nve_fw_log in
nve_v0_5_init_inst_ctx() all use host-endian accesses, which breaks NVE
boot, command completion, ring pointers, and doorbell lookup on big-endian
hosts.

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
Can nve_v0_5_sw_init() reuse SOC_v2_1_IH_CLIENTID_NVE from
soc_v2_0_ih_clientid.h instead of adding a duplicate alias here?

soc_v2_0_ih_clientid.h (already included via amdgpu_irq.h) defines
SOC_v2_1_IH_CLIENTID_NVE =3D 0x0c with a matching "NVE" entry in
soc_v2_0_ih_clientid_name[], whereas adding SOC15_IH_CLIENTID_NVE here
leaves soc15_ih_clientid_name[0x0c] as "SE2SH" contrary to the header
comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216002138.3243=
686-1-ruijing.dong@amd.com?part=3D6
