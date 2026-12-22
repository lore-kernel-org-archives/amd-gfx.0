Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56448606A336
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 08:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HigZie7o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E162110E2C4;
	Tue, 22 Dec 2026 08:49:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A2B710E2C4
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 08:49:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B2DF1442AB;
 Tue, 22 Dec 2026 08:49:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857F71F000DA;
 Tue, 22 Dec 2026 08:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797929370;
 bh=08s+zTyOLkWBmqxQeP8BtrcLlxzS0MLJnArHLl2fLKY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HigZie7osGtSR60XrRTCtVQvu14jqP/8f8So8fQWO9j7gQMSaJer47mw3ZF3XBT84
 WBvkMv9pefmt4fhQdFzA0WCpAJgp35SznJ7H2gFiuXw+F9hnCFDv0tmtdufxaxpZCn
 NlG+gFw/7sqbUPmfXzm+wv+op1VyRTsxyX7yf513HIQe73qR1JWkuYgb8VTk2tz1iu
 5gTqHGX0xtYmqBE+6aPRDRMo10zHjbmiV0TBHSwL4yu79XfHujJ8rg1h8T3JIp+KiM
 m1iuyryMbZDMFD1id1fyypizeRVFYl/VCGPEUS6NvdtIdVWhv9ssMmz2RVXHZ8rEZX
 /8WRYezlFf97Q==
Message-ID: <sashiko-outbox-284020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: skip the reset when the timed out job
 has signaled
To: "Craig Andrews" <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222022546.24794-1-candrews@integralblue.com>
References: <20261222022546.24794-1-candrews@integralblue.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:49:30 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_job_timedout() omits s_fence->finished
  signaled check
- [Medium] drm/amdgpu: unmarked reads of s_fence->parent in
  amdgpu_job_timedout()
- [Medium] drm/amdgpu: race between amdgpu_fence_process() and timeout
  signaled check
--

commit 8fd794d8dddc98db0f9069cecb2646fd243bcbab
Author: Craig Andrews <candrews@integralblue.com>

drm/amdgpu: skip the reset when the timed out job has signaled

This commit processes pending ring fences at the start of
amdgpu_job_timedout() and skips recovery with DRM_GPU_SCHED_STAT_NO_HANG
if the timed out job's hardware fence has already signaled.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index 8689a3c933b27..6d39c3c4f2a34 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -102,6 +102,26 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(s=
truct drm_sched_job *s_job)
>  		return DRM_GPU_SCHED_STAT_ENODEV;
>  	}
> =20
> +	/*
> +	 * A reset started for another ring of the same IP block can complete
> +	 * this job (re-emitted, or skipped because its context was guilty)
> +	 * while this timeout is already pending. The job is not hung then, and
> +	 * another reset would only cancel the work of other rings again.
> +	 *
> +	 * This can run about 100 us after that reset, when the GPU has written
> +	 * the fence but its interrupt was not handled yet, so process the
> +	 * fences here.
> +	 */
> +	amdgpu_fence_process(ring);
> +	if (s_job->s_fence->parent &&
> +	    dma_fence_is_signaled(s_job->s_fence->parent)) {
> +		dev_info(adev->dev,
> +			 "ring %s timeout, but the job has signaled, skipping reset\n",
> +			 s_job->sched->name);
> +		drm_dev_exit(idx);
> +		return DRM_GPU_SCHED_STAT_NO_HANG;
> +	}

[Severity: Medium]
Can dma_fence_is_signaled() still return false here even when the hardware
fence has already completed?

amdgpu_fence_process() advances ring->fence_drv.last_seq with
atomic_cmpxchg() before looping over the claimed range to call
dma_fence_signal().  Because amdgpu_fence_ops has no .signaled callback,
dma_fence_is_signaled() only checks DMA_FENCE_FLAG_SIGNALED_BIT.

CPU0 (work_tdr)                   CPU1 (fence irq)
                                  amdgpu_fence_process()
                                    atomic_cmpxchg(&drv->last_seq, ..., S)
amdgpu_job_timedout()
  amdgpu_fence_process()
    seq =3D=3D last_seq -> return
  dma_fence_is_signaled()  <-- still false
                                    ...
                                    dma_fence_signal(fence)

If the fence interrupt handler claims sequence S first,
amdgpu_job_timedout() returns immediately from amdgpu_fence_process()
without waiting for CPU1 to signal the fence, and proceeds into a
coredump and spurious reset that cancels work on other rings.

[Severity: Medium]
Should this also check dma_fence_is_signaled(&s_job->s_fence->finished)?

When amdgpu_job_run() skips amdgpu_ib_schedule() because finished->error
is negative, s_fence->parent stays NULL and job->hw_fence stays
zero-initialized while drm_sched_job_done() signals &s_fence->finished.

If work_tdr pops that job before work_free_job removes it, checking only
s_fence->parent falls through into recovery.  amdgpu_device_gpu_recover()
then calls dma_fence_get_status(&job->hw_fence->base) with a NULL lock,
causing a NULL pointer dereference.

[Severity: Medium]
Is reading s_job->s_fence->parent without smp_load_acquire() a data race
against drm_sched_run_job_work()?

work_tdr runs on adev->reset_domain->wq while work_run_job runs on a
separate submit_wq that is not stopped yet.  drm_sched_run_job_work()
adds the job to pending_list before drm_sched_fence_set_parent()
publishes s_fence->parent with smp_store_release().

CPU0 (work_tdr)                   CPU1 (submit_wq)
                                  drm_sched_run_job_work()
                                    drm_sched_job_begin(s_job)
                                    amdgpu_job_run(s_job)
amdgpu_job_timedout()
  s_job->s_fence->parent  <-- unmarked load, no acquire
                                    drm_sched_fence_set_parent()
                                      smp_store_release(&s_fence->parent,
                                                        ...)

A fault interrupt calling drm_sched_fault() can run amdgpu_job_timedout()
in that window, racing with smp_store_release() without acquire ordering
(and seeing a NULL parent even if the hardware fence already signaled).

Loading s_job->s_fence->parent once with smp_load_acquire(), as
drm_sched_fence_set_deadline_finished() does, pairs with the release
store.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222022546.2479=
4-1-candrews@integralblue.com?part=3D1
