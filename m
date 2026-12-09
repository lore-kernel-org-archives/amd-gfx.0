Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9014C606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 17:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG48fcPp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34E001124FD;
	Wed,  9 Dec 2026 17:30:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C0C410E8AC
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 17:30:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C963A4335B;
 Wed,  9 Dec 2026 17:30:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995D71F00A04;
 Wed,  9 Dec 2026 17:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796837420;
 bh=uUh8HbGnIf12bjtSRtYGtzegPoZ49YCmhHzIL8U2xXI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aG48fcPp+AjVQWMeZsWySw4+vDXKExotUHGj5GDv1HrxdyqEcspdbe27xb8larDvY
 vZGesvMPaoM0uV7pRnWp9hZ97ghVPb1wu3Lgna3/arK5lD1HKpTxdR/uWVZKlXp+Kg
 m1Oq1deUhmhzz5OXoyad/xQLHNeYQ8opzF+MqhQrBnUjl3Peaxm/rKE+PjHwtywe+c
 NJKjI9jKw7rvXtvSrr+aZ+p/cabd4ZpWAzmTBUPpyjL04AzR7MWj4BcY+lbIJi/NoH
 LsIG1y9tgOSKjKSfbfwRuCl8SAzZaAc7MNcvl9tA8P/OdW6ewf/MNWWH6lf7njs7ZU
 Yv3z4YFSrkhHA==
Message-ID: <sashiko-outbox-259278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/7] drm/amdgpu: Move amdgpu_ttm_tt_is_userptr()
 under conditional compilation
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209171337.57970-3-tvrtko.ursulin@igalia.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
 <20261209171337.57970-3-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:30:20 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: commit message contradicts new CONFIG_HMM_MIRROR
  guards
--

commit 53f740ee93ef5e1767f3b1b2280092149f13b367
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

drm/amdgpu: Move amdgpu_ttm_tt_is_userptr() under conditional compilation

This commit guards amdgpu_ttm_tt_is_userptr() with CONFIG_HMM_MIRROR and
provides an inline false stub when it is disabled.

> If userptr support is not compiled in there is no point to emit an out of
> line function and respective calls which always returns false. Move the
> declaration and implementation to the the already present conditional blo=
cks.

[Severity: Low]
Should this commit message be updated to match the v2 change to
CONFIG_HMM_MIRROR?

The v2 diff wraps amdgpu_ttm_tt_is_userptr() in new CONFIG_HMM_MIRROR
blocks in amdgpu_ttm.c and amdgpu_ttm.h rather than moving it into the
existing CONFIG_DRM_AMDGPU_USERPTR blocks.  Because the v2 note after ---
is stripped on apply, the commit log would still describe the v1 change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209171337.5797=
0-1-tvrtko.ursulin@igalia.com?part=3D2
