Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698A4606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 10:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9b6xwOm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05FC510F06C;
	Wed, 23 Dec 2026 10:07:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB5B110EFD3
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 10:07:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5F9F340978;
 Wed, 23 Dec 2026 10:07:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1A11F000D9;
 Wed, 23 Dec 2026 10:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798020443;
 bh=ZHmyCH03F3XukmAuPh96a8ewo9/p/6WpRLU6xZayS5c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=i9b6xwOmPeCGQunLBGlGHJ+TNJG/3tNsHt3wbPuUPS1Mew3/sd1Xvd21m8H++4u6p
 ty4JeIyrM66CZaLG6+E0LlW8iz3wHPkwGfNR2WCxq0aNRhgD917Ca/MvfqwUA+E5Us
 gS420R7nV0hc7zQnGb4uj+zcZ+M8UMLaNR3P34CUoRPovn/PKb4Fk+vyagf9xPpW+u
 cQtCEUXySC5GDu1GHQUjm5WNOwT8bbPL6/wrwW/6vGTvzApgFQ7ZKQrYCNL8vuhbFV
 r2mJimpvjcVH8ptb6GAbzlK4DNHpzDmbEYliVY3cmEhCDH6tIlC11tPUbkEgEnwd1Y
 1cbpAZxXeIt9Q==
Message-ID: <sashiko-outbox-285890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu/userq: use trylock for queue map and unmap
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223095518.1068677-1-Jesse.Zhang@amd.com>
References: <20261223095518.1068677-1-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 10:07:22 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Critical] drm/amdgpu: premature eviction fence signal leaves userqs
  mapped in HW
- [Critical] drm/amdgpu: DMA UAF in amdgpu_userq_destroy() on
  unmap_helper() -EPERM
- [Critical] drm/amdgpu: UAF of queue in reset handlers on
  amdgpu_userq_create() fail
- [High] drm/amdgpu: ABBA deadlock in amdgpu_userq_evict_all() on unmap
  contention
- [High] drm/amdgpu: userqs stranded unmapped on restore map_helper()
  contention
- [High] drm/amdgpu: amdgpu_userq_destroy() frees resources while queue
  mapped
- [High] drm/amdgpu: -EPERM contention breaks userq suspend, resume, and
  hw fini
- [High] drm/amdgpu: userq unmap -EPERM escalates lock contention to
  reset storms
- [Medium] drm/amdgpu: userq map/unmap return -EPERM on reset lock
  contention
--

commit 7f0d5b998314bca47c0e729e39d309814c8ed19d
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/userq: use trylock for queue map and unmap

