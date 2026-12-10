Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C63606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN2unaZi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFD15112184;
	Thu, 10 Dec 2026 04:56:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE499112184
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:56:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0F5A360617;
 Thu, 10 Dec 2026 04:56:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FD351F0092B;
 Thu, 10 Dec 2026 04:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878597;
 bh=R8wp4WElB5U4gj/mlS9ZbW8ZRecGMwfdjLViI8bUfvw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BN2unaZidSXOJNHC+TdWKhsg19IXuXxUH0pkQ1aH9ChldJA6CV3nkv6MfjAr1JuYI
 s5Z360z5ntEvY9OYhUGmF0lGgOKzYxmDoAEktnblss4VZagQ2hD/PPX3g53h2r2rdg
 abz/bPeDW4k+SwzaVNTudWrw96Wza9MzH1zz2Hw/S7p0MHUQyGRPj4gpMT6R5j4z2v
 +kgEv5+GV4mVCA76uM5R+AN6Wo3/fBqeEWJy0tHNs2tPf3mYIRl0FbFZsEGcOEDzTk
 XsgAnGDs2EPtAbCsarpLMqPsFnwi/f+RcxjCoY8K4u4LUwJSykItn0EBEAACaoUOtG
 Q61fFVZ6A6oQw==
Message-ID: <sashiko-outbox-260211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210042743.1253273-5-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
 <20261210042743.1253273-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:56:37 +0000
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

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Medium] drm/amdgpu: race re-arming NVE idle_work outside
  reset_domain->sem
- [Medium] drm/amdgpu: leak adev->nve.fw on init failures before NVE
  sw_fini
- [Medium] drm/amdgpu: unguarded VRAM IOMEM and plain memcpy in NVE
  fwlog and init
- [Medium] drm/amdgpu: missing firmware size checks in
  amdgpu_nve_early_init()
- [Medium] drm/amdgpu: NVE pg->slices desyncs from SMU on split
  power-off failure
- [Medium] drm/amdgpu: amdgpu_nve_idle_release() reads last_used before
  acquire barrier
- [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
  AMDGPU_HW_IP_NUM
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses
  reset_domain->sem
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Low] drm/amdgpu: unlocked VRAM header read in
  amdgpu_debugfs_nve_fwlog_init()
- [Low] drm/amdgpu: missing endian conversion in
  amdgpu_nve_fwlog_fetch()
- [Low] drm/amdgpu: false EOF in amdgpu_nve_fwlog_fetch() after empty
  slot
- [Low] drm/amdgpu: NVE fwlog read advances rptr before copy_to_user()
- [Low] drm/amdgpu: redundant NVE_HWIP cases in
  amdgpu_ucode_legacy_naming()
--

commit fe64c493a4e1c9403d7394c34e9b59250af41c9f
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, single-bun=
dle
firmware loading, power-gating and idle work handling, ring reset and IRQ
dispatch, firmware log debugfs nodes, and the NVE HW IP and ring definition=
s.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..d83e39f1b3e14
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
> @@ -0,0 +1,961 @@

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
Can this read past the end of adev->nve.fw->data if a truncated firmware
image is loaded?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
and does not enforce a minimum size covering struct common_firmware_header =
or
struct nve_firmware_header_v1_0.  Verifying adev->nve.fw->size >=3D
sizeof(*nve_hdr) before dereferencing nve_hdr would prevent an out-of-bounds
read.

Similarly, amdgpu_nve_setup_ucode() registers hdr->ucode_size_bytes without
checking that ucode_array_offset_bytes + ucode_size_bytes fits within
adev->nve.fw->size before amdgpu_ucode_init_single_fw() copies it.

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

When powering off AMD_NVE_SLICE_BASE together with ENC/DEC slices,
smu_v15_0_5_set_nve_slices() turns off the non-base slices first, clears
them from smu->nve_slices.on, and then turns off AMD_NVE_SLICE_BASE in a
second SMU call:

drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_0_ppt.c:smu_v15_0_5_set_nve_sl=
ices() {
    ...
	ret =3D smu_v15_0_set_nve_slices(smu, rest, false, mhz);
	if (ret)
		return ret;
	smu->nve_slices.on &=3D ~rest;

	return smu_v15_0_set_nve_slices(smu, AMD_NVE_SLICE_BASE, false, mhz);
}

If the second call fails, ENC and DEC are already off in hardware, but
setting all of release back into pg->slices causes
amdgpu_nve_ring_begin_use() and amdgpu_nve_pg_power_switch_on() to skip
powering those slices back on.  amdgpu_nve_pg_release() has the same
all-or-nothing rollback on drop.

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

CPU0 (idle_work)                  CPU1 (ring_end_use)
last =3D READ_ONCE(last_used[q])
                                  WRITE_ONCE(last_used[q], jiffies)
                                  atomic_dec_and_test(&submit_cnt[q])
amdgpu_nve_queue_busy(vinst, q)
  atomic_read_acquire(...) =3D=3D 0
time_in_range_open(now, last, ..) <-- uses stale expired last

Even on TSO architectures, CPU0 can read an expired last_used[q] before CPU1
finishes end_use(), then see submit_cnt[q] =3D=3D 0 and no emitted fences, =
and
immediately release the queue's slices or power-gate NVE without waiting for
AMDGPU_NVE_GATE_DELAY.  Checking amdgpu_nve_queue_busy() before loading
last_used[q] and jiffies restores the acquire pairing and closes the race.

[ ... ]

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
> +
> +/* Do not call with reset_mutex held. */
> +void amdgpu_nve_cancel_idle_work(struct amdgpu_nve_inst *vinst)
> +{
> +	/* The idle work blocks on the reset: do not wait for it. */
> +	if (amdgpu_in_reset(vinst->adev))
> +		cancel_delayed_work(&vinst->idle_work);
> +	else
> +		cancel_delayed_work_sync(&vinst->idle_work);
> +}

[Severity: Medium]
Can amdgpu_nve_idle_work_handler() re-arm vinst->idle_work after a
concurrent GPU reset cancels it?

CPU0 (idle_work)                  CPU1 (GPU reset)
down_read(&reset_domain->sem)
delay =3D amdgpu_nve_idle_release()
up_read(&reset_domain->sem)
                                  down_write(&reset_domain->sem)
                                  amdgpu_nve_cancel_idle_work()
                                    cancel_delayed_work(&idle_work)
schedule_delayed_work(...)        <-- re-arms cancelled idle_work

Because amdgpu_nve_cancel_idle_work() uses non-synchronous
cancel_delayed_work() during a reset, it relies on reset_domain->sem to keep
the worker from re-queueing idle_work.  A stale work item surviving the
reset can fire right after reset_domain->sem is dropped and gate NVE
prematurely.

Moving schedule_delayed_work() inside the reset_domain->sem read lock, as
amdgpu_vcn_idle_work_handler() does, closes this race.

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
> +
> +int amdgpu_nve_sw_fini(struct amdgpu_device *adev, int i)
> +{
> +	int j;

[ ... ]

> +	if (i =3D=3D 0)
> +		amdgpu_ucode_release(&adev->nve.fw);
> +
> +	return 0;
> +}

[Severity: Medium]
Does this leak adev->nve.fw if probe fails after amdgpu_nve_early_init()
succeeds and before NVE sw_init completes?

amdgpu_nve_early_init() requests adev->nve.fw, while amdgpu_nve_sw_fini() is
the only teardown path that releases it.  Because amdgpu_device_ip_fini()
skips sw_fini() for any IP block whose status.sw is false, an error in
amdgpu_nve_sw_init() (or in another IP block before NVE sw_init succeeds)
leaves the firmware image leaked.

