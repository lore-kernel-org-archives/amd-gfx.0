Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9020E606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 22:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETWMwYrk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DA08112CB3;
	Wed, 16 Dec 2026 22:55:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8988F112CB0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 22:55:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 65B8A45C67;
 Wed, 16 Dec 2026 22:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350951F00936;
 Wed, 16 Dec 2026 22:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461715;
 bh=74Cn6SpVLVK7Y2qD1RvBhRSmzJMbgUEbCtRBbNc3KFE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ETWMwYrkFaHXJIXeQRKjoOhUpB8+IyLAoVz9xXR45K0tMxiOlUpun8m6PaH8MlB41
 PKS405Jw4Ze5AQiBtnk9o0BRpzNgdFMoCQCiSqS6C0nw6DrXhs+L0+gWLkdaaC9Fz9
 C53FKxesl1IumQcJYvTmQJPULNWvkqPMw/6SeknhSortL2cTs6AND5IxkXa8GGXXvJ
 GMqBHiL1sAH9qiRyHYa8sJLLq7HLrp7bIITSEnkX2Ql9oDsk0FDD22C20pf7WP0AkT
 ohZeDzaJtqclK1JcWPqJN03sSbxwvBB45e+CqsbynoI0HoG7BCvlNsdQwODcmKY0zP
 UEYBLZ5CLKXlA==
Message-ID: <sashiko-outbox-274142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216222949.615093-7-ruijing.dong@amd.com>
References: <20261216222949.615093-1-ruijing.dong@amd.com>
 <20261216222949.615093-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:55:14 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() races with peer
  rings on wake
- [Medium] drm/amdgpu: NVE ring/instance resets race with debugfs
  test_ib and PCI AER
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  AB-BA deadlock
- [Medium] drm/amdgpu: NVE v0.5 lacks SR-IOV VF guard and reset/reinit
  handling
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips starting
  missing queues
--

