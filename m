Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467C1606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha1OUARO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF2DC10F7AC;
	Mon, 14 Dec 2026 16:21:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0CF910F7D7
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:21:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D018644871;
 Mon, 14 Dec 2026 16:21:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7B01F0156E;
 Mon, 14 Dec 2026 16:21:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797265290;
 bh=z6wNeV5PDMVwRcBAJLlWO9hqLcbpeRcx+F+bxPr7Gb0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ha1OUARO4HEsqz2eO/QQNQP86FVa3pmRKNseSVzPcnLWUXLNjRLwexhONXMk3fB2I
 iHpQo8RCqo1TVNnIi9JU8B7N2ivQzhxfl3Elbeaw0fZKxCgMeeM1lt1UOxYrg6mrc4
 Uw4WeXJa7b/tgX0tbgLCxSBANPYQCB4/DK7lIkp6mgEkzmpQODZvm6sfOtR2uyDKH5
 UCUeCIc/9ZsKf2H42cLdcYl9hMt+nlVbpReCs3RIEyPi8WPx/iBTU2isD7rVGR7+9t
 zT8NeV87kgIBECG1mUJvtZ0ADGMiwU0wd0qALRA2pwiotBzJvUnPiBvBpZ2ikt73Lm
 H0jvaKC2GH+lA==
Message-ID: <sashiko-outbox-268990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] drm/amdgpu/sdma7: don't access registers in MQD setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214160949.11959-5-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
 <20261214160949.11959-5-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:21:30 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for sdma_v7_0_mqd_init()
  register read fix
--

commit f9da5c1543e611df30dbdcc1e99ba0d070650c6e
Author: Alex Deucher <alexander.deucher@amd.com>

> drm/amdgpu/sdma7: don't access registers in MQD setup
>
> No need to read the register state from the hardware, just
> program the settings explicitly.  This could also cause
> problems when gfx is powered off.
>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes an unguarded register read in sdma_v7_0_mqd_init() that can be
reached from mes_userq_mqd_create() while gfx is powered off.  Should this
include:

  Fixes: b412351e91bd ("drm/amdgpu: Add sdma v7_0 ip block support (v7)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.1195=
9-1-alexander.deucher@amd.com?part=3D5
