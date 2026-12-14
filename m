Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC511606A32D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maTwiUX1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8265A10E875;
	Mon, 14 Dec 2026 16:57:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1F4610E875
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:57:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95A33418F7;
 Mon, 14 Dec 2026 16:57:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580691F00936;
 Mon, 14 Dec 2026 16:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797267439;
 bh=DoAHBQSmWTXEWc8CimZngqswelyk5FYFExKN0TtVU78=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=maTwiUX10ra5xoFmfdTUfQ6vAP95MsPtjb2t5+h2d5jLW8qmhLGRTcon9cGILA3eA
 txx6USPIT+lNy+i4cQVKT4tg19uvX8pw47ZLeC9Ju0PyipYoHl2INT2BRMpZWRagdu
 byY2N4T03Kwmcex6xmyaUt9jDyR9HGliKf2GXO1JpTGc0PuYaB+Z73E0ohMq+dXt9f
 g2Ec5aPjBYcsU8ZaeEMU/z6rxX9uSEujPngc2lD3G7VURki5AmpYqiKZau85HZAe1t
 vHI9/nzqwEwQkOR//MKm+Px7DOU8l/4qeOxv+rBhse22g/JLGtNOnGjVXIzCvRxEmh
 j14VW3RTe/T9g==
Message-ID: <sashiko-outbox-269070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214162845.961970-7-ruijing.dong@amd.com>
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:57:18 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/amdgpu: sleep in atomic context in nve_v0_5_ring_doorbell()
- [Medium] drm/amdgpu: nve_v0_5_full_gate() calls stop with released
  slices off
- [Medium] drm/amdgpu: nve_v0_5_stop_all() ignores slice power-on
  failure
- [Medium] drm/amdgpu: double-free and WB slot 0 corruption in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: NVE resets race with direct IB tests and PCI
  error recovery
- [Medium] drm/amdgpu: nve_v0_5_cold_init() races with peer ring emit
  after ungate fail
- [Medium] drm/amdgpu: nve_v0_5_hw_fini() races with in-flight drm_sched
  jobs
- [Low] drm/amdgpu: missing little-endian conversions in NVE DMA
  firmware structs
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
  queues_up
- [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after
  -ETIMEDOUT
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
--

commit 2be0a47182bb1ba4223d5f6cf0572a4d316fae41
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, covering power
gating, reset sequencing, firmware command queue helpers, ring functions,
and per-engine IB tests. It also registers the NVE IP block type and
interrupt client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..dab0dfa1f0cff
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
> @@ -0,0 +1,2066 @@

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

[Severity: Low]
Should the DMA-shared firmware control structs use explicit little-endian
types and conversions?

The IB test helpers in this file use __le32 and cpu_to_le32(), whereas
struct nve_sched_cmd_ring_ctx, struct nve_sched_cmd, struct nve_cmd_buffer,
the 64-bit completion fence in nve_wait_cmd_completion(), and struct
amdgpu_nve_fw_log are read and written in host byte order. On big-endian
hosts, those fields will be byte-swapped relative to PSP and NVE firmware,
breaking initialization, command completion, and ring pointer updates.

> +
> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;
> +	if (ring->wptr_cpu_addr)
> +		*ring->wptr_cpu_addr =3D 0;
> +	amdgpu_ring_clear_ring(ring);
> +}

[Severity: Low]
Can resetting ring->wptr and ring->wptr_old across all active queues here
race with a peer queue entering amdgpu_ring_alloc()?

CPU0 (ring q1)                    CPU1 (ring q2)
amdgpu_nve_ring_begin_use()
  mutex_lock(&vinst->reset_mutex)
  nve_v0_5_cold_init()
    nve_v0_5_init_inst_ctx()
      nve_v0_5_init_ring_ctx(q2)
                                  amdgpu_ib_schedule()
                                    amdgpu_ring_alloc()
        ring->wptr =3D 0;               ring->wptr_old =3D ring->wptr; <-- =
