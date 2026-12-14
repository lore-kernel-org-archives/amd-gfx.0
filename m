Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887BB606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 09:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrPn2Sgl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21D6E10E1F3;
	Mon, 14 Dec 2026 09:05:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1930510E1F3
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AF0F343446;
 Mon, 14 Dec 2026 09:05:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812071F00936;
 Mon, 14 Dec 2026 09:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239132;
 bh=HhOVeZlWDVTdozcVT+Ys6R5pUdbq1DSo8vC7GLEcyTU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SrPn2SglP6ciFRoY+h4vlP3peMd8vNtHpyZMUI3Uxt+ER1gz9UL2MwdYims/ude3R
 orhxFEXIERAdKs5Zcj2chYgZ/E31I1el37h402xBbAWthq2TzpyRPIuPy4f+61ht+g
 wMDHL8F8t+/gsX2v1v9ZwgEzJ7Wk7ic2TXMDQDnzahtSmZO5Pu6GmsIs48SUtW6cmj
 UWJCuG+BYAMSjqmTmVySQa2JnrOjmrVISE6qU+e/qvfdtXJExJsMJmutAqXROx9vve
 bB9k0mryTCw8eIuowldLpYwrNWtCz5BeaaLtLU//dkIf+vWmCCNc9GCR8wiS8j9jr8
 NYsxBgBE8WcBg==
Message-ID: <sashiko-outbox-268174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu/userq: implement the queue status query
To: "Prike Liang" <Prike.Liang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214085122.1146437-2-Prike.Liang@amd.com>
References: <20261214085122.1146437-1-Prike.Liang@amd.com>
 <20261214085122.1146437-2-Prike.Liang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 09:05:32 +0000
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
- [High] drm/amdgpu: unlocked amdgpu_vm_generation() races with
  amdgpu_vm_validate()
- [Medium] drm/amdgpu: spurious BROKEN status during recoverable GPU
  reset
- [Medium] drm/amdgpu: unsynchronized queue->state reads in
  amdgpu_userq_query_status()
- [Medium] drm/amdgpu: coarse userq_mutex lock stalls
  amdgpu_userq_query_status()
- [Low] drm/amdgpu: amdgpu_userq_query_status() leaves input queue_id in
  out_qs._pad
--

commit cf48573cfa2a691f6a53d920c0fcf0b528ffab80
Author: Prike Liang <Prike.Liang@amd.com>

drm/amdgpu/userq: implement the queue status query

This commit implements AMDGPU_USERQ_OP_QUERY_STATUS to report whether a
usermode queue is broken or whether a GPU reset is in progress.  It saves
the VM generation at queue creation and checks the queue state, VM
generation, and device reset status under userq_mutex.

Link: https://lists.freedesktop.org/archives/amd-gfx/2026-September/153422.=
html # Mesa design discussion
Link: https://gitlab.freedesktop.org/mesa/libdrm/-/merge_requests/487
Link: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47411

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 902be400d2b7e..783459f1c8414 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> @@ -726,6 +726,7 @@ amdgpu_userq_create(struct drm_file *filp, union drm_=
amdgpu_userq *args)
>  	queue->queue_type =3D args->in.ip_type;
>  	queue->vm =3D &fpriv->vm;
>  	queue->priority =3D priority;
> +	queue->generation =3D amdgpu_vm_generation(adev, &fpriv->vm);
>  	queue->xcp_id =3D (fpriv->xcp_id !=3D AMDGPU_XCP_NO_PARTITION) ?
>  				fpriv->xcp_id : 0;
>  	queue->userq_mgr =3D uq_mgr;

[Severity: High]
Can calling amdgpu_vm_generation() here (and in amdgpu_userq_query_status())
without reserving fpriv->vm.root.bo race with amdgpu_vm_validate()?

When a VM generation mismatch occurs (for example after a VRAM-lost reset),
amdgpu_userq_restore_worker() runs amdgpu_userq_vm_validate_and_restore_que=
ue()
-> amdgpu_vm_validate() holding only vm->root.bo->tbo.base.resv.  Inside
amdgpu_vm_validate(), amdgpu_vm_fini_entities() calls
drm_sched_entity_fini(&vm->delayed), which puts entity->last_scheduled with=
out
taking entity->lock or clearing the pointer, and amdgpu_vm_init_entities()
then sleeps initializing vm->immediate before zeroing vm->delayed:

CPU0                                CPU1
amdgpu_vm_validate()
  amdgpu_vm_fini_entities()
    drm_sched_entity_fini()
      dma_fence_put(last_scheduled)
  amdgpu_vm_init_entities()
    ... (fence freed via RCU) ...
                                    amdgpu_vm_generation()
                                      drm_sched_entity_error()
                                        spin_lock(&entity->lock)
                                        fence =3D entity->last_scheduled
                                        fence->error  <-- use-after-free
    drm_sched_entity_init()
      memset(entity, 0, ...)  <-- zeroes live entity->lock

In addition to the use-after-free read of fence->error,
drm_sched_entity_init() can memset and re-initialize entity->lock while
drm_sched_entity_error() holds it.

There is also a torn-generation window between amdgpu_vm_init_entities()
clearing the entity error and amdgpu_vm_validate() updating vm->generation
after clearing evicted page tables, during which amdgpu_userq_create() can
record the stale generation and permanently report the new queue as broken.

