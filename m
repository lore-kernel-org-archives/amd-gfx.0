Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5632E606A322
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGF1HGu2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB00810EC63;
	Mon, 14 Dec 2026 20:39:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3644B10EC63
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:38:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B68FA43778;
 Mon, 14 Dec 2026 20:38:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C761F01564;
 Mon, 14 Dec 2026 20:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797280738;
 bh=oCbbPdLqFlps3/4QQ9dQsOLkhGAdAuy/BrM1BNVNbJo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=AGF1HGu2K6/i7k4Oq6n+NjFJe8lmGvPWKw9+IVz9dA5BVn4+GfDAyRf0X/5ymipMO
 Ch9o8UqPq6NXzcztwU0agh12J92ouY9UJDH+kIdVBdVuIlNYge2GiCGVJtWoBaH4Oc
 QJdQqJ5UgdyFy98YDaz6goLU1++P3fMgUQWXGa3cZo96JDCwl9dsHukEyyW0HS7eRr
 5gcE0nMR7LsWHtH8d8pa25Wy6t8CEKsvpG6P0+e3c0pHOUAItNTfDqs9JdzlkgQKHB
 g99uf33N/Iu4qOJdX1XhBu1BDtkwxWmk5osMXoVpDOF90t3rSiHGSfhXO5hDiroIAZ
 fROT5QRgLS/zg==
Message-ID: <sashiko-outbox-269445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: send MES limit_single_process change on the
 scheduler pipe
To: "Michael Chen" <michael.chen@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214202456.259178-1-michael.chen@amd.com>
References: <20261214202456.259178-1-michael.chen@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:38:58 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for mes_v12_1_misc_op() pipe
  routing fix
--

commit a0c82c705628c8b673b2e6c23a35c16db7b9ace5
Author: Michael Chen <michael.chen@amd.com>

> drm/amdgpu: send MES limit_single_process change on the scheduler pipe
>
> MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
> AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
> limit_single_process.
>
> Signed-off-by: Michael Chen <michael.chen@amd.com>

[Severity: Low]
This fixes a pipe routing bug in mes_v12_1_misc_op() that has been
present since MES v12.1 support was added.  Should this include:

  Fixes: e220edf2d6fd ("drm/amdgpu/mes_v12_1: initial support for mes_v12_1=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214202456.2591=
78-1-michael.chen@amd.com?part=3D1
