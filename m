Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7A8606A339
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyRDDVYE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DC3A10EC48;
	Wed,  9 Dec 2026 19:24:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1C0310EC48
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:24:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C659461CD2;
 Wed,  9 Dec 2026 19:24:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D75E1F00A15;
 Wed,  9 Dec 2026 19:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844242;
 bh=4oJr5HMfCMvlyXtHj/FY69S3du8BSs6cwVqEfYnQixo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JyRDDVYE5gSQSeQs338J3TGS4dI07OMumXbqXQz3eAZng/IXUModreDdDDXzW9BIt
 zGAKuxuIcFfdwI53nKmVKu6sSumfblupak4YwOro5s9hW1Y67CdWCvY3+yEdI+/zA0
 XrRlHWfgwOK6pV/WydL+Zi6CWSWWwA6RelACh/ONktKFzjK9c0fbI9B0Le7yQZ3Tvu
 CDZY34N5lcr3nun1qOaxbHdMMbsb1HAvnV343hjCuuuRW0j/4Ew3wpQ+i9n7ATmcX+
 bDFMvrVL4Ga4ZXOOk9Ekso7d4n+oyX9BDPO2on6sz+2cHVt2FLTrNZjgTmKursHUqI
 6QXLTrsxWh+mQ==
Message-ID: <sashiko-outbox-259449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/52] drm/amd/display: Test the bound before
 dereferencing in debugfs parser
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-7-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-7-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:24:02 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for KASAN OOB read bug
  fix
--

commit c0e28c602186be1cfdd5be8878204af1a82369b3
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Test the bound before dereferencing in debugfs parser
>
> [why]
> parse_write_buffer_into_params() has four loops whose conditions
> dereference wr_buf_ptr before testing wr_buf_count against
> wr_buf_size. Once the count reaches wr_buf_size, the next test reads
> one byte past the allocation. Writing exactly wr_buf_size spaces to a
> debugfs attribute that uses this helper gives a KASAN
> slab-out-of-bounds report.
>
> [how]
> Test the bound first in all four loop conditions. Only the order of
> evaluation changes.
>
> Found by CodeQL (CERT-C INT30-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes a slab-out-of-bounds read in parse_write_buffer_into_params().
Should this include:

  Fixes: 04111850cf56 ("drm/amd/display: Reuse parsing code of debugfs writ=
e buffer")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D6
