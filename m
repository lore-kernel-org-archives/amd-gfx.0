Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA51606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRIVZONp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A367510EC62;
	Wed,  9 Dec 2026 19:42:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A757510EC62
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:42:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2C99B601CA;
 Wed,  9 Dec 2026 19:42:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5D571F0092B;
 Wed,  9 Dec 2026 19:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796845349;
 bh=biMqnF1sPL2tdRyyXOCA4/hU/dXwcgbPwyW8HxVB5ok=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gRIVZONpt3dI8zg8qLjnt2H2j9aMqZch14ZOBRVYniAebmA+9sSDqk0uK36hryOUv
 mD0ulHMm9EjMnEpPYvVfSK7XdX+DLCeFB2WRR+RBPjU+I/0iowMGUzLo0rh99ZYX7c
 JyjfLDN5m/FsLnI7xgGBQxtySE/lMx9gjS91k8BK6CevHTCiJegt1if0GqKwLdEOat
 Q6cRGBXoBi6QrZ0PYhvZ57KFPnWJ+HbctOxGzxT6onSiTS2mxvdcUOKscwtDGXpT6D
 EyXAYp8pCKiF9hF2X5xBWRBdTeKKVkxLJAYn1QF5gET34oiie8BgsAcQ3BTiz9huan
 x45AgZ2mzVfcg==
Message-ID: <sashiko-outbox-259526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 36/52] drm/amd/display: Compute the centring offset in
 signed arithmetic
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-37-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-37-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:42:29 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for scaling underflow fix
--

commit bd565d8b23fc031d4bda758a9f37bdf240bcca8c
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Compute the centring offset in signed arithmetic
>
> [why]
> amdgpu_dm_update_stream_scaling_settings() centres the destination
> with (h_addressable - dst.width) / 2. h_addressable is unsigned, so
> with centre scaling and a mode larger than the native timing the
> difference wraps and dst.x becomes about 2^31 instead of a negative
> offset, and adding the underscan border can then overflow int. The same
> applies to dst.y.
>
> [how]
> Do the subtraction in int, so a mode larger than the timing is cropped
> evenly on both sides as centring intends.
>
> Found by CodeQL (CERT-C INT30-C, INT31-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This looks like a bug fix for the unsigned underflow in
amdgpu_dm_update_stream_scaling_settings().  Should this include:

  Fixes: 4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D36
