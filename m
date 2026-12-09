Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5305606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGMsPF+S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46F5D10ECA7;
	Wed,  9 Dec 2026 21:25:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30A1510E683
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:25:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 599A261F5E;
 Wed,  9 Dec 2026 21:25:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0CB1F0092B;
 Wed,  9 Dec 2026 21:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796851546;
 bh=HexuCjYsjW2qech9miy4bSuY9oZb2FvFXkjZdoR8rps=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kGMsPF+SQqt3CXk9ty0yYTXdBC6Fp/gp2EWxb8EMbBQSdyWaXUFJJWBlvabg4Qv+y
 Ht26BI4WM2cnINZ1XcG3Nd4FW7VICk2N70VcdkthxnsqJCwpRUcFxfw4OSHbAvIGgS
 KBgsEV1JA9ZZ/sZFFkot5r2019jA3udjY5sbdK1rJ0fufMyx8O+HP2FYXNWpjbUoTl
 3crM0H8nWgQnooxB2ebkuMHfMwESypKejFdx/sIT9w4/uZNuSKCAXCmTZxZCBdmw/H
 //u70zZUW/iCNxjpTOS8CqkCwLZDk7zN9Y6azOIjr8d6xwDbkLMvVHLSZcYSP9yMP5
 fKJNpKVkzN03g==
Message-ID: <sashiko-outbox-259747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] drm/amdgpu: add NVE common layer and firmware loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209210007.564033-5-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:25:45 +0000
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
- [High] drm/amdgpu: NVE idle worker races with GPU reset without
  reset_domain->sem
- [Medium] drm/amdgpu: unvalidated FW log offsets in
  amdgpu_debugfs_nve_fwlog_read()
- [Medium] drm/amdgpu: firmware leak on validation error in
  amdgpu_nve_early_init()
- [Medium] drm/amdgpu: missing fw->size check in amdgpu_nve_early_init()
- [Medium] drm/amdgpu: unguarded VRAM copy_buf and IOMEM access in NVE
  fwlog
- [Medium] drm/amdgpu: race between amdgpu_nve_resume() and NVE fwlog
  debugfs read
- [Medium] drm/amdgpu: NVE pg->slices desyncs from SMU on partial split
  power-off failure
- [Medium] drm/amdgpu: double jiffies read in amdgpu_nve_idle_release()
  can skip re-arming
- [Medium] drm/amdgpu: leak adev->nve.fw on init failures before NVE
  sw_fini
- [Medium] drm/amdgpu: missing read barrier in amdgpu_nve_queue_busy()
  on weak arches
- [Medium] drm/amdgpu: race between amdgpu_nve_resume() and debugfs
  fwlog reads
- [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
  AMDGPU_HW_IP_NUM
- [Medium] drm/amdgpu: missing runtime PM ref in
  amdgpu_debugfs_nve_fwlog_read()
- [Medium] drm/amdgpu: missing NVE entries in fdinfo and devcoredump IP
  name tables
- [Low] drm/amdgpu: spurious EOF in amdgpu_debugfs_nve_fwlog_read() on
  small reads
- [Low] drm/amdgpu: 32-bit jiffies wraparound in
  amdgpu_nve_idle_release()
--

commit b9fe0b1d7bbef247bd8c414d8f800b9660066858
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the common NVE infrastructure, single-bundle firmware
loading, ring and power-gating helpers, interrupt dispatch, and firmware
log debugfs support, along with the NVE ucode IDs, ring types, and UAPI
HW IP definitions.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..f742266287075
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c

[ ... ]

> +	r =3D amdgpu_ucode_request(adev, &adev->nve.fw,
> +				 AMDGPU_UCODE_REQUIRED,
> +				 "amdgpu/%s.bin", ucode_prefix);
> +	if (r) {
> +		dev_err(adev->dev, "Failed to load NVE firmware %s\n",
> +			ucode_prefix);
> +		return r;
> +	}

[Severity: Medium]
Does this error path leak adev->nve.fw when firmware validation fails?

amdgpu_ucode_request() intentionally leaves *fw allocated if
amdgpu_ucode_validate() returns -EINVAL, expecting every caller to pair
it with amdgpu_ucode_release().  Because an early_init failure leaves
status.sw false, amdgpu_device_ip_fini() never calls amdgpu_nve_sw_fini()
to release adev->nve.fw.

> +	fw_hdr =3D (const struct common_firmware_header *) adev->nve.fw->data;
> +	version_major =3D le16_to_cpu(fw_hdr->header_version_major);
> +
> +	switch (version_major) {
> +	case 1:
> +		nve_hdr =3D (const struct nve_firmware_header_v1_0 *) adev->nve.fw->da=
ta;
> +
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, sss, NVE_SUB_SYSTEM__SSS);
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, dss, NVE_SUB_SYSTEM__DSS);
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, ess, NVE_SUB_SYSTEM__ESS);
> +		NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, vpp, NVE_SUB_SYSTEM__VPP);

