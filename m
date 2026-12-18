Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55587606A32C
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOoKsewT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB1B710E638;
	Fri, 18 Dec 2026 01:53:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FC5310E638
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:53:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3981343873;
 Fri, 18 Dec 2026 01:53:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8011F000D9;
 Fri, 18 Dec 2026 01:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797558815;
 bh=XU+vMft2l1cfBKdD2Csci16NaJw35xPcCjWnuaKJBJY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UOoKsewTfT5SDhx4puGYTzCt6MLPvaLJoiyDE6Ff/ymHnDelcPzqMIJ2LsPfRIsJa
 8qd0a2nlIt/Le5mY5uTxGiy5fXoQ42TNUz6X8FzboOqH1xAv6Giv2N1brJnqDPwUWc
 5prnAaYSza+c8uSdk1VgqbHf8tcZ9zvuTnxZuGTW+nRikrqdkhxmbNnaFOI3IduKGg
 rGqnTjW06WJ5GkhfTySbkOoTbheaKHYCGc9Z8eenVo09gltnw2xLVWZTFyerHHFwvw
 WdiUpRZj5XvdzHDBlsqt0wM+ygsntVgLuUTYsk1DT65yLvcHQ49Qe1PcTm+G363tL3
 0aq5Zq3DXFcwQ==
Message-ID: <sashiko-outbox-276534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 05/10] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218012158.2695472-6-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
 <20261218012158.2695472-6-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:53:34 +0000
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

commit 85954d61fe9efe5dfbde0c914e4c41736e2bfbaa
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, firmware
loading, debugfs firmware logs, and the NVE hardware IP and ring types,
raising AMDGPU_HW_IP_NUM from 10 to 17.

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
Does raising AMDGPU_HW_IP_NUM to 17 push kzalloc_obj(*xcp_mgr) in
amdgpu_xcp_mgr_init() into an order-6 (256 KiB) physically contiguous
allocation?

struct amdgpu_xcp_mgr embeds 8 struct amdgpu_xcp entries, each holding
gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX].  Adding 7 HW IP types
grows struct amdgpu_xcp_mgr by 87,360 bytes (from ~127 KiB to ~215 KiB),
crossing the 128 KiB boundary to three orders above PAGE_ALLOC_COSTLY_ORDER.

Under physical memory fragmentation (for example during multi-GPU probe),
this increases reclaim stalls and -ENOMEM probe failure risk, and wastes
~41 KiB per XCP-capable GPU to buddy rounding.

Because struct amdgpu_xcp_mgr is host-only metadata, switching
amdgpu_xcp_mgr_init() to kvzalloc_obj() and amdgpu_device_fini_sw() to
kvfree() would avoid the order-6 contiguous allocation.

The same AMDGPU_HW_IP_NUM increase also grows struct amdgpu_ctx from 384
bytes (kmalloc-512) to 608 bytes (kmalloc-1k) via its entities array,
doubling per-context slab memory across all AMDGPU devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218012158.2695=
472-1-ruijing.dong@amd.com?part=3D5
