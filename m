Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDF5606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 17:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dqaiz7aJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D241A1120E8;
	Tue, 15 Dec 2026 17:01:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 444FE1120E8
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 17:01:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D706943D30;
 Tue, 15 Dec 2026 17:01:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5821F00936;
 Tue, 15 Dec 2026 17:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354095;
 bh=OkJEXVjXiQehnzhM0LXTTvszSV8MUTGjs0LY8/LNEKw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Dqaiz7aJHgXGWuqhxCcKpHYNb0gOXaN7cTh0q5LXKkWygy6z3IOFIRKxDtFWGji7t
 Mfkwj0Od6L7Zzjp/4pSvUCZuqyBedBNKTE7bEpt/4aahQ06JYNkU+9egbUoIpFgfxj
 Zgqh9KmIYZOAzm2ia1RjB+m7X2ab2uTvpLGutr3dDJhsoBbq+j6ygWsEnZ1Cj64a2D
 kpIpbxuT77IugjORJm2HFwKd+Il+m1Gn+Sn0JN/m4liMVgBCMB1zHa23bIn6NyIzgs
 X4d9jmeukb8j2IJnqufsKmQYAfSPjQLDYMULPCe6/8PX9FKGj0qmlS6vnVEeeDVBK/
 8KoD2Btm2aTZg==
Message-ID: <sashiko-outbox-271126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/9] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261215163457.2543856-7-ruijing.dong@amd.com>
References: <20261215163457.2543856-1-ruijing.dong@amd.com>
 <20261215163457.2543856-7-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:01:35 +0000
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

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE in
  amdgpu_device_ip_reinit_late_sriov()
- [Medium] drm/amdgpu: nve_v0_5_stop() runs unclocked MMIO and cmds
  after power-on fail
- [Medium] drm/amdgpu: double-free and WB slot 0 corruption in
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: missing idle_work sync cancel in
  nve_v0_5_early_fini()
- [Medium] drm/amdgpu: NVE reset races and reset_mutex deadlock on
  PCI/debugfs
- [Medium] drm/amdgpu: in-flight job and doorbell MMIO races during NVE
  gate/fini
- [Medium] drm/amdgpu: nve_v0_5_cold_init() wipes peer ring after ungate
  failure
- [Low] drm/amdgpu: missing firmware size bounds check in
  amdgpu_nve_early_init()
- [Low] drm/amdgpu: nve_add_cmd_header() leaves stale union bytes in
  reused cmd slots
- [Low] drm/amdgpu: nve_v0_5_resume() leaves sched.ready true on
  cold_init() failure
- [Low] drm/amdgpu: missing U32_MAX check in nve_check_cmdq_errors()
- [Low] drm/amdgpu: session leak on DESTROY fail in
  nve_v0_5_dss_ring_test_ib()
- [Low] drm/amdgpu: data race on ring wptr/wptr_old in
  nve_v0_5_init_ring_ctx()
- [Low] drm/amdgpu: coarse 1-2 ms polling sleeps in NVE firmware wait
  helpers
- [Low] drm/amdgpu: uncached VRAM reads and mutex MMIO RMW per NVE ring
  commit
