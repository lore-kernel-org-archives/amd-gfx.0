Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0E3606A334
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc/LGUnN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0708210E596;
	Mon, 14 Dec 2026 16:18:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DF5010E596
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:18:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4113B40BAC;
 Mon, 14 Dec 2026 16:18:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 103CC1F0156E;
 Mon, 14 Dec 2026 16:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797265085;
 bh=cBU0gZgxpI+64W/FGTcuvT2qMuSf9pCP985o2/uv68M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gc/LGUnN15qhpkuqayzjl/EHg6b7NSkuIoMJtJ84KKeBAHxXXh7RA8VmRv0y5ivaR
 SVELD/5xXTgw7V+hWdm68Zu99U95YY3zgtgiyvVmR6loY4G7i0QFOLHFw0XeZWu4Ne
 SEe9q35tfbxFUImRp8U278iYCLM5QcBBlzrjDRKcyRWkHGAjRFUO3qNKe8+zI1X9Ug
 Zm/F+c/NQexe7JEFVmqmA+YEPEI+DPaiBYv7PKUcYpCNJjIfuB+T4Cbfc1GZhqUxpU
 LKiiUSN+D2QIaz9/nMrQu5zniHII93jjJDTaymIcVYsR0ffMBqt8gBPoIsBhvhRVlv
 mXU1CYrhx4Yug==
Message-ID: <sashiko-outbox-268982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] drm/amdgpu/sdma5: don't access registers in MQD setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214160949.11959-2-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
 <20261214160949.11959-2-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:18:04 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: sdma_v5_0_mqd_init() passes 0 to REG_SET_FIELD(),
  wiping tmp
- [Low] drm/amdgpu: sdma_v5_0_mqd_init() drops IB_SWAP_ENABLE on
  big-endian builds
--

commit f73d29d91f28dfd786c158f20b59b7b58eb0324a
Author: Alex Deucher <alexander.deucher@amd.com>

drm/amdgpu/sdma5: don't access registers in MQD setup

This commit replaces hardware register reads in sdma_v5_0_mqd_init() with
explicit field initialization for sdmax_rlcx_rb_wptr_poll_cntl and
sdmax_rlcx_ib_cntl.

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c b/drivers/gpu/drm/amd=
/amdgpu/sdma_v5_0.c
> index b5b347b7b17ec..4693e32d6c02c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c

[ ... ]

> @@ -946,8 +947,10 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *=
adev, void *mqd,
>  	m->sdmax_rlcx_rb_base =3D lower_32_bits(prop->hqd_base_gpu_addr >> 8);
>  	m->sdmax_rlcx_rb_base_hi =3D upper_32_bits(prop->hqd_base_gpu_addr >> 8=
);
> =20
> -	m->sdmax_rlcx_rb_wptr_poll_cntl =3D RREG32(sdma_v5_0_get_reg_offset(ade=
v, 0,
> -						  mmSDMA0_GFX_RB_WPTR_POLL_CNTL));
> +	tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY, 0x300=
);
> +	tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POLL_COUN=
T, 0x40);
> +	tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, F32_POLL_ENABLE,=
 1);
> +	m->sdmax_rlcx_rb_wptr_poll_cntl =3D tmp;

[Severity: Medium]
Should the third REG_SET_FIELD() call pass tmp instead of 0?  Passing 0
wipes out the FREQUENCY and IDLE_POLL_COUNT fields just set in tmp,
leaving both cleared to 0 in m->sdmax_rlcx_rb_wptr_poll_cntl and
misconfiguring SDMA WPTR polling cadence and idle poll thresholds.

[ ... ]

> @@ -957,8 +960,9 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *a=
dev, void *mqd,
>  	m->sdmax_rlcx_rb_rptr_addr_lo =3D lower_32_bits(wb_gpu_addr);
>  	m->sdmax_rlcx_rb_rptr_addr_hi =3D upper_32_bits(wb_gpu_addr);
> =20
> -	m->sdmax_rlcx_ib_cntl =3D RREG32(sdma_v5_0_get_reg_offset(adev, 0,
> -							mmSDMA0_GFX_IB_CNTL));
> +	tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
> +	tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, 1);
> +	m->sdmax_rlcx_ib_cntl =3D tmp;

[Severity: Low]
Does this drop IB_SWAP_ENABLE on big-endian builds?  Previously
sdma_v5_0_mqd_init() read mmSDMA0_GFX_IB_CNTL, which
sdma_v5_0_gfx_resume_instance() configures with IB_SWAP_ENABLE under
#ifdef __BIG_ENDIAN.

Without setting IB_SWAP_ENABLE here, indirect buffer dwords fetched for
SDMA v5.0 MQD queues will not be byte-swapped on big-endian kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.1195=
9-1-alexander.deucher@amd.com?part=3D2
