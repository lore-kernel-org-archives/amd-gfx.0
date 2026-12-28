Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3985606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 12:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ik7rhmqc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E47B10E103;
	Mon, 28 Dec 2026 12:13:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E28F10E103
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 12:13:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3185060D83;
 Mon, 28 Dec 2026 12:13:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB5221F000D9;
 Mon, 28 Dec 2026 12:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798460028;
 bh=HWBEUtcIzq48cnE+JCrAw8OoN4eSAgkrXWm6/fuKdKk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ik7rhmqcxOelzXY9hRgScyoUjW0hOYdaugXqcMfPYDz4+uicr7hyhSt/sJjWwwPSO
 ncGqD887EYmFHU2opwzGXs7jTKBV11p/NQuIWUYspaOKuaCYIQF65Si8kNoxBCLMnl
 9cn8hVrdeVRxA63eAKNsjDacGX1kRXmOdnCQ7wlSZf7UegTADdpKr33CtWgjHiOsxW
 ng6+0vp/RWmN9vQlHYs2WA9FcAjVzg/vBsTDrdr7zPZlk1Gc1BKsXSoMUcNTgxkQNT
 egqN45gEqg1sXJbwdHa1xBvY1JlNmWTiFbO0NsdhQxevW9j+CZlmdKrf5Ru74Ol2YH
 loCTlQRuJ0ijw==
Message-ID: <sashiko-outbox-290360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amdkfd: Fix hqd_gfx_clean_fault in multi-xcp mode
To: "Amber Lin" <amber.lin@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261228120032.3208755-1-amber.lin@amd.com>
References: <20261228120032.3208755-1-amber.lin@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:13:48 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdkfd: Fixes trailer cites a6332b847187 instead of
  eb5fa6f22cdb
--

commit 9abdde2230e37044528220c37bcaa1ac6da86340
Author: Amber Lin <amber.lin@amd.com>

> drm/amdkfd: Fix hqd_gfx_clean_fault in multi-xcp mode
>
> The GFX9 fault cleaner shader is run for every XCC of the device, no
> matter which KFD node (partition) took the fault. On multi-XCC ASICs
> with multiple compute partitions, the fault cleaner shader should only
> run on XCCs owned by the KFD node who took the fault.
>
> Pass the node's xcc_mask through hqd_gfx_clean_fault() and clean only
> those XCCs.
>
> Fixes: a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")
>
> Signed-off-by: Amber Lin <amber.lin@amd.com>

[Severity: Low]
Should the Fixes tag point to eb5fa6f22cdb ("drm/amdgpu: Run shader
cleaner on all XCCs on faults") instead?

Commit a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")
only enabled fault cleaning on single-XCC GFX 9.4.2 and submitted to
compute_ring[0]; the device-wide loop over adev->gfx.xcc_mask in
gfx_v9_clean_shaders() was introduced by the later commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228120032.3208=
755-1-amber.lin@amd.com?part=3D1
