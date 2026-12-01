Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E95606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=M9OV8wKp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BE9710FA31;
	Tue,  1 Dec 2026 15:42:44 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 236D210FA32
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 15:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=Edn0FWtTO5Q+SOCGUVhlOqj1JmuWFSVpc+tKTWVfwP0=; t=1796139758; x=2111499758; 
 b=M9OV8wKpyaVbgLbU5YOx5ziLT/F7ss0MrMR179vfWV7Rd/gHln017dB8KgrYhhf08maBMJYdlQ8
 kYhvmDKHT98yOHE8ZukM3ck47FTuH6MA4+bSTqx8LhcC3K099s4rg40fo6ffrEV1MbG/91UvpdtxP
 DrDSQ8yEQrCwYa2oBOU4wAtHYW3ol9n4CAwgKAU6sg16gdNlYEpk22wYeI2hid1CagWUdtAOf/zAx
 J2Ie2DRI3GrFBReBxfq82YwyTEdUBlb6a0i0MOeP6IesH8aqRzSKH/wGcfsxrQvB6cPJEz4yU9JbC
 wJ87Y+uskrQ17ncztic3YMGlkBeu1ajFacIA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xYQ04-00000000ilK-2nzN; Tue, 01 Dec 2026 16:42:36 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [RFC v3 3/4] drm/amdgpu: Unconfuse amdgpu_ring_init()
Date: Tue,  1 Dec 2026 15:42:31 +0000
Message-ID: <20261201154232.78320-4-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201154232.78320-1-tvrtko.ursulin@igalia.com>
References: <20261201154232.78320-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ever since amdgpu was first added in commit
d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
amdgpu_ring_init() was doing a subset of initialization steps based on
the ring->adev being NULL or not.

I am not sure what was the situation back then, but certainly in todays
code base I cannot see that any caller sets ring->adev to something before
calling amdgpu_ring_init(). Furthermore, I do not see how that would be
safe and sensible because it would leak objects which were already
initialized.

Lets just remove this special case and as a bonus only "publish" the ring
to global struct amdgpu_device once it has been successfully constructed.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
References: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 30 ++++++++++--------------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 999b9fe72f63..aacad6c823e7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -217,6 +217,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	unsigned int max_ibs_dw;
 	int r;
 
+	if (adev->num_rings >= AMDGPU_MAX_RINGS)
+		return -EINVAL;
+
 	/* Set the hw submission limit higher for KIQ because
 	 * it's used for a number of gfx/compute tasks by both
 	 * KFD and KGD which may have outstanding fences and
@@ -236,21 +239,13 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	ring->trail_fence_offs = AMDGPU_RING_WB_INVALID;
 	ring->cond_exe_offs = AMDGPU_RING_WB_INVALID;
 
-	if (ring->adev == NULL) {
-		if (adev->num_rings >= AMDGPU_MAX_RINGS)
-			return -EINVAL;
+	ring->adev = adev;
+	ring->num_hw_submission = sched_hw_submission;
+	ring->sched_score = sched_score;
 
-		ring->adev = adev;
-		ring->num_hw_submission = sched_hw_submission;
-		ring->sched_score = sched_score;
-
-		ring->idx = adev->num_rings++;
-		adev->rings[ring->idx] = ring;
-
-		r = amdgpu_fence_driver_init_ring(ring);
-		if (r)
-			return r;
-	}
+	r = amdgpu_fence_driver_init_ring(ring);
+	if (r)
+		return r;
 
 	r = amdgpu_wb_get(adev, &ring->rptr_offs);
 	if (r) {
@@ -369,6 +364,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 		gpu_sched->sched[gpu_sched->num_scheds++] = &ring->sched;
 	}
 
+	ring->idx = adev->num_rings++;
+	adev->rings[ring->idx] = ring;
+
 	return 0;
 
 err:
@@ -386,8 +384,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 void amdgpu_ring_fini(struct amdgpu_ring *ring)
 {
 
-	/* Not to finish a ring which is not initialized */
-	if (!(ring->adev) || !(ring->adev->rings[ring->idx]))
+	if (!ring->adev)
 		return;
 
 	ring->sched.ready = false;
@@ -417,7 +414,6 @@ void amdgpu_ring_fini(struct amdgpu_ring *ring)
 	dma_fence_put(ring->vmid_wait);
 	ring->vmid_wait = NULL;
 	ring->me = 0;
-	ring->adev->rings[ring->idx] = NULL;
 	ring->adev = NULL;
 }
 
-- 
2.56.0

