Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0077606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYjGQyLn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6682710E2B9;
	Wed, 23 Dec 2026 08:21:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD33A10E2B9
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:20:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85DCC415FC;
 Wed, 23 Dec 2026 08:20:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564EB1F000D9;
 Wed, 23 Dec 2026 08:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798014059;
 bh=2PCuaJc5TtngN5llVUzggSjKCOTP72p0U53hYB0v+zY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MYjGQyLnegJ4DJOxbE2o7NB/LRzWB1KrMNtDAIqMLEaVqznB2eZLiFFGDQef2rDEV
 JAWksruqak2p+o5O48qQUosasOEEM3dQt9NKcgd0wrNOfqEbYRvI5dQidDxexcU+wm
 9VIrGpG0D0uWmDjlWBfYkZFBWuRWBzb4J9skEnxgI3Z87TNRMGsVMapMDVdUwkkw2n
 wpM6K7L/bMsKntTYVMX9MENi3yFCip/fmA4b8KGs1Obq/62SmKDAovwlTWSnzhfEgS
 j0nEgS5IIrbTgW1NQRxjT4LWIKWqArY9UGLVOPV8UpNXramrcrh61WLRzbyyTzpmz3
 P6Wd8BIIiEOVg==
Message-ID: <sashiko-outbox-285796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu/userq: avoid deadlock with GPU reset on
 queue map
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261223080741.1001806-2-Jesse.Zhang@amd.com>
References: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
 <20261223080741.1001806-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:20:58 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/amdgpu: GFP_KERNEL alloc under locks in
  amdgpu_userq_create()
- [High] drm/amdgpu: unmapped queues with live ev_fence in
  amdgpu_userq_restore_all()
- [Medium] drm/amdgpu: -EAGAIN from amdgpu_userq_create() causes retry
  spin and log spam
- [Low] drm/amdgpu: spurious BO error log in
  amdgpu_userq_restore_worker() on -EAGAIN
- [Low] drm/amdgpu: missing Fixes trailer for commit e6a8b8588f43
--

commit a31761d19cb8361652a5de57a90ab94d10195efd
Author: Jesse Zhang <Jesse.Zhang@amd.com>

> drm/amdgpu/userq: avoid deadlock with GPU reset on queue map
>
> Queue map can deadlock with GPU recovery through userq_mutex and
> the reset-domain semaphore when isolation is enabled.
>
> Use down_read_trylock() in map callers. Return -EAGAIN from CREATE,
> retry eviction restore through its fence worker, and wait outside
> userq_mutex before retrying resume.
>
> CC:Prike Liang <Prike.Liang@amd.com>
> CC:Vitaly Prosyak <vitaly.prosyak@amd.com>
> CC:Alex Deucher <alexander.deucher@amd.com>
> CC:Christian K=C3=B6nig <christian.koenig@amd.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>

