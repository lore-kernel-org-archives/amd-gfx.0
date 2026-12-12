Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FC9606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 14:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Td41KMCX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4FF310E395;
	Sat, 12 Dec 2026 14:29:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E63510E395;
 Sat, 12 Dec 2026 14:29:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1E271407A1;
 Sat, 12 Dec 2026 14:29:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82021F00936;
 Sat, 12 Dec 2026 14:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797085740;
 bh=hitjLFhfMfSoZWHgZfYCbfA9I+5Fr88CJzsyrahP8oo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Td41KMCXIgO6t4i69z4cOGJXSwsdMIjgE8je7sRCCQwadik/34/PBiYgekf4vnh3+
 sc1EM2tLqqaozGBTIy5+p0PpWBsPGPzywpcm0MpdbKt3nUe67qollWUYyX4YVpc04w
 wTHqwIDYoZ9YctcpHVhzjBJ7gNW+xEbFDU9Ll3buOi6o6OvNig4XA9A1t2Il0yVFQf
 K/+N/60Tn+jPaRnmhKf8JD6/0X4KH3AbmflW6czMw+ZahZlRZg2gPRDqYFZiWphPZ3
 TyOA6kKfs0xC5Yw/Xd5hr5nsD2tbX6n9bkSxfVx+vx5ff+MvXKwAIr17K5O129PJ4n
 JVqBKaT7IfIZw==
Message-ID: <sashiko-outbox-265653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu/gfx6: bail out of TCC setup when all TCCs
 are disabled
To: "Danila Chernetsov" <listdansp@mail.ru>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212141606.848051-1-listdansp@mail.ru>
References: <20261212141606.848051-1-listdansp@mail.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:28:59 +0000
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
- [Medium] drm/amdgpu/gfx6: all-ones MMIO read bypasses bailout in
  gfx_v6_0_setup_tcc()
--

commit 4634fc3cd40d67bdddbac74d3cd031bf0c4c2139
Author: Danila Chernetsov <listdansp@mail.ru>

drm/amdgpu/gfx6: bail out of TCC setup when all TCCs are disabled

This commit records tcc_disabled_mask and returns early from
gfx_v6_0_setup_tcc() when num_active_tcc is zero, avoiding an unsigned
underflow when programming TCP_ADDR_CONFIG.NUM_TCC_BANKS.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v6_0.c
> index c49634aa1bfc6..5e41eebe99bf1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
> @@ -1640,6 +1640,12 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_devic=
e *adev)
> =20
>  	WARN_ON(num_active_tcc !=3D num_max_active_tcc);
> =20
> +	adev->gfx.config.tcc_disabled_mask =3D dis_tcc_mask;
> +
> +	/* No usable TCC: keep the golden setup instead of a wrapped count. */
> +	if (WARN_ON(!num_active_tcc))
> +		return;

[Severity: Medium]
Does this bailout actually catch a failed all-ones MMIO read as the commit
message claims?

On GFX6, max_texture_channel_caches (num_max_tcc) is at most 12, so
dis_tcc_mask is masked to at most 12 bits and bit 15 is always clear.  When
MMIO reads return 0xffffffff, num_max_active_tcc is 0, but
gfx_v6_0_setup_tcc() still reads mmTCP_CHAN_STEER_LO/HI (also all ones) and
enters the filtering loop:

drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c:gfx_v6_0_setup_tcc() {
    ...
	for (i =3D 0; i < num_max_tcc; ++i) {
		tcc =3D (chan_steer >> (u64)(4 * i)) & 0xf;

		if (!((1 << tcc) & dis_tcc_mask)) {
			/* Copy enabled TCC indices to the patched register value. */
			patched_chan_steer |=3D (u64)tcc << (u64)(4 * num_active_tcc);
			++num_active_tcc;
		}
    ...
}

Each 4-bit nibble evaluates to 0xf, which passes !((1 << tcc) & dis_tcc_mas=
k)
without a tcc < num_max_tcc check, so num_active_tcc increments to
num_max_tcc.  The new !num_active_tcc check then evaluates false and the
function falls through to program mmTCP_ADDR_CONFIG and mmTCP_CHAN_STEER_HI=
/LO
with bogus 0xf steering entries instead of keeping the golden setup.

Also, when num_max_active_tcc is non-zero and num_active_tcc is zero, both
WARN_ON(num_active_tcc !=3D num_max_active_tcc) and WARN_ON(!num_active_tcc)
fire back-to-back for the same failure.

Checking if (WARN_ON(!num_max_active_tcc)) before reading
mmTCP_CHAN_STEER_LO/HI (after recording tcc_disabled_mask), validating
tcc < num_max_tcc in the loop, and using a plain if (!num_active_tcc) return
after the existing WARN_ON() would handle all-ones MMIO reads and avoid the
duplicate warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212141606.8480=
51-1-listdansp@mail.ru?part=3D1
