Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D5B606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxNyY1n+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53C3010E5EF;
	Thu, 17 Dec 2026 20:07:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A820210E5EF;
 Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B5846247D;
 Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6083B1F000D9;
 Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797538058;
 bh=Y4TxnBFLY3Xz2ZM5sg4VNsQyYa8aowJ1Cunx65hEhTA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lxNyY1n+TY86aFp+88yQg85ik9leu+mK7gzdmEqXisR9xrvVppO/76fbpTnOPblyn
 4QdLGo9nnMQ/6+bRMsLgU0oknJgDy20HKvBWXd8B/gBa/eHERjonLx1QvtiqLP0JSy
 D8XV6pQQdLY5U6A+niyFJJTL8IuU0LEoOW3I/GVBwWO+mFuXjgafxiUdAtSfybamj/
 gCNgb92vwMn0kOnsZ8Nbt7xHNkQkJbHiako1cx/RLge7dURZnYmauQV3Ofj8hMjoks
 t0cJyyydFpzGEeV9PdZJ7LE+bL4FnaQnyUm5Ily2PwohyLhqimLL54gJTZFBiChLJS
 7A9EgDMxHHRvw==
Message-ID: <sashiko-outbox-276125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>,
 "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>,
 "Byungchul Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>,
 "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>,
 "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>,
 "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 kexec@lists.infradead.org, dri-devel@lists.freedesktop.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org,
 nvdimm@lists.linux.dev, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:35 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: non-atomic __SetPageFolio() race in
  memfd_luo_retrieve_folios()
- [Medium] mm: duplicate tail-page pass and un-hoistable loop in
  page_rmappable_folio()
--

commit 67f268e3c05aa827b62f509390a5bc69ca92d30c
Author: Zi Yan <ziy@nvidia.com>

mm: add PG_folio for rmappable folios except hugetlb

This commit defines PG_folio along with PageFolio(), __SetPageFolio(), and
folio_test_rmappable(), sets PG_folio on every page of a folio in
page_rmappable_folio(), and propagates PG_folio when splitting large folios.

[ ... ]

> diff --git a/mm/internal.h b/mm/internal.h
> index 23c6b6d19b6af..eba5cff203763 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(str=
uct page *page)
>  {
>  	struct folio *folio =3D (struct folio *)page;
> =20
> -	if (folio && folio_test_large(folio))
> -		folio_set_large_rmappable(folio);
> +	if (folio) {
> +		int i;
> +
> +		for (i =3D 0; i < folio_nr_pages(folio); i++)
> +			__SetPageFolio(folio_page(folio, i));
> +
> +		if (folio_test_large(folio))
> +			folio_set_large_rmappable(folio);
> +	}
>  	return folio;
>  }

[Severity: Medium]
Can __SetPageFolio() race on page->flags.f when page_rmappable_folio() is
called from memfd_luo_retrieve_folios()?

Unlike callers using page_rmappable_folio_unfreeze(),
memfd_luo_retrieve_folios() calls page_rmappable_folio() directly on a
folio from kho_restore_folio().  kho_init_folio() already runs
set_page_count(page, 1) without PG_reserved, so the folio is live:

CPU0                                CPU1
memfd_luo_retrieve_folios()
  kho_restore_folio()
    kho_init_folio()
      set_page_count(page, 1)
  page_rmappable_folio()
    __SetPageFolio(p)               memory_failure()
      __set_bit(PG_folio, ...)        TestSetPageHWPoison(p)
                                        <-- PG_hwpoison update lost

Because __SetPageFolio() uses non-atomic __set_bit(), it can clobber a
concurrent atomic flag update on any head or tail page.

A concurrent PFN walker such as do_migrate_range() can also succeed on
folio_try_get() before the loop finishes and see PG_folio missing or only
partially set, with no release barrier ordering the stores before
_refcount becomes non-zero.

Restoring KHO folios frozen and unfreezing them via
page_rmappable_folio_unfreeze() would close both races.

[Severity: Medium]
Does this loop add avoidable hot-path overhead to every rmappable folio
allocation by reloading folio_nr_pages(folio) on each iteration and
making a second pass over tail pages?

folio_nr_pages() checks PG_head via a volatile test_bit(), while
__SetPageFolio() runs __set_bit() (asm volatile with a memory clobber on
x86).  The compiler cannot hoist the loop bound, so even order-0
allocations reload folio->flags.f and branch repeatedly.

For large folios, hot allocators such as __folio_alloc_noprof() already
sweep all tail pages in __prep_compound_page() right before
page_rmappable_folio_unfreeze().  A second loop re-dirties every struct
page cacheline (32 KiB for an order-9 THP).

Setting PG_folio on page 0 first and branching once on folio_test_large()
with a cached count avoids the repeated loads on order-0, and folding
PG_folio into compound tail preparation would avoid the duplicate pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D13
