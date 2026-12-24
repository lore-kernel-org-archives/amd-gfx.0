Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B158D606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 24 Dec 2026 02:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6v3REix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 390DF10E111;
	Thu, 24 Dec 2026 02:34:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A46810E111;
 Thu, 24 Dec 2026 02:34:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 156B4418D9;
 Thu, 24 Dec 2026 02:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7081F000D9;
 Thu, 24 Dec 2026 02:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798079692;
 bh=83CQMpgmxZ/SKArYatRXy5PJwKqgafsugNZQ0ObB8F8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=k6v3REix2yEFXpNgbzjj8SXiYNlhOtq/GhDks1mRmAdW5/p6/wr5E48i2l0itSRLO
 bEBP7q7qlOxWRqpu/kHT5fwkxGVd+zs3sQGg3x4AwCHlOdWUZHsGyoAm2J1k1IGoIO
 8OzS6o1IZrNZZE6DzX9kZUMr9xxKhbcVU1wIimPJWw+stpUxulMeu/Bl/r75Zj90St
 3t3RKwQDBY9ELmSFKzKLmJIzF2+yadk3EP6oY21VHPpWGNFiPeiG0LVErHYy+bH5b/
 lIpF0ztst2y9rHXEYhSrDUEBckKy9tqQXr43aYVBpTSfhRFJxBgHKICR2Xf7E/V0hS
 WlKHHij6qUF+A==
Message-ID: <sashiko-outbox-286768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Respect P2P when pinning buffers for vmap
To: oushixiong1025@163.com
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224021936.111869-1-oushixiong1025@163.com>
References: <20261224021936.111869-1-oushixiong1025@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 02:34:51 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: amdgpu_dma_buf_vmap() fails with -EINVAL on
  VRAM-pinned BOs
- [High] drm/amdgpu: unmasked allowed_domains in amdgpu_dma_buf_vmap()
- [Medium] drm/amdgpu: per-frame VRAM/GTT migration thrashing in
  shadow-plane vmap
- [Low] drm/amdgpu: commit log and comment contradict amdgpu_bo_pin()
  and dma-buf
--

commit cac31e3b01ca64ac1e35abffd1891e140887e871
Author: Shixiong Ou <oushixiong@kylinos.cn>

drm/amdgpu: Respect P2P when pinning buffers for vmap

This commit changes amdgpu_dma_buf_vmap() to initialize the pin domain
from bo->allowed_domains and clear AMDGPU_GEM_DOMAIN_VRAM whenever any
dma-buf attachment does not support peer-to-peer access, falling back to
AMDGPU_GEM_DOMAIN_GTT if no domain remains.

> amdgpu_dma_buf_vmap() pins the exported buffer with
> AMDGPU_GEM_DOMAIN_GTT | AMDGPU_GEM_DOMAIN_VRAM, leaving the choice to
> amdgpu_bo_pin(), which narrows the domain to bo->allowed_domains.
>
> That ignores attach->peer2peer, which amdgpu_dma_buf_pin() already
> honours: a buffer exported to an importer that cannot do P2P ends up
> in VRAM. Such an importer only ever reads the buffer through the CPU,
[ ... ]
> Select the domain the same way amdgpu_dma_buf_pin() does instead.
> Attachments that support P2P keep VRAM, everything else falls back to
> system memory.

[Severity: Low]
Are the descriptions of amdgpu_bo_pin(), amdgpu_dma_buf_pin(), and non-P2P
attachments accurate here?

amdgpu_bo_pin() narrows the requested domain against bo->preferred_domains,
not bo->allowed_domains.

amdgpu_dma_buf_vmap() also differs from amdgpu_dma_buf_pin(): it does not
set AMDGPU_GEM_CREATE_CPU_ACCESS_REQUIRED when VRAM remains in domains, it
falls back to AMDGPU_GEM_DOMAIN_GTT instead of failing with -EINVAL when
domains becomes zero, and it keeps VRAM when dma_buf->attachments is empty.