Moving this call inside the existing fpriv->vm.root.bo reservation in
amdgpu_userq_create(), and reserving vm->root.bo outside uq_mgr->userq_mutex
in amdgpu_userq_query_status() to match the lock order in
amdgpu_userq_vm_validate_and_restore_queue(), would serialize both callers
against amdgpu_vm_validate().

> @@ -841,6 +842,37 @@ amdgpu_userq_create(struct drm_file *filp, union drm=
_amdgpu_userq *args)
>  	return r;
>  }
> =20
> +static int
> +amdgpu_userq_query_status(struct drm_file *filp, union drm_amdgpu_userq =
*args)
> +{
> +	struct amdgpu_fpriv *fpriv =3D filp->driver_priv;
> +	struct amdgpu_userq_mgr *uq_mgr =3D &fpriv->userq_mgr;
> +	struct amdgpu_device *adev =3D uq_mgr->adev;
> +	struct amdgpu_usermode_queue *queue;
> +	int queue_id =3D args->in.queue_id;
> +
> +	mutex_lock(&uq_mgr->userq_mutex);

[Severity: Medium]
Does amdgpu_userq_query_status() need to acquire uq_mgr->userq_mutex?

amdgpu_userq_get() already synchronizes the xarray lookup and kref_get()
under xa_lock(&uq_mgr->userq_xa), queue->generation is set once before
xa_alloc(), and reset writers do not hold userq_mutex when updating
queue->state.

Meanwhile, amdgpu_eviction_fence_suspend_worker() holds userq_mutex across
uninterruptible dma_fence_wait() calls and flush_work(&uq_mgr->reset_work),
and amdgpu_userq_destroy() holds it across down_read(&adev->reset_domain->s=
em).
Polling AMDGPU_USERQ_OP_QUERY_STATUS during a GPU reset can therefore stall
uninterruptibly for the entire reset instead of returning
AMDGPU_USERQ_QUERY_STATUS_FLAGS_RESET_IN_PROGRESS promptly, and frequent
polling also contends with amdgpu_userq_signal_ioctl() via
amdgpu_userq_ensure_ev_fence().

> +
> +	queue =3D amdgpu_userq_get(uq_mgr, queue_id);
> +	if (!queue) {
> +		mutex_unlock(&uq_mgr->userq_mutex);
> +		return -EINVAL;
> +	}
> +
> +	args->out_qs.flags =3D 0;

[Severity: Low]
Should args->out_qs._pad (or the full args union) be zeroed here?

In union drm_amdgpu_userq, out_qs._pad overlays in.queue_id, which is always
non-zero for valid queues because xa_alloc() starts at 1.  Since drm_ioctl()
copies the full union back to userspace, every successful query echoes
in.queue_id in out_qs._pad, preventing future kernels from repurposing that
padding field as a zero-defaulted output.

> +	if (queue->state =3D=3D AMDGPU_USERQ_STATE_HUNG ||
> +	    queue->state =3D=3D AMDGPU_USERQ_STATE_INVALID_VA ||
> +	    queue->generation !=3D amdgpu_vm_generation(adev, &fpriv->vm))
> +		args->out_qs.flags |=3D AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN;
> +	if (amdgpu_in_reset(adev))
> +		args->out_qs.flags |=3D AMDGPU_USERQ_QUERY_STATUS_FLAGS_RESET_IN_PROGR=
ESS;

[Severity: Medium]
Does mapping AMDGPU_USERQ_STATE_HUNG directly to
AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN report healthy queues as broken duri=
ng
a recoverable GPU reset?

amdgpu_userq_pre_reset() unconditionally sets every mapped queue's state to
AMDGPU_USERQ_STATE_HUNG, and amdgpu_userq_post_reset() remaps them back to
AMDGPU_USERQ_STATE_MAPPED when VRAM is not lost.  Any query during a
non-VRAM-lost reset will report both flags for an intact queue, causing
userspace to tear down and recreate usable queues unnecessarily.

Conversely, a queue that was genuinely hung before a non-VRAM-lost reset is
transitioned back to AMDGPU_USERQ_STATE_MAPPED in amdgpu_userq_post_reset()
and stops reporting broken on later queries.

[Severity: Medium]
Can reading queue->state and amdgpu_in_reset(adev) without
adev->reset_domain->sem race with GPU reset and return
AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN without
AMDGPU_USERQ_QUERY_STATUS_FLAGS_RESET_IN_PROGRESS for a recovered queue?

amdgpu_userq_pre_reset() and amdgpu_userq_post_reset() write queue->state
under down_write(&adev->reset_domain->sem) without uq_mgr->userq_mutex (and
mes_userq_reset_hw() / mes_userq_reset_queue() also write queue->state
without uq_mgr->userq_mutex):

CPU0                                  CPU1
amdgpu_device_lock_reset_domain()
  in_gpu_reset =3D 1
amdgpu_userq_pre_reset()
  queue->state =3D STATE_HUNG
                                      amdgpu_userq_query_status()
                                        reads queue->state =3D=3D STATE_HUNG
                                        flags |=3D FLAGS_BROKEN
amdgpu_userq_post_reset()
  queue->state =3D STATE_MAPPED
amdgpu_device_unlock_reset_domain()
  in_gpu_reset =3D 0
                                        reads amdgpu_in_reset() =3D=3D 0
                                        returns broken only <-- stale

Userspace then observes a broken queue with no reset in progress even though
the queue recovered cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214085122.1146=
437-1-Prike.Liang@amd.com?part=3D2
