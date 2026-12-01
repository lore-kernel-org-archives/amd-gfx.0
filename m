Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6383606A338
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 10:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=QenT4J1T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5245810F79C;
	Tue,  1 Dec 2026 10:40:04 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 101FA10F79E
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 10:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=NVa2ltrVm7xtr4C454lxq2e0a0cfXH4Sf2tRgZu8GBI=; t=1796121597; x=2111481597; 
 b=QenT4J1TQdz8u+BG72aRGNi56ptwjIG2m83B2AzHvEZlnjCyeeI0XZMUY596V3Tn8mimPoWqlZr
 zS1yCQ6/qmJaA2nOsr/s9nvRYNhrFZaX3PL9wq6yDGqYncbm6b7wWKmGHh/yDDeu0ASuoNDzE2se/
 9uYato8OudaOIZ8OONRXLB0oDlgnUQ5752mksTwzUhoikTnH3l5lhdAwn5njJh3nNA4KaAEPdK58y
 e+agn6eehgHrilH0iRpR8sM1dRE+fkECPrgOisoRaMRapCbK/4sCisL4QsgV1Pgqex4nPCY+YP3Dg
 Bf0q8F0/54LnneGdEEr144Cb2PRmPXDDj2HA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xYLHA-00000000bCh-2grh; Tue, 01 Dec 2026 11:39:56 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [RFC v2 3/4] drm/amdgpu: Unconfuse amdgpu_ring_init()
Date: Tue,  1 Dec 2026 10:39:52 +0000
Message-ID: <20261201103953.74817-4-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201103953.74817-1-tvrtko.ursulin@igalia.com>
References: <20261201103953.74817-1-tvrtko.ursulin@igalia.com>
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
index 2a2b4c39c289..f82352078646 100644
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
@@ -230,21 +233,13 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 	else if (ring == &adev->sdma.instance[0].page)
 		sched_hw_submission = 256;
 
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
 
 	ring->rptr_offs = AMDGPU_RING_WB_INVALID;
 	ring->wptr_offs = AMDGPU_RING_WB_INVALID;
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

