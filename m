Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B07B606A338
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz1md6m+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7EB410FC99;
	Tue, 22 Dec 2026 20:35:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3695310FC94;
 Tue, 22 Dec 2026 20:35:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B0019621F7;
 Tue, 22 Dec 2026 20:35:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481371F000DA;
 Tue, 22 Dec 2026 20:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971735;
 bh=Ni/IjOcIyUIJ0vyFQHTDeylBdwm4K+s3N+HORJ65luA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fz1md6m+LbfB0yAnpZNs2azChycTVj1qL6SHau0nW0NSuQW7deKXuj6I/wvtYyJUr
 qPDOQMUl2D0yrH+voqMUSOUyO7i8h7azbmlw3nH1g3VCxpjBS9cRu7nLLeMDMW1zZc
 hyYMmrSk63q3z3zuoIfWK76cU+VqoTzZpQYNHCCVwljwf1DmT/VJCLOdan1n9hfFiA
 xNPawaf2clZ9/FpaxQWxOcgTCBvMXoMag5SBlosJl2j7/L8jg/Q6oSQr6a0ypaps1a
 4ZKjXK9cDvhgNv5JxZw/ZuxwXzj7X8cR9wnsYyntvOON1uL+8+8Pbl8PFMJHxGhE9p
 D0P4473xnkWkw==
Message-ID: <sashiko-outbox-284941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/5] parisc: add flush_mapping_user_aliases()
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-3-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
 <20261222-b4-parisc-radeon-coherency-v1-3-116577b78bd9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:35:34 +0000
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
- [High] parisc: SMP race clearing _PAGE_DIRTY in flush_user_alias_pte()
  corrupts DMA
- [High] parisc: missing cond_resched() in flush_mapping_user_aliases()
  allows DoS
- [Medium] parisc: per-page TLB and cache flushes under ptl lack
  threshold fallback
- [Low] parisc: flush_mapping_user_aliases() omits locking and sleepable
  context doc
- [Low] parisc: flush_mapping_user_aliases() misses early
  parisc_has_cache check
--

commit 6147f82ac8ceadc0834b2d7285673cf1c9e60630
Author: Matt Turner <mattst88@gmail.com>

parisc: add flush_mapping_user_aliases()

This commit adds flush_mapping_user_aliases() to walk userspace mappings
of a range in an address_space and flush each mapped page with
__flush_cache_page(), optionally clearing _PAGE_DIRTY to flush only
written pages.

> diff --git a/arch/parisc/kernel/cache.c b/arch/parisc/kernel/cache.c
> index 98200b6b5b820..cacfc47e0663e 100644
> --- a/arch/parisc/kernel/cache.c
> +++ b/arch/parisc/kernel/cache.c

[ ... ]

> @@ -773,6 +774,70 @@ void flush_cache_page(struct vm_area_struct *vma, un=
signed long vmaddr, unsigned
>  	__flush_cache_page(vma, vmaddr, PFN_PHYS(pfn));
>  }
> =20
> +static int flush_user_alias_pte(pte_t *ptep, unsigned long addr,
> +				unsigned long next, struct mm_walk *walk)
> +{
> +	bool *written_only =3D walk->private;
> +	pte_t pte =3D ptep_get(ptep);
> +
> +	if (!pte_present(pte) || (*written_only && !pte_dirty(pte)))
> +		return 0;
> +
> +	/*
> +	 * __flush_cache_page() purges the TLB entry, so the next write traps.
> +	 * The TLB miss handlers take no lock unless CONFIG_TLB_PTLOCK=3Dy, so a
> +	 * miss on another CPU that read the PTE before set_pte() can still
> +	 * insert a dirty TLB entry after the purge.
> +	 */
> +	if (*written_only)
> +		set_pte(ptep, pte_mkclean(pte));
> +	__flush_cache_page(walk->vma, addr, PFN_PHYS(pte_pfn(pte)));
> +	return 0;
> +}

[Severity: High]
Can clearing _PAGE_DIRTY here race with concurrent TLB miss or dirty-bit
trap handlers on SMP and cause silent DMA corruption?

On default SMP PA-RISC kernels CONFIG_TLB_PTLOCK is disabled, so entry.S
TLB handlers run without a lock:

