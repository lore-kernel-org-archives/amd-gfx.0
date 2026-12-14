Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C062C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsHwjpCu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51FB710F8E8;
	Mon, 14 Dec 2026 17:28:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F35CC10F8FA;
 Mon, 14 Dec 2026 17:28:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 766336053D;
 Mon, 14 Dec 2026 17:28:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5021F00936;
 Mon, 14 Dec 2026 17:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269327;
 bh=0ynDwYEWYvMD16YH/hF9OuUC0FvtGmCBy3hee1Y1wY4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FsHwjpCuGeMgizJYzS9w7fhstq1/yzgd0bB0Gh/SSmjcmyjOg8AU35Z4fgbDrPVij
 W5KdFcHJoFVM5pqmZjAzVYxILe4xTAgG3gakULuDdTfOjZfhGellRWoiyEnMk7AI1v
 NfjeFP02jX7GEn5szcnghvFZlNduNCuEeZgukipNnYYJoFubs07AM14bZa6g+dCXgD
 ixNVz8NkB4gw+cAmkqdKv6kU6xaQRL+oec75b89aoMV/fUXVNMPUTthnsnAhNLLdhs
 cxoSEvpTjYw5FxXmDhz8k4ol9+KnufEh3csO1jjam1kOFdjk6lN1orXG2Avkih4dIr
 Zf0hL4QIB4Lhw==
Message-ID: <sashiko-outbox-269150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:28:46 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: missing Signed-off-by trailer in commit message
- [Medium] drm/amdgpu: AB-BC-CA deadlock on PCI remove via coredump_work
  and PCI reset
- [Medium] drm/amdgpu: reset_domain->sem held across VRAM loop in
  coredump IB dump
- [Low] drm/amdgpu: wrong device vram_lost_counter check for XGMI peer
  BOs
--

commit eb34bc39c4a713c87e0b696388ea5f023e0ffa30
Author: Matt Turner <mattst88@gmail.com>

> drm/amdgpu: don't read VRAM for the devcoredump during a reset
>
> amdgpu_coredump() queues the coredump worker right before
> amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
> reads the IBs from VRAM while the GPU is being reset. Through the CPU
> visible aperture that reads the BAR, and writes the HDP invalidate
> register, in the middle of the reset, and through MM_INDEX/MM_DATA it
> programs registers of a GPU that is being reset. Both trip the lockdep
> assertion in amdgpu_device_skip_hw_access(), and a reset that loses
> VRAM leaves nothing worth dumping anyway.
>
> Wait for the reset to finish before reading. This has to happen before
> the reservations of the VM and the IB BOs are taken, since the reset
> can need those, so take and drop the reset domain lock first, and then
> only trylock it around the VRAM read, skipping the read if another
> reset has started since. Skip it as well if a reset lost VRAM since the
> hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.
>
> Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")

[Severity: High]
This commit is missing a Signed-off-by trailer.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index ae8cc076b635e..02e1b6e2ea6f6 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> @@ -254,6 +254,15 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  		return;
>  	}
> =20
> +	/*
> +	 * amdgpu_coredump() queues this worker right before the recovery from
> +	 * the hang starts, so wait for the reset to finish before reading the
> +	 * GPU. Do it before locking anything, since the reset can need the
> +	 * reservation locks taken below.
> +	 */
> +	down_read(&adev->reset_domain->sem);
> +	up_read(&adev->reset_domain->sem);

[Severity: Medium]
Can this unconditional down_read() deadlock PCI device removal against a
concurrent PCI GPU reset?

amdgpu_pci_remove() runs under device_lock(&pdev->dev) and flushes
adev->coredump_work in amdgpu_coredump_fini().  Its drm_dev_unplug() call
does not wait for reset paths such as amdgpu_amdkfd_reset_work(), which do
not hold drm_dev_enter().  If that reset runs with AMD_RESET_METHOD_PCI,
amdgpu_device_pci_reset() calls pci_reset_function() -> pci_dev_lock()
while holding adev->reset_domain->sem for write:

CPU0                     CPU1                     CPU2
----                     ----                     ----
device_lock(&pdev->dev)
                                                  down_write(&sem)
                         down_read(&sem)
flush_work(coredump_work)
                                                  device_lock(&pdev->dev)

 *** DEADLOCK ***

CPU0: amdgpu_pci_remove() -> amdgpu_coredump_fini()
CPU1: coredump_work -> amdgpu_devcoredump_print_ibs()
CPU2: amdgpu_amdkfd_reset_work() -> amdgpu_device_gpu_recover() ->
      amdgpu_device_pci_reset() -> pci_reset_function()

where sem is adev->reset_domain->sem.  This hangs device unbind, the
coredump worker, and the GPU reset thread permanently.

[ ... ]

> @@ -323,9 +332,29 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  			struct amdgpu_res_cursor cursor;
>  			int idx;
> =20
> +			/*
> +			 * Don't wait for a reset that started since, as it can
> +			 * need the reservations held here.
> +			 */
> +			if (!down_read_trylock(&bo_adev->reset_domain->sem))
> +				break;
> +
> +			/*
> +			 * The IB is gone if a reset lost VRAM since the hang.
> +			 * The devices of an XGMI hive are reset together, so
> +			 * this covers the VRAM of a peer as well.
> +			 */
> +			if (atomic_read(&adev->vram_lost_counter) !=3D
> +			    coredump->vram_lost_counter) {
> +				up_read(&bo_adev->reset_domain->sem);
> +				break;
> +			}

[Severity: Low]
Does checking adev->vram_lost_counter catch VRAM loss on an XGMI peer BO
where bo_adev !=3D adev?

amdgpu_device_reinit_after_reset() checks amdgpu_device_check_vram_lost()
and calls amdgpu_inc_vram_lost() per device in the hive.  Under a Mode2
reset, VRAM loss depends on each device's own reset_magic buffer, so
bo_adev can lose VRAM while adev does not, leaving adev->vram_lost_counter
unchanged and dumping clobbered VRAM from bo_adev.

>  			/* The aperture path doesn't check for unplug itself. */
> -			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
> +			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx)) {
> +				up_read(&bo_adev->reset_domain->sem);
>  				break;
> +			}
> =20
>  			off =3D 0;
>  			amdgpu_res_first(abo->tbo.resource, offset, size,
> @@ -346,6 +375,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  				cond_resched();
>  			}
>  			drm_dev_exit(idx);
> +			up_read(&bo_adev->reset_domain->sem);

[Severity: Medium]
Can holding bo_adev->reset_domain->sem across the entire while
(cursor.remaining) loop and its cond_resched() calls stall a GPU reset?

amdgpu_job_timedout() queues coredump_work before
amdgpu_device_gpu_recover() takes the write lock, so the worker can enter
this loop first.  For a large IB (up to 4 MiB on GFX/SDMA or 32 MiB on MM)
in CPU-invisible VRAM, amdgpu_device_mm_access() reads each dword via
uncached MMIO, which can hold reset_domain->sem and delay recovery for
hundreds of milliseconds to seconds.

Releasing and re-acquiring down_read_trylock(&bo_adev->reset_domain->sem)
(with the vram_lost_counter and drm_dev_enter() checks) per SZ_4K chunk
would let a waiting reset preempt the dump.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-dev=
coredump-fixes-v4-0-e9f6e2f55a06@gmail.com?part=3D2
