Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C936606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNo7wAU2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E195E10F226;
	Fri, 18 Dec 2026 14:52:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CB59113781
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A52E241297;
 Fri, 18 Dec 2026 14:51:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75AD71F000DE;
 Fri, 18 Dec 2026 14:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797605513;
 bh=lGgjdKqnLqqtF+F3i0w2zWGJcydIb7xNkvICI6pLXXI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PNo7wAU297TSBGdjVTvwBhRVsF1XmFC8hxSOa2NYFTf+3A1XuUOPZqAakhJ7U7ogw
 sT4nPyNwMx/8D4Ltnv/0f/K9QDQeOoduS6AR/j9WMsBjt3BeANbW7cBxlqNbbz6yJm
 eryHgqJk9sEchu0dRFTBkBq8zR+sFDgWMJv9QevyYA0Oi/cpiRRNbipKe2nZ1cuxrW
 fcNOotjLQ6MhlbDQue5aZJ1vsNlKJx2xpd2+LApdvxjGU2NTmreH9+EGhc9pvrDFZA
 gFYbMwGfAIpn8PjzGbP+XlmDx3v+rAuaRKHpQcY+Jg+u9Rmux+M9YDiqREdlc4V+XP
 ovXRB7ak30mKA==
Message-ID: <sashiko-outbox-277964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/amdgpu: Cleanup on ring failure properly
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218143802.54189-4-tvrtko.ursulin@igalia.com>
References: <20261218143802.54189-1-tvrtko.ursulin@igalia.com>
 <20261218143802.54189-4-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:51:53 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/amdgpu: missing Fixes trailer referencing commit
  d38ceaf99ed0
--

commit ca25a943c836459f5198c00d55297f76d6892365
Author: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

> drm/amdgpu: Cleanup on ring failure properly
>
> Currently if ring init fails not all, or to better say not many, objects
> allocated before the failure point get freed. Failed ring can also free
> the writeback offset 0 it did not allocate. Since amdgpu_ring_fini()
> already somewhat handles the cleanup of partially constructed rings,
> lets make it handle it fully and call it when ring init fails.
>
> This involves marking the unallocated writeback slots so only allocated
> ones can be freed and exporting new amdgpu_fence_driver_fini_ring() as a
> counterpart to existing amdgpu_fence_driver_init_ring().
>
> We also remove the conditional part of the init process which was present
> ever since amdgpu was first added in commit
> d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
> where amdgpu_ring_init() was doing a subset of initialization steps based
> on the ring->adev being NULL or not.
>
> I am not sure what was the situation back then, but certainly in todays
> code base I cannot see that any caller sets ring->adev to something before
> calling amdgpu_ring_init(). Furthermore, I do not see how that would be
> safe and sensible because it would leak objects which were already
> initialized.
>
> Lets just remove this special case and as a bonus only "publish" the ring
> to global struct amdgpu_device once it has been successfully constructed.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian K=C3=B6nig <christian.koenig@amd.com>
> Cc: Timur Krist=C3=B3f <timur.kristof@gmail.com>
> Cc: Yinjie Yao <yinjie.yao@amd.com>
> Cc: Ruijing Dong <ruijing.dong@amd.com>

[Severity: Low]
This fixes resource leaks on amdgpu_ring_init() failure and freeing
unallocated writeback offset 0 in amdgpu_ring_fini(), both present since
the initial driver import.  Should this include:

  Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218143802.5418=
9-1-tvrtko.ursulin@igalia.com?part=3D3
