Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC600606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 01:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPpZzR/A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16BD010EC99;
	Mon, 28 Dec 2026 01:26:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BD1B10EC99;
 Mon, 28 Dec 2026 01:26:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 62F4D60E6D;
 Mon, 28 Dec 2026 01:26:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3F281F000E8;
 Mon, 28 Dec 2026 01:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798421186;
 bh=gupVrizVEA91PvkNqq40kMkFNCYriUwb9mP/AvFbWus=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RPpZzR/Ai4JTpu6Z5LVH2ldQ3cDV3aaLXu26BRGhuB5lK0VsFy8oko7ota3LSggHp
 fT/kl4JhETp1tz9bd+e5egFXr8m4Q3sG3KzDCpa/cgOggqgc/rjoDDg0pRzpAQ+y4n
 ohJWZopVVmJsKIEYHXk1CiA/wU+vrVqgPA4iSyIvfG2wT33UXubJW1UwcsijU5dwe4
 gZDkOj4gyl+7XHlIfpVGTcO6V7CFh9VnjUtbY7ZOYNf8COLnr1DI3AsZY3G8ReMN1X
 lpSANhkjmbweThkK7Ua+7GE5oR0UHBpRJZN76xchq+CBJMHyWipIzWJrMyIHdy4/5n
 f6MQt/WaKhMEg==
Message-ID: <sashiko-outbox-289910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/amdgpu: wait for a PT move if SDMA dependency
 insertion fails
To: =?utf-8?b?TXUsIFppaGFv?= <Zihao.Mu@amd.com>, =?utf-8?b?YW1kLWdmeEBs?=
 =?utf-8?b?aXN0cy5mcmVlZGVza3RvcC5vcmc=?= <amd-gfx@lists.freedesktop.org>
Cc: =?utf-8?b?ZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw==?=
 <dri-devel@lists.freedesktop.org>
In-Reply-To: <MW3PR12MB457258F29777F4C23E7555CD9E22A@MW3PR12MB4572.namprd12.prod.outlook.com>
References: <MW3PR12MB457258F29777F4C23E7555CD9E22A@MW3PR12MB4572.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 01:26:25 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: synchronous dma_fence_wait() deadlocks retry fault
  handler
- [High] drm/amdgpu: dma_fence_wait() in amdgpu_vm_sdma_update() can
  deadlock
- [Medium] drm/amdgpu: dma_fence_wait() in drm_dev_enter() deadlocks
  device unplug
- [Medium] drm/amdgpu: dead wait error check leaves void PTE walker
  discarding errors
--

commit dec901ca31470f7e25cd426bb8ce241a5456e0e2
Author: Zihao Mu <zmu@amd.com>

drm/amdgpu: wait for a PT move if SDMA dependency insertion fails

