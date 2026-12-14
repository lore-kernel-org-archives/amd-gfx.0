Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559236073C97
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHgK9XDn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0074410E6D1;
	Mon, 14 Dec 2026 14:52:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2880210E6D1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:52:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EEBC340DAD;
 Mon, 14 Dec 2026 14:52:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2671F00936;
 Mon, 14 Dec 2026 14:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259933;
 bh=/+WRIEN/aMnHKHjKBBE7tvn4s+jFEQB0wwgqO2wEnD0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WHgK9XDn0nHe0wZZ/gq1kSqzRnVC3Ll01JC6U2aHy2kLmkMPt2zW5StzQGcSsz1Z1
 gmmF9wMwHZyQYvuSEnJaFYIb+ojz/i+oJsdCBeWSdKab5zQsdwCCtyDJlKFB1NHCEx
 OfQguc6GnLgTkxudFlNpn9DJypLDzfcUZifpnzQczUppBQ2ZzwnR7EUsULLmolN/ja
 YNNZXhyWjF3HI7sKfOt5rO92/69E8f5Fi+ncQ9r8NVr0W3ZhfjSzNZrZPLCK77vZfK
 hcIjxsokzfjpXBw9R8zCUVfbF/jZLjx8tN3OgPcsnRrUUQUzdoX16t4B+wPBLGseDD
 xqSoE77FiG0mQ==
Message-ID: <sashiko-outbox-268778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/amd/display: keep the lowest UCLK unused when a
 debug bit is set
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214143816.408793-1-tribbin@gmail.com>
References: <20261214143816.408793-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:52:13 +0000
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
- [Low] drm/amd/display: DC_DISABLE_LOWEST_UCLK doc contradicts DCN
  3.0.2/3.0.3 scope
--

commit 5c50fb02facdd81e6806dc88c3b22c3668a08919
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: keep the lowest UCLK unused when a debug bit is set

This commit adds the DC_DISABLE_LOWEST_UCLK debug mask bit so the DCN 3.0
clock manager clamps UCLK hard-min requests to at least clock-table entry 1.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/a=
md/include/amd_shared.h
> index db24bacb8e0ec..5bb758128f8bb 100644
> --- a/drivers/gpu/drm/amd/include/amd_shared.h
> +++ b/drivers/gpu/drm/amd/include/amd_shared.h
> @@ -418,6 +418,13 @@ enum DC_DEBUG_MASK {
>  	 * @DC_SKIP_DETECTION_LT: (0x200000) If set, skip detection link traini=
ng
>  	 */
>  	DC_SKIP_DETECTION_LT =3D 0x200000,
> +
> +	/**
> +	 * @DC_DISABLE_LOWEST_UCLK: (0x400000) If set, do not use the lowest
> +	 * UCLK level. Implemented for DCN 3.0 only; other DCN versions
> +	 * ignore the bit.
> +	 */
> +	DC_DISABLE_LOWEST_UCLK =3D 0x400000,

[Severity: Low]
Is the DCN 3.0-only scope in this kernel-doc (and the commit message)
accurate?

In drivers/gpu/drm/amd/display/dc/clk_mgr/clk_mgr.c, dc_clk_mgr_create()
also calls dcn3_clk_mgr_construct() for Dimgrey Cavefish (DCN 3.0.2) and
Beige Goby (DCN 3.0.3), while Van Gogh (DCN 3.0.1) uses
vg_clk_mgr_construct().

Since dcn3_uclk_min_mhz() does not check for DCN_VERSION_3_0, the bit takes
effect on DCN 3.0.2 and DCN 3.0.3 as well, making the rendered DC_DEBUG_MASK
documentation misleading on those GPUs.  Should the doc and commit message
list DCN 3.0, 3.0.2, and 3.0.3, or should the logic check DCN_VERSION_3_0?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143816.4087=
93-1-tribbin@gmail.com?part=3D1
