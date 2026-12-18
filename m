Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA073606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 05:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxcisvVv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49CC310E48A;
	Fri, 18 Dec 2026 05:38:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32FA510F00C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 05:38:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 08DC760D41;
 Fri, 18 Dec 2026 05:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3D021F000DE;
 Fri, 18 Dec 2026 05:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797572290;
 bh=nHmGiZgvQoGmuOd/LRd1DtP/nSfh2JBvLA2YQfM6KvI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RxcisvVvxB8OY2qXMa9HPGa2zDLmg2oG1vxeBUp/JXR/fyv/cRBViVCdpPVGbQmt6
 7k9VMQbgOeV1IR2QKz+EgDdTE0s9+NoGNPEyzUEExc+RoGylKNK9eUTtzJmZgJDoVo
 bGl6AJt3xqFUL9Cowg8YxWGdxqnMTOxyrCsMnK1uQmQkiNr4Zuwj6wS66YhtyOM0R2
 y2aurYW/Gc9x7FzPI00JGy9zQ/y6yrdvKq5g4zld0OqdFDNd4cqkI7UszF64qCzx+t
 S3gvI1sgvPgrqIgDfx0YJdbFGXTPCw4fNtvVZhqIyCG2lKrl7idLwXpteWzG6OmtEB
 dhaBhlwHy/ggA==
Message-ID: <sashiko-outbox-276772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218051609.2976483-5-ruijing.dong@amd.com>
References: <20261218051609.2976483-1-ruijing.dong@amd.com>
 <20261218051609.2976483-5-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:38:10 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
--

commit 81f5dd8b2ebf44832b0080a601c28fcf848f0eaf
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, firmware
loading path, and NVE hardware IP and ring types.

> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index 894fca0a79cc9..002d85db0258a 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -959,7 +959,15 @@ struct drm_amdgpu_gem_va {
>  #define AMDGPU_HW_IP_VCN_ENC      7
>  #define AMDGPU_HW_IP_VCN_JPEG     8
>  #define AMDGPU_HW_IP_VPE          9
> -#define AMDGPU_HW_IP_NUM          10
> +#define AMDGPU_HW_IP_NVE          10
> +#define AMDGPU_HW_IP_NVE_DEC      AMDGPU_HW_IP_NVE
> +#define AMDGPU_HW_IP_NVE_JPEG     11
> +#define AMDGPU_HW_IP_NVE_ENC      12
> +#define AMDGPU_HW_IP_NVE_VPP      13
> +#define AMDGPU_HW_IP_NVE_AES_0    14
> +#define AMDGPU_HW_IP_NVE_AES_1    15
> +#define AMDGPU_HW_IP_NVE_VPP_ML   16
> +#define AMDGPU_HW_IP_NUM          17
> =20
>  #define AMDGPU_HW_IP_INSTANCE_MAX_COUNT 1

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push the physically contiguous
allocation of struct amdgpu_xcp_mgr in amdgpu_xcp_mgr_init() to order-6?

struct amdgpu_xcp_mgr embeds MAX_XCP (8) struct amdgpu_xcp entries, each
containing gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX].  Adding seven
HW IP types grows struct amdgpu_xcp_mgr by 87,360 bytes from ~127 KiB
(order-5) to ~215 KiB (order-6, 256 KiB).

Because order-6 is above PAGE_ALLOC_COSTLY_ORDER, kzalloc_obj(*xcp_mgr) is
more likely to stall in reclaim or fail with -ENOMEM under memory
fragmentation during probe, and wastes ~41 KiB per GPU to buddy rounding.

Since struct amdgpu_xcp_mgr only holds host kernel metadata, switching
amdgpu_xcp_mgr_init() and amdgpu_device_fini_sw() to kvzalloc_obj() and
kvfree() would avoid the order-6 contiguous allocation.

Separately, expanding entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM] adds
224 bytes to struct amdgpu_ctx, moving amdgpu_ctx_alloc() from kmalloc-512
to kmalloc-1k across all AMDGPU devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218051609.2976=
483-1-ruijing.dong@amd.com?part=3D4
