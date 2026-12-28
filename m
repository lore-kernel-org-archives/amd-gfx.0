Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DDC606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 12:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG8tEnro
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D20FE10E844;
	Mon, 28 Dec 2026 12:16:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2F2610E844
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 12:16:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 852A5434C2;
 Mon, 28 Dec 2026 12:16:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 563821F000D9;
 Mon, 28 Dec 2026 12:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798460194;
 bh=XMNrwDL0V7Umf6tGls65ALDD6deP5L90C4eoDIZty98=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YG8tEnroXTLWHeeAb5GxngqR3ABvgwfianIjEIak7X2I24BKF0iPbtt9Xwq8dt7sd
 Rn34mWwDvtVWN9dk2lGIvkA2jQhNvi5/FyRaJlgBCRNQYiKX4Iw++IB8puQLJx/rYy
 jBv26AbXfBXmoeCEr5q7EPGPSXy1vl6yME6kJD9eBqCVRQYZWB+NypRWIBlw8CIanN
 CO+TA8PIJk0vn6PEsLcGh7Sga+fZ3yLtDP5PRK2TkA3KldnW++7Ho4rrhaTeX+XsGh
 GD4RIyiloA3eOO+I4uwRcm9YSEgJOqqVXK08wuxGjois74xnfHeHMFMF7QB2eBOMj1
 i6QCNhMry1/XA==
Message-ID: <sashiko-outbox-290363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdkfd: Fix dqm deadlock in
 clean_process_queues_cpsch
To: "Amber Lin" <amber.lin@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261228120032.3208755-2-amber.lin@amd.com>
References: <20261228120032.3208755-1-amber.lin@amd.com>
 <20261228120032.3208755-2-amber.lin@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:16:33 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdkfd: unlocked enforce_isolation check leaves dqm_lock
  deadlocks
- [High] drm/amdkfd: clean_process_queues_cpsch() unlock breaks XCC
  fault isolation
- [Medium] drm/amdkfd: unsafe dqm_unlock() and enum check break
  fault-cleaner exclusion
- [Medium] drm/amdkfd: racy enforce_isolation check in
  clean_process_queues_cpsch()
- [Medium] drm/amdkfd: clean_process_queues_cpsch() stalls IH workqueue
  under isolation
--

commit b3e17cdd189330ffd6770da469b6b6e7bc7ed190
Author: Amber Lin <amber.lin@amd.com>

drm/amdkfd: Fix dqm deadlock in clean_process_queues_cpsch

This commit drops the KFD dqm lock around hqd_gfx_clean_fault() in
clean_process_queues_cpsch() when enforce_isolation is enabled on the
partition, avoiding a self-deadlock when the GFX ring calls halt_cpsch().

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/driv=
ers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index a585e06a1c936..41b3165cfb828 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c

[ ... ]

> @@ -1693,8 +1694,24 @@ static int clean_process_queues_cpsch(struct devic=
e_queue_manager *dqm,
>  			    false);
> =20
>  	if (!retval) {
> -		/* Only the XCCs of this node, other partitions have their own DQM */
> -		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev, dqm->dev->xcc_m=
ask);
> +		if (!dqm->dev->adev->enforce_isolation[xcp_id])
> +			/* Only the XCCs of this node, other partitions have their own DQM */
> +			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev, dqm->dev->xcc_=
mask);

[Severity: High]
Can reading enforce_isolation[xcp_id] without enforce_isolation_mutex still
deadlock on dqm_lock() or invert lock order?

If clean_process_queues_cpsch() reads 0 and keeps dqm_lock(dqm) held across
hqd_gfx_clean_fault(), a concurrent sysfs write in
amdgpu_gfx_set_enforce_isolation() can set AMDGPU_ENFORCE_ISOLATION_ENABLE
before amdgpu_gfx_enforce_isolation_ring_begin_use() re-checks it under
enforce_isolation_mutex.  That thread then calls halt_cpsch() ->
dqm_lock(dqm) and self-deadlocks while holding reset_domain->sem, wedging
ih_wq and GPU reset recovery.

Even when enforce_isolation[xcp_id] stays 0, if
adev->gfx.enable_cleaner_shader is true,
amdgpu_gfx_enforce_isolation_ring_begin_use() unconditionally takes
enforce_isolation_mutex while dqm_lock(dqm) is held.  Because
amdgpu_gfx_set_enforce_isolation() does not cancel pending
enforce_isolation[i].work when disabling isolation, a queued worker can run
concurrently in the reverse lock order:

CPU0                              CPU1
----                              ----
lock(&dqm->lock_hidden)
                                  lock(&adev->enforce_isolation_mutex)
lock(&adev->enforce_isolation_mutex)
                                  lock(&dqm->lock_hidden)

 *** DEADLOCK ***

CPU0: clean_process_queues_cpsch() -> hqd_gfx_clean_fault() ->
      amdgpu_gfx_enforce_isolation_ring_begin_use()
CPU1: amdgpu_gfx_enforce_isolation_handler() ->
      amdgpu_amdkfd_start_sched() -> unhalt_cpsch()

[Severity: Medium]
Could the unlocked check of enforce_isolation[xcp_id] also trigger a lockdep
circular-locking warning on multi-XCP setups?

