Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DC9606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3k65npI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49A1D10E3AF;
	Wed,  9 Dec 2026 21:22:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B735210E3AF
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:22:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A044F41365;
 Wed,  9 Dec 2026 21:22:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 716221F0092B;
 Wed,  9 Dec 2026 21:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796851357;
 bh=Prw637f+JRLYLUkwaUvWPsc1m5yeIm7h5+CUk+wATVk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=K3k65npImuYEjnLO65UB2z07Ih/fGEZ2C8dpl0/Enb5XWIaTyA+vnH8EXVifWXcN+
 DEY7U3cwq2xiXfFGP1QW5/PI9y7DzGqBCj4BGJsD225sOezU4MZdx6VJyX4y4X4wsI
 ya95kC8NUd0B8Nlwcf2AD9hJ6hPxYJJ8ix8/pmRwUbpgog8ynOcOGoN4NLNCbSYhaj
 005ai1GdZM0TSfiP0k28h+S/x04hkwVa2VRzQ5OnQHrmOqvrmeW95fv+8+BkuEO1ks
 5vXAY4QUmSj9g0eCy0L2sbhQHXnZgv8QnQTmQYoUrxnph7JeuRvmusByhGe0aW35oq
 TmwOaigLziKnA==
Message-ID: <sashiko-outbox-259714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209210007.564033-10-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
 <20261209210007.564033-10-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:22:37 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE entries in amdgpu_ip_name[] breaks
  fdinfo
- [Low] drm/amdgpu: AMDGPU_INFO_FW_NVE couples UAPI index to internal
  enum
--

commit 47d74897dc27a764c9e8d3e7f4441bc93be0b6d3
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: expose NVE firmware version and hardware info

This commit exposes NVE hardware IP types, ring and instance counts, IP
discovery version, firmware versions, and video codec capabilities through
the AMDGPU INFO ioctl and firmware debugfs output.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_kms.c
> index d540ed1f365ef..17d176e4aab74 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c

[ ... ]

> @@ -234,6 +243,17 @@ static int amdgpu_firmware_info(struct drm_amdgpu_in=
fo_firmware *fw_info,
>  		fw_info->ver =3D adev->vcn.fw_version;
>  		fw_info->feature =3D 0;
>  		break;
> +	case AMDGPU_INFO_FW_NVE:
> +		if (!adev->nve.num_inst)
> +			return -EINVAL;
> +		if (query_fw->index =3D=3D 0)
> +			fw_info->ver =3D adev->nve.fw_version;
> +		else if (query_fw->index <=3D NVE_SUB_SYSTEM__MAX)
> +			fw_info->ver =3D adev->nve.subsys[query_fw->index - 1].fw_version;
> +		else
> +			return -EINVAL;
> +		fw_info->feature =3D 0;
> +		break;
>  	case AMDGPU_INFO_FW_GMC:
>  		fw_info->ver =3D adev->gmc.fw_version;
>  		fw_info->feature =3D 0;

[Severity: Low]
Should query_fw->index for AMDGPU_INFO_FW_NVE have explicit UAPI constants
instead of indexing directly into adev->nve.subsys[]?

include/uapi/drm/amdgpu_drm.h adds AMDGPU_INFO_FW_NVE without defining or
documenting the index values for the bundle and per-subsystem firmware
versions. Indexing adev->nve.subsys[query_fw->index - 1] couples the UAPI
directly to the kernel-private enum nve_subsystem_type ordering.

Any future reordering or insertion in that enum would silently break
userspace ABI. Defining UAPI constants for the NVE firmware indices and
mapping them via a switch in amdgpu_firmware_info() would decouple the
ABI from the internal enum.

[ ... ]

> @@ -586,6 +606,28 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *a=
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
Are the NVE entries missing from amdgpu_ip_name[] in
drivers/gpu/drm/amd/amdgpu/amdgpu_fdinfo.c?

This exposes AMDGPU_HW_IP_NVE_DEC through AMDGPU_HW_IP_NVE_VPP_ML to
userspace, but those indices in amdgpu_ip_name[] are left NULL.

When a client runs work on an NVE queue, amdgpu_show_fdinfo() passes NULL
to drm_printf() and emits "drm-engine-(null):" lines in
/proc/<pid>/fdinfo/<fd>, collapsing all seven NVE queue types under one
invalid key.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209210007.5640=
33-1-ruijing.dong@amd.com?part=3D9
