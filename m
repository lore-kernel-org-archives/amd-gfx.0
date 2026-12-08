Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D4C606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 18:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDNapIPZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73B5410E064;
	Tue,  8 Dec 2026 18:07:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 857D410E064
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 18:07:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 415A6408D8;
 Tue,  8 Dec 2026 18:07:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FE01F0092B;
 Tue,  8 Dec 2026 18:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753242;
 bh=zHMLvFbpeDkSQOqrABL4JnurISs7dIzzMwsTLyjreQM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FDNapIPZDiuxRNwJUFGE9pMOjolTUiQcq9oHQBqIcfpIJi7ckwqfrnl1seb6Hp9oh
 s/+PM/7NHVKUYemoEhYmlrvS0EGW4+dJf0c5ANhEDxK5kbCbiGVTneiAFjlrnFhMJH
 I0imlQBGanTdoGBJwc8OoCsq0IUXPv/yuE4pjZd6DMjDuxt9fMI2fgcxSotf5F1IJY
 YWqGBHkS7ZklNaJr6nydJoGtZPcWhQP3tBtkTBVrNXLaFpb8+Jo+X6QdUMs8shc7jK
 UpaelX8nCSCleA6fqH2xr126Djt0qdd2Kg6F9jYU9Eow/lMVZjsnYh1/+1VQ7Qb+jC
 rexInul/YQNuA==
Message-ID: <sashiko-outbox-257220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] drm/amdgpu/sdma5: don't access registers in MQD setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208174002.1861453-2-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
 <20261208174002.1861453-2-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:07:21 +0000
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
- [Medium] drm/amdgpu: sdma_v5_0_mqd_init() drops F32_POLL_ENABLE and
  golden FREQUENCY
--

commit 118cf66eb995f421cda27733b203067e82d0a027
Author: Alex Deucher <alexander.deucher@amd.com>

drm/amdgpu/sdma5: don't access registers in MQD setup

This commit replaces the hardware register reads in sdma_v5_0_mqd_init()
with explicit field programming for sdmax_rlcx_rb_wptr_poll_cntl and
sdmax_rlcx_ib_cntl.

> diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c b/drivers/gpu/drm/amd=
/amdgpu/sdma_v5_0.c
> index b5b347b7b17ec..00298d3174f6e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c

[ ... ]

> @@ -946,8 +947,9 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *a=
dev, void *mqd,
>  	m->sdmax_rlcx_rb_base =3D lower_32_bits(prop->hqd_base_gpu_addr >> 8);
>  	m->sdmax_rlcx_rb_base_hi =3D upper_32_bits(prop->hqd_base_gpu_addr >> 8=
);
> =20
> -	m->sdmax_rlcx_rb_wptr_poll_cntl =3D RREG32(sdma_v5_0_get_reg_offset(ade=
v, 0,
> -						  mmSDMA0_GFX_RB_WPTR_POLL_CNTL));
> +	tmp =3D REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY, 0x100=
);
> +	tmp =3D REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POLL_COUN=
T, 0x40);
> +	m->sdmax_rlcx_rb_wptr_poll_cntl =3D tmp;

[Severity: Medium]
Does leaving F32_POLL_ENABLE cleared here break doorbell-mode queues
waking from gfxoff?

Previously, sdma_v5_0_mqd_init() read mmSDMA0_GFX_RB_WPTR_POLL_CNTL,
which sdma_v5_0_gfx_resume_instance() programs with F32_POLL_ENABLE =3D 1.
Without it, doorbell writes can miss waking the engine from gfxoff and
stall the queue.

The SDMA 5.0 golden tables (such as golden_settings_sdma_5) also set
mmSDMA0_GFX_RB_WPTR_POLL_CNTL to 0x00403000 (FREQUENCY =3D 0x300,
IDLE_POLL_COUNT =3D 0x40), so programming FREQUENCY to 0x100 reverts it
to the reset default.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174002.1861=
453-1-alexander.deucher@amd.com?part=3D2
