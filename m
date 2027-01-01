Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB45606A31F
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 01:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYg64KCZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21F5710E204;
	Fri,  1 Jan 2027 01:23:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D041E10E204;
 Fri,  1 Jan 2027 01:23:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2D72E60218;
 Fri,  1 Jan 2027 01:23:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2571F000C4;
 Fri,  1 Jan 2027 01:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798766603;
 bh=6DnGCDE3+qQ/PeBIGevutpbsmAtJDzn7X5aOEnfK/jM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dYg64KCZl4nSqa4UFS5fGwrdIy1qMp2DHCoADq7x46Aq8RgJtI3IdqQkuHi3qSCr+
 ekfAhQ+cuI/+1bz1mpYKL9Bob659wQ1fitVtT2Gs/9wO8Cq2ZnKunTJhIzuKcUTgrS
 DZsvH0zm3xaQA99avbAKfdcl89DRhU7TSZ/PA6qllWrXBkTs7fYojxrj9zQAOXYBD5
 a60XhjGT75a67NPvpRyY8lXQ8eXBbSDprEpF+QGXLjyGifTGkwmt/akggW/9UuzLsn
 iSbJUeJRQt2fqtn8PmtST7/19wZ0/LtOIiQJKFM6T0nSAxpePviHTeLLZ0e7UQSd4p
 WrVEUG5qnVIjA==
Message-ID: <sashiko-outbox-294436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/radeon: Check that async DMA packets fit in the IB
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20270101-radeon-reloc-idx-v1-2-2ccc54b3363c@gmail.com>
References: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
 <20270101-radeon-reloc-idx-v1-2-2ccc54b3363c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 01:23:23 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/radeon: %d format specifiers for u32 in
  r600_dma_cs_packet_fits()
--

commit dc11912d779dbb070254aed32c4cfb0f77609dcd
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

drm/radeon: Check that async DMA packets fit in the IB

This commit adds r600_dma_cs_packet_fits() and calls it in
r600_dma_cs_parse() and evergreen_dma_cs_parse() to verify that each async
DMA packet fits within the IB before reading or patching its dwords.

> diff --git a/drivers/gpu/drm/radeon/r600_cs.c b/drivers/gpu/drm/radeon/r6=
00_cs.c
> index 17b2ff2387aa9..60e1026b75f83 100644
> --- a/drivers/gpu/drm/radeon/r600_cs.c
> +++ b/drivers/gpu/drm/radeon/r600_cs.c
> @@ -2373,6 +2373,25 @@ int r600_dma_cs_next_reloc(struct radeon_cs_parser=
 *p,
>  #define GET_DMA_COUNT(h) ((h) & 0x0000ffff)
>  #define GET_DMA_T(h) (((h) & 0x00800000) >> 23)
> =20
> +/**
> + * r600_dma_cs_packet_fits() - check that a DMA packet is within the IB
> + * @p:		parser structure holding parsing context.
> + * @idx:	index of the packet header.
> + * @ndw:	size of the packet in dwords.
> + *
> + * The DMA parsers read and patch dwords at fixed offsets from the packet
> + * header, so make sure the whole packet is part of the IB first.
> + **/
> +bool r600_dma_cs_packet_fits(struct radeon_cs_parser *p, u32 idx, u32 nd=
w)
> +{
> +	if ((u64)idx + ndw <=3D p->chunk_ib->length_dw)
> +		return true;
> +
> +	dev_warn_once(p->dev, "DMA packet at %d past CS end %d !\n",
> +		      idx, p->chunk_ib->length_dw);

[Severity: Low]
Should these format specifiers be %u instead of %d?  Both idx (u32) and
p->chunk_ib->length_dw (uint32_t) are unsigned, so %d triggers
-Wformat-signedness and prints negative values if either is >=3D 0x80000000.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-radeon-rel=
oc-idx-v1-0-2ccc54b3363c@gmail.com?part=3D2
