Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B997606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnJpRphO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12C4210F68F;
	Mon, 14 Dec 2026 14:07:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A243710F68F;
 Mon, 14 Dec 2026 14:07:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55BD140BC4;
 Mon, 14 Dec 2026 14:07:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8011F0156A;
 Mon, 14 Dec 2026 14:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797257269;
 bh=5HEZJGdu3YX/X7tLsJ0fIsFuHoIFuxENHI4s8pNyanc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JnJpRphOh5fMIIVo0fBXwKQjZQi/veD0Uadk14qAGXY9rFCRgxWtCb0YTajdNihXv
 nXR5WhpkwVJGZZftifx3HyxfKogGQggwDX4wd55XoP9VP6qSMIOGn8NS+FZoP32QO8
 KcwZxA6TEdWGGhAN9M9ziY/cC60g9C6jrQ3kSrDYkryo8m7TRF5O3uJxwJJy1g/E2A
 N24241pQAbmu/bJdWx1CdeBghK9ie8sKUctIgQH53L8fJnyjLF3VVQ+LXz4BwNVxip
 RPdF+ZwB4BoG3N49f51Wg4moUkXwMEMulR39nYJf8Q2byAtVfFCBzXSPi5SHx7FYzS
 i5Lf3azVqMWbQ==
Message-ID: <sashiko-outbox-268669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: don't miss job errors hidden behind later
 queued jobs
To: "Craig Andrews" <candrews@integralblue.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261213193223.66958-1-candrews@integralblue.com>
References: <20261213193223.66958-1-candrews@integralblue.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:07:48 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/amdgpu: amdgpu_ctx_add_fence() evicts errored fences in
  full queues
- [Medium] drm/amdgpu: wait and export ioctls abort early before running
  jobs finish
- [Medium] drm/amdgpu: hot-path ring_lock and O(N) scan in
  amdgpu_ctx_get_entity()
- [Low] drm/amdgpu: amdgpu_ctx_entity_error() selects arbitrary errno
  from ring
- [Low] drm/amdgpu: unsignaled fence->error read races with
  dma_fence_set_error()
--

commit c6044459c44fb6ee8561c2c5bf275f1017b84866
Author: Craig Andrews <candrews@integralblue.com>

drm/amdgpu: don't miss job errors hidden behind later queued jobs

This commit adds amdgpu_ctx_entity_error() to scan centity->fences[]
under ctx->ring_lock in addition to checking entity->last_scheduled, so
amdgpu_ctx_get_entity() still reports an earlier job's error when later
jobs have been scheduled behind it.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..ba87a785c0415 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -439,6 +439,31 @@ void amdgpu_ctx_fini(struct kref *ref)
>  	kfree(ctx);
>  }
> =20
> +/*
> + * Return the error of a recent job on this entity. Checking only the la=
st
> + * scheduled job is not enough: when more jobs were queued behind the fa=
iled
> + * one, last_scheduled no longer has the error. A submission rejected he=
re
> + * adds no fence, so the error stays in the ring.
> + */

[Severity: Medium]
Can an errored fence still be evicted and lost when the queue is full?

amdgpu_cs_ioctl() calls amdgpu_ctx_get_entity() in pass1/pass2, before
amdgpu_cs_sync_rings() blocks in amdgpu_ctx_wait_prev_fence().  With 32
jobs in flight, Job 33 can pass amdgpu_ctx_entity_error() before Job 1
times out, then wait on Job 1's fence.

When Job 1 fails with -ENODATA, dma_fence_wait() returns 0 because it
ignores fence->error.  Job 33 then calls amdgpu_ctx_add_fence(),
overwriting Job 1's slot and dropping its fence, so the error is lost
and userspace keeps consuming incomplete results.

Latching a sticky error on the entity or checking other->error in
amdgpu_ctx_wait_prev_fence() would keep the error from being evicted.

