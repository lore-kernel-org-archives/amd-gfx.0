Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05463606A32D
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 01:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hd88Ga+e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DD5C10E11A;
	Sat, 19 Dec 2026 01:22:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2C7110E4CB
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 01:22:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 322B241186;
 Sat, 19 Dec 2026 01:22:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDEE11F000D9;
 Sat, 19 Dec 2026 01:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797643360;
 bh=/+ikYhTX/I/WGdeaPN/jvn/snfcWFoKyQK+LfY8L2cU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hd88Ga+e9xtZ6iG5Y3TnNZTfi4OWg2y/B8DMW0aTBsHqCTGRU0vVJGzXzAnFx+/ld
 MGnsLebfEPTkiBOE2sH9CsBTJvQuLc99TNSmr8QRnO1M6St7AkUzWPOBdpcWeK7FeG
 e1CIL8gu4/q9QTgyl0DLe1lpBSXcqkDJ2HcZIbXaW0W2ywve/oi17FrV9S2ik89yyE
 ZBIO2JSP1R81wgdrB1rpoZP025XkRuZgUDU23kg4vUINnpH0g8q0Zy9a0sXRVRWcOh
 N15EeOQS2rancl3WyoKUof8LueIWF3gsq87eN1wTR6amQfB6skisVgLIjimBDh/2FM
 4DlhX5UDuLkXQ==
Message-ID: <sashiko-outbox-278890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 08/11] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218232321.120056-9-ruijing.dong@amd.com>
References: <20261218232321.120056-1-ruijing.dong@amd.com>
 <20261218232321.120056-9-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 01:22:39 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdgpu: NVE resets force-signal wiped VM flush fences with
  stale VMIDs
- [Medium] drm/amdgpu: nve_v0_5_add_queues() wipes pending jobs and VM
  flushes
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  deadlock
- [Medium] drm/amdgpu: stale mailbox regs not cleared on warm NVE SSS
  restart
- [Low] drm/amdgpu: nve_v0_5_reset_instance() mixes goto unlock and
  scoped_guard()
- [Low] drm/amdgpu: coarse 1-2 ms polling sleeps in NVE v0.5 firmware
  waits
- [Low] drm/amdgpu: nve_add_cmd_header() leaves stale union bytes in
  reused slots
--

commit 9bdf804980a9ebd0e06c928f695c1cb2f95d1a9f
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power
gating, reset sequencing, scheduler command queue helpers, per-engine
ring functions, and decode/encode/JPEG/VPP IB tests, and registers the
NVE IP block type.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..149c2359850c1
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +static struct nve_sched_cmd *
> +nve_add_cmd_header(struct amdgpu_nve_inst *vinst, uint32_t command)
> +{
> +	struct amdgpu_nve_cmd_ring *ctrl =3D &vinst->cmd_ring_ctrl;
> +	struct nve_sched_cmd *pcmd =3D (struct nve_sched_cmd *)ctrl->buf_cpu_ad=
dr +
> +				     ctrl->wptr;
> +
> +	pcmd->header =3D cpu_to_le32((command << NVE_CMD_HDR_TYPE__SHIFT) |
> +				   (NVE_FIRMWARE_VERSION_MAJOR << NVE_CMD_HDR_MAJOR__SHIFT) |
> +				   (NVE_FIRMWARE_VERSION_MINOR << NVE_CMD_HDR_MINOR__SHIFT));
> +
> +	return pcmd;
> +}

[Severity: Low]
Should nve_add_cmd_header() zero *pcmd before writing the header?

The 8-entry scheduler command ring is only zeroed during sw_init and
resume, and callers only populate their own union member in struct
nve_sched_cmd (as little as 1 byte for ss_type).  Once ctrl->wptr wraps,
recycled descriptors retain stale payload and padding bytes from earlier
commands.

[ ... ]

