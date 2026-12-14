Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6267E606A336
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdaIMaC8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02F1910E84E;
	Mon, 14 Dec 2026 16:23:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14EE610EC06
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:23:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AED994545F;
 Mon, 14 Dec 2026 16:23:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E74C1F01564;
 Mon, 14 Dec 2026 16:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797265407;
 bh=7BvCfxVG7N90b0wbBcEtmNnl1H5J4SHc0Qzu1oZ1M9U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SdaIMaC8vvNXGkqrq6HocULNlrHirYfqPTIEZH0lKKm1Nwd5/X1UXvCDTReSZqJUz
 F6m9NFqmDT94OqijiMIghmFo61grt/OSrE2tWX8nHVEPeEOwA/K1Mm16JHfNiPS8B/
 3NpRflBBvYo39qKQP3fxLOlJp7omDu+vDk1w7UqechKyH+xAVN1WV9uD7790E7W3rc
 7NXbVlls4XNDcr4VYQus9m0rCs62XbF7ZbXETBYEbgO/58Xh+C1N5i7p/8e7beDLne
 3AtuqSP+2leS8fX+DhYQigFyt5JNKcic1RfP2QcbTrbpNBzVOcRAOMGMj9VuuLg/ar
 gSqrulq5zD71g==
Message-ID: <sashiko-outbox-268996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] drm/amdgpu/sdma8: don't access registers in MQD setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214160949.11959-7-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
 <20261214160949.11959-7-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:23:27 +0000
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
- [Low] drm/amdgpu: missing Fixes trailer for sdma_v8_0_mqd_init()
  register read bug
--

commit 91041d38290cb1b65713b889528128f2e708b9d0
Author: Alex Deucher <alexander.deucher@amd.com>

> drm/amdgpu/sdma8: don't access registers in MQD setup
>
> No need to read the register state from the hardware, just
> program the settings explicitly.  This could also cause
> problems when gfx is powered off.
>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This looks like a bug fix for reading regSDMA0_SDMA_QUEUE0_IB_CNTL in
sdma_v8_0_mqd_init() when gfx is powered off.  Should this include:

  Fixes: 461bdf6ca72c ("drm/amdgpu: Add sdma v8 ip block")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.1195=
9-1-alexander.deucher@amd.com?part=3D7
