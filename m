Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5D5606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l47hU36K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C62AA10E934;
	Thu, 10 Dec 2026 19:49:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A30010E934
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:49:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 093C0413F9;
 Thu, 10 Dec 2026 19:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4EA01F0092B;
 Thu, 10 Dec 2026 19:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796932140;
 bh=kEUl1hZ7n6fFsXz6lgkEyN1J4kygSgCspV+B/Zt1EfI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=l47hU36Kgc/L8b6XtLoDo28zvIxEjsLfvV/ZkCh24FzoDNtZm0z+40jIqbkHPOIAi
 h7rMPe8DHQllp20KUvqRWA0RQcYoevQwQ8DWEemj9DFsQvilY2cQuPMOGckQhyjE1s
 eSH5LATCAWDvnWpS0V8JgYAmqWhXrtCDKsm0gdjLZWHsDeI7k4wc+qd9uhdn4hNLSz
 rGFXBmyAGV9hNCuPGp1lbdXAYrryqjuUOFwhLZCuB03dzxsR6o/BidEaK5nKljqj0/
 b+cvECKYrQTmO0xw2b+R894kDw1RX4/W9lZzZoU0+S7+2yjofBXwm0dAyLFw3/bSPO
 0peONlixprSPg==
Message-ID: <sashiko-outbox-261960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210192156.2354487-5-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:49:00 +0000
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
- [Medium] drm/amdgpu: missing NVE firmware header and payload size
  checks
- [Medium] drm/amdgpu: race re-arming NVE idle_work outside
  reset_domain->sem
- [Medium] drm/amdgpu: missing early_fini cancellation of NVE idle_work
- [Medium] drm/amdgpu: leak adev->nve.fw on init failure before
  sw_fini()
- [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses
  reset_domain->sem
- [Medium] drm/amdgpu: amdgpu_nve_idle_release() reads last_used before
  acquire
- [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
  AMDGPU_HW_IP_NUM
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Medium] drm/amdgpu: amdgpu_nve_idle_release() strands slices on
  failed gate
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Low] drm/amdgpu: missing LE and IOMEM accessors in
  amdgpu_nve_fwlog_fetch()
- [Low] drm/amdgpu: unguarded raw VRAM write in amdgpu_nve_update_addr()
- [Low] drm/amdgpu: NVE fwlog read advances rptr before copy_to_user()
--

commit cd9fdc46cb73888a075af4bb59cf336ebc0c22ba
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, single-bun=
dle
firmware loading, queue table, interrupt handling, debugfs firmware log
reader, and new NVE hardware IP and ring types.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..4e50f338138d9
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
> @@ -0,0 +1,958 @@

[ ... ]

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
Can this read past the end of adev->nve.fw->data when loading a truncated or
corrupted firmware binary?

amdgpu_ucode_validate() only checks that fw->size equals hdr->size_bytes, so
it does not enforce a minimum size covering struct common_firmware_header or
struct nve_firmware_header_v1_0.  Similarly, amdgpu_nve_setup_ucode() stores
le32_to_cpu(hdr->ucode_size_bytes) without checking that
ucode_array_offset_bytes + ucode_size_bytes fits within adev->nve.fw->size
before amdgpu_ucode_init_single_fw() copies it with memcpy().

[ ... ]

