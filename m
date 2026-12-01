Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B613606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 15:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=hzT65n0k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A286410FA32;
	Tue,  1 Dec 2026 15:42:44 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7090C10FA31
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 15:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=TuIemBA8/w02VTGqeVlfeyNYLPA0qGDNJMeQd6RDx/Y=; t=1796139757; x=2111499757; 
 b=hzT65n0kb0d/0z+zC21tI+JbTddUctaXgBLYM+WDRlzmIZ21z82CkJHYw6sa7cduQGpGUr4QmsW
 xrTmH2eDPwOnJwL3eaNQS4BZuLvgWRTqZfKwoEMCn1h+SE/EygL4qtoZ5uEP+r++1nhwpAkKEv7P2
 o1q9kETyZZJINeHY0CIKMoQuIxlRBbye7EhC/Vpds1E473lIt4/fYpa1OvkSKkzaFfYtrViGkySkZ
 YGV+Od++MvIZNqKf5odlX1x0MRgZEV4dwaPmUIIZyLwvzLM0OaUyUFZO1DA+yKCzRT41kcn77d9bj
 GTeAIXvL/U+4bnU0mTMOthieYMOUfCHQZynw==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xYQ04-00000000ilD-00Dc; Tue, 01 Dec 2026 16:42:35 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [RFC v3 2/4] drm/amdgpu: Cleanup on ring failure
Date: Tue,  1 Dec 2026 15:42:30 +0000
Message-ID: <20261201154232.78320-3-tvrtko.ursulin@igalia.com>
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

Currently if ring init fails not all, or to better say not many, objects
allocated before the failure point get freed.

amdgpu_ring_fini() already somewhat handles the cleanup of partially
constructed rings so lets make it handle it fully and call it when ring
init fails.

This involves marking the unallocated writeback slots so only allocated
ones can be freed and exporting new amdgpu_fence_driver_fini_ring() as a
counterpart to existing amdgpu_fence_driver_init_ring().

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
---
v2:
 * Cleanup the fence driver.
 * Do not double free the writeback slots.
 * Return -ENOMEM when ring backup allocation fails.

v3:
 * Always cleanup fence_drv.
 * Mark writeback slots as un-allocated earlier.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c | 56 +++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c  | 57 ++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h  |  3 ++
 3 files changed, 76 insertions(+), 40 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index 58219aa04013..3c85db006b6b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -577,31 +577,43 @@ void amdgpu_fence_driver_isr_toggle(struct amdgpu_device *adev, bool stop)
 	}
 }
 
+/**
+ * amdgpu_fence_driver_fini_ring - fini the fence driver
+ * for the requested ring.
+ *
+ * @ring: ring to fini the fence driver on
+ *
+ * Cleanup the fence driver for the requested ring (all asics).
+ */
+void amdgpu_fence_driver_fini_ring(struct amdgpu_ring *ring)
+{
+	unsigned int i;
+
+	if (!ring)
+		return;
+
+	/*
+	 * Notice we check for sched.ops since there's some
+	 * override on the meaning of sched.ready by amdgpu.
+	 * The natural check would be sched.ready, which is
+	 * set as drm_sched_init() finishes...
+	 */
+	if (ring->sched.ops)
+		drm_sched_fini(&ring->sched);
+
+	for (i = 0; i <= ring->fence_drv.num_fences_mask; ++i)
+		dma_fence_put(ring->fence_drv.fences[i]);
+	kfree(ring->fence_drv.fences);
+	ring->fence_drv.fences = NULL;
+	ring->fence_drv.initialized = false;
+}
+
 void amdgpu_fence_driver_sw_fini(struct amdgpu_device *adev)
 {
-	unsigned int i, j;
+	unsigned int i;
 
-	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
-		struct amdgpu_ring *ring = adev->rings[i];
-
-		if (!ring || !ring->fence_drv.initialized)
-			continue;
-
-		/*
-		 * Notice we check for sched.ops since there's some
-		 * override on the meaning of sched.ready by amdgpu.
-		 * The natural check would be sched.ready, which is
-		 * set as drm_sched_init() finishes...
-		 */
-		if (ring->sched.ops)
-			drm_sched_fini(&ring->sched);
-
-		for (j = 0; j <= ring->fence_drv.num_fences_mask; ++j)
-			dma_fence_put(ring->fence_drv.fences[j]);
-		kfree(ring->fence_drv.fences);
-		ring->fence_drv.fences = NULL;
-		ring->fence_drv.initialized = false;
-	}
+	for (i = 0; i < AMDGPU_MAX_RINGS; i++)
+		amdgpu_fence_driver_fini_ring(adev->rings[i]);
 }
 
 /**
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 71cabb884ac2..999b9fe72f63 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -230,6 +230,12 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	else if (ring == &adev->sdma.instance[0].page)
 		sched_hw_submission = 256;
 
+	ring->rptr_offs = AMDGPU_RING_WB_INVALID;
+	ring->wptr_offs = AMDGPU_RING_WB_INVALID;
+	ring->fence_offs = AMDGPU_RING_WB_INVALID;
+	ring->trail_fence_offs = AMDGPU_RING_WB_INVALID;
+	ring->cond_exe_offs = AMDGPU_RING_WB_INVALID;
+
 	if (ring->adev == NULL) {
 		if (adev->num_rings >= AMDGPU_MAX_RINGS)
 			return -EINVAL;
@@ -249,31 +255,31 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	r = amdgpu_wb_get(adev, &ring->rptr_offs);
 	if (r) {
 		dev_err(adev->dev, "(%d) ring rptr_offs wb alloc failed\n", r);
-		return r;
+		goto err;
 	}
 
 	r = amdgpu_wb_get(adev, &ring->wptr_offs);
 	if (r) {
 		dev_err(adev->dev, "(%d) ring wptr_offs wb alloc failed\n", r);
-		return r;
+		goto err;
 	}
 
 	r = amdgpu_wb_get(adev, &ring->fence_offs);
 	if (r) {
 		dev_err(adev->dev, "(%d) ring fence_offs wb alloc failed\n", r);
-		return r;
+		goto err;
 	}
 
 	r = amdgpu_wb_get(adev, &ring->trail_fence_offs);
 	if (r) {
 		dev_err(adev->dev, "(%d) ring trail_fence_offs wb alloc failed\n", r);
-		return r;
+		goto err;
 	}
 
 	r = amdgpu_wb_get(adev, &ring->cond_exe_offs);
 	if (r) {
 		dev_err(adev->dev, "(%d) ring cond_exec_polling wb alloc failed\n", r);
-		return r;
+		goto err;
 	}
 
 	ring->fence_gpu_addr =
@@ -308,7 +314,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 		r = amdgpu_fence_driver_start_ring(ring, irq_src, irq_type);
 		if (r) {
 			dev_err(adev->dev, "failed initializing fences (%d).\n", r);
-			return r;
+			goto err;
 		}
 
 		max_ibs_dw = ring->funcs->emit_frame_size +
@@ -332,8 +338,10 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 
 	if (!ring->ring_backup) {
 		ring->ring_backup = kvzalloc(ring->ring_size, GFP_KERNEL);
-		if (!ring->ring_backup)
-			return -ENOMEM;
+		if (!ring->ring_backup) {
+			r = -ENOMEM;
+			goto err;
+		}
 	}
 
 	/* Allocate ring buffer */
