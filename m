Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A2F606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mf4bxcOk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 764C310E00F;
	Sun, 20 Dec 2026 11:24:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCEE710E00F;
 Sun, 20 Dec 2026 11:24:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 934DF41892;
 Sun, 20 Dec 2026 11:24:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591211F000D9;
 Sun, 20 Dec 2026 11:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797765864;
 bh=bQ5tGW5bdpGGj+MtLGBpn7wR89cH0hCU8UIj719M+CQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mf4bxcOkTJwChRB/WBm1GYYHSd5WCWY2VU9wIzmGxe0clacJKSCfBRslsuZo5X4dr
 BoUkJfS8zs7pEAphy2Z/4s4N3OnvPcvtubouOVxcGEMoeb3N6UDq3LAUS1rLEh+3c3
 Chz99SI4+Z984dOmpz/OvN34FoTQ7RFMKj1bJWi0TGPPHOwZKvDNiBxM8mm7NEg4fA
 J5B74jwO8wfiFAeWBg0KtklWOpqSdO8/m6ecFsY2deR59OstvAVDaFlofJ6ZSNMaIv
 f1u+BPmFuHKKETHr7QdnwFBbEFQe6cSnOa0lejLuE1wyv0B9tICnfT9fEXlmPmq0ll
 z23dV1UxWr2rg==
Message-ID: <sashiko-outbox-280308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 5/5] drm/amdgpu: restart the schedulers of a
 failed GPU recovery
To: "Aaron Dyck" <aaron.p.dyck@gmail.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218202232.1584120-6-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
 <20261218202232.1584120-6-aaron.p.dyck@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:24:23 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/amdgpu: paused SDMA schedulers deadlock unbind/VM teardown
  and leak jobs
- [High] drm/amdgpu: kept-stopped SDMA schedulers deadlock suspend and
  stay paused
- [High] drm/amdgpu: amdgpu_device_sched_reset_failed() restarts SDMA on
  dead hardware
- [Medium] drm/amdgpu: kept-stopped SDMA rings loop TDR timeouts on
  force-completed jobs
- [Medium] drm/amdgpu: restarting non-ready compute rings drops cleaner
  shader jobs
- [Medium] drm/amdgpu: failed per-ring reset leaves
  sched_stopped_for_reset unset
- [Medium] drm/amdgpu: amdgpu_device_sched_reset_failed() runs while
  reset lock is held
- [Low] drm/amdgpu: amdgpu_device_sched_reset_failed() keeps stale reset
  flag
--

commit 26afcc4ebf18eff34362c4f2d4699303eba829b1
Author: Aaron Dyck <aaron.p.dyck@gmail.com>

drm/amdgpu: restart the schedulers of a failed GPU recovery

This commit tracks ring schedulers stopped during GPU recovery with a
new sched_stopped_for_reset flag and restarts them in
amdgpu_device_sched_reset_failed() when recovery fails, while keeping
non-ready TTM buffer-funcs and VM PTE ring schedulers stopped.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 0453a5e801829..d65d36e48ad12 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -5644,6 +5644,45 @@ static void amdgpu_device_recovery_put_reset_lock(=
struct amdgpu_device *adev,
>  	amdgpu_device_unlock_reset_domain(tmp_adev->reset_domain);
>  }
> =20
> +/*
> + * The schedulers that a GPU recovery stops and starts again: those of r=
eady
> + * rings, and those that an earlier recovery stopped while the ring is n=
ot
> + * ready (see amdgpu_ring.sched_stopped_for_reset).
> + */
> +static bool amdgpu_device_ring_sched_for_reset(struct amdgpu_ring *ring)
> +{
> +	if (amdgpu_ring_sched_ready(ring))
> +		return true;
> +
> +	return ring && !ring->no_scheduler && ring->sched_stopped_for_reset;
> +}

[Severity: Medium]
Can a failed per-ring reset leave a stopped ring skipped by the full
recovery that follows?

When amdgpu_job_timedout() attempts a per-ring reset, it stops the
scheduler without setting sched_stopped_for_reset.  Handlers such as
vcn_v4_0_3_reset_jpeg_post_helper() and sdma_v7_0_gfx_resume_instance()
clear ring->sched.ready on ring test failure and return an error, which
immediately escalates to amdgpu_device_gpu_recover().  Because both
sched.ready and sched_stopped_for_reset are false,
amdgpu_device_halt_activities() never flags the ring,
amdgpu_device_pre_asic_reset() skips force-completing its fences, and
amdgpu_device_sched_reset_failed() leaves even non-MM rings like JPEG
permanently paused.