> +static int nve_wait_cmd_completion(struct amdgpu_nve_inst *vinst)
> +{
> +	struct amdgpu_device *adev =3D vinst->adev;
> +	struct amdgpu_nve_cmd_ring *ctrl =3D &vinst->cmd_ring_ctrl;
> +	__le64 *fence_addr =3D ctrl->fence_cpu_addr;
> +	uint64_t fence_value =3D ctrl->fence_seq;
> +	unsigned long deadline =3D jiffies + msecs_to_jiffies(NVE_WAIT_COMPLETI=
ON);
> +	ktime_t t_start =3D ktime_get();
> +	int r;
> +
> +	while (le64_to_cpu(READ_ONCE(*fence_addr)) < fence_value) {
> +		r =3D nve_check_cmdq_errors(vinst);
> +		if (r)
> +			return r;
> +
> +		if (time_after(jiffies, deadline)) {
> +			dev_err(adev->dev,
> +				"NVE cmd timeout after %lld us: fence got 0x%llx, expected 0x%llx, S=
TATUS1=3D0x%x STATUS2=3D0x%x\n",
> +				ktime_us_delta(ktime_get(), t_start),
> +				le64_to_cpu(READ_ONCE(*fence_addr)), fence_value,
> +				RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS1),
> +				RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_STATUS2));
> +			return -ETIMEDOUT;
> +		}
> +
> +		usleep_range(1000, 2000);
> +	}
> +
> +	return nve_check_cmdq_errors(vinst);
> +}

[Severity: Low]
Is a 1-2 ms usleep_range() on the first poll miss too coarse for these
firmware handshakes?

The first read of *fence_addr runs immediately after writing
mmNVE_SCHED_CMDQ_WPTR, so every scheduler command pays a 1-2 ms sleep
floor, and nve_init_cmd_queue(), nve_wait_sss_log_status(), and
nve_wait_sss_boot() use the same 1-2 ms loop.  On NVE v0.5.1+,
amdgpu_nve_ring_begin_use() runs these waits sequentially under
vinst->reset_mutex on runtime wake, stalling all four NVE rings for
several milliseconds per idle wake.  Starting with shorter microsecond
polls or progressive backoff would avoid stacking those sleeps.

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
> +		.cookie         =3D cpu_to_le32(NVE_CMD_BUFFER_COOKIE),
> +		.stack_at_index =3D cpu_to_le32(NVE_AT_INDEX_STACK),
> +		.code_at_index  =3D cpu_to_le32(NVE_AT_INDEX_CODE),
> +		.data_at_index  =3D cpu_to_le32(NVE_AT_INDEX_DATA),
> +	};
> +
> +	return psp_execute_ip_fw_load(&vinst->adev->psp, &ucode);
> +}

[Severity: Medium]
Can acquiring adev->psp.mutex via psp_execute_ip_fw_load() during runtime
ungate deadlock with dma_fence signaling?

When waking from full power-gating, amdgpu_nve_ring_begin_use() runs on
the drm_sched run_job path (inside the dma_fence signaling critical
section) and calls nve_psp_post_load() -> psp_execute_ip_fw_load() ->
acquire_psp_cmd_buf(), which locks adev->psp.mutex.  Meanwhile,
psp_read_spirom_debugfs_open() and amdgpu_psp_vbflash_write() hold
adev->psp.mutex across GFP_KERNEL / TTM BO allocations that can enter
reclaim or eviction and wait on an in-flight NVE dma_fence:

CPU0                              CPU1
----                              ----
dma_fence_begin_signalling()
                                  lock(&adev->psp.mutex)
                                  alloc / TTM eviction
                                    dma_fence_wait(nve_fence)
lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: drm_sched_run_job_work() -> amdgpu_job_run() ->
      amdgpu_nve_ring_begin_use() -> nve_v0_5_set_pg_state_full() ->
      nve_psp_post_load() -> acquire_psp_cmd_buf()
CPU1: psp_read_spirom_debugfs_open() -> amdgpu_bo_create_kernel()

