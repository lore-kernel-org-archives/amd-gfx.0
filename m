Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9958E606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ym6uPbpA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3643C10EC1B;
	Thu, 10 Dec 2026 14:10:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4066C112B3E
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 14:10:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E05B743F10;
 Thu, 10 Dec 2026 14:10:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE4F81F0092B;
 Thu, 10 Dec 2026 14:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796911823;
 bh=+sYPWTSCYaluiA8qlVLcoNurv/FtHcBHPvAa8xJ89mA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ym6uPbpA1YcxGsC8UgfPQOWlAzL28NwzYx/vRrquoizp1pNrzMoOvi0tGzPvqMwmT
 MHJnzMd/vfJE0tFlGm7UVbWoRhVId475MPwWfduHKmbtDRxvHRu0kPtnAGLkJBv1Mx
 M7ZJZkIIKMNUC02XSmLDEvmYDAOmOg8c5i8hH2niyfxYdO1JsHQwJHNFGUsMJGz4he
 prGmZBTYXeXWfjEFKecE+Iun9lFSXBk0feBVXBMGXcB6TM8sSdoPlI8DhWLNoIclDD
 3YoOV4Q6JFGvU7w4G0oCuTSObKk5OBsBjjMK/ybQkemMLlQSnKFP+Nvh1cnBLfBIvj
 RXVmmkzXrZF5w==
Message-ID: <sashiko-outbox-261243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Fix DQM lock self-deadlock in
 clean_process_queues_cpsch
To: "Amber Lin" <amber.lin@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210134520.2459421-1-amber.lin@amd.com>
References: <20261210134520.2459421-1-amber.lin@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:10:23 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdkfd: concurrent queue remapping during
  hqd_gfx_clean_fault()
- [Medium] drm/amdkfd: clean_process_queues_cpsch() keeps reset sem over
  dqm_unlock()
- [Medium] drm/amdkfd: dqm_unlock() in clean_process_queues_cpsch()
  races with suspend
- [Medium] drm/amdkfd: hqd_gfx_clean_fault() hits enforce-isolation
  waits per XCC
- [Low] drm/amdkfd: missing Fixes trailer for commit a6332b847187
- [Low] drm/amdkfd: commit message and comment misname compute ring as
  GFX ring
- [Low] drm/amdkfd: missing Fixes trailer for
  clean_process_queues_cpsch() fix
--

commit 64ddc03976ee24f5f05027f5363f498f3d134bd3
Author: Amber Lin <amber.lin@amd.com>

> drm/amdkfd: Fix DQM lock self-deadlock in clean_process_queues_cpsch
>
> clean_process_queues_cpsch() holds the DQM lock while calling
> hqd_gfx_clean_fault(). On GFX9 this runs the cleaner shader through
> amdgpu_job_submit_direct() on the GFX ring. With enforce isolation
> enabled, amdgpu_ring_alloc() -> amdgpu_gfx_enforce_isolation_ring_begin_u=
se()
> -> amdgpu_gfx_kfd_sch_ctrl() stops the KFD scheduler via
> kgd2kfd_stop_sched() -> halt_cpsch(), which takes the same non-recursive
> DQM lock. The KFD IH interrupt_wq worker then blocks forever on its own
> lock:
>
>   mutex_lock
>   halt_cpsch
>   kgd2kfd_stop_sched
>   amdgpu_amdkfd_stop_sched
>   amdgpu_gfx_kfd_sch_ctrl
>   amdgpu_gfx_enforce_isolation_ring_begin_use
>   amdgpu_ring_alloc
>   amdgpu_ib_schedule
>   amdgpu_job_submit_direct
>   gfx_v9_4_2_run_shader
>   gfx_v9_fault_cleaner
>   kgd_gfx_v9_clean_fault
>   clean_process_queues_cpsch      <- already holds dqm lock
>   event_interrupt_wq_v9
>
> Drop the DQM lock around hqd_gfx_clean_fault(). The dynamic queues have
> already been unmapped at that point, the faulting process' queues are
> marked evicted/inactive, and map_queues_cpsch() skips mapping if the
> scheduler was halted in the meantime (sched_halt).
>
> Signed-off-by: Amber Lin <amber.lin@amd.com>

