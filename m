Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919F5606A329
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koVb9Oms
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 322F010E1BB;
	Wed,  9 Dec 2026 21:27:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E7BA10E1BB
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:27:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 16C9A41A43;
 Wed,  9 Dec 2026 21:27:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D11AF1F0092B;
 Wed,  9 Dec 2026 21:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796851648;
 bh=bD8BRKgQz0Wvd53iO5Rbap9jnC0H8JM+GF3Etk4/uC8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=koVb9Oms9gCYfh2WxY0YcYq6jER/PWoD6enD3iKhiiJiwRN9OfgrQV+u4Orl6twvY
 sWFYLFz1BRvRaFNfHRkfvzikQ8q4z06HnP4Y3mHBRlRFGQbFQOaIQzBO69FmlW66lb
 5AFGTqWZO4BPnJyJRlsdovWWEb5UTEgoZHP3VyfxIz639gHSPCV5Qf+/Gi2UhJZ7Gp
 pUmNQI7rxDpqjZoTqcj2owcP/94ZKEo2Zt7fsFlWWRomqbQQvIZ7tfI/vmyhjOdBIY
 8/2k0x3Q12F/gnLJp2a89Hbbz//kj7GUH+C7wg6RFUjM4GdHGQQRHlSLAcb9gP6Wjb
 eGi5X/Gkw9bxw==
Message-ID: <sashiko-outbox-259750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209210007.564033-7-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:27:27 +0000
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

Thank you for your contribution! Sashiko AI review found 23 potential
issues to consider:
- [High] drm/amdgpu: stop errors in nve_v0_5_suspend() abort GPU reset
  and suspend
- [High] drm/amdgpu: missing HDP flushes and barriers for NVE v0.5
  context BO
- [High] drm/amdgpu: nve_v0_5_cold_init() resets rings concurrently with
  submit
- [High] drm/amdgpu: sleep in atomic in nve_v0_5_ring_doorbell() under
  SR-IOV
- [Medium] drm/amdgpu: firmware leak on validation failure in
  amdgpu_nve_early_init()
- [Medium] drm/amdgpu: unvalidated FW-shared offsets in
  amdgpu_debugfs_nve_fwlog_read()
- [Medium] drm/amdgpu: NULL dereference in nve_psp_post_load() for
  non-PSP fw load
- [Medium] drm/amdgpu: broken CONFIG_DEBUG_FS=3Dn build and zero log DMA
  addr in nve_v0_5
- [Medium] drm/amdgpu: premature session_buf free with NULL fence in DSS
  IB test
- [Medium] drm/amdgpu: missing GPU page alignment on NVE DSS/ENC test
  context buffers
- [Medium] drm/amdgpu: unvalidated firmware doorbell offset in
  nve_v0_5_ring_doorbell()
- [Medium] drm/amdgpu: nve_v0_5_stop() runs with powered-off slices on
  gate and hw_fini
- [Medium] drm/amdgpu: resource leak on error paths in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: unlocked fwlog reset in nve_v0_5_cold_init()
  races debugfs
- [Medium] drm/amdgpu: race in nve_v0_5_reset_instance() with direct IB
  tests
- [Medium] drm/amdgpu: missing barrier between cur_state and gated in
  NVE wake
- [Medium] drm/amdgpu: nve_wait_sss_boot() treats 0xffffffff MMIO read
  as success
- [Medium] drm/amdgpu: NVE reset lacks reset_domain->sem and stops rings
  under mutex
- [Medium] drm/amdgpu: nve_v0_5_reset_instance() misses
  ring->sched.ready check
- [Medium] drm/amdgpu: NVE teardown destroys pg.lock early and leaves
  rings ready
- [Medium] drm/amdgpu: drm_sched_wqueue_stop() called under reset_mutex
  in NVE reset
- [Low] drm/amdgpu: malformed kernel-doc comments in nve_v0_5.c
- [Low] drm/amdgpu: duplicate subsystem name helper
  nve_v0_5_subsystem_name()
--

commit 54072dfe5174dbe00e8d1aee1e6346ae6052b56b
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power and
reset sequencing, ring buffer management, firmware scheduler queue helpers,
and decode/encode/JPEG/VPP IB tests.  It also registers the NVE IP block
type and interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..a2f26612e0ce5
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
> @@ -0,0 +1,2009 @@

