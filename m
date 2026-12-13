Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB56606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiBf52y8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDDA510F251;
	Sun, 13 Dec 2026 20:43:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84A0C10F251
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:43:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9D1CE600EE;
 Sun, 13 Dec 2026 20:43:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D361F01562;
 Sun, 13 Dec 2026 20:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194630;
 bh=DhrxKXhu9uPJ9FluxNA/e8G3wPwsYJ0mOi90c6hBWUE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KiBf52y8YQylW0QKQpY2WG7TZwxFrELZRJqXT9fsBjqhJpdx461kSI0f8LK4DOGw2
 w3F0utW3KZslTOqyHInp6uAPoH3NUeoYX5SeT9vFabSp6h5oW55qRuIKXJzU6FdNFw
 uJVkcMnYmtV5BW7U5QmsU2O9IHZw8Kz5Q6KVIwceMauDaMAujy/JjlJUvlBrdfqEkN
 HiqjmhMv07Y4wumJ36xN+W+c7V600zARrM/tvs7JsRDG/OWcBJkI7zDAF9pTOEau0V
 u+lKzP9sVxiE2MuaROj+EWstsrPCrpVyZpZGLxa4XdQJszhJohhYy7IhpOWosVcCnd
 eWysiG4Z7dbow==
Message-ID: <sashiko-outbox-267235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213202243.2872267-7-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:43:49 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/amdgpu: sleep in atomic context in nve_v0_5_ring_doorbell()
- [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released
  slices off
- [Medium] drm/amdgpu: nve_v0_5_stop_all() ignores slice power-on
  failure
- [Medium] drm/amdgpu: nve_v0_5_stop_all() ignores slice power-on
  failure before stop
- [Medium] drm/amdgpu: double-free and WB slot 0 corruption on ring init
  fail in nve_v0_5_sw_init()
- [Medium] drm/amdgpu: NVE resets race with direct IB tests and PCI
  error recovery
- [Medium] drm/amdgpu: missing HDP read invalidation before doorbell
  read in nve_v0_5_ring_doorbell()
- [Medium] drm/amdgpu: nve_v0_5_cold_init() races with peer ring emit
  after ungate failure
- [Low] drm/amdgpu: missing little-endian conversions in NVE DMA
  firmware structures
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
  vinst->queues_up
- [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after
  -ETIMEDOUT
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
--

commit 67b8b5e6f94b35f24285433faf7bb906bb46d11e
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including
power-gating and reset sequencing, ring buffer and firmware command queue
helpers, and decode, encode, JPEG, and VPP IB tests. It also registers the
NVE IP block type and interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..9930614671644
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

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

[Severity: Low]
Should these DMA-shared ring context fields use little-endian conversions?

The IB test helpers in this file convert words with cpu_to_le32(), but
struct nve_sched_cmd_ring_ctx (here and in nve_v0_5_ring_get_rptr(),
nve_v0_5_ring_set_wptr(), and nve_v0_5_ring_doorbell()), struct
nve_sched_cmd, struct nve_cmd_buffer in nve_psp_post_load(), the 64-bit
fence read in nve_read_fence(), and struct amdgpu_nve_fw_log all use native
host-endian integers.  On big-endian hosts, PSP and NVE firmware will see
byte-swapped values and fail to boot or execute commands.

[ ... ]

> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;

[Severity: Low]
Can this reset of ring->wptr and ring->wptr_old race with a peer queue
entering amdgpu_ring_alloc()?

When one queue wakes an idle power-gated NVE 0.5.1 instance,
nve_v0_5_cold_init() -> nve_v0_5_init_inst_ctx() resets every active ring
while a peer queue's scheduler workqueue can call amdgpu_ring_alloc()
before begin_use() acquires vinst->reset_mutex:

CPU0 (queue q1)                    CPU1 (queue q2)
amdgpu_nve_ring_begin_use()
  mutex_lock(&vinst->reset_mutex)
  nve_v0_5_cold_init()
    nve_v0_5_init_ring_ctx(q2)     amdgpu_ib_schedule()
      ring->wptr =3D 0;                amdgpu_ring_alloc()
      ring->wptr_old =3D 0;              ring->wptr_old =3D ring->wptr;
                                         <-- data race
                                       ring->funcs->begin_use(ring)

This triggers KCSAN data-race splats on concurrent multi-queue wake-up.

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
Can calling amdgpu_nve_sw_fini() after a failed amdgpu_ring_init() double
free ring->ring_backup and corrupt writeback slot 0?

amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] early, so
amdgpu_nve_sw_fini() -> amdgpu_ring_fini() does not skip the failed ring.
If amdgpu_bo_create_kernel() fails, amdgpu_ring_init() calls
kvfree(ring->ring_backup) without clearing it to NULL, and
amdgpu_ring_fini() frees it a second time.

If an earlier step in amdgpu_ring_init() fails, the unallocated *_offs
fields remain 0, causing amdgpu_ring_fini() to call amdgpu_wb_free(adev, 0)
and clear bit 0 of adev->wb.used owned by another ring.  Also,
amdgpu_nve_sw_fini() for i =3D=3D 0 releases adev->nve.fw without clearing =
the
pointer stored in adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw by
amdgpu_nve_setup_ucode().

[ ... ]

> +	if (!(vinst->subsys_up & BIT(type))) {
> +		r =3D nve_enable_logging(vinst, type);
> +		if (r)
> +			dev_err(adev->dev, "Failed to enable logging for subsystem[%d]!\n",
> +				type);
> +
> +		r =3D nve_boot_subsystem(vinst, type);
> +		if (r) {
> +			*failure =3D "boot";
> +			return r;
> +		}

[ ... ]

> +	for (int i =3D 0; i < NVE_SUB_SYSTEM__MAX; i++) {
> +		enum nve_subsystem_type type =3D i;
> +		const char *subsystem_name;
> +		const char *failure;
> +		uint32_t to_add =3D nve_subsys_queues(type, queues) & ~vinst->queues_u=
p;
> +
> +		if (!to_add)
> +			continue;
> +
> +		r =3D nve_v0_5_start_subsystem(vinst, type, to_add, &failure);
> +		if (!r)
> +			continue;
> +
> +		subsystem_name =3D amdgpu_nve_get_subsys_name(type);
> +		dev_err(adev->dev, "%s subsystem failed to %s (%d)\n",
> +			subsystem_name, failure, r);
> +		ret =3D r;
> +	}

[Severity: Low]
Should this bail out once the scheduler command queue returns -ETIMEDOUT
instead of continuing to poll remaining subsystems?

Unlike nve_v0_5_stop(), which stops issuing commands after -ETIMEDOUT,
nve_v0_5_start_subsystem() still calls nve_boot_subsystem() after
nve_enable_logging() times out, and nve_v0_5_start_boot_sequence() keeps
iterating over the remaining subsystems.  When the scheduler hangs, this
stacks 3 seconds (or up to 6 seconds with amdgpu_nvefw_log enabled) of
synchronous polling under vinst->reset_mutex before the caller immediately
aborts and powers off the instance.

[ ... ]

> +static int nve_v0_5_full_gate(struct amdgpu_nve_inst *vinst)
> +{
> +	int ret, r;
> +
> +	lockdep_assert_held(&vinst->reset_mutex);
> +
> +	/* A clock-only gate keeps the queues: skip only when nothing is booted=
. */
> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_GATE && !vinst->subsys_up)
> +		return 0;
> +
> +	ret =3D nve_v0_5_stop(vinst);
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
> +	/* Queues are gone even if power-off failed: next power-on starts cold.=
 */
> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
> +
> +	return ret ? ret : r;
> +}
> +
> +static int nve_v0_5_set_pg_state_full(struct amdgpu_nve_inst *vinst,
> +				      enum amd_powergating_state state,
> +				      uint32_t queues)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&vinst->reset_mutex);
> +
> +	if (state =3D=3D AMD_PG_STATE_GATE)
> +		return nve_v0_5_full_gate(vinst);

