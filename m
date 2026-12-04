Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D502606A33D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 13:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=KRii0xva
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4CA410E866;
	Fri,  4 Dec 2026 13:59:43 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A34BD10E866;
 Fri,  4 Dec 2026 13:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=RHLkLuuUy6RE73oUG3FcYJhnW4dIi+WzGJygsN9zZdE=; t=1796392777; x=2111752777; 
 b=KRii0xvaggigYd20Riz+ELqUOS3ZavPX6Ysd8/d268uKMFj7XLnQ+v0D+vCHTar9SlaA4lmDDQ9
 lr+GCwvCmvONKrBJukgDo19BG8ZXWNiMoUK57PbYCWHBKDCp9mZ+trfZhpQyUDu9ldEPbZItjb8k9
 37dTCPeu6mbFct/9ARMN25d7X+mMpPPnW+arFA//ElmuppSX5EnEgg06ixbeYFVpceG5ZUzKnER0c
 IYgRDbXP7ktyPCMuvonzTaDfenUYtK2cnasfYSbDPQTxsTm+0g0eMKlH0lyucQWFo2Cw5ZGCTms7k
 +RoWMbDlaS29Frlqdw/wVGMMF3qcv6/T0VEw==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZTp1-000000025rs-2d6d; Fri, 04 Dec 2026 14:59:35 +0100
Message-ID: <219818d0-d6e3-475d-ad96-9e3da7785e39@igalia.com>
Date: Fri, 4 Dec 2026 13:59:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/sched: Track sched fence scheduled and finished
 time directly
To: phasta@kernel.org, dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, amd-gfx@lists.freedesktop.org
References: <20261203174025.10557-1-tvrtko.ursulin@igalia.com>
 <d29f5d21e5dc165102678b808f13edd2c6b17420.camel@mailbox.org>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <d29f5d21e5dc165102678b808f13edd2c6b17420.camel@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04/12/2026 09:36, Philipp Stanner wrote:
> On Thu, 2026-12-03 at 17:40 +0000, Tvrtko Ursulin wrote:
>> Philipp reports the current usage of overwriting the dma-fence timestamp
>> from the free_job worker is racy and unsafe due missing memory ordering
>> and especially with drivers which use own unordered submit workqueue for
>> the scheduler. Consider also that the timestamp field is the union in the
>> dma-fence object.
> 
> I *think* this should de jure be fixed by my series being in misc-
> fixes:
> 
> https://lore.kernel.org/dri-devel/944048822422e000f5af5abbb04797dd3159e763.camel@mailbox.org/

Not quite! :) My fix is on top of yours, applicable even to strongly 
ordered platforms.

> Nevertheless, your patch here is desirable. Do we agree that it should
> end up in misc-next as a general improvement?

Yes, and I did not tag it as as fix because over accounting currently 
only affects fdinfo (not so important) and the fair policy (not default 
yet).

>> On top of these serious issues, there is also a smaller problem where the
>> said race can cause GPU time overaccounting.
> 
> Which race, you mean the unordered worker?

No, the one linked as a reference below ;)

https://lore.kernel.org/dri-devel/20261117094324.8256-1-tvrtko.ursulin@igalia.com/

"""
Currently the starting timestamp of the next job on the timeline is
adjusted to the end of a preceding job. This works if the next job has
been submitted while the preceding job was still executing, but not if it
was submitted in the window between it finishing and free job work running
the timestamp adjustment.

This can happen because the run job and free job work items share the same
ordered workqueue and run job can easily submit the next job before the
free job gets a chance to run. This over accounting window is present
especially with single credit schedulers, but not limited too.

Fix it by only adjusting the starting timestamp if it is not already after
the finish time of the preceding job.
"""

>> Lets try and solve all issues in one swoop by stopping messing with
>> dma-fence internals and just track what we want in our own derived fence
>> object.
> 
> We'd have to agree on what purpose this patch should have. Either we
> backmerge the ordering fixes into misc-next, then this patch here would
> just be an improvement for better timestamp accuracy, but not a fix of
> UB.
> 
> Or we don't backmerge, this patch is rebased onto misc-next and also
> fixes the undefined behavior, but independently from misc-fixes.
> 
> I think the former is better? Opinions?