[Severity: Low]
This fixes a self-deadlock introduced when clean_process_queues_cpsch()
was added.  Should this include:

  Fixes: a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index 9b0eb3abae879..e6975cf66c805 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -1614,7 +1614,18 @@ static int clean_process_queues_cpsch(struct devic=
e_queue_manager *dqm,
>  			    false);
> =20
>  	if (!retval) {
> +		/* The fault cleaner runs a shader through a direct IB submission
> +		 * on the GFX ring. With enforce isolation enabled, the ring's
> +		 * begin_use handler stops the KFD scheduler, which ends up in
> +		 * halt_cpsch() and takes the (non-recursive) DQM lock. Holding
> +		 * the lock here would deadlock against ourselves, so drop it
> +		 * while the shader runs. All dynamic queues are already
> +		 * unmapped at this point. If the scheduler gets halted in the
> +		 * meantime, map_queues_cpsch() will skip mapping.
> +		 */

[Severity: Low]
Both the commit message and this comment refer to the GFX ring, but
gfx_v9_clean_shaders() submits onto adev->gfx.compute_ring (the compute
ring; CDNA MI2xx/MI3xx GPUs have no GFX rings).

> +		dqm_unlock(dqm);
>  		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
> +		dqm_lock(dqm);
>  		retval =3D map_queues_cpsch(dqm);
>  	}
>  	up_read(&dqm->dev->adev->reset_domain->sem);

[Severity: High]
Can another KFD caller remap dynamic queues onto the GPU while
hqd_gfx_clean_fault() is running?

When dqm_unlock(dqm) runs, dqm->active_runlist is false, but
dqm->sched_running is still true and dqm->sched_halt is false.  Any
concurrent KFD queue operation such as create_queue_cpsch() can acquire
dqm_lock(dqm) and call execute_queues_cpsch():

kfd->ih_wq                        CPU1 (KFD ioctl)
clean_process_queues_cpsch()
  unmap_queues_cpsch()
    active_runlist =3D false
  dqm_unlock(dqm)
                                  create_queue_cpsch()
                                    dqm_lock(dqm)
                                    execute_queues_cpsch()
                                      down_read_trylock(reset_sem)
                                      map_queues_cpsch()
                                        pm_send_runlist()  <-- remaps
  hqd_gfx_clean_fault()
    ... runs cleaner shader concurrently with KFD waves

With enforce_isolation disabled (the default), halt_cpsch() never runs,
so the window spans all of hqd_gfx_clean_fault().  With enforce_isolation
enabled, wait_for_kfd() can msleep(GFX_SLICE_PERIOD_MS) before
halt_cpsch(), and multi-XCC parts run begin_use/end_use per XCC.

Remapping unrelated queues before scrubbing finishes defeats the GFX9
TCP XNACK scoreboard workaround, allowing healthy waves to inherit stale
XNACK fault state and silently drop VMEM operations, while also
contending for CU wave slots with the cleaner shader.

[Severity: Medium]
Does keeping adev->reset_domain->sem read-locked across dqm_unlock()
break halt_cpsch() when a GPU reset is waiting?

If another caller remaps queues during the unlocked window and a reset
thread blocks on down_write(&reset_domain->sem), RWSEM_FLAG_WAITERS is
set.  The nested down_read_trylock() in halt_cpsch() ->
unmap_queues_cpsch() then fails with -EIO because RWSEM_READ_FAILED_MASK
includes RWSEM_FLAG_WAITERS:

