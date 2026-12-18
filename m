Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E03E606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=XJQKZx4y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0F83113746;
	Fri, 18 Dec 2026 14:38:15 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D271310F20F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=vmfGXgH29LSHGRBMWRzMRHie7P2XJJba+K3wKzpWYFk=; t=1797604686; x=2112964686; 
 b=XJQKZx4yGJmKFqP4FuwLST2Ysdzkg5Cy3Voa0HqenHJjScmT9JWnFFANTYwBYE3dGh8eCnfsaLy
 u5EOkQPo8iLTSObPmt5wlflCxrdHtPSpuHRPk/xq41muvHWcVY1RplXDTUYwFqwMq7G5BVme4xW2F
 7CvDX4MN7AG0Kjd5q0vXVOfUptgum5x1V0XQAcX01BN8AjkKAqhOH8u7mINJinpNpns2Amj//GYuD
 FVYwih8rdfFIkzV8B2QytT3vWxCWnT5DBKyovhlql2r9wa4nCba0ricNeblAF1XoWmqzpHxgDDFmC
 kN5Kap/GmdH2WHmwNk9nPuh0LEFzLjYusaMg==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xeZ5x-00000007nxN-1AAX; Fri, 18 Dec 2026 15:38:05 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Yinjie Yao <yinjie.yao@amd.com>, Ruijing Dong <ruijing.dong@amd.com>
Subject: [PATCH 2/3] drm/amdgpu: Remove return value from
 amdgpu_fence_driver_start_ring()
Date: Fri, 18 Dec 2026 14:38:01 +0000
Message-ID: <20261218143802.54189-3-tvrtko.ursulin@igalia.com>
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

amdgpu_fence_driver_start_ring() cannot fail so lets remove the return
value from it.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
Cc: Yinjie Yao <yinjie.yao@amd.com>
Cc: Ruijing Dong <ruijing.dong@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c | 8 +++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c  | 6 +-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h  | 6 +++---
 3 files changed, 7 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index 66ff53ad52f8..1ae3203d4c09 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -402,11 +402,10 @@ void amdgpu_fence_update_start_timestamp(struct amdgpu_ring *ring, uint32_t seq,
  * Make the fence driver ready for processing (all asics).
  * Not all asics have all rings, so each asic will only
  * start the fence driver on the rings it has.
- * Returns 0 for success, errors for failure.
  */
-int amdgpu_fence_driver_start_ring(struct amdgpu_ring *ring,
-				   struct amdgpu_irq_src *irq_src,
-				   unsigned int irq_type)
+void amdgpu_fence_driver_start_ring(struct amdgpu_ring *ring,
+				    struct amdgpu_irq_src *irq_src,
+				    unsigned int irq_type)
 {
 	struct amdgpu_device *adev = ring->adev;
 	uint64_t index;
@@ -428,7 +427,6 @@ int amdgpu_fence_driver_start_ring(struct amdgpu_ring *ring,
 
 	DRM_DEV_DEBUG(adev->dev, "fence driver on ring %s use gpu addr 0x%016llx\n",
 		      ring->name, ring->fence_drv.gpu_addr);
-	return 0;
 }
 
 /**
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index de21100d3c09..9150c1f4680c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -314,11 +314,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	*ring->cond_exe_cpu_addr = 1;
 
 	if (ring->funcs->type != AMDGPU_RING_TYPE_CPER) {
-		r = amdgpu_fence_driver_start_ring(ring, irq_src, irq_type);
-		if (r) {
-			dev_err(adev->dev, "failed initializing fences (%d).\n", r);
-			return r;
-		}
+		amdgpu_fence_driver_start_ring(ring, irq_src, irq_type);
 
 		max_ibs_dw = ring->funcs->emit_frame_size +
 			     amdgpu_ring_max_ibs(ring->funcs->type) * ring->funcs->emit_ib_size;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 6224a9f94826..ab9f108796c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -163,9 +163,9 @@ void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
 					     struct amdgpu_fence *guilty_fence);
 
 int amdgpu_fence_driver_init_ring(struct amdgpu_ring *ring);
-int amdgpu_fence_driver_start_ring(struct amdgpu_ring *ring,
-				   struct amdgpu_irq_src *irq_src,
-				   unsigned irq_type);
+void amdgpu_fence_driver_start_ring(struct amdgpu_ring *ring,
+				    struct amdgpu_irq_src *irq_src,
+				    unsigned irq_type);
 void amdgpu_fence_driver_hw_init(struct amdgpu_device *adev);
 void amdgpu_fence_driver_hw_fini(struct amdgpu_device *adev);
 int amdgpu_fence_driver_sw_init(struct amdgpu_device *adev);
-- 
2.56.1

