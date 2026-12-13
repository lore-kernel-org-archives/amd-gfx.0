Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1D7606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRnBpMC7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5179A10E652;
	Sun, 13 Dec 2026 13:35:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1ACBE10E652
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:35:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1A02F6022B;
 Sun, 13 Dec 2026 13:35:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD6DB1F00936;
 Sun, 13 Dec 2026 13:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797168939;
 bh=RwiAbRnN1K2KC2MejNVHYNXG4PCCvBJ+JELtDSOUiLY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZRnBpMC7KYH37AmPxCqot8VTLSRXbBBijr1H3OyoLKVpsCz65KZbbTOHLQPydn2Dh
 4K5HUBtRqaR5miPAs0uBQNouD/BusRYsNe0AgiapyspyqXRGKTWsaWdt+H3noFE7UI
 YvvcTVrdd+yOMx8U6GYvQ/1r+APhEXhnhVKFd3DXCDaH6wrEBlFPSOdveVioj0+xx0
 Ss0NLhyghBL7XDfTAQiszb8RXi4a4bj3OhXGGjPJQ4UI6ohUDCsSaIFiRXZww8I4uY
 ghjOB6UxAuiH+faa4bO8c28vsBiZzMfbJglW3JQtBW5kZ83Tuups2Yo1iicC33bmVr
 gGGihI9BtTa6A==
Message-ID: <sashiko-outbox-266822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261211183129.3936196-10-ruijing.dong@amd.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-10-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:35:39 +0000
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
- [Medium] drm/amdgpu: amdgpu_hw_ip_info() misreports NVE rings during
  suspend/reset
--

commit fc61e2bf6cf0c9a3e3f0626fda6626165794c9a3
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: expose NVE firmware version and hardware info

This commit exposes NVE hardware IP info, ring counts, codec limits, and
firmware versions through the INFO ioctl and the amdgpu_firmware_info
debugfs file.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_kms.c
> index d540ed1f365ef..641fc23b623c8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c

[ ... ]

> @@ -586,6 +626,28 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *a=
dev,
>  		ib_start_alignment =3D 256;
>  		ib_size_alignment =3D 4;
>  		break;
> +	case AMDGPU_HW_IP_NVE_DEC:
> +	case AMDGPU_HW_IP_NVE_ENC:
> +	case AMDGPU_HW_IP_NVE_JPEG:
> +	case AMDGPU_HW_IP_NVE_VPP:
> +	case AMDGPU_HW_IP_NVE_AES_0:
> +	case AMDGPU_HW_IP_NVE_AES_1:
> +	case AMDGPU_HW_IP_NVE_VPP_ML: {
> +		enum nve_queue_type qtype =3D
> +			amdgpu_nve_get_queue_type(info->query_hw_ip.type);
> +
> +		type =3D AMD_IP_BLOCK_TYPE_NVE;
> +		for (i =3D 0; i < adev->nve.num_inst; i++) {
> +			for (j =3D 0; j < adev->nve.inst[i].num_rings; j++)
> +				if (qtype =3D=3D j &&
> +				    adev->nve.inst[i].ring[j].sched.ready &&
> +				    !adev->nve.inst[i].ring[j].no_user_submission)
> +					++num_rings;
> +		}
> +		ib_start_alignment =3D 256;
> +		ib_size_alignment =3D 64;
> +		break;
> +	}
>  	default:
>  		return -EINVAL;
>  	}

[Severity: Medium]
Can this report available_rings as 0 while the GPU is runtime-suspended
or resetting?

DRM_IOCTL_AMDGPU_INFO is listed in amdgpu_ioctls_skip_resume[], and
AMDGPU_INFO_HW_IP_INFO does not take a runtime PM reference or
synchronize with GPU reset.  Unlike VCN and JPEG rings, NVE clears
sched.ready during runtime suspend (via nve_v0_5_suspend()) and reset:

drivers/gpu/drm/amd/amdgpu/nve_v0_5.c:nve_v0_5_hw_fini() {
    ...
	for (int j =3D 0; j < NVE_QUEUE_TYPE__MAX; ++j) {
		if (nve_v0_5_queue_active(j))
			vinst->ring[j].sched.ready =3D false;
	}
    ...
}

Because amdgpu_driver_open_kms() drops its runtime PM reference before
returning, a client querying AMDGPU_INFO_HW_IP_INFO after autosuspend
will see sched.ready as false and get available_rings =3D 0, causing
userspace media stacks to treat NVE acceleration as unavailable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183129.3936=
196-1-ruijing.dong@amd.com?part=3D9
