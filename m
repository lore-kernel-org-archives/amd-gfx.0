Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A9F606A327
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 16:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdvwNBAp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64FC8112C6D;
	Thu, 10 Dec 2026 16:37:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCD67112C5F;
 Thu, 10 Dec 2026 16:36:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 11783601FF;
 Thu, 10 Dec 2026 16:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FD331F0092B;
 Thu, 10 Dec 2026 16:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796920598;
 bh=p/pppDW2m5AcSCdVlyHDBzoG2mvTe95kcb8e4qwQIws=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GdvwNBAp0p6anL/xivKyVulNQ9NkDyAVxpKFQYq7+RTGbEK5wBa1OcueQ01pKgny9
 lULxY33kWL5Y6qfgjLyMxJoOGHIo12I8NByb0ZT2x5kbPZgYytKLkM3xj3NyrVMhQL
 CbvF9NJEMrlJ0Nc73wCgCXwY1kV0BJtRqijMzoXFdt25jEV5Ktvb5vd+MxBgVAPLSC
 aj7/t4HOHL/WKcLliif/d5g7MLe72c/+m4O7T2ZooRnjtwMwOPx1DnoRolwTD5Hw1D
 skml053pEARpNXugdCZfeNCPac0LFnkrCjQmQF1a/kyA+v0kguGzzXMcHezj3uHYOY
 fna1IRVCtxncw==
Message-ID: <sashiko-outbox-261616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/amdgpu: fix IB content read in the devcoredump
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-amdgpu-devcoredump-fixes-v2-1-1ed5c3eed76b@gmail.com>
References: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
 <20261210-amdgpu-devcoredump-fixes-v2-1-1ed5c3eed76b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:36:36 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: non-VRAM kmap accepts GDS/GWS/OA and
  DOORBELL/MMIO_REMAP BOs
- [Medium] drm/amdgpu: amdgpu_devcoredump_print_ibs() uses wrong adev
  for peer VRAM BOs
- [Low] drm/amdgpu: missing __force on __iomem cast in
  amdgpu_devcoredump_print_ibs()
--

commit 9e1f1935ca4e7a41880b6f72b2f0d7600563dc91
Author: Matt Turner <mattst88@gmail.com>

drm/amdgpu: fix IB content read in the devcoredump

This commit updates amdgpu_devcoredump_print_ibs() to skip mappings without
a BO or resource and unaligned IBs, honor mapping->offset and mapping
bounds, read VRAM via amdgpu_device_vram_access(), and kmap only the pages
covering the IB into a local map object for non-VRAM BOs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> index 30a8b4c5591dd..693c05cb845c3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c

[ ... ]

> @@ -271,50 +281,73 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
>  	}

[ ... ]

> +		if (abo->tbo.resource->mem_type =3D=3D TTM_PL_VRAM) {
> +			struct amdgpu_res_cursor cursor;
> =20
> -			amdgpu_res_first(abo->tbo.resource, offset,
> -					 coredump->ibs[i].ib_size_dw * 4, &cursor);
> +			off =3D 0;
> +			amdgpu_res_first(abo->tbo.resource, offset, size,
> +					 &cursor);
>  			while (cursor.remaining) {
> -				amdgpu_device_mm_access(adev, cursor.start,
> -							&ib_content[off], cursor.size,
> -							false);
> +				amdgpu_device_vram_access(adev, cursor.start,
> +							  &ib_content[off],
> +							  cursor.size, false);
>  				off +=3D cursor.size / 4;
>  				amdgpu_res_next(&cursor, cursor.size);
>  			}
>  			emit_content =3D true;

[Severity: Medium]
Should amdgpu_device_vram_access() use amdgpu_ttm_adev(abo->tbo.bdev)
instead of adev?

In an XGMI hive, kfd_mem_attach() maps a peer GPU's VRAM BO directly into
vm->va without wrapping it, so abo->tbo.bdev can belong to a different
device.  Passing adev then reads from the wrong GPU's VRAM, dumping
unrelated data or issuing out-of-range MMIO reads on adev.

>  		} else {
> -			r =3D ttm_bo_kmap(&abo->tbo, 0, PFN_UP(abo->tbo.base.size),
> -					&abo->kmap);
> +			struct ttm_bo_kmap_obj map;
> +			unsigned long first =3D offset >> PAGE_SHIFT;
> +			bool is_iomem;
> +
> +			/*
> +			 * Map only the pages backing the IB, into a local map
> +			 * object so a kernel mapping held in abo->kmap is left
> +			 * untouched.
> +			 */
> +			r =3D ttm_bo_kmap(&abo->tbo, first,
> +					PFN_UP(offset + size) - first, &map);
>  			if (r)
>  				goto output_ib_content;

[Severity: Medium]
Can this else branch call ttm_bo_kmap() on GDS/GWS/OA or
DOORBELL/MMIO_REMAP BOs now that the NO_CPU_ACCESS check is gone?

Unvalidated GDS, GWS, and OA BOs start in TTM_PL_SYSTEM with their size
shifted by PAGE_SHIFT in amdgpu_bo_create(), so ttm_bo_kmap() ->
ttm_bo_populate() allocates real system RAM for that amplified size and
dumps zeroed pages.

AMDGPU_PL_DOORBELL and AMDGPU_PL_MMIO_REMAP BOs also succeed in
amdgpu_ttm_io_mem_reserve() with is_iomem =3D true, causing memcpy_fromio()
to read hardware MMIO register BARs without drm_dev_enter() or runtime PM.

Restricting this path to regular GTT/system BOs (skipping GDS/GWS/OA and
MMIO placements) would avoid both.

> =20
> -			kptr =3D amdgpu_bo_kptr(abo);
> -			kptr +=3D offset;
> -			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
> +			kptr =3D ttm_kmap_obj_virtual(&map, &is_iomem);
> +			kptr +=3D offset_in_page(offset);
> +			if (is_iomem)
> +				memcpy_fromio(ib_content,
> +					      (void __iomem *)kptr, size);

[Severity: Low]
Does this cast to (void __iomem *) without __force trigger a sparse
address-space warning, since kptr is a plain u8 *?  Using
(void __force __iomem *)kptr avoids it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-amdgpu-dev=
coredump-fixes-v2-0-1ed5c3eed76b@gmail.com?part=3D1
