Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874B8606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axEzjEZh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 202D510E3B5;
	Wed, 23 Dec 2026 08:23:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32FE410E0C7
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:23:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0344841093;
 Wed, 23 Dec 2026 08:23:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80F21F000D9;
 Wed, 23 Dec 2026 08:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798014221;
 bh=aaajarNnPy5pseZR+8eqyIrMFX4wTny4IlZebDg5oiw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=axEzjEZh2o7pmvPXaIpcfvjSyKqERzvfnb8rvQzaQmRoZUzVHDfAyvHKR2kmyspup
 a8qHeZwbfDdWqItH8oEzJ2o2ShAPSL4GVsGar18lItj+/+TteK9CnTT9/GwV40IhS2
 rHirb2/LCflmwfQDOyYcL5cKlKoDPcFJ6vniwZgejirG7ds4Feto2FZ2WgxER3JZZa
 5zKpeUhTUStJUk3uM9ppQHohMJIhmIgDIAvePWmddBOwAzdsI/B+x/YS2ZItploR3R
 5Ia48ndlQgt5gvuBnA0PU9iPdLtbRn80kO1fQ4bacGThNQOuxvh3DhcwC3gtkl+3gl
 /AM9Tre67J7VA==
Message-ID: <sashiko-outbox-285799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu/userq: avoid deadlock with GPU reset on
 queue unmap
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
References: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:23:41 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] drm/amdgpu/userq: premature ev_fence signal during
  amdgpu_userq_destroy()
- [Medium] drm/amdgpu: amdgpu_userq_evict_all() starves GPU reset across
  queue loop
- [Low] drm/amdgpu: amdgpu_userq_suspend() mixes guard(mutex) with goto
  retry
- [Low] drm/amdgpu: missing Fixes trailer for commit e6a8b8588f43
--

commit 186d80cc31ff52c8997b21fc2c2b91216c2fb23f
Author: Jesse Zhang <Jesse.Zhang@amd.com>

> drm/amdgpu/userq: avoid deadlock with GPU reset on queue unmap
>
> Queue unmap can deadlock with GPU recovery through userq_mutex and
> the reset-domain semaphore when isolation is enabled.
>
> Use down_read_trylock() and wait outside userq_mutex before retrying.
> Keep the eviction fence unsignaled until eviction completes.
>
> CC:Prike Liang <Prike.Liang@amd.com>
> CC:Vitaly Prosyak <vitaly.prosyak@amd.com>
> CC:Alex Deucher <alexander.deucher@amd.com>
> CC:Christian K=C3=B6nig <christian.koenig@amd.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>