When one partition has enforce_isolation disabled and another has it enable=
d,
clean_process_queues_cpsch() takes dqm->lock_hidden ->
enforce_isolation_mutex on the disabled partition while
amdgpu_gfx_enforce_isolation_handler() takes enforce_isolation_mutex ->
dqm->lock_hidden on the enabled partition.  Because all DQMs share the same
lockdep class for lock_hidden, lockdep will report a circular locking
dependency even without a concurrent sysfs toggle.

> +		else {
> +			/* When enforce_isolation is enabled, the fault cleaner
> +			 * runs a shader through GFX ring where the GFX ring
> +			 * ends up calling halt_cpsch(), which also needs to
> +			 * take the dqm lock, so we need to unlock here to
> +			 * avoid deadlock. enforce_isolation doesn't allow
> +			 * concurrent processes running, so it's safe to
> +			 * release the lock for hqd_gfx_clean_fault(gfx), and
> +			 * take it back to kfd once hqd_gfx_clean_fault finishes.
> +			 */
> +			dqm_unlock(dqm);
> +			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev,
> +							       dqm->dev->xcc_mask);
> +			dqm_lock(dqm);
> +		}

[Severity: Medium]
Does testing !enforce_isolation[xcp_id] drop dqm_lock() when halt_cpsch()
will never run?

adev->enforce_isolation[xcp_id] is a four-value enum, and
amdgpu_gfx_enforce_isolation_ring_begin_use() only calls halt_cpsch() when
adev->gfx.enable_cleaner_shader is true and enforce_isolation[idx] equals
AMDGPU_ENFORCE_ISOLATION_ENABLE.  For AMDGPU_ENFORCE_ISOLATION_ENABLE_LEGAC=
Y,
AMDGPU_ENFORCE_ISOLATION_NO_CLEANER_SHADER, or !enable_cleaner_shader, this
branch drops dqm_lock(dqm) while dqm->sched_halt stays false.

Contrary to the comment, AMDGPU_ENFORCE_ISOLATION_ENABLE only sets
concurrent_proc_cnt =3D 1 in pm_runlist_v9(); it does not stop other KFD
processes from acquiring dqm_lock(dqm) and mapping queues onto hardware whi=
le
hqd_gfx_clean_fault() is running.  Unrelated waves can then inherit stale T=
CP
XNACK scoreboard state and silently drop VMEM operations, defeating commit
a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race").

[Severity: High]
Is releasing dqm_lock() across hqd_gfx_clean_fault() safe against remapping
queues onto uncleaned XCCs?

After dqm_unlock(dqm), dqm->sched_halt remains false until halt_cpsch() run=
s.
Before that, amdgpu_gfx_enforce_isolation_ring_begin_use() calls
amdgpu_gfx_enforce_isolation_wait_for_kfd(), which can sleep
GFX_SLICE_PERIOD_MS (250 ms) while kfd_compute_active() stays true, leaving
a window for concurrent KFD ioctls to call map_queues_cpsch() onto uncleaned
XCCs.

On multi-XCC partitions, gfx_v9_clean_shaders() submits and waits on one XCC
at a time.  Each amdgpu_ring_commit() schedules enforce_isolation[idx].work
before dma_fence_wait() returns, so between XCCs the handler can unhalt KFD
and remap queues onto XCCs that have not yet been cleaned:

ih_wq (clean_process_queues_cpsch)  kworker (enforce_isolation.work)
dqm_unlock(dqm)
gfx_v9_clean_shaders() [XCC 0]
  amdgpu_ring_commit()
    schedule_delayed_work(...)
  dma_fence_wait() [XCC 0 done]
gfx_v9_clean_shaders() [XCC 1]
  ..._wait_for_kfd() -> msleep(250)
                                    amdgpu_gfx_enforce_isolation_handler()
                                      amdgpu_amdkfd_start_sched()
                                        unhalt_cpsch()
                                          execute_queues_cpsch()
                                            <-- remaps onto uncleaned XCC 1

Any wave mapped onto an uncleaned XCC can inherit the faulting wave's XNACK
state and silently drop VMEM operations.

>  		retval =3D map_queues_cpsch(dqm);
>  	}
>  	up_read(&dqm->dev->adev->reset_domain->sem);

[Severity: Medium]
Will running the multi-XCC fault cleaner through enforce_isolation stall
interrupt_wq and leave KFD queues halted?

In gfx_v9_clean_shaders(), each XCC iteration calls
amdgpu_gfx_enforce_isolation_wait_for_kfd().  Because queue eviction does n=
ot
decrement compute_profile and wait_for_kfd() does not update
enforce_isolation_jiffies[idx] when wait is true, every XCC sleeps 250 ms (=
up
to 2000 ms across 8 XCCs in SPX mode) on the single per-node interrupt_wq
worker while holding reset_domain->sem.  This stalls all KFD interrupt
handling and GPU resets and risks overflowing ih_fifo.

Between XCC iterations, enforce_isolation[idx].work also thrashes HIQ by
calling unhalt_cpsch() only for the next XCC to call halt_cpsch() again.
When the final XCC finishes, dqm->sched_halt is still true, so
map_queues_cpsch(dqm) returns 0 immediately and leaves healthy KFD processes
on the partition halted for another 250 ms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228120032.3208=
755-1-amber.lin@amd.com?part=3D2