[Severity: Medium]
Can this read past the end of adev->nve.fw->data on a truncated firmware
image?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
and does not enforce a minimum size covering the 84-byte
struct nve_firmware_header_v1_0.  Should case 1 verify
adev->nve.fw->size >=3D sizeof(*nve_hdr) before dereferencing nve_hdr?

[ ... ]

> +int amdgpu_nve_pg_power_switch_off(struct amdgpu_nve_inst *vinst, uint32=
_t slices)
> +{
> +	struct amdgpu_device *adev =3D vinst->adev;
> +	struct amdgpu_nve_pg *pg =3D &adev->nve.pg;
> +	uint32_t release;
> +	int r =3D 0;
> +
> +	guard(mutex)(&pg->lock);
> +
> +	release =3D slices & pg->slices;
> +	if (!release)
> +		return 0;
> +
> +	WRITE_ONCE(pg->slices, pg->slices & ~release);
> +	r =3D adev->nve.set_power(adev, release, false);
> +	dev_dbg(adev->dev, "NVE pg: power-off slices 0x%x r=3D%d\n", release, r=
);
> +	if (r)
> +		WRITE_ONCE(pg->slices, pg->slices | release);
> +
> +	return r;
> +}

[Severity: Medium]
Can restoring all bits of release into pg->slices on error leave pg->slices
out of sync with the SMU?

In smu_v15_0_5_set_nve_slices(), a power-off covering AMD_NVE_SLICE_BASE
and ENC/DEC is split into two SMU calls: ENC/DEC are powered off and
cleared from smu->nve_slices.on first, and AMD_NVE_SLICE_BASE is powered
off second.  If the second call fails, unconditionally ORing release back
into pg->slices (here and in amdgpu_nve_pg_release()) marks ENC/DEC as on
even though hardware powered them off, so subsequent submissions skip
powering ENC/DEC back on and hang.

> +static bool amdgpu_nve_queue_busy(struct amdgpu_nve_inst *vinst, enum nv=
e_queue_type q)
> +{
> +	return atomic_read(&vinst->submit_cnt[q]) ||
> +	       amdgpu_fence_count_emitted(&vinst->ring[q]);
> +}

[Severity: Medium]
Is a read barrier missing between reading vinst->submit_cnt[q] and reading
ring->fence_drv.sync_seq inside amdgpu_fence_count_emitted()?

On weakly-ordered architectures, the logical OR does not order those two
loads:

CPU0 (submission)                 CPU1 (idle work)
amdgpu_nve_ring_begin_use()
  atomic_inc(&submit_cnt[q])
  smp_mb__after_atomic()
                                  WRITE_ONCE(vinst->gated, true)
                                  smp_mb()
                                  speculative load sync_seq (0 emitted)
amdgpu_fence_emit()
  sync_seq++
amdgpu_nve_ring_end_use()
  atomic_dec_and_test(&submit_cnt[q]) -> 0
                                  atomic_read(&submit_cnt[q]) -> 0
                                  returns false <-- gates active job

Using atomic_read_acquire(&vinst->submit_cnt[q]) or placing an smp_rmb()
before amdgpu_fence_count_emitted() pairs with atomic_dec_and_test() in
amdgpu_nve_ring_end_use().

[ ... ]

> +	for (int q =3D 0; q < NVE_QUEUE_TYPE__MAX; q++) {
> +		unsigned long until =3D READ_ONCE(vinst->last_used[q]) + AMDGPU_NVE_GA=
TE_DELAY;
> +		unsigned long wait;
> +
> +		/* A fence that ends does not queue this work: look again later. */
> +		if (amdgpu_nve_queue_busy(vinst, q))
> +			wait =3D AMDGPU_NVE_GATE_DELAY;
> +		else if (time_before(jiffies, until))
> +			wait =3D until - jiffies;
> +		else
> +			continue;

[Severity: Medium]
Can reading volatile jiffies twice here produce wait =3D=3D 0 and prevent
idle_work from being re-armed?

If jiffies equals until - 1 at time_before() and ticks to until before
until - jiffies is evaluated, wait becomes 0, need becomes non-zero, and
delay is overwritten with 0.  amdgpu_nve_idle_work_handler() then skips
schedule_delayed_work() while vinst->gated is still false, leaving NVE
ungated until another job runs.  Snapshotting unsigned long now =3D jiffies
once before the loop avoids this.

> +		need |=3D nve_queue_to_slices(q);
> +		if (!delay || wait < delay)
> +			delay =3D wait;
> +	}

