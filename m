Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AC7606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 13:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F19xQ4Ng
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C36F10E49C;
	Sun, 27 Dec 2026 13:47:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB8F510E4F3;
 Sun, 27 Dec 2026 13:47:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BCDE544118;
 Sun, 27 Dec 2026 13:47:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F3F1F000D9;
 Sun, 27 Dec 2026 13:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798379257;
 bh=rhj3NEMnRyGAxy2IvAd6CqjD9XUVovGykos1dLzUUKE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F19xQ4NgO0TkuL/IbkmhsoOPATtXZf+aVeOPMuGEKNNtn/tpuml7rP7wu5Xib/FQa
 Cp1q8sZxCJjamzzLulIclhlWFK3eNhqHYZBwrgCTmwBuW+HGmXO2ChaiBMfoDVSYYR
 7nUKWA5OXODtTjJIURZrMMfTLo6HtAnTJ/6SgubNqsPo0SzJ5McVOo7AQY4fK+uWZJ
 I22hkxBTD1tuQokqwEqTftiZp5WnQ9X/ycezm9U673k3IYxaDDdnxOOaCUFVxrnM1X
 PeiSyK3cTW3e+INKFF9KTOMEfg9m9xI9Jr2hQASVrLzTzv1uA3sSf53p3XAkWD4u00
 l5NulIu5GDk+g==
Message-ID: <sashiko-outbox-289593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] drm/amdgpu: Don't cut the scanout position to 13
 bits
To: "Dmitry Bakhmatov" <desmitry@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261227-amdgpu-vrr-flips-v4-3-a89a17af9bf2@gmail.com>
References: <20261227-amdgpu-vrr-flips-v4-0-a89a17af9bf2@gmail.com>
 <20261227-amdgpu-vrr-flips-v4-3-a89a17af9bf2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 13:47:37 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for commit d38ceaf99ed0
--

commit df195f5fe9da031f5171c76bafe03b899d133e2a
Author: Dmitry Bakhmatov <desmitry@gmail.com>

> drm/amdgpu: Don't cut the scanout position to 13 bits
>
> DCN counts the lines with 15 bits, and a frame that VRR stretches can have
> more than 8191 of them: 3840x2160 at 240 Hz has over 11000 at 48 Hz. But
> amdgpu_display_get_crtc_scanoutpos() takes only 13 bits, the width of the
> registers in old versions of DCE. Line 9000 is read as line 808, as if the
> picture was being sent. The vblank counter goes back by one then, and a
> flip that comes too late to end the front porch is not throttled.
>
> All positions come from dm_crtc_get_scanoutpos() now, which packs two
> values of 16 bits. Take all the bits.
>
> Found by sashiko in a review of the first patch of this series. I could
> only compile it: the longest frame of my display has 7680 lines.
>
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>

[Severity: Low]
This fixes the 13-bit scanout position and vblank boundary masking
introduced in amdgpu_display_get_crtc_scanoutpos().  Should this include:

  Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-amdgpu-vrr=
-flips-v4-0-a89a17af9bf2@gmail.com?part=3D3
