Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AD4606A326
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 03:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kn77jp5V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AB6010EDF8;
	Wed, 16 Dec 2026 03:21:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD35710EDF8
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 03:21:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7605A62095;
 Wed, 16 Dec 2026 03:21:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170FF1F00936;
 Wed, 16 Dec 2026 03:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797391268;
 bh=3A327bYMCJXdPtNxX9kvpXMtCHuapLSUeBqZoTdvsp4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Kn77jp5VPN4BpATvK2Vf0/hLpjVv2Igw5P9hlzshZ+BlKdsQcx5G8qiK/ZHZEwAHi
 A47fE3B9jl5BpH1rzItm34tksPd9IEcla3YMTUK1Cfm9M9AA/nE/VWDW599KPr2rAX
 ySLgh+IDN3SINiMh88bjlO1ZqZsmvJHefA8uBMzHeHe4S4HiwT6zb7n9vk60paQblO
 KE9Mns1YtJdHXCnQufOci3mnr5ZnPmm6+ykaHYJb7uhtzau63/5oH4WMca9nqhVtPp
 f+sBlBDHNx/RpZMyHra8rysxoQAiSgKLtJgSRywmQnoX1UKSox2fsvLNAznQQJXxCz
 UYtYFp2JhrATg==
Message-ID: <sashiko-outbox-271949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: only format the runlist dump when debug
 output is enabled
To: "Perry Yuan" <perry.yuan@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216031529.1186457-1-perry.yuan@amd.com>
References: <20261216031529.1186457-1-perry.yuan@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:21:07 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdkfd: missing Fixes trailer for commit c53d678cad30
--

commit 8f4628299c92af9970d0ce65ce871c21dc702afc
Author: Perry Yuan <perry.yuan@amd.com>

> drm/amdkfd: only format the runlist dump when debug output is enabled
>
> Since commit c53d678cad30 ("drm/amdkfd: Clean up debug runlist printing")
> the runlist dump is formatted with scnprintf() on every runlist
> submission, even when the debug message is disabled.
>
> Use print_hex_dump_debug(), which only does the work if the message is
> enabled. The output keeps 8 dwords per line, but the line prefix changes
> from a dword index to a byte offset.
>
> Signed-off-by: Perry Yuan <perry.yuan@amd.com>

[Severity: Low]
This fixes the unconditional scnprintf() formatting regression introduced
by commit c53d678cad30 ("drm/amdkfd: Clean up debug runlist printing"),
which is already mentioned in the commit message.  Should this include:

  Fixes: c53d678cad30 ("drm/amdkfd: Clean up debug runlist printing")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031529.1186=
457-1-perry.yuan@amd.com?part=3D1