race
        ring->wptr_old =3D 0;
                                      ring->funcs->begin_use()

Because each NVE queue has its own drm_gpu_scheduler workqueue, a peer
queue waking an idle-gated NVE 0.5.1 instance writes ring->wptr and
ring->wptr_old while another queue reads ring->wptr and writes
ring->wptr_old before begin_use() acquires vinst->reset_mutex. This is a
KCSAN data race, though wptr_old is unused on NVE rings and packet writes
do not start until after begin_use().

[ ... ]

> +		r =3D amdgpu_nve_sw_init(adev, i);
> +		if (r)
> +			goto err_fini;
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
> +			if (r) {
> +				amdgpu_nve_sw_fini(adev, i);
> +				goto err_fini;
> +			}
> +		}

[Severity: Medium]
Can calling amdgpu_nve_sw_fini(adev, i) on amdgpu_ring_init() failure
double-free ring->ring_backup and corrupt writeback slot 0?

amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] before
allocating writeback slots, ring->ring_backup, and the ring BO, so
amdgpu_ring_fini()'s guard does not skip the failed ring. If
amdgpu_bo_create_kernel() fails, amdgpu_ring_init() frees ring->ring_backup
without setting it to NULL, causing amdgpu_ring_fini() to free it a second
time; if an earlier step fails, amdgpu_ring_fini() calls amdgpu_wb_free()
with zero offsets, clearing bit 0 of adev->wb.used.

In addition, amdgpu_nve_setup_ucode(adev, i) publishes adev->nve.fw into
adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw before ring init, so releasing
adev->nve.fw in amdgpu_nve_sw_fini(adev, 0) leaves a dangling firmware
pointer there.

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
Should nve_v0_5_start_subsystem() and nve_v0_5_start_boot_sequence() stop
issuing commands once -ETIMEDOUT indicates the command queue is hung?

Unlike nve_v0_5_stop(), which sets dead on -ETIMEDOUT, this path still
submits HW_INIT after ENABLE_LOG times out and continues iterating over the
remaining subsystems. Because every multi-subsystem caller aborts and
powers off the instance on error, a hung command queue stacks 3 seconds of
synchronous waits (or up to 6 seconds with amdgpu_nvefw_log enabled) under
vinst->reset_mutex.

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

[Severity: Medium]
Can nve_v0_5_full_gate() call nve_v0_5_stop() while engine slices
previously turned off by amdgpu_nve_pg_release() are still unclocked?

On NVE 0.5.1, when one slice (AMD_NVE_SLICE_DEC or AMD_NVE_SLICE_ENC) idles
first, amdgpu_nve_idle_release() powers it off while leaving its bits set
in vinst->subsys_up and vinst->queues_up. When the remaining slice later
idles, nve_v0_5_set_pg_state_full() enters nve_v0_5_full_gate() directly
without powering AMD_NVE_SLICE_ALL back on (unlike nve_v0_5_stop_all()).

Issuing DISABLE_LOG or REMOVE_QUEUE for an unclocked slice stalls for
1000 ms while holding vinst->reset_mutex and adev->reset_domain->sem, and
sets dead =3D true to skip teardown of the remaining subsystems.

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
Can nve_v0_5_cold_init() wipe a peer ring that is still emitting a frame
after a failed ungate?

CPU0 (ring q1)                    CPU1 (ring q2)
amdgpu_nve_ring_begin_use()
  set_pg_state(UNGATE, BIT(q1))
    fails -> cur_state =3D GATE
  unlock(&vinst->reset_mutex)
  return; /* void */
amdgpu_ib_schedule()
  writes packets to ring[q1]
                                  amdgpu_nve_ring_begin_use()
                                    lock(&vinst->reset_mutex)
                                    nve_v0_5_cold_init()
                                      memset_io(context)
                                      nve_v0_5_init_ring_ctx(q1) <-- wipes =
q1
  nve_v0_5_close_frame() <-- WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW)
                                    nve_v0_5_start()
                                    cur_state =3D UNGATE
  nve_v0_5_ring_set_wptr() <-- rings doorbell on torn frame

