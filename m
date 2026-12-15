Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5853E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzQ35P76
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC73910E6AF;
	Tue, 15 Dec 2026 08:26:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 706FB10E775;
 Tue, 15 Dec 2026 08:26:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1CF75413D1;
 Tue, 15 Dec 2026 08:26:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A401C1F01565;
 Tue, 15 Dec 2026 08:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797323212;
 bh=5wVMILTpFfwy26Qk4fTBW08Qv8lLqYRJn/R9em8NHn8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DzQ35P76lTOcRFA07YlfhivOYIUfY4Jr9GQhGuKVWsy/M7JCzZ5TZlzmydSBFCI6b
 DHvNTzzRMcqP6Ba3iLEI8ndTYPh0BFgQXASxJ+6kPRyb4dCnBiWVD27ysClDV7YU0A
 mJSigkNA9qlv2or+Ohwv47CQ/hSphYw3Sr7V7XiKZtZmm8yk7T2RTlQgBMqrNKX/KV
 l7xy9W1s5zvU/N76bhNRJ29FROUK5GnNMFm7Z36xyu4tZygK0TrHLeXGdw0VbRcSgo
 hagUkA2AG7Cr0YP3rLK+tkqD+X2EkOyj+TrGw3kQiloVPGtayXtS/BBXJ33Yri++oS
 JSol+W9T7EY8Q==
Message-ID: <sashiko-outbox-270204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
To: "Craig Andrews" <candrews@integralblue.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214212544.37708-1-candrews@integralblue.com>
References: <ed850bcc-6bde-4849-b6c5-148f1ace2fbe@amd.com>
 <20261214212544.37708-1-candrews@integralblue.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:26:51 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/amdgpu: soft recovery misses timed-out and newly popped
  context jobs
- [Medium] drm/amdgpu: amdgpu_ring_soft_recovery() poisons context on
  signaled fence
- [Medium] drm/amdgpu: lock split in amdgpu_ring_soft_recovery() races
  fence signaling
- [Medium] drm/amdgpu: amdgpu_ring_set_context_error() races on
  finished.error
- [Medium] drm/amdgpu: amdgpu_ring_set_context_error() misses other
  queues sharing VMID
- [Medium] drm/amdgpu: wait, export, and dep ioctls fail early while
  queued jobs run
- [Low] drm/amdgpu: incorrect Fixes trailer citing 71eaac368dcc instead
  of 829798c789f5
--

commit a3fa47bdf2826c0f5e755f65b3955c533039346c
Author: Craig Andrews <candrews@integralblue.com>

