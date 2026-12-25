Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD93606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 11:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPYQ4EB+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 109B510E1AE;
	Fri, 25 Dec 2026 11:32:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E165910E1AE
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 11:32:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 41E16609A2;
 Fri, 25 Dec 2026 11:32:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3F71F000D9;
 Fri, 25 Dec 2026 11:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798198340;
 bh=9Ke+r8xX80YsrRtIqFtsNmspewKCJvYW0Fu6bECefbY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZPYQ4EB+ZjatTynupPwdGbwr28iQLKVXW0IYHNRhRJQ0oYKAwIR0oHXkWSL0vHPRC
 liCKjGGM3CjtjKYiTAcJsEZ05ks9NWcfkR3XMohBcTJCsApa2VOWoXBad0/ut1Zmm5
 5TLfXoWmrC8LQC7t+YqWq3js0UquEQSdldBbwVUxH97+4dyEjqY4FGlMDFmQ8CNBIQ
 XRqwyEpJn7SseROxugA7MD4vp7EWOigcUvreAOs2Nneb/OYsrD1vmqVbbq/MlVMyc3
 giB1hxNAVd8HbY2Mlr+k0ICsoFfkrfbudLQMIm+dUOiyyJJ/7DKQfcTPALq/3AjFr0
 52Ke+tCJEMpDw==
Message-ID: <sashiko-outbox-288192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: don't map pages to GPU beyond the end of
 the range
To: "Zhu Lingshan" <lingshan.zhu@amd.com>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261225111952.84174-1-lingshan.zhu@amd.com>
References: <20261225111952.84174-1-lingshan.zhu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 11:32:19 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for amdgpu_vm_update_range()
  fix
--

commit 9ebebce3f64649d9e624141bf273a92324b6c431
Author: Zhu Lingshan <lingshan.zhu@amd.com>

> drm/amdgpu: don't map pages to GPU beyond the end of the range
>
> When mapping system memory range to GPU, amdgpu_vm_update_range() calcula=
tes
> how much pages to map at CPU PAGE_SIZE granularity,
> but maps it to the GPU at AMDGPU_GPU_PAGE_SIZE 4K,
> which is 4K  granularity. PAGE_SIZE can be larger than 4K, e.g. 64K on
> arm64
>
> When PAGE_SIZE is larger than 4K and the size of the mapping is not a
> multiple of PAGE_SIZE, amdgpu_vm_update_range() may map pages beyond the
> end of the range.
>
> For example, with 64K pages on arm64, when mapping a 352K range,
> in which the first 256K and last 96K are contiguous, but these two
> sub-ranges are not contiguous with each other.
> It is like ([X, X+352K]....[Y,Y+96K]) amdgpu_vm_update_range
> processes this 352K memory range in loops:
>
> 1) The first iteration finds that the first 4 CPU pages are contiguous
> but not contigous with the fifth page, so it maps 256K (4 64K pages), and=
 breaks
> the loop.
>
> 2) The second iteration processes the rest of 96K, which is 1.5 pages
> of 64K page. It is contiguous, and the loop that looks for contiguous pag=
es
> starts counting at 2, so "count" is at least 2, so this iteration maps 2 =
CPU pages,
> which is 32 GPU pages(4K). But actually it should only maps
> 24 GPU pages, it map pages beyond the range, which is wrong.
>
> This issue can trigger "BUG_ON(size > cur->remaining)", in the example ab=
ove,
> the size is 128K (2 of 64K pages) but cur->remaining is 96K.
>
> This commit fixes this issue by making sure the "count" is no more than
> the number of whole CPU pages left in the loop. So it can only maps
> whole CPU pages and leave the reset of the memory which less than
> a page in the last round of mapping.
>
> Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>

[Severity: Low]
This fixes a bug introduced when the contiguous-page loop starting at
count =3D 2 was added without bounding count by tmp.  Should this include:

  Fixes: a39f2a8d7066 ("drm/amdgpu: nuke amdgpu_vm_bo_split_mapping v2")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225111952.8417=
4-1-lingshan.zhu@amd.com?part=3D1