[Severity: Low]
Can vinst->last_used[q] wrap around after 24.85 days on 32-bit kernels and
block NVE power-gating?

amdgpu_nve_idle_release() checks time_before(jiffies, until) for every
queue, including idle or inactive queues whose last_used[q] is never
updated or retired.  After 2^31 jiffies on 32-bit kernels, time_before()
turns true for those stale timestamps, keeping slices powered on and
scheduling idle_work weeks into the future.  Using 64-bit timestamps via
get_jiffies_64() or retiring expired queues avoids the wraparound.

[ ... ]

> +static void amdgpu_nve_idle_work_handler(struct work_struct *work)
> +{
> +	struct amdgpu_nve_inst *vinst =3D
> +		container_of(work, struct amdgpu_nve_inst, idle_work.work);
> +	unsigned long delay;
> +
> +	scoped_guard(mutex, &vinst->reset_mutex)
> +		delay =3D amdgpu_nve_idle_release(vinst);
> +
> +	if (delay)
> +		schedule_delayed_work(&vinst->idle_work, delay);
> +}
> +
> +/* Do not call with reset_mutex held. */
> +void amdgpu_nve_cancel_idle_work(struct amdgpu_nve_inst *vinst)
> +{
> +	cancel_delayed_work_sync(&vinst->idle_work);
> +}

[Severity: High]
Can amdgpu_nve_idle_work_handler() race with full GPU recovery because it
does not acquire adev->reset_domain->sem?

CPU0 (GPU recovery)               CPU1 (kworker)
amdgpu_device_lock_reset_domain()
  down_write(&reset_domain->sem)
  ...                             amdgpu_nve_idle_work_handler()
  IP suspend / ASIC reset           mutex_lock(&vinst->reset_mutex)
                                    amdgpu_nve_idle_release()
                                      set_pg_state(GATE) / set_power()
                                      <-- concurrent MMIO/SMU access

Additionally, amdgpu_nve_cancel_idle_work() calls cancel_delayed_work_sync()
unconditionally without checking amdgpu_in_reset(vinst->adev), which will
ABBA deadlock with GPU recovery once the worker takes reset_domain->sem.
This is the same pattern fixed for VCN and JPEG in commit b31014971d84
("drm/amdgpu: stop GPU recovery wait for the JPEG/VCN idle work").

[ ... ]

> +int amdgpu_nve_resume(struct amdgpu_device *adev, int i)
> +{
> +	struct amdgpu_nve_inst *inst =3D &adev->nve.inst[i];
> +	int idx;
> +
> +	if (!drm_dev_enter(adev_to_drm(adev), &idx)) {
> +		dev_warn(adev->dev, "NVE: device not accessible during resume\n");
> +		return 0;
> +	}
> +
> +	if (inst->context.vcpu_bo)
> +		memset_io(inst->context.cpu_addr, 0,
> +			  amdgpu_bo_size(inst->context.vcpu_bo));
> +
> +	drm_dev_exit(idx);
> +
> +	return 0;
> +}

[Severity: Medium]
Does zeroing inst->context.cpu_addr here race with concurrent debugfs
reads in amdgpu_debugfs_nve_fwlog_read()?

CPU0 (power-on / resume)          CPU1 (debugfs read)
                                  amdgpu_debugfs_nve_fwlog_read()
                                    mutex_lock(&sub->read_lock)
amdgpu_nve_resume()
  memset_io(context.cpu_addr, 0)    memcpy(sub->copy_buf, msg_buf, n)
  <-- zeroes ctl, msg_buf, copy_buf copy_to_user(buf, sub->copy_buf, ...)
                                    sub->rptr =3D read_idx

Because amdgpu_nve_resume() runs under vinst->reset_mutex without holding
sub->read_lock, a concurrent fwlog read can observe zeroed headers or
copy torn/zeroed data to userspace and leave sub->rptr desynchronized.

[ ... ]