CPU0                              CPU1
flush_user_alias_pte()            dtlb_miss_20w
  ptep_get(ptep)  /* D=3D1 */         load *ptep  /* D=3D1 */
  set_pte(ptep, pte_mkclean(pte))
  __flush_cache_page()
    flush_tlb_page()
    flush_dcache_page_asm()
                                    idtlbt  /* inserts D=3D1 */  <-- stale

Subsequent writes on CPU1 hit the D=3D1 TLB entry without firing dbit_trap,
leaving _PAGE_DIRTY clear in memory so later written_only calls skip the
page and the device reads stale RAM.  dbit_trap_20w can race similarly
between update_dirty and idtlbt, missing the faulting store as well, and
the non-atomic ptep_get()/set_pte() RMW can overwrite concurrent
_PAGE_ACCESSED updates from dtlb_miss.

Also, enabling CONFIG_TLB_PTLOCK does not close this race on default
PA2.0 SMP builds: CONFIG_SPLIT_PTE_PTLOCKS is enabled by default, so
walk_pte_range() locks per-page ptdesc->ptl via pte_offset_map_lock(),
whereas entry.S ptl_lock acquires mm->page_table_lock via cr28 loaded in
switch_mm_irqs_off().

[Severity: Medium]
Does calling __flush_cache_page() per PTE inside walk_pte_range() create
excessive lock hold times and TLB broadcast overhead on large mappings?

walk_pte_range() holds ptl across all PTEs in a PMD while each call runs
purge_tlb_entries() (disabling IRQs, taking pa_tlb_flush_lock, and
broadcasting pdtlb/pitlb) plus a per-page cache flush.

Unlike flush_cache_range() and flush_cache_mm(), there is no fallback at
parisc_cache_flush_threshold or when !parisc_requires_coherency(), and
TLB flushes are not batched outside ptl.  Syncing multi-megabyte GPU
buffers can hold ptl and mapping->i_mmap_rwsem for milliseconds.

> +
> +/* Without this, the walk skips VM_PFNMAP, which vmf_insert_pfn() needs.=
 */
> +static int flush_user_alias_test_walk(unsigned long start, unsigned long=
 end,
> +				      struct mm_walk *walk)
> +{
> +	return 0;
> +}

[Severity: High]
Can walking an address_space without cond_resched() trigger a softlockup?

Neither walk_page_mapping() nor flush_user_alias_test_walk() yields the
CPU, and default PA-RISC configs use CONFIG_PREEMPT_VOLUNTARY.

An unprivileged user with render-node access can mmap() one GTT buffer
many times with MAP_SHARED and trigger a RADEON_CS ioctl, running
millions of per-page flushes without rescheduling and starving
mapping->i_mmap_rwsem writers.

Calling cond_resched() in flush_user_alias_test_walk() or falling back to
a full flush would avoid the softlockup.

[ ... ]

> +/**
> + * flush_mapping_user_aliases - flush userspace mappings of device pages
> + * @mapping: address space that userspace mmap()s the pages through
> + * @first: page offset of the first page in @mapping
> + * @nr_pages: number of pages
> + * @written_only: flush only pages that userspace wrote since the last c=
all
> + *

[ ... ]

> + */

[Severity: Low]
Should this kernel-doc document that flush_mapping_user_aliases() takes
mapping->i_mmap_rwsem for read and may sleep?  Unlike standard DMA sync
helpers that work in atomic context, callers must be in sleepable process
context and respect i_mmap_rwsem lock ordering.

> +void flush_mapping_user_aliases(struct address_space *mapping, pgoff_t f=
irst,
> +				unsigned long nr_pages, bool written_only)
> +{
> +	i_mmap_lock_read(mapping);
> +	walk_page_mapping(mapping, first, nr_pages, &flush_user_alias_ops,
> +			  &written_only);
> +	i_mmap_unlock_read(mapping);
> +}

[Severity: Low]
Would an early !static_branch_likely(&parisc_has_cache) check avoid
wasted work on cacheless systems like QEMU?  Without it, every call still
locks mapping->i_mmap_rwsem, walks all PTEs under ptl, and runs set_pte()
with mb() even though __flush_cache_page() is a no-op.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-parisc-=
radeon-coherency-v1-0-116577b78bd9@gmail.com?part=3D3
