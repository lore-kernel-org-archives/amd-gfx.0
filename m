Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966F6606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 15:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8YqW7zq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A79E10EC13;
	Fri,  4 Dec 2026 15:48:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11FEF10EC1E
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 15:47:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C879242AC3;
 Fri,  4 Dec 2026 15:47:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1A71F000CE;
 Fri,  4 Dec 2026 15:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796399276;
 bh=jkQATvWxGDy/5N/M1UoS07aEyJFhYyyNMcps7EuBiNk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=R8YqW7zqXpq5uyP3YJvbKumuQj9pxT70r02I9PudCkUxoZiDvRLXXgTNqlgaAEMny
 2NllHtHcDviCGgx+ahLjr03BqSbbydR6+G+8htuoR8feMTuaW+2g/L7TvWs8lVj3Xo
 lw/atoZe5//MGrCWSPLwBRZduosEDN8Emut1BglI2FgXIoeN9S7tryEk/LisGqEUii
 ggUoxNPmc0UIVa5i4slE04aG+NSffNtQSVXaNY6f4bqIpApqmwQM7Q6B5sSaL43T3C
 QhRmHXU/vUojUgLr3prurD5kCdGKZP6zAC3TiOS/mEMEuvHOsnTFKW7X8mxB9JLmUF
 mZ/cU5N9cH4rA==
Message-ID: <sashiko-outbox-250130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] drm/amdgpu: add lsdma v8 fw loading support
To: "Frank Min" <Frank.Min@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261204142408.988734-5-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-5-Frank.Min@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:47:56 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/amdgpu: struct amdgpu_lsdma fields added after parent
  commit uses them
- [Medium] drm/amdgpu: missing LSDMA firmware header, payload, and ALIGN
  bounds checks
- [Medium] drm/amdgpu: sdma_v8_0_early_init() leaks SDMA fw on LSDMA
  init failure
- [Medium] drm/amdgpu: leak LSDMA firmware on probe failure before
  sdma_v8_0_sw_init()
--

commit 8d33406c65061fd80329c2978329e7275ecae49b
Author: Frank Min <Frank.Min@amd.com>

drm/amdgpu: add lsdma v8 fw loading support

This commit adds LSDMA v8 firmware loading support, including the v1.0
firmware header definition, microcode initialization and teardown helpers,
and PSP/SDMA v8.0 integration.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_lsdma.c
> index 1f83d9b69135b..5d093e25cac6d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c

[ ... ]

> +	hdr =3D (const struct lsdma_firmware_header_v1_0 *)adev->lsdma.fw->data;
> +	switch (le16_to_cpu(hdr->header.header_version_major)) {
> +	case 1:
> +		break;
> +	default:
> +		err =3D -EINVAL;
> +		goto out;
> +	}
> +
> +	adev->lsdma.fw_version =3D le32_to_cpu(hdr->header.ucode_version);
> +	adev->lsdma.feature_version =3D le32_to_cpu(hdr->ucode_feature_version);
> +
> +	if (adev->firmware.load_type =3D=3D AMDGPU_FW_LOAD_PSP) {
> +		info =3D &adev->firmware.ucode[AMDGPU_UCODE_ID_LSDMA];
> +		info->ucode_id =3D AMDGPU_UCODE_ID_LSDMA;
> +		info->fw =3D adev->lsdma.fw;
> +		adev->firmware.fw_size +=3D
> +			ALIGN(le32_to_cpu(hdr->ucode_size_bytes), PAGE_SIZE);
> +	}

[Severity: Medium]
Can a truncated or malformed LSDMA firmware image cause an out-of-bounds
read from fw->data or an out-of-bounds write into fw_buf here?

amdgpu_ucode_validate() only checks fw->size =3D=3D le32_to_cpu(hdr->size_b=
ytes),
so fw->data may be smaller than sizeof(*hdr), and neither this function nor
amdgpu_ucode_init_single_fw() checks that ucode_array_offset_bytes +
ucode_size_bytes fits within fw->size before memcpy().  In addition,
ALIGN(le32_to_cpu(hdr->ucode_size_bytes), PAGE_SIZE) and the addition into
32-bit adev->firmware.fw_size can wrap around, causing
amdgpu_ucode_create_bo() to allocate an undersized firmware BO.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_lsdma.h
> index f0a5eeb3529fb..79ac16e352d71 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h
> @@ -30,6 +30,9 @@ struct amdgpu_lsdma {
>  	struct mutex lock;
>  	const struct amdgpu_lsdma_funcs      *funcs;
>  	uint32_t inst_mask;
> +	const struct firmware *fw;
> +	uint32_t fw_version;
> +	uint32_t feature_version;
>  };

[Severity: High]
Does adding fw, fw_version, and feature_version here break git bisect with
the preceding commit "drm/amdgpu: add lsdma v8 fw query interface"?

That earlier commit already references adev->lsdma.fw_version and
adev->lsdma.feature_version in amdgpu_firmware_info() and adev->lsdma.fw in
amdgpu_debugfs_firmware_info_show(), so the tree fails to build at that
commit.  These struct fields (or this whole commit) should be ordered before
the query interface patch.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd=
/amdgpu/sdma_v8_0.c
> index 58b85fbba2ca3..e39a005b0faf4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
> @@ -1293,6 +1293,12 @@ static int sdma_v8_0_early_init(struct amdgpu_ip_b=
lock *ip_block)
>  		return r;
>  	}
> =20
> +	r =3D amdgpu_lsdma_init_microcode(adev);
> +	if (r) {
> +		DRM_ERROR("Failed to init lsdma firmware!\n");
> +		return r;
> +	}
> +
>  	sdma_v8_0_set_ring_funcs(adev);
>  	amdgpu_sdma_set_vm_pte_scheds(adev, &sdma_v8_0_vm_pte_funcs);
>  	sdma_v8_0_set_irq_funcs(adev);

[Severity: Medium]
Does returning here leak the SDMA firmware loaded just above by
amdgpu_sdma_init_microcode()?

When sdma_v8_0_early_init() fails, status.sw stays false and
amdgpu_device_ip_fini() skips sdma_v8_0_sw_fini(), so
amdgpu_sdma_destroy_inst_ctx(adev, true) never runs to release
adev->sdma.instance[0].fw.

> @@ -1377,6 +1383,7 @@ static int sdma_v8_0_sw_fini(struct amdgpu_ip_block=
 *ip_block)
> =20
>  	amdgpu_sdma_sysfs_reset_mask_fini(adev);
>  	amdgpu_sdma_destroy_inst_ctx(adev, true);
> +	amdgpu_lsdma_fini_microcode(adev);
> =20
>  	if (adev->firmware.load_type =3D=3D AMDGPU_FW_LOAD_DIRECT)
>  		sdma_v8_0_0_free_ucode_buffer(adev);

[Severity: Medium]
Can adev->lsdma.fw be leaked if device probe fails after
sdma_v8_0_early_init() succeeds but before sdma_v8_0_sw_init() completes?

amdgpu_device_ip_init() only sets status.sw after sw_init() returns 0, and
sdma_v8_0_ip_funcs has no early_fini callback, so amdgpu_device_ip_fini()
skips sdma_v8_0_sw_fini() on an earlier probe failure (such as another IP
block's early_init() or an error inside sdma_v8_0_sw_init()).  Moving the
microcode init into sw_init() or providing an early_fini callback would
ensure adev->lsdma.fw is released.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204142408.9887=
34-1-Frank.Min@amd.com?part=3D5