kfd->ih_wq                      CPU1 (KFD)          CPU2 (GPU reset)
clean_process_queues_cpsch()
  down_read_trylock(reset_sem)
  unmap_queues_cpsch()
  dqm_unlock(dqm)
                                map_queues_cpsch()
                                  active_runlist =3D true
                                                    down_write(reset_sem)
                                                      sets WAITERS flag
  hqd_gfx_clean_fault()
    ... -> halt_cpsch()
      unmap_queues_cpsch()
        down_read_trylock()  <-- -EIO
      dqm->sched_halt =3D true

halt_cpsch() still sets dqm->sched_halt =3D true while active_runlist
remains true, and amdgpu_gfx_kfd_sch_ctrl() ignores the error return and
sets userq_sch_inactive[idx] =3D true.  Active KFD queues remain running
alongside the cleaner shader with DQM halt and runlist state out of
sync.

Releasing reset_domain->sem before dqm_unlock(dqm) and reacquiring it
with down_read_trylock() after dqm_lock(dqm) would avoid the nested
trylock failure.

[Severity: Medium]
Can releasing dqm_lock(dqm) here race with system suspend or shutdown
and permanently hang kfd->ih_wq?

Before this patch, amdgpu_amdkfd_suspend() -> stop_cpsch() blocked on
dqm_lock(dqm) until hqd_gfx_clean_fault() finished.  Now stop_cpsch()
can acquire the dropped lock and return while gfx_v9_clean_shaders() is
still running, and amdgpu_device_suspend() neither holds
reset_domain->sem nor flushes kfd->ih_wq:

kfd->ih_wq                        CPU1 (suspend)
clean_process_queues_cpsch()
  down_read_trylock(reset_sem)
  unmap_queues_cpsch()
  dqm_unlock(dqm)
                                  amdgpu_device_suspend()
                                    amdgpu_amdkfd_suspend()
                                      stop_cpsch()
                                        dqm_lock(dqm)
                                        sched_running =3D false
                                        dqm_unlock(dqm)
                                    amdgpu_fence_driver_hw_fini()
                                    amdgpu_device_ip_suspend_phase2()
                                      ... -> halt CP/MEC
  hqd_gfx_clean_fault()
    gfx_v9_clean_shaders()
      amdgpu_job_submit_direct()
      dma_fence_wait(fence, false)  <-- hangs forever
                                  amdgpu_pmops_suspend_noirq()
                                    down_write(reset_sem)  <-- deadlock

Because gfx_v9_0_hw_fini() and gfx_v9_4_3_hw_fini() do not clear
compute_ring[].sched.ready, gfx_v9_clean_shaders() submits a direct IB
to the halted compute ring and waits uninterruptibly on a fence that can
never signal while holding down_read(&reset_domain->sem).

When amdgpu_pmops_suspend_noirq() or amdgpu_pmops_freeze() then takes
down_write(&reset_domain->sem), suspend deadlocks permanently.

[Severity: Medium]
Does letting hqd_gfx_clean_fault() go through the compute-ring
enforce-isolation hooks stall kfd->ih_wq for up to 2 seconds and leave
healthy KFD queues halted afterward?

gfx_v9_clean_shaders() submits one IB per XCC in adev->gfx.xcc_mask (up
to 8 on MI300X), running begin_use/end_use on each iteration.  Because
kfd_compute_active() checks kfd->compute_profile, which stays non-zero
during fault cleaning, wait_for_kfd() always takes the active branch.

amdgpu_gfx_enforce_isolation_wait_for_kfd() never refreshes
enforce_isolation_jiffies[idx] when wait is set, so each XCC runs
msleep(GFX_SLICE_PERIOD_MS) (250 ms) on kfd->ih_wq while holding
reset_domain->sem, stalling HSA signals and risking ih_fifo overflow.

Each XCC's end_use() also schedules enforce_isolation[idx].work 250 ms
later, which can fire during the next XCC's sleep and unhalt KFD onto
uncleaned XCCs.  After the last XCC, dqm->sched_halt stays true for
another 250 ms, so map_queues_cpsch() skips remapping healthy queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210134520.2459=
421-1-amber.lin@amd.com?part=3D1
