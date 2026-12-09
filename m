Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EB1606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyaJ42e2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87C3011261D;
	Wed,  9 Dec 2026 19:43:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34D11112629
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:43:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1DF184033B;
 Wed,  9 Dec 2026 19:43:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E39EE1F0092B;
 Wed,  9 Dec 2026 19:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845413;
 bh=LRAZy68Y4AGNCOPBHBh8twuPCpoGPCgogJNMluetDMs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KyaJ42e2JBaZQm2TA4xbmyQyc3fgV8esxyAlzQcgxRcHx71FxWQ3CkoT5OhZ8qmu2
 gzB7tPfAEaTjzvS0GGhmvtPj34qDNe7Bd+sSo4jhVX0z3VZqD+jfkxCMxAKwSw/b/b
 ZglVbEQhE7PyXkbiH1IfNFdNUUnv9dRgRKjlbCywAIVvEdmPVIAvsRFgZBfXTcPtH9
 ReHnGKyVBup7SNKfoz2kUr2wxLT2YPN1/LnlmqRvzbKz6sJ39fZ9kuR9ley9Y+DaRW
 ArMatnXlWdkNElvyP+Zf4e9abpfGZg9J9Psys7hPsS/0oLowiw1qG+ijbLH/GG2Cvd
 h/fcdSY9Kyt+w==
Message-ID: <sashiko-outbox-259530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 30/52] drm/amd/display: Block CAB notifications per ASIC
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-31-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-31-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:43:32 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for CAB notification bug
  fix
--

commit f5fe1f7eee6f7d5f664b09957954434869a7d4d7
Author: Dillon Varone <Dillon.Varone@amd.com>

> drm/amd/display: Block CAB notifications per ASIC
>
> [WHY&HOW]
> Some ASIC's do not support idle optimizations via DMU.
>
> Cc: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
> Signed-off-by: Dillon Varone <Dillon.Varone@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes an unconditional call to dcn60_notify_dmub_of_cab_status() in
dcn60_apply_idle_power_optimizations() on DCN6_VARIANT_LITE3 ASICs that do
not support DMU idle optimizations.  Should this include:

  Fixes: 7f7d7ea1fa51 ("drm/amd/display: Add new sources for DCN6")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D30