> +		for (int i =3D 0; i < NVE_SUB_SYSTEM__MAX; ++i) {
> +			if (!((1 << i) & amdgpu_nvefw_log))
> +				continue;
> +			offsets->subsys_log[i].copy_buf_off =3D total_size;
> +			total_size +=3D (unsigned long)log_depth * log_entry_size;
> +		}
> +	}
> +#endif
> +	return total_size;
> +}
> +
> +static void amdgpu_nve_update_addr(struct amdgpu_nve_inst *nve_inst,
> +			    struct amdgpu_nve_cmd_ring *cmd_ring_ctrl,
> +			    struct amdgpu_nve_offsets *offsets)
> +{
> +	u64 base_gpu =3D nve_inst->context.gpu_addr;
> +	void *base_cpu =3D (void *)nve_inst->context.cpu_addr;
> +
> +	/* cmd ring buffer */
> +	cmd_ring_ctrl->buf_gpu_addr =3D base_gpu + offsets->cmd_ring_buf_off;
> +	cmd_ring_ctrl->buf_cpu_addr =3D base_cpu + offsets->cmd_ring_buf_off;
> +
> +	/* cmd fence buffer */
> +	cmd_ring_ctrl->fence_gpu_addr =3D base_gpu + offsets->cmd_fence_buf_off;
> +	cmd_ring_ctrl->fence_cpu_addr =3D base_cpu + offsets->cmd_fence_buf_off;
> +	WRITE_ONCE(*(u64 *)cmd_ring_ctrl->fence_cpu_addr, 0);

[Severity: Medium]
Should sub->copy_buf live in host RAM instead of the VRAM-backed context
BO, and should I/O memory accesses to context.cpu_addr use IO helpers
inside drm_dev_enter()?

Placing the CPU-only staging buffer copy_buf in context.vcpu_bo wastes up
to 256 KiB of pinned VRAM and forces amdgpu_debugfs_nve_fwlog_read() to
run plain memcpy() and copy_to_user() directly on VRAM I/O memory without
drm_dev_enter()/drm_dev_exit(), which can fault on strict-IOMEM
architectures like arm64 and adds redundant PCIe BAR traffic.  In
addition, WRITE_ONCE(*(u64 *)cmd_ring_ctrl->fence_cpu_addr, 0) in
amdgpu_nve_update_addr() writes to VRAM right after drm_dev_exit() in
amdgpu_nve_sw_init().

[ ... ]

> +err_free_bo:
> +	amdgpu_bo_free_kernel(&adev->nve.inst[i].post_load_mem.vcpu_bo,
> +			      &adev->nve.inst[i].post_load_mem.gpu_addr,
> +			      &adev->nve.inst[i].post_load_mem.cpu_addr);
> +	amdgpu_bo_free_kernel(&adev->nve.inst[i].context.vcpu_bo,
> +			      &adev->nve.inst[i].context.gpu_addr,
> +			      &adev->nve.inst[i].context.cpu_addr);
> +err_destroy_mutex:
> +#if defined(CONFIG_DEBUG_FS)
> +	for (int j =3D 0; j < NVE_SUB_SYSTEM__MAX; ++j) {
> +		if ((1 << j) & amdgpu_nvefw_log)
> +			mutex_destroy(&adev->nve.inst[i].fw_log.subsys[j].read_lock);
> +	}
> +#endif
> +	return r;
> +}

[Severity: Medium]
Does adev->nve.fw leak if amdgpu_nve_sw_init() or another IP block's
early_init/sw_init fails before NVE sw_init completes?

adev->nve.fw is requested in amdgpu_nve_early_init() and only released in
amdgpu_nve_sw_fini().  Since amdgpu_device_ip_fini() skips sw_fini
whenever status.sw is false, any probe failure before NVE sw_init succeeds
permanently leaks the firmware allocation.

[ ... ]

> +	/* Page is shared with FW; snapshot and validate before use. */
> +	depth      =3D READ_ONCE(ctl->depth);
> +	entry_size =3D READ_ONCE(ctl->entry_size);
> +	count_off  =3D READ_ONCE(ctl->count_buf_off_from_log_ctrl);
> +	data_off   =3D READ_ONCE(ctl->data_buf_off_from_log_ctrl);

[Severity: Medium]
Is amdgpu_debugfs_nve_fwlog_read() missing a runtime PM reference
(pm_runtime_get_sync() / pm_runtime_put_autosuspend()) before accessing
VRAM-backed context.vcpu_bo?

On a runtime-suspended dGPU in D3cold or BACO/BAMACO, reading ctl, counts,
msg_buf, and copy_buf issues PCIe BAR transactions to a powered-down
device, returning 0xffffffff (-EIO) and risking PCIe AER/Unsupported
Request errors.

[ ... ]

> +	counts  =3D (uint16_t *)((char *)ctl + count_off);
> +	msg_buf =3D (char *)ctl + data_off;

[Severity: Medium]
Can unvalidated count_off and data_off from firmware-shared memory cause
an out-of-bounds read of up to 4 GiB past ctl?

