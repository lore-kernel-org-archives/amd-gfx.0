Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55352606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbLodZeS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEC9B112605;
	Wed,  9 Dec 2026 19:33:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB666112605
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:33:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC20C442F9;
 Wed,  9 Dec 2026 19:33:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8ED1F00A04;
 Wed,  9 Dec 2026 19:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844821;
 bh=KkWpccaSI1oUtmijyEWdtpxFJ6xVIlGYvmXLXB3a/jQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JbLodZeSMIXcYEmO8KHNYqhH5oc8g19POqghSECAyIi4439eBSXKUoTQMnbi87r1D
 rb+Gbfk4sflMp3i6sl80FVHW48GmFDHTzGWjNlEqW9DepzrgME294wMxpG+nCkEtue
 xOzV4ZH2SvCe/iZxUQ5mUhK+rE1oH43iG5DYVBXoV0/wukw4VLdH2SzTusqPZAW624
 7flwFslJCv9x6uwSBj8ECRClD0FU2wsf/IqwQLguSGB+QlcVMCRxGZqcQEKvm5dWD3
 H+xKbP6ngGmmwMd0WM3r9V0EVTpSEZXbxoADKiPodbbR6iUuU8lnziBcQXwye8Nxzi
 gUwN2OW3Oqt0A==
Message-ID: <sashiko-outbox-259486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 26/52] drm/amd/display: Add is _odm_enabled callback to
 skip init_odm on active ODM pipes
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-27-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-27-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:33:41 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amd/display: commit subject falsely claims to add
  is_odm_enabled callback
- [Low] drm/amd/display: missing Fixes trailer referencing commit
  604aa4137077
--

commit f3e014d4410451e18e24bdf3f463cee4c063ec97
Author: Yi-Ling Chen <yi-lchen@amd.com>

> drm/amd/display: Add is _odm_enabled callback to skip init_odm on active =
ODM pipes

[Severity: Low]
Is the subject accurate?  Commit 604aa4137077 ("drm/amd/display: Add
is_odm_enabled callback to skip init_odm on active ODM pipes") already
added the callback, and this patch only adds the caller-side checks in
dcn35_init_pipes() and dcn42b_init_pipes().

There is also a stray space in "is _odm_enabled".

> [why/How]
> Align dcn35 and dcn42b to previous ASICS to skip init_odm on active ODM p=
ipes.
>
> Cc: Aric Cyr <aric.cyr@amd.com>
> Signed-off-by: Yi-Ling Chen <yi-lchen@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
Commit 604aa4137077 ("drm/amd/display: Add is_odm_enabled callback to
skip init_odm on active ODM pipes") wired is_odm_enabled for DCN35 and
DCN42 OPTC, but only updated dcn10_init_pipes().  Since this fixes that
omission for dcn35_init_pipes() and dcn42b_init_pipes(), should it add:

  Fixes: 604aa4137077 ("drm/amd/display: Add is_odm_enabled callback to ski=
p init_odm on active ODM pipes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D26