Because begin_use() returns void on ungate failure, amdgpu_ib_schedule()
continues writing to ring q1 without holding vinst->reset_mutex while a
concurrent submission on ring q2 sees cur_state =3D=3D AMD_PG_STATE_GATE and
rebuilds the instance context across all queues. On NVE 0.5.0 this can ring
a live doorbell on a torn frame; on NVE 0.5.1 it can leave a non-zero
ring_ctx->wptr over a torn frame for a later nve_add_queue().

[ ... ]

> +static int nve_v0_5_set_pg_state_clk_only(struct amdgpu_nve_inst *vinst,
> +					  enum amd_powergating_state state,
> +					  uint32_t queues)
> +{

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Should nve_v0_5_set_pg_state_clk_only() check whether the requested queues
are present in vinst->queues_up when ungated, like
nve_v0_5_set_pg_state_full() does?

If nve_v0_5_reset_queue() fails after clearing BIT(q) from vinst->queues_up,
cur_state remains AMD_PG_STATE_UNGATE. A concurrent direct IB submission
entering amdgpu_nve_ring_begin_use() before the fallback instance reset
then gets 0 here and submits to a queue not registered with firmware,
causing that IB to time out.

[ ... ]

> +	spin_lock_irqsave(&vinst->doorbell_lock, flags);
> +	val =3D RREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off);
> +	WREG32_SOC15_OFFSET(NVE, inst, mmNVE_SCHED_DOORBELL_SET, off,
> +			    val | mask);
> +	spin_unlock_irqrestore(&vinst->doorbell_lock, flags);

[Severity: High]
Can RREG32_SOC15_OFFSET() and WREG32_SOC15_OFFSET() sleep here while
holding vinst->doorbell_lock with IRQs disabled?

These macros pass acc_flags =3D 0 without AMDGPU_REGS_NO_KIQ. Under
amdgpu_sriov_runtime(adev), amdgpu_device_rreg() and amdgpu_device_wreg()
route them to amdgpu_kiq_rreg()/wreg(), which either acquires
mes->mutex_hidden via amdgpu_mes_rreg()/wreg() or hits might_sleep() and
msleep() in the KIQ polling path.

Because vinst->doorbell_lock is only taken from process or workqueue
context via nve_v0_5_ring_set_wptr(), using a mutex or NO_KIQ direct MMIO
accessors would avoid sleeping in atomic context.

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

[ ... ]

> +unlock:
> +	if (!r) {
> +		for (j =3D 0; j < NVE_QUEUE_TYPE__MAX; j++) {
> +			if (nve_v0_5_queue_active(j))
> +				drm_sched_wqueue_start(&vinst->ring[j].sched);
> +		}
> +	}

[ ... ]

> +	r =3D nve_reset_engine(vinst, amdgpu_nve_queue_info[q].reset_target);
> +	if (r)
> +		return r;
> +
> +	WRITE_ONCE(vinst->queues_up, vinst->queues_up & ~BIT(q));
> +	r =3D nve_v0_5_remove_queue(vinst, q);
> +	if (r)
> +		return r;
> +
> +	nve_v0_5_init_ring_ctx(vinst, q);
> +	r =3D nve_add_queue(vinst, q, 0);
> +	if (r)
> +		return r;
> +	WRITE_ONCE(vinst->queues_up, vinst->queues_up | BIT(q));
> +
> +	amdgpu_fence_driver_force_completion(ring, guilty);
> +
> +	return nve_v0_5_validate_queue(ring);

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with
concurrent direct IB tests and PCI error recovery?

CPU0 (amdgpu_job_timedout)        CPU1 (amdgpu_debugfs_test_ib_show)
                                  down_write(&adev->reset_domain->sem)
                                  drm_sched_wqueue_stop(...)
                                  amdgpu_ib_ring_tests()
                                    amdgpu_nve_ring_begin_use()
                                      /* fast path, submit_cnt++ */
