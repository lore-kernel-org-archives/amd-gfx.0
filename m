Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A33B606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 12:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpY5Bv8g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25CB610E7DB;
	Wed, 23 Dec 2026 12:42:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81B2C10E6A0
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 12:42:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6524061FD6;
 Wed, 23 Dec 2026 12:42:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 053FE1F000D9;
 Wed, 23 Dec 2026 12:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798029735;
 bh=FUWuRm8jLNaYN7/oU/Xyg6O3xlFHwUCuaF1ePiWpycQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fpY5Bv8gahGtog1w/foh2gOKHW5P2bI2dTwWCmi0z6BRcUdhhs6iZdQLqZUAD5OLP
 pptsMwFdWy6epwK4NqsqbTybZZFe6OC0UkNM0bCV3gCg4Qd7RRLPtikxvC1sRsHDFt
 dE+Df3XFambSsPjATQvyeaf3om4oNFwlyIQejWjQF9f2vvBfCVHtc49j3Vm3Lzk9AD
 qpVgSoag/imSuh/J3U4v+6eMStc/etQ4g72uRh0gpYfqFKBcaNHSjDioatOy/vqjPb
 PlNVV0b/lfsFkFLvxsb4WnfYny30/02gSh87GI8RmfjN2L7VzGeIqt26nhjmjBbcmJ
 ustKIoqTcB2Hg==
Message-ID: <sashiko-outbox-286125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdkfd: Fix DQM lock self-deadlock in
 clean_process_queues_cpsch
To: "Amber Lin" <amber.lin@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223122155.1797276-1-amber.lin@amd.com>
References: <20261223122155.1797276-1-amber.lin@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:42:14 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdkfd: clean_process_queues_cpsch() holds reset sem over
  cleaner
- [High] drm/amdkfd: per-DQM fault_clean_in_progress fails across
  multi-XCP nodes
- [Medium] drm/amdkfd: stop_nocpsch() and NO_HWS paths miss
  fault_clean_in_progress sync
- [Medium] drm/amdkfd: trylock failure in clean_process_queues_cpsch()
  strands queues
- [Medium] drm/amdkfd: hqd_gfx_clean_fault() hits per-XCC isolation
  waits and delays remap
--

commit c0da4d3e6c44021bc60adc5d0d80d5661860e42b
Author: Amber Lin <amber.lin@amd.com>

drm/amdkfd: Fix DQM lock self-deadlock in clean_process_queues_cpsch

This commit drops the DQM lock around hqd_gfx_clean_fault() in
clean_process_queues_cpsch() to avoid self-deadlocking when enforce
isolation invokes halt_cpsch(). It adds dqm->fault_clean_in_progress
and dqm->fault_clean_wait so map_queues_cpsch() skips remapping and
stop_cpsch() waits while the cleaner shader runs.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index 676484df4c426..8209f6df51067 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c

[ ... ]

> @@ -1691,12 +1691,42 @@ static int clean_process_queues_cpsch(struct devi=
ce_queue_manager *dqm,
>  			    0,
>  			    USE_DEFAULT_GRACE_PERIOD,
>  			    false);
> +	if (retval || !dqm->sched_running) {
> +		up_read(&dqm->dev->adev->reset_domain->sem);
> +		goto out;
> +	}
> +
> +	/* The cleaner shader is submitted directly to a compute ring. With
> +	 * enforce isolation enabled, the ring's begin_use handler stops the
> +	 * KFD scheduler, which ends up in halt_cpsch() and takes the DQM lock.
> +	 * Holding the lock here would therefore deadlock, so drop it while the
> +	 * shader runs.
> +	 *
> +	 * All dynamic queues are unmapped at this point. Keep them unmapped
> +	 * until the shader is done: fault_clean_in_progress makes
> +	 * map_queues_cpsch() a no-op, and stop_cpsch() waits for us. Do not
> +	 * wait for it in halt_cpsch(), since the cleaner itself triggers that.
> +	 */
> +	WRITE_ONCE(dqm->fault_clean_in_progress, true);
> +	dqm_unlock(dqm);
> +
> +	dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
> +
> +	/* Release the reset semaphore before retaking the DQM lock, so we
> +	 * never wait for the DQM lock while holding it.
> +	 */
> +	up_read(&dqm->dev->adev->reset_domain->sem);

