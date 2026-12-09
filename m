Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E94606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0MEnmPW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98240112638;
	Wed,  9 Dec 2026 19:46:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AF86112636
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:46:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 139A240A71;
 Wed,  9 Dec 2026 19:46:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D68DE1F0092B;
 Wed,  9 Dec 2026 19:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845563;
 bh=Xd9WKLnsOwzk6gmO2GCny+3Qxp/PEwE4ByTg/SYX4Wk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=c0MEnmPWa8rGSFvVzUpYdTZMBaaeGdTRUXO9xCRYSMH13fAPxH9+a/Y8NI0DjhaZQ
 P8jjotWbgbGoqaHhVorUZUyguSCvVaPfq4K/0XzUrPi6nt2gZor5a5UpVY7Tj+2gfI
 q8z4R5vHO9F2rzfTXg11QLIaVim0uHljPFPSTN09sSz/Jzm0vp09BatQeRSM0M7gy2
 1KAA98xhxNPl3eZY5eD0tlN6c165eNlROkzXPraOF5STlWpt7OTp6l/QFmfa/TK8R3
 g/zWZsE070Z5h4n1oxkmL/4mAnGX3xbajdpxFhOBsqkvgDnTZ90M6Ir/odFCNEzMsF
 c8g0LM6GieYxw==
Message-ID: <sashiko-outbox-259544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 45/52] drm/amd/display: Force disable DCN6 DPP cursor on
 plane reset
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-46-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-46-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:46:01 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for commit 7f7d7ea1fa51
--

commit 8bf4b4534e0f2a9f6c0092856d3b29c234cb6a7b
Author: Ivan Lipski <ivan.lipski@amd.com>

> drm/amd/display: Force disable DCN6 DPP cursor on plane reset
>
> [Why]
> On DCN6 CUR0_ENABLE survives while dpp_reset() zeroes the cursor cache.
> The next cursor disable then sees no change and is skipped, leaving the
> cursor on.
>
> [How]
> Clear CUR0_ENABLE in dcn6_dpp_reset() so HW matches the cache.
>
> Cc: Alvin Lee <alvin.lee2@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This looks like a bug fix for DCN6 DPP cursor reset.  Should this include:

  Fixes: 7f7d7ea1fa51 ("drm/amd/display: Add new sources for DCN6")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D45