[Severity: Medium]
Can nve_v0_5_full_gate() call nve_v0_5_stop() while DEC or ENC slices are
already powered off?

On NVE 0.5.1, amdgpu_nve_idle_release() powers off an idle slice via
amdgpu_nve_pg_release() while leaving its bits set in vinst->subsys_up and
vinst->queues_up.  When the remaining slice later idles,
nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly without
turning AMD_NVE_SLICE_ALL back on as nve_v0_5_stop_all() does.

If a stop command (such as NVE_SCHED_CMD__DISABLE_LOG when amdgpu_nvefw_log
is enabled, or REMOVE_QUEUE) needs the released slice clock,
nve_v0_5_stop() stalls for 1000 ms under vinst->reset_mutex and
adev->reset_domain->sem and sets dead =3D true, skipping teardown of the
remaining subsystems.  Powering the booted slices on before calling
nve_v0_5_stop() avoids this.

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
> +
> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);

[Severity: Medium]
Can nve_v0_5_cold_init() wipe a peer ring that is still emitting a job
after an ungate failure?

Because amdgpu_nve_ring_begin_use() returns void, a failed ungate on ring
q1 releases vinst->reset_mutex with cur_state still AMD_PG_STATE_GATE while
amdgpu_ib_schedule() continues writing packets to ring q1:

