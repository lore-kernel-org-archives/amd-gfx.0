Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B705D606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akpJxaiR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 521C110E283;
	Wed,  9 Dec 2026 19:32:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7C6310E283
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:32:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 73512421FE;
 Wed,  9 Dec 2026 19:32:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EE7B1F00A04;
 Wed,  9 Dec 2026 19:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844752;
 bh=czYUw4KSCJAchmBdag3Oy27JG0Rtr45BKWarq98s0dg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=akpJxaiRmeeZrb78g/yUSbzxwKdRQlcY3SiEzkEeQ92mMyUm7/jXfUYZtpMRDmeW8
 o2JsSXjlGLVt/KfUNcUykik8XNjEFPz80xjv8q9c/OHNRC3s1d+zhqwDgHtZGrcIF5
 G4yo5sDCfp4dl5Nkmvyasg6i3o9/SlaMU4A1mqMQEVJ6M8aoz882zUhSPbEdM54rRi
 3obHgXEaldFjuH/DrHPLmRZLRwlbLRIYPZUelwD/bfBSUURxQuyDE8fwfFEXe29Lea
 J860qiKUB/gjW9Th5+vVLzVkRxJd9CzbjdS2yakc0tM28Gnyb406zMGPW7lk1MgITt
 rGwxl0PzObhsg==
Message-ID: <sashiko-outbox-259481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 33/52] drm/amd/display: Divide by the full divisor in
 add_fs_modes
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-34-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-34-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:32:31 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for bug fix in
  add_fs_modes()
--

commit 5a10b14ff6d8227e37393fc15a7ef6e59b8ff95e
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Divide by the full divisor in add_fs_modes
>
> [why]
> div_u64() takes a u32 divisor, but den =3D common_rates[i] * htotal
> exceeds U32_MAX once htotal is above 35791 at 120 Hz. The truncated
> divisor inflates target_vtotal.
>
> [how]
> Use div64_u64(). The result is unchanged whenever den fits in 32 bits.
>
> Found by CodeQL (CERT-C INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a divisor truncation bug in add_fs_modes() that was
re-introduced with the freesync video patches.  Should this include:

  Fixes: a85ba00538cd ("drm/amdgpu/display: re-enable freesync video patche=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D33
