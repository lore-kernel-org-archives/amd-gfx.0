Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29891606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 18:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob6h6/Qq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAE9810E7C8;
	Tue,  8 Dec 2026 18:08:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F17B10E7C8
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 18:07:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3DD4860221;
 Tue,  8 Dec 2026 18:07:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8AB01F0092B;
 Tue,  8 Dec 2026 18:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753276;
 bh=v5WWNnh17G/TBYizPyLJITGjFBsYttx3uw1aBXH6hPk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ob6h6/QqchahuAs4+yQFRbidtCJa18z/hh5P5HSyjZwXiheAs2aaKcLGy/O+ssoAO
 ZCRWeAWXOFxshU11DyXq3CljiNqlpe7vGNkVGjnBSev7GjsmO+Ce3qrdukJga11olQ
 wI7+Pi5+lKjPZmZaihTwd4uB2u0TX72JE3BawDFDk13oEd/M52JJ8LwPIB9p4yqnoX
 9xV9+Za88M3Zd0QMlE1ctLpkde5LuFUSNMeqnhBQ5fJfsCXsrjYhvvxf06BZzUGcef
 nI+StVdDo7fPo/t+3er+vCHh/P99qcPKtAcI62ol36pysOJ4t46MOI7wwj/Yya7w1A
 ZAFoRwRutWDsQ==
Message-ID: <sashiko-outbox-257221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] drm/amdgpu/sdma5.2: don't access registers in MQD
 setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208174002.1861453-3-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
 <20261208174002.1861453-3-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:07:55 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: sdma_v5_2_mqd_init() drops F32_POLL_ENABLE, uses
  0x100 FREQUENCY
--

commit cee50d036a22495ec12c99fa94a45521373a8907
Author: Alex Deucher <alexander.deucher@amd.com>

drm/amdgpu/sdma5.2: don't access registers in MQD setup

This commit replaces hardware register reads in sdma_v5_2_mqd_init() with
explicit field initialization for m->sdmax_rlcx_rb_wptr_poll_cntl and
m->sdmax_rlcx_ib_cntl.

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c b/drivers/gpu/drm/amd=
/amdgpu/sdma_v5_2.c
> index f53f19fff71f7..8853a7e01991a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_2.c

[ ... ]

> @@ -846,8 +847,9 @@ static int sdma_v5_2_mqd_init(struct amdgpu_device *a=
dev, void *mqd,
>  	m->sdmax_rlcx_rb_base =3D lower_32_bits(prop->hqd_base_gpu_addr >> 8);
>  	m->sdmax_rlcx_rb_base_hi =3D upper_32_bits(prop->hqd_base_gpu_addr >> 8=
);
> =20
> -	m->sdmax_rlcx_rb_wptr_poll_cntl =3D RREG32(sdma_v5_2_get_reg_offset(ade=
v, 0,
> -						  mmSDMA0_GFX_RB_WPTR_POLL_CNTL));
> +	tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY, 0x100=
);
> +	tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POLL_COUN=
T, 0x40);
> +	m->sdmax_rlcx_rb_wptr_poll_cntl =3D tmp;

[Severity: Medium]
Should m->sdmax_rlcx_rb_wptr_poll_cntl also set F32_POLL_ENABLE to 1 and
use 0x300 for FREQUENCY?

Previously sdma_v5_2_mqd_init() read mmSDMA0_GFX_RB_WPTR_POLL_CNTL, where
sdma_v5_2_gfx_resume_instance() sets F32_POLL_ENABLE to 1.  Leaving it
cleared disables firmware write-pointer shadow polling despite doorbell
mode being enabled, risking missed doorbells and stalls across GFXOFF.

Also, mmSDMA0_RLC0_RB_WPTR_POLL_CNTL_DEFAULT on GC 10.3.0 is 0x00403000
(FREQUENCY 0x300, IDLE_POLL_COUNT 0x40), so programming 0x100 shortens the
polling interval by 3x compared to the previous hardware readback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174002.1861=
453-1-alexander.deucher@amd.com?part=3D3
