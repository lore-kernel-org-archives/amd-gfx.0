Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FEA606A336
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 09:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRQkVDzT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D74AC10E6B2;
	Mon, 21 Dec 2026 09:21:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2876F10E6B2
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 09:21:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D65DA404CC;
 Mon, 21 Dec 2026 09:21:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A844A1F000DC;
 Mon, 21 Dec 2026 09:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797844905;
 bh=l0sJab+YwXbWWmrZuItqHeCX3cUUugssOvgRizt1mgM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aRQkVDzTA4y3bK3LvMWMPBhw08hc46INz5qRzNb+oX2sOWHSKznvlfnj71qR7X+dN
 pRJsvzfgWjJahfJE+irDfSxr7iE5p1lFx76mWMt5TtLf63gD5wrgJWeguP6LepppFA
 OvUPtP8ihTOT+enoQWRddz9xanTOwaEiKcAFH4MbccPV6vE9YpfbMbJecxNr3GuYk+
 Eg7DbJZP44MPwh3X5Y2qFjJNptqJowVy+buYgVQRRMpWJkyTNBoVfGHEnDG9kSuEE3
 vQz1mgehgMsjcMh0NuhY1Koz7tTafvOj6xe2TS6cvIaDKj1wG2qLVWZ0yDpdWd9UJw
 xiT77MuiHpLTg==
Message-ID: <sashiko-outbox-281331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/amdgpu: give running jobs a second chance when
 blame is unclear
To: "Craig Andrews" <candrews@integralblue.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261221060209.195066-4-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
 <20261221060209.195066-4-candrews@integralblue.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:21:45 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: stale -ENODATA from soft_recovery persists on
  spared guilty_fence
- [Medium] drm/amdgpu: amdgpu_ring_spare_running_job() fails to skip
  signaled jobs
- [Medium] drm/amdgpu: COND_EXEC clear makes rings_busy falsely true for
  sparing
- [Medium] drm/amdgpu: amdgpu_job_timedout() blames spared job in wedged
  uevent
- [Medium] drm/amdgpu: concurrent re-emission fails to break CU
  starvation
--

commit 4fab266c4a8820d56318a6565e5556789f3bd282
Author: Craig Andrews <candrews@integralblue.com>

drm/amdgpu: give running jobs a second chance when blame is unclear

This commit adds a sparing mechanism to multi-ring soft resets so that
when a ring times out while other rings are still busy, the running jobs
on all affected rings are marked and re-emitted once without error.
Jobs marked in an earlier reset keep their remaining timeout on later
resets.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_ring.c
> index 538c6a7f41596..130b30d5bb6b7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -926,6 +926,41 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring =
*ring,

[ ... ]

> +static unsigned int amdgpu_ring_spare_running_job(struct amdgpu_ring *ri=
ng,
> +						  unsigned int mark)
> +{
> +	struct drm_sched_job *s_job;
> +	struct amdgpu_fence *af;
> +	unsigned int spared =3D 0;
> +
> +	if (!amdgpu_ring_sched_ready(ring))
> +		return 0;
> +
> +	spin_lock(&ring->sched.job_list_lock);
> +	s_job =3D list_first_entry_or_null(&ring->sched.pending_list,
> +					 struct drm_sched_job, list);
> +	if (s_job) {
> +		af =3D to_amdgpu_job(s_job)->hw_fence;
> +		if (mark && !af->spared_reset)
> +			af->spared_reset =3D mark;
> +		spared =3D af->spared_reset;
> +	}
> +	spin_unlock(&ring->sched.job_list_lock);
> +
> +	return spared;
> +}

[Severity: Medium]
Can amdgpu_ring_spare_running_job() pick an already-completed job at the
head of ring->sched.pending_list instead of the oldest unfinished one?

amdgpu_multi_ring_reset_helper_begin() calls drm_sched_wqueue_stop()
before the drain wait loop, which cancels work_free_job and stops
completed jobs from being unlinked.  With at least two pipelined
submissions on a collateral ring (the default, since
amdgpu_sched_hw_submission >=3D 2), a job that finishes just before the
stop or during the wait stays at the head of pending_list while the next
entry is the job that amdgpu_ring_backup_unprocessed_commands() will
actually re-emit.

As a result, the completed head job gets marked and the real running job
is left unmarked, and amdgpu_multi_ring_reset_helper_end() later checks
the completed job's spared_reset while deciding whether to extend the
ring's timeout.  Walking pending_list past jobs whose hw_fence is
already signaled or completed in hardware would select the actual
running job.

[ ... ]

