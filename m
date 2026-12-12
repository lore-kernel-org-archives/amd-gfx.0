Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F9C606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 11:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osz1/66s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4086710E452;
	Sat, 12 Dec 2026 11:02:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBD3C10E452;
 Sat, 12 Dec 2026 11:02:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1C1FC60D5C;
 Sat, 12 Dec 2026 11:02:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA331F00936;
 Sat, 12 Dec 2026 11:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797073362;
 bh=Dmy4jjo+6hRKzdbDi+M2yl0VjZTJRuGbUCT0fnMC3II=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Osz1/66soYRkXJtw0P2m3WW1aLDi70WxjHEWtZ7zRe9OG8YXkvya0pQpKJVuN8nYy
 ltRyBnBWcUvepzpr3ZzEKv2DqToF8h3PKjox3hOth6uYyE0uTl0s4elG6JH1ju3QJZ
 R+aAg5igRft4ONBHOfnbcSQ53Ly13WuMN7MsBXUM75fR9ur0+o7LMHLIegzQVyYI1Z
 x/bUM40h4ZMTdOfKFZPGgGDAtvS7rp19b5RWYup4dr0JwINgwSkwdSz+AIhbQH0n5D
 IVKqPlt5dfhtlQWTkpFPDEIAZV0f+Q3yRlKrlL4iRU4AUbjg63KprUx0+eRsBxEpWY
 GnekKNRjom3bg==
Message-ID: <sashiko-outbox-265450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/amdgpu: clear the GFX7 HPD EOP buffer with I/O
 accessors
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-2-141d39615d7d@aurorasilicon.org>
References: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasilicon.org>
 <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-2-141d39615d7d@aurorasilicon.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 11:02:42 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing __force in __iomem cast of hpd in
  gfx_v7_0_mec_init()
--

commit 51ccdbb6bb92d83bca1701f679c1ad3f8553a7b0
Author: Ryan Murray <ryan@aurorasilicon.org>

drm/amdgpu: clear the GFX7 HPD EOP buffer with I/O accessors

This commit adds an amdgpu_bo_kmap_is_iomem() helper and updates
gfx_v7_0_mec_init() to clear the HPD EOP buffer with memset_io() when it
is mapped in I/O memory instead of calling memset() unconditionally.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v7_0.c
> index 3c9e478d5f6e7..0df135326c916 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
> @@ -2749,8 +2749,10 @@ static int gfx_v7_0_mec_init(struct amdgpu_device =
*adev)
>  		return r;
>  	}
> =20
> -	/* clear memory.  Not sure if this is required or not */
> -	memset(hpd, 0, mec_hpd_size);
> +	if (amdgpu_bo_kmap_is_iomem(adev->gfx.mec.hpd_eop_obj))
> +		memset_io((void __iomem *)hpd, 0, mec_hpd_size);
> +	else
> +		memset(hpd, 0, mec_hpd_size);

[Severity: Low]
Does casting hpd to (void __iomem *) without __force trigger a sparse
address-space warning?

hpd is declared as u32 *, so sparse will warn about adding the __iomem
address space on this cast.  Either cast with (void __force __iomem *)hpd,
or convert bo->kmap to struct iosys_map as
amdgpu_display_get_scanout_buffer() does and use iosys_map_memset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasili=
con.org?part=3D2