> +static int nve_v0_5_add_queues(struct amdgpu_nve_inst *vinst, uint32_t t=
o_add)
> +{
> +	struct amdgpu_device *adev =3D vinst->adev;
> +
> +	for (int q =3D 0; q < NVE_QUEUE_TYPE__MAX; q++) {
> +		int r;
> +
> +		if (!(to_add & BIT(q)))
> +			continue;
> +
> +		nve_v0_5_init_ring_ctx(vinst, q);
> +		r =3D nve_add_queue(vinst, q, 0);
> +		if (r) {
> +			dev_err(adev->dev, "add %s queue failed (%d)\n",
> +				amdgpu_nve_queue_info[q].name, r);
> +			return r;
> +		}
> +		WRITE_ONCE(vinst->queues_up, vinst->queues_up | BIT(q));
> +		dev_dbg(adev->dev, "NVE[%d]: queue %s added\n", vinst->inst,
> +			amdgpu_nve_queue_info[q].name);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can nve_v0_5_init_ring_ctx() wipe pending jobs and VM flushes left in
ring[q] after an earlier power-on failure?

Because amdgpu_nve_ring_begin_use() returns void when set_pg_state()
fails, amdgpu_ib_schedule() still emits job 1's VM_INVALIDATE,
hw_vm_fence (stored in id->last_flush), IB, and hw_fence into ring[q],
while nve_v0_5_ring_doorbell() returns early.  If job 2 for the same VM
runs before job 1 times out, amdgpu_vmid_grab_used() sees id->last_flush
matching the ring's fence_context and leaves job2->vm_needs_flush false.

When job 2's set_pg_state() then succeeds, nve_v0_5_init_ring_ctx()
resets ring->wptr to 0 and clears the ring buffer, erasing job 1 and its
VM_INVALIDATE.  Job 2 then executes with stale MMHUB0 TLB or page-table
state, and its completion signals job 1's unexecuted fence and
id->last_flush with error 0.

[ ... ]

> +static int nve_v0_5_start_sss(struct amdgpu_nve_inst *vinst)
> +{
> +	struct amdgpu_device *adev =3D vinst->adev;
> +	int r;
> +
> +	if (vinst->subsys_up & BIT(NVE_SUB_SYSTEM__SSS))
> +		return 0;
> +
> +	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS1, 0);
> +	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS2, 0);
> +	nve_enable_logging(vinst, NVE_SUB_SYSTEM__SSS);
> +	r =3D nve_psp_post_load(vinst);
> +	if (r) {
> +		dev_err(adev->dev,
> +			"PSP post-load failed (%d); aborting NVE start\n", r);
> +		return r;
> +	}
> +
> +	/* PSP boots the scheduler core; the driver only waits for it. */
> +	r =3D nve_wait_sss_boot(vinst);
> +	if (r)
> +		return r;
> +	r =3D nve_wait_sss_logging(vinst);
> +	if (r)
> +		return r;
> +	r =3D nve_init_cmd_queue(vinst);
> +	if (r) {
> +		dev_err(adev->dev, "command queue init failed (%d)\n", r);
> +		return r;
> +	}
> +	vinst->subsys_up |=3D BIT(NVE_SUB_SYSTEM__SSS);
> +
> +	return 0;
> +}

[Severity: Medium]
Does a warm SSS restart leave mmNVE_SCHED_CMDQ_ENABLE,
mmNVE_SCHED_CMDQ_STATUS1, and mmNVE_SCHED_LOG_CONFIG_STATUS holding stale
values from the previous session?

On paths that reboot SSS without dropping the NVE power rail (such as
S0ix resume or platforms without SMU slice control), nve_v0_5_start_sss()
only clears SYS_STATUS1 and SYS_STATUS2, and nve_init_cmd_queue() never
clears CMDQ_ENABLE or CMDQ_STATUS1 before resetting WPTR and RPTR.  A
booting SSS can therefore see an already-enabled command queue over the
newly zeroed context BO, or nve_wait_sss_logging() and
nve_init_cmd_queue() can return early on stale READY/DONE bits, breaking
reset recovery or resume.

[ ... ]

> +static int nve_v0_5_reset_instance(struct amdgpu_nve_inst *vinst,
> +				   struct amdgpu_fence *timedout_fence)
> +{
> +	struct dma_fence *guilty =3D timedout_fence ? &timedout_fence->base : N=
ULL;
> +	struct amdgpu_device *adev =3D vinst->adev;
> +	int r, j;
> +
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
> +	scoped_guard(mutex, &vinst->doorbell_lock)
> +		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
> +
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
> +	if (r) {
> +		dev_err(adev->dev, "reset: power off failed (%d)\n", r);
> +		goto unlock;
> +	}

[ ... ]

> +unlock:
> +	if (!r) {
> +		for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +			if (nve_v0_5_queue_active(j))
> +				drm_sched_wqueue_start(&vinst->ring[j].sched);
> +		}
> +	} else {
> +		dev_err(adev->dev,
> +			"instance[%d] reset failed (%d); leaving rings stopped for upper-laye=
r escalation\n",
> +			vinst->inst, r);
> +		WRITE_ONCE(vinst->gated, true);
> +		scoped_guard(mutex, &vinst->doorbell_lock)
> +			WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
> +		/* Force power off so cur_state is truthful after a failed start. */
> +		nve_v0_5_abort_start(vinst);
> +	}
> +
> +	mutex_unlock(&vinst->reset_mutex);
> +	return r;
> +}

