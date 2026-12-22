Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2651B606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE8pZY6A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B88F410F04A;
	Tue, 22 Dec 2026 20:29:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F25B210F029;
 Tue, 22 Dec 2026 20:29:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B5EFF43B58;
 Tue, 22 Dec 2026 20:29:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1AF1F000DA;
 Tue, 22 Dec 2026 20:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971372;
 bh=yCRuFfeIk2oC7IcBpF1UX1RPbEGCBkvS/Uq0HRcSk50=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KE8pZY6AHDc7JqhWTpWa6BrRJqwbHVr1EM0nZyimWnVERPDKMPmxVXS+ircFaxpBe
 5p/2D0hwtfRmIK/+XJHqPgqyETtIpT09miqrFPFPw0CdOepG/knRaGoMteVupnwRnB
 BNmn+cd4W6gnwsRYe8t9g2uRysqyUDyJjn+QNa4sQmQpmnql/43oypYLCoCn3j9hBU
 K9rf7RhIikqJtJfMprs62/EustpIqZK1wkacgZMdrYa0/a482f6Jjx5c+c7mUY1e6y
 amSZ0G7FwvpG/eUkztRmvnzO9x6HC5B1ECs46HyBsXIz4oyODwm2MRvr/LD8IBiu7Z
 vBwRNK6ohpe3Q==
Message-ID: <sashiko-outbox-284930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback
 on big-endian
To: "Matt Turner" <mattst88@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
 <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:29:32 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/radeon: sparse __le32 cast warnings in CP gfx get_rptr()
  callbacks
--

commit e32d4d1e7a6d02d28972e19cc837b88492cea038
Author: Matt Turner <mattst88@gmail.com>

drm/radeon: byte-swap the CP read pointer writeback on big-endian

This commit wraps the writeback read pointer reads in le32_to_cpu() in
cik_gfx_get_rptr(), cayman_gfx_get_rptr(), and r600_gfx_get_rptr() so
big-endian hosts interpret the little-endian command processor writeback
value correctly.

> diff --git a/drivers/gpu/drm/radeon/cik.c b/drivers/gpu/drm/radeon/cik.c
> index a13635443833e..4e0c0741b8281 100644
> --- a/drivers/gpu/drm/radeon/cik.c
> +++ b/drivers/gpu/drm/radeon/cik.c
> @@ -4116,7 +4116,7 @@ u32 cik_gfx_get_rptr(struct radeon_device *rdev,
>  	u32 rptr;
> =20
>  	if (rdev->wb.enabled)
> -		rptr =3D rdev->wb.wb[ring->rptr_offs/4];
> +		rptr =3D le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
>  	else
>  		rptr =3D RREG32(CP_RB0_RPTR);

[Severity: Low]
Does passing rdev->wb.wb[ring->rptr_offs/4] directly to le32_to_cpu()
introduce a sparse cast-to-restricted __le32 warning here, as well as in
cayman_gfx_get_rptr() and r600_gfx_get_rptr()?

struct radeon_wb declares wb as volatile uint32_t *wb rather than __le32,
so sparse flags passing its elements to le32_to_cpu() without a
(__force __le32) cast, as radeon_uvd.c does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-radeon-=
fixes-v1-0-874970a1e56d@gmail.com?part=3D2
