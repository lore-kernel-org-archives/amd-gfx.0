Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC27C606A322
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 23:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+mP59qF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D1ED10E8D6;
	Mon, 14 Dec 2026 23:28:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8D5010E255;
 Mon, 14 Dec 2026 23:28:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EDC1061B72;
 Mon, 14 Dec 2026 23:28:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A6A1F00936;
 Mon, 14 Dec 2026 23:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797290893;
 bh=/sN1/hJQXt8oDq6taX07B8cHKisI+5LVxwcLZczyaeI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=j+mP59qFe6aKOFv+MrZHco9E1pOCSVl36aO59YC6fHnADZLt7BucEz9ObF9gC+FCk
 IP1a9UAKjj9s0w5Vp4VZi5n/jjVNUoSVSJ/T/aGwoP+o+EWEy9FztN6lxY6aiOXDMV
 LrAM3J5+SR3TkfRzJ0lgS4FZcvfKDnyA5D9KA3zs22N9Az3TmCEGL+rljOduvskDGv
 RAXSHm8BsAogmzQ97bgGAGLQ7uEpt2bCm/b9wBX6rin/Job260Mh/s4drfkZiNFoUk
 S5osAlTEnpjbX0J9HTPDAiU7ypbGbMwINItDUaUTlkpJNrY2rwjVuln5TwawB9BhEb
 sORfNHeCBT5Iw==
Message-ID: <sashiko-outbox-269612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu/gfx6: bail out of TCC setup when all TCCs
 are disabled
To: "Danila Chernetsov" <listdansp@mail.ru>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214231812.1581194-1-listdansp@mail.ru>
References: <sashiko-outbox-265653@kernel.org>
 <20261214231812.1581194-1-listdansp@mail.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 23:28:13 +0000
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
- [Low] drm/amdgpu: WARN_ON() on MMIO failure in gfx_v6_0_setup_tcc()
--

commit 4dfeec2e6e1ea74a748e1b03e3f5c2edf3d95e47
Author: Danila Chernetsov <listdansp@mail.ru>

drm/amdgpu/gfx6: bail out of TCC setup when all TCCs are disabled

This commit makes gfx_v6_0_setup_tcc() record tcc_disabled_mask and return
early without modifying TCP registers when all TCCs are disabled or none
are referenced by TCP_CHAN_STEER.

> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c b/drivers/gpu/drm/amd/=
amdgpu/gfx_v6_0.c
> index c49634aa1bfc6..0f97f686758ac 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
> @@ -1621,6 +1621,12 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_devic=
e *adev)
> =20
>  	num_max_active_tcc =3D num_max_tcc - hweight32(dis_tcc_mask);
> =20
> +	adev->gfx.config.tcc_disabled_mask =3D dis_tcc_mask;
> +
> +	/* No usable TCC: leave the TCP registers untouched. */
> +	if (WARN_ON(!num_max_active_tcc))
> +		return;

[Severity: Low]
Should this use dev_warn() or dev_err() instead of WARN_ON()?

A failed MMIO read returning 0xffffffff (such as during a PCIe link fault
or surprise hot-unplug) makes num_max_active_tcc zero, and WARN_ON() will
crash systems running with panic_on_warn=3D1.  Using dev_warn() or dev_err()
reports the hardware fault with device context without panicking the host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214231812.1581=
194-1-listdansp@mail.ru?part=3D1
