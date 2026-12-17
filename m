Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5C1606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yz8waYY6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D184E10F072;
	Thu, 17 Dec 2026 20:07:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CF8A10F076;
 Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C08143D97;
 Thu, 17 Dec 2026 20:07:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086851F000D9;
 Thu, 17 Dec 2026 20:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797538054;
 bh=f93Ahvu0YtwSLR8nmY6o0dzGY81lvWqo6bfuuO6yhV8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Yz8waYY6yVFAnSf4CFX9ZgmWDPtfOBykMgP1rFgbK7MMqkabnIwDIKvdyqdT3/j+I
 AspE211jdGgbdLq5VjfdW/ujUnQwMoqGIT98ZpVQgPCtSi7u5ILYjLyj8P5sz5bG3Y
 ukoftH6pLhZR5XFNo1fzhRnVjyqD7KmoJfJM7r2V/2w5CW0LcuPiRwFf9FckoFvCHS
 ZlNsoHkJ9vRxtLUhmxnp1h4jS6kquIFOWskOqBBmTc+iOHVaM5G0VH2Q09lw7aHhqp
 GK+S2eM2zyj+tYzcsRq09F3U6P+MDlXrxibHirKhhOEsdXJxC7EYEL7f7cBuQANnQl
 5yjCNM2KutGRg==
Message-ID: <sashiko-outbox-276120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 08/26] btrfs: use btrfs_alloc_folio_array() for
 folio allocation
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
 nvdimm@lists.linux.dev, "David
 Sterba" <dsterba@suse.com>, "Chris Mason" <mason@kernel.org>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-8-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-8-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:32 +0000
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
- [Medium] btrfs: alloc_eb_folio_array() drops bulk allocation and
  changes NUMA policy
- [Low] btrfs: redundant stack folio_array and copy loop in
  alloc_eb_folio_array()
--

commit 29c0f887eb8b0ebe6d5a3267496a845fe85746c5
Author: Zi Yan <ziy@nvidia.com>

btrfs: use btrfs_alloc_folio_array() for folio allocation

This commit changes alloc_eb_folio_array() to allocate order-0 folios
directly via btrfs_alloc_folio_array() instead of calling
btrfs_alloc_page_array() and converting pages with page_folio().

> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index b2739838c6462..8b88164c6b48e 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -708,16 +708,16 @@ int btrfs_alloc_page_array(unsigned int nr_pages, s=
truct page **page_array, gfp_
>   */
>  static int alloc_eb_folio_array(struct extent_buffer *eb, gfp_t gfp)
>  {
> -	struct page *page_array[INLINE_EXTENT_BUFFER_PAGES] =3D { 0 };
> +	struct folio *folio_array[INLINE_EXTENT_BUFFER_PAGES] =3D { 0 };
>  	int num_pages =3D num_extent_pages(eb);
>  	int ret;
> =20
> -	ret =3D btrfs_alloc_page_array(num_pages, page_array, gfp);
> +	ret =3D btrfs_alloc_folio_array(num_pages, 0, folio_array, gfp);

[Severity: Medium]
Does switching to btrfs_alloc_folio_array() regress metadata allocation by
dropping bulk allocation?

btrfs_alloc_page_array() uses alloc_pages_bulk() to grab all order-0 pages
under one PCP lock on numa_mem_id().  btrfs_alloc_folio_array() loops over
folio_alloc() per page, repeating mempolicy lookup, watermark checks, and
PCP locking on every uncached multi-page extent buffer.

Because folio_alloc() also honors current->mempolicy per page,
MPOL_INTERLEAVE scatters an extent buffer's pages across NUMA nodes.  That
forces page_contig to false in alloc_extent_buffer(), leaving eb->addr
NULL and disabling the contiguous access fast paths.

Neither change is mentioned in the commit message; preserving bulk
allocation would require a bulk folio allocator.

>  	if (ret < 0)
>  		return ret;
> =20
>  	for (int i =3D 0; i < num_pages; i++)
> -		eb->folios[i] =3D page_folio(page_array[i]);
> +		eb->folios[i] =3D folio_array[i];

[Severity: Low]
Can folio_array and this copy loop be dropped by passing eb->folios
directly to btrfs_alloc_folio_array()?

All callers allocate eb with kmem_cache_zalloc(), so eb->folios is already
zeroed, and btrfs_alloc_folio_array() resets entries to NULL on failure.
Passing eb->folios directly avoids 128 bytes of stack usage on 64-bit
4 KiB-page systems and the redundant copy loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D8
