Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75563606A6AC
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 02:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDAoUwtu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1806710E676;
	Fri, 18 Dec 2026 02:02:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92EE910E676
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 02:02:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4DA9740125;
 Fri, 18 Dec 2026 02:02:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8CE1F000D9;
 Fri, 18 Dec 2026 02:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797559330;
 bh=GlczADa34FqXw0x8KYM9juo2V3QNKq/sXpzU87QHzdY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QDAoUwtuOVy1FZBbx74DtU6s+dF+jY1PyPhMvdADCArvpRmL4P30VsmBJp/f6MZSo
 sIAw1OlOLvybIfOa5MPKHZdIEsOq2oKfsp4kwmgWbXeCnR52tmnl9lLC1CUIWNENg0
 ibEE1N+IrnfOX1K2Pxm96AnqZzvi9mKfA9E4gk7ED/7E7yHovdZnZGbG0V3z56T8IF
 R/2dGgkWRamU14oavJxJXfXzuFUP75UwG2cG5uysGi6t2bBNwO/xfXURXdthRuoMh8
 Mu0jj0QEo3uYedRw2Hv5RhAwyn+V7mdhBMGKV2CEPYzK0wdrbCuBavrEZgqqayD+Y9
 lkdwnbbDgk2iw==
Message-ID: <sashiko-outbox-276543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 07/10] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218012158.2695472-8-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
 <20261218012158.2695472-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 02:02:09 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: nve_v0_5_drop_pending() leaves wiped last_flush
  fence on VMID
- [Medium] drm/amdgpu: stale scheduler mailbox registers not cleared on
  warm SSS restart
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  AB-BA deadlock
- [Low] drm/amdgpu: nve_add_cmd_header() leaves stale union bytes in
  reused slots
- [Low] drm/amdgpu: coarse 1-2 ms polling sleeps in NVE v0.5 firmware
  waits
--

commit e1e15a457176b13f9c8c3349f9d9a615d4e0ac05
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block driver, including power-on/off
and reset sequencing, ring buffer and firmware command queue helpers,
and per-engine IB tests.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..92689c825c2ae
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c
> @@ -0,0 +1,2156 @@
[ ... ]
> +/* Dropped commands can hold VM flushes: flush those VMIDs on next use. =
*/
> +static void nve_v0_5_drop_pending(struct amdgpu_nve_inst *vinst,
> +				  enum nve_queue_type q)
> +{
> +	struct amdgpu_ring *ring =3D &vinst->ring[q];
> +	struct amdgpu_device *adev =3D vinst->adev;
> +	struct amdgpu_vmid *ids =3D adev->vm_manager.id_mgr[ring->vm_hub].ids;
> +	uint32_t prev_count =3D atomic_read(&adev->gpu_reset_counter) - 1;
> +	unsigned int i;
> +
> +	lockdep_assert_held(&vinst->reset_mutex);
> +
> +	if (amdgpu_fence_count_emitted(ring)) {
> +		guard(mutex)(&adev->vm_manager.id_mgr[ring->vm_hub].lock);
> +		for_each_set_bit(i, &vinst->vm_flush_vmids[q], AMDGPU_NUM_VMID)
> +			ids[i].current_gpu_reset_count =3D prev_count;
> +	}
> +	amdgpu_fence_driver_set_error(ring, -ECANCELED);
> +}

[Severity: High]
Can leaving ids[i].last_flush intact here let a concurrent MMHUB0 ring
skip VM_INVALIDATE and execute against a stale VMID?

After nve_v0_5_drop_pending(), amdgpu_fence_driver_force_completion() in
nve_v0_5_reset_queue() or nve_v0_5_reset_instance() force-signals the
wiped ring's hw_vm_fence while ids[i].last_flush still points to it.
Because amdgpu_vmid_grab_used() only checks that last_flush is non-NULL
and signaled (ignoring fence->error and current_gpu_reset_count), two
concurrent jobs for the same VM on different MMHUB0 rings both get
job->vm_needs_flush =3D false:

CPU0 (nve_enc_0)                      CPU1 (nve_vpp_0)
amdgpu_vmid_grab()                    amdgpu_vmid_grab()
  last_flush !=3D NULL && signaled        last_flush !=3D NULL && signaled
  job->vm_needs_flush =3D false           job->vm_needs_flush =3D false
