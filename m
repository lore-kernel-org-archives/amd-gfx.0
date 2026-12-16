Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1ED606A33C
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2uEChqu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 018C210EA1B;
	Wed, 16 Dec 2026 20:53:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D43610EA1B;
 Wed, 16 Dec 2026 20:53:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 89A856062F;
 Wed, 16 Dec 2026 20:53:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18A081F00936;
 Wed, 16 Dec 2026 20:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797454385;
 bh=/hGiU5VMuWIbfTdUdYsogZAPLyaLDD/uvgE0SIGdkPU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=M2uEChquBWZecZVex2c1zIeIGxciAoGSCzJTnPQbYWmBirYAg1TzXtakiqZF2/bWa
 4ZI/HhN1cZi+vNBsPtCO3rNLi8qFFDC+vOeBRrlYPkkSoLin1QZ4iMcgksDgMjODR6
 3y2dH4j8xDxEoFqbZKEhb6CiLBeW3XOmeOtDPesYRsKsQAAYarJgCkZWGQe5fk+q9k
 vyT0kQebkCJMC8A+3dqGhZxANQjW8xW/0nOFjyLlNaCwewJkMhvz3ll4SgMo8n+fqQ
 8yAJyyDBLXyZeNWmFoa+tJ5Zb1N0G8IFA5rLIioqi8EaBlWdkK3O/pH8vNybyaWezP
 o+tFmkuXViKjg==
Message-ID: <sashiko-outbox-273862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/8] drm/amdgpu: don't wait for the devcoredump
 worker at teardown
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-6-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
 <20261216-amdgpu-devcoredump-fixes-v7-6-e74b556769ce@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:53:04 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: non-VRAM IB reads race with TTM DMA teardown after
  flush removal
- [High] drm/amdgpu: UAF on discovery.ip_top in coredump worker after
  flush removal
- [Medium] drm/amdgpu: missing coredump_hw_fini check on failed-probe
  XGMI devices
- [Medium] drm/amdgpu: dev_coredumpm() called on unbound or removed PCI
  devices
--

commit 24b03d3071f3537e99d19b7727f8226b6f38bd65
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: don't wait for the devcoredump worker at teardown

This commit removes flush_work(&adev->coredump_work) from
amdgpu_coredump_fini() to avoid a deadlock with the device lock during PCIe
error recovery.  Instead, the worker holds a drm_device reference, runs on a
dedicated module workqueue, and checks a new coredump_hw_fini flag under
coredump_vram_lock.

Link: https://lore.kernel.org/r/8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index caa327d048912..70d07b9e09ed4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -400,7 +417,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  				 */
>  				u64 len =3D min_t(u64, cursor.size, SZ_4K);
> =20
> -				if (READ_ONCE(bo_adev->in_suspend)) {
> +				if (amdgpu_devcoredump_vram_blocked(bo_adev)) {
>  					aborted =3D true;
>  					break;
>  				}

[Severity: High]
Can the non-VRAM placements right below this in amdgpu_devcoredump_print_ib=
s()
still race with TTM teardown once flush_work() is removed?

The TTM_PL_SYSTEM, TTM_PL_TT, and AMDGPU_PL_PREEMPT branches call
ttm_bo_kmap() and memcpy() without checking drm_dev_enter() or
coredump_hw_fini, holding only abo->tbo.base.resv.  Immediately after
amdgpu_coredump_fini(), amdgpu_device_fini_hw() calls
ttm_device_clear_dma_mappings(), which unpopulates bo->ttm without taking
bo->base.resv:

amdgpu_pci_remove()                 kworker
  amdgpu_device_fini_hw()             amdgpu_devcoredump_deferred_work()
    amdgpu_coredump_fini()              amdgpu_devcoredump_print_ibs()
      coredump_hw_fini =3D true             /* holds abo->tbo.base.resv */
    ttm_device_clear_dma_mappings()       ttm_bo_kmap(&abo->tbo, ...)
      ttm_tt_unpopulate(bdev, ttm)          memcpy(ib_content, kptr, ...)
        ttm_pool_free(...)                  <-- use-after-free

In addition, TTM_PL_TT and AMDGPU_PL_PREEMPT do not check
ttm_tt_is_populated(), so if the worker runs after
ttm_device_clear_dma_mappings() and pci_disable_device(), ttm_bo_kmap() cal=
ls
ttm_bo_populate() and allocates and DMA-maps new pages on an already disabl=
ed
PCI device with nothing left to clean them up.

[ ... ]

> @@ -678,6 +695,10 @@ static void amdgpu_devcoredump_deferred_work(struct =
work_struct *work)
>  	 */
>  	dev_coredumpm(coredump->adev->dev, THIS_MODULE, coredump, 0, GFP_NOWAIT,
>  		      amdgpu_devcoredump_read, amdgpu_devcoredump_free);
> +
> +put:
> +	/* This can free adev, and this work item with it. */
> +	drm_dev_put(adev_to_drm(adev));
>  }

[Severity: Medium]
Should dev_coredumpm() be skipped if the device has already been unplugged =
or
torn down?

When a GPU is unbound via sysfs (for example before VFIO rebind or rmmod),
amdgpu.ko is still live when the worker finishes, so dev_coredumpm_timeout(=
)'s
try_module_get(THIS_MODULE) succeeds.  That pins amdgpu in memory for five
minutes (DEVCD_TIMEOUT), causing rmmod amdgpu to fail with -EBUSY, and leav=
es
a devcoredump sysfs symlink attached to the unbound or rebound PCI device.

