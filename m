Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AFE606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=HnL0FrZv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C722811373A;
	Fri, 18 Dec 2026 14:38:15 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 805FD11373A
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=0vwgQTBSbhlmSiUC05cPZ52p5F7zW4ytKC4I2WKY9dw=; t=1797604687; x=2112964687; 
 b=HnL0FrZvnQz+Co1agi5e/Q/JGNiG+gJpyBT/vc56gx1cQCRWZc9TbZSLkyrHgWN90c95dbeYfD+
 iHNNtqZvQ1380WGAEsl1nA9M5+UjV8FvpOgCRJ/QJvG8YDJDyd78/EYoDY07mZp/x/lB+4T0FvR01
 w4mn9WLJ2WmLYY6VTeDt+53RYDD1uaIOxNul5g1Jj9ORCcv86C5Q/J68r57b/GVBmo1C/7BKRI/dC
 SwnJCZYgrqKm/vYsjvzbQtw8/Mial42gUtzHD8KMUSWrVay0ZkXcWR1j/xBRTVkqL39emPCoMGPAA
 l7uojJUbCvdwKZ3oop6oM2nFA4OZZz4QKD/g==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xeZ5x-00000007nxV-3pyX; Fri, 18 Dec 2026 15:38:06 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Yinjie Yao <yinjie.yao@amd.com>, Ruijing Dong <ruijing.dong@amd.com>
Subject: [PATCH 3/3] drm/amdgpu: Cleanup on ring failure properly
Date: Fri, 18 Dec 2026 14:38:02 +0000
Message-ID: <20261218143802.54189-4-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143802.54189-1-tvrtko.ursulin@igalia.com>
References: <20261218143802.54189-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently if ring init fails not all, or to better say not many, objects
allocated before the failure point get freed. Failed ring can also free
the writeback offset 0 it did not allocate. Since amdgpu_ring_fini()
already somewhat handles the cleanup of partially constructed rings,
lets make it handle it fully and call it when ring init fails.

This involves marking the unallocated writeback slots so only allocated
ones can be freed and exporting new amdgpu_fence_driver_fini_ring() as a
counterpart to existing amdgpu_fence_driver_init_ring().

We also remove the conditional part of the init process which was present
ever since amdgpu was first added in commit
d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
where amdgpu_ring_init() was doing a subset of initialization steps based
on the ring->adev being NULL or not.

I am not sure what was the situation back then, but certainly in todays
code base I cannot see that any caller sets ring->adev to something before
calling amdgpu_ring_init(). Furthermore, I do not see how that would be
safe and sensible because it would leak objects which were already
initialized.

Lets just remove this special case and as a bonus only "publish" the ring
to global struct amdgpu_device once it has been successfully constructed.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
Cc: Yinjie Yao <yinjie.yao@amd.com>
Cc: Ruijing Dong <ruijing.dong@amd.com>
---
v2:
 * Cleanup the fence driver.
 * Do not double free the writeback slots.
 * Return -ENOMEM when ring backup allocation fails.

v3:
 * Always cleanup fence_drv.
 * Mark writeback slots as un-allocated earlier.

v4:
 * Track drm_sched_init called status explicitly.
 * Check fences array has been allocated before dereferencing.
 * Squashed with the conditional part-init removal patch.

v5:
 * Rebased after upstream landed
   "drm/amdgpu: clear ring backup pointer on init failure".
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 47 ++++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 82 +++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  4 ++
 4 files changed, 84 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index f6a1c1ed61f0..a1a8718feb27 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -2387,6 +2387,8 @@ static int amdgpu_device_init_schedulers(struct amdgpu_device *adev)
 				ring->name);
 			return r;
 		}
+		ring->sched_initialized = true;
+
 		r = amdgpu_uvd_entity_init(adev, ring);
 		if (r) {
 			dev_err(adev->dev,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index 1ae3203d4c09..23881c2fee53 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -575,31 +575,42 @@ void amdgpu_fence_driver_isr_toggle(struct amdgpu_device *adev, bool stop)
 	}
 }
 
