Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BFE606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbVlf5FO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE6EF10F798;
	Mon, 14 Dec 2026 16:19:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA37B10F798
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:19:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CAADC62285;
 Mon, 14 Dec 2026 16:19:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AF1B1F01567;
 Mon, 14 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797265181;
 bh=FXV5+kFK9PvU9v0UfXNtKNZh96A5AC2vrQe0zzEmaJo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EbVlf5FORQKrDpGOXD2p/DtyeDUi2N7z7HFQAK6Q727lGSgdg2nMwCUkR69oKAp5M
 I6LOhbOdjQtBcYnnQLPtl43VZ5WD0neqppwAkiFF9H1zW2fARZ4g/pLaQpD8TKLCK0
 navbHiQexNrUhax4kOsQM0gZDWr78DFha6yp8nv9zL3Ko4aTd5NlEBYk7/NUR/bio+
 kTiZTzQmXbbcjiHOkjcork/qtDLMQKpNVIPHyzTYSv3OC+ZaDbO+hJjb6zyFSOF8I1
 Y4MUDbPFWCfRmLc2yRwpBQQ7kKqDBUeJXFUaVOsnw/lPxm10OIw61mtgEv2noIcMoe
 lj6Z4/eq0xXEQ==
Message-ID: <sashiko-outbox-268986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] drm/amdgpu/sdma5.2: don't access registers in MQD
 setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214160949.11959-3-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
 <20261214160949.11959-3-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:19:41 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/amdgpu: sdma_v5_2_mqd_init() clobbers FREQUENCY and
  IDLE_POLL_COUNT
- [Medium] drm/amdgpu: sdma_v5_0_mqd_init() clobbers poll fields and
  uses wrong FREQUENCY
- [Low] drm/amdgpu: sdma_v5_2_mqd_init() drops big-endian IB_SWAP_ENABLE
--

commit 47efd33929d219c51e520df2939bd86c279469cd
Author: Alex Deucher <alexander.deucher@amd.com>

drm/amdgpu/sdma5.2: don't access registers in MQD setup

This commit replaces register reads in sdma_v5_2_mqd_init() with explicit
field programming for sdmax_rlcx_rb_wptr_poll_cntl and
sdmax_rlcx_ib_cntl.

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c b/drivers/gpu/drm/amd=
/amdgpu/sdma_v5_2.c
> index f53f19fff71f7..6095a52d1cffd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c

[ ... ]

> @@ -846,8 +847,10 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *=
adev, void *mqd,
>  	m->sdmax_rlcx_rb_base =3D lower_32_bits(prop->hqd_base_gpu_addr >> 8);
>  	m->sdmax_rlcx_rb_base_hi =3D upper_32_bits(prop->hqd_base_gpu_addr >> 8=
);
> =20
> -	m->sdmax_rlcx_rb_wptr_poll_cntl =3D RREG32(sdma_v5_2_get_reg_offset(ade=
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
Should the third REG_SET_FIELD() pass tmp instead of 0?  Passing 0
overwrites FREQUENCY and IDLE_POLL_COUNT from the previous two lines,
leaving m->sdmax_rlcx_rb_wptr_poll_cntl with only F32_POLL_ENABLE set
(0x00000004 instead of 0x00403004).

[Severity: Medium]
Does sdma_v5_0_mqd_init() in drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
(from commit "drm/amdgpu/sdma5: don't access registers in MQD setup")
have the same REG_SET_FIELD(0, ...) typo for F32_POLL_ENABLE?

It also sets FREQUENCY to 0x300, whereas GC 10.1's
mmSDMA0_RLC0_RB_WPTR_POLL_CNTL_DEFAULT is 0x00401000 (FREQUENCY 0x100).

[ ... ]

> @@ -857,8 +860,9 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *a=
dev, void *mqd,
>  	m->sdmax_rlcx_rb_rptr_addr_lo =3D lower_32_bits(wb_gpu_addr);
>  	m->sdmax_rlcx_rb_rptr_addr_hi =3D upper_32_bits(wb_gpu_addr);
> =20
> -	m->sdmax_rlcx_ib_cntl =3D RREG32(sdma_v5_2_get_reg_offset(adev, 0,
> -							mmSDMA0_GFX_IB_CNTL));
> +	tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
> +	tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, 1);
> +	m->sdmax_rlcx_ib_cntl =3D tmp;

[Severity: Low]
Does this drop IB_SWAP_ENABLE on big-endian hosts?

sdma_v5_2_gfx_resume_instance() sets IB_SWAP_ENABLE in
mmSDMA0_GFX_IB_CNTL under #ifdef __BIG_ENDIAN, which
sdma_v5_2_mqd_init() previously inherited via RREG32; without it,
indirect buffer dwords are not byte-swapped on big-endian systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.1195=
9-1-alexander.deucher@amd.com?part=3D3
