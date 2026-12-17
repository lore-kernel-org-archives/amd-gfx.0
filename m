Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F1E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXGgbS4o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4880710E8EC;
	Thu, 17 Dec 2026 06:55:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E325810E60E
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:54:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 968F343446;
 Thu, 17 Dec 2026 06:54:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65AFB1F00936;
 Thu, 17 Dec 2026 06:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490499;
 bh=sDm8pCAlib7U0I1sAFM1H17dXpdwd+1Ny8V3QgDgC1s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BXGgbS4oZzCQOvecDCAWvtosD7VzYkRtePfZSAbxK9p2LlBBWd9vxQpL5L58ALUSR
 StL2B/VH0mUKCw09BrMTNrY0iC6DW0NTBMms9Z+UGInrQXhywhsQphiQ7xzRGv/+6Z
 8PXl1gPvBD/FUmUOGSgxIBk+QHDMA/0uvoo4T0jPMnZkbhPRl5danv+AlNmN1MJHEv
 OwwdSlP/BVnX7J1HF1wSBA7m3JZG+dLCuWmuVgJast3/uHs8s/UUlMO3AE9U6m+dbG
 AsMSndyb+ka6kE2FcvMMjdh2xJHQXT03Dx2aH2iAA4FcXe2aUr//kSF7EraBEUnTdJ
 Aw9RoaEw4jzrw==
Message-ID: <sashiko-outbox-274634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/14] drm/amdgpu: add an engine scope to the IP
 block soft reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-3-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-3-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:54:58 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: down_read reset_domain->sem breaks engine soft
  reset exclusion
- [High] drm/amdgpu: lock-order inversion in
  amdgpu_device_ip_soft_reset() begin_use
- [Medium] drm/amdgpu: amdgpu_device_ip_soft_reset() ignores engine inst
  in ring helpers
- [Medium] drm/amdgpu: regSCRATCH_REG0 and MES race after
  soft_reset_engine()
--

commit 80bb111e3349682c52a0836f5a77e7718326066f
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu: add an engine scope to the IP block soft reset

This patch adds an optional soft_reset_engine() callback to struct
amd_ip_funcs and updates amdgpu_device_ip_soft_reset() to use it with a
ring-type mask, an engine instance, and a read lock on reset_domain->sem.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_ip.c
> index d0b0d3eaffc56..b92fda439d564 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
> @@ -430,55 +431,70 @@ static u32 amdgpu_ring_mask_from_ip(const enum amd_=
ip_block_type ip_type)
>   * resets all rings that belong to the same device IP block
>   * and re-initializes the device IP block.
>   *
> + * IP blocks implementing soft_reset_engine() only reset the engine of
> + * the guilty ring on instance @inst and its rings, and recover its user=
 queues.
> + *

[Severity: Medium]
Does amdgpu_device_ip_soft_reset() actually restrict the ring reset helpers
to instance @inst?

Only soft_reset_engine() receives inst; amdgpu_multi_ring_reset_helper_begi=
n()
and amdgpu_multi_ring_reset_helper_end() take only ring_type_mask and filter
adev->rings[] by ring type alone.

On a multi-instance IP implementing soft_reset_engine(), healthy rings on
other instances get stopped, blamed, backed up, and re-emitted even though
hardware never reset them.  Because a front-end ring test can pass while EOP
fences are still in flight, amdgpu_ring_set_fence_errors_and_reemit() can t=
ag
innocent fences with -ETIME/-ECANCELED and duplicate commands on a live rin=
g.

Passing inst to the multi-ring reset helpers would keep them scoped to the
resetting engine instance.

[ ... ]

> -	amdgpu_device_lock_reset_domain(adev->reset_domain);
> +	/* An engine reset leaves the others running: let KFD add/remove queues=
. */
> +	if (engine) {
> +		ring_type_mask =3D BIT(ring_type);
> +		down_read(&adev->reset_domain->sem);
> +	} else {
> +		ring_type_mask =3D amdgpu_ring_mask_from_ip(ip_type);
> +		amdgpu_device_lock_reset_domain(adev->reset_domain);
> +	}

[Severity: High]
Can taking down_read(&adev->reset_domain->sem) without setting in_gpu_reset
break mutual exclusion with concurrent callers on the resetting engine?

Across amdgpu, callers such as amdgpu_userq_map_helper(),
amdgpu_userq_unmap_helper(), and amdgpu_userq_detach_doorbell() take
down_read(&adev->reset_domain->sem) relying on resets to hold down_write
while MES is suspended and HQDs are wiped.  Under down_read, a concurrent
AMDGPU_USERQ_OP_CREATE or FREE ioctl can run on GFX11/GFX12 during
soft_reset_engine():