[ ... ]

> +	for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +		adev->nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;
> +		r =3D amdgpu_nve_early_init(adev, i);
> +		if (r)
> +			return r;
> +	}

[Severity: Medium]
Can this leak adev->nve.fw if firmware validation fails during probe?

In amdgpu_nve_early_init(), an error from amdgpu_ucode_request() returns
immediately without calling amdgpu_ucode_release(&adev->nve.fw).  When
request_firmware() succeeds and amdgpu_ucode_validate() fails,
amdgpu_ucode_request() leaves *fw allocated for the caller to release.

Because nve_v0_5_early_init() fails before sw_init runs, status.sw stays
false and amdgpu_device_ip_fini() never calls nve_v0_5_sw_fini().

[ ... ]

> +static const char * const nve_subsystem_name[NVE_SUB_SYSTEM__MAX] =3D {
> +	[NVE_SUB_SYSTEM__DSS] =3D "DSS",
> +	[NVE_SUB_SYSTEM__ESS] =3D "ESS",
> +	[NVE_SUB_SYSTEM__VPP] =3D "VPP",
> +	[NVE_SUB_SYSTEM__SSS] =3D "SSS",
> +};
> +
> +static const char *nve_v0_5_subsystem_name(enum nve_subsystem_type type)

[Severity: Low]
This isn't a bug, but nve_v0_5_subsystem_name() duplicates
amdgpu_nve_get_subsys_name() already exported by amdgpu_nve.c.

[ ... ]

> +static uint32_t nve_logfw_level(int log_flag)

[Severity: Medium]
Does this break builds with CONFIG_DEBUG_FS=3Dn and program a zero log DMA
address when amdgpu.nvefw_log is set?

Both nve_logfw_level() and the local variable offsets in
nve_v0_5_init_inst_ctx() are defined outside #if defined(CONFIG_DEBUG_FS),
while their only uses are inside it, causing -Wunused-function and
-Wunused-variable warnings (errors with CONFIG_WERROR=3Dy).

In addition, nve_enable_logging() and nve_disable_logging() are not gated on
CONFIG_DEBUG_FS or a non-zero address.  With CONFIG_DEBUG_FS=3Dn and
amdgpu.nvefw_log non-zero, log buffers are not allocated and ctl_gpu_addr
stays 0, so nve_enable_logging() programs GPU address 0 into
mmNVE_SCHED_LOG_STRUCT_ADDR_LO/HI and NVE_SCHED_CMD__ENABLE_LOG.

[ ... ]

