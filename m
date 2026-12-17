Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66AA606A692
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 17:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BceaK3it
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B9DC10E909;
	Thu, 17 Dec 2026 17:09:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FE6C10E909
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 17:08:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5BAB6400E6;
 Thu, 17 Dec 2026 17:08:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFF01F000DB;
 Thu, 17 Dec 2026 17:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797527339;
 bh=0GuNqWbvZ5/g1xXKPDp159zSw/gDblPOwcFpm5RJxxE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BceaK3itpMUyDbNELtfdQOdsuMsB5wPjEfg40ZuPGbpNsl4PXq4TtAiBflK1hfAT5
 XqHCobbjXxRkVv/sAxIbQaS4LaSFUAXU0QvOtSjVARdCWWpViM2VcCgYQzZ5Vp4piR
 lRxoYpqCs/CdmtVcahSMc7GqM6EOoH9uglJJkTnKiLAKLQUJx8KIayY+n2u/4TNy3d
 CwmyqhR4CSidqTuMlHxK4toxQqb9wQqZtDYOEYd//Rr/aQGHBXgtjDclV3dve+o9BL
 mF9BKOAfQ9L12Qa5kXs4suaQJGC3mxgbFeKDG5B2aE2yvRpYOd/8cLssPsIVixResH
 WcRTdN1/AvcqA==
Message-ID: <sashiko-outbox-275736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: give JPEG decode rings their own VM
 invalidation engine
To: "Thong Thai" <thong.thai@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261217165209.1686-1-thong.thai@amd.com>
References: <20261217165209.1686-1-thong.thai@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:08:58 +0000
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
- [High] drm/amdgpu: JPEG VM inv eng guard misses JPEG 4.0.3 and SR-IOV
  VF
- [Low] drm/amdgpu: outdated kernel-doc on shared JPEG VM inv eng
  helpers
--

commit 2a41a36fdaf1ef063cedd09a14f6aa89888b6915
Author: Thong Thai <thong.thai@amd.com>

drm/amdgpu: give JPEG decode rings their own VM invalidation engine

This commit adds a second pass in amdgpu_gmc_allocate_vm_inv_eng() to assign
leftover VM invalidation engines pipe-by-pipe to secondary JPEG decode rings
on multi-AID JPEG 5.0.1 devices.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_gmc.c
> index c3732a61f1c90..b40333f7564fa 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c

[ ... ]

> @@ -705,13 +748,18 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_de=
vice *adev)
>  			continue;
>  		}
> =20
> -		/* All decode rings within one JPEG instance share one VM
> -		 * invalidation engine (no-op unless ring is a JPEG instance's
> -		 * first ring).
> +		/* Each JPEG instance's decode rings initially share the first
> +		 * ring's VM invalidation engine. amdgpu_gmc_alloc_jpeg_inv_eng()
> +		 * assigns separate engines when available.
>  		 */
>  		amdgpu_jpeg_set_shared_inv_eng(adev, ring);
>  	}

[Severity: Low]
Should the kernel-doc on amdgpu_jpeg_is_shared_inv_eng() and
amdgpu_jpeg_set_shared_inv_eng() in amdgpu_jpeg.c be updated to match?

Those comments still state unconditionally that all decode rings in a JPEG
instance share a single VM invalidation engine instead of consuming one per
ring, which no longer holds once amdgpu_gmc_alloc_jpeg_inv_eng() reassigns
secondary pipes.

> =20
> +	/* Give JPEG rings their own engine only where flushes are not serializ=
ed by the semaphore */
> +	if (amdgpu_ip_version(adev, JPEG_HWIP, 0) =3D=3D IP_VERSION(5, 0, 1) &&
> +	    amdgpu_is_multi_aid(adev))
> +		amdgpu_gmc_alloc_jpeg_inv_eng(adev, vm_inv_engs);

[Severity: High]
Does restricting this check to IP_VERSION(5, 0, 1) leave JPEG 4.0.3 and
SR-IOV VF JPEG 5.0.2 sharing an unserialized VM invalidation engine?

On multi-AID JPEG 4.0.3 (GC 9.4.3/9.4.4), gmc_v9_0_use_invalidate_semaphore=
()
returns false and mmhub_v1_8_init() does not set hub->vm_inv_eng0_sem.  Each
AID MMHUB has 15 engines for 4 SDMA, 1 VCN, and 8 JPEG rings, yet pipes 1..7
stay on pipe 0's unserialized engine while 10 spare engines sit unused.

On JPEG 5.0.2 (GC 12.1.0), gmc_v12_1_use_invalidate_semaphore() also returns
false under SR-IOV VF, leaving its 10 decode rings per instance unserialize=
d.
With MES and uni-MES reserving engines 5 and 6, only 13 engines remain per
AID MMHUB for 2 VCN and 20 JPEG rings, so fallback sharing is unsafe there.

Concurrent JPEG decode jobs can overlap on the same REQ/ACK registers, lett=
ing
a ring see another ring's ACK early and run with stale TLB entries or hang.
Should engine sharing depend on whether the MMHUB uses the invalidation
semaphore rather than hardcoding IP_VERSION(5, 0, 1)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217165209.1686=
-1-thong.thai@amd.com?part=3D1