CPU0                                   CPU1
amdgpu_device_ip_soft_reset()
  down_read(&reset_domain->sem)
  soft_reset_engine()
    amdgpu_mes_suspend()
    amdgpu_userq_save_hqds()
                                       amdgpu_userq_map_helper()
                                         down_read(&reset_domain->sem)
                                         maps new GFX user queue
    gfx_v*_soft_reset_gfx_cp()         <-- wipes new HQD unsaved

The newly mapped user queue is left wedged, and concurrent unmaps against
suspended MES can fail and escalate to a full GPU reset.

Separately, amdgpu_debugfs_ib_preempt() takes down_read_killable() on
reset_domain->sem and unconditionally calls drm_sched_wqueue_start(), so it
can mutate fences and unpark a stopped GFX ring scheduler mid-reset.

AMDGPU_INFO_READ_MMR_REG and amdgpu_gmc_flush_gpu_tlb() can also access GC
registers or flush TLBs while GRBM_SOFT_RESET is pulsed, and the
soft_reset_engine kernel-doc in amd_shared.h does not document this
non-exclusive locking contract.

>  	amdgpu_multi_ring_reset_helper_begin(adev, ring_type_mask, guilty_ring,=
 guilty_fence);
> =20
> -	r =3D ip_block->version->funcs->soft_reset(ip_block);
> +	r =3D engine ? funcs->soft_reset_engine(ip_block, ring_type, inst) :
> +		     funcs->soft_reset(ip_block);
> =20
>  	r =3D amdgpu_multi_ring_reset_helper_end(adev, ring_type_mask, guilty_r=
ing, r);

[Severity: High]
Can calling amdgpu_multi_ring_reset_helper_end() while holding
reset_domain->sem invert the userq lock order and deadlock?

amdgpu_lockdep_init() and the user-queue ioctls nest userq_sch_mutex and
uqm->userq_mutex outside reset_domain->sem.  On GFX11/GFX12 with
enforce_isolation enabled, amdgpu_multi_ring_reset_helper_end() runs
amdgpu_ring_alloc() -> ring->funcs->begin_use() -> amdgpu_gfx_kfd_sch_ctrl(=
),
which takes userq_sch_mutex and uqm->userq_mutex while reset_domain->sem is
held for read:

CPU0                     CPU1                     CPU2
----                     ----                     ----
down_read(reset->sem)
                                                  mutex_lock(userq_mutex)
                         down_write(reset->sem)
mutex_lock(userq_mutex)
                                                  down_read(reset->sem)

 *** DEADLOCK ***

CPU0: amdgpu_device_ip_soft_reset() -> amdgpu_multi_ring_reset_helper_end()
      -> amdgpu_ring_alloc() -> amdgpu_gfx_kfd_sch_ctrl()
      -> amdgpu_userq_stop_sched_for_enforce_isolation()
CPU1: suspend / full reset / amdgpu_debugfs_test_ib_show()
CPU2: amdgpu_userq_create() -> amdgpu_userq_map_helper()

Because rwsem writer fairness blocks CPU2 behind CPU1, this permanently
hangs GPU recovery and user-queue operations and triggers a lockdep splat.
Leaving in_gpu_reset at 0 also risks a similar deadlock with VCN or JPEG
idle-work cancellation if those IPs ever implement soft_reset_engine().

[Severity: Medium]
Can amdgpu_multi_ring_reset_helper_end() race on regSCRATCH_REG0 and MES
with a concurrent KFD compute queue reset once soft_reset_engine() returns?

With only down_read on reset_domain->sem, KFD's
remove_queue_mes_on_reset_option() can pass down_read_trylock() and, on a
remove_hw_queue() failure, enter amdgpu_gfx_reset_mes_compute() outside
reset_domain->wq once soft_reset_engine() drops adev->gfx.mec.reset_mutex:

CPU0                                  CPU1
amdgpu_device_ip_soft_reset()
  soft_reset_engine() returns
                                      amdgpu_gfx_reset_mes_compute()
                                        lock(&adev->gfx.mec.reset_mutex)
                                        amdgpu_mes_suspend()
  amdgpu_multi_ring_reset_helper_end()
    amdgpu_ring_test_ring(gfx)          amdgpu_ring_test_ring(kcq)
      WREG32(regSCRATCH_REG0, ...)        WREG32(regSCRATCH_REG0, ...)
                                          <-- unsynchronized scratch race

Both gfx_v11_0_ring_test_ring() and gfx_v12_0_ring_test_ring() write
0xCAFEDEAD and poll for 0xDEADBEEF on the same regSCRATCH_REG0 register.
This can cause spurious -ETIMEDOUT failures that escalate to a full GPU
reset, or let a broken ring pass its test falsely while MES is suspended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D3
