Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0824E606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 15:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSsWI9Ta
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9974210E0A6;
	Wed, 30 Dec 2026 15:39:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB22E10E0A6;
 Wed, 30 Dec 2026 15:39:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB10D6198C;
 Wed, 30 Dec 2026 15:39:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F021F000DA;
 Wed, 30 Dec 2026 15:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798645185;
 bh=/VfW2tqBhke9rglyL1JrwV/z2ApORmRajldydq3yURY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HSsWI9Taw0n/FUiPcIoPKaaOkSpO/ZXrrgsPB7eG2NNyWXVN84G5Nps2xOo9iAVR0
 dGzGjLQZu6mfLNDZOe6dYmr60RyAYAqWduufigygtIOb61kqIBFoFfKE/jbnfdaCGP
 qTqRSX5vSsOuU6oMM48bsJnwVeK+rFlSqnVbKv7u1HyMO2IVvxJeFsSWzLyIuspN86
 ZTyhzkz2DTxKLpxEvynYtlkoWopaTRj+OdXiltYk1ErRPzYcrmBEp3FJmARtgTB2P/
 vJoqcDDr8R7/dxBXy0ZBOQg0gPAdBkJqYUmI3N9D/4OfBsNwAn3ssv3nqJ9OXOd8IN
 RGQFScsnPNq9g==
Message-ID: <sashiko-outbox-292991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/amdgpu: compare the userptr pages with the
 BO locked
To: "Gyula Sebok" <gyula.sbk@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230152754.8294-3-gyula.sbk@gmail.com>
References: <20261230152754.8294-1-gyula.sbk@gmail.com>
 <20261230152754.8294-3-gyula.sbk@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 15:39:45 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] drm/amdgpu: unvalidated HMM range overwrites valid userptr
  pages
- [Low] drm/amdgpu: Fixes tag cites wrong introducing commit
--

commit 5fd9b28249f2cfb9897f5d13a622d990647885b3
Author: Gyula Sebok <gyula.sbk@gmail.com>

> drm/amdgpu: compare the userptr pages with the BO locked
>
> We compare the userptr pages with ttm->pages before the BO is locked, so
> another submission can still change ttm->pages after the comparison. We
> then don't update ttm->pages and the job runs with stale pages.
>
> Suggested-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Fixes: fec8fdb54e8f ("drm/amdgpu: fix userptr HMM range handling v2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>

[Severity: Low]
Does this Fixes tag point to the right commit?  fec8fdb54e8f ("drm/amdgpu:
fix userptr HMM range handling v2") only moved the HMM range pointer into
struct amdgpu_bo_list_entry; the unlocked ttm->pages comparison and
e->user_invalidated were introduced by:

  Fixes: 899fbde14646 ("drm/amdgpu: replace get_user_pages with HMM mirror =
helpers")

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_cs.c
> index 97914919b2948..9a1785c41f2ae 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c

[ ... ]

> @@ -971,14 +961,25 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_pa=
rser *p,
>  	j =3D 0;
>  	amdgpu_bo_list_for_each_userptr_entry(e, list) {
>  		struct amdgpu_hmm_range *range =3D p->ranges[j++];
> +		bool userpage_invalidated =3D false;
> +		struct amdgpu_bo *bo =3D e->bo;
>  		struct mm_struct *usermm;
> =20
>  		usermm =3D amdgpu_ttm_tt_get_usermm(e->bo->tbo.ttm);
>  		if (usermm && usermm !=3D current->mm)
>  			return -EPERM;
> =20
> +		/* ttm->pages is only stable while the BO is locked */
> +		for (i =3D 0; i < bo->tbo.ttm->num_pages; i++) {
> +			if (bo->tbo.ttm->pages[i] !=3D
> +			    hmm_pfn_to_page(range->hmm_range.hmm_pfns[i])) {
> +				userpage_invalidated =3D true;
> +				break;
> +			}
> +		}
> +
>  		if (amdgpu_ttm_tt_is_userptr(e->bo->tbo.ttm) &&
> -		    e->user_invalidated) {
> +		    userpage_invalidated) {
>  			amdgpu_bo_placement_from_domain(e->bo,
>  							AMDGPU_GEM_DOMAIN_CPU);
>  			r =3D ttm_bo_validate(&e->bo->tbo, &e->bo->placement,

[Severity: Critical]
Can this comparison overwrite valid ttm->pages with an already-invalidated
HMM range, leaving freed pages DMA-mapped and installed in GPU PTEs?

This is a regression from moving the comparison under the BO lock without
checking amdgpu_hmm_range_valid(range) first.  Before this patch, a stale
submission saw ttm->pages =3D=3D P1 before locking, left e->user_invalidated
false, and aborted cleanly in amdgpu_cs_submit().

With the comparison done after locking, an invalidated range can roll
ttm->pages backwards after a concurrent submission has already updated the
BO to new pages:

CPU0 (CS #1)                        CPU1 (remap + CS #2)
amdgpu_ttm_tt_get_user_pages()
  range1 =3D P1 (seq S1)
                                    remap VA from P1 to P2
                                      mmu notifier: seq S2, free P1
                                    CS #2 completes with range2 =3D P2
                                      ttm->pages =3D P2, GPU PTEs =3D P2
drm_exec_until_all_locked()
compare ttm->pages (P2) !=3D P1
amdgpu_ttm_tt_set_user_pages(range1)
  ttm->pages =3D P1  <-- stale freed page
amdgpu_cs_bo_validate()
  dma_map_sgtable(P1)  <-- use-after-free
amdgpu_cs_vm_handling()
  amdgpu_vm_bo_update()
    GPU PTEs =3D P1, bo_va -> idle
amdgpu_cs_submit()
  !amdgpu_hmm_range_valid(range1)
  return -EAGAIN  <-- P1 PTEs stay live

amdgpu_cs_submit() returns -EAGAIN without rolling back ttm->pages,
unmapping the DMA sgtable, or invalidating the VM mapping.  Since P1 is
already unmapped from CPU page tables, no further MMU notifier fires for
it.

A later CS on the same VM that omits this BO from its BO list then sees
vm->individual.needs_update empty and can read and write the freed (and
possibly reallocated) physical page P1 via the GPU.

Checking amdgpu_hmm_range_valid(range) under the BO lock before comparing
or updating ttm->pages (and invalidating on -EAGAIN if invalidated after
that check) would prevent overwriting valid pages with a stale range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230152754.8294=
-1-gyula.sbk@gmail.com?part=3D2