This commit replaces the blocking rwsem_read guard in
amdgpu_userq_unmap_helper() and amdgpu_userq_map_helper() with
down_read_trylock() on adev->reset_domain->sem, returning -EPERM on
contention.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 783459f1c8414..09c6289e41c79 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -384,7 +384,9 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_us=
ermode_queue *queue)
>  	int r;
> =20
>  	/* The reset changes the queue state and the MES is unusable meanwhile =
*/
> -	guard(rwsem_read)(&adev->reset_domain->sem);
> +	if (!down_read_trylock(&adev->reset_domain->sem))
> +		return -EPERM;
> +
>  	if ((queue->state =3D=3D AMDGPU_USERQ_STATE_MAPPED) ||
>  	    (queue->state =3D=3D AMDGPU_USERQ_STATE_PREEMPTED)) {

[Severity: High]
Can returning -EPERM here still trigger an ABBA deadlock through
amdgpu_userq_evict_all()?

When down_read_trylock() fails, amdgpu_userq_evict_all() treats -EPERM as an
unmap failure, schedules uq_mgr->reset_work onto the single-threaded
adev->reset_domain->wq, and blocks in flush_work(&uq_mgr->reset_work) while
holding uq_mgr->userq_mutex inside dma_fence_begin_signalling().

CPU0                              CPU1
----                              ----
lock(&uq_mgr->userq_mutex)
                                  down_write(&adev->reset_domain->sem)
flush_work(&uq_mgr->reset_work)
                                  lock(&uqm->userq_mutex)

 *** DEADLOCK ***

CPU0: amdgpu_eviction_fence_suspend_worker() -> amdgpu_userq_evict() ->
      amdgpu_userq_evict_all()
CPU1: amdgpu_device_gpu_recover() -> amdgpu_do_asic_reset() ->
      amdgpu_ib_ring_tests() -> amdgpu_gfx_enforce_isolation_ring_begin_use=
()
      -> amdgpu_userq_stop_sched_for_enforce_isolation()

Because amdgpu_device_stop_pending_resets() only runs after
amdgpu_do_asic_reset() returns, it cannot cancel reset_work before the
deadlock occurs, hanging both GPU recovery and eviction fence signaling.

[Severity: Critical]
Does bailing out with -EPERM allow amdgpu_eviction_fence_suspend_worker() to
signal the eviction fence while user queues remain mapped in hardware?

In amdgpu_userq_evict_all(), -EPERM schedules and flushes uq_mgr->reset_work
without retrying amdgpu_userq_unmap_helper().  During a non-VRAM-losing
reset such as mode2, amdgpu_userq_post_reset() re-maps the queue via
userq_funcs->map() and amdgpu_device_stop_pending_resets() cancels
reset_work before flush_work() returns.

amdgpu_userq_evict() then drops the error and
amdgpu_eviction_fence_suspend_worker() unconditionally calls
dma_fence_signal(ev_fence).  TTM and MMU notifiers can then evict and
reallocate BOs while CP and MES still execute the mapped queue, causing GPU
DMA use-after-free and cross-process VRAM corruption.

[Severity: Critical]
Can amdgpu_userq_destroy() free live DMA buffers while the queue is still
mapped on MES hardware when down_read_trylock() fails?

If a writer that does not reset MES, such as amdgpu_ip_block_soft_reset(),
acquires adev->reset_domain->sem between amdgpu_userq_detach_doorbell() and
amdgpu_userq_unmap_helper(), unmap_helper() returns -EPERM without calling
userq_funcs->unmap().  amdgpu_userq_destroy() only queues reset_work
asynchronously without waiting and immediately frees the seq64 fence slot,
MQD BO, fw_obj BO, WPTR BO, and doorbell BO while MES still references them.

Skipping mes_userq_unmap() without resetting MES also leaks the gang context
index and mes->userq_hw_queue_count.

[Severity: High]
In amdgpu_userq_destroy(), does erasing the queue from
adev->userq_doorbell_xa before amdgpu_userq_unmap_helper() also hide the
queue from GPU recovery when down_read_trylock() fails?

amdgpu_userq_detach_doorbell() takes and releases adev->reset_domain->sem
around xa_erase_irq(), opening a window for an in-progress GPU reset to
acquire reset_domain->sem before unmap_helper() runs.  Because the queue is
already absent from userq_doorbell_xa, amdgpu_userq_pre_reset() skips it,
and amdgpu_userq_destroy() then frees fence_drv, the MQD and doorbell BOs,
and the queue struct without waiting for the queue to be unmapped.

[Severity: High]
Will returning -EPERM from amdgpu_userq_unmap_helper() escalate routine
reset_domain->sem contention into full-ASIC reset storms?

Both amdgpu_userq_evict_all() and amdgpu_userq_destroy() treat any non-zero
return as a wedged MES failure and schedule uq_mgr->reset_work, which sets
AMDGPU_NEED_FULL_RESET and invokes amdgpu_device_gpu_recover() with a NULL
job.  When a writer holds reset_domain->sem without calling
amdgpu_device_stop_pending_resets(), such as amdgpu_ip_block_soft_reset(),
concurrent eviction or teardown across multiple clients queues back-to-back
full ASIC resets on the single-threaded reset_domain->wq, stalling all GPU
workloads and TTM eviction waiters.

[ ... ]

> @@ -412,7 +416,8 @@ static int amdgpu_userq_map_helper(struct amdgpu_user=
mode_queue *queue)
>  	int r;
> =20
>  	/* The reset changes the queue state and the MES is unusable meanwhile =
*/
> -	guard(rwsem_read)(&adev->reset_domain->sem);
> +	if (!down_read_trylock(&adev->reset_domain->sem))
> +		return -EPERM;
>  	if (queue->state =3D=3D AMDGPU_USERQ_STATE_UNMAPPED) {

[Severity: High]
Can a failed down_read_trylock() here leave all user queues in a process
permanently unmapped after eviction?

amdgpu_userq_vm_validate_and_restore_queue() calls amdgpu_evf_mgr_rearm() to
install a new unsignaled eviction fence before calling
amdgpu_userq_restore_all().  When amdgpu_userq_map_helper() returns -EPERM,
queue->state stays AMDGPU_USERQ_STATE_UNMAPPED, the new eviction fence is
not rolled back, and amdgpu_userq_restore_worker() exits without
rescheduling resume_work.

Subsequent calls to amdgpu_userq_restore_worker() and
amdgpu_userq_ensure_ev_fence() return early because the eviction fence is
unsignaled, and amdgpu_userq_post_reset() only remaps queues in
AMDGPU_USERQ_STATE_HUNG, stalling userspace submissions indefinitely.

[Severity: Critical]
Does returning -EPERM during an active GPU reset cause a use-after-free of
queue in amdgpu_userq_pre_reset() and amdgpu_userq_post_reset()?

amdgpu_userq_create() inserts queue into adev->userq_doorbell_xa before
calling amdgpu_userq_map_helper().  Previously, map_helper() waited for the
reset to finish; now it fails immediately while GPU recovery holds
down_write(&adev->reset_domain->sem), and the error path erases and frees
queue without taking reset_domain->sem.

CPU0                              CPU1
amdgpu_userq_create()             amdgpu_device_gpu_recover()
  xa_insert_irq(..., queue)         down_write(&adev->reset_domain->sem)
                                    amdgpu_userq_pre_reset()
                                      xa_for_each(&adev->userq_doorbell_xa)
  amdgpu_userq_map_helper()
    down_read_trylock() -> -EPERM
  xa_erase_irq(..., index)
  kfree(queue)
                                      queue->state  <-- use-after-free

Both amdgpu_userq_pre_reset() and amdgpu_userq_post_reset() iterate
adev->userq_doorbell_xa via xa_for_each() relying solely on
reset_domain->sem without holding xa_lock, userq_mutex, or a queue kref, so
they can dereference the freed queue and its last_fence.

[Severity: High]
Are amdgpu_userq_suspend() and amdgpu_userq_resume() prepared for -EPERM
contention from these helpers?

None of amdgpu_device_suspend(), amdgpu_device_resume(), or
amdgpu_device_ip_fini_early() synchronize against adev->reset_domain->sem.
If amdgpu_userq_suspend() hits -EPERM mid-loop, amdgpu_device_suspend()
jumps to unwind_ip_phase1, leaving earlier user queues unmapped and KFD
suspended.

Similarly, -EPERM in amdgpu_userq_resume() aborts suspend rollback before
amdgpu_amdkfd_resume() or fails device resume before
amdgpu_device_ip_late_init(), and amdgpu_device_ip_fini_early() ignores the
return value of amdgpu_userq_suspend(), tearing down SMU and IP hardware
while queues remain mapped in MES.

[Severity: Medium]
Should transient reset_domain->sem contention return -EPERM here?

amdgpu_userq_create() propagates the return value of
amdgpu_userq_map_helper() directly to userspace from AMDGPU_USERQ_OP_CREATE,
which even before e6a8b8588f43 ("drm/amdgpu/userq: wait for GPU reset before
mapping or unmapping queues") waited on reset_domain->sem rather than
failing.  Returning -EPERM misreports a transient GPU reset as a permission
error to userspace and prevents internal callers from distinguishing lock
contention from a MES hardware failure; -EBUSY or -EAGAIN would fit
contention better.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223095518.1068=
677-1-Jesse.Zhang@amd.com?part=3D1