- [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
  vinst->queues_up
- [Low] drm/amdgpu: missing little-endian conversions in NVE v0.5
  firmware DMA structs
- [Low] drm/amdgpu: duplicate SOC15_IH_CLIENTID_NVE alias instead of SOC
  v2.1 ID
--

commit bcb67cf83aaaa0102ba002a691b7ee073a0be1c2
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation (power-gating and
reset sequencing, ring buffer and firmware command queue helpers, and
decode/JPEG/encode/VPP IB tests) and registers the NVE IP block type and
IH client ID.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 557292ea265f7..ab743ce04344e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -2697,6 +2697,7 @@ int amdgpu_device_set_cg_state(struct amdgpu_device=
 *adev,
>  		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_VCE &&
>  		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_VCN &&
>  		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_JPEG &&
> +		    adev->ip_blocks[i].version->type !=3D AMD_IP_BLOCK_TYPE_NVE &&
>  		    adev->ip_blocks[i].version->funcs->set_clockgating_state) {
>  			/* enable clockgating to save power */
>  			r =3D adev->ip_blocks[i].version->funcs->set_clockgating_state(&adev-=
>ip_blocks[i],

[Severity: Medium]
Does amdgpu_device_ip_reinit_late_sriov() also need AMD_IP_BLOCK_TYPE_NVE in
its ip_order[] table?

During SR-IOV VF reset, amdgpu_device_ip_reinit_early_sriov() clears
block->status.hw for every IP block, and amdgpu_device_ip_reinit_late_sriov=
()
only re-initializes the types listed in ip_order[] (SMC through JPEG).
Without NVE in that list, nve_v0_5_hw_init() never runs after a VF reset, so
amdgpu_ib_ring_tests() runs against unbooted NVE hardware (since sched.ready
stays true on SR-IOV) and later suspend/hw_fini passes skip NVE while
status.hw remains false.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..ac8a67dbfd9f7
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

[ ... ]

> +	for (i =3D 0; i < adev->nve.num_inst; ++i) {
> +		adev->nve.inst[i].num_rings =3D NVE_QUEUE_TYPE__MAX;
> +		r =3D amdgpu_nve_early_init(adev, i);
> +		if (r)
> +			return r;
> +	}

[Severity: Low]
Does amdgpu_nve_early_init() validate adev->nve.fw->size before casting
adev->nve.fw->data to struct nve_firmware_header_v1_0?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes)
without checking a minimum header size.  A truncated firmware image whose
size_bytes matches its short length passes validation and causes an
out-of-bounds read past fw->data when amdgpu_nve_early_init() reads the
common and v1.0 NVE headers.

[ ... ]

> +static void nve_v0_5_init_ring_ctx(struct amdgpu_nve_inst *nve,
> +				   enum nve_queue_type q)
> +{
> +	struct amdgpu_ring *ring =3D &nve->ring[q];

[ ... ]

> +	ring->wptr =3D 0;
> +	ring->wptr_old =3D 0;
> +	if (ring->wptr_cpu_addr)
> +		*ring->wptr_cpu_addr =3D 0;
> +	amdgpu_ring_clear_ring(ring);
> +}

[Severity: Low]
Can this race with a peer NVE ring entering amdgpu_ring_alloc() during a
multi-queue wake-up?

Each active NVE queue runs on its own scheduler workqueue.  When queue q1
wakes a gated instance via nve_v0_5_set_pg_state_full() ->
nve_v0_5_cold_init() -> nve_v0_5_init_inst_ctx(), it resets every active
peer ring while queue q2 can enter amdgpu_ring_alloc() before begin_use()
acquires vinst->reset_mutex:

CPU0 (queue q1)                   CPU1 (queue q2)
nve_v0_5_set_pg_state_full()
  nve_v0_5_cold_init()
    nve_v0_5_init_ring_ctx(q2)    amdgpu_ring_alloc(&ring[q2], ...)
      ring->wptr =3D 0;               ring->wptr_old =3D ring->wptr; <-- da=
ta race
      ring->wptr_old =3D 0;           ring->funcs->begin_use(ring)

That produces a KCSAN data race on ring->wptr and ring->wptr_old, and would
leave wptr_old stale if amdgpu_ring_undo() is ever called on an NVE ring.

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
If amdgpu_ring_init() fails for queue q, can calling
amdgpu_nve_sw_fini(adev, i) double free ring->ring_backup and corrupt
writeback slot 0?

amdgpu_ring_init() sets ring->adev and adev->rings[ring->idx] before
allocating writeback slots, ring->ring_backup, and the ring BO, so
amdgpu_ring_fini() does not skip the failed ring.  When
amdgpu_bo_create_kernel() fails, amdgpu_ring_init() frees ring->ring_backup
without clearing the pointer, so amdgpu_nve_sw_fini() -> amdgpu_ring_fini()
double frees ring->ring_backup.  If an earlier step in amdgpu_ring_init()
fails, unallocated *_offs fields remain 0 and amdgpu_ring_fini() calls
amdgpu_wb_free(adev, 0), clearing a WB slot owned by another ring.

In addition, calling amdgpu_nve_setup_ucode() before the ring loop leaves a
dangling pointer in adev->firmware.ucode[AMDGPU_UCODE_ID_NVE].fw after
amdgpu_nve_sw_fini(adev, 0) releases adev->nve.fw.

[ ... ]

> +static struct nve_sched_cmd *
> +nve_add_cmd_header(struct amdgpu_nve_inst *vinst, uint32_t command)
> +{
> +	struct amdgpu_nve_cmd_ring *ctrl =3D &vinst->cmd_ring_ctrl;
> +	struct nve_sched_cmd *pcmd =3D (struct nve_sched_cmd *)ctrl->buf_cpu_ad=
dr +
> +				     ctrl->wptr;
> +
> +	pcmd->header =3D
> +		((command & NVE_CMD_HDR_TYPE__MASK) << NVE_CMD_HDR_TYPE__SHIFT) |
> +		((NVE_FIRMWARE_VERSION_MAJOR & NVE_CMD_HDR_MAJOR__MASK) <<
> +		 NVE_CMD_HDR_MAJOR__SHIFT) |
> +		((NVE_FIRMWARE_VERSION_MINOR & NVE_CMD_HDR_MINOR__MASK) <<
> +		 NVE_CMD_HDR_MINOR__SHIFT);
> +
> +	return pcmd;
> +}

[Severity: Low]
Should nve_add_cmd_header() zero *pcmd before writing pcmd->header?

ctrl->wptr wraps every AMDGPU_NVE_SCHED_QUEUE_SIZE (8) commands, which
happens during boot with logging enabled or during boot followed by a reset
or stop.  Without zeroing the reused slot, smaller commands such as HW_INIT,
DISABLE_LOG, or RESET_ENGINE leave stale payload bytes from earlier commands
in the remaining bytes of the union.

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
Is nve_check_cmdq_errors() missing a status1 =3D=3D U32_MAX check like the =
other
MMIO status helpers?

On a PCIe disconnect, status1 reads all ones, matching every bit in
NVE_SCHED_CMDQ_STATUS1_ERROR_MASK, so nve_decode_cmdq_error() logs three
misleading firmware error messages and returns -EINVAL instead of -EIO.
Because nve_v0_5_stop() only sets dead =3D true on -ETIMEDOUT, a mid-stop
disconnect also keeps issuing remaining commands to the dead device.

[ ... ]

> +	while (READ_ONCE(*fence_addr) < fence_value) {
> +		r =3D nve_check_cmdq_errors(vinst);
> +		if (r)
> +			return r;
> +
> +		if (time_after(jiffies, deadline))
> +			return nve_wait_cmd_timeout(vinst, fence_addr,
> +						    fence_value, t_start);
> +
> +		usleep_range(1000, 2000);
> +	}

[Severity: Low]
Does polling with usleep_range(1000, 2000) add avoidable millisecond stalls
to every scheduler firmware command?

nve_wait_cmd_completion() checks *fence_addr immediately after
nve_submit_cmd() writes mmNVE_SCHED_CMDQ_WPTR, so the first poll misses and
sleeps 1-2 ms unconditionally.  Combined with the same 1-2 ms sleep in
nve_init_cmd_queue() and nve_wait_sss_boot(), a full PG ungate on NVE 0.5.1
stalls at least 4-8 ms under vinst->reset_mutex on the submission path, and
boot or instance reset chains 9-12 waits.

Also, nve_init_cmd_queue() and nve_wait_sss_log_status() use a timeout =3D =
1000
countdown with usleep_range(1000, 2000), stalling up to ~2 seconds on timeo=
ut
instead of using a jiffies deadline.  A short initial poll or backoff would
avoid turning microsecond firmware responses into millisecond sleeps.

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
Can an in-flight job access mmNVE_SCHED_DOORBELL_SET after NVE slices are
powered off or adev->rmmio is unmapped during nve_v0_5_hw_fini()?

nve_v0_5_ring_doorbell() checks vinst->cur_state under doorbell_lock, but
both nve_v0_5_full_gate() and nve_v0_5_set_pg_state_clk_only() power off all
slices before updating cur_state and without taking doorbell_lock.  In
addition, nve_v0_5_hw_fini() clears sched.ready without stopping the DRM
scheduler workqueues or draining submit_cnt[], and nve_v0_5_stop_all() only
sets vinst->gated =3D true after nve_v0_5_full_gate() returns:

CPU0 (teardown)                   CPU1 (in-flight job)
nve_v0_5_hw_fini()                amdgpu_ib_schedule()
  set_rings_ready(..., false)       /* already past sched.ready check */
  nve_v0_5_stop_all()               amdgpu_nve_ring_begin_use()
    nve_v0_5_full_gate()              /* gated is false: fast path */
      pg_power_switch_off(ALL)      nve_v0_5_ring_set_wptr()
                                      nve_v0_5_ring_doorbell()
                                        /* cur_state still UNGATE */
                                        RREG32_SOC15_OFFSET(...)
                                          <-- MMIO while powered off
    cur_state =3D GATE
    gated =3D true
amdgpu_device_unmap_mmio()          /* or NULL adev->rmmio oops here */

An in-flight worker can also hit the unlocked slice check in
amdgpu_nve_ring_begin_use() (or enter set_pg_state(UNGATE) after stop_all()
drops reset_mutex) and power NVE back on or re-arm idle_work in end_use()
after nve_v0_5_hw_fini().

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
Can nve_v0_5_cold_init() wipe an active peer ring while it is still emitting
a frame after a failed ungate?

amdgpu_nve_ring_begin_use() returns void, so when nve_v0_5_set_pg_state_ful=
l()
fails and leaves cur_state =3D=3D AMD_PG_STATE_GATE, the caller on queue q1
still continues through amdgpu_ib_schedule().  A concurrent submission on
peer queue q2 sees cur_state =3D=3D AMD_PG_STATE_GATE and runs
nve_v0_5_cold_init() without waiting for peer submit_cnt[] to drain:

CPU0 (queue q1)                   CPU1 (queue q2)
amdgpu_nve_ring_begin_use(q1)
  set_pg_state_full() -> err
  /* drops reset_mutex, gated=3D1 */
amdgpu_ib_schedule(q1)            amdgpu_nve_ring_begin_use(q2)
  emit_ib / write ring[q1]          nve_v0_5_cold_init()
                                      init_ring_ctx(q1) <-- wipes ring[q1]
  nve_v0_5_close_frame(q1)          cur_state =3D UNGATE
    /* torn frame / WARN_ON_ONCE */
  nve_v0_5_ring_set_wptr(q1)
    nve_v0_5_ring_doorbell()  <-- rings doorbell on torn frame

Resetting ring[q1].wptr mid-frame corrupts frame headers, can trip
WARN_ON_ONCE(total_dw > NVE_RB_ALIGN_DW) in nve_v0_5_close_frame(), and if
q2 finishes ungating before q1 commits, q1 rings a live doorbell on a torn
frame.

[ ... ]

> +	if (vinst->cur_state =3D=3D AMD_PG_STATE_UNGATE)
> +		return 0;

[Severity: Low]
Should nve_v0_5_set_pg_state_clk_only() check queues & ~vinst->queues_up
when cur_state =3D=3D AMD_PG_STATE_UNGATE, like nve_v0_5_set_pg_state_full()
does?

On NVE 0.5.0, if nve_v0_5_reset_queue() fails after clearing BIT(q) in
vinst->queues_up, it drops reset_mutex with cur_state still
AMD_PG_STATE_UNGATE.  A concurrent direct IB test from debugfs amdgpu_test_=
ib
targeting queue q then gets 0 from nve_v0_5_set_pg_state_clk_only() and
submits to an unregistered queue, causing the IB test to time out and clear
ring->sched.ready.

[ ... ]

> +static void nve_v0_5_ring_doorbell(struct amdgpu_device *adev, uint32_t =
inst,
> +				   struct nve_sched_cmd_ring_ctx *ring_ctx)
> +{
> +	struct amdgpu_nve_inst *vinst =3D &adev->nve.inst[inst];
> +	uint32_t fw_off =3D READ_ONCE(ring_ctx->enable_doorbell_offset);
> +	uint32_t mask =3D READ_ONCE(ring_ctx->enable_doorbell_mask);
> +	uint32_t off, val;

[ ... ]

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
Can enable_doorbell_offset and enable_doorbell_mask be cached in host RAM
after nve_add_queue() instead of reading them from VRAM on every ring commi=
t?

Because vinst->context.vcpu_bo prefers VRAM on dGPUs, every commit across
all four active NVE rings currently performs two uncached VRAM reads for
those static fields, an HDP flush in nve_v0_5_ring_set_wptr(), and a
synchronous MMIO (or two KIQ round-trips under SR-IOV runtime)
read-modify-write under the single shared vinst->doorbell_lock mutex.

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
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with PCI error
recovery or debugfs amdgpu_test_ib, and even self-deadlock on
vinst->reset_mutex?

amdgpu_job_timedout() invokes amdgpu_ring_reset() without holding
adev->reset_domain->sem, while amdgpu_pci_error_detected() /
amdgpu_pci_slot_reset() and amdgpu_debugfs_test_ib_show() run under
down_write(&adev->reset_domain->sem) without canceling an already-running
timeout worker.  nve_v0_5_resume() also calls nve_v0_5_cold_init() and
nve_v0_5_hw_init() without holding vinst->reset_mutex:

CPU0 (timeout reset)              CPU1 (PCI slot reset)
nve_v0_5_reset_instance()         nve_v0_5_resume()
  mutex_lock(&vinst->reset_mutex)   nve_v0_5_cold_init()
  ...                                 queues_up =3D 0
  nve_v0_5_validate_queue()
    amdgpu_nve_ring_begin_use()
      /* !queue_ready */
      mutex_lock(&vinst->reset_mutex) <-- self-deadlock

Separately, nve_v0_5_reset_instance() does not drain submit_cnt[] before
nve_v0_5_cold_init() zeroes the context BO, reopens the lockless begin_use()
fast path before force-completion and validation (allowing concurrent debug=
fs
direct IBs onto resetting rings), and calls drm_sched_wqueue_start() while
debugfs test_ib or PCI error recovery expects schedulers stopped.
nve_v0_5_reset_queue() likewise lacks reset_domain->sem and submit_cnt[q]
draining, leaves BIT(q) set across nve_reset_engine(), and restores BIT(q)
before validation.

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
If amdgpu_nve_pg_power_switch_on() fails here, doesn't falling through into
nve_v0_5_full_gate() -> nve_v0_5_stop() run unclocked MMIO and commands
while also masking the power-on error?

On failure, amdgpu_nve_pg_power_switch_on() leaves the failed slice bits
clear in adev->nve.pg.slices, yet nve_v0_5_stop_all() discards r and calls
nve_v0_5_full_gate().  Inside nve_v0_5_stop(), mmNVE_SCHED_SYS_STATUS1 is
read without checking AMD_NVE_SLICE_BASE; for NVE_SUB_SYSTEM__SSS, need
evaluates to 0 (no SSS queues are in NVE_V0_5_ACTIVE_QUEUES), bypassing the
slice guard before nve_disable_logging(); and the nve_v0_5_remove_queue()
loop submits REMOVE_QUEUE commands without checking AMD_NVE_SLICE_BASE,
tripping WARN_ON_ONCE in nve_submit_cmd() and stalling until timeout.

[ ... ]

> +	for (i =3D 0; i < adev->nve.num_inst; i++) {
> +		r =3D nve_v0_5_cold_init(&adev->nve.inst[i]);
> +		if (r)
> +			return r;
> +	}
> +
> +	return nve_v0_5_hw_init(ip_block);

[Severity: Low]
Does this early return leave ring->sched.ready true if nve_v0_5_cold_init()
fails?

nve_v0_5_suspend() keeps sched.ready set and relies on nve_v0_5_hw_init() to
clear it when resume fails.  Returning before nve_v0_5_hw_init() leaves
active rings marked ready on a gated, uninitialized instance, and because
status.hw stays false, nve_v0_5_hw_fini() will not run to clear them either.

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
If nve_v0_5_dss_build_msg() or nve_v0_5_dss_submit_msg() fails for
NVE_MSG_DESTROY, does this leak DSS session handle 0 and free session_buf
prematurely?

At error:, fence is NULL, so amdgpu_ib_free(&session_buf, NULL) immediately
returns session_buf to AMDGPU_IB_POOL_DIRECT while DSS firmware still holds
an open session referencing ctx_gpu_addr.  Pre-allocating the DESTROY IB
before submitting CREATE would avoid failing after the firmware session is
created.

[ ... ]

> +/* sw_fini releases it once sw_init has run. */
> +static int nve_v0_5_early_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	if (!ip_block->status.sw)
> +		amdgpu_ucode_release(&ip_block->adev->nve.fw);
> +
> +	return 0;
> +}

[Severity: Medium]
Should nve_v0_5_early_fini() also call
cancel_delayed_work_sync(&adev->nve.inst[i].idle_work) when
ip_block->status.sw is true, as amdgpu_vcn_early_fini() and
amdgpu_jpeg_early_fini() do?

During amdgpu_device_fini_hw(), if a peer in the reset domain is resetting
(amdgpu_in_reset() is true) or status.hw is false after suspend/reset,
nve_v0_5_hw_fini() either does not run or only performs an asynchronous
cancel_delayed_work() in amdgpu_nve_cancel_idle_work():

CPU0 (teardown)                   CPU1 (idle_work kworker)
amdgpu_device_fini_hw()           amdgpu_nve_idle_work_handler()
  nve_v0_5_early_fini()             down_read(&reset_domain->sem) /* blocks=
 */
  nve_v0_5_hw_fini()
    cancel_delayed_work() /* async */
  amdgpu_device_unmap_mmio()
                                    /* wakes up after reset_domain->sem */
                                    vinst->set_pg_state(GATE)
                                      nve_v0_5_stop() <-- MMIO on NULL rmmio

Because amdgpu_nve_sw_fini() does not run until the last DRM fd closes, an
in-flight idle_work worker can execute SMU calls and NVE MMIO after
amdgpu_device_fini_hw() has torn down hardware and unmapped adev->rmmio.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.h b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.h
> new file mode 100644
> index 0000000000000..0a0bc66ec5042
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.h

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
Should the DMA-shared firmware control structures in nve_v0_5.h use __le32 /
__le64 fields with cpu_to_le*() / le*_to_cpu() conversions?

The IB test helpers in nve_v0_5.c use __le32 and cpu_to_le32(), but struct
nve_cmd_buffer, struct nve_sched_cmd, struct nve_sched_cmd_ring_ctx, the
64-bit command completion fence, and struct amdgpu_nve_fw_log all use native
host endianness, which breaks NVE initialization and ring tracking on
big-endian hosts.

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
soc_v2_0_ih_clientid.h instead of adding a duplicate SOC15_IH_CLIENTID_NVE
alias here?

soc_v2_0_ih_clientid.h (already included by amdgpu_irq.h) defines
SOC_v2_1_IH_CLIENTID_NVE =3D 0x0c with a matching "NVE" entry in
soc_v2_0_ih_clientid_name[], whereas adding SOC15_IH_CLIENTID_NVE to enum
soc15_ih_clientid duplicates the constant and leaves
soc15_ih_clientid_name[0x0c] out of sync as "SE2SH".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215163457.2543=
856-1-ruijing.dong@amd.com?part=3D6