Similarly, if amdgpu_device_health_check() fails and jumps to end_reset,
amdgpu_device_sched_reset_failed() never runs and any scheduler stopped
by the preceding per-ring or IP soft reset stays stopped.

> +static bool amdgpu_device_ring_keep_stopped(struct amdgpu_ring *ring)
> +{
> +	struct amdgpu_device *adev =3D ring->adev;
> +	unsigned int i;
> +
> +	if (amdgpu_ring_sched_ready(ring))
> +		return false;

[Severity: High]
Does checking amdgpu_ring_sched_ready(ring) here restart SDMA and other
kernel schedulers on dead hardware when a reset fails before clearing
ring->sched.ready?

Most failure paths do not clear ring->sched.ready: SDMA hw_fini disables
the engine without touching it, sienna_cichlid_mode2_reset() halts
GFXHUB and calls pci_clear_master() while leaving it true, and
amdgpu_ib_ring_tests() returns early on gfx_0 failure before testing
SDMA rings.  When amdgpu_device_gpu_recover() jumps to reset_unlock and
calls amdgpu_device_sched_reset_failed(), ring->sched.ready is still
true, so even buffer_funcs_scheds and vm_pte_scheds are restarted.

Because amdgpu_job_run() only skips jobs with user_submission set when
reset_res is non-zero, kernel TTM clears and VM PTE unmaps are emitted
onto the dead ring and hang with repeated timeouts.  If a later recovery
runs, amdgpu_device_pre_asic_reset() sees sched.ready true and
force-completes those unexecuted fences, exposing stale VRAM or freeing
pages while page tables still point at them.

> +	for (i =3D 0; i < adev->mman.num_buffer_funcs_scheds; i++)
> +		if (adev->mman.buffer_funcs_scheds[i] =3D=3D &ring->sched)
> +			return true;
> +
> +	for (i =3D 0; i < adev->vm_manager.vm_pte_num_scheds; i++)
> +		if (adev->vm_manager.vm_pte_scheds[i] =3D=3D &ring->sched)
> +			return true;
> +
> +	return false;
> +}

[Severity: Medium]
Can restarting a non-ready compute ring silently drop cleaner shader
isolation jobs?

amdgpu_gfx_run_cleaner_shader() checks ring->sched.ready without holding
reset_domain->sem and submits a kernel job (user_submission =3D=3D false)
via amdgpu_gfx_run_cleaner_shader_job().  If a concurrent failed
recovery marks that compute ring not ready and restarts its scheduler,
amdgpu_ib_schedule() rejects the job with -EINVAL, but
amdgpu_gfx_run_cleaner_shader_job() ignores f->error after
dma_fence_wait() and reports success to the run_cleaner_shader sysfs
attribute without scrubbing LDS/GPR state.

In addition, when adev->sdma.has_page_queue is set, buffer_funcs_scheds
and vm_pte_scheds only track sdma.instance[].page.sched, so non-ready
sdma.instance[].ring.sched rings used by UALink kernel copy jobs are
also restarted and reject those jobs with -EINVAL.

[Severity: High]
Can leaving an SDMA ring scheduler paused here deadlock system suspend
and leave the scheduler stuck paused after S3 resume?

During suspend, amdgpu_device_suspend() calls amdgpu_vm_flush_entities(),
which waits uninterruptibly with MAX_SCHEDULE_TIMEOUT on VM root BO
fences, and then calls amdgpu_device_evict_resources() and
amdgpu_ttm_disable_buffer_funcs() while the SDMA scheduler is still
paused, deadlocking if any VM PTE or TTM job is queued.

Even if no SDMA jobs are queued and S3 suspend succeeds,
amdgpu_device_resume() reinitializes SDMA and sets ring->sched.ready
back to true via amdgpu_device_ip_resume(), but never calls
drm_sched_wqueue_start() or clears sched_stopped_for_reset.  All
subsequent TTM moves, clears, and VM PTE updates then stall until a
full GPU recovery runs.

[ ... ]

> @@ -5888,6 +5931,40 @@ static void amdgpu_device_display_reset_failed(str=
uct list_head *device_list)
[ ... ]
> +static void amdgpu_device_sched_reset_failed(struct list_head *device_li=
st)
> +{
> +	struct amdgpu_device *tmp_adev =3D NULL;
> +	int i;
> +
> +	/* Order the reset_res store, see amdgpu_device_sched_resume() */
> +	smp_wmb();
> +
> +	list_for_each_entry(tmp_adev, device_list, reset_list) {
> +		for (i =3D 0; i < AMDGPU_MAX_RINGS; ++i) {
> +			struct amdgpu_ring *ring =3D tmp_adev->rings[i];
> +
> +			if (!ring || ring->no_scheduler ||
> +			    !ring->sched_stopped_for_reset ||
> +			    amdgpu_device_ring_keep_stopped(ring))
> +				continue;
> +
> +			drm_sched_wqueue_start(&ring->sched);
> +		}
> +	}
> +}