> @@ -1016,6 +1051,24 @@ void amdgpu_multi_ring_reset_helper_begin(const u3=
2 ring_type_mask,
>  		mdelay(10);
>  	}
> =20
> +	/*
> +	 * If other rings are still busy, the timed out job may only be
> +	 * starved by one of their jobs, for example by a long compute
> +	 * dispatch that holds all CUs. Then give every running job one more
> +	 * chance: re-emit the timed out job too, without an error, and mark
> +	 * it and the running job of each busy ring as spared. A spared job
> +	 * that times out again is guilty, as a short job that was starved
> +	 * completes when it runs again.
> +	 */
> +	unclear =3D rings_busy && guilty_fence && !guilty_fence->spared_reset;
> +	if (unclear) {
> +		dev_warn(adev->dev,
> +			 "ring %s timeout while other rings are busy, re-running the running =
jobs once\n",
> +			 guilty_ring->name);
> +		guilty_fence->spared_reset =3D amdgpu_ring_spare_mark(adev);
> +		guilty_fence =3D NULL;
> +	}

[Severity: High]
Does guilty_fence->base still carry -ENODATA from
amdgpu_ring_soft_recovery() when it is spared here?

On gfx7 and gfx8, both AMDGPU_RESET_TYPE_SOFT_RECOVERY and
AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET are enabled by default.  Before
reaching amdgpu_device_ip_soft_reset(), amdgpu_job_timedout() calls
amdgpu_ring_soft_recovery() on s_job->s_fence->parent
(&job->hw_fence->base), which unconditionally calls
dma_fence_set_error(fence, -ENODATA) and leaves that error set when soft
recovery fails.

Clearing the local guilty_fence pointer avoids setting -ETIME on
re-emission, but the existing struct amdgpu_fence is reused with
-ENODATA intact.  When the spared job completes, that error propagates
to s_fence->finished and poisons the scheduler entity, causing
subsequent submissions from the innocent context to fail in
amdgpu_ctx_get_entity().

[Severity: Medium]
Can clearing cond_exec before the drain loop make rings_busy falsely
true whenever a healthy collateral ring has two or more pipelined jobs?

In amdgpu_ib_schedule(), the PACKET3_COND_EXEC skip range extends past
amdgpu_fence_emit() to amdgpu_ring_patch_cond_exec().  When a healthy
collateral ring finishes its first job during the drain wait, the
command processor sees *cond_exe_cpu_addr =3D=3D 0 and skips the next queued
job along with its fence packet, so last_seq never reaches sync_seq even
though the ring is idle.

Because amdgpu_sched_hw_submission is at least 2 by default, this
falsely sets unclear for genuinely hung jobs, doubling recovery latency
with a second soft reset, and can mark an unstarted queued job on the
collateral ring as spared.

[Severity: Medium]
Should amdgpu_job_timedout() avoid passing the spared job's task info to
drm_dev_wedged_event() when blame is unclear?

When unclear is true, amdgpu_device_ip_soft_reset() still returns 0
without indicating that the timed-out job was spared, so
amdgpu_job_timedout() unconditionally emits a wedged uevent with that
job's PID=3D and TASK=3D.  Passing NULL for info when blame is unknown would
avoid misattributing the reset to an innocent application.

[ ... ]

> @@ -1115,8 +1177,12 @@ int amdgpu_multi_ring_reset_helper_end(const u32 r=
ing_type_mask,
>  		 * before the reset is judged by the time it already spent, and
>  		 * its timeout can fire right after this reset. The scheduler
>  		 * re-arms the timeout of the guilty ring itself.
> +		 *
> +		 * A running job that got its second chance in an earlier reset
> +		 * keeps its timeout, so that resets caused by other jobs cannot
> +		 * keep extending it.
>  		 */
> -		if (ring !=3D guilty_ring)
> +		if (ring !=3D guilty_ring && (!spared || spared =3D=3D mark))
>  			drm_sched_resume_timeout(&ring->sched, ring->sched.timeout);
>  	}

[Severity: Medium]
Will re-emitting all affected rings together with their own full
timeouts actually let a starved job complete on its second chance?

amdgpu_multi_ring_reset_helper_end() re-emits and commits rings in fixed
adev->rings[] order, so a lower-indexed starving ring (such as
comp_1.2.0 ahead of comp_1.3.0) can immediately re-occupy all compute
units before the starved ring is re-emitted.  In addition, because
amdgpu.lockup_timeout allows separate timeouts per queue type (such as
compute_timeout > gfx_timeout), giving each newly spared ring its own
ring->sched.timeout guarantees the starved ring with the shorter timeout
fires first again and is killed as guilty now that spared_reset is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221060209.1950=
66-1-candrews@integralblue.com?part=3D3
