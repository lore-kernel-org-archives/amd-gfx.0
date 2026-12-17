Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9CE606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcRZSZbk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA82210E02C;
	Thu, 17 Dec 2026 06:54:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3015C10E02C
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:54:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 39C8F609CE;
 Thu, 17 Dec 2026 06:54:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34AD1F00936;
 Thu, 17 Dec 2026 06:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490463;
 bh=hSEMCmWAWEBX0uCElwFA/676ltXeNlzXSDb5Z4vmtFM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kcRZSZbkn01vVvA0/9SNcgyHFKP+yv7UJl/FiRcaay98kRmpteBd2bPsa6yjwjs3K
 FVB1gO07VJ41xC6j8C0Xwr/ERiPd7UiJXn+VbqyKogK6tHp17IsaV2ZsezO/MfeOE/
 +hCFCITiMNvI+HZ3APZv5hsl4zU7DrE+it86iExWRypFApbMM6tbi+pVtGw3eBTamM
 Gc/8BZkbUqSyLm2jtEksPCO2VyFKzkekhO0BecoZcu9Ux2buvZHsNi3ui5gEmJSXrO
 PI6Y1KD4LBAwlgk7qU8luD+XmG719QO9uKHwpw4Oq8LByWfx6R8PthsXvnQPfQUIM9
 Hzx/RPgqHsbbA==
Message-ID: <sashiko-outbox-274632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/14] drm/amdgpu/userq: add helpers to keep the user
 queues of one engine across a reset
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217063402.2388301-7-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-7-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:54:23 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] drm/amdgpu/userq: userq state transitions race with engine
  reset HQD recovery
- [Medium] drm/amdgpu/userq: amdgpu_userq_restore_hqds() does not cancel
  hang_detect_work
- [Medium] drm/amdgpu: amdgpu_userq_restore_hqds() keeps MAPPED state on
  failed unmap
- [Medium] drm/amdgpu/userq: amdgpu_userq_restore_hqds() skips PREEMPTED
  queues on HQDs
- [Medium] drm/amdgpu/userq: userq_mutex trylock inversion aborts HQD
  restoration
- [Medium] drm/amdgpu/gfx: unmasked CP_GFX_MQD_BASE_ADDR_HI breaks
  mqd_addr match
- [Medium] drm/amdgpu/userq: missing remove_queue_after_reset in
  restore_hqds()
- [Low] drm/amdgpu/userq: missing reset_mutex lockdep asserts and API
  locking docs
- [Low] drm/amdgpu/userq: O(N_userq * N_hqd) MMIO sweeps in
  amdgpu_userq_save_hqds()
--

commit 71f6ab5dbc4293596b996a8f668e178c65997943
Author: Jesse Zhang <Jesse.Zhang@amd.com>

drm/amdgpu/userq: add helpers to keep the user queues of one engine across =
a reset

This commit adds amdgpu_userq_save_hqds(), amdgpu_userq_restore_hqds(),
and amdgpu_userq_clear_hqds() to snapshot resident GFX user queue HQDs
before an engine reset and either restore and remap switched-out queues
or mark connected queues hung afterward.  It also moves the doorbell
XArray erasure before unlocking userq_mutex on initial map failure in
amdgpu_userq_create().

Link: https://sashiko.dev/#/patchset/20261126093417.192538-1-Jesse.Zhang@am=
d.com?part=3D8

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_userq.c
> index 902be400d2b7e..34cffc0b7694f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c

[ ... ]

> @@ -1618,3 +1617,115 @@ int amdgpu_userq_post_reset(struct amdgpu_device =
*adev, bool vram_lost)
> =20
>  	return ret;
>  }
> +
> +/**
> + * amdgpu_userq_save_hqds - save the HQDs of the user queues before an e=
ngine reset
> + * @adev: amdgpu device
> + * @queue_type: AMDGPU_HW_IP_* type of the queues on the reset engine
> + */
> +void amdgpu_userq_save_hqds(struct amdgpu_device *adev, u32 queue_type)
> +{
> +	struct xarray *xa =3D &adev->userq_doorbell_xa;
> +	struct amdgpu_gfx_saved_hqd hqd;
> +	struct amdgpu_usermode_queue *queue;
> +	unsigned long doorbell, flags;
> +
> +	lockdep_assert_held(&adev->gfx.mec.reset_mutex);
> +	adev->gfx.num_saved_gfx_hqds =3D 0;
> +	if (!adev->gfx.funcs->save_hqd)
> +		return;
> +
> +	xa_lock_irqsave(xa, flags);
> +	xa_for_each(xa, doorbell, queue) {
> +		u64 context, mqd_addr;
> +
> +		if (adev->gfx.num_saved_gfx_hqds >=3D AMDGPU_MAX_GFX_QUEUES)
> +			break;
> +		if (queue->queue_type !=3D queue_type)
> +			continue;
> +		context =3D queue->fence_drv->context;
> +		mqd_addr =3D queue->mqd.gpu_addr;
> +		xa_unlock_irqrestore(xa, flags);
> +
> +		if (adev->gfx.funcs->save_hqd(adev, doorbell, &hqd) &&

[Severity: Low]
Can this walk the hardware GFX HQD slots once instead of scanning all
HQDs for every entry in userq_doorbell_xa?

Each save_hqd() call invokes detect_hung_queue(), which takes srbm_mutex
and sweeps every ME/pipe/queue slot via MMIO while cycling the
IRQ-disabling xa_lock (contending with amdgpu_userq_process_fence_irq()
on running compute and SDMA queues).  With many GFX user queues
registered across processes, this turns the snapshot into
O(N_userq * N_hqd) MMIO sweeps while MES is suspended.  Scanning the
2-8 hardware HQDs once under srbm_mutex and looking up active doorbells
with xa_load() would make this O(N_hqd).

> +		    hqd.on_hqd && hqd.mqd_addr =3D=3D mqd_addr) {
> +			hqd.fence_context =3D context;
> +			adev->gfx.saved_gfx_hqds[adev->gfx.num_saved_gfx_hqds++] =3D hqd;
> +		}
> +		xa_lock_irqsave(xa, flags);
> +	}
> +	xa_unlock_irqrestore(xa, flags);
> +}

