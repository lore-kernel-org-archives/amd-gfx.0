Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F431606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elwFdRDj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0F0C10E65A;
	Fri, 18 Dec 2026 01:46:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A06C710E65A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:46:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 25BA760145;
 Fri, 18 Dec 2026 01:46:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19BC1F000DC;
 Fri, 18 Dec 2026 01:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797558391;
 bh=JA4+Wv8HkyU4v41B2fiFSadDl+wE9Cusi64PvbmwoZM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=elwFdRDjF+18I5t3V1R4i373A2msR1qifnnlHSCi6IYfKNWMTdFA+x4kDdiuj+x3m
 EMjOeLjEweDgXpJFDfYEULdCSy6jtzjhWZIbx20pas3Kr7qEZ+fn40a3JZrUJmXnN2
 LfkaucY8COyAlZZzTZx95nVVb2kkasK98fq+8M8LuMM/QEfMrfTe+haRkB6FdVXar8
 PPL//jdDCxcjHnJiwg/721WDTY6sHhnAc3Kuw1YuDsbQB6e1UcGE0RHoxF35Lmln1A
 P9ZqzoeNSz5nje02nzFl9+2hhjYA0Lgi4tWn1q4cqNWpoeQHaBREJa9vxV/AUt6YGG
 NUkv9IpL4BVAA==
Message-ID: <sashiko-outbox-276528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 01/10] drm/amdgpu: skip unused entities in
 amdgpu_ctx_fini()
To: "Ruijing Dong" <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218012158.2695472-2-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
 <20261218012158.2695472-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 01:46:31 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: unaddressed maintainer NACK and dead check in
  amdgpu_ctx_fini()
--

commit 7605c63f551bcf7afff45900157bdc9bb8f7b068
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: skip unused entities in amdgpu_ctx_fini()

This commit skips NULL entity slots in amdgpu_ctx_fini() to avoid calling
amdgpu_ctx_fini_entity() and atomic64_add() for unused entities.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_ctx.c
> index 2f03492336956..d0d839b385782 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -421,6 +421,9 @@ void amdgpu_ctx_fini(struct kref *ref)
>  		for (j =3D 0; j < AMDGPU_MAX_ENTITY_NUM; ++j) {
>  			ktime_t spend;
> =20
> +			if (!ctx->entities[i][j])
> +				continue;
> +
>  			spend =3D amdgpu_ctx_fini_entity(adev, ctx->entities[i][j]);
>  			atomic64_add(ktime_to_ns(spend), &mgr->time_spend[i]);
>  		}

[Severity: Low]
As reported by Christian K=C3=B6nig on v13 [1], an atomic add is usually ch=
eaper
than skipping it with a branch, so should this patch be dropped?

Additionally, amdgpu_ctx_fini_entity() is a static helper whose sole caller
is amdgpu_ctx_fini(), so skipping NULL entries here leaves the NULL check
in amdgpu_ctx_fini_entity() as dead code. If this change is kept, that
redundant check should be removed.

[1] https://lore.kernel.org/r/358e0817-f858-4103-995d-74a7813e5f43@amd.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218012158.2695=
472-1-ruijing.dong@amd.com?part=3D1
