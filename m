Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14211606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 11:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBpRmC05
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABF5310E49C;
	Mon,  7 Dec 2026 11:54:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E122910F2AA
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 11:54:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4844161FE0;
 Mon,  7 Dec 2026 11:54:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3CAF1F00936;
 Mon,  7 Dec 2026 11:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796644485;
 bh=80RWxrcJS9bhvDcoi0auQHI5ed/uUNeYA3z+zdSpZcs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HBpRmC05d8Ry9yWPfBk1SyJVoor0dtz3/yAYZgM+1bF+gnjc1NsNp9ikjzIhF+UF+
 Z6I/Mo2wLbhCUR9RoaZy6/+Dce4Sg53EjNOyrWKFJ+J4huwmXvdw5YtrvmJmhdIaNm
 8HTtHJk/HwJq+JlDLYhxZHXeQdHaOVbkso+4c3eqJ7qczvdrh9fVtH64FWba32h6k2
 lzofJO3j7uLC5jdXTuIt1h1C9qG5GdTo3e33EP2zG3fp6IBxyUDVrxgXeTS5LFq7ZR
 48YdseSWdW3ToyMyuq0Y2SLjXfwy4UkOKNOhloOCZmf4VGAuCXW1Gwy8ghsvnc0V0S
 feMZ5+OLRK4/A==
Message-ID: <sashiko-outbox-253950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/amdkmd: fix gfx12.1 trap handler restore barrier
To: "Lancelot SIX" <lancelot.six@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207114101.35961-1-lancelot.six@amd.com>
References: <20261207114101.35961-1-lancelot.six@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:54:44 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/amdkfd: missing Signed-off-by trailers and non-standard
  Co-authored-by tag
- [Low] drm/amdkfd: commit subject has drm/amdkmd typo and omits gfx12
  scope
- [Low] drm/amdkfd: missing Fixes trailer on barrier signal count bug
  fix
--

commit 463a4978a8b806c1e0e56e9b0f7db9fd344c5f81
Author: Lancelot SIX <lancelot.six@amd.com>

> drm/amdkmd: fix gfx12.1 trap handler restore barrier

[Severity: Low]
The subject has a typo in the subsystem prefix (drm/amdkmd instead of
drm/amdkfd).  It also mentions only gfx12.1, even though the change in
restore_barrier_signal_count() updates cwsr_trap_gfx12_hex as well as the
gfx12.1 binaries.

>
> In "function restore_barrier_signal_count", the trap handler restores
> the barrier signal count stored in s_restore_tmp.  The trap handler
> takes the top 16 bits of the register but the signal count is only 7
> bits wide (bits 22:16).  Any data in the bits above cause the trap
> handler to signal the barrier too many times, corrupting the barrier
> state.
>
> Fix by only extracting the correct bits out of s_restore_tmp.
>
> Co-authored-by:  Mohina Ahmadi <Mohina.Ahmadi@amd.com>

[Severity: High]
This commit is missing Signed-off-by trailers for both the author and
co-developer, which are required for the Developer's Certificate of Origin.
It also uses a non-standard Co-authored-by tag instead of Co-developed-by
(paired with a matching Signed-off-by).

[Severity: Low]
This fixes a barrier state corruption bug.  Should it include:

  Fixes: 450abfe4330a ("drm/amdkfd: save and restore barrier state for gfx1=
2")

or, if non-zero bits above bit 22 only occur on gfx12.1:

  Fixes: 258cc2b687bf ("drm/amdkfd: Add back CWSR trap handler for GFX 12.1=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114101.3596=
1-1-lancelot.six@amd.com?part=3D1
