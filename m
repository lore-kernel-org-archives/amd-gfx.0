Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D794606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 04:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egdkImgz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27F4A10E6C3;
	Thu, 17 Dec 2026 04:15:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A69810E6C3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 04:15:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3FBC161E6F;
 Thu, 17 Dec 2026 04:15:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3DD1F01568;
 Thu, 17 Dec 2026 04:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797480907;
 bh=kf9eA7R9BFsvh+Z6cQ5xTAb2R/NMToFBJ5ec4kk245E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=egdkImgzZh7Hq8+v6o4z1O8Mvvoonc5fU78XumNiDiDYvJZEKaDQ35GKa9C2NeK+v
 gbUuXh8gTffqyqzXY9DLHduaDPRZtzrnooa4Cs4edYvVdTkaOgFzQqS5N6kjXuca9O
 Tt9HxLSmg95JTy8gARo+xGTgSTdhxAIUcjCXLfYuA+7KwJHXK0H83pAu2ceWkZY/gB
 s/EnkdQd5FahZtFZM/2RweE9F1MYNGAcQz9I4CDCIhSps52PbVGHRKrdDklzv3DJ6V
 +Q6FP5cNFTMIagyitEe51T+IXGkeREbliKyCRftqn0cS4mJURCthpFH7pxmMviPK+M
 +rI8GS5nvGfwQ==
Message-ID: <sashiko-outbox-274458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 07/10] drm/amdgpu: add NVE v0.5 IP block
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217035138.1031171-8-ruijing.dong@amd.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
 <20261217035138.1031171-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:15:06 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: NVE ring clears drop VM flushes without resetting
  VMIDs
- [Medium] drm/amdgpu: stale scheduler mailbox registers not cleared on
  warm SSS restart
- [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
  AB-BA deadlock
--

commit 136b992e51fc4785a0d8b1a9e84b7073b4191798
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE v0.5 IP block

This commit adds the NVE v0.5 IP block implementation, including power-gati=
ng
and reset sequencing, ring buffer and firmware command queue management, and
per-engine IB tests.

> diff --git a/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c b/drivers/gpu/drm/amd/=
amdgpu/nve_v0_5.c
> new file mode 100644
> index 0000000000000..3da4b8accbdef
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/nve_v0_5.c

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
Can calling psp_execute_ip_fw_load() during runtime ungate cause an ABBA
deadlock with dma_fence signaling?

When NVE wakes from full power-gating in amdgpu_nve_ring_begin_use(),
nve_psp_post_load() calls psp_execute_ip_fw_load() -> acquire_psp_cmd_buf(),
which locks adev->psp.mutex on the drm_sched run_job path.  Meanwhile,
amdgpu_psp_vbflash_write() holds adev->psp.mutex across kvmalloc() with
GFP_KERNEL, which can enter direct reclaim and wait on a queued NVE
dma_fence (psp_read_spirom_debugfs_open() similarly holds adev->psp.mutex
across amdgpu_bo_create_kernel()):

CPU0                              CPU1
----                              ----
lock(&adev->psp.mutex)
                                  dma_fence_begin_signalling()
wait(NVE dma_fence)
                                  lock(&adev->psp.mutex)

 *** DEADLOCK ***

CPU0: amdgpu_psp_vbflash_write() -> kvmalloc(..., GFP_KERNEL) -> reclaim
CPU1: drm_sched_run_job_work() -> amdgpu_nve_ring_begin_use() ->
      nve_v0_5_set_pg_state_full() -> nve_psp_post_load() ->
      acquire_psp_cmd_buf()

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
> +		/* Jobs left in the ring are lost. */
> +		amdgpu_fence_driver_set_error(&vinst->ring[q], -ECANCELED);
> +		nve_v0_5_init_ring_ctx(vinst, q);
> +		r =3D nve_add_queue(vinst, q, 0);

[Severity: High]
Can clearing the ring here drop unexecuted NVE_RB_CMD_VM_INVALIDATE packets
without resetting MMHUB0 VMIDs?

If a first job fails power-on in amdgpu_nve_ring_begin_use() (which returns
void), amdgpu_ib_schedule() still runs amdgpu_vm_flush() and records
id->last_flush on that ring's fence context.  A second job for the same VM
on that ring then matches id->last_flush->context in amdgpu_vmid_grab_used()
and skips the VM flush; when its begin_use() succeeds here,
nve_v0_5_init_ring_ctx() wipes the first job's unexecuted VM_INVALIDATE
packet without resetting MMHUB0 VMIDs, so the second job runs against an
unprogrammed or stale VMID and its completion signals the first job's
hw_vm_fence (amdgpu_vmid_grab_used() ignores fence->error).

The same issue occurs in nve_v0_5_reset_queue() and
nve_v0_5_reset_instance(), which wipe unexecuted VM flush packets and
force-signal pending hw_vm_fences via amdgpu_fence_driver_force_completion()
while adev->gpu_reset_counter is not incremented until amdgpu_job_timedout()
runs after amdgpu_ring_reset() returns.  During nve_v0_5_validate_queue()
and after nve_v0_5_reset_instance() restarts the NVE schedulers, concurrent
jobs on peer MMHUB0 rings or restarted NVE rings see
amdgpu_vmid_had_gpu_reset() =3D=3D false and a signaled id->last_flush, cau=
sing
VM faults, stale-mapping corruption, or execution against another VM's
previously bound page tables.

Resetting MMHUB0 VMIDs (or bumping adev->gpu_reset_counter before
force-completing fences and restarting schedulers) would force subsequent
jobs to re-emit NVE_RB_CMD_VM_INVALIDATE.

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

[Severity: Medium]
Should mmNVE_SCHED_CMDQ_ENABLE, mmNVE_SCHED_CMDQ_STATUS1, and
mmNVE_SCHED_LOG_CONFIG_STATUS also be cleared before nve_psp_post_load()?

On a warm SSS restart where the NVE power rail stays powered (such as NVE
0.5.0 with smu_v15_0_5_set_nve_slices() or S0ix resume), the mailbox bank
survives nve_psp_post_load().  Because mmNVE_SCHED_CMDQ_ENABLE is never
cleared to 0 anywhere in the driver and nve_init_cmd_queue() writes WPTR =
=3D 0
before RPTR =3D 0 over the newly zeroed context BO, SSS can start consuming
zeroed command descriptors while the queue is still being reprogrammed
(triggering ILLEGAL_CMD or VERSION_MISMATCH).  Stale READY or DONE bits in
mmNVE_SCHED_CMDQ_STATUS1 and mmNVE_SCHED_LOG_CONFIG_STATUS can also allow
nve_init_cmd_queue() and nve_wait_sss_logging() to return prematurely,
breaking NVE reset or resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217035138.1031=
171-1-ruijing.dong@amd.com?part=3D7
