Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10079606A322
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 04:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5NSCNLj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A454F10E547;
	Thu, 17 Dec 2026 04:14:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2576B10E547
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 04:14:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C26ED44DC6;
 Thu, 17 Dec 2026 04:14:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931291F00936;
 Thu, 17 Dec 2026 04:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797480860;
 bh=gzld2oVz+AOWLS/RdeCkNnnyXZdxm5VQzsop4yiA0b8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S5NSCNLj548A0lU+QyOvN6+12USROmfvjyfZnqsqbBLjmng4nV/Siw+9N4x/bpib+
 5zD77198K8BYJHVnMScdjYHhLHKNDJW8T872jOJw4dn9mEoFdZNuLjNOIxW5RG81HW
 kuv3CyWCTpJzyO6DAhg77XoT8v4+rD5KwxL6p6hU4oYTic74j7vsx3R+NtUoxA7Oby
 qLtdcId0p5WVzJr00s2r7R5AlLhCEbCKbd/mCoOMS+yBnmQ8MXi5s4iF2+dsNckMjk
 fQA1C5uI7Pns4XOupxc/5BeRhy+aAd+e3jWVHzJt38goxXaiAqAnNhg+XaanBgeMOz
 Wp0B/edx4ZI+w==
Message-ID: <sashiko-outbox-274456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 05/10] drm/amdgpu: add NVE common layer and firmware
 loading
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217035138.1031171-6-ruijing.dong@amd.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
 <20261217035138.1031171-6-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:14:20 +0000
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
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM bump makes xcp_mgr kzalloc
  order-6
--

commit f6adec48cf563573144903c044e09b42a80abb31
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the common NVE helper layer, device-wide NVE state,
firmware bundle loading, debugfs firmware log handling, and the NVE
hardware IP and ring types.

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

[Severity: Medium]
Does raising AMDGPU_HW_IP_NUM from 10 to 17 push the kzalloc_obj() for
struct amdgpu_xcp_mgr in amdgpu_xcp_mgr_init() to an order-6 allocation?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX],
and struct amdgpu_xcp_mgr embeds MAX_XCP (8) of them by value.  Adding 7 IP
types grows struct amdgpu_xcp_mgr by 87,360 bytes (from ~127 KiB to ~215
KiB), pushing it from order-5 to an order-6 (256 KiB) contiguous allocation.

That is three orders above PAGE_ALLOC_COSTLY_ORDER, doubling buddy page
usage per XCP-capable GPU and risking -ENOMEM probe failures under memory
fragmentation (for example during PCI hotplug or module reload).

Since struct amdgpu_xcp_mgr does not need physically contiguous memory,
switching amdgpu_xcp_mgr_init() to kvzalloc_obj() and
amdgpu_device_fini_sw() to kvfree() would avoid the order-6 allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217035138.1031=
171-1-ruijing.dong@amd.com?part=3D5