> +	for (int q =3D 0; q < NVE_QUEUE_TYPE__MAX; q++) {
> +		unsigned long last =3D READ_ONCE(vinst->last_used[q]);
> +		unsigned long now =3D jiffies;
> +		unsigned long until =3D last + AMDGPU_NVE_GATE_DELAY;
> +		unsigned long wait;
> +
> +		/* A fence that ends does not queue this work: look again later. */
> +		if (amdgpu_nve_queue_busy(vinst, q))
> +			wait =3D AMDGPU_NVE_GATE_DELAY;
> +		else if (time_in_range_open(now, last, until))
> +			wait =3D until - now;
> +		else
> +			continue;

[Severity: Medium]
Does reading vinst->last_used[q] before amdgpu_nve_queue_busy() defeat the
acquire-release ordering with amdgpu_nve_ring_end_use()?

CPU0                              CPU1
amdgpu_nve_idle_release()
  last =3D READ_ONCE(last_used[q])  /* stale, expired */
                                  amdgpu_nve_ring_end_use()
                                    WRITE_ONCE(last_used[q], jiffies)
                                    atomic_dec_and_test(&submit_cnt[q])
  amdgpu_nve_queue_busy(vinst, q)
    atomic_read_acquire(...) =3D=3D 0
  time_in_range_open(...) =3D=3D false  <-- skips q, gates prematurely

Because last_used[q] is loaded before atomic_read_acquire(&submit_cnt[q]), a
submission that finishes in that window (or load reordering on weakly order=
ed
architectures) lets idle_release() evaluate the stale timestamp and release
the queue's slices or gate NVE immediately without honoring
AMDGPU_NVE_GATE_DELAY.  Checking amdgpu_nve_queue_busy() first and loading
last_used[q] and jiffies in the else branch would restore the pairing.

[ ... ]

> +	WRITE_ONCE(vinst->gated, true);
> +	/* Pairs with smp_mb__after_atomic() in begin_use. */
> +	smp_mb();
> +	if (amdgpu_nve_inst_busy(vinst)) {
> +		WRITE_ONCE(vinst->gated, false);
> +		return AMDGPU_NVE_GATE_DELAY;
> +	}
> +
> +	r =3D vinst->set_pg_state(vinst, AMD_PG_STATE_GATE, 0);
> +	if (r)
> +		dev_err(vinst->adev->dev, "NVE[%d]: power off failed (%d)\n",
> +			vinst->inst, r);
> +
> +	return 0;
> +}

[Severity: Medium]
Does returning 0 with vinst->gated left true strand powered-on slices if
vinst->set_pg_state(vinst, AMD_PG_STATE_GATE, 0) fails?

When amdgpu_nve_pg_power_switch_off() fails, it restores pg->slices so the
slices remain tracked as powered on, yet idle_release() logs the error, kee=
ps
vinst->gated set, and does not reschedule idle_work.  Because subsequent ru=
ns
return early on vinst->gated, those slices stay on indefinitely while idle,
and if they remain set across a non-S0ix suspend/resume where smu_resume()
clears smu->nve_slices.on, amdgpu_nve_pg_power_switch_on() masks out the
stale pg->slices bits and skips powering them back on.

> +static void amdgpu_nve_idle_work_handler(struct work_struct *work)
> +{
> +	struct amdgpu_nve_inst *vinst =3D
> +		container_of(work, struct amdgpu_nve_inst, idle_work.work);
> +	unsigned long delay;
> +
> +	down_read(&vinst->adev->reset_domain->sem);
> +	scoped_guard(mutex, &vinst->reset_mutex)
> +		delay =3D amdgpu_nve_idle_release(vinst);
> +	up_read(&vinst->adev->reset_domain->sem);
> +
> +	if (delay)
> +		schedule_delayed_work(&vinst->idle_work, delay);
> +}

[Severity: Medium]
Can re-arming idle_work after up_read(&vinst->adev->reset_domain->sem) defe=
at
amdgpu_nve_cancel_idle_work() during a GPU reset?

CPU0                              CPU1
amdgpu_nve_idle_work_handler()
  delay =3D amdgpu_nve_idle_release()
  up_read(&reset_domain->sem)
                                  amdgpu_device_gpu_recover()
                                    down_write(&reset_domain->sem)
                                    ...
                                    amdgpu_nve_cancel_idle_work()
                                      cancel_delayed_work(&idle_work)
  schedule_delayed_work(&idle_work, delay)  <-- re-armed after cancel

Because amdgpu_nve_cancel_idle_work() uses non-synchronous
cancel_delayed_work() while amdgpu_in_reset() is true, it relies on
reset_domain->sem to stop an in-flight worker from queueing new work.  A
stale work item surviving reset can then gate NVE prematurely once the reset
releases the lock.  Keeping schedule_delayed_work() before up_read(), as in
amdgpu_vcn_idle_work_handler(), would close this race.

[ ... ]

> +	/* cmd fence buffer */
> +	cmd_ring_ctrl->fence_gpu_addr =3D base_gpu + offsets->cmd_fence_buf_off;
> +	cmd_ring_ctrl->fence_cpu_addr =3D base_cpu + offsets->cmd_fence_buf_off;
> +	WRITE_ONCE(*(u64 *)cmd_ring_ctrl->fence_cpu_addr, 0);
> +	cmd_ring_ctrl->fence_seq =3D 0;

