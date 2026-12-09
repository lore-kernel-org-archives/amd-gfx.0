Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439BF606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axTYb03K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEE9F112625;
	Wed,  9 Dec 2026 19:42:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFBD7112625
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:42:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9D35A41F2E;
 Wed,  9 Dec 2026 19:42:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BA701F00936;
 Wed,  9 Dec 2026 19:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845370;
 bh=RYTsd2KCgzcKFn9NKW5YMTWikIjZ1toHht3xADiOd/Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=axTYb03KpP6RGrya2+jVuHugrmW921wsP9y4/P5V4lbFCv7/qpg1WwMbVPj868FGC
 IqLJYmdu9VUfveemLzRh/mX2G58kIzk67szNAeDyYXEE/Rq69As8B4eTzQiI2YBHAR
 7Y1cJDlC7FRwYoMLc/15ZoGXYRYSvNQMP5NyV+k1lz3xDodBlWL9Hg+AqMV+JdCMEr
 D3ZmtazGUqSN4oN12J6CA8NQLnlW4pK1/DLNYc76AfHbetM80NwiPWydY4vbRfLfV+
 EGacylQiR9oLfAAWRWHNeWZVqc7Jv7MvpXLTbKIgJCnExNHX1ttWdbQdNa3cPd0N4H
 bYWEGsEUtDy2A==
Message-ID: <sashiko-outbox-259528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 40/52] drm/amd/display: Compute the plane scale in 64 bits
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-41-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-41-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:42:50 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for dm_get_plane_scale()
  overflow fix
--

commit dac51bf4931c62706df01bcc987c4a0a84efdd29
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Compute the plane scale in 64 bits
>
> [why]
> dm_get_plane_scale() multiplies the u32 crtc_w and crtc_h by 1000 in
> u32. User space can set them up to INT_MAX, so the product wraps and
> the cursor mode is chosen from a wrong scale.
>
> [how]
> Multiply in u64 and clamp the quotient to INT_MAX. The scales are only
> compared for equality, and only a plane scaled up more than two
> million times is clamped.
>
> Found by CodeQL (CERT-C INT30-C, INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a 32-bit multiplication overflow originally introduced when
cursor scaling checks were added.  Should this include:

  Fixes: 12f4849a1cfd ("drm/amd/display: check cursor scaling")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D40
