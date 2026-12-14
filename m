Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9691160A2623
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJ2BmoyJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 345BB10F6D6;
	Mon, 14 Dec 2026 14:38:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EB4310F6C9;
 Mon, 14 Dec 2026 14:38:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B82E5406FD;
 Mon, 14 Dec 2026 14:38:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E231F00936;
 Mon, 14 Dec 2026 14:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259118;
 bh=EyvyGYHbDhQ6UYjjjdqdwIfVshc3SMeYlwEsZ/KV+dA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fJ2BmoyJ2ZLfbLa6BqSh7vVlvMYHGSn2aGXsjk3duu2sm7xV/t0Y33po9cix9PuOG
 XIuXODSpBin7cpaHhK4/iKDUTeGTaB7B7RP835yGFSbdxcDPqajqxLl/1kxLMJ9P0b
 S+dhniHghlcEkGEEgyw+nUYAccMMq9l6+pGH5Wp33I/roQO+fW7ESywt0dEowLTvuH
 zZmYavRwsVBqi7q9iKcVeg9V8IBNAodHtu4fbQSTeqnSeZfoZ1xZlDGw7McYrrHscA
 VgKRb1E8mrfrjIc6dbHUQIm7squA1iVAhFHXPC/rKz7QguycYjILRgYCgJgwGL0dCA
 otMXTyZn79Jmg==
Message-ID: <sashiko-outbox-268727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/amdgpu: fix IB content read in the devcoredump
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v3-1-27bdb51dc5af@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v3-1-27bdb51dc5af@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:38:38 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdgpu: unsynchronized VRAM/MMIO access in
  amdgpu_devcoredump_print_ibs()
- [Medium] drm/amdgpu: unchunked VRAM MMIO read holds mmio_idx_lock with
  IRQs off
- [Low] drm/amdgpu: inconsistent big-endian IB dump in
  amdgpu_devcoredump_print_ibs()
--

commit ea136c4cc25260bc33662391cd274e0c2588cb20
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: fix IB content read in the devcoredump

This commit hardens IB content dumping in amdgpu_devcoredump_print_ibs()
by validating mappings, BOs, offsets, and alignment, switching VRAM reads
to amdgpu_device_vram_access() on the BO's owning device, and limiting
ttm_bo_kmap() to the pages covering the IB for GTT and populated system
memory.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 30a8b4c5591dd..a196e83bc1e4c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -271,51 +282,92 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,

[ ... ]

> +		switch (abo->tbo.resource->mem_type) {
> +		case TTM_PL_VRAM: {
> +			/*
> +			 * The BO can be in the VRAM of another device in the
> +			 * XGMI hive, which KFD maps into this VM directly.
> +			 */
> +			struct amdgpu_device *bo_adev =3D
> +				amdgpu_ttm_adev(abo->tbo.bdev);
> +			struct amdgpu_res_cursor cursor;
>
> -			amdgpu_res_first(abo->tbo.resource, offset,
> -					 coredump->ibs[i].ib_size_dw * 4, &cursor);
> +			off =3D 0;
> +			amdgpu_res_first(abo->tbo.resource, offset, size,
> +					 &cursor);
>  			while (cursor.remaining) {
> -				amdgpu_device_mm_access(adev, cursor.start,
> -							&ib_content[off], cursor.size,
> -							false);
> +				amdgpu_device_vram_access(bo_adev, cursor.start,
> +							  &ib_content[off],
> +							  cursor.size, false);
>  				off +=3D cursor.size / 4;
>  				amdgpu_res_next(&cursor, cursor.size);
>  			}

[Severity: High]
Can amdgpu_device_vram_access(bo_adev, ...) race with GPU reset, device
teardown, or runtime suspend here?

amdgpu_devcoredump_print_ibs() runs from asynchronous coredump_work
without holding reset_domain->sem, drm_dev_enter(adev_to_drm(bo_adev)),
or a runtime PM reference.  On routine GPU recovery, amdgpu_job_timedout()
queues coredump_work right before amdgpu_device_gpu_recover() takes the
write lock:

CPU0 (reset)                    CPU1 (coredump_work)
amdgpu_job_timedout()
  queue_work(coredump_work)
amdgpu_device_gpu_recover()
  down_write(&reset_domain->sem)
                                amdgpu_devcoredump_print_ibs()
                                  amdgpu_device_vram_access(bo_adev, ...)
                                    amdgpu_device_aper_access()
                                      amdgpu_device_invalidate_hdp()
                                        amdgpu_device_skip_hw_access()
                                          <-- lockdep_assert_held() fails
                                      memcpy_fromio()
                                        <-- BAR0 read mid-reset

Because amdgpu_device_aper_access() has neither a drm_dev_enter() guard
nor an amdgpu_device_skip_hw_access() check, it trips
lockdep_assert_held(&adev->reset_domain->sem) in the HDP invalidation path
and then reads BAR0 mid-reset, risking PCIe completion timeouts.

Without drm_dev_enter() on bo_adev, racing with amdgpu_device_halt() or
surprise hot-unplug of a peer XGMI device also allows
amdgpu_device_unmap_mmio() to unmap bo_adev->rmmio and
bo_adev->mman.aper_base_kaddr concurrently, causing a kernel page fault.

Without a runtime PM reference on bo_adev, amdgpu_pmops_runtime_suspend()
can likewise put the device into D3cold/BOCO/BACO while VRAM is being
read.

[Severity: Medium]
Can passing the unchunked cursor.size to amdgpu_device_vram_access() hold
bo_adev->mmio_idx_lock with IRQs disabled for seconds?

For CPU-invisible VRAM (and all VRAM on !CONFIG_64BIT, where
amdgpu_device_aper_access() returns 0), amdgpu_device_vram_access() falls
back to amdgpu_device_mm_access(), which holds
spin_lock_irqsave(&bo_adev->mmio_idx_lock) across the entire dword loop.
Userspace can submit a hanging IB up to 4 MB on GFX/SDMA rings (or 32 MB
on MM rings) in a single buddy block, risking hard lockups, RCU stalls,
and long spinlock contention on bo_adev->mmio_idx_lock.

Chunking the reads as amdgpu_ttm_vram_read() does (512 bytes per call)
would bound the IRQ-off hold time.

[Severity: Low]
Does amdgpu_device_vram_access() produce inconsistent byte order in
ib_content[] on big-endian hosts?

amdgpu_device_aper_access() copies raw little-endian bytes via
memcpy_fromio(), whereas amdgpu_device_mm_access() reads dwords via
RREG32_NO_KIQ() (readl()), which converts little-endian to host order.
Because ib_content[j] is printed directly as host u32, visible-VRAM IBs
are byte-swapped and an IB straddling visible_vram_size mixes both byte
orders in the same dump.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-amdgpu-dev=
coredump-fixes-v3-0-27bdb51dc5af@gmail.com?part=3D1