amdgpu_vm_flush()
  had_gpu_reset =3D=3D true
  emit VM_INVALIDATE (not yet run)
  id->current_gpu_reset_count =3D cur
                                      amdgpu_vm_flush()
                                        vm_needs_flush =3D=3D false
                                        had_gpu_reset =3D=3D false
                                        skip VM_INVALIDATE  <-- stale VMID

CPU1 can then commit and run on MMHUB0 VMID i before hardware executes
CPU0's VM_INVALIDATE, causing GPU VM faults or execution against stale
page tables.  Putting and clearing ids[i].last_flush under id_mgr->lock
alongside updating current_gpu_reset_count ensures every concurrent
MMHUB0 job gets job->vm_needs_flush =3D true until a real flush completes.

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
Should nve_add_cmd_header() zero *pcmd before writing pcmd->header?

The 8-entry scheduler command ring is only zeroed in amdgpu_nve_sw_init()
and nve_v0_5_cold_init(), and callers only write their own union member
(from 1 byte for HW_INIT or RESET_ENGINE up to 10 bytes for ADD_QUEUE or
ENABLE_LOG in a 12-byte union).  Once ctrl->wptr wraps, recycled slots
retain stale GPU addresses and padding bytes from earlier commands.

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
Can these firmware polling loops use a shorter initial sleep instead of
an unconditional usleep_range(1000, 2000)?

Because nve_wait_cmd_completion() polls immediately after writing
mmNVE_SCHED_CMDQ_WPTR, the first check misses and every command pays a
1-2 ms floor; nve_init_cmd_queue(), nve_wait_sss_log_status(), and
nve_wait_sss_boot() do the same.  On NVE v0.5.1+, waking a queue after
the 1-second idle gate in amdgpu_nve_ring_begin_use() chains 4-5 of these
waits while holding vinst->reset_mutex across all four NVE rings, adding
several milliseconds of latency per wake or gate.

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
Can taking adev->psp.mutex here from the runtime ungate path cause an
ABBA deadlock with dma_fence signaling?

nve_v0_5_set_pg_state_full() reaches nve_psp_post_load() from
amdgpu_nve_ring_begin_use() inside the drm_sched run_job worker, which
runs on the dma_fence signaling path.  Meanwhile,
amdgpu_psp_vbflash_write() and psp_read_spirom_debugfs_open() hold
adev->psp.mutex across GFP_KERNEL allocations and
amdgpu_bo_create_kernel(), which can enter reclaim or TTM eviction and
wait on an NVE dma_fence:

CPU0                              CPU1
----                              ----
dma_fence_begin_signalling()
                                  lock(&adev->psp.mutex)
                                  kvmalloc(..., GFP_KERNEL)
                                    wait on NVE dma_fence
lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: drm_sched_run_job_work() -> amdgpu_job_run() ->
      amdgpu_nve_ring_begin_use() -> nve_v0_5_set_pg_state_full() ->
      nve_psp_post_load() -> psp_execute_ip_fw_load() ->
      acquire_psp_cmd_buf()
CPU1: amdgpu_psp_vbflash_write() / psp_read_spirom_debugfs_open()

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
Should nve_v0_5_start_sss() also clear mmNVE_SCHED_CMDQ_ENABLE,
mmNVE_SCHED_CMDQ_STATUS1, and mmNVE_SCHED_LOG_CONFIG_STATUS before
booting SSS?

On warm restarts where the NVE power rail stays up (such as S0ix resume,
instance reset, or SMU 15.0.5 slice power-gating in
smu_v15_0_5_set_nve_slices()), the scheduler mailbox registers keep their
previous values.  Because mmNVE_SCHED_CMDQ_ENABLE is never cleared to 0,
booting SSS after nve_v0_5_cold_init() zeroes the context BO exposes an
already-enabled command queue with stale WPTR/RPTR while
nve_init_cmd_queue() reprograms it, and stale READY/DONE bits in
CMDQ_STATUS1 or LOG_CONFIG_STATUS can let the status polls return early.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218012158.2695=
472-1-ruijing.dong@amd.com?part=3D7
