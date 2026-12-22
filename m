Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B847D606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmGWab4o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53AAE10F039;
	Tue, 22 Dec 2026 20:37:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC1A910F039;
 Tue, 22 Dec 2026 20:37:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 07083601C0;
 Tue, 22 Dec 2026 20:37:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927B51F000D9;
 Tue, 22 Dec 2026 20:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971829;
 bh=zunqfVwUZqX7Gb1jC7wYbez4gcUJF75ffdmcjRaSGdo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nmGWab4oZGYu9hAEanbQiF6HvmzQ+jmE2ce1hXsut+WT8Xk8QDQzXHnUh8wlb7+aF
 4tDVH/kI3Qw+sy5QSeDIQf27/cXw/xa0Iew+44rq9/sv/VN3gxm1oZf5c9OCCNoMF+
 YfP7dyGPZA7HOID60/uyfuZcV+/BrqRSSKMBkR6cTnuYFWW8I0s4lSAYa/LM8jL6IO
 EBokz7SXAR8jeAIQu/vJYTGnwgTcz4/MszXBQO0VdflmGafjT1eLMGcHGQr2zoFUh2
 9KQlfWa94+SU4f9LeLfQtEYqcB0Eg2tKXyHikotGC0pXkPjTOSIo3RLOkXM6VccSbg
 PMKu5rxvK7Nyg==
Message-ID: <sashiko-outbox-284945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] drm/radeon: optionally clear new VRAM buffers
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-radeon-vramclear-v1-2-542c2476ef3a@gmail.com>
References: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
 <20261222-b4-radeon-vramclear-v1-2-542c2476ef3a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:37:09 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/radeon: radeon_clear_new_vram() fails >1022 MiB VRAM
  allocs
- [Medium] drm/radeon: radeon_clear_new_vram() races with GPU reset on
  DMA ring
- [Medium] drm/radeon: CRTC scanout and cursor skip
  DMA_RESV_USAGE_KERNEL clear fence
- [Medium] drm/radeon: missing HDP cache flushes around RV7xx DMA VRAM
  clear
--

commit 3e82865a80abb48b7cb32f59684f2612a25c6e4c
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: optionally clear new VRAM buffers

This commit adds a vramclear module parameter that uses the ASIC's DMA
fill callback to asynchronously zero newly allocated user VRAM buffers
and attaches the resulting fence as a kernel fence on the BO's
reservation object.

> diff --git a/drivers/gpu/drm/radeon/radeon_ttm.c b/drivers/gpu/drm/radeon=
/radeon_ttm.c
> index e7ab8162ac694..c41e2caf21190 100644
> --- a/drivers/gpu/drm/radeon/radeon_ttm.c
> +++ b/drivers/gpu/drm/radeon/radeon_ttm.c
> @@ -185,6 +185,34 @@ static int radeon_move_blit(struct ttm_buffer_object=
 *bo,
>  	return r;
>  }
> =20
> +/*
> + * A buffer that gets VRAM without a move from elsewhere would otherwise=
 show
> + * whatever an earlier user left there. With radeon.vramclear=3D1, zero =
it
> + * if the DMA ring is running.
> + */
> +static int radeon_clear_new_vram(struct radeon_device *rdev,
> +				 struct ttm_buffer_object *bo,
> +				 struct ttm_resource *new_mem)
> +{
> +	struct radeon_fence *fence;
> +	u64 addr;
> +
> +	if (!radeon_vram_clear || bo->type !=3D ttm_bo_type_device ||
> +	    !rdev->asic->copy.fill ||
> +	    !rdev->ring[radeon_copy_dma_ring_index(rdev)].ready)
> +		return 0;

[Severity: Medium]
Can radeon_clear_new_vram() race with radeon_gpu_reset() on the DMA ring?

radeon_mode_dumb_create() allocates a user VRAM buffer without holding
rdev->exclusive_lock, and rv770_fill_dma() does not re-check ring->ready
after acquiring rdev->ring_lock:

CPU0                              CPU1
radeon_mode_dumb_create()         radeon_gpu_reset()
  ...                               down_write(&rdev->exclusive_lock)
  radeon_clear_new_vram()           r600_dma_stop()
    sees ring->ready =3D=3D true          ring->ready =3D false
                                    radeon_ring_backup()
                                    radeon_asic_reset()
    rv770_fill_dma()
      radeon_ring_lock()
      writes packets & DMA_RB_WPTR  <-- MMIO during reset, fill dropped

Because the fill packets are written after radeon_ring_backup(), they are
wiped when r600_dma_resume() resets ring->wptr and DMA_RB_WPTR to 0,
leaving VRAM uncleared or stalling waiters on the attached fence.

> +
> +	addr =3D rdev->mc.vram_start + ((u64)new_mem->start << PAGE_SHIFT);
> +	fence =3D rdev->asic->copy.fill(rdev, addr,
> +				      new_mem->size / RADEON_GPU_PAGE_SIZE, 0);
> +	if (IS_ERR(fence))
> +		return PTR_ERR(fence);

[Severity: Medium]
Can copy.fill() fail with -ENOMEM or -ENOENT for VRAM allocations larger
than ~1022 MiB?

On RV7xx, rv770_init() creates a 64 KiB DMA ring (16384 dwords, 16-dword
aligned), and rv770_fill_dma() requests all num_loops * 4 + 8 dwords in a
single radeon_ring_lock() call.  Buffers over ~1022.48 MiB exceed the
ring's usable space in radeon_ring_alloc() (returning -ENOENT when the
aligned count rounds to 16384, or -ENOMEM above 16384).

Because radeon_bo_move() propagates that error directly out of
ttm_bo_validate() and radeon_gem_object_create()'s retry still tries VRAM
first, the allocation fails instead of falling back to GTT.  Chunking
large fills across multiple ring submissions and keeping only the final
fence would avoid the ring size limit.

> +
> +	dma_resv_add_fence(bo->base.resv, &fence->base, DMA_RESV_USAGE_KERNEL);

[Severity: Medium]
Do display scanout paths wait on this DMA_RESV_USAGE_KERNEL fence before
programming the hardware?

Neither avivo_crtc_do_set_base() nor radeon_crtc_cursor_set2() waits on
the BO's reservation fences after pinning into VRAM, unlike
radeon_crtc_page_flip_target().  A newly allocated VRAM framebuffer or
cursor set immediately via DRM_IOCTL_MODE_SETCRTC or
DRM_IOCTL_MODE_CURSOR2 can transiently scan out stale VRAM while the
asynchronous DMA clear is still in flight.

[Severity: Medium]
Are HDP cache flushes missing before and after the DMA clear on RV7xx?

rv770_fill_dma() commits with hdp_flush=3Dfalse, so buffered CPU writes left
in HDP by a prior owner that freed its BO without submitting an IB can
drain after the DMA fill and overwrite the zeroes.

On the read side, r600_dma_fence_ring_emit() does not flush HDP and
radeon_gem_fault() maps VRAM after waiting on the kernel fence without
calling rdev->asic->mmio_hdp_flush(rdev), so a CPU mmap read can still hit
stale HDP cache lines from an earlier user.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-radeon-=
vramclear-v1-0-542c2476ef3a@gmail.com?part=3D2
