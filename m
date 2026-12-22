Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5FD606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecWX3rhD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2BC110E43A;
	Tue, 22 Dec 2026 20:43:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F36A810E19E;
 Tue, 22 Dec 2026 20:43:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C11CC43BA6;
 Tue, 22 Dec 2026 20:43:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1E01F000D9;
 Tue, 22 Dec 2026 20:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797972213;
 bh=P3UMvbjET2rEXUnqUCEjrX5U6TUALxmiHS/0V+QBYgs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ecWX3rhD5lemVUBNGzE9mD2AU45a2IGnTCyGBu4q0d3QA3qDD9urHnBW0eifxaMQE
 JlhNrIOVAEfUs2g6EVl4OvZFWfynmmMbwAemtHOnzYP3hM3ivcnvqK4GV+duO2fFE8
 hEUaoJaIcNEgJW1jjNM9ES1qKuMUWcfw5B6pJwc4+1qD1OFOCtLeAnVxVwDKE8pm8L
 A/d49POhS5cvA/B84fLaIQ/7mMCPJbGBgqU5VjH3rDwJJd93+fLGOGsYYCm+FH9Ce/
 Ser24sEsu4f5GRvqK+e25q+zR8xNmArZ4WCKo4e1E7UcAgcFu15GmCrf3tshVEZcWR
 1txIcTr7avG0g==
Message-ID: <sashiko-outbox-284958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 4/5] drm/radeon: flush userspace aliases of GTT BOs
 in each command stream
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-4-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
 <20261222-b4-parisc-radeon-coherency-v1-4-116577b78bd9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:43:33 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/radeon: pre-CS-only alias flush leaves post-GPU GTT
  readbacks incoherent
- [High] drm/radeon: unprivileged DoS via unbounded alias flushing in
  radeon_cs_ioctl()
- [Medium] drm/radeon: radeon_cs_parser_relocs() flushes duplicate BO
  relocs repeatedly
- [Medium] drm/radeon: unbounded per-page alias flushes and per-BO
  i_mmap_rwsem locking
- [Medium] drm/radeon: radeon_bo_flush_user_aliases() skips cached AGP
  and UC GTT BOs
--

commit 569b13614f9bcc0ac814b2597699a514420ee82e
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: flush userspace aliases of GTT BOs in each command stream

This commit adds radeon_bo_flush_user_aliases() on PA-RISC and calls it
from radeon_cs_parser_relocs() to flush cached userspace mappings of
populated GTT BOs after command stream validation.

> diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/=
radeon_cs.c
> index 2b3a2e3377ff2..1bbd7db63e19e 100644
> --- a/drivers/gpu/drm/radeon/radeon_cs.c
> +++ b/drivers/gpu/drm/radeon/radeon_cs.c
> @@ -203,6 +203,9 @@ static int radeon_cs_parser_relocs(struct radeon_cs_p=
arser *p)
>  	if (need_mmap_lock)
>  		mmap_read_unlock(current->mm);
> =20
> +	for (i =3D 0; !r && i < p->nrelocs; i++)
> +		radeon_bo_flush_user_aliases(p->relocs[i].robj);
> +
>  	return r;
>  }

[Severity: High]
Can userspace still read stale pre-GPU data from a GTT BO if the CPU
touches or faults the page before the GPU finishes writing?

CPU                                 GPU
radeon_cs_ioctl()
  radeon_bo_flush_user_aliases()
  submit IB, return to userspace
access BO / adjacent suballocation
  TLB refill loads pre-GPU lines
                                    writes results to GTT BO
radeon_gem_wait_idle_ioctl()
read BO  <-- stale pre-GPU data

flush_mapping_user_aliases() purges the TLB and flushes the D-cache via
__flush_cache_page(), but leaves the userspace PTE present.  Even for
unfaulted pages, ttm_bo_vm_fault_idle() only waits on
DMA_RESV_USAGE_KERNEL fences, not CS fences.

Neither radeon_gem_wait_idle_ioctl() nor radeon_gem_set_domain()
invalidates userspace aliases after the GPU finishes, so the CPU reads
stale lines that GART snooping never invalidated.  If userspace dirties
another suballocation in the same cache line while the GPU is writing,
the next flush can also write back that line and clobber GPU results.

[Severity: High]
Can an unprivileged render-node user trigger a CPU soft lockup and starve
global locks by submitting a large number of duplicate GTT relocs?

DRM_IOCTL_RADEON_CS is reachable via DRM_RENDER_ALLOW, p->nrelocs has no
upper cap beyond kvmalloc_objs(), and radeon_bo_list_validate() permits
duplicate handles by ignoring -EALREADY.  This loop flushes every entry
without deduplication, cond_resched(), or fatal_signal_pending() checks
while holding rdev->exclusive_lock and all CS dma_resv locks.