> +#if defined(CONFIG_DEBUG_FS)
> +	for (int i =3D 0; i < NVE_SUB_SYSTEM__MAX; ++i) {
> +		struct amdgpu_nve_subsys_log_offsets *off =3D &offsets->subsys_log[i];
> +		struct amdgpu_nve_fw_log_subsys *sub =3D &nve->fw_log.subsys[i];
> +		struct amdgpu_nve_fw_log *hdr;
> +
> +		if (off->log_buf_off =3D=3D 0)
> +			continue;
> +
> +		hdr =3D (struct amdgpu_nve_fw_log *)
> +			((void *)nve->context.cpu_addr + off->log_buf_off);
> +		sub->hdr =3D hdr;
> +		sub->ctl_gpu_addr =3D nve->context.gpu_addr + off->log_buf_off;
> +		sub->rptr =3D 0;
> +		sub->copy_buf =3D (void *)nve->context.cpu_addr + off->copy_buf_off;

[Severity: Medium]
Wiring up sub->hdr and sub->ctl_gpu_addr here makes
amdgpu_debugfs_nve_fwlog_read() reachable.  Can corrupted firmware-shared
offsets cause an out-of-bounds read there?

amdgpu_debugfs_nve_fwlog_read() reads count_buf_off_from_log_ctrl and
data_buf_off_from_log_ctrl from ctl with READ_ONCE() and adds them directly
to ctl without bounds checking against the allocated log buffer.  If
firmware or VRAM corruption overwrites either offset, reading the debugfs
log dereferences out-of-bounds memory and copies it to userspace.

[ ... ]

> +/**
> + * nve_v0_5_sw_init - sw init for NVE block
> + */
> +static int nve_v0_5_sw_init(struct amdgpu_ip_block *ip_block)

[Severity: Low]
This kernel-doc block omits the @ip_block parameter description, which will
trigger W=3D1 scripts/kernel-doc warnings.  Similarly, nve_v0_5_start(),
nve_v0_5_ring_emit_ib(), nve_v0_5_ring_emit_fence(), and nve_v0_5_hw_fini()
use /** blocks without a "- short description" separator on the header line.

[ ... ]

> +		r =3D amdgpu_nve_sw_init(adev, i);
> +		if (r)
> +			return r;
> +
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
> +			if (r)
> +				return r;
> +		}

[Severity: Medium]
Do these error returns leak the NVE BOs, rings, and firmware?

amdgpu_device_ip_init() sets status.sw =3D true only after sw_init() returns
0, so amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() on failure.  If
amdgpu_ring_init() or a later amdgpu_nve_sw_init() fails, context.vcpu_bo,
post_load_mem.vcpu_bo, initialized rings, fw_log mutexes, and adev->nve.fw
are never released.

[ ... ]

> +static int nve_v0_5_sw_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int i, r;
> +
> +	amdgpu_nve_pg_fini(adev);
> +
> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		r =3D amdgpu_nve_suspend(adev, i);
> +		if (r)
> +			return r;
> +	}
> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		r =3D amdgpu_nve_sw_fini(adev, i);
> +		if (r)
> +			return r;
> +	}

[Severity: Medium]
Can adev->nve.pg.lock be used after mutex_destroy() during teardown?

amdgpu_nve_pg_fini() destroys adev->nve.pg.lock before amdgpu_nve_sw_fini()
cancels vinst->idle_work.  On a probe failure after amdgpu_driver_load_kms()
succeeds (for example if drm_dev_register() fails), nve_v0_5_hw_fini() is
skipped and devm cleanup enters nve_v0_5_sw_fini() while idle_work is still
armed, allowing amdgpu_nve_idle_work_handler() to lock the destroyed mutex.

Additionally, nve_v0_5_hw_fini() never clears ring->sched.ready despite its
comment, so on PCI hot-unplug with an open DRM fd a queued job can still
enter amdgpu_nve_ring_begin_use()/end_use(), access SMU/PSP/MMIO after HW
teardown, and re-arm idle_work before nve_v0_5_sw_fini() runs.

Moving amdgpu_nve_pg_fini() after the amdgpu_nve_sw_fini() loop and clearing
ring->sched.ready =3D false in nve_v0_5_hw_fini() would address both.

[ ... ]

> +	pcmd->completion.fence_addr_lo =3D lower_32_bits(ctrl->fence_gpu_addr);
> +	pcmd->completion.fence_addr_hi =3D upper_32_bits(ctrl->fence_gpu_addr);
> +
> +	fence_val =3D ++ctrl->fence_seq;
> +	pcmd->completion.fence_value_lo =3D lower_32_bits(fence_val);
> +	pcmd->completion.fence_value_hi =3D upper_32_bits(fence_val);
> +
> +	ctrl->wptr =3D (ctrl->wptr + 1) % AMDGPU_NVE_SCHED_QUEUE_SIZE;
> +	WREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_CMDQ_WPTR,
> +		     ctrl->wptr * sizeof(struct nve_sched_cmd));

[Severity: High]
Are HDP flushes and memory barriers missing around accesses to
vinst->context.vcpu_bo?

amdgpu_nve_sw_init() allocates context.vcpu_bo in AMDGPU_GEM_DOMAIN_VRAM |
AMDGPU_GEM_DOMAIN_GTT, preferring VRAM.  On dGPUs, VFIO passthrough, or
weakly ordered CPUs, nve_submit_cmd() and nve_v0_5_ring_set_wptr() kick
firmware via MMIO without a write barrier or amdgpu_device_flush_hdp(adev,
NULL), so firmware can read stale command descriptors or a stale
ring_ctx->wptr.

Similarly, nve_wait_cmd_completion() polls *fence_addr without
amdgpu_device_invalidate_hdp(adev, NULL) or a trailing dma_rmb(), and
nve_v0_5_ring_get_rptr() and nve_v0_5_ring_doorbell() read firmware-updated
ring_ctx fields without HDP invalidation or READ_ONCE(), risking command
timeouts or missed doorbells.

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

[Severity: Medium]
Will this NULL pointer dereference when firmware load_type is not
AMDGPU_FW_LOAD_PSP?

amdgpu_nve_sw_init() allocates post_load_mem only when
adev->firmware.load_type =3D=3D AMDGPU_FW_LOAD_PSP && i =3D=3D 0.  If the m=
odule is
loaded with amdgpu.fw_load_type=3D0 (or 3), post_load_mem.cpu_addr remains
NULL and nve_psp_post_load() crashes during hw_init.

[ ... ]

> +	do {
> +		status1 =3D RREG32_SOC15(NVE, vinst->inst, mmNVE_SCHED_SYS_STATUS1);
> +		if (status1 & NVE_SYS_STATUS1_BOOT_COMPLETE)
> +			return 0;
> +		if (status1 & NVE_SYS_STATUS1_FATAL_ERROR) {

[Severity: Medium]
Does checking BOOT_COMPLETE before FATAL_ERROR treat a 0xffffffff MMIO read
as boot success?

On a PCIe link drop, hot-unplug, or powered-off NVE block, status1 reads
0xffffffff and matches NVE_SYS_STATUS1_BOOT_COMPLETE first, returning 0
instead of -EIO.  Boot then continues through nve_wait_sss_logging() and
nve_init_cmd_queue(), marks SSS up, and submits commands to dead hardware.

[ ... ]

> +static int nve_v0_5_cold_init(struct amdgpu_nve_inst *vinst)
> +{
> +	int r;
> +
> +	r =3D amdgpu_nve_resume(vinst->adev, vinst->inst);
> +	if (r)
> +		return r;
> +
> +	nve_v0_5_init_inst_ctx(vinst->adev, vinst->inst);
> +	nve_v0_5_set_offline(vinst);
> +
> +	return 0;
> +}

[Severity: Medium]
Can nve_v0_5_cold_init() race with amdgpu_debugfs_nve_fwlog_read() when
resetting the firmware log buffers?

CPU0 (PG ungate / reset)          CPU1 (debugfs fwlog read)
nve_v0_5_cold_init()              amdgpu_debugfs_nve_fwlog_read()
                                    read ctl->depth, entry_size, offsets
                                    lock(&sub->read_lock)
  amdgpu_nve_resume()
    memset_io(context.cpu_addr,0)   memcpy(sub->copy_buf, msg_buf, ...)
                                      <-- torn/zeroed read
  nve_v0_5_init_inst_ctx()
    sub->rptr =3D 0
                                    copy_to_user(...)
                                    sub->rptr =3D read_idx  <-- clobbers 0

nve_v0_5_cold_init() zeroes context.cpu_addr (including log headers, rings,
and sub->copy_buf) and resets sub->rptr without taking sub->read_lock,
while amdgpu_debugfs_nve_fwlog_read() only takes sub->read_lock and reads
ctl->* unlocked.  A concurrent debugfs read can return corrupted output,
fail with spurious -EIO, or desynchronize sub->rptr.

[ ... ]

> +	ret =3D nve_v0_5_stop(vinst);
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);

[Severity: Medium]
Can nve_v0_5_stop() submit stop commands to slices that are already powered
off?

On NVE 0.5.1, when one slice goes idle before another,
amdgpu_nve_idle_release() powers off the idle slice via
amdgpu_nve_pg_release() while leaving subsys_up and queues_up set.  When the
remaining slice goes idle, nve_v0_5_full_gate() calls nve_v0_5_stop()
without turning the released slice back on, sending DISABLE_LOG and
REMOVE_QUEUE to a powered-off subsystem and risking 1-second command
timeouts under vinst->reset_mutex.

Similarly, in nve_v0_5_hw_fini(), if amdgpu_nve_pg_power_switch_on() fails,
the error is logged and ignored before calling nve_v0_5_full_gate(), which
can read MMIO and submit commands with AMD_NVE_SLICE_BASE off (tripping the
WARN_ON_ONCE in nve_submit_cmd()).

[ ... ]

> +	ret =3D nve_v0_5_cold_init(vinst);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D nve_v0_5_start(vinst, true, queues);
> +	if (ret) {
> +		nve_v0_5_abort_start(vinst);
> +		return ret;
> +	}

[Severity: High]
Can nve_v0_5_cold_init() reset and clear peer NVE rings while another queue
is submitting?

CPU0 (queue q1 wake)              CPU1 (queue q2 submit)
amdgpu_nve_ring_begin_use(q1)     amdgpu_ring_alloc(&ring[q2])
  lock(&vinst->reset_mutex)         ring[q2].wptr_old =3D ring[q2].wptr
  nve_v0_5_set_pg_state_full()      begin_use(q2)
    nve_v0_5_cold_init()
      nve_v0_5_init_inst_ctx()
        nve_v0_5_init_ring_ctx(q2)
          ring[q2].wptr =3D 0         <-- data race on wptr / wptr_old
          amdgpu_ring_clear_ring()

Because each active NVE queue has its own scheduler, amdgpu_ring_alloc() on
a peer queue reads ring->wptr and writes ring->wptr_old before begin_use()
acquires reset_mutex.

Worse, if CPU1's begin_use() fails set_pg_state(), begin_use() returns void
and amdgpu_ring_alloc() still returns 0.  CPU1 then proceeds through
amdgpu_ib_schedule() without reset_mutex, writing packets into ring[q2] and
ring_ctx[q2] while CPU0's nve_v0_5_cold_init() zeroes context.cpu_addr and
clears ring[q2], corrupting live ring frames.

[ ... ]

> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
> +
> +	return 0;

[Severity: Medium]
Is a release/acquire barrier missing between setting vinst->cur_state and
clearing vinst->gated on wake-up?

CPU0 (queue q1 wake)              CPU1 (queue q2 fast path)
WRITE_ONCE(vinst->cur_state,
           AMD_PG_STATE_UNGATE)
WRITE_ONCE(vinst->gated, false)
                                  amdgpu_nve_queue_ready(q2)
                                    sees gated =3D=3D false
                                  nve_v0_5_ring_set_wptr()
                                    reads stale cur_state =3D=3D GATE
                                      <-- skips doorbell, job hangs

On weakly ordered CPUs (such as ARM64), plain WRITE_ONCE() stores in
nve_v0_5_set_pg_state_clk_only() (as well as nve_v0_5_set_pg_state_full(),
nve_v0_5_reset_instance(), and nve_v0_5_hw_init()) and
amdgpu_nve_ring_begin_use() can be reordered.  A concurrent submitter on a
queue already in queues_up takes the lockless fast path and then skips
nve_v0_5_ring_doorbell(), hanging the job until TDR timeout.

Using smp_store_release(&vinst->gated, false) paired with
smp_load_acquire(&vinst->gated) in amdgpu_nve_queue_ready() would order the
two fields.

[ ... ]

> +	uint32_t fw_off =3D ring_ctx->enable_doorbell_offset;
> +	uint32_t mask =3D ring_ctx->enable_doorbell_mask;
> +	unsigned long flags;
> +	uint32_t off, val;
> +
> +	if (!fw_off || !mask)
> +		return;
> +
> +	off =3D (fw_off - NVE_FW_DOORBELL_SET_BASE) >> 2;

[Severity: Medium]
Should fw_off be validated before computing off?

ring_ctx->enable_doorbell_offset is populated by firmware in shared DMA
memory (and read without READ_ONCE()).  If fw_off is less than
NVE_FW_DOORBELL_SET_BASE, unaligned, or yields off >=3D NVE_DOORBELL_REGIST=
ERS
(4), the subtraction underflows or indexes past the four doorbell mailbox
registers, performing an out-of-bounds MMIO read-modify-write.

> +
> +	spin_lock_irqsave(&vinst->doorbell_lock, flags);
> +	val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
> +	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +			    val | mask);
> +	spin_unlock_irqrestore(&vinst->doorbell_lock, flags);

[Severity: High]
Will this sleep in atomic context under SR-IOV runtime?

RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET() do not pass
AMDGPU_REGS_NO_KIQ.  When amdgpu_sriov_runtime(adev) is true,
amdgpu_device_rreg()/wreg() call down_read_trylock(&adev->reset_domain->sem)
and route through amdgpu_kiq_rreg(), which either takes mes->mutex_hidden in
amdgpu_mes_rreg() or calls might_sleep()/msleep() while doorbell_lock is
held with IRQs disabled.

Using NO_KIQ accessors or replacing doorbell_lock with a mutex (since NVE
ring submission runs in process context) would avoid this.

[ ... ]

> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);

[Severity: Medium]
Can a direct IB test race with power-off and ring reset here?

CPU0 (TDR instance reset)         CPU1 (debugfs amdgpu_test_ib)
                                  amdgpu_nve_ring_begin_use()
                                    amdgpu_nve_queue_ready() =3D=3D true
WRITE_ONCE(vinst->gated, true)
amdgpu_nve_pg_power_switch_off()
nve_v0_5_cold_init()
  memset_io(context.cpu_addr, 0)  amdgpu_ib_schedule()
  amdgpu_ring_clear_ring()          writes ring[] & ring_ctx->wptr
                                    cur_state still UNGATE
                                    nve_v0_5_ring_doorbell()  <-- NVE off

amdgpu_job_timedout() calls amdgpu_ring_reset() without holding
adev->reset_domain->sem, so amdgpu_debugfs_test_ib_show() can submit direct
IBs concurrently.  Setting vinst->gated =3D true does not execute smp_mb(),
does not drain in-flight vinst->submit_cnt[], and leaves cur_state as
AMD_PG_STATE_UNGATE, allowing an already-admitted direct IB test to corrupt
the ring and write mmNVE_SCHED_DOORBELL_SET while NVE is powered off.

[ ... ]

> +	r =3D nve_v0_5_start(vinst, false, NVE_V0_5_ACTIVE_QUEUES);

[Severity: Medium]
Can passing wake =3D false here cause an ABBA deadlock with work_run_job?

CPU0                              CPU1
----                              ----
lock(&vinst->reset_mutex)
                                  work_run_job (sched->work_run_job)
cancel_work_sync(&work_run_job)
                                  lock(&vinst->reset_mutex)

 *** DEADLOCK ***

CPU0: nve_v0_5_reset_instance() -> nve_v0_5_start(wake=3Dfalse) ->
      nve_v0_5_start_boot_sequence() -> nve_v0_5_stop_rings_for_subsystem()
      -> drm_sched_wqueue_stop()
CPU1: drm_sched_run_job_work() -> amdgpu_job_run() -> amdgpu_ib_schedule()
      -> amdgpu_ring_alloc() -> amdgpu_nve_ring_begin_use()

nve_v0_5_reset_instance() stops active NVE schedulers before taking
reset_mutex, but because amdgpu_job_timedout() does not hold
adev->reset_domain->sem, amdgpu_debugfs_test_ib_show() can concurrently call
drm_sched_wqueue_start() on the NVE rings.  If a subsystem then fails to
boot inside nve_v0_5_start(), calling drm_sched_wqueue_stop() under
reset_mutex deadlocks and wedges adev->reset_domain->wq.

Passing wake =3D true (since nve_v0_5_reset_instance() already stopped the
rings and leaves them stopped on error) avoids calling
drm_sched_wqueue_stop() under reset_mutex.

[ ... ]

> +	/* The queue tests below go through begin_use: take its fast path. */
> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
> +	WRITE_ONCE(vinst->gated, false);
> +
> +	/* Queues are wiped: fail stale fences before validation IBs signal the=
m. */
> +	for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +		if (nve_v0_5_queue_active(j))
> +			amdgpu_fence_driver_force_completion(&vinst->ring[j], guilty);
> +	}