[Severity: High]
Does leaving non-ready SDMA schedulers paused here deadlock PCI
unbind/unload (WEDGED=3Drebind) and VM teardown, and leak pending jobs?

While pause_submit stays true and mman.buffer_funcs_enabled remains
enabled, GEM and VA ioctls continue queueing jobs onto the TTM and VM
entities, which never drain.  When userspace unbinds the PCI device to
recover, amdgpu_device_fini_hw() calls amdgpu_ttm_disable_buffer_funcs()
-> drm_sched_entity_destroy() -> drm_sched_entity_flush() before
amdgpu_device_fini_sw() can run drm_sched_fini().  Because the unbind
task is not PF_EXITING, drm_sched_entity_flush() blocks indefinitely in
wait_event_killable() while holding the PCI device lock.

Closing a DRM fd hits a similar hang in amdgpu_vm_fini(), which waits
uninterruptibly on vm->last_unlocked without a timeout, pinning the
drm_device reference.  In addition, while pause_submit is true,
drm_sched_run_free_queue() refuses to run work_free_job, and since
amdgpu_sched_ops has no .cancel_job callback, drm_sched_fini() leaks
any remaining jobs on sched->pending_list.

[Severity: Medium]
Does keeping a non-ready SDMA scheduler paused leave force-completed
jobs looping TDR timeouts indefinitely?

amdgpu_device_pre_asic_reset() force-completes in-flight fences on the
SDMA ring before reinit marks it not ready, but with pause_submit left
true, drm_sched_run_free_queue() is a no-op and those jobs stay on
sched->pending_list.  When amdgpu_job_timedout() returns
DRM_GPU_SCHED_STAT_NO_HANG on the reset_res check,
drm_sched_job_timedout() reinserts the already-completed job and
re-arms work_tdr, firing the timeout repeatedly on the same job.

[Severity: Low]
Should amdgpu_device_sched_reset_failed() clear
ring->sched_stopped_for_reset when restarting a ready ring, matching
amdgpu_device_sched_resume()?

Leaving the flag set on an already-restarted ready ring breaks the
invariant that rings stopped and marked not ready outside a full
recovery (for example by amdgpu_debugfs_test_ib_show() on an IB test
failure) are not restarted by a later recovery.

[ ... ]

> @@ -6056,8 +6133,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device=
 *adev,
>  	 */
>  	if (r || !(job_signaled || need_emergency_restart))
>  		atomic_set(&adev->reset_domain->reset_res, r);
> -	if (r)
> +	if (r) {
>  		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
> +		amdgpu_device_sched_reset_failed(&device_list);
> +	}
>  	amdgpu_device_display_reset_failed(&device_list);
>  	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
>  	amdgpu_ras_post_reset(adev, &device_list);

[Severity: Medium]
Can calling amdgpu_device_sched_reset_failed() before
amdgpu_device_recovery_put_reset_lock() trigger a lockdep warning and
concurrent hardware writes while reset_domain->sem is write-locked?

For any restarted ring whose sched.ready is still true, a queued kernel
job (user_submission =3D=3D false) can start running on sched->submit_wq
before the recovery thread releases reset_domain->sem:

Recovery thread                     submit_wq kworker
amdgpu_device_recovery_get_reset_lock()
  down_write(&reset_domain->sem)
...
amdgpu_device_sched_reset_failed()
  drm_sched_wqueue_start(...)
                                    amdgpu_job_run()
                                      amdgpu_ib_schedule()
                                        amdgpu_ring_commit()
                                          amdgpu_mm_wdoorbell64()
                                            amdgpu_device_skip_hw_access()
                                              lockdep_assert_held()
                                                <-- lockdep warning
amdgpu_device_display_reset_failed()
amdgpu_device_recovery_put_reset_lock()
  up_write(&reset_domain->sem)

Calling amdgpu_device_sched_reset_failed() after
amdgpu_device_recovery_put_reset_lock() avoids racing kernel job
submissions against reset teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218202232.1584=
120-1-aaron.p.dyck@gmail.com?part=3D5
