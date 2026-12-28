Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26698606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWjTwnEg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB5BD10E43D;
	Mon, 28 Dec 2026 02:45:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6060810E099;
 Mon, 28 Dec 2026 02:45:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 606AD60D21;
 Mon, 28 Dec 2026 02:45:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB931F000D9;
 Mon, 28 Dec 2026 02:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798425911;
 bh=tAIadJBbD5gRIfwWIt0KGDi4C++9XlNKbzaPvUJ+STw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZWjTwnEghLMCuODSqf0iTRlkDpHv9uytVZ+uS8867lv2dCoFzFzW0XzSLrRgpTgTn
 WUMEJklPLs57J4DQ7yBfuhgEoByoCa/Mfnt0HqMcucZRB3VhBc59xkGgPaTlF8NByG
 8cu4l2CGOkeoUDzWVL/Vw/d6XLURO5ZzM/XJOjmL1URsa/3RxssnqCQf+YydT+jpJe
 Dfsvr59DV0At2JgLNc2L74n02nalylrwng6E+o02QqSzr6rIyL6GF5G1uA4pa62SGP
 7WSlCT1xrqmx7bRvlLDdM+ogMYrDbeCt9nECW85Mlg6yG/8WySAUrOCkVhY4XjdCLq
 0O6Dp8iCmWDqg==
Message-ID: <sashiko-outbox-289938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: Zero the system pages when migrating from VRAM
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261228-amdkfd-zero-page-v1-1-a301bb9bb386@gmail.com>
References: <20261228-amdkfd-zero-page-v1-1-a301bb9bb386@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 02:45:10 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdkfd: unconditional __GFP_ZERO slows VRAM-to-RAM
  migration
--

commit 73f4f5f3122178d4ec6530cecd29851b2e2b1056
Author: Suyuan Wang <stevewong@hust.edu.cn>

drm/amdkfd: Zero the system pages when migrating from VRAM

This commit adds __GFP_ZERO to the page allocation in
svm_migrate_get_sys_page() so that destination pages for VRAM-to-RAM
migrations do not expose stale data if the SDMA copy fails.

> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/a=
md/amdkfd/kfd_migrate.c
> index 3c994f2b380b9..1ad4928c5b819 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
> @@ -254,7 +254,11 @@ svm_migrate_get_sys_page(struct vm_area_struct *vma,=
 unsigned long addr)
>  {
>  	struct page *page;
> =20
> -	page =3D alloc_page_vma(GFP_HIGHUSER, vma, addr);
> +	/*
> +	 * Zero the destination page so that a failed SDMA copy cannot
> +	 * expose its previous contents.
> +	 */
> +	page =3D alloc_page_vma(GFP_HIGHUSER | __GFP_ZERO, vma, addr);

[Severity: Medium]
Does adding __GFP_ZERO here regress normal VRAM-to-RAM migration performance
on kernels without init_on_alloc?

svm_migrate_copy_to_ram() allocates every page in a contiguous block before
submitting SDMA, including bulk paths like svm_migrate_vram_to_vram().  A
single CPU thread now zeroes each page into cache before snooped SDMA
overwrites it, delaying DMA start and extending migrate_mutex hold times.

Because migrate_vma_finalize() does not install destination PTEs or unlock
the pages until after svm_migrate_copy_done(), could SDMA fence errors be
tracked across chunks so destination pages are only zeroed or discarded on
copy failure?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-amdkfd-zer=
o-page-v1-1-a301bb9bb386@gmail.com?part=3D1