This commit falls back to waiting synchronously on a page table
reservation fence in amdgpu_vm_sdma_update() when adding it as an SDMA
job dependency fails.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/dr=
m/amd/amdgpu/amdgpu_vm_sdma.c
> index a5ed501753311..ffd0688cfd897 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
> @@ -225,8 +225,13 @@ static int amdgpu_vm_sdma_update(struct amdgpu_vm_up=
date_params *p,
>  	/* Wait for PD/PT moves to be completed */
>  	dma_resv_iter_begin(&cursor, bo->tbo.base.resv, DMA_RESV_USAGE_KERNEL);
>  	dma_resv_for_each_fence_unlocked(&cursor, fence) {
> -		dma_fence_get(fence);
> -		r =3D drm_sched_job_add_dependency(&p->job->base, fence);
> +		r =3D drm_sched_job_add_dependency(&p->job->base,
> +						 dma_fence_get(fence));
> +		if (!r)
> +			continue;
> +
> +		/* Wait on the iterator's reference before encoding PTEs. */
> +		r =3D dma_fence_wait(fence, false);

[Severity: High]
Can this synchronous wait deadlock the retry page-fault worker?

All PD/PT BOs and AMDGPU_GEM_CREATE_VM_ALWAYS_VALID user BOs share
vm->root.bo->tbo.base.resv.  A VRAM clear or move submitted via
amdgpu_ttm_prepare_job() depends on all DMA_RESV_USAGE_BOOKKEEP fences in
that reservation (including active faulting CS jobs) and installs its
fence as DMA_RESV_USAGE_KERNEL.

When ih1_work or ih_soft_work runs amdgpu_gmc_handle_retry_fault() ->
amdgpu_vm_handle_fault() -> amdgpu_vm_update_range(..., immediate=3Dtrue),
hitting xa_alloc() failure under memalloc_noreclaim_save() blocks the
single per-device retry fault worker on a fence that cannot signal until
amdgpu_vm_handle_fault() updates the PTE and rings the retry CAM doorbell.
That stalls retry fault handling for all VMs on the GPU until TDR triggers
a GPU reset, or permanently when GPU recovery is disabled.

On non-immediate userspace VM update ioctl paths, passing false instead of
an interruptible wait (unlike amdgpu_vm_cpu_update()) also leaves user
threads unkillable in TASK_UNINTERRUPTIBLE while holding
vm->eviction_lock.

[Severity: High]
Does waiting here while holding vm->eviction_lock introduce an ABBA
deadlock?

CPU0                              CPU1 (ih1_work)
----                              ---------------
lock(&vm->eviction_lock)
dma_fence_wait(fence, false)
  (waits on faulting job)
                                  amdgpu_vm_handle_fault()
                                    lock(&vm->eviction_lock)

 *** DEADLOCK ***

CPU0: svm_range_unmap_from_gpu() -> amdgpu_vm_update_range() ->
      amdgpu_vm_sdma_update()
CPU1: amdgpu_gmc_handle_retry_fault() -> amdgpu_vm_handle_fault() ->
      amdgpu_vm_update_range() -> amdgpu_vm_begin_critical()

amdgpu_vm_begin_critical() holds vm->eviction_lock across
amdgpu_vm_sdma_update(), including unlocked MMU-notifier invalidations
that do not hold vm->root.bo->tbo.base.resv.  If CPU0 blocks in
dma_fence_wait() on a DMA_RESV_USAGE_KERNEL fence that depends on a
faulting GPU job, ih1_work blocks on vm->eviction_lock and cannot resolve
the fault until a GPU reset (or permanently if GPU recovery is disabled).

[Severity: Medium]
Will sleeping uninterruptibly inside drm_dev_enter() deadlock device
unplug?

CPU0                            CPU1
amdgpu_vm_update_range()
  drm_dev_enter()
  amdgpu_vm_sdma_update()
    dma_fence_wait(...)
                                amdgpu_pci_remove()
                                  drm_dev_unplug()
                                    synchronize_srcu()  <-- waits on CPU0
                                  amdgpu_driver_unload_kms()
                                    (never reached to signal fence)

All callers of amdgpu_vm_sdma_update() hold the drm_unplug_srcu read lock
via drm_dev_enter().  During PCI hot-unplug or amdgpu_device_halt(),
drm_dev_unplug() blocks in synchronize_srcu() before
amdgpu_fence_driver_hw_fini() can force-signal hardware fences.

Once dev->unplugged is set, amdgpu_job_timedout() returns
DRM_GPU_SCHED_STAT_ENODEV without signaling the fence, leaving both
threads wedged forever.

>  		if (r) {
>  			dma_resv_iter_end(&cursor);
>  			return r;

[Severity: Medium]
Can this error check trigger for native fences, and does returning an
error here prevent silent partial updates?

Neither amdgpu nor drm_sched defines a custom dma_fence_ops.wait callback,
so dma_fence_wait(fence, false) runs dma_fence_default_wait() with
intr=3Dfalse and MAX_SCHEDULE_TIMEOUT, which ignores fence->error and never
returns a negative value.  Even if a foreign fence returned an error,
amdgpu_vm_pte_update_flags() is void and discards the return value of
update_funcs->update(), so amdgpu_vm_ptes_update() advances to the next
batch and still returns 0 with missing PTEs.

Propagating errors through amdgpu_vm_pte_update_flags() and
amdgpu_vm_ptes_update() instead would also address the same silent partial
PTE updates on IB rollover allocation failure in
amdgpu_vm_sdma_alloc_job() and -ERESTARTSYS in amdgpu_vm_cpu_update().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/MW3PR12MB457258F297=
77F4C23E7555CD9E22A@MW3PR12MB4572.namprd12.prod.outlook.com?part=3D1
