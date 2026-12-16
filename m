Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC57606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDm+z1bE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB1EE10E061;
	Wed, 16 Dec 2026 08:19:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C3D710FDFA
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:19:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5A10D61CE2;
 Wed, 16 Dec 2026 08:19:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 000AB1F00936;
 Wed, 16 Dec 2026 08:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409188;
 bh=VxTU2T/1qovNLvGaw3ykKAjUcfh9yqXqyMPzw849beQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KDm+z1bEXQmkDK/5P0gAL+8vRdHS+wB6cj1HmC2v17+7oohcYH02wVRlde5Q2Z5Wh
 gJbV1Jt0+GPI+0NUlWgqQoX/swS5iddJJ9ixskm9cqT87unJGvyLY8hAP2PieTdjqb
 39Wge2qxig+hCQyvfJ0pkAseqKgKUBXexOwFNMhiCOahRS6zOt64PEt9w9z3Ok1pVb
 M8O2Xut3tTEkHtqarFUwr5+s+84sgi78QiuidocYjyMoHZfgae+f9Qw1raaRcqyF9k
 lrMTmRiSX8ar6OM6oyYMc5yTqWj7gPYS3LQqLIuQLsDu/Iei6bkuLDQHzg9I7zJkud
 zt2ZRkOxpdxGA==
Message-ID: <sashiko-outbox-272478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: rom 982b7193ddd003feaceaf4c368d569da0a27785d Mon Sep 17
 00:00:00 2001
To: "Jesse Zhang" <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261216081405.1981029-4-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
 <20261216081405.1981029-4-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:19:47 +0000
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: corrupted commit subject line with truncated mbox
  From header
--

commit 73eacfda14f67f927c2df0e536b137843f30c147
Author: Jesse Zhang <Jesse.Zhang@amd.com>

rom 982b7193ddd003feaceaf4c368d569da0a27785d Mon Sep 17 00:00:00 2001

This commit adds struct amdgpu_gfx_saved_hqd along with save_hqd() and
restore_hqd() callbacks in struct amdgpu_gfx_funcs to preserve and
restore gfx HQD state across a gfx engine reset.

> rom 982b7193ddd003feaceaf4c368d569da0a27785d Mon Sep 17 00:00:00 2001

[Severity: Low]
The commit subject line appears corrupted with a truncated git
format-patch mbox From header (missing the leading "F") instead of a
commit title, which would record a mangled subject in git history.
Should this be restored to a proper subject line before merging?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081405.1981=
029-4-Jesse.Zhang@amd.com?part=3D1
