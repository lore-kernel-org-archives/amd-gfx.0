Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976D4606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 08:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeurvLW6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D7D110E061;
	Mon, 21 Dec 2026 08:51:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F80710E8A6
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 08:51:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4F4FF415D7;
 Mon, 21 Dec 2026 08:51:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EC0B1F000DB;
 Mon, 21 Dec 2026 08:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797843105;
 bh=zj8MNML+1kkAsAsT0JXlQ9EdzOGj2Sk2QOC2P0Prok4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UeurvLW64VuU836kQYAqv1KVeGK7RShcBRpql4qMwnhrb7OrWbfRfWrR4g3p+i6hN
 lIphsVUopAmOdxNYwL2BCTg4Qfpw45GnINaHTBgrh4kpuocmEOVjt+U9hTE2aETKnU
 SofQVaePII1o8dWhAL/s9JYZYLqgwV515XQEA2aRZwk+L30AHBTciSx9GaZbti2XDd
 gExe2cmnivZlEB/Jw5FOav6vw1cxAmyO42d4sFBg1B7NAtskiGzQJjlXYZnjAp15sB
 M6Sp/j0KKIptEcNbLAI/f8xiu2fQfQNywSv8gy+u9+yFOcytBZSVAKCTwboJggFxC6
 qKaaowcp3V+XA==
Message-ID: <sashiko-outbox-281273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/amdgpu: skip the reset when the timed out job
 has signaled
To: "Craig Andrews" <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261221060209.195066-2-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
 <20261221060209.195066-2-candrews@integralblue.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:51:44 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_job_timedout() omits s_fence->finished
  signaled check
- [Medium] drm/amdgpu: race between concurrent amdgpu_fence_process()
  and timeout check
- [Medium] drm/amdgpu: unmarked reads of s_fence->parent race with
  smp_store_release()
--

commit a258282fa87658e40b8cdc2be03b0c4788dbda0c
Author: Craig Andrews <candrews@integralblue.com>

drm/amdgpu: skip the reset when the timed out job has signaled

This commit processes ring fences at the start of amdgpu_job_timedout() and
returns DRM_GPU_SCHED_STAT_NO_HANG when the job's parent fence has already
signaled, skipping coredump and reset.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_job.c
> index 8689a3c933b27..9fde07a20cf59 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -102,6 +102,22 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(s=
truct drm_sched_job *s_job)
>  		return DRM_GPU_SCHED_STAT_ENODEV;
>  	}
> =20
> +	/*
> +	 * A reset started for another ring of the same IP block can complete
> +	 * this job (re-emitted, or skipped because its context was guilty)
> +	 * while this timeout is already pending. The job is not hung then, and
> +	 * another reset would only cancel the work of other rings again.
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
Should this check also test dma_fence_is_signaled(&s_job->s_fence->finished=
),
matching drm_sched_job_is_signaled()?

When amdgpu_job_run() skips amdgpu_ib_schedule() (for example because
finished->error < 0), it returns NULL without emitting job->hw_fence.
drm_sched_fence_scheduled() then leaves s_fence->parent NULL while
drm_sched_job_done() signals &s_fence->finished.

If work_tdr runs before work_free_job removes the job from pending_list,
recovery proceeds with an uninitialized job->hw_fence.  When
amdgpu_device_gpu_recover() calls dma_fence_get_status(&job->hw_fence->base=
),
it hits a NULL pointer dereference on fence->lock.

[Severity: Medium]
Can a concurrent amdgpu_fence_process() still let a completed job trigger a
spurious reset here?

amdgpu_fence_process() advances drv->last_seq via atomic_cmpxchg() before
signaling the fences in that range, and amdgpu_fence_ops has no .signaled
callback so dma_fence_is_signaled() only tests DMA_FENCE_FLAG_SIGNALED_BIT:

CPU0 (<hardirq>)                  CPU1 (work_tdr)
amdgpu_fence_process()
  atomic_cmpxchg(&drv->last_seq,
                 last_seq, S)
                                  amdgpu_job_timedout()
                                    amdgpu_fence_process()
                                      seq =3D=3D last_seq -> returns false
                                    dma_fence_is_signaled(parent)
                                      <-- still false, starts reset
  dma_fence_signal(fence_S)

If CPU0 has claimed the sequence but not yet called dma_fence_signal(),
CPU1 treats the job as hung and falls through to coredump and recovery,
disrupting active work on the ring or IP block.

[Severity: Medium]
Can the plain reads of s_job->s_fence->parent race with
drm_sched_fence_set_parent()?

drm_sched_run_job_work() on submit_wq adds the job to pending_list before
drm_sched_fence_set_parent() publishes s_fence->parent with
smp_store_release().  Because work_tdr runs on adev->reset_domain->wq (for
instance via drm_sched_fault()) without stopping submit_wq, they can race:

CPU0 (submit_wq)                  CPU1 (reset_domain->wq)
drm_sched_run_job_work()
  drm_sched_job_begin(s_job)
  run_job(s_job)
  drm_sched_fence_set_parent()
    smp_store_release(&parent, f)
                                  amdgpu_job_timedout()
                                    s_job->s_fence->parent
                                      <-- data race / missing acquire
                                    dma_fence_is_signaled(
                                      s_job->s_fence->parent)

Reading s_job->s_fence->parent twice with plain loads is a data race and
lacks acquire ordering before dma_fence_is_signaled() dereferences the
fence.  Loading it once with smp_load_acquire() into a local pointer, as
drm_sched_fence_set_deadline_finished() does, avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221060209.1950=
66-1-candrews@integralblue.com?part=3D1