I lost you here a bit. Backmerge will happen sooner or later and at that 
point this patch could go to drm-misc-next and would be solving the 
remaining race.

Alternative fix, if we wouldn't want to adding tracking inside 
drm_sched_fence, would have to work in this area of the code:

drm_sched_get_finished_job()
{
...
	if (test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT,
			     &next->s_fence->scheduled.flags))
		next->s_fence->scheduled.timestamp =
		dma_fence_timestamp(&job->s_fence->finished);

Key thing is to guard the assignment with a time_after, at which point 
we would have to read next->s_fence->scheduled.timestamp, not just 
overwrite it.

>> We care about fence submit and finish times and by adding a dedicated
>> lock to manage them we can safely access both and adjust the former
>> without any races, and without needing to overwrite the internal dma-fence
>> timestamp field.
> 
> How's it determinend whether a timestamp is not yet set to begin with?
> IOW, what kind of accesses does the lock synchronize?

Not set is zero. Lock protects both read and write of the new 
drm_sched_fence timestamps.

>> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>> References: https://lore.kernel.org/dri-devel/20261119131830.2535266-2-phasta@kernel.org/
>> References: https://lore.kernel.org/dri-devel/20261117094324.8256-1-tvrtko.ursulin@igalia.com/
>> Cc: Christian König <christian.koenig@amd.com>
>> Cc: Danilo Krummrich <dakr@kernel.org>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Cc: Philipp Stanner <phasta@kernel.org>
>> Cc: amd-gfx@lists.freedesktop.org
>> ---
>> v2:
>>   * Fix kerneldoc copy and paste.
>>   * Grab timestamps after obtaing locks.
>>   * Prevent negative job durations on canceled/timedout jobs.
>>
>> v3:
>>   * Do not miss timestamp adjustment when multiple jobs complete.
>>
>> v4:
>>   * Rebase for upstream changes.
>>   * More consolidate advance timestamp helper with a better kerneldoc.
>> ---
>>   drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c    | 15 ++++----
>>   drivers/gpu/drm/scheduler/sched_entity.c   |  6 ++--
>>   drivers/gpu/drm/scheduler/sched_fence.c    | 21 +++++++++--
>>   drivers/gpu/drm/scheduler/sched_internal.h | 41 ++++++++++++++++++++++
>>   drivers/gpu/drm/scheduler/sched_main.c     | 19 ++--------
>>   include/drm/gpu_scheduler.h                | 39 ++++++++++++++++++++
>>   6 files changed, 113 insertions(+), 28 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
>> index 415f23aa08a0..1a6985283acc 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> 
> Could or should that be a separate patch? What is the change to amdgpu
> achieving, exactly?

Removes direct acces to dma-fence bits and timestamp. I don't see that 
it is worth splitting.

