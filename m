Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173F1606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTfmTILY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95C101125FA;
	Wed,  9 Dec 2026 19:29:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33B041125FA
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:29:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 735AE61B68;
 Wed,  9 Dec 2026 19:29:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19FFD1F0092B;
 Wed,  9 Dec 2026 19:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844557;
 bh=u9h66KmRKhMfK+gXfHEVAxoViOOUOd1oyZRJ8nrQETw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UTfmTILYjGu0VvwojExb9t2fg/DDb3hxNxAldp6QbiXSgnCFdtWi+8Xq1/Jdj1U5l
 NkfwLicOhp/gt73SawlKE8XpKK4n6Shfw2M7oruF4gZW/YcOBN1QOYn0sKQoJMDvwk
 z3TBCtNFIilwYTWpf5Erkwu61mcVSI8Fzgv0XnhzxALAOJuuH21w5iDF3KtEn8s2DE
 fe+/gFgs5Ae30mV6ZBXbJER3MTNB9fy3dR3tX/PcswE7tPDNbxPvYNg6w9PtUTpL0G
 vb8+BnideQFCixcBPPF+ueLw5EHd7EjJHNAGVMl44Mw2SQTKopjQfEz6PKYuXXkdqu
 u2Ay5qr8/0Z/w==
Message-ID: <sashiko-outbox-259477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/52] drm/amd/display: skip writeback connectors in
 trigger_hpd_mst_set()
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-6-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-6-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:29:16 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: missing Fixes trailer on trigger_hpd_mst_set()
  bug fix
--

commit 179a9a627023a50981e60576dcd6f87c94e12d96
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: skip writeback connectors in trigger_hpd_mst_set()
>
> [why]
> Both connector walks in trigger_hpd_mst_set() pass every connector to
> to_amdgpu_dm_connector(), a container_of() with no type check. On DCN
> 3.0 and later the list also holds the amdgpu_dm_wb_connector, which is
> smaller than an amdgpu_dm_connector. For it, dc_link reads back as a
> fabricated non-NULL pointer from the embedded drm_encoder, and
> mst_root is read from past the end of the object.
>
> [how]
> Skip DRM_MODE_CONNECTOR_WRITEBACK in both walks, as the other connector
> walks in amdgpu_dm already do, and add the dc_link NULL test that the
> val =3D=3D 1 branch was missing.
>
> Found by CodeQL (CERT-C ARR39-C). The rule reports the container_of()
> itself and will keep reporting it.
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a type-confusion and out-of-bounds read on writeback connectors
and a missing dc_link NULL check in trigger_hpd_mst_set().  Should this
include:

  Fixes: dfc03588cf8c ("drm/amd/display: Initialize writeback connector")
  Fixes: 41efcd3879b1 ("drm/amd/display: Add MST capability to trigger_hotp=
lug interface")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D5
