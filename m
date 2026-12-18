Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3539A606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=X7gtIFYr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C36DA10E646;
	Fri, 18 Dec 2026 14:38:11 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C742F10E06B
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=qIjfSySzkvp4UB7cN7HozOAftl37JWe0Isjlm/4fZic=; t=1797604685; x=2112964685; 
 b=X7gtIFYrZEKpM4y3NWrdE9i/EQhbTQZKp8HifrFwDvXYJ1u6aOHwTMA5a6R7hDJI1BFj3bF011j
 Jp3shYmbUGXN5JRI+IwrXqKbm601giFtfaL68DUz/R5uC0BvB7JLxNt9tyBhpd0IClceOiSy6iza6
 CjIti4w+AI/ORzsRv4D6awiXTBxzvN+r1neVr3Wdp6OGHl4IPoLzstzkjcbBa9p/lTIY2asOAxAws
 vaFf9lCtuQ0u2tfTiW2mihinvwhDDj/ArD1OjrpmDoUG08h9uIQnTvacL8cp7o2/2Yg8OI3HtJIFs
 TrZB4SCpYK3TSQ9s7rphBSvIBlwLmAz3fc1w==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xeZ5v-00000007nxA-45Hy; Fri, 18 Dec 2026 15:38:04 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Yinjie Yao <yinjie.yao@amd.com>, Ruijing Dong <ruijing.dong@amd.com>
Subject: [PATCH 0/3] drm/amdgpu: amdgpu_ring_init fixes and cleanup
Date: Fri, 18 Dec 2026 14:37:59 +0000
Message-ID: <20261218143802.54189-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have sent these three before as part of an RFC, but noticed that since then
AMD had spotted one of the bugs I was fixing and fixed it in commit:
ae2f68e630bd ("drm/amdgpu: clear ring backup pointer on init failure")

I've rebased my pathces on top and so I am sending them out standalone this
time. Because I think there are more bugs and oddities in this code.

Last time round sashiko was silent. Whether it means no bugs or that it wasn't
looking I don't know. So lets see what happens this time.

Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
Cc: Yinjie Yao <yinjie.yao@amd.com>
Cc: Ruijing Dong <ruijing.dong@amd.com>

Tvrtko Ursulin (3):
  drm/amdgpu: Free trail_fence_offs when freeing rings
  drm/amdgpu: Remove return value from amdgpu_fence_driver_start_ring()
  drm/amdgpu: Cleanup on ring failure properly

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 55 ++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 87 +++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   | 10 ++-
 4 files changed, 91 insertions(+), 63 deletions(-)

-- 
2.56.1