CPU0 (queue q1)                    CPU1 (queue q2)
amdgpu_nve_ring_begin_use()
  set_pg_state(UNGATE) fails
  mutex_unlock(&vinst->reset_mutex)
amdgpu_ib_schedule(ring q1)
  nve_v0_5_ring_ib_begin()
  ... writing packets ...          amdgpu_nve_ring_begin_use()
                                     mutex_lock(&vinst->reset_mutex)
                                     nve_v0_5_cold_init()
                                       nve_v0_5_init_ring_ctx(q1)
                                         ring->wptr =3D 0;
                                         amdgpu_ring_clear_ring(q1);
                                           <-- wipes active ring q1
  nve_v0_5_close_frame()
    WARN_ON_ONCE(total_dw > ...)
  nve_v0_5_ring_set_wptr()

Resetting ring q1 mid-frame corrupts its frame headers and can trip
WARN_ON_ONCE() in nve_v0_5_close_frame().  If CPU1 finishes ungating before
CPU0 reaches nve_v0_5_ring_set_wptr(), CPU0 rings a live doorbell on a torn
frame (on NVE 0.5.0) or leaves a non-zero ring_ctx->wptr over a torn frame
for a later nve_add_queue() (on NVE 0.5.1).

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Does nve_v0_5_set_pg_state_clk_only() need to check vinst->queues_up here
like nve_v0_5_set_pg_state_full() does?

On NVE 0.5.0, if nve_v0_5_reset_queue() fails after clearing BIT(q) from
vinst->queues_up, vinst->cur_state stays AMD_PG_STATE_UNGATE.  A concurrent
direct IB test entering amdgpu_nve_ring_begin_use() for queue q then gets 0
from nve_v0_5_set_pg_state_clk_only() and submits to a queue not registered
with firmware, timing out until the fallback instance reset runs.

[ ... ]

> +static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32_t =
inst,
> +				   struct nve_sched_cmd_ring_ctx *ring_ctx)
> +{
> +	struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[inst];
> +	uint32_t fw_off =3D READ_ONCE(ring_ctx->enable_doorbell_offset);
> +	uint32_t mask =3D READ_ONCE(ring_ctx->enable_doorbell_mask);
> +	unsigned long flags;
> +	uint32_t off, val;
> +
> +	if (!fw_off || !mask)
> +		return;

[Severity: Medium]
Can enable_doorbell_offset and enable_doorbell_mask read stale zeros from
the HDP read cache on discrete GPUs?

vinst->context.vcpu_bo lives in VRAM, and nve_wait_cmd_completion() only
invalidates HDP before reading *fence_addr in nve_read_fence(), not after
completion.  An unlocked reader of the same 32-byte ring_ctx cache line can
populate the HDP read cache with zeros while ADD_QUEUE is in flight:

CPU0 (nve_add_queue)               CPU1 (debugfs ring read)
nve_read_fence()
  nve_invalidate_ctx()
                                   nve_v0_5_ring_get_rptr()
                                     READ_ONCE(ring_ctx->rptr)
                                       <-- caches (0, 0) doorbell fields
(FW writes ring_ctx & fence)
  READ_ONCE(*fence_addr) =3D=3D seq
...
nve_v0_5_ring_set_wptr()
  nve_flush_ctx()
  nve_v0_5_ring_doorbell()
    fw_off =3D=3D 0, mask =3D=3D 0  <-- returns without ringing doorbell

nve_flush_ctx() only flushes the HDP write buffer, so submissions hang
until timeout.  Invalidating HDP after nve_add_queue() completes (or before
reading ring_ctx here) closes the window.

[ ... ]

> +	spin_lock_irqsave(&vinst->doorbell_lock, flags);
> +	val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
> +	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +			    val | mask);
> +	spin_unlock_irqrestore(&vinst->doorbell_lock, flags);