> +static int amdgpu_ctx_entity_error(struct amdgpu_ctx *ctx,
> +				   struct amdgpu_ctx_entity *centity)
> +{
> +	int i, r;
> +
> +	r =3D drm_sched_entity_error(&centity->entity);
> +	if (r)
> +		return r;
> +
> +	spin_lock(&ctx->ring_lock);
> +	for (i =3D 0; i < amdgpu_sched_jobs && !r; ++i) {
> +		if (centity->fences[i])
> +			r =3D READ_ONCE(centity->fences[i]->error);

[Severity: Low]
Is reading fence->error here a data race on unsignaled fences?

dma_fence_set_error() writes fence->error with a plain store outside
ctx->ring_lock, and the dma_fence contract only guarantees fence->error
is valid after the fence is signaled.  Checking dma_fence_is_signaled()
first (or using dma_fence_get_status()) would avoid the KCSAN data race.

> +	}
> +	spin_unlock(&ctx->ring_lock);

[Severity: Low]
Can this return an arbitrary errno when an entity has multiple failed
jobs?

amdgpu_ring_set_fence_errors_and_reemit() sets -ETIME on the timed-out
job and -ECANCELED on later in-flight jobs of the same context, so
checking drm_sched_entity_error() first lets -ECANCELED mask -ETIME.

In addition, centity->fences[] is a circular buffer indexed by sequence
number, so scanning from index 0 stops at an arbitrary slot depending on
wraparound rather than oldest-to-newest order.

> +
> +	return r;
> +}
> +
>  int amdgpu_ctx_get_entity(struct amdgpu_ctx *ctx, u32 hw_ip, u32 instanc=
e,
>  			  u32 ring, struct drm_sched_entity **entity)
>  {
> @@ -471,7 +496,7 @@ int amdgpu_ctx_get_entity(struct amdgpu_ctx *ctx, u32=
 hw_ip, u32 instance,
>  	}
> =20
>  	ctx_entity =3D &ctx->entities[hw_ip][ring]->entity;
> -	r =3D drm_sched_entity_error(ctx_entity);
> +	r =3D amdgpu_ctx_entity_error(ctx, ctx->entities[hw_ip][ring]);

[Severity: Medium]
Does replacing drm_sched_entity_error() here regress hot-path latency
and lock contention?

Once a ring fills, centity->fences[] entries stay non-NULL, so every
normal amdgpu_ctx_get_entity() call now takes the context-wide
ctx->ring_lock and chases amdgpu_sched_jobs heap fence pointers whose
error field shares a cacheline with flags and refcount.

Callers invoke amdgpu_ctx_get_entity() inside loops, including once per
IB chunk in amdgpu_cs_pass1() (up to 192 for GFX), per dependency in
amdgpu_cs_p2_dependencies(), and per fence in AMDGPU_WAIT_FENCES, and
amdgpu.sched_jobs has no upper bound.

Latching a sticky error field on the entity when a job fails would keep
amdgpu_ctx_get_entity() O(1) and lockless.

>  	if (r) {
>  		DRM_DEBUG("error entity %p\n", ctx_entity);
>  		return r;

[Severity: Medium]
Does returning an older job's error here cause wait and export ioctls to
abort before a still-running job finishes?

When Job 1 soft-recovers with -ENODATA while Job 2 is already executing
on the ring, amdgpu_ctx_get_entity() now fails immediately before
amdgpu_cs_wait_ioctl() (AMDGPU_WAIT_CS) or amdgpu_cs_get_fence()
(AMDGPU_WAIT_FENCES) can reach dma_fence_wait_timeout().

Those ioctls return early while Job 2 is still running on the GPU,
breaking userspace synchronization before buffer reuse.
AMDGPU_FENCE_TO_HANDLE also fails to export Job 2's fence, and
amdgpu_cs_p2_dependencies() fails unrelated contexts depending on Job 2.

Wait callers already check fence->error after waiting, so limiting this
error check to CS submission would avoid the UAPI regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213193223.6695=
8-1-candrews@integralblue.com?part=3D1
