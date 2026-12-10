Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B06606A33B
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 02:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jF1ZTi+A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EE8710E097;
	Thu, 10 Dec 2026 02:57:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80D0D10E097;
 Thu, 10 Dec 2026 02:57:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3898040627;
 Thu, 10 Dec 2026 02:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF78D1F00936;
 Thu, 10 Dec 2026 02:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796871420;
 bh=JUWh3odoIQkMxbC8MIIXmLnx5Qwjb5yOOX7K3SvDnUw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jF1ZTi+AdqH+VA0beQwSyKXIBMqNjFA6iXOmpAU4yyUg6p2hO+e2tOutGPUQCIDcU
 jc8eAC/elLsWePiF0Qy6B/bMa4mqy5POPe/Pj0nNuO4gSmqEiLmDzaB0+IA559cAUX
 nE6kShrUAmGiAapzQPwSmlIVZ02MEkoxtHmQDm51CmOyi/qM9J5lwWcF5cc9hK+ayQ
 6GiZlq/cyA5w++x9SxLOyHbcI/dcxZJKcrj2NNS5aJfAJbw6SMfcrT6/mhoyM1n6KT
 94wOnm8r/J1caUVFuiRbpSnUe+gDvDnpf0d/hXvM3T01kwXkyYaHESXmD0nV84C+mB
 +WNLmQcL4ys+Q==
Message-ID: <sashiko-outbox-260009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/display: Drop unneeded semicolons
To: "Li Peng" <pengli01@cestc.cn>
Cc: amd-gfx <amd-gfx@lists.freedesktop.org>,
 dri-devel <dri-devel@lists.freedesktop.org>
In-Reply-To: <38aa7e17-d07b-4690-856b-500060b03266@cestc.cn>
References: <202612081458123176402@cestc.cn>
 <85fe6297-c873-4609-8f5c-b0dfbce0ffbf@amd.com>
 <38aa7e17-d07b-4690-856b-500060b03266@cestc.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:56:59 +0000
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
- [Low] drm/amd/display: commit log contains email greeting and v2
  chatter
--

commit 27998442e07ccd6e6b253e58148bc32b490434e4
Author: Li Peng <pengli01@cestc.cn>

> drm/amd/display: Drop unneeded semicolons
>
> Hi Alex,
>
> Updated to v2.
>
> Signed-off-by: Li Peng <pengli01@cestc.cn>

[Severity: Low]
Should the greeting and revision note ("Hi Alex," and "Updated to v2.") be
moved below the "---" separator line and replaced with a brief description
of the change?  As written, the email chatter ends up in the permanent git
changelog.

Also, the subject uses the plural "semicolons", while the diff only drops a
single duplicate semicolon in dmub_dcn60_reset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/38aa7e17-d07b-4690-=
856b-500060b03266@cestc.cn?part=3D1
