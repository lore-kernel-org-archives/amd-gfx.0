Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA2D606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9rRY9B3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 341CF11260D;
	Wed,  9 Dec 2026 19:36:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE95811260D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:36:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E200C60101;
 Wed,  9 Dec 2026 19:36:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D6B1F0092B;
 Wed,  9 Dec 2026 19:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844996;
 bh=6lGmFCMVFmbjyiGp/fKRuHAI54G4rKyluaFGulD1V2Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=P9rRY9B3XPKjU4igyy5T0Z9Aq71MtY1xFrrbvFpDwfgF3nyINGVcZ9JfqB7xBOt+f
 3gMyP57eCvEatJ5fYkH1QP5Zh7nOovf9p9tr3PEfzdDmZ5I3CbtV2uw50jcv4Xia9V
 Xid0N325FgL60xngLxp+lwkLE7W78RxCTZSXbUuTdIxOw7/VtHiH2sp5rPJy90bBEi
 gIxfM3JoiqviSkDqv80D21EhlQ8Ij4m1oThUCNO8TOlhfSu8JfqsccnrFwKwHO50ui
 RenUKZVYJkKSnrlUFlAqmGAAaEhujL/vT0VZ1ka5TbMKZGzqY5QTXrnZYg9metWCFw
 3OdOGgfTgP+EQ==
Message-ID: <sashiko-outbox-259510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 38/52] drm/amd/display: Reject 10-bit and out-of-range
 i2c addresses
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-39-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-39-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:36:36 +0000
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
- [Low] drm/amd/display: missing Fixes trailer on amdgpu_dm_i2c_xfer()
  bug fix
--

commit 6aeba90b0371577324675ec38436d8ff2109e67e
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Reject 10-bit and out-of-range i2c addresses
>
> [why]
> amdgpu_dm_i2c_xfer() copies the u16 i2c_msg address into the u8
> payload address. i2c-dev's I2C_RDWR passes the user's address and flags
> through, so a 10-bit write to 0x150 is sent to the 7-bit address 0x50,
> the EDID EEPROM.
>
> [how]
> Return -EINVAL for a 10-bit message or an address above 0x7f. The
> adapter does not advertise 10-bit addressing, so valid transfers are
> unchanged.
>
> Found by CodeQL (CERT-C INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes an address truncation bug in amdgpu_dm_i2c_xfer() that was
introduced when the DC display driver was added.  Should this include:

  Fixes: 4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D38
