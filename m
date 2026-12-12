Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA34606A327
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 21:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afQNP1xC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39D5210E08D;
	Sat, 12 Dec 2026 21:17:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 807AD10E08D
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 21:17:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31AF6437B5;
 Sat, 12 Dec 2026 21:17:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F9D1F01562;
 Sat, 12 Dec 2026 21:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797110246;
 bh=7Qp26juDUDCAvHiyN4ZjdgpaqYfSQpl5nuZ70xl2CLs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=afQNP1xCXRkclVRpAdZjIahQi3rxSr+ldkWsSJJF6SvzCu5UMwgZbLxvKlqVlxp/K
 MtJY3Z7zKLl5uy4X+SgJj0faFobzvL12E6LmzOmstKB5qwx3fac8mBTKCNcIerPBbK
 kZl6ZaIMBo7KDkWmeCBq7ZelCCtHdY+dLBO9uP18XQ9egXXEPqjItpaJpgC4W6aDt3
 OvQUX9t2lHOeclP6HVwzN44lIIkAe+iXsTl7ln41/oMHeDx52UdpkNJnUHqB5ao5ZX
 L/bPsEg6Q2OptlLXYpJbNdDj162FzzESOPCP15XTh9tBQ2nm0B5KtoiAzKaxglCYc0
 zQF4oGMwzcQeA==
Message-ID: <sashiko-outbox-266025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] drm/amdkfd: reject VRAM or GTT together with
 DOORBELL or MMIO_REMAP
To: =?utf-8?b?VmFsbGVtLCBQcmFuZWV0aA==?= <Praneeth.Vallem@amd.com>,
 =?utf-8?b?YW1kLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc=?=
 <amd-gfx@lists.freedesktop.org>
In-Reply-To: <0659e3e64ecbbd94ef138cceaffbeca98232ea94.1797109217.git.praneeth.vallem@amd.com>
References: <cover.1797109217.git.praneeth.vallem@amd.com>
 <0659e3e64ecbbd94ef138cceaffbeca98232ea94.1797109217.git.praneeth.vallem@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 21:17:25 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdkfd: incomplete memory-type flag validation on KFD BO
  allocation
- [Low] drm/amdkfd: commit message misstates peer-GPU PREEMPTIBLE flag
  behavior
--

commit 68d7c4e8fca842fd49429136f73cf8005ef184fd
Author: Vallem, Praneeth <Praneeth.Vallem@amd.com>

drm/amdkfd: reject VRAM or GTT together with DOORBELL or MMIO_REMAP

This commit rejects KFD BO allocations that combine VRAM or GTT with
DOORBELL or MMIO_REMAP in amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu().

> doorbell or MMIO BO afterwards. With GTT | MMIO_REMAP, for example, a
> mapping on a peer GPU that cannot reuse the DMA mapping takes the dma-buf
> path of kfd_mem_attach(), and kfd_mem_attach_dmabuf() sets
> AMDGPU_GEM_CREATE_PREEMPTIBLE on the pinned BO.

[Severity: Low]
Is this peer-GPU example accurate?  In kfd_mem_attach_dmabuf(),
amdgpu_gem_prime_import() only returns the original pinned mem->bo on
same-device import (obj->dev =3D=3D dev).

For a peer GPU, amdgpu_dma_buf_create_obj() creates a separate unpinned BO,
so AMDGPU_GEM_CREATE_PREEMPTIBLE is set on that peer BO rather than the
pinned BO.  The case that hits the pinned BO itself is VRAM | MMIO_REMAP
mapped on the local GPU when !adev->apu_prefer_gtt.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> index ebbe44051097f..9279808494f5f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
> @@ -1753,6 +1753,16 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
>  	u64 alloc_flags;
>  	int ret;
> =20
> +	/* DOORBELL and MMIO_REMAP BOs are SG BOs in GTT that are created
> +	 * below; with a domain flag they would be created as ordinary BOs
> +	 * that are still treated as doorbell or MMIO BOs.
> +	 */
> +	if ((flags & (KFD_IOC_ALLOC_MEM_FLAGS_DOORBELL |
> +		      KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP)) &&
> +	    (flags & (KFD_IOC_ALLOC_MEM_FLAGS_VRAM |
> +		      KFD_IOC_ALLOC_MEM_FLAGS_GTT)))
> +		return -EINVAL;
> +
>  	/*
>  	 * Check on which domain to allocate BO
>  	 */

[Severity: Medium]
Should this check require exactly one memory-type flag instead of rejecting
only these pairs?  Combined with the USERPTR check below, this still accepts
VRAM | GTT, DOORBELL | MMIO_REMAP, VRAM | USERPTR, and GTT | USERPTR.

With VRAM | GTT, allocation checks VRAM first and allocates a VRAM BO, while
amdgpu_amdkfd_reserve_mem_limit() checks GTT first and leaves vram_needed at
0, bypassing VRAM limit checks and vram_used accounting (and underflowing
pdd->vram_usage after CRIU restore and free).

With DOORBELL | MMIO_REMAP, kfd_ioctl_alloc_memory_of_gpu() allocates a
doorbell SG BO without MMIO_REMAP validation, then overwrites mmap_offset
with KFD_MMAP_TYPE_MMIO.  With VRAM | USERPTR or GTT | USERPTR, the BO keeps
KFD_IOC_ALLOC_MEM_FLAGS_USERPTR, breaking criu_checkpoint_bos().

Checking hweight32(flags & type_mask) !=3D 1 up front would replace both
pairwise checks and the trailing else branch while closing all invalid
combinations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797109217.gi=
t.praneeth.vallem@amd.com?part=3D6