nve_v0_5_reset_instance()
  mutex_lock(&vinst->reset_mutex)
  WRITE_ONCE(vinst->gated, true)
  pg_power_switch_off(SLICE_ALL)
  nve_v0_5_cold_init()            amdgpu_ib_schedule()
    memset_io(context)              writes ring & ring_ctx <-- data race
                                    nve_v0_5_ring_set_wptr()
                                      sees cur_state =3D=3D UNGATE
                                      rings doorbell <-- slices off
  ...
  drm_sched_wqueue_start(...)     <-- unparks schedulers under write sem

amdgpu_job_timedout() invokes amdgpu_ring_reset() without holding
adev->reset_domain->sem, and drm_sched_wqueue_stop() does not wait for an
already-running work_tdr. nve_v0_5_reset_instance() powers off slices and
clears rings without draining vinst->submit_cnt[] or clearing cur_state,
reopens the lockless begin_use() fast path before force-completion and
validation finish, and unparks all active schedulers regardless of
sched.ready while reset_domain->sem is write-locked.

Similarly, nve_v0_5_reset_queue() leaves BIT(q) set during
nve_reset_engine() and restores it before force-completion and validation
without draining submit_cnt[q], and nve_v0_5_resume()/nve_v0_5_hw_init() do
not hold vinst->reset_mutex, allowing PCI slot reset recovery to race with
an in-flight timeout reset.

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
Should nve_v0_5_stop_all() skip nve_v0_5_stop() and preserve the error when
amdgpu_nve_pg_power_switch_on() fails?

Right now the power-on error is discarded when r is overwritten by
nve_v0_5_full_gate(vinst). On clock-only-gated NVE 0.5.0 (where
AMD_NVE_SLICE_BASE is powered off while vinst->subsys_up stays non-zero),
falling through into nve_v0_5_stop() accesses unclocked registers, trips
WARN_ON_ONCE(!(READ_ONCE(adev->nve.pg.slices) & AMD_NVE_SLICE_BASE)) in
nve_submit_cmd(), and stalls for NVE_WAIT_COMPLETION (1000 ms).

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
Can nve_v0_5_hw_fini() power off NVE and allow MMIO unmapping while an
in-flight drm_sched job is still submitting on an NVE ring?

CPU0 (amdgpu_pci_remove)          CPU1 (drm_sched_run_job_work)
drm_dev_unplug()
amdgpu_device_fini_hw()
  amdgpu_fence_driver_hw_fini()
    force_completion()            amdgpu_job_run()
                                    amdgpu_ib_schedule()
                                      /* passes ring->sched.ready check */
                                      amdgpu_nve_ring_begin_use()
                                        /* fast path, no reset_mutex */
  nve_v0_5_hw_fini()
    set_rings_ready(false)
    nve_v0_5_stop_all()
  amdgpu_device_unmap_mmio()
    adev->rmmio =3D NULL;
                                      nve_v0_5_ring_set_wptr()
                                        nve_v0_5_ring_doorbell()
                                          RREG32_SOC15_OFFSET() <-- NULL de=
ref

amdgpu_fence_driver_hw_fini() force-completes fences before
nve_v0_5_hw_fini() runs, which can wake drm_sched_run_job_work for queued
jobs. Because nve_v0_5_hw_fini() does not stop the scheduler workqueues or
drain vinst->submit_cnt[], a job already past the sched.ready check can
reach nve_v0_5_ring_set_wptr() after adev->rmmio has been unmapped and
NULLed on hot-unplug, or power slices back on via the unlocked slice check
in amdgpu_nve_ring_begin_use() (or nve_v0_5_set_pg_state_clk_only() on NVE
0.5.0).

Even when nve_v0_5_stop_all() wins reset_mutex and begin_use() fails,
amdgpu_nve_ring_end_use() still re-arms vinst->idle_work after
nve_v0_5_stop_all() canceled it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214162845.9619=
70-1-ruijing.dong@amd.com?part=3D6
