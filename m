Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE30B606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wOGT7tDS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBB8F112DA8;
	Thu, 17 Dec 2026 08:06:11 +0000 (UTC)
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A830810E6C3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 04:14:28 +0000 (UTC)
X-Envelope-To: amd-gfx@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=LgtpfHHhIFbwzhMamil49XNpXfK1GQN1kunROjlsWw4=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797480866; v=1; x=1798085666;
 b=wOGT7tDSihcW4pgywpYMwUPVB4I2uI6AnffMoFeNfnKkNdAxnYuV08TUPOf06pjwQ4G0esSD
 HvH0zSC8ehADLoTUkPMDEgjbKQQuTZdlDGca0vof5TFIod03O15YE5yTgjhqTFb7OfCUs5wVAIG
 l9EhF1qaopjC9HE120yz2vko=
X-Envelope-To: amd-gfx@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 931437447141a998;
 Thu, 17 Dec 2026 04:13:23 +0000
X-Mizu-Trace-ID: 931437447141a998
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
Date: Thu, 17 Dec 2026 12:12:45 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>,
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Content-Transfer-Encoding: quoted-printable
Message-Id: <D28F2AEA-B037-433B-9A2A-D189089805E0@linux.dev>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
 <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
To: Zi Yan <ziy@nvidia.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 17, 2026, at 12:03, Zi Yan <ziy@nvidia.com> wrote:
>=20
> On 16 Dec 2026, at 22:20, Muchun Song wrote:
>=20
>>> On Dec 17, 2026, at 04:02, Zi Yan <ziy@nvidia.com> wrote:
>>>=20
>>> This series uses the PG_folio page flag (reserved by commit =
b26c65bedbff4
>>=20
>> Hi Zi Yan,
>>=20
>> I'd like to understand the semantics of the PG_folio page flag, both
>> currently and in the future.
>>=20
>> Judging by its name, my impression is that it marks whether a page =
(or
>> a contiguous memory block) is part of a folio. I understand that's =
not
>> what it does today =E2=80=94 it seems more narrowly scoped. Is the =
intent that
>> it will become a general "this page belongs to a folio" marker in the
>> future, or will it remain a specialized flag for a specific subset of
>> folios?
>=20
> I want to clarify the definition of =E2=80=9Cfolio=E2=80=9D first. =
folio was added by
> willy to represent a chunk of memory managed as a whole (order-0 or
> compound pages), but as willy converted more and more struct page,
> we discovered that the initial definition of folio is too broad and
> wanted to limit it to only rmappable memory, i.e., anonymous memory
> and pagecache memory and give other kinds of folio different names.
> More details can be found at: =
https://kernelnewbies.org/MatthewWilcox/Memdescs.
>=20
> To answer your question, PG_folio is going to identify rmappable =
memory
> only. For other types of pages, we are planning to have different
> structs for them. For example, we already have struct slab and
> struct ptdesc, where the former can be a compound page. There will be
> more struct page types coming.

Thank you very much for sharing.

>=20
>>=20
>>> "mm/page-flags: remove PG_private") to identify pages belonging to
>>> non-hugetlb rmappable folios, and stops calling into rmap for =
user-mapped
>>> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
>>> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>>>=20
>>> It is on top of mm-next-2026-12-16.
>>>=20
>>> It is almost the end of the year, but I would like to push this out, =
so
>>> that people are aware of the fundamental changes in MM.
>>>=20
>>> Happy New Year! :)
>>>=20
>>> Background and design
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>=20
>>> User-mapped driver/kernel pages have no anon_vma or page-cache =
mapping for
>>> reverse-mapping walks; calling into rmap only maintains mapcount,
>>> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
>>> rmappable-folio invariants in rmap (see the TODO in
>>> __folio_rmap_sanity_checks() in the base tree).
>>>=20
>>> For ordinary buddy-allocated folios, PG_folio is set at allocation =
time in
>>> page_rmappable_folio() on every page of a non-hugetlb rmappable =
folio
>>=20
>> This is really frustrating. HugeTLB is getting singled out for =
special
>> treatment again. I haven't looked deeply into the code =
implementation, so
>> I just wanted to ask: can't we really unify this?
>=20
> It is the other way around. HugeTLB has its own code path in rmap =
code,
> that is why it does not get PG_folio. HugeTLB even does not have
> PG_large_rmappable set in current code base, so a lot more effort will
> be required to bring PG_folio, which can be seen as PG_rmappable for
> any order, to hugetlb.
>=20
> There were discussions on removing hugetlb special code and merging =
hugetlb
> into core-mm, but none got into real code changes. Adding PG_folio

This is a wonderful vision.

> to hugetlb in current code base would add more !folio_test_hugetlb()
> checks in core-mm.

Again, this is really frustrating.

>=20
> Why do you want hugetlb to get PG_folio?

Just curious. Because as you said PG_folio is meant to rmappable memory, =
but
hugetlb is also rmappable.

Thanks.

>=20
>=20
> Best Regards,
> Yan, Zi


