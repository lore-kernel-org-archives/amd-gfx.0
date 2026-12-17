Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C6F606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPkqEDz9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2125D112DCF;
	Thu, 17 Dec 2026 08:20:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7DA110EA8F
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 08:20:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96FED45971;
 Thu, 17 Dec 2026 08:20:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C871F01565;
 Thu, 17 Dec 2026 08:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495601;
 bh=vDcVgRG4wY45xQJqmbUYTPvOsuIawuS/FCbccBHRhb0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KPkqEDz973XSIOqOP/tbz3UqbwGX3uzm6wA7PPbLMFnr4Vm5OmRCHiwAEbU7Ngewu
 aGcF9AOrYVQASEG8n14aw6JLg7HaOiGpDXGSGOYREnwyl3WtFIavIO2Hj8uCimbaq1
 0hkEe5JwS3tcZwMeOYk6p7Yi9cmgTHOJ9JYmUGfvFiRRcNKXpk2AOKXq7jYDJxHgB2
 4L5dl/pAIq482B1uPfdGUftv+Q2KaItBXNyZYkYsOob9eN0Hqj4lP2bqp6LuGbroCU
 RbN+RW81Dhf8Pw4g5qGPsxMelV0dU4hC5QiuzZJiPo3xFFTR+ap24ALOO1OvkXq8nt
 jnYcQcih2pGNw==
Message-ID: <sashiko-outbox-274769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: Reject userptr BOs in
 amdgpu_cs_find_mapping()
To: Zakaria <zakaria.belkadi@inria.fr>
Cc: amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
References: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:20:00 +0000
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
- [High] drm/amdgpu: unlocked tbo.ttm UAF in amdgpu_cs_find_mapping()
--

commit 0a64123e540df82c8d70769b90060217af82931f
Author: Zakaria Belkadi <zakaria.belkadi@inria.fr>

drm/amdgpu: Reject userptr BOs in amdgpu_cs_find_mapping()

This commit rejects userptr BOs in amdgpu_cs_find_mapping() so rings that
parse or patch their IBs cannot operate on them.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_cs.c
> index 71e2b83faa12b..f142fafb7ff50 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -1850,6 +1850,9 @@ int amdgpu_cs_find_mapping(struct amdgpu_cs_parser =
*parser,
>  	*bo =3D mapping->bo_va->base.bo;
>  	*map =3D mapping;
> =20
> +	if (amdgpu_ttm_tt_is_userptr((*bo)->tbo.ttm))
> +		return -EINVAL;
> +
>  	/* Double check that the BO is reserved by this CS */
>  	if (dma_resv_locking_ctx((*bo)->tbo.base.resv) !=3D drm_exec_ticket(&pa=
rser->exec))
>  		return -EINVAL;

[Severity: High]
Can this cause a use-after-free on (*bo)->tbo.ttm?

At this point only the VM root PD reservation lock is guaranteed to be
held.  If userspace maps a BO with its own dma_resv and references its
GPU VA in an IB without listing it in parser->bo_list, (*bo)->tbo.base.resv
is not locked by this CS.

Another thread holding (*bo)->tbo.base.resv can concurrently move the BO
to VRAM and destroy its ttm_tt while amdgpu_ttm_tt_is_userptr() reads
gtt->userptr:

CPU0                                CPU1
amdgpu_cs_find_mapping()
  ttm =3D (*bo)->tbo.ttm
                                    /* holds (*bo)->tbo.base.resv */
                                    ttm_bo_tt_destroy()
                                      amdgpu_ttm_backend_destroy()
                                        kfree(gtt)
                                      bo->ttm =3D NULL
  amdgpu_ttm_tt_is_userptr(ttm)
    gtt->userptr  <-- use-after-free

This triggers a slab use-after-free read in amdgpu_ttm_tt_is_userptr().
Moving the check after the dma_resv_locking_ctx() check ensures
(*bo)->tbo.base.resv is held before accessing (*bo)->tbo.ttm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216212923.2965=
3-1-zakaria.belkadi@inria.fr?part=3D1
