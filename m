Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A52606A32F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MwewTE8B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEE5F10F4BB;
	Mon, 14 Dec 2026 10:14:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B3D810F4A3;
 Mon, 14 Dec 2026 10:14:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53680440B1;
 Mon, 14 Dec 2026 10:14:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0061E1F0156B;
 Mon, 14 Dec 2026 10:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243254;
 bh=gOIttZqp9v23I0VaiMb3DnD8hSK2ZYClFiQubhBBF/o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MwewTE8BiU2ynnObAJTreIILFzg2jZ+ua/M/5zrhqBPpILT0b9Nan2lHsU3qqHtYy
 VZ4u3dQZrYXqEDNIxZBUj8xSSnulRVxcEwn2xLMhBtNQIPcC/sMQWDVjtFW03Nxw2B
 vpvDLDvB2D8OgE9D70A65LfVtKE+T+auNp0B2xyAHPazYLcFIQ6kSlZQwFGi2gZF+b
 474THvsRMgw5LhglWbgwoce0a/MG4gQnA3EA5/HZqR9TGs+R4NSS/Vce9h0OTWzVw5
 zWuk4s8UxLDwNDZTbbqEXWJ0m4mYE/oxBc6DSnnAjwE+t4YAEhBxwY4ofJSqshvvLp
 U6R8FQd3ixCQQ==
Message-ID: <sashiko-outbox-268280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] gpu/buddy: track the dirty ranges of partially
 clear blocks
To: "Arunpravin Paneer Selvam" <Arunpravin.PaneerSelvam@amd.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
References: <20261214095933.791794-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:14:13 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gpu/buddy: anonymous union breaks Rust bindings in
  rust/kernel/gpu/buddy.rs
--

commit f1bbeba45e80c0a64fae958cded0fd30c896bb8e
Author: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>

gpu/buddy: track the dirty ranges of partially clear blocks

This commit detaches the dirty extents of a partially clear (mixed)
block onto the block during clear allocations so drivers can clear only
those sub-ranges via gpu_buddy_for_each_dirty_range() instead of the
entire block.

> diff --git a/include/linux/gpu_buddy.h b/include/linux/gpu_buddy.h
> index 8037f5a0feb13..9a1401ad503a3 100644
> --- a/include/linux/gpu_buddy.h
> +++ b/include/linux/gpu_buddy.h

[ ... ]

> @@ -118,8 +135,19 @@ struct gpu_buddy_block {
>  #define GPU_BUDDY_HEADER_ORDER  GENMASK_ULL(5, 0)
>  	u64 header;
> =20
> -	struct gpu_buddy_block *left;
> -	struct gpu_buddy_block *right;
> +	/*
> +	 * While SPLIT, left/right hold the child blocks.
> +	 * While ALLOCATED, dirty_extents holds detached gpu_dirty_extent nodes
> +	 * describing the dirty sub-ranges of a partially clear (mixed) block
> +	 * (empty for fully clear or fully dirty blocks).
> +	 */
> +	union {
> +		struct {
> +			struct gpu_buddy_block *left;
> +			struct gpu_buddy_block *right;
> +		};
> +		struct list_head dirty_extents;
> +	};
>  	struct gpu_buddy_block *parent;
>  /* public: */
>  	void *private; /* owned by creator */

[Severity: High]
Does adding this anonymous union ahead of the existing rb/link union in
struct gpu_buddy_block break the Rust GPU buddy bindings?

Because bindgen numbers anonymous unions in declaration order, the
rb/link union shifts from __bindgen_anon_1 to __bindgen_anon_2.
AllocatedBlocks::iter() in rust/kernel/gpu/buddy.rs passes
__bindgen_anon_1.link to clist_create!(), which fails to compile when
CONFIG_RUST and CONFIG_GPU_BUDDY are enabled.

Updating rust/kernel/gpu/buddy.rs to use __bindgen_anon_2.link would
keep the Rust build working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214095933.7917=
94-1-Arunpravin.PaneerSelvam@amd.com?part=3D1