On PCI hot-unplug, sysfs_create_link() also fails with a spurious dev_warn()
while still leaving an orphaned devcoredump device pinning the module.

[ ... ]

> @@ -803,14 +824,22 @@ void amdgpu_coredump(struct amdgpu_device *adev, bo=
ol skip_vram_check,
>   */
>  void amdgpu_coredump_queue(struct amdgpu_device *adev)
>  {
> +	struct drm_device *dev =3D adev_to_drm(adev);
>  	int idx;
> =20
>  	/* Once unplugged, amdgpu_coredump_fini() frees it instead. */
> -	if (!drm_dev_enter(adev_to_drm(adev), &idx))
> +	if (!drm_dev_enter(dev, &idx))
>  		return;
> =20
> -	if (READ_ONCE(adev->coredump))
> -		queue_work(system_dfl_wq, &adev->coredump_work);
> +	/*
> +	 * Nothing waits for the worker at teardown, so keep adev alive until it
> +	 * is done.
> +	 */
> +	if (READ_ONCE(adev->coredump)) {
> +		drm_dev_get(dev);
> +		if (!queue_work(amdgpu_coredump_wq, &adev->coredump_work))
> +			drm_dev_put(dev);
> +	}
> =20
>  	drm_dev_exit(idx);
>  }

[Severity: Medium]
Can amdgpu_coredump_queue() call drm_dev_get() on a zero-refcount drm_device
after a failed probe on an XGMI hive?

Because a failed probe never calls drm_dev_unplug(), drm_dev_enter() contin=
ues
to succeed after amdgpu_coredump_fini() sets coredump_hw_fini.  If probe fa=
ils
after amdgpu_xgmi_add_device() adds adev to hive->device_list,
amdgpu_xgmi_remove_device() does not run until amdgpu_device_fini_sw() insi=
de
drm_dev_release():

CPU0 (failed probe)                 CPU1 (peer hive reset)
amdgpu_driver_unload_kms()
  amdgpu_coredump_fini()
    coredump_hw_fini =3D true
devm_drm_dev_init_release()
  drm_dev_put(dev)  /* ref -> 0 */
  drm_dev_release()                 amdgpu_job_core_dump()
    ...                               amdgpu_coredump_queue(tmp_adev)
      amdgpu_xgmi_remove_device()       drm_dev_enter() /* succeeds */
        /* waits on hive_lock */        drm_dev_get(dev)  <-- ref 0->1
                                        queue_work(..., &coredump_work)

Neither amdgpu_coredump() nor amdgpu_coredump_queue() checks coredump_hw_fi=
ni,
so a peer reset can also capture a new coredump after amdgpu_coredump_fini()
and leak it, or queue coredump_work on an adev that is about to be freed.

[ ... ]

> @@ -826,17 +855,19 @@ void amdgpu_coredump_fini(struct amdgpu_device *ade=
v)
>  	struct amdgpu_coredump_info *coredump;
> =20
>  	/*
> -	 * Finish deferred coredump formatting before HW/IP teardown. On
> -	 * removal the device is unplugged by now, so the worker can't be
> -	 * queued again.
> +	 * Don't flush the worker: it waits for reservations whose holders can
> +	 * wait for a reset that needs the device lock held here. It holds a
> +	 * device reference, and stops reading VRAM once coredump_hw_fini is
> +	 * set.
>  	 */
> -	flush_work(&adev->coredump_work);
> +	mutex_lock(&adev->coredump_vram_lock);
> +	adev->coredump_hw_fini =3D true;
> +	mutex_unlock(&adev->coredump_vram_lock);
> +
> +	/* A queued worker frees the coredump itself. */
> +	if (work_pending(&adev->coredump_work))
> +		return;
> =20
> -	/*
> -	 * A coredump captured during a reset that is still running is never
> -	 * queued. Don't format it here, as the worker would read the GPU in
> -	 * the middle of that reset.
> -	 */
>  	coredump =3D xchg(&adev->coredump, NULL);
>  	if (coredump)
>  		amdgpu_devcoredump_free(coredump);

[Severity: High]
Does removing flush_work() expose a use-after-free on adev->discovery.ip_top
when the worker runs amdgpu_discovery_dump()?

On IP-discovery GPUs, amdgpu_discovery_sysfs_early_init() sets
ip_top->standalone_mode and stores ip_top in adev->discovery.ip_top.  During
device removal, amdgpu_discovery_sysfs_fini() returns early in standalone m=
ode
without clearing adev->discovery.ip_top, and amdgpu_pci_remove() immediately
frees ip_top in amdgpu_discovery_sysfs_early_fini():

amdgpu_pci_remove()                 kworker
  amdgpu_driver_unload_kms()
    amdgpu_coredump_fini()
      /* work_pending: returns */
    amdgpu_discovery_sysfs_fini()
      /* standalone_mode: keeps ip_top */
  amdgpu_discovery_sysfs_early_fini()
    kobject_put(&ip_top->kobj)
      /* frees ip_top */            amdgpu_devcoredump_deferred_work()
                                      amdgpu_devcoredump_format()
                                        amdgpu_discovery_dump()
                                          spin_lock(&ip_top->die_kset...)
                                            <-- use-after-free

When the worker later drops the final drm_device reference via drm_dev_put(=
),
amdgpu_device_fini_sw() -> amdgpu_discovery_fini() also dereferences the sa=
me
freed adev->discovery.ip_top->standalone_mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amdgpu-dev=
coredump-fixes-v7-0-e74b556769ce@gmail.com?part=3D6