Finally, both the commit message and the new comment in
amdgpu_dma_buf_vmap() say a non-P2P attachment only ever reads through the
CPU, whereas non-P2P attachments also include DMA importers that access
GTT-resident buffers via map_dma_buf().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c b/drivers/gpu/dr=
m/amd/amdgpu/amdgpu_dma_buf.c
> index 7b85152d6872c..601ad456df485 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
> @@ -362,14 +362,26 @@ static int amdgpu_dma_buf_vmap(struct dma_buf *dma_=
buf, struct iosys_map *map)
>  {
>  	struct drm_gem_object *obj =3D dma_buf->priv;
>  	struct amdgpu_bo *bo =3D gem_to_amdgpu_bo(obj);
> +	struct dma_buf_attachment *attach;
> +	u32 domains =3D bo->allowed_domains;

[Severity: High]
Can using unmasked bo->allowed_domains here pin and expose non-GTT/VRAM
domains that commit 08fb45446ebf ("drm/amdgpu: Pin buffers while vmap'ing
exported dma-buf objects") previously excluded?

Userspace can export BOs with AMDGPU_GEM_DOMAIN_DOORBELL, CPU, GDS, GWS,
or OA, or switch an exported BO to CPU via AMDGPU_GEM_OP_SET_PLACEMENT.
For a doorbell BO, ttm_bo_vmap() -> amdgpu_ttm_io_mem_reserve() ioremaps
uncached BAR2 doorbell MMIO registers for an importer expecting data.

An AMDGPU_GEM_DOMAIN_CPU BO (or VRAM | CPU after stripping VRAM) stays
pinned in TTM_PL_SYSTEM, bypassing GTT quota and adev->gart_pin_size
accounting and causing later amdgpu_dma_buf_map() calls to return -EINVAL.

Exported GDS/GWS/OA BOs (or pinned BOs switched to CPU via
AMDGPU_GEM_OP_SET_PLACEMENT) fail with -EINVAL and trigger
WARN_ON_ONCE(ret) in dma_buf_vmap().

Masking domains to AMDGPU_GEM_DOMAIN_GTT | AMDGPU_GEM_DOMAIN_VRAM before
filtering for P2P would preserve the previous domain restriction.

[ ... ]

> +	list_for_each_entry(attach, &dma_buf->attachments, node)
> +		if (!attach->peer2peer)
> +			domains &=3D ~AMDGPU_GEM_DOMAIN_VRAM;
> +
> +	if (!domains)
> +		domains =3D AMDGPU_GEM_DOMAIN_GTT;
> +
> +	ret =3D amdgpu_bo_pin(bo, domains);

[Severity: High]
Does stripping AMDGPU_GEM_DOMAIN_VRAM regress dma_buf_vmap() on buffers
that are already pinned in VRAM?

On discrete GPUs, active scanout framebuffers are pinned in VRAM by
dm_plane_helper_prepare_fb().  When a non-P2P importer such as ast or udl
attaches and calls dma_buf_vmap(), amdgpu_dma_buf_vmap() now passes only
AMDGPU_GEM_DOMAIN_GTT to amdgpu_bo_pin().

In amdgpu_bo_pin(), the bo->tbo.pin_count fast path rejects any request
whose domain mask does not include the current TTM_PL_VRAM placement and
returns -EINVAL:

drivers/gpu/drm/amd/amdgpu/amdgpu_object.c:amdgpu_bo_pin() {
	...
	if (bo->tbo.pin_count) {
		uint32_t mem_type =3D bo->tbo.resource->mem_type;
		uint32_t mem_flags =3D bo->tbo.resource->placement;

		if (!(domain & amdgpu_mem_type_to_domain(mem_type)))
			return -EINVAL;
	...
}

That breaks PRIME mirroring and vmap of active scanout buffers, and
triggers WARN_ON_ONCE(ret) in dma_buf_vmap().

[Severity: Medium]
Does forcing GTT on every vmap cause per-frame VRAM/GTT migration
thrashing for multi-buffered shadow-plane displays on discrete GPUs?

Drivers using DRM_GEM_SHMEM_DRIVER_OPS (such as ast or udl) call
dma_buf_vmap() on the new fb in drm_atomic_helper_prepare_planes() and
dma_buf_vunmap() -> amdgpu_bo_unpin() on the old fb in
drm_atomic_helper_commit_planes(), dropping pin_count to 0 every flip.

On the next GPU render, amdgpu_cs_bo_validate() uses bo->allowed_domains,
but amdgpu_bo_placement_from_domain() marks TTM_PL_TT with
TTM_PL_FLAG_FALLBACK on dGPUs when preferred_domains includes VRAM.
ttm_resource_compatible() skips it, migrating the fb back to VRAM via SDMA.

Each page flip then incurs two full-framebuffer PCIe/SDMA migrations
(VRAM to GTT on vmap and GTT back to VRAM on the next CS) plus move-fence
stalls, rather than keeping the buffer in GTT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224021936.1118=
69-1-oushixiong1025@163.com?part=3D1