[Severity: High]
Can holding adev->reset_domain->sem across hqd_gfx_clean_fault() invert the
lock hierarchy and deadlock with GPU reset?

With enforce isolation enabled, hqd_gfx_clean_fault() submits on a compute
ring and enters amdgpu_gfx_enforce_isolation_ring_begin_use() ->
amdgpu_gfx_kfd_sch_ctrl(), which takes adev->gfx.userq_sch_mutex while
reset_domain->sem is still held for reading. In amdgpu_lockdep_init(),
userq_sch_mutex is strictly outer to reset_domain->sem:

CPU0                              CPU1
----                              ----
down_read(&reset_domain->sem)
                                  lock(&userq_sch_mutex)
                                  down_read(&reset_domain->sem)
                                    (blocked behind GPU reset writer)
lock(&userq_sch_mutex)

 *** DEADLOCK ***

CPU0: clean_process_queues_cpsch() -> hqd_gfx_clean_fault() ->
      amdgpu_gfx_kfd_sch_ctrl()
CPU1: userq / isolation path -> down_read(&reset_domain->sem)

amdgpu_gfx_kfd_sch_ctrl() also waits for dqm_lock() in halt_cpsch() and
cancel_delayed_work_sync(), which contradicts the comment and commit message
saying dqm_lock() is never waited for while holding reset_domain->sem.

On partitioned MI300-series GPUs, halt_cpsch() -> unmap_queues_cpsch() on
sibling partitions does a nested down_read_trylock(&reset_domain->sem), whi=
ch
fails with -EIO if a reset writer sets RWSEM_FLAG_WAITERS; halt_cpsch()
ignores the error and sets sched_halt =3D true while leaving sibling queues
mapped concurrently with the cleaner shader.

Finally, if the compute ring hangs during the cleaner shader,
gfx_v9_clean_shaders() blocks uninterruptibly in dma_fence_wait() while
holding reset_domain->sem, preventing GPU reset from taking the write lock =
to
recover and signal the fence (and stranding any stop_cpsch() on
fault_clean_wait). Releasing reset_domain->sem before dqm_unlock(dqm) and
hqd_gfx_clean_fault() avoids all of these issues.

