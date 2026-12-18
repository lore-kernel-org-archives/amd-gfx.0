Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F779606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brNBISZZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6FED10E064;
	Fri, 18 Dec 2026 18:48:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D14310F22B
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:48:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EA3AE41138;
 Fri, 18 Dec 2026 18:48:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBBAF1F000D9;
 Fri, 18 Dec 2026 18:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619685;
 bh=mBc73UdNTjqA0MAhmPqHSZ+xVnlSdDfbbLyBqXw2cH0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=brNBISZZ1m26C+jXEV3X5ASg9+sX9r9pP4FURbOR3UCi/+JjL4acjZ4hc/PI9WHbH
 vk7iRopPsGWlAuHMFoT4rY81yA6j2v9VszAyp1TlIuPEWgU6auB+foEYftmT/s3tGl
 onsiqp0XS9dM+4YLQxxjQlMwDDdjkv4X4Jw2vGMS5UX+c3Exw8fz4KpNouMoYGmht4
 1+7rLerjXiLTxoUvU5817BSQPZOxrSfoMaDIzuKWgt/CRlREtn46Xczy1M4+7VVwZJ
 yAaltZhNwan7PJq6cngbMa6XFqAhIthQszEvDHGSwqxSgU4BFLrVHb9GagKIwV4A6X
 Ft/FT2FVNidjw==
Message-ID: <sashiko-outbox-278447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/amdgpu: enable fine-grain clock gating for soc 2.0
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182849.1352355-3-alexander.deucher@amd.com>
References: <20261218182849.1352355-1-alexander.deucher@amd.com>
 <20261218182849.1352355-3-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:48:05 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: enabling GFX_PERF_CLK on soc_v2_0 breaks KFD PMC
  profiling
- [Low] drm/amdgpu: commit message wrongly claims to enable CGLS for soc
  2.0
--

commit 9f4206133fb98952fb9f81d501dd130e830215b7
Author: Kevin Wang <kevin.wang@amd.com>

drm/amdgpu: enable fine-grain clock gating for soc 2.0

This commit adds AMD_CG_SUPPORT_GFX_FGCG, AMD_CG_SUPPORT_REPEATER_FGCG,
and AMD_CG_SUPPORT_GFX_PERF_CLK to adev->cg_flags for GC 13.0.1 and
13.0.4 in soc_v2_0_common_early_init().

> enable CGLS/FGCG/REPEATER_FGCG/GFX_PERF_CLK cg flags for soc 2.0

[Severity: Low]
Is the mention of CGLS accurate here?  AMD_CG_SUPPORT_GFX_CGLS was
already enabled in adev->cg_flags by commit 194410c31c1c ("drm/amdgpu:
enable mgcg/cgcg/cgls for gfx 13"); this patch only replaces the
trailing comma with a bitwise OR to append the three new flags.

> diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c b/drivers/gpu/drm/amd/=
amdgpu/soc_v2_0.c
> index 5126bd45b88f0..8257f18712cbc 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
> @@ -356,7 +356,10 @@ static int soc_v2_0_common_early_init(struct amdgpu_=
ip_block *ip_block)
>  	case IP_VERSION(13, 0, 4):
>  		adev->cg_flags =3D AMD_CG_SUPPORT_GFX_MGCG |
>  			AMD_CG_SUPPORT_GFX_CGCG |
> -			AMD_CG_SUPPORT_GFX_CGLS,
> +			AMD_CG_SUPPORT_GFX_CGLS |
> +			AMD_CG_SUPPORT_GFX_FGCG |
> +			AMD_CG_SUPPORT_REPEATER_FGCG |
> +			AMD_CG_SUPPORT_GFX_PERF_CLK;
>  		adev->pg_flags =3D 0;
>  		adev->external_rev_id =3D adev->rev_id + 0x10;
>  		break;

[Severity: Medium]
Does enabling AMD_CG_SUPPORT_GFX_PERF_CLK without perfmon clock override
support break KFD PMC profiling on GC 13.0.1 and 13.0.4?

With this flag set, gfx_v13_0_update_perf_clk() now gates
RLC_CGTT_MGCG_OVERRIDE.PERFMON_CLOCK_STATE during clock gating init.
However, gfx_v13_0_gfx_funcs does not set .set_perfmon_clk_override, so
amdgpu_gfx_perfmon_clk_override() returns -EOPNOTSUPP.

As a result, dispatch-mode KFD_IOC_PROFILER_PMC requests fail with
-EOPNOTSUPP in kfd_profiler_perfmon_clk(), and device-lock requests
ignore the error and leave the perfmon clock gated so PMC counters read
0 at default DPM auto.

Should gfx_v13_0 and soc_v2_0 wire up .set_perfmon_clk_override,
amdgpu_gfx_perfmon_clk_update(), and adev->gfx.perfmon_clk_mutex (as in
commit 8a2a98891184 ("drm/amdkfd: Force perfmon clock on for profiler
PMC requests")) before enabling this flag?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182849.1352=
355-1-alexander.deucher@amd.com?part=3D3