[Severity: Medium]
Can publishing gated =3D false (and queues_up |=3D BIT(q) in
nve_v0_5_reset_queue()) before force-completing fences and validating queues
allow concurrent submissions to corrupt the ring?

Because NVE per-queue and instance reset do not hold
adev->reset_domain->sem, amdgpu_debugfs_test_ib_show() (or PCI error
recovery) can run concurrently.  As soon as vinst->gated is false and
vinst->queues_up has BIT(q) set, amdgpu_nve_ring_begin_use() takes the
lockless fast path and bypasses vinst->reset_mutex, allowing a concurrent
direct IB test or restarted work_run_job to emit packets into the same ring
simultaneously with amdgpu_fence_driver_force_completion() and
nve_v0_5_validate_queue().

> +
> +	for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +		if (!nve_v0_5_queue_active(j))
> +			continue;
> +		r =3D nve_v0_5_validate_queue(&vinst->ring[j]);
> +		if (r) {
> +			dev_err(adev->dev, "reset: queue %d validation failed (%d)\n",
> +				j, r);
> +			goto unlock;
> +		}
> +	}

[Severity: Medium]
Should this loop skip rings where vinst->ring[j].sched.ready is false?

If a single NVE ring fails its IB test in amdgpu_ib_ring_tests(), only that
ring has sched.ready cleared while the remaining NVE rings stay usable.  A
later instance reset will submit a validation IB to that non-ready ring,
causing amdgpu_ib_schedule() to return -EINVAL, aborting the instance reset,
leaving all NVE rings stopped, and escalating to a full GPU reset.

