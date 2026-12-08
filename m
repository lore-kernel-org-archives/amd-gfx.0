Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619CF606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 18:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsixAZNm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F18E610E80C;
	Tue,  8 Dec 2026 18:03:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B29B10E80C
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 18:03:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6F1C540D65;
 Tue,  8 Dec 2026 18:03:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DBB1F00A07;
 Tue,  8 Dec 2026 18:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796752985;
 bh=p70yo/t8HJ0DgM2xWdjdvWJVLlsikdPfDuE9r7bZ5qM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=FsixAZNme8DhvWhwoSHH2VaPIlA429kGXEpyDmHkd95Pu6nSQUTG+/BlNa0BaFiE1
 JecU/uhkaR0AnkJHPoyrXCyXIfu1EDgoJFMLkEoQq7tU4kzE2KLcN4Y2ofe4iVlDgw
 pR1JqFhsv0sYixg2mnsDi6fOLF3couLdjo3NAgkE5cHOujN9DJ3wA+K15r6j+jqis1
 KFbT4SUZtHr0IwDyXiFb9PG4GPL2x/CFoTT/ocwbworh4tXK4K9UZfXHq6pAtVFZbP
 Vi+Sv+Itkk9XCn9AEtRu6iEJjhaDHAV6l5LndYsQbn3yHVBTAF9Y7eFNxDbwjggIy4
 3u8oU/bG9U4JQ==
Message-ID: <sashiko-outbox-257207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] drm/amdgpu/sdma7: don't access registers in MQD setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261208174002.1861453-5-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
 <20261208174002.1861453-5-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:03:04 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer for sdma_v7_0_mqd_init() bug
  fix
--

commit 8c029917a13b71d4e4ab511c7a79fb536b72b65b
Author: Alex Deucher <alexander.deucher@amd.com>

> drm/amdgpu/sdma7: don't access registers in MQD setup
>
> No need to read the register state from the hardware, just
> program the settings explicitly.  This could also cause
> problems when gfx is powered off.
>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
Since this fixes an unsafe register read in sdma_v7_0_mqd_init() when gfx
may be powered off, should this include a Fixes tag for the commit that
introduced it?

  Fixes: b412351e91bd ("drm/amdgpu: Add sdma v7_0 ip block support (v7)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174002.1861=
453-1-alexander.deucher@amd.com?part=3D5
