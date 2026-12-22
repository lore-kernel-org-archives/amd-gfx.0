Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44C4606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiTA+EWi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A94910F09A;
	Tue, 22 Dec 2026 20:33:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E2F610FBCD;
 Tue, 22 Dec 2026 20:33:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2617344541;
 Tue, 22 Dec 2026 20:33:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E323E1F000DD;
 Tue, 22 Dec 2026 20:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971588;
 bh=wM+l1vZZHebjKDcYytlxON1cok7/ZxPemHIlqCLf3SM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JiTA+EWiDGZdI7YXmFjh0gIlKMM19YVEedcoyiZszkfNXq0s3gdiqoXCXzM/y81Me
 7wX6oyAk4lYJSgrN75G6upSqMI3Id2B9T4fm0OXV4oxbsiXbj9iWa1tMltBm0UtJlV
 Sj2b0Ro6Qhj+I6jekqmaqOcbQFImUcLPuolGc3sGqvLncfgPjoA6DRpTycbl7J0enb
 ui+EMfgyKpZzBXn2MWNBLQqEBKc9flE961k91YrSpIpxMvHLnYFLgS53gYyr7n15n6
 8v861nRkjke5FA9jg2CYLLwC5MWz3wGM9TKcPuEpL2GyeKomc39ju8waP46xytp1sl
 +fBo4oSN757Aw==
Message-ID: <sashiko-outbox-284936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 5/5] drm/radeon: flush only written pages of
 GPU-read GTT BOs
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-5-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
 <20261222-b4-parisc-radeon-coherency-v1-5-116577b78bd9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:33:07 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/radeon: SMP PA-RISC TLB dirty-bit race misses GPU-read BO
  cache flushes
- [High] drm/radeon: unbounded uninterruptible flush loop in
  radeon_cs_parser_relocs()
--

commit c358ce8b237c9994a440e6aea131f4efff9e2557
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: flush only written pages of GPU-read GTT BOs

This commit passes p->relocs[i].shared as written_only to
radeon_bo_flush_user_aliases() so GPU-read-only GTT BOs only flush pages
written by userspace since the last flush.

> diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/=
radeon_cs.c
> index 1bbd7db63e19e..543b1ffb737df 100644
> --- a/drivers/gpu/drm/radeon/radeon_cs.c
> +++ b/drivers/gpu/drm/radeon/radeon_cs.c
> @@ -204,7 +204,8 @@ static int radeon_cs_parser_relocs(struct radeon_cs_p=
arser *p)
>  		mmap_read_unlock(current->mm);
> =20
>  	for (i =3D 0; !r && i < p->nrelocs; i++)
> -		radeon_bo_flush_user_aliases(p->relocs[i].robj);
> +		radeon_bo_flush_user_aliases(p->relocs[i].robj,
> +					     p->relocs[i].shared);
> =20
>  	return r;
>  }

[Severity: High]
Can passing written_only=3Dtrue for GPU-read-only GTT BOs race with PA-RISC
TLB miss handlers on SMP and silently skip later cache flushes?

When written_only is true, flush_user_alias_pte() clears _PAGE_DIRTY and
flushes the TLB and dcache, then skips clean PTEs on later submissions.

On SMP PA-RISC, entry.S TLB miss handlers are not serialized against
walk_pte_range(): CONFIG_TLB_PTLOCK defaults to n, and even when enabled,
CONFIG_SPLIT_PTE_PTLOCKS makes walk_pte_range() lock the split PTE lock
while entry.S locks mm->page_table_lock from cr28.

CPU0                              CPU1
flush_user_alias_pte()
  reads *ptep (_PAGE_DIRTY=3D1)
                                  dtlb_miss_20w
                                    LDREG 0(ptp),pte (_PAGE_DIRTY=3D1)
  set_pte(ptep, pte_mkclean(pte))
  __flush_cache_page()
    flush_tlb_page()
    flush_dcache_page_asm()
                                    update_accessed (skips store)
                                    idtlbt (D=3D1)  <-- clean PTE, dirty TLB

A multithreaded client accessing another slice of the same 4 KiB page in
a mapped upload buffer during DRM_RADEON_CS can leave CPU1 with a D=3D1 TLB
entry while _PAGE_DIRTY is 0 in memory.

Subsequent writes by CPU1 will not trigger dbit_trap_*, and because
GPU-read-only BOs never get a written_only=3Dfalse flush, later command
streams skip flushing that page until the TLB entry is evicted, causing
the GPU to read stale RAM.

[Severity: High]
Can an unprivileged DRM_RADEON_CS caller trigger a CPU soft lockup and
starve dev_mapping->i_mmap_rwsem through this flush loop?

p->nrelocs comes from an uncapped userspace chunk length, and
radeon_bo_list_validate() ignores -EALREADY from drm_exec_prepare_obj(),
so a single ioctl can repeat the same large GTT BO handle hundreds of
thousands of times with write_domain set (shared =3D false).

Mapping that BO into many overlapping VMAs forces nrelocs * nvmas *
num_pages calls to __flush_cache_page() with no cond_resched(), no
fatal_signal_pending() check, and no parisc_cache_flush_threshold
fallback to a whole-cache flush.

On non-preemptible kernels this can cause soft lockups and RCU stalls
while holding rdev->exclusive_lock and dev_mapping->i_mmap_rwsem,
blocking GPU resets and mmap/munmap for other DRM clients on the device.

Deduplicating BOs before flushing and adding cond_resched() and signal
checks (or a whole-cache flush threshold) would bound the work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-parisc-=
radeon-coherency-v1-0-116577b78bd9@gmail.com?part=3D5
