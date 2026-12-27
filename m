Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C9B606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 19:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqwT0/gh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9210010E3B6;
	Sun, 27 Dec 2026 19:20:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E0FA10E3B6;
 Sun, 27 Dec 2026 19:20:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 065D343E4E;
 Sun, 27 Dec 2026 19:20:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B8A1F000D9;
 Sun, 27 Dec 2026 19:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798399245;
 bh=BFZkpbnoU4Ts8JPPNFArz0GRNAVfwnMz8ZdzT+a8A+g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gqwT0/ghm+Cd2gGL7IjFuI1Kbta9wA0G2MaHEyDPkC5H6jNwL5IUvsdWCK8w3jefc
 g/s8ZoKhKXvdAHaM1uLWgytt0XtFsCyoFORbj4PP19UaN0p4f45iwB5+zFSXBwrc7L
 fmA4YhSwoTabVchgGPib0/7GAnbH4ZnSJz3QsrN6fujb+G875gSpweV4yx7NdSY4Vz
 pGZLHZJeVompj/rSqaybyLCe29iYNBBdHY9oEJ95XbZW55QZoSoq4sONj1n2c0Dtq4
 ghmy+Sviuo7FCL+OG7eR8Y3wEXM5z9PhkF49FKFBGF03q7Iw06yZHpV5pOSdTOCQF/
 XSeB9TwTKFowg==
Message-ID: <sashiko-outbox-289771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: "Gyula Sebok" <gyula.sbk@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227190710.877490-3-gyula.sbk@gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 19:20:45 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: amdgpu_ttm_tt_pde_flags() still sets PTE_SYSTEM
  for doorbells
--

commit ad2016bfa2448a3506eeff69fcec62bab2f27a66
Author: Gyula Sebok <gyula.sbk@gmail.com>

drm/amdgpu: don't set the valid bit for doorbell PTEs

This commit excludes AMDGPU_PL_DOORBELL from the AMDGPU_PTE_VALID check in
amdgpu_ttm_tt_pde_flags() so doorbell BOs mapped into a GPU VM do not get
valid PTEs.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ttm.c
> index cd3ec4fc7a7b2..8743d5399edd6 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1450,11 +1450,12 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *t=
tm, struct ttm_resource *mem)
>  {
>  	uint64_t flags =3D 0;
> =20
> -	/* GDS, GWS and OA offsets are not memory addresses */
> +	/* GDS, GWS, OA and doorbell offsets are not memory addresses */
>  	if (mem && mem->mem_type !=3D TTM_PL_SYSTEM &&
>  	    mem->mem_type !=3D AMDGPU_PL_GDS &&
>  	    mem->mem_type !=3D AMDGPU_PL_GWS &&
> -	    mem->mem_type !=3D AMDGPU_PL_OA)
> +	    mem->mem_type !=3D AMDGPU_PL_OA &&
> +	    mem->mem_type !=3D AMDGPU_PL_DOORBELL)
>  		flags |=3D AMDGPU_PTE_VALID;
> =20
>  	if (mem && (mem->mem_type =3D=3D TTM_PL_TT ||

[Severity: Medium]
Should AMDGPU_PL_DOORBELL also be removed from the AMDGPU_PTE_SYSTEM check
immediately below?

With AMDGPU_PTE_VALID cleared and AMDGPU_PTE_SYSTEM still set, a 2 MiB
doorbell mapping passes AMDGPU_PTE_SYSTEM into amdgpu_gmc_get_vm_pde().
gmc_v12_1_get_vm_pde() expects invalid PDEs to leave AMDGPU_PTE_SYSTEM
clear and adds AMDGPU_PTE_SNOOPED, producing AMDGPU_VM_NORETRY_FLAGS_GFX12.

On pre-Vega10 GPUs, clearing AMDGPU_PTE_VALID also skips the huge-page
descent in amdgpu_vm_ptes_update(), writing AMDGPU_PTE_SYSTEM into a PDE
bit that must remain 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227190710.8774=
90-1-gyula.sbk@gmail.com?part=3D2
