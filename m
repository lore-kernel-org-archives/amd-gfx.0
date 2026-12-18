Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1218D606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTgk/Kco
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59CF410E158;
	Fri, 18 Dec 2026 01:10:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E2F310E095;
 Fri, 18 Dec 2026 01:10:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 14F77615A7;
 Fri, 18 Dec 2026 01:10:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0627C1F000D9;
 Fri, 18 Dec 2026 01:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797556209;
 bh=sWub9aPTb2FLQR/OhsO9LnBwjSWzUKDB6kG3G+iPWCE=;
 h=From:To:Cc:Subject:Date;
 b=hTgk/Kco/aAAA3rM5Ui63WPvGCfMPPWOEZamyhu1dIiOtThN4NaPJWAXuQFpBN2by
 EjQtSF/gGORq7CMu9Q+dZoMVOPymeMOIBhtNhTKBDCxOaBp0JkD5H6A5J7y2pva/fp
 Ommq+ZSLl0ofGB/ZUXZJIWkf12eiEnOoqvYjztq4PjoSNBpeyEGjA7uXi4EwTRtEhU
 315vrlAYZMpNY+JHgk+WXRfg9BDSDT/yDD/lzICFUQ7jf7E/Ozq+g76Kw0C+CBL3Dh
 Ebi+41srylCfWXTxDrlh2wkbslL5NVL764Mcts9T9B29WH9Mk2uT/1J7e5q1iVqQCz
 XETcglha1bfvg==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v2 1/2] drm/amdgpu: count software gfx ring fences in the
 isolation handler
Date: Thu, 17 Dec 2026 20:10:06 -0500
Message-ID: <20261218011007.1667543-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With enforce_isolation set to 1 on a GPU that uses the cleaner shader,
the begin_use hook of a gfx or compute ring stops the KFD scheduler, or
keeps it stopped, once KFD is initialized. When the last user releases
it in end_use, the delayed work amdgpu_gfx_enforce_isolation_handler()
is scheduled. The handler counts the fences still emitted on the gfx
and compute rings, reschedules itself while there are any, and restarts
the KFD scheduler once there are none.

With MCBP enabled on gfx9 parts that have gfx rings (amdgpu.mcbp=1, or
any SR-IOV VF), the real gfx ring has no scheduler and gfx jobs run on
the software gfx rings. Their fences are emitted and processed on the
software rings, which the handler does not look at. It can therefore
find no fences and restart the KFD scheduler while gfx work submitted
through the software rings is still on the GPU. This includes a low
priority job that was preempted and waits for the muxer to replay it:
its fence normally stays emitted until the replayed packets complete,
but the handler does not count it.

Count the fences of the software gfx rings as well, so that under MCBP
the KFD scheduler waits for gfx work the same way it already waits for
the real gfx ring's fences without MCBP. Software rings that are not
set up have no emitted fences, so nothing changes for GPUs that do not
use them.

Found while reading the code around a lockdep report from slockdep.

Fixes: 99808926d0ea ("drm/amdgpu/gfx9: Add Cleaner Shader Support for GFX9.x GPUs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes in v2:
 - New patch. Without it, 2/2 could let the muxer's timer replay run
   alongside KFD work with enforce_isolation on.

v1: https://lore.kernel.org/all/20261217130408.2741153-1-sashal@kernel.org/

 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 0ae6e990c3102..74ee4da9fd6e7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2735,6 +2735,10 @@ void amdgpu_gfx_enforce_isolation_handler(struct work_struct *work)
 		if (isolation_work->xcp_id == adev->gfx.gfx_ring[i].xcp_id)
 			fences += amdgpu_fence_count_emitted(&adev->gfx.gfx_ring[i]);
 	}
+	for (i = 0; i < AMDGPU_MAX_SW_GFX_RINGS; ++i) {
+		if (isolation_work->xcp_id == adev->gfx.sw_gfx_ring[i].xcp_id)
+			fences += amdgpu_fence_count_emitted(&adev->gfx.sw_gfx_ring[i]);
+	}
 	for (i = 0; i < (AMDGPU_MAX_COMPUTE_RINGS * AMDGPU_MAX_GC_INSTANCES); ++i) {
 		if (isolation_work->xcp_id == adev->gfx.compute_ring[i].xcp_id)
 			fences += amdgpu_fence_count_emitted(&adev->gfx.compute_ring[i]);
-- 
2.53.0

