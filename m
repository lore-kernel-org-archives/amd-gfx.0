Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DE6606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXos+Zco
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0AB710EC74;
	Wed,  9 Dec 2026 19:44:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B603910EC74
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:44:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 201C060DFB;
 Wed,  9 Dec 2026 19:44:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC181F00936;
 Wed,  9 Dec 2026 19:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845444;
 bh=vveXFKzHQrdBa9zrcy4k+44o3zEJCFaHlSdLkBvDohA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FXos+Zcoy73/INkKij7MNzoiQp0A/5CwEQoEjPpfwagP9CkknS9WFKHHPsfEQ/OSN
 tFJ2WpnA1OC3HiiDg7kMc24uki9tMxZaR45FE5ntp9Ey3fu5WDXOiWx2NcEqJlyYCF
 y2u1lJsVGiGl5XliUdkcQfk1wEI3qjhIE2QPi7K9fPZKeXfgJ+ZvhXMHs3Ogxx7vgZ
 ZyDyt3cjZxTMaCBzIQ/8BlZCFsDW0RSWsE+flX8ymV0cqKqMJNPqYjnyD4wOCAtbEa
 /RYnC9d+87PUKDPv82kr/4l/AXkPIuuGphjt8hRR3aHQgOIw1fSKb9im7tF2yqsGpV
 +PDLcDFHhiZfw==
Message-ID: <sashiko-outbox-259531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 34/52] drm/amd/display: Bound the clock before the HDMI
 colour depth search
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-35-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-35-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:44:04 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for HDMI colour depth
  overflow fix
--

commit 743855e56b01e897430e186dfc67f50329bf92c4
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Bound the clock before the HDMI colour depth search
>
> [why]
> adjust_colour_depth_from_display_info() scales the pixel clock in kHz
> by up to 48/24 in int. A user-space mode with a clock above about
> 44.7 GHz overflows the multiplication, and the wrapped value can pass
> the sink's maximum clock check and select a colour depth the sink
> cannot take.
>
> [how]
> Compute the clock in u32 and return false when it is above
> INT_MAX / 48, before it is converted to int and scaled. Such a clock
> is above the sink's maximum clock at every depth anyway, so the result
> is unchanged for any real sink.
>
> Found by CodeQL (CERT-C INT32-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This looks like a bug fix for the signed 32-bit overflow in
adjust_colour_depth_from_display_info().  Should this include:

  Fixes: 400443e894c5 ("drm/amd/display: add a check for display depth vali=
dity")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D34