Each call also holds the DRM-device-wide dev_mapping->i_mmap_rwsem across
an uninterruptible walk_page_mapping().  Repeating a single mmap()ed GTT
BO handle tens of thousands of times in one ioctl can keep a
non-preemptible PA-RISC CPU spinning for minutes, blocking GPU reset, PM
suspend, and mmap/munmap across all DRM clients.

[Severity: Medium]
Does this loop flush the same GTT BO repeatedly when userspace lists
duplicate handles in the relocs chunk?

radeon_bo_list_validate() accepts duplicate handles in p->relocs[] by
ignoring -EALREADY from drm_exec_prepare_obj().  Iterating raw
p->relocs[] re-acquires dev_mapping->i_mmap_rwsem, re-walks every VMA,
and repeats per-page TLB purges and cache flushes for each duplicate
entry, amplifying CS latency and lock hold times.

Deduplicating unique BOs (merging write intent across duplicates) before
flushing would avoid the redundant walks.

> diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/rad=
eon/radeon_object.c
> index b8975895e6bd4..ef7ed80d5cf4a 100644
> --- a/drivers/gpu/drm/radeon/radeon_object.c
> +++ b/drivers/gpu/drm/radeon/radeon_object.c

[ ... ]

> @@ -288,6 +289,34 @@ void radeon_bo_kunmap(struct radeon_bo *bo)
>  	ttm_bo_kunmap(&bo->kmap);
>  }
> =20
> +#ifdef CONFIG_PARISC
> +/**
> + * radeon_bo_flush_user_aliases - write back and invalidate userspace's
> + * cached mappings of a GTT buffer object
> + * @bo: buffer object, reserved
> + *
> + * Call this before the GPU uses @bo; see flush_mapping_user_aliases().
> + */
> +void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
> +{
> +	struct ttm_buffer_object *tbo =3D &bo->tbo;
> +	struct address_space *mapping =3D tbo->bdev->dev_mapping;
> +	struct ttm_tt *ttm =3D tbo->ttm;
> +	pgoff_t first;
> +
> +	if (!mapping || !ttm || !ttm_tt_is_populated(ttm) ||
> +	    ttm->caching !=3D ttm_cached || !tbo->resource ||
> +	    tbo->resource->mem_type !=3D TTM_PL_TT)
> +		return;

[Severity: Medium]
Does checking ttm->caching !=3D ttm_cached skip flushing GTT BOs that still
have cached userspace PTEs on PA-RISC?

ttm_prot_from_caching() has no __hppa__ or CONFIG_PARISC branch, so it
returns the cached vm_page_prot unmodified for ttm_write_combined and
ttm_uncached as well.

As a result, AGP GTT BOs (where ttm_agp_tt_create() sets
ttm_write_combined while parisc-agp maps backing RAM pages directly with
cant_use_aperture =3D true) and PCIe GTT BOs created with RADEON_GEM_GTT_UC
(which radeon_bo_create() does not mask out on PA-RISC) are still mapped
cached in userspace, yet this check skips flushing them and leaves
CPU/GPU DMA incoherent.

> +
> +	/* 0 if the BO has no mmap offset, so userspace cannot map it */
> +	first =3D drm_vma_node_start(&tbo->base.vma_node);
> +	if (!first)
> +		return;
> +	flush_mapping_user_aliases(mapping, first, ttm->num_pages, false);
> +}
> +#endif

[Severity: Medium]
Does checking !first fail to skip unmapped user GTT BOs, and can large
mapped BOs cause unbounded per-page flushes without falling back to a
whole-cache flush?

ttm_bo_init_reserved() calls drm_vma_offset_add() for every
ttm_bo_type_device and ttm_bo_type_sg BO at creation, so
drm_vma_node_start() is always non-zero for user BOs even when never
mmap()ed.  Every unmapped user GTT BO therefore still acquires
dev_mapping->i_mmap_rwsem and searches the rmap interval tree while
holding rdev->exclusive_lock and CS dma_resv locks.

In addition, unlike flush_cache_range(), neither this path nor
flush_mapping_user_aliases() falls back to a whole-cache flush once the
flushed span reaches parisc_cache_flush_threshold.  Large mapped GTT BOs
hold per-PMD ptl spinlocks while issuing per-page purge_tlb_entries()
(with IRQs disabled) and D-cache flushes, causing latency spikes and lock
contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-parisc-=
radeon-coherency-v1-0-116577b78bd9@gmail.com?part=3D4
