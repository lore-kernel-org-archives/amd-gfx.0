Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EC1606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBSP+r9p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB72510E6E9;
	Fri, 18 Dec 2026 05:42:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A314410EA7C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:41:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1839E61400;
 Fri, 18 Dec 2026 05:41:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D0F1F000D9;
 Fri, 18 Dec 2026 05:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797572516;
 bh=ZgUEfqUHPQbmLo7A55pNlo7NMMZcDaxz016+kFInLPc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XBSP+r9p3+16i7c6Y4j0Y5IJWACbHSm7lQIbvvS000YqiBBr/CCfAoXopKvojt6Qm
 GeMqgbtSpuFWfk4KzBeMiFbzEjkL/6QAkoSs0zJsk5kDeyAqK+32xX59oSlpD9aEOs
 O4C7VlL1bRnxGzZwgTQRjVxAh3RCzFf0Qk7lM7Sm39A/0SNIJI1kaTLeFvf3/24NdI
 6E+6wpepRMaPfd3PvwIaqmpDQtVVzlYai+iX0FRfsn7SagDUmUSesoelBN2dapleBN
 MiOJ4yHiMKiF0WSxbaXC4arU1Z407ldCGjm7X1BZcbpF83c9chHtpNfN3ELmUfa04G
 5Oyvz62aP61vA==
Message-ID: <sashiko-outbox-276776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218051609.2976483-7-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
 <20261218051609.2976483-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:41:56 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/amdgpu: NVE resets signal wiped VM flush fences with stale
  last_flush
- [High] drm/amdgpu: concurrent NVE timeout resets race on scheduler
  stop/start
- [Medium] drm/amdgpu: nve_v0_5_add_queues() wipes pending jobs and VM
  flushes
- [Medium] drm/amdgpu: stale scheduler mailbox registers not cleared on
  warm SSS restart
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  AB-BA deadlock
- [Low] drm/amdgpu: nve_add_cmd_header() leaves stale union bytes in
  reused slots
- [Low] drm/amdgpu: nve_v0_5_reset_instance() mixes goto unlock and
  scoped_guard()
- [Low] drm/amdgpu: coarse 1-2 ms polling sleeps in NVE v0.5 firmware
  waits
- [Low] drm/amdgpu: uncached VRAM doorbell reads and mutex MMIO RMW per
  NVE commit
--

commit 7bf51947d7ea146951b729ccb0f4031713ceeac5
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power-gati=
ng
and reset sequencing, ring buffer and firmware command queue helpers, and
per-engine IB tests.  It also registers the NVE IP block type and wires NVE
rings into IB ring tests and CG/PG state handling.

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
Should nve_add_cmd_header() zero *pcmd before filling the header?

The command ring holds 8 entries of struct nve_sched_cmd, whose 12-byte
union mixes 1-byte, 8-byte, and 10-byte payloads.  Once ctrl->wptr wraps
around, reused slots retain stale addresses and flags from earlier commands
in the unwritten union and padding bytes.

[ ... ]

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

[Severity: Low]
Can the unconditional usleep_range(1000, 2000) on the first poll miss add
avoidable multi-millisecond wake stalls?

nve_wait_cmd_completion() checks *fence_addr right after nve_submit_cmd()
writes mmNVE_SCHED_CMDQ_WPTR, so every firmware command pays a 1-2 ms sleep
floor; nve_init_cmd_queue(), nve_wait_sss_log_status(), and
nve_wait_sss_boot() do the same.  On NVE v0.5.1+, amdgpu_nve_ring_begin_use=
()
runs these waits sequentially under vinst->reset_mutex on the run_job path
after every 1-second idle gate, stalling all four NVE rings.

A short initial microsecond poll or progressive backoff before sleeping
1-2 ms would avoid those stalls.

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
Can acquiring adev->psp.mutex inside nve_psp_post_load() cause an ABBA
deadlock with dma_fence signaling?

CPU0                              CPU1
----                              ----
dma_fence_signaling (NVE)
                                  lock(&adev->psp.mutex)
                                  fs_reclaim / TTM eviction
                                    wait_for(NVE dma_fence)
lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: drm_sched_run_job_work() -> amdgpu_nve_ring_begin_use() ->
      nve_v0_5_set_pg_state_full() -> nve_psp_post_load() ->
      acquire_psp_cmd_buf()
CPU1: amdgpu_psp_vbflash_write() -> kvmalloc(..., GFP_KERNEL)

psp_read_spirom_debugfs_open() also holds adev->psp.mutex across
amdgpu_bo_create_kernel().  If reclaim or TTM eviction in either path waits
on a queued NVE fence while NVE is waking from full power-gating, both
threads deadlock.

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

[Severity: Medium]
Can nve_v0_5_init_ring_ctx() wipe pending packets and VM flushes left in
ring[q] after a transient power-on failure?

Because NVE rings allow multiple jobs in flight and
amdgpu_nve_ring_begin_use() returns void when set_pg_state() fails,
amdgpu_ib_schedule() still emits Job 1's NVE_RB_CMD_VM_INVALIDATE (updating
id->last_flush) and IB into ring[q] with BIT(q) still clear in queues_up.
Job 2 for the same VM then sees id->last_flush on the same fence context and
sets vm_needs_flush =3D false.