[ ... ]

> +		r =3D nve_v0_5_full_gate(vinst);
> +		if (r && !ret)
> +			ret =3D r;
> +		/* A late idle work then has nothing to do; hw_init sets it again. */
> +		WRITE_ONCE(vinst->gated, true);
> +	}
> +
> +	return ret;
> +}
> +
> +/**
> + * nve_v0_5_suspend - suspend NVE block
> + *
> + * @ip_block: Pointer to the amdgpu_ip_block for this hw instance.
> + *
> + * HW fini and suspend NVE block
> + */
> +static int nve_v0_5_suspend(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int r, i;
> +
> +	r =3D nve_v0_5_hw_fini(ip_block);
> +	if (r)
> +		return r;

[Severity: High]
Can propagating stop errors out of nve_v0_5_hw_fini() and nve_v0_5_suspend()
abort system suspend and full GPU reset recovery?

When NVE_SYS_STATUS1_FATAL_ERROR is set or a stop command times out,
nve_v0_5_stop() marks NVE offline and returns -EIO or -ETIMEDOUT, which
nve_v0_5_full_gate() -> nve_v0_5_hw_fini() -> nve_v0_5_suspend() propagate.
A non-zero suspend return causes amdgpu_ip_block_suspend() to leave
ip_block->status.hw =3D true (so resume skips NVE) and makes
amdgpu_device_ip_suspend_phase2() jump to unwind, aborting suspend and full
GPU reset.

[ ... ]

> +	r =3D amdgpu_ib_get(ring->adev, NULL,
> +			  AMDGPU_NVE_DEC_CONTEXT_BUF_SIZE +
> +			  AMDGPU_GPU_PAGE_SIZE,
> +			  AMDGPU_IB_POOL_DIRECT, &session_buf);
> +	if (r)
> +		return r;
> +
> +	ctx_gpu_addr =3D session_buf.gpu_addr;

[Severity: Medium]
Should ctx_gpu_addr be aligned with AMDGPU_GPU_PAGE_ALIGN(session_buf.gpu_a=
ddr)
here, and sw_ctx_addr with AMDGPU_GPU_PAGE_ALIGN(sw_ctx_buf.gpu_addr) in
nve_v0_5_enc_ring_test_ib()?

Both functions over-allocate by AMDGPU_GPU_PAGE_SIZE, but
AMDGPU_IB_POOL_DIRECT only guarantees 256-byte alignment.  During sequential
IB tests, earlier 256-byte IB allocations advance the suballocator cursor to
a non-4KB-aligned offset, passing misaligned context addresses to DSS and
ESS firmware.

[ ... ]

> +	r =3D dma_fence_wait_timeout(fence, false, timeout);
> +	if (r =3D=3D 0)
> +		r =3D -ETIMEDOUT;
> +	else if (r > 0)
> +		r =3D 0;
> +	dma_fence_put(fence);
> +	fence =3D NULL;
> +	if (r)
> +		goto error;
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
> +	dma_fence_put(fence);
> +	fence =3D NULL;
> +
> +error:
> +	amdgpu_ib_free(&session_buf, fence);

[Severity: Medium]
Does clearing fence to NULL before error: cause a GPU DMA use-after-free of
session_buf on timeout?

Both the CREATE and DESTROY paths release and clear fence before reaching
amdgpu_ib_free(&session_buf, fence), so it always receives NULL.  In
drm_suballoc_free(), a NULL fence immediately returns session_buf to
AMDGPU_IB_POOL_DIRECT for reuse even if the timed-out DSS IB is still in
flight.  Passing the live fence to amdgpu_ib_free() before dma_fence_put()
(as nve_v0_5_enc_ring_test_ib() does) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209210007.5640=
33-1-ruijing.dong@amd.com?part=3D6
