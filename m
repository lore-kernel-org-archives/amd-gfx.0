Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EBE606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bC846sZy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42C0F10EC7E;
	Wed,  9 Dec 2026 19:39:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1276010EC7E
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:39:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C2B2F43BB7;
 Wed,  9 Dec 2026 19:39:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928641F0092B;
 Wed,  9 Dec 2026 19:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845152;
 bh=iQcOS67Hz8Ix6JyVg8PCFIFk+R3JjsMWZdHNTofsTb8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bC846sZyi3D/AnT3XobSDGgTw+3Zpo60hQsgsboeGQ3fBdl5L8mEeCqE+dGt8lzue
 nuSvT9eWZ84hVbTe9neCC3ITbWKuqXU1RIp+dGWWZptd0R3q1OsvkEc9FR2XPviVzB
 W9AK2Ae1dHOxRlMNyW1nPY9OqIHipcJQutZhc8/0SXE7PtbU32C7tymqdM8z1aUCXE
 +fu4kBKpbBo/y+0i1BuUfHPiyBH2k7IacG+KuRtdxfd2cSWbxkywr0VMu2ivhWMh+V
 6QjLenFztaCaD+yoUOwxKzdhe8fy8oursAKqAEfh8hoy0LQ7qnjeyoT1cQlkBOIKDu
 NN9TN6wRJ6TsQ==
Message-ID: <sashiko-outbox-259517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 41/52] drm/amd/display: Use simple_read_from_buffer() in
 debugfs read handlers
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-42-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-42-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:39:12 +0000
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
- [Low] drm/amd/display: missing Fixes trailers for put_user() read loop
  bug
--

commit e3ebbcf8604345c9bb57d51aa559e7246e669fcf
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Use simple_read_from_buffer() in debugfs read handlers
>
> [why]
> Several debugfs read handlers copy rd_buf + result one byte at a time,
> where result restarts at 0 on every call while *pos advances. A read
> that resumes at a nonzero offset returns the start of the buffer again.
>
> [how]
> Replace the put_user() loops with simple_read_from_buffer(), which
> copies from *pos. The alignment checks and the readable length are
> unchanged.
>
> Found by CodeQL (CERT-C INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes nonzero-offset reads across eleven debugfs handlers.  Should
this include:

  Fixes: f8ac2cf78f27 ("drm/amd/display: Linux set/read lane settings throu=
gh debugfs")
  Fixes: c06e09b76639 ("drm/amd/display: Add DSC parameters logging to debu=
gfs")
  Fixes: cca912e0a6b4 ("drm/amd/display: Add max bpc debugfs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D41