When Job 2's begin_use() succeeds, nve_v0_5_add_queues() calls
nve_v0_5_init_ring_ctx(), resetting ring->wptr to 0 and clearing ring[q].
Job 2 runs without the wiped VM flush against stale MMHUB0 TLB/PD state, and
when Job 2's fence completes, amdgpu_fence_process() silently signals Job 1
and id->last_flush with error 0.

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

[Severity: Medium]
Does a warm SSS restart leave mmNVE_SCHED_CMDQ_ENABLE,
mmNVE_SCHED_CMDQ_STATUS1, and mmNVE_SCHED_LOG_CONFIG_STATUS with stale
values?

On paths where the NVE power rail stays up (such as S0ix resume or SMU
15.0.5 slice power-gating), mmNVE_SCHED_CMDQ_ENABLE is never cleared back to
0.  Booting SSS after nve_v0_5_cold_init() zeroes context.vcpu_bo can let
firmware read the command queue while nve_init_cmd_queue() is resetting WPTR
and RPTR, or let status polls exit early on stale READY or DONE bits.

[ ... ]

> +static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32_t =
inst,
> +				   struct nve_sched_cmd_ring_ctx *ring_ctx)
> +{
> +	struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[inst];
> +	uint32_t fw_off =3D le32_to_cpu(READ_ONCE(ring_ctx->enable_doorbell_off=
set));
> +	uint32_t mask =3D le32_to_cpu(READ_ONCE(ring_ctx->enable_doorbell_mask)=
);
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
Can enable_doorbell_offset and enable_doorbell_mask be cached in host memory
after nve_add_queue() instead of reading them from VRAM on every commit?

context.vcpu_bo prefers VRAM, so these two reads are uncached WC PCIe BAR
reads on discrete GPUs even though firmware only back-fills them once when
adding the queue.  Holding the single per-instance vinst->doorbell_lock
across the synchronous MMIO read-modify-write also serializes commits across
all four active NVE engines.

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

[ ... ]

> +	/* Pairs with smp_load_acquire() of ->gated. */
> +	smp_store_release(&vinst->gated, false);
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

[Severity: High]
Can concurrent timeout resets on two active NVE rings race on
drm_sched_wqueue_stop() / drm_sched_wqueue_start() and corrupt the rings?

amdgpu_nve_ring_reset() only holds a read lock on reset_domain->sem, and
drm_sched_wqueue_stop() / drm_sched_wqueue_start() are not reference-counte=
d:

CPU0 (ring[DEC] timeout)          CPU1 (ring[ENC] timeout)
drm_sched_wqueue_stop(all)
                                  drm_sched_wqueue_stop(all)
mutex_lock(&vinst->reset_mutex)
                                  mutex_lock(&vinst->reset_mutex) (blocks)
... reset & validate ...
drm_sched_wqueue_start(all)
mutex_unlock(&vinst->reset_mutex)
                                  (acquires reset_mutex; scheds running!)
  [work_run_job submits to ENC]   nve_v0_5_cold_init() / init_ring_ctx()
                                    <-- races with live ring submissions

Without re-checking timedout_fence or re-stopping the schedulers under
serialization, CPU1 clears context.vcpu_bo and ring contexts and runs
nve_v0_5_validate_queue() concurrently with live work_run_job submissions.
The same race occurs if CPU1 is blocked on reset_mutex inside
nve_v0_5_reset_queue(), or if amdgpu_job_timedout() calls
drm_sched_wqueue_start() after amdgpu_nve_ring_reset() drops
reset_domain->sem while a sibling nve_v0_5_reset_instance() is in progress.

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
mutex_lock()/goto unlock unwinding for vinst->reset_mutex with
scoped_guard(mutex, &vinst->doorbell_lock).  Using either scope-based
cleanup or explicit lock/unlock consistently for both locks would match the
kernel cleanup API conventions.

> +static int nve_v0_5_reset_queue(struct amdgpu_nve_inst *vinst,
> +				enum nve_queue_type q,
> +				struct amdgpu_fence *timedout_fence)
> +{

[ ... ]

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
Does force-completing wiped hw_vm_fences here (and in
nve_v0_5_reset_instance()) allow concurrent AMDGPU_MMHUB0(0) jobs to skip
VM_INVALIDATE and execute against stale page tables?

nve_v0_5_init_ring_ctx() wipes unexecuted NVE_RB_CMD_VM_INVALIDATE packets
from the ring, and amdgpu_fence_driver_force_completion() signals their
hw_vm_fence while id->last_flush still points to it.  amdgpu_job_timedout()
only increments adev->gpu_reset_counter after amdgpu_ring_reset() returns 0
and drm_sched_wqueue_start() runs.

During nve_v0_5_validate_queue() (or if validation fails, in which case
gpu_reset_counter is never incremented), any concurrent AMDGPU_MMHUB0(0) job
reusing that VMID sees dma_fence_is_signaled(id->last_flush) =3D=3D true and
amdgpu_vmid_had_gpu_reset() =3D=3D false, skipping VM_INVALIDATE completely.
Even after gpu_reset_counter is incremented, two concurrent MMHUB0 jobs for
the same VM both receive vm_needs_flush =3D false in amdgpu_vmid_grab_used(=
);
the first restores id->current_gpu_reset_count in amdgpu_vm_flush() before
its flush executes, letting the second skip VM_INVALIDATE as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218051609.2976=
483-1-ruijing.dong@amd.com?part=3D6