commit 14fa1f91a983508ac0497ac57313e2e3797a4549
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power-gati=
ng
and reset sequencing, per-engine ring functions, scheduler command queue
helpers, and decode, JPEG, encode, and VPP IB tests. It also registers
AMD_IP_BLOCK_TYPE_NVE and wires NVE rings into the multimedia IB test
timeout path.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..d27c0429c8771
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +static int nve_v0_5_early_init(struct amdgpu_ip_block *ip_block)
> +{
> +	struct amdgpu_device *adev =3D ip_block->adev;
> +	int i, r;
> +
> +	if (adev->firmware.load_type !=3D AMDGPU_FW_LOAD_PSP) {
> +		dev_warn(adev->dev, "NVE needs PSP firmware loading, disabled\n");
> +		adev->nve.num_inst =3D 0;
> +		return -ENOENT;
> +	}

[Severity: Medium]
Should NVE v0.5 be disabled on SR-IOV VFs until VF lifecycle and reset
handling are wired up?

On an SR-IOV VF with MP0 15.0.3, amdgpu_virt_fw_load_skip_check() skips
loading AMDGPU_UCODE_ID_NVE, yet nve_v0_5_hw_init() still runs and submits
AMDGPU_UCODE_ID_NVE_POST_LOAD via psp_execute_ip_fw_load(), which fails VF
probe if the host has not loaded NVE firmware.

Even if NVE initializes on a VF, amdgpu_device_ip_reinit_late_sriov() omits
AMD_IP_BLOCK_TYPE_NVE from ip_order[], so a VF FLR skips re-initializing NVE
and leaves amdgpu_ib_ring_tests() submitting to unbooted hardware (and even
if added, nve_v0_5_hw_init() does not clear stale subsys_up or queues_up
before calling nve_v0_5_start()).

In addition, nve_v0_5_sw_init() sets AMDGPU_RESET_TYPE_PER_QUEUE without
checking !amdgpu_sriov_vf(adev), attempting local queue resets instead of
escalating to VF FLR. If SR-IOV VF support is out of scope here, returning
-ENOENT in nve_v0_5_early_init() when amdgpu_sriov_vf(adev) is true would
avoid exposing an incomplete VF path.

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
deadlock on the dma_fence signaling path?

When an NVE queue wakes from full power-gating inside
drm_sched_run_job_work(), amdgpu_nve_ring_begin_use() calls
nve_v0_5_set_pg_state_full() -> nve_v0_5_start() -> nve_psp_post_load() ->
psp_execute_ip_fw_load() -> acquire_psp_cmd_buf(), taking adev->psp.mutex
while the job's dma_fence is already published. Elsewhere in amdgpu_psp.c,
amdgpu_psp_vbflash_write() and psp_read_spirom_debugfs_open() hold
adev->psp.mutex across GFP_KERNEL allocations and TTM BO creation that can
enter direct reclaim or eviction and wait on that NVE dma_fence:

CPU0                              CPU1
----                              ----
lock(&adev->psp.mutex)
                                  drm_sched_run_job_work()
kvmalloc(..., GFP_KERNEL)
  reclaim / TTM eviction
  wait on NVE dma_fence
                                  lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: amdgpu_psp_vbflash_write() -> kvmalloc(..., GFP_KERNEL)
CPU1: drm_sched_run_job_work() -> ... -> amdgpu_nve_ring_begin_use()
      -> nve_v0_5_set_pg_state_full() -> ... -> nve_psp_post_load()
      -> psp_execute_ip_fw_load() -> acquire_psp_cmd_buf()

[ ... ]

> +static int nve_v0_5_set_pg_state_clk_only(struct amdgpu_nve_inst *vinst,
> +					  enum amd_powergating_state state,
> +					  uint32_t queues)
> +{
> +	int r;
> +
> +	lockdep_assert_held(&vinst->reset_mutex);
> +
> +	if (state =3D=3D AMD_PG_STATE_GATE) {
> +		if (vinst->cur_state =3D=3D AMD_PG_STATE_GATE)
> +			return 0;
> +
> +		r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);
> +		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
> +
> +		return r;
> +	}
> +
> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE) {
> +		if (!(queues & ~vinst->queues_up))
> +			return 0;
> +
> +		return nve_v0_5_start(vinst, queues);
> +	}
> +
> +	/* After a failed reset nothing is booted: add every queue again. */
> +	if (!vinst->subsys_up)
> +		return nve_v0_5_set_pg_state_full(vinst, state, NVE_V0_5_ACTIVE_QUEUES=
);

[Severity: Medium]
Does passing NVE_V0_5_ACTIVE_QUEUES here race with concurrent submissions on
peer NVE rings?

Each active NVE queue runs on its own drm_gpu_scheduler workqueue without
holding vinst->reset_mutex. When !vinst->subsys_up (for example after a
failed instance reset), waking one queue calls nve_v0_5_add_queues() for
every active queue, which runs nve_v0_5_init_ring_ctx() to zero ring->wptr,
ring->wptr_old, rb_frame_start_wptr[q], and ring->ring[] while peer
schedulers are still active.

If a peer queue q1 previously failed to ungate in amdgpu_nve_ring_begin_use=
()
(which returns void and lets amdgpu_ib_schedule() continue), a concurrent
wake on q2 wipes q1's ring mid-frame, tripping WARN_ON_ONCE(total_dw >
NVE_RB_ALIGN_DW) in nve_v0_5_close_frame() and letting q1 ring the hardware
doorbell on a torn frame:

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_ring_alloc(ring[q1])
  amdgpu_nve_ring_begin_use()
    set_pg_state() fails
    unlock(reset_mutex)
  amdgpu_ib_schedule()
    ring_ib_begin()
                                  amdgpu_nve_ring_begin_use()
                                    lock(reset_mutex)
                                    nve_v0_5_set_pg_state_clk_only()
                                      nve_v0_5_set_pg_state_full()
                                        nve_v0_5_init_ring_ctx(q1)
                                          ring->wptr =3D 0;
                                          amdgpu_ring_clear_ring()
                                        cur_state =3D AMD_PG_STATE_UNGATE
    nve_v0_5_close_frame()        <-- torn frame / WARN_ON_ONCE
    nve_v0_5_ring_set_wptr()      <-- rings live doorbell