> drm/amdgpu: fail the guilty context's queued jobs on soft recovery
>
> Soft recovery sets -ENODATA only on the fence of the timed out job. The
> jobs of the same context that are already on the ring then run normally
> and signal without an error.
>
> The error is meant to be passed on to later jobs of the context:
> amdgpu_job_prepare_job() fails a job when the job popped before it
> has an error, and the CS ioctl fails when the last scheduled job has
> one. But the job after the timed out one is usually already on the
> ring, and the job after that is popped as soon as the timed out job
> signals, while the one before it still runs without an error. So the
> error is lost, and userspace keeps using the incomplete results of the
> killed job.
>
> Reproduced on Polaris10 with a Vulkan compute dispatch that runs longer
> than lockup_timeout, with more submissions queued behind it:
>
>   amdgpu 0000:08:00.0: ring comp_1.1.0 timeout, but soft recovered
>
> About two thirds of the dispatch results are never written, but every
> later vkQueueSubmit() returns VK_SUCCESS. Without the extra queued
> submissions, the next vkQueueSubmit() returns VK_ERROR_DEVICE_LOST as
> expected.
>
> Before the soft recovery, also set the error on the scheduler fences of
> the unfinished jobs of the same context on this ring. Do it before the
> recovery, so that none of them can signal without the error in between.
> The next job then gets the error from amdgpu_job_prepare_job(), and so
> does every job after it.
>
> Fixes: 71eaac368dcc ("drm/amdgpu: add entity error check in amdgpu_ctx_ge=
t_entity")
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6294
> Signed-off-by: Craig Andrews <candrews@integralblue.com>

[Severity: Low]
Should the Fixes: tag point to 829798c789f5 ("drm/amdgpu: Forward soft
recovery errors to userspace") instead of 71eaac368dcc ("drm/amdgpu: add
entity error check in amdgpu_ctx_get_entity")?

At 71eaac368dcc, amdgpu_job_prepare_job() still explicitly ignored
-ENODATA from soft recovery.  Forwarding soft-recovery errors to later
jobs and userspace was introduced by 829798c789f5, so citing 71eaac368dcc
risks backporting this change to kernels where -ENODATA is ignored.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 411c74802d20c..306fcb2793bc7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -428,6 +428,33 @@ void amdgpu_ring_emit_reg_write_reg_wait_helper(stru=
ct amdgpu_ring *ring,
>  	amdgpu_ring_emit_reg_wait(ring, reg1, mask, mask);
>  }
> =20
> +/*
> + * Fail the jobs of the guilty context that are already on the ring, so =
that
> + * none of them signals without an error. Jobs not yet on the ring get t=
he
> + * error from amdgpu_job_prepare_job().
> + */
> +static void amdgpu_ring_set_context_error(struct amdgpu_ring *ring,
> +					  struct dma_fence *guilty, int error)
> +{
> +	u64 context =3D container_of(guilty, struct amdgpu_fence, base)->contex=
t;
> +	struct drm_sched_job *s_job;
> +	struct dma_fence *f;
> +	unsigned long flags;
> +
> +	spin_lock(&ring->sched.job_list_lock);
> +	list_for_each_entry(s_job, &ring->sched.pending_list, list) {
> +		f =3D &s_job->s_fence->finished;
> +		if (f->context !=3D context)
> +			continue;

[Severity: Medium]
As reported by Christian K=C3=B6nig on v1 [1], does filtering by f->context=
 on
only the timed-out ring miss other jobs running under the same killed
VMID?

All four hardware soft_recovery callbacks issue SQ_CMD with CHECK_VMID=3D1
and VM_ID=3Dvmid, which kills all active shader waves for that VMID across
the shader array.  Since a VMID is owned per amdgpu_vm and shared across
all contexts and GFX or compute entities of the same application, while
each drm_sched_entity allocates its own fence context, sibling entities
on this ring or other rings have their waves killed yet signal with
error 0.

[Severity: Medium]
Can amdgpu_ring_set_context_error() still lose -ENODATA because
ring->sched is not stopped while scanning pending_list?

drm_sched_job_timedout() unlinks the timed-out job from pending_list
before calling amdgpu_job_timedout(), and amdgpu_ring_soft_recovery()
does not stop ring->sched or set -ENODATA on the timed-out job's
s_fence->finished:

CPU0 (work_tdr)                     CPU1 (submit_wq)
drm_sched_job_timedout()
  list_del_init(&job->list)
amdgpu_job_timedout()
  amdgpu_ring_soft_recovery()
                                    drm_sched_run_job_work()
                                      drm_sched_entity_pop_job()
                                        entity->last_scheduled =3D &new_f
    amdgpu_ring_set_context_error()
      scan pending_list  <-- misses timed-out job and new job
                                      drm_sched_job_begin()
                                        list_add_tail(&new_job, ...)

Because the timed-out job's finished.error stays 0 during the up-to-10 ms
soft-recovery loop, a newly submitted or concurrently popped job passes
drm_sched_entity_error(), overwrites entity->last_scheduled, and signals
with error 0.  Walking pending_list while the scheduler is running also
bypasses the contract checked by __drm_sched_pending_job_iter_begin().

> +
> +		dma_fence_lock_irqsave(f, flags);
> +		if (!dma_fence_is_signaled_locked(f))
> +			dma_fence_set_error(f, error);
> +		dma_fence_unlock_irqrestore(f, flags);
> +	}
> +	spin_unlock(&ring->sched.job_list_lock);
> +}

[Severity: Medium]
Does writing s_job->s_fence->finished.error here introduce a data race
with live scheduler submission and completion?

Because ring->sched is still running, amdgpu_job_run() and
drm_sched_fence_finished() access finished->error without holding
s_fence->lock:

CPU0 (work_tdr)                     CPU1 (submit_wq / IRQ)
                                    drm_sched_fence_finished(s_fence, err)
                                      dma_fence_set_error(&finished, err)
amdgpu_ring_set_context_error()
  dma_fence_lock_irqsave(f)
  dma_fence_set_error(f, -ENODATA)  <-- data race, overwrites err
  dma_fence_unlock_irqrestore(f)
                                      dma_fence_signal(&finished)

amdgpu_job_run() similarly writes -ECANCELED and reads finished->error
unlocked after drm_sched_job_begin() adds the job to pending_list, so
this can trigger KCSAN warnings and overwrite another error code with
-ENODATA.

[Severity: Medium]
Can setting -ENODATA on an unsignaled s_fence->finished cause wait,
fence-export, and dependency ioctls to fail before the queued job
finishes on the GPU?

Soft recovery unblocks the timed-out job, but a follow-up job already on
the ring still runs on hardware while its s_fence->finished is
entity->last_scheduled.  Because drm_sched_entity_error() reads
fence->error without checking whether the fence has signaled,
amdgpu_ctx_get_entity() immediately returns -ENODATA.

As a result, AMDGPU_WAIT_CS (amdgpu_cs_wait_ioctl()) and
AMDGPU_WAIT_FENCES return -ENODATA without waiting for the active job to
complete, breaking userspace buffer-reuse synchronization, and
AMDGPU_FENCE_TO_HANDLE and amdgpu_cs_p2_dependencies() fail early as
well.

[ ... ]

> @@ -453,6 +480,7 @@ bool amdgpu_ring_soft_recovery(struct amdgpu_ring *ri=
ng, unsigned int vmid,
>  	if (!dma_fence_is_signaled_locked(fence))
>  		dma_fence_set_error(fence, -ENODATA);
>  	dma_fence_unlock_irqrestore(fence, flags);
> +	amdgpu_ring_set_context_error(ring, fence, -ENODATA);

[Severity: Medium]
Can this poison a healthy context with -ENODATA when the timed-out job
has already finished?

amdgpu_job_timedout() runs amdgpu_job_core_dump() before calling
amdgpu_ring_soft_recovery(), leaving a window for a slow job to signal
cleanly with error 0.  When dma_fence_is_signaled_locked(fence) is
already true, soft recovery never runs, yet
amdgpu_ring_set_context_error() still marks queued jobs of the context
with -ENODATA.

Because drm_sched_fence_finished() preserves finished.error when result
is 0, the queued job signals with -ENODATA and causes all future
submissions on that healthy entity to fail.  Guarding this call on the
!dma_fence_is_signaled_locked(fence) check would avoid false poisoning.

[Severity: Medium]
Does releasing ring->fence_drv.lock before calling
amdgpu_ring_set_context_error() leave a race window where queued jobs
still signal with error 0?

amdgpu_fence_process() runs in IRQ or timer context without
job_list_lock, so it can signal both the timed-out fence and a short
queued job behind it as soon as dma_fence_unlock_irqrestore() drops
ring->fence_drv.lock:

CPU0 (work_tdr)                     CPU1 (<hardirq>)
amdgpu_ring_soft_recovery()
  dma_fence_lock_irqsave(fence)
  dma_fence_set_error(fence, -ENODATA)
  dma_fence_unlock_irqrestore(fence)
                                    amdgpu_fence_process()
                                      dma_fence_signal(fence)
                                      dma_fence_signal(next_hw_fence)
                                        drm_sched_fence_finished(..., 0)
  amdgpu_ring_set_context_error()
    dma_fence_is_signaled_locked(f)  <-- already signaled with 0

Because the queued job's s_fence->finished is already signaled when
amdgpu_ring_set_context_error() locks it, -ENODATA is skipped and the
context error is lost.

[1] https://lore.kernel.org/r/ed850bcc-6bde-4849-b6c5-148f1ace2fbe@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214212544.3770=
8-1-candrews@integralblue.com?part=3D1