@@ -344,11 +352,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 					    &ring->ring_obj,
 					    &ring->gpu_addr,
 					    (void **)&ring->ring);
-		if (r) {
-			dev_err(adev->dev, "(%d) ring create failed\n", r);
-			kvfree(ring->ring_backup);
-			return r;
-		}
+		if (r)
+			goto err;
+
 		amdgpu_ring_clear_ring(ring);
 	}
 
@@ -364,6 +370,10 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	}
 
 	return 0;
+
+err:
+	amdgpu_ring_fini(ring);
+	return r;
 }
 
 /**
@@ -382,22 +392,33 @@ void amdgpu_ring_fini(struct amdgpu_ring *ring)
 
 	ring->sched.ready = false;
 
-	amdgpu_wb_free(ring->adev, ring->rptr_offs);
-	amdgpu_wb_free(ring->adev, ring->wptr_offs);
+	amdgpu_fence_driver_fini_ring(ring);
 
-	amdgpu_wb_free(ring->adev, ring->cond_exe_offs);
-	amdgpu_wb_free(ring->adev, ring->trail_fence_offs);
-	amdgpu_wb_free(ring->adev, ring->fence_offs);
+	if (ring->rptr_offs != AMDGPU_RING_WB_INVALID)
+		amdgpu_wb_free(ring->adev, ring->rptr_offs);
+	if (ring->wptr_offs != AMDGPU_RING_WB_INVALID)
+		amdgpu_wb_free(ring->adev, ring->wptr_offs);
+
+	if (ring->cond_exe_offs != AMDGPU_RING_WB_INVALID)
+		amdgpu_wb_free(ring->adev, ring->cond_exe_offs);
+	if (ring->trail_fence_offs != AMDGPU_RING_WB_INVALID)
+		amdgpu_wb_free(ring->adev, ring->trail_fence_offs);
+	if (ring->fence_offs != AMDGPU_RING_WB_INVALID)
+		amdgpu_wb_free(ring->adev, ring->fence_offs);
 
 	amdgpu_bo_free_kernel(&ring->ring_obj,
 			      &ring->gpu_addr,
 			      (void **)&ring->ring);
+	ring->ring_obj = NULL;
+
 	kvfree(ring->ring_backup);
 	ring->ring_backup = NULL;
 
 	dma_fence_put(ring->vmid_wait);
 	ring->vmid_wait = NULL;
 	ring->me = 0;
+	ring->adev->rings[ring->idx] = NULL;
+	ring->adev = NULL;
 }
 
 /**
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index b2040f80b7f2..9e9565b0e286 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -66,6 +66,8 @@ enum amdgpu_ring_priority_level {
 /* Ensure the execution in case of preemption or reset */
 #define AMDGPU_FENCE_FLAG_EXEC          (1 << 3)
 
+#define AMDGPU_RING_WB_INVALID (~0u)
+
 #define to_amdgpu_ring(s) container_of((s), struct amdgpu_ring, sched)
 
 enum amdgpu_ring_type {
@@ -163,6 +165,7 @@ void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
 					     struct amdgpu_fence *guilty_fence);
 
 int amdgpu_fence_driver_init_ring(struct amdgpu_ring *ring);
+void amdgpu_fence_driver_fini_ring(struct amdgpu_ring *ring);
 int amdgpu_fence_driver_start_ring(struct amdgpu_ring *ring,
 				   struct amdgpu_irq_src *irq_src,
 				   unsigned irq_type);
-- 
2.56.0