Even without a prior ungate failure, amdgpu_ring_alloc() reads ring->wptr
and writes ring->wptr_old before calling begin_use(), causing a data race
with nve_v0_5_init_ring_ctx() zeroing them on the peer ring. Passing queues
instead of NVE_V0_5_ACTIVE_QUEUES would avoid reinitializing active peer
rings.

> +
> +	r =3D amdgpu_nve_pg_power_switch_on(vinst, nve_queues_to_slices(queues)=
);
> +	if (r)
> +		return r;
> +
> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
> +
> +	return 0;
> +}

[Severity: Low]
Can this ungate path return 0 without starting a queue missing from
vinst->queues_up?

When cur_state is AMD_PG_STATE_GATE with subsys_up non-zero, this path powe=
rs
the slices on and returns 0 without checking (queues & ~vinst->queues_up) or
calling nve_v0_5_start(). If nve_v0_5_reset_queue() clears BIT(q) in
vinst->queues_up and fails, and idle_work clock-gates the instance before
nve_v0_5_reset_instance() acquires reset_mutex, a concurrent
amdgpu_nve_ring_begin_use() on queue q receives 0 here, clears vinst->gated,
and submits to an unregistered queue, causing the submission to time out.

[ ... ]

> +	mutex_lock(&vinst->reset_mutex);
> +
> +	/* Jobs that bypass the schedulers wait on reset_mutex until the queues=
 are back. */
> +	WRITE_ONCE(vinst->gated, true);
> +	scoped_guard(mutex, &vinst->doorbell_lock)
> +		WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_GATE);
> +
> +	r =3D amdgpu_nve_pg_power_switch_off(vinst, AMD_NVE_SLICE_ALL);

[ ... ]

> +	/* The queue tests below go through begin_use: take its fast path. */
> +	WRITE_ONCE(vinst->cur_state, AMD_PG_STATE_UNGATE);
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

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with debugfs
amdgpu_test_ib and PCI AER because neither acquires adev->reset_domain->sem
or drains in-flight direct submissions?

amdgpu_job_timedout() invokes amdgpu_ring_reset() without holding
adev->reset_domain->sem. Meanwhile, amdgpu_debugfs_test_ib_show() and
amdgpu_pci_error_detected() run outside reset_domain->wq under
down_write(&adev->reset_domain->sem), stop all schedulers (which does not
cancel an already-running work_tdr), and in debugfs submit direct IBs onto
NVE rings bypassing the schedulers:

CPU0 (amdgpu_job_timedout)        CPU1 (amdgpu_debugfs_test_ib_show)
                                  down_write(&reset_domain->sem)
                                  drm_sched_wqueue_stop()
                                  amdgpu_nve_ring_begin_use()
                                    fast path: queue_ready() =3D=3D true
nve_v0_5_reset_instance()
  lock(reset_mutex)
  vinst->gated =3D true
  pg_power_switch_off()
                                    pg_power_switch_on()  <-- re-powers
                                      (outside reset_mutex)   mid-reset
  nve_v0_5_cold_init()
    zeroes context BO
  nve_v0_5_init_ring_ctx()
                                  amdgpu_ib_schedule()    <-- corrupts
                                    writes ring/ring_ctx      ring state

nve_v0_5_reset_instance() also reopens the lockless begin_use() fast path by
clearing vinst->gated before nve_v0_5_validate_queue() finishes, and
nve_v0_5_reset_queue() similarly skips draining submit_cnt[q] and restores
BIT(q) in queues_up before validation, letting a concurrent direct IB mutate
the ring alongside validation or abort.

On success, nve_v0_5_reset_instance() also calls drm_sched_wqueue_start()
unconditionally without holding adev->reset_domain->sem, prematurely
unparking NVE schedulers while debugfs test_ib or PCI AER expects all
schedulers to remain stopped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216222949.6150=
93-1-ruijing.dong@amd.com?part=3D6