> -	if (!retval) {
> -		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
> +	dqm_lock(dqm);
> +	WRITE_ONCE(dqm->fault_clean_in_progress, false);
> +	wake_up_all(&dqm->fault_clean_wait);
> +
> +	if (down_read_trylock(&dqm->dev->adev->reset_domain->sem)) {
>  		retval =3D map_queues_cpsch(dqm);
> +		up_read(&dqm->dev->adev->reset_domain->sem);
> +	} else {
> +		retval =3D -EIO;
>  	}
> -	up_read(&dqm->dev->adev->reset_domain->sem);

[Severity: Medium]
Can a down_read_trylock(&reset_domain->sem) failure here strand healthy KFD
queues unmapped?

All dynamic queues were unmapped before the cleaner ran, and the sole caller
gfx_9_clean_fault() ignores the -EIO return value. If a non-reset writer su=
ch
as amdgpu_debugfs_test_ib_show() acquires or queues on reset_domain->sem
between up_read() and down_read_trylock(), map_queues_cpsch() is skipped and
unrelated active KFD queues stay unmapped until another queue ioctl triggers
a runlist submission.

[ ... ]

> @@ -2552,6 +2582,15 @@ static int stop_cpsch(struct device_queue_manager =
*dqm)
>  	int ret =3D 0;
> =20
>  	dqm_lock(dqm);
> +	/* The fault cleaner shader runs without the DQM lock. Wait for it to
> +	 * finish before tearing the scheduler down.
> +	 */
> +	while (READ_ONCE(dqm->fault_clean_in_progress)) {
> +		dqm_unlock(dqm);
> +		wait_event(dqm->fault_clean_wait,
> +			   !READ_ONCE(dqm->fault_clean_in_progress));
> +		dqm_lock(dqm);
> +	}
>  	if (!dqm->sched_running) {
>  		dqm_unlock(dqm);
>  		return 0;

[Severity: Medium]
Does stop_nocpsch() also need to wait on fault_clean_in_progress under
KFD_SCHED_POLICY_NO_HWS?

device_queue_manager_init() wires clean_process_queues_cpsch() for
KFD_SCHED_POLICY_NO_HWS (sched_policy=3D2) alongside stop_nocpsch(). Droppi=
ng
dqm_lock(dqm) around hqd_gfx_clean_fault() allows amdgpu_device_suspend() ->
stop_nocpsch() to return immediately and proceed into
amdgpu_fence_driver_hw_fini() and IP phase-2 suspend while the cleaner shad=
er
is still running.

Concurrent NO_HWS queue activation paths (create_queue_nocpsch(),
update_queue(), and restore_process_queues_nocpsch()) also load HQDs direct=
ly
without checking fault_clean_in_progress.

[ ... ]

> @@ -2781,7 +2820,8 @@ static int map_queues_cpsch(struct device_queue_man=
ager *dqm)
>  	struct device *dev =3D dqm->dev->adev->dev;
>  	int retval;
> =20
> -	if (!dqm->sched_running || dqm->sched_halt)
> +	if (!dqm->sched_running || dqm->sched_halt ||
> +	    dqm->fault_clean_in_progress)
>  		return 0;
>  	if (dqm->active_queue_count <=3D 0 || dqm->processes_count <=3D 0)
>  		return 0;

[Severity: Medium]
Does running hqd_gfx_clean_fault() through the compute-ring enforce-isolati=
on
hooks stall kfd->ih_wq and turn the trailing map_queues_cpsch() into a no-o=
p?

Under enforce isolation on multi-XCC GFX9 GPUs, gfx_v9_clean_shaders()
submits on every XCC ring while kfd->compute_profile stays non-zero, since
queue eviction does not decrement it. Because
amdgpu_gfx_enforce_isolation_wait_for_kfd() does not refresh
enforce_isolation_jiffies[idx] when setting wait =3D true, it sleeps msleep=
(250)
on every XCC (up to 2000 ms on an 8-XCC MI300X) on kfd->ih_wq, starving oth=
er
IH events and risking ih_fifo overflow.

In DPX/QPX modes, each XCC's end_use schedules enforce_isolation[idx].work
250 ms later, which fires during the next XCC's msleep(250) on sibling
partitions where fault_clean_in_progress is false and calls unhalt_cpsch() =
->
map_queues_cpsch() onto uncleaned XCCs.

After the last XCC finishes, dqm->sched_halt stays true for 250 ms until
enforce_isolation[idx].work runs, so the final map_queues_cpsch() in
clean_process_queues_cpsch() returns 0 here without remapping queues,
contradicting the commit message.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
> index 2e4f1c467b00d..1fec3be8444c8 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.h
> @@ -277,6 +277,12 @@ struct device_queue_manager {
>  	bool			sched_running;
>  	bool			sched_halt;
> =20
> +	/* The GFX9 fault cleaner shader is running with the DQM lock dropped.
> +	 * Written under the DQM lock. While set, queues must not be mapped.
> +	 */
> +	bool			fault_clean_in_progress;
> +	wait_queue_head_t	fault_clean_wait;
> +
>  	/* used for GFX 9.4.3 only */
>  	uint32_t		current_logical_xcc_start;
> =20

[Severity: High]
Is per-DQM fault_clean_in_progress sufficient on multi-XCP partitioned GPUs
when hqd_gfx_clean_fault() cleans every XCC on adev?

Each XCP partition has its own kfd_node and device_queue_manager, but
gfx_v9_clean_shaders() iterates for_each_inst(xcc_id, adev->gfx.xcc_mask)
across all XCCs of adev. kgd2kfd_suspend() stops nodes in index order:

CPU0 (suspend)                    CPU1 (node 1 ih_wq)
--------------                    -------------------
                                  clean_process_queues_cpsch(node1->dqm)
                                    node1->dqm->fault_clean_in_progress =3D=
 true
                                    hqd_gfx_clean_fault(adev)
                                      gfx_v9_clean_shaders() -> node 0 XCCs
kgd2kfd_suspend()
  stop_cpsch(node0->dqm)
    fault_clean_in_progress false
    pm_uninit(), free fence_mem   <-- tears down under active cleaner

Sibling partitions also leave their queues mapped or remap them while the
cleaner runs when enforce isolation is off, and kfd->ih_wq is allocated with
max_active =3D num_nodes so sibling partitions can run concurrent cleaners =
on
distinct DQMs. Scoping hqd_gfx_clean_fault() to the faulting node's xcc_mask
or coordinating cleaner state across all nodes on kfd_dev would close this
gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223122155.1797=
276-1-amber.lin@amd.com?part=3D1
