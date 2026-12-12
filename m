Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92734606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 10:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYULVeiX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96E0C10E513;
	Sat, 12 Dec 2026 10:51:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C89710E4C1;
 Sat, 12 Dec 2026 10:51:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 390E66023F;
 Sat, 12 Dec 2026 10:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26A41F00936;
 Sat, 12 Dec 2026 10:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797072709;
 bh=kslOG2gCHVCKNYCkOIqvxZ050BCIUHpW8kKqKJ+iTcc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NYULVeiXpzlG/ZB4ymIjvpoVY41UCpydAy+lzTMxPinK9ecxH6729PyO0jICKfxV+
 kwkRYWfxm3VdH1Hy39/DpDk7tcctIUnSXqugQXNa4yn94ny2B2JxmGuiJjuVKGQ2HK
 W/IMh999hAo95SdWJrZ4VOk/U1eQSqlSC4PnD90kKYBsXCvHQzmoMcGwuLwvIXMrlb
 A3MIIjqi8PN6npeBxp6ksgFJ/tWKinK+OTsLEFN6Z1l2XrNwYLYDK+RyONyD8nPPUE
 OSr3g7J2My9fYcF1ZicpI3frBDsxkzEhP3xOouDdGCOgGZl4dUpsv5h2DXN2jecn/U
 h4bdevoMTFxMw==
Message-ID: <sashiko-outbox-265439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/radeon: use I/O accessors for the VCE firmware
 upload
To: "Ryan Murray" <ryan@aurorasilicon.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-1-141d39615d7d@aurorasilicon.org>
References: <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasilicon.org>
 <20261212-patchdrop-drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-1-141d39615d7d@aurorasilicon.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:51:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/radeon: missing __force on __iomem casts in
  radeon_vce_resume()
--

commit 947253c9d9ccda150428810932a02e3a198adedf
Author: Ryan Murray <ryan@aurorasilicon.org>

drm/radeon: use I/O accessors for the VCE firmware upload

This commit switches the VCE firmware clear and upload paths in radeon
to I/O accessors (memset_io(), memcpy_toio(), and writel()) instead of
regular memory accesses on the VRAM BAR mapping.

> diff --git a/drivers/gpu/drm/radeon/radeon_vce.c b/drivers/gpu/drm/radeon=
/radeon_vce.c
> index ed631c0e5e280..7fc0a7e213390 100644
> --- a/drivers/gpu/drm/radeon/radeon_vce.c
> +++ b/drivers/gpu/drm/radeon/radeon_vce.c
> @@ -239,11 +239,13 @@ int radeon_vce_resume(struct radeon_device *rdev)
>  		return r;
>  	}
> =20
> -	memset(cpu_addr, 0, radeon_bo_size(rdev->vce.vcpu_bo));
> +	/* The VCPU BO lives in VRAM: only access it through the I/O helpers. */
> +	memset_io((void __iomem *)cpu_addr, 0, radeon_bo_size(rdev->vce.vcpu_bo=
));
>  	if (rdev->family < CHIP_BONAIRE)
> -		r =3D vce_v1_0_load_fw(rdev, cpu_addr);
> +		r =3D vce_v1_0_load_fw(rdev, (void __iomem *)cpu_addr);
>  	else
> -		memcpy(cpu_addr, rdev->vce_fw->data, rdev->vce_fw->size);
> +		memcpy_toio((void __iomem *)cpu_addr, rdev->vce_fw->data,
> +			    rdev->vce_fw->size);

[Severity: Low]
Will casting cpu_addr to (void __iomem *) without __force trigger sparse
warnings here?

Since cpu_addr is a plain void * from radeon_bo_kmap(), all three casts
trigger sparse "cast adds address space __iomem to expression" warnings.
Using a single (__force void __iomem *)cpu_addr local variable, as in
radeon_fbdev_fb_probe(), would silence them and avoid repeating the cast.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-patchdrop-=
drm-radeon-use-i-o-accessors-for-the-vce-gl54y-v1-0-141d39615d7d@aurorasili=
con.org?part=3D1
