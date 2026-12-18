Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12CE606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiNcuLpe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 305F610E78A;
	Fri, 18 Dec 2026 18:37:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3835E10E78A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:37:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CDF76448B0;
 Fri, 18 Dec 2026 18:37:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6E71F000DA;
 Fri, 18 Dec 2026 18:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619020;
 bh=sDwCDv0xBlZfYRQSJfQ9I7J07rArSilYU+yNM6hwoaA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KiNcuLpegcmqc1kMZnjmv9P98xNlcUnDvJpW986BChXWvHz85rxayoYvBrajlzpzA
 qCwmu/ME76j6PYESatnjhfdGwUxBfpdF0dYqqF9/fK9U/IiRH0EnPpy7Jsebkd+38L
 J8282kUhfn0lkmFmOc/kck0bVqVe75uVuDl2i1oYYu2509iOjvhB+N97Bcc0rFZZ29
 RbrTLm0tJAfFrEvl3kvtnMRM8K+Ab/rmPPupiE/5keOxK17zqMq+aiMggiiRUrKInV
 PhmyppXS5EadyLZUalwiAUTBkhHBFTplTV1etKstqoeulWw6sWvhZmISSqB0nljlKD
 bNmmX4ajqAuzQ==
Message-ID: <sashiko-outbox-278401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/amdgpu: Report MES ring wait timeouts for
 mes_v13_0
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182717.1352001-2-alexander.deucher@amd.com>
References: <20261218182717.1352001-1-alexander.deucher@amd.com>
 <20261218182717.1352001-2-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:37:00 +0000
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
- [Low] drm/amdgpu: missing Fixes trailer for mes_v13_0 timeout bug fix
--

commit b06c718c715974d14843673e4946bf46e6d5fefd
Author: Dusica.Milinkovic <Dusica.Milinkovic@amd.com>

> drm/amdgpu: Report MES ring wait timeouts for mes_v13_0
>
> Return -ETIMEDOUT when the fence wait before submission expires instead
> of reporting success without submitting the packet
>
> Signed-off-by: Dusica.Milinkovic <Dusica.Milinkovic@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes a timeout bug in mes_v13_0_submit_pkt_and_poll_completion()
introduced when the mes v13 IP block was added.  Should this include:

  Fixes: 25f395b13722 ("drm/amdgpu: add mes v13 ip block")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182717.1352=
001-1-alexander.deucher@amd.com?part=3D2