[Severity: Low]
This fixes the deadlock introduced when reset_domain->sem was taken inside
amdgpu_userq_unmap_helper().  Should this include:

  Fixes: e6a8b8588f43 ("drm/amdgpu/userq: wait for GPU reset before mapping=
 or unmapping queues")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 783459f1c8414..927c0ba748266 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c

[ ... ]

> @@ -574,20 +564,27 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mg=
r, struct amdgpu_usermode_que
>  	trace_amdgpu_userq_destroy_start(queue);
> =20
>  	cancel_delayed_work_sync(&uq_mgr->resume_work);
> +	amdgpu_userq_wait_for_last_fence(queue);
> +#if defined(CONFIG_DEBUG_FS)
> +	debugfs_remove_recursive(queue->debugfs_queue);
> +#endif
> +retry:
>  	/* Cancel before taking userq_mutex: cancel_delayed_work_sync() waits
>  	 * for any running instance, which itself takes userq_mutex.
>  	 */
>  	cancel_delayed_work_sync(&queue->hang_detect_work);
> =20
>  	mutex_lock(&uq_mgr->userq_mutex);
> -	amdgpu_userq_wait_for_last_fence(queue);
> -
> -	amdgpu_userq_detach_doorbell(queue);
> -
> -#if defined(CONFIG_DEBUG_FS)
> -	debugfs_remove_recursive(queue->debugfs_queue);
> -#endif
> +	if (!down_read_trylock(&adev->reset_domain->sem)) {
> +		mutex_unlock(&uq_mgr->userq_mutex);
> +		/* The final put must finish teardown. Wait outside userq_mutex. */
> +		down_read(&adev->reset_domain->sem);
> +		up_read(&adev->reset_domain->sem);
> +		goto retry;
> +	}
> +	xa_erase_irq(&adev->userq_doorbell_xa, queue->doorbell_index);
>  	r =3D amdgpu_userq_unmap_helper(queue);
> +	up_read(&adev->reset_domain->sem);

[Severity: Critical]
Can moving amdgpu_userq_wait_for_last_fence() outside uq_mgr->userq_mutex
let ev_fence signal while the queue is still mapped in MES?

Under AMDGPU_USERQ_OP_FREE, amdgpu_userq_ioctl() erases the queue from
userq_xa before calling amdgpu_userq_put() -> amdgpu_userq_destroy().
Dropping userq_mutex across the fence wait (and again on the
reset_domain->sem retry path) leaves the still-mapped queue invisible to
eviction:

CPU0 (OP_FREE)                    CPU1 (eviction)
amdgpu_userq_ioctl()
  __xa_erase(&userq_xa, ...)
  amdgpu_userq_destroy()
    wait_for_last_fence()
                                  amdgpu_eviction_fence_suspend_worker()
                                    mutex_lock(&uq_mgr->userq_mutex)
                                    amdgpu_userq_evict()
                                      /* misses erased queue */
                                    dma_fence_signal(ev_fence)
                                      <-- queue still mapped in MES

For a userptr BO, amdgpu_hmm_invalidate_gfx() relies on ev_fence staying
unsignaled until all process queues are unmapped.  Once ev_fence signals
early, munmap() returns and frees the host pages back to the kernel while
the still-mapped queue continues GPU DMA to them, causing a DMA
use-after-free.

[ ... ]

> @@ -1357,6 +1354,9 @@ amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_=
mgr)
>  	unsigned long queue_id;
>  	int ret =3D 0, r;
> =20
> +	if (!down_read_trylock(&uq_mgr->adev->reset_domain->sem))
> +		return -EAGAIN;
> +
>  	/* Try to unmap all the queues in this process ctx */
>  	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
>  		r =3D amdgpu_userq_unmap_helper(queue);
> @@ -1364,6 +1364,8 @@ amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_=
mgr)
>  			ret =3D r;
>  	}
> =20
> +	up_read(&uq_mgr->adev->reset_domain->sem);

[Severity: Medium]
Does holding reset_domain->sem across the entire xa_for_each() loop starve
a pending GPU reset when MES is hung?

When MES is unresponsive, each queue iteration calls
mes_userq_unmap() -> remove_hw_queue() -> amdgpu_fence_wait_polling() and
busy-waits with udelay(2) for 2.1 s (or 9 s on an SR-IOV VF).  Because the
loop neither breaks on error nor releases reset_domain->sem between queues,
a concurrent GPU reset blocked on down_write(&reset_domain->sem) in
amdgpu_device_lock_reset_domain() has to wait for all remaining queues to
time out sequentially.

Taking down_read_trylock() per queue (as in amdgpu_userq_suspend()) would
let the next iteration see RWSEM_FLAG_WAITERS and yield immediately to the
waiting reset.

[ ... ]

> @@ -1478,18 +1480,29 @@ int amdgpu_userq_suspend(struct amdgpu_device *ad=
ev)
>  	unsigned long queue_id;
>  	int r;
> =20
> +retry:
>  	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
>  		uqm =3D queue->userq_mgr;
>  		cancel_delayed_work_sync(&uqm->resume_work);
>  		guard(mutex)(&uqm->userq_mutex);
> -		if (adev->in_s0ix)
> +		if (adev->in_s0ix) {
>  			r =3D amdgpu_userq_preempt_helper(queue);
> -		else
> +		} else {
> +			if (!down_read_trylock(&adev->reset_domain->sem))
> +				goto wait_for_reset;
>  			r =3D amdgpu_userq_unmap_helper(queue);
> +			up_read(&adev->reset_domain->sem);
> +		}
>  		if (r)
>  			return r;
>  	}
>  	return 0;
> +
> +wait_for_reset:
> +	/* Wait outside userq_mutex, then look up the queues again. */
> +	down_read(&adev->reset_domain->sem);
> +	up_read(&adev->reset_domain->sem);
> +	goto retry;
>  }

[Severity: Low]
This isn't a bug, but jumping out of the guard(mutex) scope with
goto wait_for_reset mixes scope-based cleanup with goto control flow in
the same function.  Using explicit mutex_lock()/mutex_unlock() or a
scoped_guard() inside a structured retry loop would make the unlock before
waiting on reset_domain->sem explicit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223080741.1001=
806-1-Jesse.Zhang@amd.com?part=3D1
