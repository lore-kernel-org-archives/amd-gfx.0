Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381DE606A686
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckQg/qRY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8EA510F0CE;
	Mon,  7 Dec 2026 09:16:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32B4310F0DA
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 09:16:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DA5674122A;
 Mon,  7 Dec 2026 09:16:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC78C1F00936;
 Mon,  7 Dec 2026 09:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796634966;
 bh=8WdGREnnc+vhwsSpKraE5Q8OUEU3NBCRmsYJGUb7+Yo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ckQg/qRYFaaFEJ6geUuv705p+atRYF0rpGQr6Lt8//DVuRegC+jdsv02DYjQ1N8fm
 IJnL9GnhVJgNAd8Pvrlgd2WtfCw2s1PPiEiaKu43/ELtYV0tCkiAAI1D6Rby9yBglE
 89wBo7+NMRssFenPKP9Vl+lWkqvS676o4g3oZVUFfZsXYYfnzuvZnYxSY+ha52k0Zo
 EBLAcfZ4+T4oEs4yV4uFyWiZ+xfRbzle6sG3DI2TaAPCohcl87axE1VEcYg4LaLH4A
 f9mMizvbr3hObsiqKxtysl4VcThjfQrR0+yZ3Hwwtc8QwjWfreRBy24HSo4kIJQUsS
 UmucwoIlrII9Q==
Message-ID: <sashiko-outbox-253672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout
To: "Hawking Zhang" <Hawking.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207090034.20991-1-Hawking.Zhang@amd.com>
References: <20261207090034.20991-1-Hawking.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:16:06 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for RLC autoload timeout
  regression
--

commit 2aa971d4f916e08b684f92956973e273d3f9e090
Author: Hawking Zhang <Hawking.Zhang@amd.com>

> drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout
>
> GFX12.1 RLC autoload wait loop discards the return status
> from each XCC. As a result, hardware initialization can
> proceed even if firmware autoload times out on an XCC.
>
> Return the first per-XCC error so the existing hardware
> initialization check aborts before marking GFX powered on.
>
> Signed-off-by: Hawking Zhang <Hawking.Zhang@amd.com>

[Severity: Low]
This fixes the dropped per-XCC error return introduced when multi-XCC
RLC autoload support was added.  Should this include:

  Fixes: 7e40fe89dd9c ("drm/amdgpu: support rlc autoload for muti-xcc")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207090034.2099=
1-1-Hawking.Zhang@amd.com?part=3D1