Also, adev->nve.inst[i].reset_mutex is initialized in
amdgpu_nve_early_init() but never destroyed in amdgpu_nve_sw_fini() or on
init error unwind.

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
> +	start_idx =3D read_idx;
> +	while (read_idx !=3D write_idx) {
> +		unsigned int n =3D READ_ONCE(counts[read_idx]);

[Severity: Low]
Should ctl->depth, ctl->entry_size, ctl->wptr, and counts[read_idx] be
converted with le32_to_cpu() and le16_to_cpu()?

struct amdgpu_nve_fw_log is shared with little-endian GPU firmware, so on
big-endian hosts raw reads either fail the validation checks with -EIO or
clamp byte-swapped entry lengths to entry_size and copy trailing garbage.

> +		if (n > entry_size)
> +			n =3D entry_size;
> +		if (total + n > max_total)
> +			break;
> +		memcpy(dst + total, msg_buf + (size_t)entry_size * read_idx, n);

[Severity: Medium]
Can this plain memcpy() and the surrounding VRAM reads in
amdgpu_nve_fwlog_fetch() fault on strict-IOMEM architectures or during
surprise hot-unplug?

amdgpu_nve_sw_init() allocates inst->context.vcpu_bo preferring VRAM, so
sub->hdr, counts, and msg_buf point into PCIe BAR I/O memory.  Reading
arbitrary firmware-controlled lengths n into unaligned dst + total with
plain memcpy() instead of memcpy_fromio() can trigger alignment faults on
arm64, and none of the VRAM reads in amdgpu_nve_fwlog_fetch() are bracketed
with drm_dev_enter()/drm_dev_exit().

Similarly, amdgpu_nve_update_addr() writes to cmd_ring_ctrl->fence_cpu_addr
with WRITE_ONCE() right after amdgpu_nve_sw_init() has already called
drm_dev_exit().

> +		total +=3D n;
> +		read_idx =3D (read_idx + 1) & (depth - 1);
> +	}
> +
> +	/* The next entry does not fit: do not report EOF. */
> +	if (!total && read_idx =3D=3D start_idx)
> +		return -EINVAL;
> +
> +	sub->rptr =3D read_idx;
> +	return total;
> +}

[Severity: Low]
Can this return 0 (EOF) instead of -EINVAL when unread log entries remain?

If the entry at start_idx has length 0 and the next entry exceeds max_total,
the loop advances read_idx past start_idx with total still 0 and then
breaks.  Because read_idx !=3D start_idx, the check is skipped and the read=
er
gets EOF; testing read_idx !=3D write_idx instead catches that case.

[ ... ]

> +	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(inst->adev->dev, pm);
> +	r =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +	if (r)
> +		return r;
> +
> +	guard(mutex)(&sub->read_lock);
> +
> +	total =3D amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounce,
> +				       min_t(size_t, size, AMDGPU_NVE_FW_LOG_SIZE));

[Severity: Medium]
Can amdgpu_debugfs_nve_fwlog_read() read VRAM BAR0 concurrently with a full
GPU ASIC reset?

amdgpu_nve_fwlog_fetch() only locks inst->fw_log.lock, which
amdgpu_device_gpu_recover() does not acquire until post-reset resume.
During the ASIC reset window, the device stays runtime-active, so a debugfs
read can issue PCIe BAR0 reads while the ASIC is resetting and trigger PCIe
AER errors or read uninitialized VRAM.

Taking down_read_killable(&inst->adev->reset_domain->sem) (or
down_read_trylock()) around amdgpu_nve_fwlog_fetch() serializes these reads
against GPU reset without inverting lock order with fw_log.lock.

> +	if (total <=3D 0)
> +		return total;
> +
> +	if (copy_to_user(buf, sub->bounce, total))
> +		return -EFAULT;

[Severity: Low]
Does a failed copy_to_user() permanently discard the fetched log entries?

amdgpu_nve_fwlog_fetch() advances sub->rptr before returning, so returning
-EFAULT here loses those entries instead of leaving sub->rptr unchanged
until copy_to_user() succeeds.

