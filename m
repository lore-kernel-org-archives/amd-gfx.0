Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECB0606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5idE71e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5919E11280B;
	Wed, 16 Dec 2026 12:16:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 485BE11280B
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:16:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8F89C60D0E;
 Wed, 16 Dec 2026 12:16:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 344DD1F00936;
 Wed, 16 Dec 2026 12:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797423392;
 bh=msj4dLpC2XCh0ToPVREw5EsDUS0GDl2xcr8zf6TqSiU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=L5idE71eZIHq/KF7aEKwPlraSgoHveF0Qlgh4452lSHvupREeSIITYMc/YtGN6OSy
 CNdMqs58ero9rCRhVHzkn2MFxldWRkjXCCm60ZrDfbIbjq4E/YFDBs/BL7uZPgzT7F
 lOEwcI8s2PlHRLObM8NWbsb0np6kZs55G/hGr2y7bkgz5pedVSRKS4YTtc7PFT2KKj
 r4Z9T4OyLkUq27EBJIbgMs7JqoXJIIYHgpUl7DvCODjqXGfkbxPWb/MTffs5d24Uha
 KWnfCV5sEMsYEQLIbqJFh1PLQxDvv19RtvDV92v5tNZOVy/wLfVnPymJFL8S2KTI6/
 cSmGA0bEoW9kg==
Message-ID: <sashiko-outbox-272993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling
 on old DCE versions (v2)
To: =?utf-8?b?Wm9sdMOhbiBCw7ZzesO2cm3DqW55aQ==?= <zboszor@gmail.com>,
 amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216120905.751095-1-zboszor@gmail.com>
References: <20261216120905.751095-1-zboszor@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:16:31 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: Fixes trailer uses 10-char SHA and wrong commit
--

commit 05257291af3dcb604bed6e76c9f80990f65bc3fc
Author: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>

> drm/amd/display: Disable unsupported signal scrambling on old DCE version=
s (v2)
>
> When connected to a TV with this capability:
>
>   Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
>     ...
>     Supports scrambling for <=3D 340 Mcsc
>     ...
>
> DC only took the TV's capabilities for programming
> LTE_340MCSC_SCRAMBLE =3D 1.
>
> However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
> NANO AQ01), such TV cannot show a stable picture, even when
> using a low-ish resolution.
>
> In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
> low after ~7.5 seconds, then pulled it up after ~1.3 seconds,
> resulting in the AMDGPU driver to tear down and re-program the
> HDMI signal, which in turn resulted in constant loss of signal,
> with the TV finally announcing "no signal".
>
> On the other hand, with kernel 7.3.x and using amdgpu.dc=3D0,
> the picture was stable at the TV's highest resolution, in this
> case, 4096x2160.
>
> The same TV in another mode (depending on its "Input Signal Plus"
> setting being on or off) does not announce the vendor-specific
> data block, and the highest resolution in this case is 3840x2160.
> Both DC and and amdgpu.dc=3D0 generated stable picture when this
> "Input Signal Plus" setting was off.
>
> As pointed out by Timur Krist=C3=B3f, a TODO comment in dce_stream_encode=
r.c
> says that LTE_340MCSC_SCRAMBLE is a new feature for DCE 11+ but
> it was programmed unconditionally for every DCE generation.
> On the other hand, dc=3D0 never programmed it.
>
> Change LTE_340MCSC_SCRAMBLE programming to do it only for
> DCE 11.0 or newer.
>
> v1: Narrowed down testing on DCE 8.3.
> v2: Cover DCE 6/8/10.
>
> Signed-off-by: Zolt=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>
> Assisted-by: LLM
> Fixes: 4562236b3b ("drm/amd/dc: Add dc display driver (v2)")
> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018

[Severity: Low]
The Fixes: tag uses a 10-character hash instead of at least 12, and
4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)") never actually set
LTE_340MCSC_SCRAMBLE since edid_caps.lte_340mcsc_scramble was unpopulated
and fill_stream_properties_from_drm_display_mode() zeroed the timing.

The unconditional assignment in create_stream_for_sink() was introduced
later.  Should this instead be:

  Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream LTE_340MCSC_SCRAMBL=
E value")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216120905.7510=
95-1-zboszor@gmail.com?part=3D1
