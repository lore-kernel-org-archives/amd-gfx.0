Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27776606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 22:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKlaKIm1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC46F10F08E;
	Tue, 22 Dec 2026 22:18:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D989D10F08E
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 22:18:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 890EC4344D;
 Tue, 22 Dec 2026 22:18:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587751F000D9;
 Tue, 22 Dec 2026 22:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797977888;
 bh=WNS6B92lwo8rsIv/RuffTm55Evrw6t232gcWCiMzCgQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lKlaKIm1XN4Gf4AczfruHVTwXp9xkPQHNdAoisdGHqxeHVCzI3GJOUQi4wxUIy+MF
 BjY1IaMXsWVS/Mck7M5Zbp2VYMHlOEaHFaZrHKmZdOsuQq/MEZs7FpPRC1UDX8cjfV
 FmrKaX6rIiwiQxCyxFwNMtnQdUnCj6EhDpN1ueED3fKeap62c72ZNY6Fu4u6HZ4lb/
 6Nk3ho1GBAEf7Z4BOQGxTp9JGcAZGnh37r3GzUQaMHMbqHeVizmJ0ioHFV/zGL9YwN
 SZ3wfm86yAY25k2R+PJlpAlbPb6Dy9287AGDgMPrd1da0wUOorHWIf0RX+MokjfeIR
 9eLil5hCKd2aQ==
Message-ID: <sashiko-outbox-285092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: fix undefined shift on out-of-range
 partition mode
To: "Siwei He" <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261222220711.3718479-1-siwei.he@amd.com>
References: <20261222220711.3718479-1-siwei.he@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:18:07 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for commit 3aa37922c66a
--

commit 868efefee0d2a07aecb8f7f92c58f1a891b2727f
Author: Siwei He <siweihe2@amd.com>

> drm/amdgpu: fix undefined shift on out-of-range partition mode
>
> Bound the mode against the partition mode enum before using it as a
> shift count.
>
> Signed-off-by: Siwei He <siwei.he@amd.com>

[Severity: Low]
This fixes the unbounded BIT(px_mode) shift introduced when
__aqua_vanjaram_get_px_mode_info() was added and wired into
__aqua_vanjaram_is_valid_mode().  Should this include:

  Fixes: 3aa37922c66a ("drm/amdgpu: Use compatible NPS mode info")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222220711.3718=
479-1-siwei.he@amd.com?part=3D1