[Severity: High]
Can RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET() sleep here while
vinst->doorbell_lock is held with IRQs disabled?

These macros pass acc_flags =3D 0 (without AMDGPU_REGS_NO_KIQ), so under
amdgpu_sriov_runtime() they route through amdgpu_kiq_rreg()/wreg().  When
MES is ready that calls amdgpu_mes_rreg()/wreg() and takes
mes->mutex_hidden; otherwise it hits might_sleep() and can call msleep()
because in_interrupt() is false in process context even under
spin_lock_irqsave().

Since vinst->doorbell_lock is never taken in interrupt context, either
converting it to a mutex or using NO_KIQ register accessors avoids sleeping
in atomic context.

[ ... ]

> +	mutex_lock(&vinst->reset_mutex);
> +
> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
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

[ ... ]

> +unlock:
> +	if (!r) {
> +		for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +			if (nve_v0_5_queue_active(j))
> +				drm_sched_wqueue_start(&vinst->ring[j].sched);
> +		}
> +	} else {

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with direct
IB tests and PCI error recovery?

amdgpu_job_timedout() invokes amdgpu_ring_reset() without holding
adev->reset_domain->sem, whereas amdgpu_debugfs_test_ib_show() and
amdgpu_pci_error_detected() hold down_write(&adev->reset_domain->sem) and
expect schedulers to stay stopped:

CPU0 (job timeout reset)           CPU1 (debugfs test_ib)
                                   down_write(&reset_domain->sem)
                                   drm_sched_wqueue_stop(...)
                                   amdgpu_ib_ring_tests()
                                     amdgpu_nve_ring_begin_use()
                                       (fast path: gated =3D=3D false)
nve_v0_5_reset_instance()
  WRITE_ONCE(vinst->gated, true)
  amdgpu_nve_pg_power_switch_off()
  nve_v0_5_cold_init()
    amdgpu_ring_clear_ring()         amdgpu_ib_schedule()
                                       nve_v0_5_ring_set_wptr()
                                         <-- races on ring & doorbell
  ...
  drm_sched_wqueue_start()           <-- unparks schedulers under lock

nve_v0_5_reset_instance() does not drain submit_cnt[] or clear cur_state
before powering off and zeroing rings, re-opens the lockless begin_use()
fast path before force-completion and validation finish, and unparks all
active schedulers without checking sched.ready.  nve_v0_5_reset_queue()
similarly leaves BIT(q) set during nve_reset_engine() and restores it
before force-completion and validation.  In addition, nve_v0_5_resume() and
nve_v0_5_hw_init() do not take vinst->reset_mutex, so PCI slot reset
recovery can race with an in-flight timeout reset.

[ ... ]

> +		/* The stop commands run with every clock on. */
> +		if (vinst->subsys_up) {
> +			r =3D amdgpu_nve_pg_power_switch_on(vinst, AMD_NVE_SLICE_ALL);
> +			if (r)
> +				dev_err(adev->dev, "NVE[%d]: clock on before stop failed (%d)\n",
> +					vinst->inst, r);
> +		}

[Severity: Medium]
Does falling through into nve_v0_5_full_gate() after
amdgpu_nve_pg_power_switch_on() fails run nve_v0_5_stop() with unclocked
slices?

On clock-only-gated NVE 0.5.0, AMD_NVE_SLICE_BASE is powered off while
vinst->subsys_up remains set.  If powering the slices back on fails,
entering nve_v0_5_stop() performs MMIO accesses on unclocked NVE registers,
trips WARN_ON_ONCE(!(READ_ONCE(adev->nve.pg.slices) & AMD_NVE_SLICE_BASE))
in nve_submit_cmd(), and stalls up to 1000 ms on command timeouts instead
of skipping the stop commands and marking the instance offline.

> +		r =3D nve_v0_5_full_gate(vinst);
> +		if (r && !ret)
> +			ret =3D r;

[Severity: Medium]
Also, does overwriting r here mask a slice power-on failure from
nve_v0_5_stop_all()'s return value?

Because the error from amdgpu_nve_pg_power_switch_on() is never saved in
ret, nve_v0_5_stop_all() returns 0 to nve_v0_5_hw_fini() whenever
nve_v0_5_full_gate() succeeds despite failing to clock the slices on before
stopping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202243.2872=
267-1-ruijing.dong@amd.com?part=3D6