[Severity: Low]
This fixes the deadlock introduced when amdgpu_userq_map_helper() started
taking adev->reset_domain->sem.  Should this include:

  Fixes: e6a8b8588f43 ("drm/amdgpu/userq: wait for GPU reset before mapping=
 or unmapping queues")

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 927c0ba748266..382f535a45e5a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c

[ ... ]

> @@ -779,12 +778,17 @@ amdgpu_userq_create(struct drm_file *filp, union dr=
m_amdgpu_userq *args)
>  	/* Update VM owner at userq submit-time for page-fault attribution. */
>  	amdgpu_vm_set_task_info(&fpriv->vm);
> =20
> +	amdgpu_userq_ensure_ev_fence(&fpriv->userq_mgr, &fpriv->evf_mgr);
> +	if (!down_read_trylock(&adev->reset_domain->sem)) {
> +		mutex_unlock(&uq_mgr->userq_mutex);
> +		r =3D -EAGAIN;
> +		goto clean_mqd;
> +	}

[Severity: Medium]
Can returning -EAGAIN here cause userspace to spin through queue
setup/teardown and flood dmesg during a GPU reset?

libdrm's drmIoctl() retries -EAGAIN immediately without backoff, and
amdgpu_userq_ioctl() logs drm_file_err() on any non-zero return.  Callers
that do not retry -EAGAIN also see a regression where queue creation fails
during reset instead of waiting.

Since no locks are held before amdgpu_userq_ensure_ev_fence(), unlocking
uq_mgr->userq_mutex, waiting on adev->reset_domain->sem with
down_read_interruptible(), and retrying avoids both issues.

> =20
>  	r =3D xa_insert_irq(&adev->userq_doorbell_xa, index, queue,
>  			  GFP_KERNEL);
>  	if (r)
> -		goto clean_mqd;
> -
> -	amdgpu_userq_ensure_ev_fence(&fpriv->userq_mgr, &fpriv->evf_mgr);
> +		goto unlock_reset;

[Severity: High]
Can moving xa_insert_irq(..., GFP_KERNEL) inside uq_mgr->userq_mutex and
adev->reset_domain->sem cause a direct-reclaim deadlock?

amdgpu_userq_ensure_ev_fence() returns with uq_mgr->userq_mutex held and
an unsignaled eviction fence.  If xa_insert_irq() allocates a node in
__xas_nomem(), direct reclaim of a userptr page enters
amdgpu_hmm_invalidate_gfx() and blocks waiting on that eviction fence:

CPU0                              CPU1
----                              ----
amdgpu_userq_create()
  lock(&uq_mgr->userq_mutex)
  down_read(&reset_domain->sem)
  xa_insert_irq(..., GFP_KERNEL)
    direct reclaim
      amdgpu_hmm_invalidate_gfx()
        wait on ev_fence
                                  amdgpu_eviction_fence_suspend_worker()
                                    lock(&uq_mgr->userq_mutex)  <-- deadlock

This also inverts the fs_reclaim -> notifier_lock -> vram_lock ->
reset_domain->sem hierarchy checked by amdgpu_lockdep_init() and stalls
device-wide GPU reset behind reclaim.  Pre-reserving the slot with
xa_reserve_irq() before taking either lock avoids allocating under them.

[ ... ]

> @@ -1014,6 +1020,15 @@ amdgpu_userq_restore_all(struct amdgpu_userq_mgr *=
uq_mgr)
>  	int ret =3D 0, r;
> =20
>  	mutex_lock(&uq_mgr->userq_mutex);
> +	if (!down_read_trylock(&uq_mgr->adev->reset_domain->sem)) {
> +		struct dma_fence *f =3D amdgpu_evf_mgr_get_fence(&uq_mgr_to_fpriv(uq_m=
gr)->evf_mgr);
> +
> +		mutex_unlock(&uq_mgr->userq_mutex);
> +		/* Rearm already installed this fence. Its eviction will retry restore=
. */
> +		dma_fence_enable_signaling(f);
> +		dma_fence_put(f);

[Severity: High]
Can leaving the newly rearmed eviction fence unsignaled while queues stay
unmapped wedge amdgpu_eviction_fence_suspend_worker()?

amdgpu_userq_vm_validate_and_restore_queue() installs an unsignaled
ev_fence via amdgpu_evf_mgr_rearm() before calling
amdgpu_userq_restore_all().  When down_read_trylock() fails during GPU
reset, suspend_work also hits reset_domain->sem contention and sleeps
outside uq_mgr->userq_mutex, leaving a window for a concurrent
amdgpu_userq_signal_ioctl():

kworker                           CPU1 (signal ioctl)
-------                           -------------------
amdgpu_evf_mgr_rearm()
amdgpu_userq_restore_all()
  down_read_trylock() fails
  dma_fence_enable_signaling(f)
  (resume_work exits, queues unmapped)
suspend_work:
  down_read_trylock() fails
  wait on reset_domain->sem
                                  amdgpu_userq_ensure_ev_fence()
                                    ev_fence unsignaled -> succeeds
                                  amdgpu_userq_fence_init()
                                    sets queue->last_fence
(reset ends; post_reset skips unmapped queues)
suspend_work wakes:
  lock(&uq_mgr->userq_mutex)
  amdgpu_userq_wait_for_signal()
    dma_fence_wait(last_fence)    <-- blocks on unmapped queue

Because amdgpu_userq_post_reset() only remaps AMDGPU_USERQ_STATE_HUNG
queues, hardware can never signal queue->last_fence.  suspend_work holds
uq_mgr->userq_mutex until hang_detect_work triggers a spurious reset, or
deadlocks permanently if GPU recovery is disabled.

> +		return -EAGAIN;
> +	}

[Severity: Low]
Will returning -EAGAIN here make amdgpu_userq_restore_worker() log a
spurious "Failed to validate BOs to restore ret=3D-11" error?

amdgpu_userq_vm_validate_and_restore_queue() propagates -EAGAIN unchanged,
and amdgpu_userq_restore_worker() calls drm_file_err() for any non-zero
return even though BO validation succeeded and the retry is expected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223080741.1001=
806-1-Jesse.Zhang@amd.com?part=3D2