[Severity: Low]
This isn't a bug, but nve_v0_5_reset_instance() mixes manual
mutex_lock()/goto unlock for vinst->reset_mutex with scoped_guard() for
vinst->doorbell_lock.  Kernel cleanup-API convention is to use either
scope-based guards or explicit lock/unlock consistently within a
function.

> +static int nve_v0_5_reset_queue(struct amdgpu_nve_inst *vinst,
> +				enum nve_queue_type q,
> +				struct amdgpu_fence *timedout_fence)
> +{
> +	struct dma_fence *guilty =3D timedout_fence ? &timedout_fence->base : N=
ULL;
> +	struct amdgpu_ring *ring =3D &vinst->ring[q];
> +	int r;
> +
> +	guard(mutex)(&vinst->reset_mutex);
> +
> +	if (READ_ONCE(vinst->gated) || vinst->cur_state !=3D AMD_PG_STATE_UNGAT=
E ||
> +	    !(vinst->queues_up & BIT(q)) ||
> +	    (nve_queue_to_slices(q) & ~READ_ONCE(vinst->adev->nve.pg.slices)))
> +		return -ENODEV;
> +
> +	/* New jobs on @q wait in begin_use until the queue is back. */
> +	WRITE_ONCE(vinst->queues_up, vinst->queues_up & ~BIT(q));
> +	r =3D nve_reset_engine(vinst, amdgpu_nve_queue_info[q].reset_target);
> +	if (r)
> +		return r;
> +
> +	r =3D nve_v0_5_remove_queue(vinst, q);
> +	if (r)
> +		return r;
> +
> +	nve_v0_5_init_ring_ctx(vinst, q);
> +	r =3D nve_add_queue(vinst, q, 0);
> +	if (r)
> +		return r;
> +
> +	amdgpu_fence_driver_force_completion(ring, guilty);
> +	WRITE_ONCE(vinst->queues_up, vinst->queues_up | BIT(q));
> +
> +	return nve_v0_5_validate_queue(ring);
> +}

[Severity: High]
Can force-completing wiped hw_vm_fences here and in
nve_v0_5_reset_instance() allow subsequent MMHUB0 jobs to skip
VM_INVALIDATE and run with stale page tables?

When a job with a queued VM_INVALIDATE sits behind a hanging job on an
NVE ring, nve_v0_5_init_ring_ctx() discards that packet and
amdgpu_fence_driver_force_completion() signals its hw_vm_fence with
-ECANCELED while id->last_flush still points to it.
amdgpu_vmid_grab_used() checks only dma_fence_is_signaled(id->last_flush)
and ignores fence->error, so the VMID manager treats the wiped flush as
done.

amdgpu_job_timedout() only increments adev->gpu_reset_counter after
amdgpu_ring_reset() returns 0 (and does not increment it if
nve_v0_5_validate_queue() fails):

CPU0 (timedout reset)             CPU1 (sibling MMHUB0 ring)
nve_v0_5_init_ring_ctx()
  wipes queued VM_INVALIDATE
amdgpu_fence_driver_force_completion()
  signals id->last_flush (-ECANCELED)
nve_v0_5_validate_queue()
                                  amdgpu_vmid_grab_used()
                                    dma_fence_is_signaled(last_flush) =3D=
=3D true
                                    vm_needs_flush =3D false
                                  amdgpu_vm_flush()
                                    had_gpu_reset() =3D=3D false  <-- skips=
 flush
amdgpu_job_timedout()
  atomic_inc(&gpu_reset_counter)

In nve_v0_5_reset_instance(), the same window also covers all restarted
NVE rings after drm_sched_wqueue_start().  Even after gpu_reset_counter
is incremented, id->last_flush remains signaled, so two concurrent MMHUB0
jobs for the same VM both see vm_needs_flush =3D=3D false, and the first
updates id->current_gpu_reset_count in amdgpu_vm_flush() before hardware
executes the flush, letting the second skip VM_INVALIDATE.

Jobs can then execute against stale MMHUB0 TLB entries or a previously
bound process page directory, causing GPU VM faults or cross-process
memory corruption.  Resetting the affected MMHUB0 VMIDs (for example via
amdgpu_vmid_reset()) before amdgpu_fence_driver_force_completion() would
force a fresh flush on the next grab.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218232321.1200=
56-1-ruijing.dong@amd.com?part=3D8
