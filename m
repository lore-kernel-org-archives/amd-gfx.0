Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925D2606A663
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 18:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WezIxvuv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3141310F96F;
	Mon, 21 Dec 2026 18:04:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A06CE10EE36;
 Mon, 21 Dec 2026 18:04:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7119C43E1F;
 Mon, 21 Dec 2026 18:04:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36BAB1F000D9;
 Mon, 21 Dec 2026 18:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797876251;
 bh=ldcJ5KhEHTxuVllHMlg/Oi2x4icr3RB24wEKxPgXg34=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WezIxvuvwXP39lM6gTBOipuiZKO4S5e6iy3SEAcwj3HSu9EowtPEZ11auuANm3Sdw
 oNz6VtnQEQYlxYw8hwY+glWZ7lULNWsnJE3gYi0ThdfiBB7Hp2prHfHy2xzwwQAkM/
 47NmZ+1oUrnp98g3vsR0rn7Oai95JMJeOzZypPA8jQPQveH8cm8y08njRPBg5fdMP/
 lQhhGIqUtFwoHMaEBbw+j3DWEElwDzuBEv1R6js7ezACAJdwU4oNzwBmoCsCWrOKoz
 Z/gYeXhdW72iYKe1kbudJXSpTTe9iFaW7QgznWsVgS18mbiAeeHUA7uLkepaL3XoUy
 CM2foHsc6M19A==
Message-ID: <sashiko-outbox-282254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amdgpu/vm: Use init PTE flags in
 amdgpu_vm_handle_fault()
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-225-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-225-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:04:10 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: missing GFX12.0 init_pte_flags prerequisite in
  stable backport
--

commit 79a2f83f72630aa58e62b65bc7b3147d6b3da6c7
Author: Timur Krist=C3=B3f <timur.kristof@gmail.com>

drm/amdgpu/vm: Use init PTE flags in amdgpu_vm_handle_fault()

This commit ORs adev->gmc.init_pte_flags into the PTE flags in
amdgpu_vm_handle_fault() so that GFX12 leaf PTEs include AMDGPU_PTE_IS_PTE
during retry fault handling.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_vm.c
> index ce3fe16d4224d..0ce18161baa9e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -3082,7 +3082,8 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *a=
dev, u32 pasid,
>  	}
> =20
>  	addr /=3D AMDGPU_GPU_PAGE_SIZE;
> -	flags =3D AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED |
> +	flags =3D adev->gmc.init_pte_flags |
> +		AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED |
>  		AMDGPU_PTE_SYSTEM;

[Severity: Medium]
Is this backport missing the companion commit that sets
adev->gmc.init_pte_flags on GFX12.0?

In this tree, gmc_v12_0_early_init() only sets adev->gmc.init_pte_flags for
IP_VERSION(12, 1, 0), leaving it 0 on GFX12.0.  With amdgpu.noretry=3D0 on
GFX12.0, non-compute fault PTEs still omit AMDGPU_PTE_IS_PTE, leaving retry
faults unresolved and causing stuck GPU clients or fault storms.

Meanwhile, on GFX12.1 (the only ASIC with non-zero init_pte_flags in this
tree), commit 83a6cd7017cd ("drm/amdgpu: Disable XNACK retry on GFX12.1")
already forces gmc->noretry =3D 1.

Backporting the companion upstream commit that initializes
adev->gmc.init_pte_flags for GFX12.0 in gmc_v12_0_early_init() alongside
this patch would make the fix take effect on GFX12.0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-225-sashal@kernel.org?part=3D1
