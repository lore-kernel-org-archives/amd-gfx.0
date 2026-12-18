Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D8A606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0DL/+Uu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 047DC1139DC;
	Fri, 18 Dec 2026 18:37:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1150F1139E3
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:37:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8A8AE60924;
 Fri, 18 Dec 2026 18:37:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320971F000D9;
 Fri, 18 Dec 2026 18:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619031;
 bh=gx4yX5OLINW+YHOK4CreJ4cpsFKAjg7BMwX1KqaZ0uM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=e0DL/+UuKTYPatd5ggF1pEiEWb7C6gyi1fN+bQR3Bvai0h7hLI4MlFJLOrefNr8Ds
 sSdT8V4zEirJM9lPvdiQiH2bzHPleBa0m01BViYDZ9U2MVHjf9wMDiHy/kr5e2FMxh
 03auADomlUGA/IWLq+tS7PP5ZB3qedvQjFe9GzpnMug3+pVHY99w+p62roSp9vHzSQ
 rxWuaXqH4kZRWd6NVeeLH/8HvUAxgJMAgqFazukLj1LulTdV6nJ4cbHVbI9Or0bfeX
 WLH9AvM+/H12EzN2YMzM3YDWnW7ggelyjrXJRgRCE3MEVjkiNoE+l3O5aoZk/e2cQy
 wopzkmPnPgN8w==
Message-ID: <sashiko-outbox-278402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/amdgpu: use UniRAS handler for gmc v13_0 UMC
 ECC IRQ
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182615.1351840-4-alexander.deucher@amd.com>
References: <20261218182615.1351840-1-alexander.deucher@amd.com>
 <20261218182615.1351840-4-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:37:10 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for gmc v13_0 ECC IRQ fix
--

commit cbb0029ee651c54e89a4fa0e383079e63dc3fc03
Author: Candice Li <candice.li@amd.com>

> drm/amdgpu: use UniRAS handler for gmc v13_0 UMC ECC IRQ
>
> Handle DF UMC ECC interrupts with amdgpu_umc_uniras_process_ecc_irq so
> UniRAS can process memory RAS without legacy umc.ras. Drop the no-op
> ECC .set callback to fix amdgpu_irq_put warnings on unload when UMC is
> enabled in ras_enabled.
>
> Signed-off-by: Candice Li <candice.li@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes the gmc v13_0 ECC IRQ callbacks and unload warnings.  Should
this include:

  Fixes: 41a7a8f5012e ("drm/amdgpu: Add gmc v13_0 support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182615.1351=
840-1-alexander.deucher@amd.com?part=3D4
