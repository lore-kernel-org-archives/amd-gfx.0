Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3E5606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 13:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYQDZrZM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2A7D10F254;
	Tue, 29 Dec 2026 13:05:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F48D10F254;
 Tue, 29 Dec 2026 13:05:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 64EB660F04;
 Tue, 29 Dec 2026 13:05:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015B71F000D9;
 Tue, 29 Dec 2026 13:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798549541;
 bh=7oZdEL80bm8p6Q96jrJLmnv2Y2PXu3M+TmfU9SA0o4k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XYQDZrZMEl+3Y5cY4oq71BxX/n41JwEjDEKBzpy5ZCcO6siuCvdAQrFazYfWOutbG
 LG0EEG5KAeq2S9T+1WKuVUj14Qky+S8zWE/+mKndlo+9IGxz2ixmiu562hOEnxnZHe
 cogmj+L/QSfVnja9h553eOEEH6dzTrFrY4gZGnJnPHI9oxmUEDabrmvP0480FOxDTB
 3f0FbYZkDWrNNUk0YHwQ22ocvEQfXK5ASdGip94iytkhX5jlcN7zWiGooYGYbefROT
 /j3Zb/Bq4i5gkk2/raA3ncLlysx45T2SU7gKub8iX//qL0E9ziBS1m2tHyoiK/eqKS
 qrDGSHsyom3vA==
Message-ID: <sashiko-outbox-291560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/radeon: check VCE image size in create and encode
 commands
To: "Shahak Morag" <smorag@akamai.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-p-10-v1-1-7e1cc1ebd3e6@akamai.com>
References: <20261229-p-10-v1-1-7e1cc1ebd3e6@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 13:05:40 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/radeon: out-of-bounds IB reads in radeon_vce_cs_parse()
- [Medium] drm/radeon: chroma size truncation in radeon_vce_cs_parse()
- [Low] drm/radeon: 32-bit overflow in height * 8 error log in
  radeon_vce_cs_parse()
--

commit d94e9641f19de9bf1545297c63ca3418fd142637
Author: Shahak Morag <smorag@akamai.com>

drm/radeon: check VCE image size in create and encode commands

This commit bounds-checks the image dimensions in VCE create and encode
commands in radeon_vce_cs_parse() and checks encode input surface
relocations against the encode command's own pitch and height.

> diff --git a/drivers/gpu/drm/radeon/radeon_vce.c b/drivers/gpu/drm/radeon=
/radeon_vce.c
> index ed631c0e5e280..ea956320003da 100644
> --- a/drivers/gpu/drm/radeon/radeon_vce.c
> +++ b/drivers/gpu/drm/radeon/radeon_vce.c

[ ... ]

> @@ -599,9 +600,19 @@ int radeon_vce_cs_parse(struct radeon_cs_parser *p)
>  				goto out;
>  			}
> =20
> -			*size =3D radeon_get_ib_value(p, p->idx + 8) *
> -				radeon_get_ib_value(p, p->idx + 10) *
> -				8 * 3 / 2;
> +			luma_pitch =3D radeon_get_ib_value(p, p->idx + 8);
> +			chroma_pitch =3D radeon_get_ib_value(p, p->idx + 9);
> +			height =3D radeon_get_ib_value(p, p->idx + 10); /* encRefYHeightInQw =
*/
> +
> +			if (luma_pitch =3D=3D 0 || chroma_pitch =3D=3D 0 || height =3D=3D 0 ||
> +			    luma_pitch > 4096 || chroma_pitch > 4096 || height > 2304 / 8) {
> +				DRM_ERROR("invalid VCE ref image size: (%u %u)x%u\n",
> +					  luma_pitch, chroma_pitch, height * 8);

[Severity: Low]
Can height * 8 overflow 32-bit unsigned arithmetic in this error log?
When userspace passes a height of 0x20000000 or larger, height * 8 wraps
and prints a misleading height such as x0.  Casting to (u64)height * 8
with %llu or logging height in quadwords would avoid the wrap.

[ ... ]

> @@ -613,13 +624,25 @@ int radeon_vce_cs_parse(struct radeon_cs_parser *p)
>  			break;
> =20
>  		case 0x03000001: // encode
> +			height =3D radeon_get_ib_value(p, p->idx + 13);
> +			luma_pitch =3D radeon_get_ib_value(p, p->idx + 14);
> +			chroma_pitch =3D radeon_get_ib_value(p, p->idx + 15);

[Severity: High]
Could these reads go past the end of the IB when userspace submits a short
encode command?

The loop in radeon_vce_cs_parse() only checks p->idx < p->chunk_ib->length_=
dw
and len >=3D 8, not that the IB or command length covers the offsets read.
These new reads extend the unchecked offsets to p->idx + 15 here and
p->idx + 9 in the create command above.

Since radeon_ib_get() suballocates the exact IB size from the vmap-mapped
rdev->ring_tmp_bo pool, an unprivileged user submitting a 13 to 15 dword
encode IB can read adjacent suballocations or fault on the unmapped guard
page at the end of ring_tmp_bo while holding rdev->exclusive_lock.

> +
> +			if (luma_pitch =3D=3D 0 || chroma_pitch =3D=3D 0 || height =3D=3D 0 ||
> +			    luma_pitch > 4096 || chroma_pitch > 4096 || height > 2304) {
> +				DRM_ERROR("invalid VCE image size: (%u %u)x%u\n",
> +					  luma_pitch, chroma_pitch, height);
> +				r =3D -EINVAL;
> +				goto out;
> +			}
> +
>  			r =3D radeon_vce_cs_reloc(p, p->idx + 10, p->idx + 9,
> -						*size);
> +						luma_pitch * height);
>  			if (r)
>  				goto out;
> =20
>  			r =3D radeon_vce_cs_reloc(p, p->idx + 12, p->idx + 11,
> -						*size / 3);
> +						chroma_pitch * height / 2);

[Severity: Medium]
Does chroma_pitch * height / 2 under-check the chroma surface buffer for
odd heights?

The bounds check above allows odd heights, so integer division by 2
underestimates the required NV12 chroma size by up to half a row.  With
chroma_pitch =3D=3D 1 and height =3D=3D 1, the size truncates to 0 and
radeon_vce_cs_reloc() accepts a 1-byte relocation range.

Using chroma_pitch * DIV_ROUND_UP(height, 2) or rejecting odd heights
would prevent the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-10-v1-1-=
7e1cc1ebd3e6@akamai.com?part=3D1