[Severity: Medium]
Can hqd.mqd_addr fail to match queue->mqd.gpu_addr when upper bits of
regCP_GFX_MQD_BASE_ADDR_HI are non-zero?

Both gfx_v11_0_save_hqd() and gfx_v12_0_save_hqd() assemble
hqd->mqd_addr from raw regCP_GFX_MQD_BASE_ADDR and
regCP_GFX_MQD_BASE_ADDR_HI reads without masking BASE_ADDR_MASK or
BASE_ADDR_HI_MASK, even though regCP_GFX_MQD_BASE_ADDR_HI also holds
APP_VMID in bits 31:28.  If firmware populates APP_VMID or any
non-address bit, the exact 64-bit comparison against the 48-bit GTT
address mqd_addr fails and the resident queue is silently skipped,
leaving MES out of sync with the reset-cleared HQD.  Masking both
register reads with BASE_ADDR_MASK and BASE_ADDR_HI_MASK in save_hqd()
would avoid this.

[ ... ]

> +int amdgpu_userq_restore_hqds(struct amdgpu_device *adev, u32 queue_type)
> +{
> +	const struct amdgpu_userq_funcs *userq_funcs =3D adev->userq_funcs[queu=
e_type];
> +	struct xarray *xa =3D &adev->userq_doorbell_xa;
> +	u32 i;
> +
> +	for (i =3D 0; i < adev->gfx.num_saved_gfx_hqds; i++) {
> +		const struct amdgpu_gfx_saved_hqd *hqd =3D &adev->gfx.saved_gfx_hqds[i=
];
> +		struct amdgpu_usermode_queue *queue;
> +		struct amdgpu_userq_mgr *mgr;
> +		int r;
> +
> +		{
> +			guard(spinlock_irqsave)(&xa->xa_lock);
> +
> +			queue =3D xa_load(xa, hqd->doorbell_index);
> +			if (!queue || queue->fence_drv->context !=3D hqd->fence_context)
> +				continue;
> +
> +			mgr =3D queue->userq_mgr;
> +			/* userq_mutex nests outside the reset-domain semaphore. */
> +			if (!mutex_trylock(&mgr->userq_mutex))
> +				return -EBUSY;
> +		}

[Severity: Medium]
Does mutex_trylock() here abort HQD restoration whenever a queue is
being destroyed or evicted during the engine reset?

Both amdgpu_userq_destroy() and amdgpu_eviction_fence_suspend_worker()
hold uq_mgr->userq_mutex across an uninterruptible wait on
queue->last_fence while the queue is still in userq_doorbell_xa:

CPU0 (engine reset)               CPU1 (userq destroy / eviction)
soft_reset_gfx_cp()
  /* wipes resident GFX HQDs */
                                  mutex_lock(&uq_mgr->userq_mutex)
                                  amdgpu_userq_wait_for_last_fence()
                                    /* waits for last_fence */
amdgpu_userq_restore_hqds()
  mutex_trylock(&mgr->userq_mutex)  <-- returns -EBUSY

Once the reset wipes the HQD, queue->last_fence cannot signal until
amdgpu_userq_restore_hqds() remaps or force-completes the queue, so the
trylock is guaranteed to fail, abandoning all remaining saved HQDs and
forcing escalation to a full GPU reset.

> +
> +		if (queue->state !=3D AMDGPU_USERQ_STATE_MAPPED) {
> +			mutex_unlock(&mgr->userq_mutex);
> +			continue;
> +		}

[Severity: Medium]
Can concurrent user queue state transitions race with the
save/reset/restore window and drop saved HQD state?

amdgpu_device_ip_soft_reset() holds adev->reset_domain->sem only for
reading, and amdgpu_userq_unmap_helper() and amdgpu_userq_map_helper()
also take only a read lock (while amdgpu_userq_preempt_helper() takes
none):

CPU0 (engine reset)               CPU1 (eviction worker)
down_read(&reset_domain->sem)
amdgpu_userq_save_hqds()
soft_reset_gfx_cp()
  /* wipes resident GFX HQDs */
                                  amdgpu_userq_evict()
                                    amdgpu_userq_unmap_helper()
                                      down_read(&reset_domain->sem)
                                      queue->state =3D ..._UNMAPPED
amdgpu_userq_restore_hqds()
  queue->state !=3D ..._MAPPED      <-- skips queue, clears snapshot

When amdgpu_userq_restore_all() later remaps that queue, it either uses
stale MQD ring pointers (skipping restore_hqd()) or remaps a connected
queue whose PFP state was destroyed without marking it hung.  A queue
newly mapped between save_hqds() and soft_reset_gfx_cp() can also have
its HQD wiped without being in saved_gfx_hqds[].

[Severity: Medium]
Should this also handle queues in AMDGPU_USERQ_STATE_PREEMPTED?

When enforce_isolation suspends GFX user queues for kernel GFX work,
amdgpu_userq_stop_sched_for_enforce_isolation() calls
amdgpu_userq_preempt_helper(), which suspends the gang and sets
queue->state to AMDGPU_USERQ_STATE_PREEMPTED while the queue stays
mapped in MES and can still sit on a GFX HQD.  If a kernel GFX job then
triggers an engine soft reset, amdgpu_userq_save_hqds() snapshots the
preempted queue, the reset clears its HQD, and this check skips it and
clears num_saved_gfx_hqds.  When isolation ends and resume_gang() runs,
MES does not reload a queue whose HQD was cleared, leaving the queue
wedged.

> +
> +		r =3D userq_funcs->unmap(queue);
> +		if (r) {
> +			mutex_unlock(&mgr->userq_mutex);
> +			return r;
> +		}

[Severity: Medium]
Does unmapping a reset-cleared queue via userq_funcs->unmap() need
remove_queue_after_reset set?

mes_userq_unmap() zero-initializes mes_remove_queue_input, leaving
remove_queue_after_reset false.  When MES gangs are suspended and the
HQD was already cleared by the engine reset, other post-reset unmap
paths such as mes_v12_0_unmap_legacy_queue() set
remove_queue_after_reset =3D 1 so MES drops its internal state directly;
without it, MES asks CP to unmap the already-reset queue, which can
time out and force a full GPU reset or overwrite the saved MQD state.

[Severity: Medium]
Does returning here without setting queue->state to
AMDGPU_USERQ_STATE_HUNG lead to a double free of gang_ctx_array_index?

When mes->use_rs64mem is set, mes_userq_unmap() frees
queue->gang_ctx_array_index from mes->gang_ctx_bitmap before checking
the return code:

drivers/gpu/drm/amd/amdgpu/mes_userqueue.c:mes_userq_unmap() {
	...
	if (mes->use_rs64mem)
		amdgpu_mes_free_gang_ctx_index(mes, queue->gang_ctx_array_index);
	if (r) {
		DRM_ERROR("Failed to unmap queue in HW, err (%d)\n", r);
		return r;
	}
	...
}

Leaving queue->state as AMDGPU_USERQ_STATE_MAPPED lets a later
amdgpu_userq_pre_reset() during full GPU reset escalation (or
amdgpu_userq_destroy()) call userq_funcs->unmap() a second time and
clear the same gang_ctx_bitmap bit again, which can alias a slot
allocated to another queue.

[ ... ]

> +		if (hqd->connected || r) {
> +			amdgpu_userq_fence_driver_force_completion(queue);
> +			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
> +			queue->state =3D AMDGPU_USERQ_STATE_HUNG;
> +		}

[Severity: Medium]
Should this cancel queue->hang_detect_work when force-completing the
queue and marking it hung?

Neither amdgpu_userq_fence_driver_force_completion() nor the engine
soft reset path cancels queue->hang_detect_work, and no fence IRQ will
arrive after the queue is unmapped.  If userspace keeps the queue open
past gfx_timeout, amdgpu_userq_hang_detect_work() fires and either
triggers a full GPU reset (when AMDGPU_RESET_TYPE_PER_QUEUE is not
supported) or spuriously increments adev->gpu_reset_counter and emits a
drm_dev_wedged_event().

[ ... ]

> +/**
> + * amdgpu_userq_clear_hqds - drop the saved HQDs after a failed engine r=
eset
> + * @adev: amdgpu device
> + * @queue_type: AMDGPU_HW_IP_* type of the queues on the reset engine
> + */
> +void amdgpu_userq_clear_hqds(struct amdgpu_device *adev, u32 queue_type)
> +{
> +	adev->gfx.num_saved_gfx_hqds =3D 0;
> +}

[Severity: Low]
amdgpu_userq_save_hqds() asserts
lockdep_assert_held(&adev->gfx.mec.reset_mutex), but
amdgpu_userq_restore_hqds() and amdgpu_userq_clear_hqds() access the
same saved_gfx_hqds[] and num_saved_gfx_hqds fields without that
assertion.  None of the three kernel-doc comments document their
locking requirements either.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063402.2388=
301-1-Jesse.Zhang@amd.com?part=3D7