[Severity: Low]
Is this raw 64-bit store to cmd_ring_ctrl->fence_cpu_addr safe outside
drm_dev_enter()/drm_dev_exit() and without an I/O accessor?

context.vcpu_bo is allocated in VRAM when available, so amdgpu_nve_sw_init()
just zeroed the whole buffer with memset_io() inside drm_dev_enter() before
calling amdgpu_nve_update_addr(), making this store redundant as well as
unguarded against hot-unplug or strict-IOMEM ordering.  Also, the memset_io=
()
calls in amdgpu_nve_resume() and amdgpu_nve_sw_init() pass plain void *
context.cpu_addr without an __iomem annotation.

[ ... ]

> +err_free_bo:
> +	amdgpu_bo_free_kernel(&adev->nve.inst[i].post_load_mem.vcpu_bo,
> +			      &adev->nve.inst[i].post_load_mem.gpu_addr,
> +			      &adev->nve.inst[i].post_load_mem.cpu_addr);
> +	amdgpu_bo_free_kernel(&adev->nve.inst[i].context.vcpu_bo,
> +			      &adev->nve.inst[i].context.gpu_addr,
> +			      &adev->nve.inst[i].context.cpu_addr);
> +err_free_log:
> +	amdgpu_nve_fwlog_fini(&adev->nve.inst[i]);
> +	mutex_destroy(&adev->nve.inst[i].fw_log.lock);
> +	return r;
> +}

[Severity: Medium]
Does adev->nve.fw leak if driver initialization fails after
amdgpu_nve_early_init() succeeds and before NVE sw_init completes?

amdgpu_nve_early_init() requests the firmware into adev->nve.fw for instance
0, and the only amdgpu_ucode_release(&adev->nve.fw) call is in
amdgpu_nve_sw_fini().  Because amdgpu_device_ip_fini() skips sw_fini() when
status.sw is false, any failure in amdgpu_nve_sw_init() or in another IP
block's init before NVE sw_init succeeds leaks the loaded firmware image.

