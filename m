Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4DF606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8BfJ3OS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8696A10EB38;
	Sun, 13 Dec 2026 20:41:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 304F510EB38
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:41:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DD1CA43EF5;
 Sun, 13 Dec 2026 20:41:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA471F00936;
 Sun, 13 Dec 2026 20:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194473;
 bh=mMehJrgVH7VP+V48zlur+bejV+FBvGTeY44OiFDQ1Bk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=H8BfJ3OSvRuuWv+E5V9hx72oDCXMSNthLl/Ic3TZ9t9gpOdnQXsfxAZE9HLz8/+Wg
 vCYT5Ycniasktplk9SMPT2TOVHBVXQ3X98jG5yXQWSHLtlbQhauezWTjTYGdrMTy95
 EDOmSIyT2Uc2qIgLEIM+JUyUn+sXwc551PONLL1vHdZ1eOKTO5NoA+GL0laQo+w4mF
 B9pif++g6aN77ttJY9NpK0Uy6MuZ+2nl19F2aDOMKRmr6xoA2x+VU19wWe/DNQxHfA
 LWRLDGh9w+zLTjEmUaEJvpMCCsSvvpZgupKcpJW1fe5J62765HMbQnqAV6wGpidLLo
 M4hX876KlvMKA==
Message-ID: <sashiko-outbox-267231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213202243.2872267-10-ruijing.dong@amd.com>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-10-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:41:13 +0000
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
- [Low] drm/amdgpu: NVE codec and FW queries ignore IP block validity
--

commit 5b64eb6a407170dea85a521e32d284d96294ef49
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: expose NVE firmware version and hardware info

This commit exposes NVE hardware info, firmware versions, and video codec
capabilities through the AMDGPU_INFO ioctl and the amdgpu_firmware_info
debugfs file.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc21.c b/drivers/gpu/drm/amd/amd=
gpu/soc21.c
> index 8b8847c30d51c..afa4ccb08d64e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc21.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc21.c
> @@ -166,10 +166,46 @@ static const struct amdgpu_video_codecs vcn_5_3_0_v=
ideo_codecs_decode_vcn0 =3D {
[ ... ]
>  static int soc21_query_video_codecs(struct amdgpu_device *adev, bool enc=
ode,
>  				 const struct amdgpu_video_codecs **codecs)
>  {
> +	if (adev->nve.num_inst) {
> +		switch (amdgpu_ip_version(adev, NVE_HWIP, 0)) {
> +		case IP_VERSION(0, 5, 0):
> +		case IP_VERSION(0, 5, 1):
> +			*codecs =3D encode ? &nve_v0_5_video_codecs_encode
> +					 : &nve_v0_5_video_codecs_decode;
> +			return 0;
> +		default:
> +			break;
> +		}
> +	}

[Severity: Low]
Should this check amdgpu_device_ip_is_valid(adev, AMD_IP_BLOCK_TYPE_NVE)
rather than only testing adev->nve.num_inst?

amdgpu_discovery_reg_base_init() populates adev->nve.num_inst before
amdgpu_device_ip_early_init() evaluates amdgpu_ip_block_mask.  When NVE is
disabled via amdgpu.ip_block_mask, status.valid is cleared and
nve_v0_5_early_init() is skipped, leaving adev->nve.num_inst non-zero.

As a result, AMDGPU_INFO_VIDEO_CAPS still advertises NVE decode and encode
codecs while AMDGPU_INFO_HW_IP_INFO and AMDGPU_INFO_HW_IP_COUNT report the
block as absent.

The same adev->nve.num_inst check in amdgpu_firmware_info() and
amdgpu_debugfs_firmware_info_show() also reports zeroed NVE firmware versio=
ns
instead of returning -EINVAL or omitting NVE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213202243.2872=
267-1-ruijing.dong@amd.com?part=3D9
