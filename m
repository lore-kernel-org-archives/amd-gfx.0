Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29548606A330
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQA7ExCn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFD5210EBF1;
	Mon, 14 Dec 2026 14:09:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A671910EBF1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:08:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6F2761826;
 Mon, 14 Dec 2026 14:08:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3431F00936;
 Mon, 14 Dec 2026 14:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797257335;
 bh=xrH6MZYrTFmDQFPXH72PxKGMgOa0hSJmrf5M0c4xFxA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FQA7ExCneMMZcINxdNW6cz7wu8mM19iFCZ63prjjlTQL5a55llcvIKFqPxQrCv5A2
 Z8lmiAYRUvwOv86CeV0DsqVm8r/ZQkX+h0lEpyhPTRvrJIg0UXtiecub+cIk1M0Ffg
 ZzIySZAGSbqpSJUTXZfNoe/5jfYEFr+RutbjRuoqW5lCfF2VduUL8N0Pa30hB/KZkZ
 xzfDpPVAJCELsH9zX3e089wn4p0BUgS8dqDPqu6xHp8SR0AlnW7VVXP0WKRl7LdEUG
 0xHqnSTRL63ScmQ+t6dhxO0jEpRBB9LVM7Y6II5wcGWn3OpwrLNT+N5A3bAsgDVk5q
 d/KA/mmW5qbPQ==
Message-ID: <sashiko-outbox-268672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amd/display: keep the lowest UCLK unused when a
 debug bit is set
To: "Robin van Westrenen" <tribbin@gmail.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261213172454.20718-1-tribbin@gmail.com>
References: <20261213172454.20718-1-tribbin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:08:55 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amd/display: DC_DISABLE_LOWEST_UCLK kernel-doc omits DCN
  3.0-only scope
--

commit 821c5105a22c7d54f5964779029bf1d10c3c5875
Author: Robin van Westrenen <tribbin@gmail.com>

drm/amd/display: keep the lowest UCLK unused when a debug bit is set

This commit adds the DC_DISABLE_LOWEST_UCLK (0x400000) debug mask bit and
uses it in the DCN 3.0 clock manager to raise UCLK hard-min requests below
clock-table entry 1 up to entry 1.

[ ... ]

> diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/a=
md/include/amd_shared.h
> index db24bacb8e0ec..37d27756e3d66 100644
> --- a/drivers/gpu/drm/amd/include/amd_shared.h
> +++ b/drivers/gpu/drm/amd/include/amd_shared.h
> @@ -418,6 +418,12 @@ enum DC_DEBUG_MASK {
>  	 * @DC_SKIP_DETECTION_LT: (0x200000) If set, skip detection link traini=
ng
>  	 */
>  	DC_SKIP_DETECTION_LT =3D 0x200000,
> +
> +	/**
> +	 * @DC_DISABLE_LOWEST_UCLK: (0x400000) If set, do not use the lowest
> +	 * UCLK level.
> +	 */
> +	DC_DISABLE_LOWEST_UCLK =3D 0x400000,

[Severity: Low]
Should the kernel-doc for DC_DISABLE_LOWEST_UCLK note that it only applies
to DCN 3.0?

Documentation/gpu/amdgpu/driver-core.rst renders enum DC_DEBUG_MASK
directly into the user-facing documentation for amdgpu.dcdebugmask, but
disable_lowest_uclk is only checked in dcn30_clk_mgr.c and is ignored on
other DCN generations.  Stating the DCN 3.0 scope here avoids misleading
users on other hardware into expecting the flag to clamp UCLK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213172454.2071=
8-1-tribbin@gmail.com?part=3D1
