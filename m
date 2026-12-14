Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D9D606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfuhRV/p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9417610E86C;
	Mon, 14 Dec 2026 16:19:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3241210E86C
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:19:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E268740AD8;
 Mon, 14 Dec 2026 16:19:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFF21F01565;
 Mon, 14 Dec 2026 16:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797265164;
 bh=AwviRq0exa5sJZzIpco6FcMpGX8d+UuyqDvp9oblqoM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZfuhRV/pDS7ET4ZNkQysb0zs4ePCqxNhkwl8QBRsTLvqKVTmscFw651pzKMkZvdFh
 +kxaun39Lck6NrpkSvmcKDGv30aW382lH2BWb3KytvYCUKgX6JrTihEd5ZuoFakrHh
 VXZi/ar9ekjcoFuDr1crk82s9bzliHzUuW5h8xjiv5jte0UEF97BkaFaZxosBuVwSM
 NQxyW0uUgvGZeh1c++FJOIGYe4NQWQUM6uW6u/6Pgs//aZ6nryumncixo9af5NSww9
 laLv8dxXZVbtz5DWnQnXRY6F1ByRRHqxJY4d6qvmXqHtTSnKai5drHCqgycXoC0TPN
 tpNdW6QD1V4lA==
Message-ID: <sashiko-outbox-268984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] drm/amdgpu/sdma6: don't access registers in MQD setup
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261214160949.11959-4-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
 <20261214160949.11959-4-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:19:24 +0000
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
- [Low] drm/amdgpu: missing Fixes trailer for sdma_v6_0_mqd_init() fix
--

commit 225865804bcfc441208411499c94e2931886dc4c
Author: Alex Deucher <alexander.deucher@amd.com>

> drm/amdgpu/sdma6: don't access registers in MQD setup
>
> No need to read the register state from the hardware, just
> program the settings explicitly.  This could also cause
> problems when gfx is powered off.
>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

[Severity: Low]
This fixes the register read in sdma_v6_0_mqd_init() that can fail when
gfx is powered off.  Should this include:

  Fixes: 61a039d1757b ("drm/amdgpu: add initial support for sdma v6.0")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160949.1195=
9-1-alexander.deucher@amd.com?part=3D4