>> @@ -171,21 +171,20 @@ static unsigned int amdgpu_ctx_get_hw_prio(struct amdgpu_ctx *ctx, u32 hw_ip)
>>   static ktime_t amdgpu_ctx_fence_time(struct dma_fence *fence)
>>   {
>>   	struct drm_sched_fence *s_fence;
>> +	ktime_t start, end;
>>   
>>   	if (!fence)
>>   		return ns_to_ktime(0);
>>   
>> -	/* When the fence is not even scheduled it can't have spend time */
>>   	s_fence = to_drm_sched_fence(fence);
>> -	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
>> -		return ns_to_ktime(0);
>> +	drm_sched_fence_get_times(s_fence, &start, &end);
>> +
>> +	/* When the fence is not even scheduled it can't have spend time */
>> +	if (!start)
> 
> Is it common to evaluate a ktime_t like that? The readability IMO
> decreases because before you at least saw "timestamp is now set, you
> can read it", whereas now you check whether a time is != 0.

As long as kerneldoc explains the API I think it's fine. I can add a 
sentence to drm_sched_fence_get_times kerneldoc.

> I currently have another patch that modifies dma_fence_timestamp() like
> so:
> 
> /**
>   * bla bla
>   *
>   * Return: -EAGAIN if there's no timestamp yet.
>   */
> int dma_fence_timestamp(struct dma_fence *fence, ktime_t *ts);
> 
> 
> An API like that feels far more robust and intuitive to me.

It will hinge on whether we decide to go with the 
drm_sched_fence_timestamps or not. If we do, then any further changes to 
dma_fence_timestamp() are irrelevant for the scheduler and amdgpu.

> Can it make sense to split your accessor function into two,
> get_start_timestamp() and get_end_timestamp()?

I don't think so. Like it is one lock cycle gets the atomic view.

> 
>> +		return start;
>>   
>>   	/* When it is still running account how much already spend */
>> -	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
>> -		return ktime_sub(ktime_get(), s_fence->scheduled.timestamp);
>> -
>> -	return ktime_sub(s_fence->finished.timestamp,
>> -			 s_fence->scheduled.timestamp);
>> +	return ktime_sub(end ?: ktime_get(), start);
>>   }
>>   
>>   static ktime_t amdgpu_ctx_entity_time(struct amdgpu_ctx *ctx,
>> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
>> index bc5141c85fbc..fd59844cb989 100644
>> --- a/drivers/gpu/drm/scheduler/sched_entity.c
>> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
>> @@ -78,8 +78,10 @@ ktime_t drm_sched_entity_stats_job_add_gpu_time(struct drm_sched_job *job)
>>   	struct drm_sched_fence *s_fence = job->s_fence;
>>   	ktime_t start, end, duration;
>>   
>> -	start = dma_fence_timestamp(&s_fence->scheduled);
>> -	end = dma_fence_timestamp(&s_fence->finished);
>> +	drm_sched_fence_get_times(s_fence, &start, &end);
>> +	if (WARN_ON_ONCE(!start || !end || ktime_after(start, end)))
> 
> The WARN is new. Can this now suddenly occur?

It shouldn't unless the logic in drm_sched_fence_advance_start_time() 
missed some corner case.

>>   void drm_sched_fence_finished(struct drm_sched_fence *fence, int result)
>>   {
>> +	unsigned long flags;
>> +	ktime_t now;
>> +
>>   	if (result)
>>   		dma_fence_set_error(&fence->finished, result);
>> -	dma_fence_signal(&fence->finished);
>> +
>> +	spin_lock_irqsave(&fence->ts_lock, flags);
>> +	now = ktime_get();
>> +	fence->finished_ts = now;
>> +	spin_unlock_irqrestore(&fence->ts_lock, flags);
> 
> […]
> 
>> +static inline void
>> +drm_sched_fence_advance_start_time(struct drm_sched_fence *next,
>> +				   struct drm_sched_fence *prev)
>> +{
>> +	spin_lock_irq(&prev->ts_lock);
>> +	spin_lock_nested(&next->ts_lock, SINGLE_DEPTH_NESTING); /* Timeline order */
> 
> What's the deal with the locking functions here? Why do you lock with
> irqsave above, and here with _irq?

drm_sched_fence_finished has two callers, one is a dma-fence callback, 
which taints the whole lock to be irq save. One caller is sometimes 
already irq off, sometimes not (irqsave), while the other we know it's 
always the worker context (plain irq).

> What's _nested supposed to achieve?

We take the same lock class twice which would upset lockdep without the 
nested annotation. As this is the only place which does it, and we also 
have a stable nesting order by the schedule/retire timeline, it is 
completely fine.

>> +	if (next->start_ts &&
>> +	    ktime_after(prev->finished_ts, next->start_ts) &&
>> +	    (!next->finished_ts ||
>> +	     !ktime_after(prev->finished_ts, next->finished_ts)))
>> +		next->start_ts = prev->finished_ts;
> 
> Hard to read logic. Can that be made more readable with `goto unlock`?

Could do but I am not sure what is more readable. Currently the 
conditions are explained in the comment above as s consolidated story.

>> +	spin_unlock(&next->ts_lock);
>> +	spin_unlock_irq(&prev->ts_lock);
>> +}
>> +
> 
> […]
> 
>> +	/**
>> +	 * @ts_lock: Lock used for @start_ts and @finished_ts.
> 
> nit s/used for/protecting
> 
>> +	 */
>> +	spinlock_t			ts_lock;
>> +
>> +	/**
>> +	 * @start_ts: ktime of fence GPU execution start or 0 is not started.
>> +	 *
>> +	 * Must be accessed via helpers.
>> +	 */
>> +	ktime_t				start_ts;
>> +
>> +	/**
>> +	 * @finished_ts: ktime of fence GPU execution end or 0 if not finished.
> 
> GPU execution of whom? ;)

The fence this field sits.

> This gets me thinking. So it's the GPU execution time of a … well, job.
> Not the fences, but they are supposed to track the execution status of
> a job.
> 
> Now with sched_fence, we have this weird situation that it's an API
> object, mostly entrenched into amdgpu to do container_of on just one
> fence and then obtain things like the scheduled status.
> 
> Still, struct drm_sched_job annoyingly also contains the job->submit_ts
> 
> So I am afraid that our API is about to drift further apart regarding
> consistency, because the job tracks when it was submitted, but the
> sched_fence when it was scheduled and when it was finished.

job->submit_ts is only used by the FIFO policy. Wink wink. ;)

> I'm not sure how to set this straight, but if we have so many related
> timestamps it sounds as if there should be a distinct job_times object
> for that. But who would access that when and why? That question mostly
> boils down to amdgpu's desire to obtain these timestamps (why does it
> even need that, btw? Is that related to your scheduling granularity?
> drm_sched does the scheduling, so why does amdgpu need *exact*
> timestamps other than the fence timestamps?)
> 
> We also now have the scheduling stats time object, but I guess that's
> fine since it's distinct and just accumulates job-times. But hence my
> question, if the scheduler does the scheduling, then why does an
> external party need the super-duper-exact timestamps?

External parties currently only need it for gputop.

Perhaps if we merge that patch which exports entity runtime we could 
also extend it to account for the currently running but not finished, 
and make amdgpu use that. Then drm_sched_fence_get_times() could become 
internal function. That would be something to brainstorm if it would be 
possible. I am not sure we should mandate it comes in a package with 
this though. This one fixes an overaccounting race, that one would 
potentially simplify amdgpu entity GPU usage tracking and improve it for 
other drivers too.

>> +	 *
>> +	 * Must be accessed via helpers.
>> +	 */
>> +	ktime_t				finished_ts;
>> +
>>   	/**
>>   	 * @deadline: deadline set on &drm_sched_fence.finished which
>>   	 * potentially needs to be propagated to &drm_sched_fence.parent
>> @@ -344,6 +363,26 @@ struct drm_sched_fence {
>>   
>>   struct drm_sched_fence *to_drm_sched_fence(struct dma_fence *f);
>>   
>> +/**
>> + * drm_sched_fence_get_times() - Get scheduler fence start and finished times
>> + * @fence: Scheduler fence
>> + * @scheduled: Pointer to scheduled time storage
>> + * @finished: Pointer to finished time storage
>> + *
>> + * Obtains scheduler fence scheduled and finished times.
>> + */
>> +static inline void
>> +drm_sched_fence_get_times(struct drm_sched_fence *fence,
>> +			  ktime_t *scheduled, ktime_t *finished)
> 
> Yeah, I think two functions are the right thing really, because then
> you can return "not yet available".

Both callers need both start and end so why force them to cycle the lock 
twice. I don't see the point.

Regards,

Tvrtko

> 
> *if* anyone really needs only the scheduled without the finished time.
> See my question above.
> 
> 
> P.

