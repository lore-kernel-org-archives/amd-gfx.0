Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332D4606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJbgBucJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C54A41125F1;
	Wed,  9 Dec 2026 19:26:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 913831125F1
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:26:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7963941A54;
 Wed,  9 Dec 2026 19:26:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AAA31F0092B;
 Wed,  9 Dec 2026 19:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844397;
 bh=Q7g1XtvsfgJrbZYF/WL+SGpoKf8fCGPYv49jPQoPlbk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AJbgBucJMHYeY+mCRvDtoCwZv6MbXaPc4U1HhgyvpBPrULULEh1DNcndpcBMwmx/Q
 CItu8/ZQtjnbVTq09SmVcO98S0ei+N7amZ6DKSsdEhjiIXQSR9q7vu7NOkJDGbk1bd
 Twg5eSNrkLMpOadX8zEYVW095m9qjAReXlKA9LWo+K+fdqJo9Ild3WkGGB3kitpvMK
 IUvu5UmwTib6X2CBAqM3Ry9m72RNqsh+jYsl1MO2KtCvUITExtRbaFRgqZDrq8JTfS
 McG0O7KXVxNJa2SPfHLTlt0GNHddgaI7kE7IMfd6Kap1iZJ+jHSZbscZpTanE5nv/L
 mirTEwIpCYlUA==
Message-ID: <sashiko-outbox-259457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/52] drm/amd/display: Clamp brightness to max in
 convert_brightness_to_user()
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-19-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-19-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:26:36 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: Missing Fixes trailer on
  convert_brightness_to_user() bug fix
--

commit 7f69e992483b6adc47e328a049fdba26e0796cb7
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Clamp brightness to max in convert_brightness_to_user()
>
> [why]
> convert_brightness_to_user() bounds its input only from below. On the
> AUX path it gets the panel's reported average nits, which can exceed
> max, and the rescaled result then wraps in the u32 return (an all-ones
> read gives 8404021) or becomes a negative int in
> amdgpu_dm_backlight_get_brightness(). If min =3D=3D max it divides by
> zero.
>
> [how]
> Return max for brightness at or above max. Inputs in [min, max] are
> unchanged. Update the KUnit case that expected extrapolation and add
> an AUX case with a U32_MAX average.
>
> Found by CodeQL (CERT-C INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes missing upper-bound clamping and a division by zero when
min =3D=3D max in convert_brightness_to_user().  Should this include a
Fixes: tag, such as:

  Fixes: 69d9f4278d0f ("drm/amd/display: use correct scale for actual_brigh=
tness")

or for the u32 truncation after switching to 0..max rescaling:

  Fixes: 8dbd72cb7900 ("drm/amd/display: Export full brightness range to us=
erspace")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D18
