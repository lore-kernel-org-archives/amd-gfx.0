Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941FB606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aulOsed0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC43310E06F;
	Sun, 20 Dec 2026 11:16:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0198210E06F
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 11:16:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A5E3B44195;
 Sun, 20 Dec 2026 11:16:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777831F000DA;
 Sun, 20 Dec 2026 11:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797765398;
 bh=5cJvBvbeXZQ92c3gjb4PJTRdO6OZhkoVzP+EtvBzPJE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aulOsed0d1uYTgw2/6aikpASzFp3k/prwSp570QOCXvXdTno8EasdUQTm3dJqYaHJ
 qNGkM7pEp1CBwTReltmuSGzvX4pIkviQ+/pYQpjGAeyhm1AkXAI3kB6K+d7ifUJlmF
 wmQzL2ff7wrYjVp4JLmkl9S4eQ9InEyvt/0woIQJkbqmTWvrM3bMFmuha9xHrmq/FY
 R8NIDMyhwZWwF+HyYo1lK4ydl1Cb2yBV3+NTeK7JqMjsOqVsD9WcWlrt407Qy1HeJC
 CgEmjhUHzFIq+Pokiv5wGOCooLMRppwP9B6SMJWl7lLl0mCkIIp29Bfjz7+q6wPRai
 V3BG7SkYvGlWQ==
Message-ID: <sashiko-outbox-280296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] drm/amd/display: don't tear down a link again for a
 DPMS-off stream
To: "Bart Verwilst" <bart@verwilst.be>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218211850.25613-1-bart@verwilst.be>
References: <20261217202644.10361-1-bart@verwilst.be>
 <20261218211850.25613-1-bart@verwilst.be>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:16:38 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for commit efca09056081
--

commit 1dfb1c310f7203f0625086352a9da2a5c8e37598
Author: Bart Verwilst <bart@verwilst.be>

> drm/amd/display: don't tear down a link again for a DPMS-off stream
>
> reset_back_end_for_pipe() calls link_set_dpms_off() for a stream that is
> already DPMS off when link->link_status.link_active is set. That fallback
> covers a link lit up by VBIOS that DC thinks is off (fastboot, resume from
> S4). It also fires when the link is active because a different stream is
> now using it, and then it powers the sink down and turns the PHY off under
> that stream.
>
> This happens when a sink switches between SST and MST on the same link.
> The Samsung Odyssey Neo G9 57" does that when Picture-by-Picture is
> toggled in its OSD: PbP is a 3840x2160 SST stream over HBR2 (8b/10b),
> fullscreen is a 7680x2160 MST stream with DSC over UHBR13.5 (128b/132b).
> On PbP off, link detection turns the old SST stream DPMS off and trains
> the link for MST. Userspace commits the new MST stream while the old SST
> stream is still in the state. When it then disables the old CRTC,
> reset_back_end_for_pipe() tears the link down a second time for the
> already-off stream:
>
>   all_streams_dpms_off link=3D2: stream A sig=3D20 dpms_off now=3D1
>   commit_streams: stream A sig=3D20 dpms_off=3D1, stream B sig=3D40 dpms_=
off=3D0
>   DPCD 0x001c0 AUX <- 01 00 3e     (MST payload for stream B, ACT ok)
>   reset_back_end: stream A sig=3D20 dpms_off=3D1 link_active=3D1
>   link_set_dpms_off ... signal=3D20 link=3D2 sink_count=3D1
>   DPCD 0x00600 AUX <- 02           (sink to D3 under stream B)
>
> On Navi 48 (DCN 4.0.1) the GPU locks up about 2.5 s later and needs a
> hard reset.
>
> Skip the link_active fallback when another stream that is not DPMS off
> uses the same link. That stream owns the link now. A stream that is not
> DPMS off is still torn down as before.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5671
> Signed-off-by: Bart Verwilst <bart@verwilst.be>

[Severity: Low]
This fixes a bug introduced when the link_status.link_active fallback was
added to reset_back_end_for_pipe().  Should this include:

  Fixes: efca09056081 ("drm/amd/display: check link status before disable s=
tream")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218211850.2561=
3-1-bart@verwilst.be?part=3D1