-void amdgpu_fence_driver_sw_fini(struct amdgpu_device *adev)
+/**
+ * amdgpu_fence_driver_fini_ring - fini the fence driver
+ * for the requested ring.
+ *
+ * @ring: ring to fini the fence driver on
+ *
+ * Cleanup the fence driver for the requested ring (all asics).
+ */
+void amdgpu_fence_driver_fini_ring(struct amdgpu_ring *ring)
 {
-	unsigned int i, j;
+	unsigned int i;
 
-	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
-		struct amdgpu_ring *ring = adev->rings[i];
+	if (!ring)
+		return;
 
-		if (!ring || !ring->fence_drv.initialized)
-			continue;
+	if (ring->sched_initialized) {
+		drm_sched_fini(&ring->sched);
+		ring->sched_initialized = false;
+	}
 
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
+	if (ring->fence_drv.fences) {
+		for (i = 0; i <= ring->fence_drv.num_fences_mask; ++i)
+			dma_fence_put(ring->fence_drv.fences[i]);
 		kfree(ring->fence_drv.fences);
 		ring->fence_drv.fences = NULL;
-		ring->fence_drv.initialized = false;
 	}
+
+	ring->fence_drv.initialized = false;
+}
+
+void amdgpu_fence_driver_sw_fini(struct amdgpu_device *adev)
+{
+	unsigned int i;
+
+	for (i = 0; i < AMDGPU_MAX_RINGS; i++)
+		amdgpu_fence_driver_fini_ring(adev->rings[i]);
 }
 
 /**
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 9150c1f4680c..6537c4db642a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -226,6 +226,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	unsigned int max_ibs_dw;
 	int r;
 
+	if (adev->num_rings >= AMDGPU_MAX_RINGS)
+		return -EINVAL;
+
 	/* Set the hw submission limit higher for KIQ because
 	 * it's used for a number of gfx/compute tasks by both
 	 * KFD and KGD which may have outstanding fences and
@@ -239,50 +242,49 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	else if (ring == &adev->sdma.instance[0].page)
 		sched_hw_submission = 256;
 
-	if (ring->adev == NULL) {
-		if (adev->num_rings >= AMDGPU_MAX_RINGS)
-			return -EINVAL;
+	ring->rptr_offs = AMDGPU_RING_WB_INVALID;
+	ring->wptr_offs = AMDGPU_RING_WB_INVALID;
+	ring->fence_offs = AMDGPU_RING_WB_INVALID;
+	ring->trail_fence_offs = AMDGPU_RING_WB_INVALID;
+	ring->cond_exe_offs = AMDGPU_RING_WB_INVALID;
 
-		ring->adev = adev;
-		ring->num_hw_submission = sched_hw_submission;
-		ring->sched_score = sched_score;
+	ring->adev = adev;
+	ring->num_hw_submission = sched_hw_submission;
+	ring->sched_score = sched_score;
+	ring->idx = adev->num_rings;
 
-		ring->idx = adev->num_rings++;
-		adev->rings[ring->idx] = ring;
-
-		r = amdgpu_fence_driver_init_ring(ring);
-		if (r)
-			return r;
-	}
+	r = amdgpu_fence_driver_init_ring(ring);
+	if (r)
+		goto err;
 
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
@@ -337,8 +339,10 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 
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
@@ -349,12 +353,9 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 					    &ring->ring_obj,
 					    &ring->gpu_addr,
 					    (void **)&ring->ring);
-		if (r) {
-			dev_err(adev->dev, "(%d) ring create failed\n", r);
-			kvfree(ring->ring_backup);
-			ring->ring_backup = NULL;
-			return r;
-		}
+		if (r)
+			goto err;
+
 		amdgpu_ring_clear_ring(ring);
 	}
 
@@ -369,7 +370,13 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 		gpu_sched->sched[gpu_sched->num_scheds++] = &ring->sched;
 	}
 
+	adev->rings[adev->num_rings++] = ring;
+
 	return 0;
+
+err:
+	amdgpu_ring_fini(ring);
+	return r;
 }
 
 /**
@@ -382,28 +389,37 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 void amdgpu_ring_fini(struct amdgpu_ring *ring)
 {
 
-	/* Not to finish a ring which is not initialized */
-	if (!(ring->adev) || !(ring->adev->rings[ring->idx]))
+	if (!ring->adev)
 		return;
 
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
index ab9f108796c3..f2eb298ef372 100644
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
 void amdgpu_fence_driver_start_ring(struct amdgpu_ring *ring,
 				    struct amdgpu_irq_src *irq_src,
 				    unsigned irq_type);
@@ -311,6 +314,7 @@ struct amdgpu_ring {
 	/* backups for resets */
 	uint32_t		*ring_backup;
 	unsigned int		ring_backup_entries_to_copy;
+	bool			sched_initialized;
 	bool			reemit;
 	struct amdgpu_fence	*guilty_fence;
 	unsigned		rptr_offs;
-- 
2.56.1

