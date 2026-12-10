Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4134606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOgBp1jk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DCAB10E25A;
	Thu, 10 Dec 2026 04:48:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E9E010E696;
 Thu, 10 Dec 2026 04:48:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C6D4F612DE;
 Thu, 10 Dec 2026 04:48:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622201F0092B;
 Thu, 10 Dec 2026 04:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796878124;
 bh=hzG+k5dUAiQBkDRYRECCjnqSQeL4s9zoeWBMFZZrHyQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WOgBp1jkJFzSyjkrcKKQkCIvPeX54qXxb/Yx7GtfIBdOglPhqAbTg4osGHQ1dl8ew
 ldjdXBH0QDj8T+ED03AE51JuPsMcYi2S1vQ2Mvun+T74C6kcX4ApiRvogLNxiXE58Y
 N5yoztvXUoXKm+csEVojC6V3f3WL2NeYwqwZQGCN1lLXeIJB9V7ylnxva8ltRrpw+b
 /0UhVYc3vy7LHQR8i47cnVZYzP36OdVlv9AeK94v6fmJZ763yG9Erq8f46LqJdG4v4
 6BjpGxL3bYrKNs1yFKk/AeOL2lrG/lU/pZ0HLM24mtRQAvnIIIon6c99/gDEGZSfiR
 ZB0qzbH9vnvRw==
Message-ID: <sashiko-outbox-260201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/amdgpu: post the card after the S3 suspend
 abort reset on soc15
To: "Rosen Penev" <rosenp@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210042709.270006-2-rosenp@gmail.com>
References: <20261210042709.270006-1-rosenp@gmail.com>
 <20261210042709.270006-2-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:48:44 +0000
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
- [Medium] drm/amdgpu: soc15_reset_needs_post() omits original Raven
  reset-skip guard
--

commit 28e18c81b9304788736a8e6e59fe78e0c17532ba
Author: Rosen Penev <rosenp@gmail.com>

drm/amdgpu: post the card after the S3 suspend abort reset on soc15

This commit exports amdgpu_device_asic_init() and calls it from
soc15_common_resume() after a full ASIC reset on an aborted S3 suspend.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amd=
gpu/soc15.c
> index b2024d05aa5fd..f1916a15a3c94 100644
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
> +	if (amdgpu_sriov_vf(adev))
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
> +		if (r) {
> +			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
> +		} else if (need_post) {
> +			/*
> +			 * amdgpu_device_resume() decided whether to post the
> +			 * card before this reset, and the card had kept power,
> +			 * so it did not. A full reset undoes the vbios init:
> +			 * post again, as the GPU reset path does after one.
> +			 */
> +			r =3D amdgpu_device_asic_init(adev);
> +			if (r)
> +				dev_err(adev->dev, "asic init failed (%d)\n", r);
> +		}
>  	}
>  	return soc15_common_hw_init(ip_block);
>  }

[Severity: Medium]
Can soc15_reset_needs_post() return true on original Raven even though
soc15_asic_reset() skips the reset?

In soc15_asic_reset(), original Raven (AMD_APU_IS_RAVEN without
AMD_APU_IS_PICASSO) returns 0 without resetting the ASIC.  If the global
amdgpu.reset_method parameter is overridden to mode1, baco, or pci,
soc15_asic_reset_method() returns that override before checking MP1_HWIP.

soc15_common_resume() then calls amdgpu_device_asic_init() on an un-reset,
already-posted APU, risking hardware state corruption or resume failure.

Calling soc15_asic_reset_method() twice also reads the unsynchronized
global amdgpu_reset_method twice, which can race with another GPU changing
it in amdgpu_device_init().  Deciding whether to skip and which reset
method to use once in lockstep with soc15_asic_reset() avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042709.2700=
06-1-rosenp@gmail.com?part=3D1
