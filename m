Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B146606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfCpEP5v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D119D112602;
	Wed,  9 Dec 2026 19:27:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C42D1125F9
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:27:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CF68A413E9;
 Wed,  9 Dec 2026 19:27:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2081F00AC6;
 Wed,  9 Dec 2026 19:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796844448;
 bh=7D5W15do/ZZGixRkKQ3W1Fqzg20z3bUzdov2XkWxI2E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EfCpEP5vCi96r6uy5rWe/nS76/LQZFb89iWsbAaBbaC2EeRZGh8/ve58uuHhUQaK8
 KoPl6nFxLiXdEZ179nN0lPChFE0tEzrC6nvljMf9k6dLvUOQEI2H9SdwzYb+QxmECG
 99lYW5o2e84U7gnOlnYVl/7EhNaDGhrBdajdVqyfjSuW5bMS+XSibrGsXKm5LiPBFG
 AegJA8Kf3PfTMc4Oge49c/DNUFeZdtwpcddzX0PrNpbgqG2FIV8r0OiCin2xX5/K6/
 juS5YHhG1QaYJ6jameLlqEODJvPd++cA9bBv14rlc5lXd+JOAm2z5bmMPYHjva6Z5u
 YqiS/Ahx4c5bQ==
Message-ID: <sashiko-outbox-259472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/52] drm/amd/display: Skip the EDID test response when
 no EDID was read
To: ivan.lipski@amd.com, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209190716.1867917-17-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
 <20261209190716.1867917-17-ivan.lipski@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:27:28 +0000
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
- [Low] drm/amd/display: missing Fixes trailer for EDID test underflow
  fix
--

commit e15d00de500cb56c90fe67e405450d2bec0ea32b
Author: Tom Chung <chiahsuan.chung@amd.com>

> drm/amd/display: Skip the EDID test response when no EDID was read
>
> [why]
> When a DP sink requests the EDID read test,
> dm_helpers_read_local_edid() writes raw_edid[dc_edid.length - 1] to
> DP_TEST_EDID_CHECKSUM. If every EDID read fails without edid_corrupt
> set, length is still 0, the index wraps to 0xffffffff, and a byte
> about 4 GiB past raw_edid is sent to the sink.
>
> [how]
> Skip the test response when no EDID was read, rather than report a
> checksum that was never written.
>
> Found by CodeQL (CERT-C INT30-C).
>
> Cc: Ray Wu <ray.wu@amd.com>
> Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
> Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>

[Severity: Low]
This fixes the uint32_t underflow and out-of-bounds read in
dm_helpers_read_local_edid() introduced when commit 8ea902361734
("drm/amd/display: Increase EDID read retries") allowed the retry loop to
exit with sink->dc_edid.length =3D=3D 0.  Should this include:

  Fixes: 8ea902361734 ("drm/amd/display: Increase EDID read retries")

(or its original commit a76d6f2c76c3 ("drm/amd/display: Increase EDID read
retries")) so stable kernels can track this fix?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209190716.1867=
917-1-ivan.lipski@amd.com?part=3D16
