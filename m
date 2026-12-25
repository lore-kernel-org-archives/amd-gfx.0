Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1775C606A320
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cs5jQrIU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDBD410E594;
	Fri, 25 Dec 2026 09:46:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AD8610E244;
 Fri, 25 Dec 2026 09:46:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51ABE61284;
 Fri, 25 Dec 2026 09:46:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB4B1F000DA;
 Fri, 25 Dec 2026 09:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798191968;
 bh=3OvEenOkT/eOOyf6EVCiZahbRnTHD5S/6oGp4Qr2Lew=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Cs5jQrIUjYxyaehfktW5Jo6kn3dNfgNC/Oe9ND1sjQN8JQB3hgLb7ityVi9bJAb97
 yP2pBgT1BrxIyg12Iu2BTJW8IVIEo6ey95Klo66f8CNH3PfExguh0QAoE7XBww1Ev4
 YufpbaivlZBDLRLnIl/+JNEsU9yS2qL8VFvx4jXd6a2m4qvd5JZA9DPcyKopERnvoY
 Juxw3fy25pg2PgtQcaNL0fFmjHjaZrgCDWP203Sjpe0ICP+uXd11ep+RnT1jBhQcCo
 3FYBmOTtTqnt2EFDQkYw/ZJrzJaA45b+N1XxQ87IuTjxRFo2JAY6sctmj2ALkAZqO5
 5FuM6guGhnpqA==
Message-ID: <sashiko-outbox-288127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: "Gyula Sebok" <gyula.sbk@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225032700.373286-1-gyula.sbk@gmail.com>
References: <20261225032700.373286-1-gyula.sbk@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:46:07 +0000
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
- [Medium] drm/amdgpu: uninterruptible bo_list_mutex lock stalls CS on
  GPU waits
--

commit 28416b410a2358a7f76b32f466d24254443a9adf
Author: Gyula Sebok <gyula.sbk@gmail.com>

drm/amdgpu: bring back the bo list mutex

This commit reintroduces bo_list_mutex in struct amdgpu_bo_list and holds
it from amdgpu_cs_parser_bos() through amdgpu_cs_submit() to serialize
concurrent command submissions sharing a BO list.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd=
/amdgpu/amdgpu_cs.c
> index 8344b5af58229..875027bd72e27 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -910,6 +910,8 @@ static int amdgpu_cs_parser_bos(struct amdgpu_cs_pars=
er *p,
>  	else
>  		list =3D p->bo_list;
> =20
> +	mutex_lock(&list->bo_list_mutex);
> +
>  	/* Get userptr backing pages. If pages are updated after registered
>  	 * in amdgpu_gem_userptr_ioctl(), amdgpu_cs_list_validate() will do
>  	 * amdgpu_ttm_backend_bind() to flush and invalidate new pages

[Severity: Medium]
Should list->bo_list_mutex be acquired interruptibly here?

This mutex is held across the rest of the submission path, including
amdgpu_cs_sync_rings() -> amdgpu_ctx_wait_prev_fence() -> dma_fence_wait(),
where the holder can block on a slow or hung GPU fence.  Previously,
concurrent callers sharing a BO list waited interruptibly in drm_exec.

With mutex_lock(), contending threads now sleep uninterruptibly for the
duration of that wait, blocking signals and risking hung-task warnings.
Using mutex_lock_interruptible() and returning -ERESTARTSYS on -EINTR
would preserve the CS path's interruptibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225032700.3732=
86-1-gyula.sbk@gmail.com?part=3D1