[ ... ]

> +		ctl =3D nve->fw_log.subsys[j].hdr;
> +		if (!ctl)
> +			continue;
> +
> +		total_size =3D (unsigned long)ctl->depth * ctl->entry_size;

[Severity: Low]
Should this use AMDGPU_NVE_FW_LOG_SIZE instead of reading ctl->depth and
ctl->entry_size from VRAM without locking?

amdgpu_debugfs_init() runs after drm_dev_register(), when NVE firmware or a
context rebuild under nve->fw_log.lock can already be active.  Reading
ctl->depth and ctl->entry_size directly from the shared VRAM header lacks
fw_log.lock, drm_dev_enter(), and bounds checks, and can overflow unsigned
long on 32-bit hosts if the header is corrupted or zeroed.

[ ... ]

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
Should AMDGPU_UCODE_ID_NVE and AMDGPU_UCODE_ID_NVE_POST_LOAD also be added
to psp_v15_0_3_get_fw_type()?

psp_get_fw_type() only falls back to amdgpu_psp_get_fw_type() when
psp->funcs->get_fw_type is NULL.  psp_v15_0_3_funcs sets .get_fw_type to
psp_v15_0_3_get_fw_type(), which omits both NVE ucode IDs, so PSP firmware
loading fails with -EINVAL on MP0 IP_VERSION(15, 0, 3) platforms with NVE.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_ucode.c
> index 1632eda91acd9..7ee696d55a437 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c

[ ... ]

> @@ -1463,6 +1467,13 @@ static const char *amdgpu_ucode_legacy_naming(stru=
ct amdgpu_device *adev, int bl
>  		case IP_VERSION(10, 1, 4):
>  			return "cyan_skillfish2";
>  		}
> +	} else if (block_type =3D=3D NVE_HWIP) {
> +		switch (amdgpu_ip_version(adev, NVE_HWIP, 0)) {
> +		case IP_VERSION(0, 5, 0):
> +			return "nve_0_5_0";
> +		case IP_VERSION(0, 5, 1):
> +			return "nve_0_5_1";
> +		}
>  	}
>  	return NULL;
>  }

[Severity: Low]
Are these NVE_HWIP cases in amdgpu_ucode_legacy_naming() redundant?

amdgpu_ucode_ip_version_decode() already handles NVE_HWIP with ip_name =3D
"nve" and formats "%s_%d_%d_%d", which produces the exact same "nve_0_5_0"
and "nve_0_5_1" prefixes.

[ ... ]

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
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push struct amdgpu_xcp_mgr to an
order-6 physically contiguous allocation in amdgpu_xcp_mgr_init()?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX]
by value, and struct amdgpu_xcp_mgr embeds 8 of them.  On 64-bit, this
grows struct amdgpu_xcp_mgr from ~127 KiB (order-5) to ~215 KiB (order-6),
increasing the risk of -ENOMEM probe failures on fragmented hosts where
amdgpu_xcp_mgr_init() uses kzalloc_obj().  Switching amdgpu_xcp_mgr_init()
and amdgpu_device_fini_sw() to kvzalloc_obj()/kvfree() avoids requiring
contiguous pages.

[Severity: Medium]
Does expanding AMDGPU_HW_IP_NUM from 10 to 17 also double the slab size of
struct amdgpu_ctx and add 28 empty-slot atomic RMWs to amdgpu_ctx_fini()?

Growing entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM] increases
sizeof(struct amdgpu_ctx) on 64-bit from 384 bytes (kmalloc-512) to 608
bytes (kmalloc-1k) for every DRM context on all AMD GPUs.  In
amdgpu_ctx_fini(), the nested loop also executes an unconditional
atomic64_add() on mgr->time_spend[i] for every slot (68 instead of 40),
even when ctx->entities[i][j] is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042743.1253=
273-1-ruijing.dong@amd.com?part=3D4
