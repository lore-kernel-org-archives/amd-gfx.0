Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E6D606A6BA
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpPYFltd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E90BB10E9DC;
	Wed, 16 Dec 2026 20:22:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E027410E9DC
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:22:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6AE7611EC;
 Wed, 16 Dec 2026 20:22:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A13A1F00936;
 Wed, 16 Dec 2026 20:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797452538;
 bh=iDJKZiCymI6j7JBKMUZKrseMLZrA+T6QVg4W1lJvZ9k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jpPYFltd24/cjwtCzcDYHfWjmn5aB4jWShEKnyG7wS/xYJxAtkuYUoXkbsa+i3nA2
 sS99FGWZJ/ZgkZKk80olQMOOLGc2gpgA+Vb/d/E9oSYUPCAm+KLvhO2WhFamhgJHn9
 DyTemd5+d5WULyE9OxQdj8S9vsRKfIJHThycLWjYqS74UnjFqCWnxvymdJxqUeraQi
 FtGJJ/8UMq7b7aE2gNCJmF3zS2SITVrFhvBadogQeuRYvGIRPGMxJ/viZeRPzsDbHA
 qUqq34v0JUpmn69+zXUAr50OsVcfhTP/ZI8e0beAPsu2VuA+J4PE29lq00UoB3Wxfu
 Ei1BQ0dbNQ3vQ==
Message-ID: <sashiko-outbox-273814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/radeon: fix garbled LVDS panel on iMac10, 1
 (21.5-inch)
To: "Xavier Payn" <xavier.payn@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216201113.437505-1-xavier.payn@gmail.com>
References: <sashiko-outbox-271518@kernel.org>
 <20261216201113.437505-1-xavier.payn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 20:22:18 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/radeon: uninitialized read in radeon_atrm_get_bios() on
  short ATRM
--

commit 3b686f8b9366e676a80746d62f7820d2a0ea9316
Author: Xavier Payn <xavier.payn@gmail.com>

drm/radeon: fix garbled LVDS panel on iMac10, 1 (21.5-inch)

This commit fixes up the in-RAM ATOM LCD_Info table for the 21.5-inch
iMac10,1 in radeon_atombios_get_lvds_info() and adds a bios_size field
to struct radeon_device to bounds-check the write.

Link: https://bugs.freedesktop.org/show_bug.cgi?id=3D88799
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/580
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160289.h=
tml
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160379.h=
tml
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160716.h=
tml
Link: https://lists.freedesktop.org/archives/amd-gfx/2026-December/160722.h=
tml

> diff --git a/drivers/gpu/drm/radeon/radeon_bios.c b/drivers/gpu/drm/radeo=
n/radeon_bios.c
> index a29e6e4572ffe..3ad0f042f5cab 100644
> --- a/drivers/gpu/drm/radeon/radeon_bios.c
> +++ b/drivers/gpu/drm/radeon/radeon_bios.c

[ ... ]

> @@ -233,18 +242,25 @@ static bool radeon_atrm_get_bios(struct radeon_devi=
ce *rdev)
>  		DRM_ERROR("Unable to allocate bios\n");
>  		return false;
>  	}
> -
> +	fetched =3D 0;
>  	for (i =3D 0; i < size / ATRM_BIOS_PAGE; i++) {
>  		ret =3D radeon_atrm_call(atrm_handle,
>  				       rdev->bios,
>  				       (i * ATRM_BIOS_PAGE),
>  				       ATRM_BIOS_PAGE);
> +		if (ret <=3D 0)
> +			break;
> +		fetched +=3D ret;
>  		if (ret < ATRM_BIOS_PAGE)
>  			break;
>  	}
> +	/* record exactly what was fetched */
> +	rdev->bios_size =3D fetched;
> =20
> -	if (i =3D=3D 0 || rdev->bios[0] !=3D 0x55 || rdev->bios[1] !=3D 0xaa) {
> +	if (fetched =3D=3D 0 || rdev->bios[0] !=3D 0x55 || rdev->bios[1] !=3D 0=
xaa) {
>  		kfree(rdev->bios);
> +		rdev->bios =3D NULL;
> +		rdev->bios_size =3D 0;
>  		return false;
>  	}
>  	return true;

[Severity: Medium]
Can relaxing i =3D=3D 0 to fetched =3D=3D 0 cause uninitialized reads from
rdev->bios?

rdev->bios is allocated with kmalloc() rather than kzalloc().  Before
this patch, checking i =3D=3D 0 after breaking on ret < ATRM_BIOS_PAGE
ensured at least 4096 bytes were written before inspecting the buffer.

With fetched =3D=3D 0, a 1-byte first ATRM reply reads uninitialized memory
at rdev->bios[1].  A short reply starting with 0x55 0xaa also reaches
radeon_get_bios(), which reads fixed header offsets (0x18 and 0x48) from
uninitialized memory without checking rdev->bios_size.

Allocating rdev->bios with kzalloc() and requiring at least a minimum
fetched length (such as keeping the i =3D=3D 0 check or validating
rdev->bios_size in radeon_get_bios()) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216201113.4375=
05-1-xavier.payn@gmail.com?part=3D1
