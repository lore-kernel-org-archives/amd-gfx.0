Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4734D606A330
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 20:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U2BWWgDp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB8BC10FDC4;
	Tue,  8 Dec 2026 20:00:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5176B10FDC4
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 20:00:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2DF0240908;
 Tue,  8 Dec 2026 20:00:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1CEE1F0092B;
 Tue,  8 Dec 2026 20:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796760008;
 bh=zDse7RZ2Km3ZRpKj+hGYbG2xLy2uIn3Gr3hcsW5dKUI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=U2BWWgDpCGjFnVGffOzWsRsCAEpKKLr6mXYxIwgmBBIWYNIS0d8OhX6a86n0bFBfY
 1URncsVnxnGS0WxR4aFrHSUBB3AqdXcbsM8Dt+/E91w/nU5YFnBiyX+XnqKVrPyHx0
 ZzQRXBtexLbKOv1AWX3sgE1oaUbB2q09FWH6Ibu6H6edZUEZpkPbodBZzD2ws+Xuy6
 BiiAfYa2FGHS5gUEZF3fIEBlnzM/RoC7j3g/IkjTOv8lNhdD5couNEG6Mbtj72gTY9
 N4wINqTyUb8F8XqNZdAE11SWmxL6D6D/CBfFqkodagXX0xeWOJHusiCI2eZJ5qvvx8
 qTi3fP/lxpdGw==
Message-ID: <sashiko-outbox-257375@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/amdkfd: fix gfx12.1 trap handler restore
 barrier
To: "Lancelot SIX" <lancelot.six@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208195234.217140-1-lancelot.six@amd.com>
References: <20261208195234.217140-1-lancelot.six@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 20:00:07 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdkfd: missing Fixes trailer for
  restore_barrier_signal_count() fix
--

commit 425c2f7a0968904bb4d60f33735d7b415e00d5bb
Author: Lancelot SIX <lancelot.six@amd.com>

> drm/amdkfd: fix gfx12.1 trap handler restore barrier
>
> In "function restore_barrier_signal_count", the trap handler restores
> the barrier signal count stored in s_restore_tmp.  The trap handler
> takes the top 16 bits of the register but the signal count is only 7
> bits wide (bits 22:16).  Any data in the bits above cause the trap
> handler to signal the barrier too many times, corrupting the barrier
> state.
>
> Fix by only extracting the correct bits out of s_restore_tmp.  On gfx12,
> bits above the signal count are always 0, but for consistency this
> change applies to both gfx12 and gfx12.1.
>
> v2: - Add appropriate Signed-off-by tags
>     - Extent the patch mesage to explain that the change affects gfx12
>       for consistency but has no impact there
>
> Signed-off-by: Lancelot SIX <lancelot.six@amd.com>
> Co-developed-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
> Signed-off-by: Mohina Ahmadi <Mohina.Ahmadi@amd.com>
> Cc: Vladimir Indic <vladimir.indic@amd.com>
> Cc: Jay Cornwall <jay.cornwall@amd.com>

[Severity: Low]
This fixes a barrier state corruption bug in restore_barrier_signal_count()
introduced with the gfx12.1 trap handler.  Should this include:

  Fixes: 258cc2b687bf ("drm/amdkfd: Add back CWSR trap handler for GFX 12.1=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208195234.2171=
40-1-lancelot.six@amd.com?part=3D1
