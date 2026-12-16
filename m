Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE65E606A33F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hR3mNiFP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6953E10E9FB;
	Wed, 16 Dec 2026 20:42:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 990C310E9FB;
 Wed, 16 Dec 2026 20:42:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CC40961DED;
 Wed, 16 Dec 2026 20:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593561F01562;
 Wed, 16 Dec 2026 20:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797453734;
 bh=pEFhtPcwL1fcEn/uku3KClg/6subq98kj3jGyV55Tbw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hR3mNiFPY4WEjT/myzVUuiQMXmaBvu7lxPqu3ZjNsZLN8TrcnhqwHe7wu86ObP9DT
 sy9cL8l/5ublavZK3dViFbICs4QK9dFQqe8CoXboqRuRhG1Y4z9PIbZpxLw5Rc72E5
 Ifia1ki+a6Lm36FkQSopeC7fNy8Rlqko8XQqe+BVb4MDsa7jGMX31z/Z0ZcwS0dUG7
 M75l3ljbr9VpucpSFvxLGexXw6YDPdwZ4jWeBXrxqCF08jzjsQF2OzDBCjQwbKs5Zh
 giPdSaKDZSO2SAqdehFjqv1EW5NNZ7OvtkyRWWffRBGpz2nH2aje2SB76AXuqKK4Gq
 b94aj+SXcwOBg==
Message-ID: <sashiko-outbox-273844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/8] drm/amdgpu: don't read VRAM of a powered down
 device for the devcoredump
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-4-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
 <20261216-amdgpu-devcoredump-fixes-v7-4-e74b556769ce@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:42:13 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: TOCTOU and missing loop recheck on no_hw_access
  in devcoredump
- [Low] drm/amdgpu: unannotated concurrent writes to adev->in_suspend
--

commit 1f0767b7fc5cc48c7a764bcdcf9b4de1fe323987
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: don't read VRAM of a powered down device for the devcoredump

This commit prevents the devcoredump worker from reading VRAM when
no_hw_access is set, holds a runtime PM reference during VRAM reads, and
adds coredump_vram_lock to synchronize with system suspend.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 539607a51ad67..5dbc20985a006 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -338,12 +342,40 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  			struct amdgpu_device *bo_adev =3D
>  				amdgpu_ttm_adev(abo->tbo.bdev);
>  			struct amdgpu_res_cursor cursor;
> -			int idx;
> +			bool aborted =3D false;
> +			int idx, pm;
> =20
>  			/* The aperture path doesn't check for unplug itself. */
>  			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
>  				break;
> =20
> +			/*
> +			 * A failed resume sets no_hw_access without
> +			 * unplugging the device.
> +			 */
> +			if (bo_adev->no_hw_access) {
> +				drm_dev_exit(idx);
> +				break;
> +			}
> +
> +			/*
> +			 * Without CONFIG_PM this always returns -EINVAL. With
> +			 * it, -EINVAL means system suspend has disabled runtime
> +			 * PM.
> +			 */
> +			pm =3D pm_runtime_get_if_active(bo_adev->dev);
> +			if (!pm || (pm < 0 && IS_ENABLED(CONFIG_PM))) {
> +				drm_dev_exit(idx);
> +				break;
> +			}
> +
> +			/*
> +			 * The PM reference doesn't cover system suspend, which
> +			 * disables runtime PM only after the IPs are suspended.
> +			 * amdgpu_coredump_suspend() waits for the reads
> +			 * instead.
> +			 */
> +			mutex_lock(&bo_adev->coredump_vram_lock);
>  			off =3D 0;
>  			amdgpu_res_first(abo->tbo.resource, offset, size,
>  					 &cursor);
> @@ -355,15 +387,23 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  				 */
>  				u64 len =3D min_t(u64, cursor.size, SZ_4K);
> =20
> +				if (READ_ONCE(bo_adev->in_suspend)) {
> +					aborted =3D true;
> +					break;
> +				}
> +
>  				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
>  							     &ib_content[off], len);
>  				off +=3D len / 4;
>  				amdgpu_res_next(&cursor, len);
>  				cond_resched();
>  			}

[Severity: Medium]
Can bo_adev->no_hw_access become true after the single check above, letting
amdgpu_devcoredump_read_vram() read from an absent or PCIe-frozen device?

bo_adev->no_hw_access is checked once before taking the runtime PM reference
and coredump_vram_lock, and is never rechecked inside the 4 KiB read loop:

CPU0 (kworker)                        CPU1 (suspend/resume)
amdgpu_devcoredump_print_ibs()
  if (bo_adev->no_hw_access) /*false*/
  <preempted>
                                      amdgpu_device_suspend()
                                      ...
                                      amdgpu_pmops_resume()
                                        if (!pci_device_is_present(...))
                                          adev->no_hw_access =3D true
                                        amdgpu_device_resume()
                                          adev->in_suspend =3D false
  pm_runtime_get_if_active(...)
  mutex_lock(&bo_adev->coredump_vram_lock)
  amdgpu_devcoredump_read_vram(...)   <-- reads absent device VRAM

Mid-loop transitions have the same gap: amdgpu_pci_error_detected() sets
no_hw_access =3D true on a PCIe DPC/AER frozen channel without setting
in_suspend or taking coredump_vram_lock.

Because amdgpu_device_aper_access() does not check no_hw_access, issuing
HDP invalidations and BAR0 memcpy_fromio() reads against an absent or
frozen device can fill the coredump with 0xffffffff garbage, trigger PCIe
completer aborts, or cause platform-dependent machine checks.

The plain unlocked read of bo_adev->no_hw_access also races with concurrent
plain writes under KCSAN.  Checking READ_ONCE(bo_adev->no_hw_access) inside
the per-chunk loop (or in amdgpu_device_aper_access()) would close both
windows.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index ba41776184dde..1a004d50cede4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4671,6 +4671,7 @@ int amdgpu_device_suspend(struct drm_device *dev, b=
ool notify_clients)
>  	amdgpu_vm_flush_entities(adev);
> =20
>  	adev->in_suspend =3D true;
> +	amdgpu_coredump_suspend(adev);
> =20
>  	if (amdgpu_sriov_vf(adev)) {
>  		if (!adev->in_runpm)

[Severity: Low]
Should writes to adev->in_suspend use WRITE_ONCE() and release-acquire
ordering now that amdgpu_devcoredump_print_ibs() reads it concurrently with
READ_ONCE()?

amdgpu_device_suspend() sets adev->in_suspend =3D true with a plain store
before acquiring coredump_vram_lock in amdgpu_coredump_suspend(), while the
worker polls READ_ONCE(bo_adev->in_suspend) under that lock.  That
concurrent plain store against READ_ONCE() is a KCSAN data race.

The clearing paths in amdgpu_device_resume() (after device_resume_early()
re-enables runtime PM) and in amdgpu_device_suspend() error unwind also use
plain stores without coredump_vram_lock.

Without smp_store_release() paired with smp_load_acquire() (or taking
coredump_vram_lock), prior resume or unwind writes are not ordered before
the worker observes in_suspend as false on weakly ordered architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-amdgpu-dev=
coredump-fixes-v7-0-e74b556769ce@gmail.com?part=3D4
