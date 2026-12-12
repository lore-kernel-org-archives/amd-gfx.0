Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CD8606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 12 Dec 2026 16:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMJGAr7m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4643710EE31;
	Sat, 12 Dec 2026 16:44:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183A210EF65;
 Sat, 12 Dec 2026 16:44:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C612E4237A;
 Sat, 12 Dec 2026 16:44:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892A31F00936;
 Sat, 12 Dec 2026 16:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797093846;
 bh=vtymVC6tm3+gTRC8eStEDAwI967RHHwq4BlihwrZJI0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mMJGAr7mIO3aCsb+RcBF+7jxVSorxFaW5lCjj7cMSprImUNHfWP43qMd4knhQLxIB
 Y20sJeUxXAmNnxFjYfRgVCLzIwxMGL/rR1tTGAVITun32jhZcu+QOTMKyIVY+LqBRT
 MFNeKe0Rqr1hqyTyO200Qlreki8aZjILPCBKEX5JMaCrxENcNpMd+rbAsBv7pP54zJ
 WFZDmL+/uHWcesNBOBGVyKoFYIQP6DYlaSflkrYBSfi7FXy835vcCpkLG3fn4Awgun
 l5zucK5A0ZZRDO+jaMF/2Je1bYjn4bZ5NFjxwMglOWGwmrBY4WMexvssUDo0DUrJEW
 c/D+lTlOk9v7Q==
Message-ID: <sashiko-outbox-265804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amd/display: stop advertising fp16 on DCE 11.0
To: "Joshua Horne" <hornejd@etsu.edu>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-dce11-64bpp-v1-1-ffb9ccb42dd4@etsu.edu>
References: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
 <20261212-dce11-64bpp-v1-1-ffb9ccb42dd4@etsu.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 16:44:06 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: commit message misattributes XRGB16161616F
  black screen
--

commit c00ea5ece187d4cc72cd23b25f6e8205a147427f
Author: Joshua Horne <hornejd@etsu.edu>

drm/amd/display: stop advertising fp16 on DCE 11.0

This commit clears the fp16 pixel format capability in the DCE 11.0
plane_cap table so DCE 11.0 no longer advertises fp16 support.

> Carrizo (DCE 11.0) scans out fp16 framebuffers with wrong colors. On an
> eDP panel, a color-bar pattern in DRM_FORMAT_XBGR16161616F is shown as
> green and black bars, and a gray ramp below it as stripes; in
> DRM_FORMAT_XRGB16161616F the screen stays black. The same pattern in
> DRM_FORMAT_XRGB8888 is correct, and its per-channel CRTC CRCs differ
> from those of both fp16 formats.
>
> DC programs the plane with GRPH_DEPTH 3, GRPH_FORMAT 0, float prescale
> and the line buffer at 30 bpp.

[Severity: Low]
Is the commit message accurate in attributing the DRM_FORMAT_XRGB16161616F
black screen to DCE 11.0 hardware and claiming DC programs float prescale
for it?

In program_grph_pixel_format() (dce_mem_input.c), sign and floating are
only set for SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F, so
SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F gets fixed-point unsigned prescale
instead of float prescale.

In dce110_prescale_params() (dce110_hwseq.c),
SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F is missing from the switch and
hits the default branch, leaving prescale_params->scale at 0 with prescale
enabled.  That multiplies every channel by zero and produces a black
screen across all DCE generations regardless of DCE 11.0 hardware.

populate_initial_data() in dce_calcs.c also omits
SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F and defaults bytes_per_pixel to 4.
It would be more accurate to drop DRM_FORMAT_XRGB16161616F as DCE 11.0
hardware evidence and scope the float prescale description to
DRM_FORMAT_XBGR16161616F.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dce11-64bp=
p-v1-0-ffb9ccb42dd4@etsu.edu?part=3D1
