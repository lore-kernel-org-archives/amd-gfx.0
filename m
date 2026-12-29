Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CAE606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 13:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNoN4TXw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C1AF10F5BC;
	Tue, 29 Dec 2026 13:12:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FE0C10F5BB;
 Tue, 29 Dec 2026 13:12:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 147C543421;
 Tue, 29 Dec 2026 13:12:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD7F1F000D9;
 Tue, 29 Dec 2026 13:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798549939;
 bh=woYfNYhbAD4mwGpWnZTKF9jC27ACw+by9UK5lOKTqHA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UNoN4TXwOgi6doCS4W01Fa7Ji6fLlryWff77TVr6fBZKbn17ARv/u/8pDZA3vQ0ZF
 ujg43NrG94N2oKxuzmcyVtZ+/vsZI0KOC9voiS4wFsEjtz3twL8X/OwS9VUkGvW9hD
 BdfTLwI1+SVBLA0jhx1kjmjmaSUeE/GcEceh390wkpeBnP0qtshhKK6Mo2sUMNWzSy
 2pElhh6tt1pfTYU52P4IN4b+RexeohzxuwmdXq3BjczbLPRpF2usDU9cBFT0CmfwfR
 ModI+lyIuJ1SLgmp1lv4wEgkWjDsrFHyUhMVAabcNMnQ7XDPhxHhu17rHS2a3DO+4H
 +QEKYy573fFsA==
Message-ID: <sashiko-outbox-291581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/radeon: fix UVD decode target min size calculation
To: "Shahak Morag" <smorag@akamai.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-p-11-v1-1-4ef91dc872b5@akamai.com>
References: <20261229-p-11-v1-1-4ef91dc872b5@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 13:12:18 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/radeon: missing width/height < 16 check in
  radeon_uvd_cs_msg_decode()
--

commit 825ad3c7abb0b36cfdc9951cb239e4bcd9d39741
Author: Shahak Morag <smorag@akamai.com>

drm/radeon: fix UVD decode target min size calculation

This commit bounds width, height, and pitch to 4096 in
radeon_uvd_cs_msg_decode() and computes the minimum decode target buffer
size from pitch instead of width.

> diff --git a/drivers/gpu/drm/radeon/radeon_uvd.c b/drivers/gpu/drm/radeon=
/radeon_uvd.c
> index ded5747a58d13..b353782cbb0dd 100644
> --- a/drivers/gpu/drm/radeon/radeon_uvd.c
> +++ b/drivers/gpu/drm/radeon/radeon_uvd.c
> @@ -365,6 +365,13 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, u=
nsigned buf_sizes[])
> =20
>  	unsigned image_size, tmp, min_dpb_size;
> =20
> +	/* Reject dimensions that could overflow the size calculations */
> +	if (width > 4096 || height > 4096) {
> +		DRM_ERROR("Invalid UVD decoding dimensions (%ux%u)!\n",
> +			  width, height);
> +		return -EINVAL;
> +	}
> +
>  	image_size =3D width * height;
>  	image_size +=3D image_size / 2;
>  	image_size =3D ALIGN(image_size, 1024);

[ ... ]

> @@ -436,7 +443,8 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, un=
signed buf_sizes[])
>  	}
> =20
>  	buf_sizes[0x1] =3D dpb_size;
> -	buf_sizes[0x2] =3D image_size;
> +	/* the decoder writes the target with the pitch, not the width */
> +	buf_sizes[0x2] =3D (pitch * height) * 3 / 2;
>  	return 0;
>  }

[Severity: Medium]
Should the dimension check also reject width < 16 || height < 16, as
amdgpu_uvd_cs_msg_decode() does?

Replacing the 1024-byte aligned image_size with (pitch * height) * 3 / 2
without a lower bound shrinks buf_sizes[0x2] for 1..15 sub-macroblock
dimensions from 1024 bytes down to as little as 1 byte (for 1x1, pitch 1),
below a single 16x16 NV12 macroblock.

Sub-macroblock dimensions also truncate width_in_mb or height_in_mb to 0
(and 0 yields 0-byte min_dpb_size and buf_sizes), letting
radeon_uvd_cs_reloc() accept a 1-byte BO remainder.  On the non-VM UVD
ring, firmware rounding up to 16x16 macroblocks could write past the BO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-11-v1-1-=
4ef91dc872b5@akamai.com?part=3D1
