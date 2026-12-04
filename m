Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65727606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beZHTouc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2AE9113096;
	Fri,  4 Dec 2026 16:52:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F57D1130C4
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:52:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4364145D0E;
 Fri,  4 Dec 2026 16:52:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EB61F000C2;
 Fri,  4 Dec 2026 16:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796403151;
 bh=WFj+KDD+/xQ/q4IFr1WPYFeHV0LERvYxeRca7mxzM9o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=beZHToucOgaqLxpxsk+VY8JmddGeqMs994wL+9NP0fpkoZTsA12azlvlaR1v5d+7O
 wCRo62ET6KOPXXu0k1hXV37fTgJtm0JVrG8Yke3F072v6lr7toWLxZBag1/shnHnfV
 it1OJVZdLkhmTqcZaiPkgr0quL3vnbfZ5D8gkUBlwQuqUDoeFbVUghbuE0J5djEubB
 AslrTQvCldOopHiETzEG9v765lbDbyeXA9zO0+XNun10wuimEVPYVUZIMpaG+aJmof
 c4WVcvqmlxr7j27/5uxP+WWzaQD8MYbJ3VAv0OWuf5S+hWJWHFfdAJ0oVjt5QlEtVk
 GKhwOoMuYe3pA==
Message-ID: <sashiko-outbox-250240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] drm/amdgpu: fix mutex unlock position for ucode
 loading
To: "Frank Min" <Frank.Min@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261204142408.988734-9-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-9-Frank.Min@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:52:30 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailers for srbm_mutex unlock
  ordering fix
--

commit daa9e4b41815085d7ee15f7c8391275134b52ff7
Author: Frank Min <Frank.Min@amd.com>

> drm/amdgpu: fix mutex unlock position for ucode loading
>
> Reset the GRBM selection before dropping srbm_mutex.
>
> Fix gfx v11.0/v12.0/v12.1 and v13.0.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>

[Severity: Low]
This fixes a locking bug across gfx v11.0, v12.0, v12.1, and v13.0 where
adev->srbm_mutex was unlocked before resetting GRBM_GFX_CNTL.  Should this
include Fixes tags for the introducing commits?

  Fixes: 3d879e81f0f9 ("drm/amdgpu: add init support for GFX11 (v2)")
  Fixes: 52cb80c12e8a ("drm/amdgpu: Add gfx v12_0 ip block support (v6)")
  Fixes: ad5f1ee0a9b0 ("drm/amdgpu: Add initial support for gfx v12_1")
  Fixes: bffef1cc5b3d ("drm/amdgpu: Add gfx v13 ip block")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204142408.9887=
34-1-Frank.Min@amd.com?part=3D9
