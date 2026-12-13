Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2D2606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 06:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zcc3zyUT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE7F010E2FF;
	Sun, 13 Dec 2026 06:31:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ED8910E1F2;
 Sun, 13 Dec 2026 06:31:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0EFC140A32;
 Sun, 13 Dec 2026 06:31:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87241F00936;
 Sun, 13 Dec 2026 06:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797143470;
 bh=L4iEORXodSsdwWTEPOpEC/ZQ3PCdrzAiCd+OIbfr7aY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Zcc3zyUTy+m7zYZZkK8JkL0NGEEv+OWwLnZ4stgPDaJtQSeFo5Jdaej76B+2heNmR
 usnyeS3YKgwjFqtLvnFMZfoAVmWVIOtsspHUrQsMCFolZr3oqC6nI7niDiJrh+X8cd
 73sfy4cJw5R7EoJuwsASihQR5NueTuUuZB5mEOWK0VMT+FlKPfcXUKM2m+84yH2Iwc
 Qjjcoel3P3QLLxqRfpwUGVsAZYcyf1KknxVNx95VGarUBG0aWJGmKTi5cootsvEyKB
 oioHDJQlWZC98VrZRV3DK+lmo3bYDDVKAIouqDLjQfa9xrt+lkAEUnpDLH7G9S6aZp
 grg6fFKr1G/Vg==
Message-ID: <sashiko-outbox-266356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/amdgpu: post the card after the S3 suspend
 abort reset on soc15
To: "Rosen Penev" <rosenp@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261213060944.3251741-2-rosenp@gmail.com>
References: <20261213060944.3251741-1-rosenp@gmail.com>
 <20261213060944.3251741-2-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 06:31:10 +0000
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
- [Low] drm/amdgpu: duplicate soc15_asic_reset_method() call and default
  mismatch
--

commit 0e8e8994d300194327ea50f827d6cc5ebe540515
Author: Rosen Penev <rosenp@gmail.com>

drm/amdgpu: post the card after the S3 suspend abort reset on soc15

This commit exports amdgpu_device_asic_init() and calls it from
soc15_common_resume() after an S3 suspend-abort reset when the reset method
undoes the vbios post.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amd=
gpu/soc15.c
> index b2024d05aa5fd..ddd0e9b424f1f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc15.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
> @@ -1313,13 +1313,48 @@ static int soc15_common_suspend(struct amdgpu_ip_=
block *ip_block)
>  	return soc15_common_hw_fini(ip_block);
>  }
> =20
> +/*
> + * Whether the reset on an aborted suspend undoes the vbios post. A MODE2
> + * reset keeps it, original Raven skips the reset and a VF never posts.
> + */
> +static bool soc15_reset_needs_post(struct amdgpu_device *adev)
> +{
> +	if (amdgpu_sriov_vf(adev) || (adev->apu_flags & AMD_APU_IS_RAVEN))
> +		return false;
> +
> +	switch (soc15_asic_reset_method(adev)) {
> +	case AMD_RESET_METHOD_MODE1:
> +	case AMD_RESET_METHOD_BACO:
> +	case AMD_RESET_METHOD_PCI:
> +		return true;
> +	default:
> +		return false;
> +	}
> +}
> +
>  static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
>  {
>  	struct amdgpu_device *adev =3D ip_block->adev;
> +	bool need_post;
> +	int r;
> =20
>  	if (soc15_need_reset_on_resume(adev)) {
>  		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
> -		soc15_asic_reset(adev);
> +		need_post =3D soc15_reset_needs_post(adev);
> +		r =3D soc15_asic_reset(adev);

[Severity: Low]
Can soc15_reset_needs_post() and soc15_asic_reset() share the reset method
lookup and agree on the default case?

soc15_common_resume() calls soc15_asic_reset_method() twice, once via
soc15_reset_needs_post() and again in soc15_asic_reset().  When
amdgpu.reset_method is a boot-accepted value unsupported on soc15 (such as
0), soc15_asic_reset_method() emits dev_warn() twice per resume.

The two switches also disagree on default: soc15_asic_reset() falls through
to amdgpu_device_mode1_reset(), while soc15_reset_needs_post() returns false
and omits AMD_RESET_METHOD_LINK.  Computing the reset method once would
avoid the duplicate warning and keep both decisions in lockstep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213060944.3251=
741-1-rosenp@gmail.com?part=3D1