Although depth, entry_size, read_idx, and write_idx are checked, count_off
and data_off are added directly to ctl without verifying they stay within
the subsystem log buffer (or match inst->offsets.subsys_log[]) and that
count_off is 2-byte aligned, which can fault or copy adjacent kernel/VRAM
memory to userspace.

> +	guard(mutex)(&sub->read_lock);

[Severity: Medium]
Are ctl->depth, ctl->entry_size, count_off, and data_off snapshotted
outside sub->read_lock while amdgpu_nve_resume() and nve_v0_5_init_inst_ctx=
()
reset the log buffer and sub->rptr without holding sub->read_lock?

Because the snapshot happens before acquiring sub->read_lock and the
cold-init path resets sub->rptr =3D 0 without taking sub->read_lock, a
concurrent runtime power-on can produce torn header reads (e.g. non-zero
depth with zeroed offsets) and let the reader overwrite the freshly reset
sub->rptr =3D 0 with a stale non-zero read_idx while ctl->wptr is 0.

[ ... ]

> +	while (read_idx !=3D write_idx) {
> +		unsigned int n =3D READ_ONCE(counts[read_idx]);
> +
> +		if (n > entry_size)
> +			n =3D entry_size;
> +		if (total + n > size || total + n > max_total)
> +			break;
> +		memcpy((char *)sub->copy_buf + total,
> +		       msg_buf + (size_t)entry_size * read_idx, n);
> +		total +=3D n;
> +		read_idx =3D (read_idx + 1) & (depth - 1);
> +	}
> +
> +	if (total && copy_to_user(buf, sub->copy_buf, total))
> +		return -EFAULT;
> +
> +	sub->rptr =3D read_idx;
> +	*pos +=3D total;
> +	return total;

[Severity: Low]
Can a userspace read() with a buffer smaller than the next pending log
entry return 0 (EOF) while unread entries remain?

If counts[read_idx] exceeds size on the first iteration, the loop breaks
with total =3D=3D 0 and returns 0 instead of an error (such as -EINVAL or
-EMSGSIZE), leaving the unread entry stuck at sub->rptr.

> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index 894fca0a79cc9..002d85db0258a 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -959,7 +959,15 @@ struct drm_amdgpu_gem_va {
>  #define AMDGPU_HW_IP_VCN_ENC      7
>  #define AMDGPU_HW_IP_VCN_JPEG     8
>  #define AMDGPU_HW_IP_VPE          9
> -#define AMDGPU_HW_IP_NUM          10
> +#define AMDGPU_HW_IP_NVE          10
> +#define AMDGPU_HW_IP_NVE_DEC      AMDGPU_HW_IP_NVE
> +#define AMDGPU_HW_IP_NVE_JPEG     11
> +#define AMDGPU_HW_IP_NVE_ENC      12
> +#define AMDGPU_HW_IP_NVE_VPP      13
> +#define AMDGPU_HW_IP_NVE_AES_0    14
> +#define AMDGPU_HW_IP_NVE_AES_1    15
> +#define AMDGPU_HW_IP_NVE_VPP_ML   16

[Severity: Medium]
Are amdgpu_ip_name[] in amdgpu_fdinfo.c and hw_ip_names[] in
amdgpu_dev_coredump.c missing entries for the new AMDGPU_HW_IP_NVE_* and
NVE_HWIP values?

Those slots remain NULL through the rest of the series, so
amdgpu_show_fdinfo() will print malformed "drm-engine-(null):" lines once
NVE contexts submit work, and amdgpu_devcoredump_format() will print
"HWIP: (null)" once NVE is discovered.

> +#define AMDGPU_HW_IP_NUM          17

[Severity: Medium]
Does bumping AMDGPU_HW_IP_NUM from 10 to 17 push struct amdgpu_xcp_mgr
past 200 KiB in amdgpu_xcp_mgr_init()'s physically contiguous kzalloc?

Because struct amdgpu_xcp_mgr embeds gpu_sched[AMDGPU_HW_IP_NUM][3]
MAX_XCP (8) times, sizeof(struct amdgpu_xcp_mgr) grows from ~127 KiB
(order-5) to ~214 KiB (order-6), increasing compaction stalls and -ENOMEM
probe failures on fragmented hosts unless switched to kvzalloc.  It also
grows struct amdgpu_ctx from kmalloc-512 to kmalloc-1k across all AMD
GPUs and increases amdgpu_ctx_fini()'s unconditional atomic64_add() loop
from 40 to 68 iterations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209210007.5640=
33-1-ruijing.dong@amd.com?part=3D4