> +int amdgpu_nve_sw_fini(struct amdgpu_device *adev, int i)
> +{
> +	int j;
> +
> +	/* Never called in a reset. */
> +	cancel_delayed_work_sync(&adev->nve.inst[i].idle_work);

[Severity: Medium]
Is cancelling idle_work synchronously only in amdgpu_nve_sw_fini() too late
during device unload or PCI removal?

amdgpu_device_ip_fini_early() tears down the SMU via
amdgpu_device_smu_fini_early() before running IP hw_fini callbacks, and
sw_fini() does not run until amdgpu_driver_release_kms() after the last DRM
file descriptor closes and MMIO/PCI have been torn down.  Without an
early_fini callback to call cancel_delayed_work_sync() (matching
amdgpu_vcn_early_fini()), an armed idle_work can invoke set_power or
set_pg_state() against a shut-down SMU or unmapped hardware.

[ ... ]

> +	/* Page is shared with FW; snapshot and validate before use. */
> +	depth      =3D READ_ONCE(ctl->depth);
> +	entry_size =3D READ_ONCE(ctl->entry_size);

[ ... ]

> +	write_idx =3D READ_ONCE(ctl->wptr);
> +	/* Pair with FW writes to slot data + counts before it advances wptr. */
> +	dma_rmb();
> +
> +	read_idx =3D sub->rptr;
> +	if (read_idx >=3D depth || write_idx >=3D depth)
> +		return -EIO;
> +	if (read_idx =3D=3D write_idx)
> +		return 0;
> +
> +	while (read_idx !=3D write_idx) {
> +		unsigned int n =3D READ_ONCE(counts[read_idx]);

[Severity: Low]
Should these reads from the VRAM-backed firmware log BO use I/O and
little-endian accessors instead of plain host-endian READ_ONCE()?

struct amdgpu_nve_fw_log uses host-endian uint32_t fields, and
amdgpu_nve_fwlog_fetch() reads ctl->depth, ctl->entry_size, ctl->wptr, and
counts[read_idx] directly from the same VRAM BO where memcpy_fromio() is
used.  On big-endian hosts, reading byte-swapped values causes -EIO or
clamps small message lengths to entry_size, returning trailing VRAM bytes to
userspace.

[ ... ]

> +	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(inst->adev->dev, pm);
> +	r =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (r)
> +		return r;
> +
> +	guard(mutex)(&sub->read_lock);
> +
> +	if (!drm_dev_enter(adev_to_drm(inst->adev), &idx))
> +		return -ENODEV;
> +	total =3D amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounce,
> +				       min_t(size_t, size, AMDGPU_NVE_FW_LOG_SIZE));
> +	drm_dev_exit(idx);

[Severity: Medium]
Can amdgpu_debugfs_nve_fwlog_read() read BAR0 VRAM during a full GPU ASIC
reset?

drm_dev_enter() only guards against hot-unplug, and amdgpu_nve_fwlog_fetch()
only takes inst->fw_log.lock, which GPU recovery does not acquire until
resume reinitializes NVE.  Without holding inst->adev->reset_domain->sem for
read around amdgpu_nve_fwlog_fetch(), a concurrent debugfs read can issue
PCIe BAR0 reads while the ASIC is resetting.

> +	if (total <=3D 0)
> +		return total;
> +
> +	if (copy_to_user(buf, sub->bounce, total))
> +		return -EFAULT;

[Severity: Low]
Does a failing copy_to_user() permanently discard the firmware log entries
just fetched?

amdgpu_nve_fwlog_fetch() advances sub->rptr before returning, so returning
-EFAULT here drops those unread entries instead of leaving sub->rptr
unchanged until the copy succeeds.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_psp.c
> index 2e97a69bb00e5..91d80f38ec1fd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> @@ -3869,6 +3869,12 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmware_=
info *ucode,
>  	case AMDGPU_UCODE_ID_MP5:
>  		*type =3D GFX_FW_TYPE_MP5;
>  		break;
> +	case AMDGPU_UCODE_ID_NVE:
> +		*type =3D GFX_FW_TYPE_NVE_UCODE;
> +		break;
> +	case AMDGPU_UCODE_ID_NVE_POST_LOAD:
> +		*type =3D GFX_FW_TYPE_NVE_POST_LOAD;
> +		break;
>  	case AMDGPU_UCODE_ID_MAXIMUM:
>  	default:
>  		return -EINVAL;

[Severity: Medium]
Should psp_v15_0_3_get_fw_type() also map AMDGPU_UCODE_ID_NVE and
AMDGPU_UCODE_ID_NVE_POST_LOAD?

psp_get_fw_type() dispatches exclusively to psp->funcs->get_fw_type() when
set without falling back to amdgpu_psp_get_fw_type().  Because
psp_v15_0_3_funcs overrides .get_fw_type with psp_v15_0_3_get_fw_type(),
loading NVE firmware on an MP0 15.0.3 ASIC will fail with -EINVAL.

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
> +#define AMDGPU_HW_IP_NUM          17

[Severity: Medium]
Does bumping AMDGPU_HW_IP_NUM from 10 to 17 push the physically contiguous
kzalloc_obj(*xcp_mgr) in amdgpu_xcp_mgr_init() to an order-6 allocation?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX] =
by
value and struct amdgpu_xcp_mgr embeds eight of them, growing xcp_mgr from
about 127 KiB (order-5) to about 215 KiB (order-6, 256 KiB).  That increases
compaction stalls and -ENOMEM probe failures on fragmented multi-GPU system=
s;
switching amdgpu_xcp_mgr_init() and amdgpu_device_fini_sw() to
kvzalloc_obj()/kvfree() would avoid requiring physically contiguous pages.

[Severity: Medium]
Does expanding AMDGPU_HW_IP_NUM to 17 also double the slab footprint of
struct amdgpu_ctx and add 28 unconditional atomic64_add() RMWs to
amdgpu_ctx_fini()?

Growing entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM] pushes struct
amdgpu_ctx from 384 bytes (kmalloc-512) to 608 bytes (kmalloc-1k) for every
DRM context across all AMD GPUs, and amdgpu_ctx_fini() executes
atomic64_add() on mgr->time_spend[i] for every slot even when
ctx->entities[i][j] is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210192156.2354=
487-1-ruijing.dong@amd.com?part=3D4
