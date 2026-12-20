Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A93606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 17:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjodhcuS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3159B10E1B8;
	Sun, 20 Dec 2026 17:17:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 954CC10E1B8;
 Sun, 20 Dec 2026 17:17:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BDB19600FC;
 Sun, 20 Dec 2026 17:17:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C381F000D9;
 Sun, 20 Dec 2026 17:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797787052;
 bh=+rMk+gnamJ1avCmCwJUxpZGARpM4rywrETGQzgTG2wQ=;
 h=From:To:Cc:Subject:Date;
 b=RjodhcuSERNRdc6nxMOjygG1RIHa9tptjNys6gZUa4mH1PbgexIvsxTvOOK1GDk7v
 lQbKUMw0Bm/FqszRvUCKQZQ4wgkto/6Cwuo0JP0gRiGXADqy973o4I32SIJgU8plBR
 6vBXke3C9fLO7n3xBKWO1N8/a4JL7r1qc1m+cerPJ8qjeqAW03WyeHoANQEuIvv8ti
 CL/tMW8hb7NqcAElQ3rJkk71t1NDN3/px8JHyX225AqUzvLK8ObaZheiMb2vpbJhYE
 RuzNTQf4KezsD2rIwKORjHWfODg2YhXab5e9gtAQLFdOH9NqrnzUQ9dX4W8TIIExAh
 AqYjv+ePBSlrg==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: serialize writers of the amdgpu_preempt_ib
 debugfs file
Date: Sun, 20 Dec 2026 12:17:30 -0500
Message-ID: <20261220171730.3509364-1-sashal@kernel.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When two writes of a ring index to the root-only amdgpu_preempt_ib
debugfs file overlap, both can run the preemption test on that ring. Each
stops the scheduler, requests the preemption and, if work was left,
swaps out the fences and resubmits every pending job. Unfinished jobs
can then be submitted twice, the first call to finish restarts the
scheduler while the other one is still working on the ring, and on
gfx9, SDMA and VPE rings the packets of both calls can interleave.

The handler used to hold the per-device reset mutex, which kept such
callers apart. Since the reset lock became an rw_semaphore it only takes
the read side.

Serialize the handler with a per-device mutex and check for a failed
earlier preemption under it. The write side of the reset semaphore is
not used instead: while it is held, some GPU TLB flush paths skip
their flush, expecting the reset to do it.

Found while reviewing a fix for a report from slockdep.

Fixes: 6049db43d6dd ("drm/amdgpu: change reset lock from mutex to rw_semaphore")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on amd-staging-drm-next at e7b61e848adb. It does not depend on any
other patch and also applies as is to v7.4-rc7 and to next-20261218.

 drivers/gpu/drm/amd/amdgpu/amdgpu.h         |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c | 20 +++++++++++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c  |  1 +
 3 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index ee64efdce2aed..a78c60807e0e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -954,6 +954,8 @@ struct amdgpu_device {
 #endif
 
 	struct mutex			benchmark_mutex;
+	/* serializes the amdgpu_preempt_ib debugfs test */
+	struct mutex			ib_preempt_mutex;
 
 	bool                            scpm_enabled;
 	uint32_t                        scpm_status;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
index 2d786639d0810..41d0a1d8331d6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
@@ -2033,19 +2033,25 @@ static int amdgpu_debugfs_ib_preempt(void *data, u64 val)
 	    !ring->funcs->preempt_ib)
 		return -EINVAL;
 
-	/* the last preemption failed */
-	if (ring->trail_seq != le32_to_cpu(*ring->trail_fence_cpu_addr))
-		return -EBUSY;
-
 	length = ring->fence_drv.num_fences_mask + 1;
 	fences = kzalloc_objs(*fences, length);
 	if (!fences)
 		return -ENOMEM;
 
+	r = mutex_lock_killable(&adev->ib_preempt_mutex);
+	if (r)
+		goto pro_end;
+
 	/* Avoid accidently unparking the sched thread during GPU reset */
 	r = down_read_killable(&adev->reset_domain->sem);
 	if (r)
-		goto pro_end;
+		goto unlock_mutex;
+
+	/* the last preemption failed */
+	if (ring->trail_seq != le32_to_cpu(*ring->trail_fence_cpu_addr)) {
+		r = -EBUSY;
+		goto unlock;
+	}
 
 	/* stop the scheduler */
 	drm_sched_wqueue_stop(&ring->sched);
@@ -2084,8 +2090,12 @@ static int amdgpu_debugfs_ib_preempt(void *data, u64 val)
 	/* restart the scheduler */
 	drm_sched_wqueue_start(&ring->sched);
 
+unlock:
 	up_read(&adev->reset_domain->sem);
 
+unlock_mutex:
+	mutex_unlock(&adev->ib_preempt_mutex);
+
 pro_end:
 	kfree(fences);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764a..6c03b13a207fa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -3915,6 +3915,7 @@ int amdgpu_device_init(struct amdgpu_device *adev,
 	mutex_init(&adev->notifier_lock);
 	mutex_init(&adev->pm.stable_pstate_ctx_lock);
 	mutex_init(&adev->benchmark_mutex);
+	mutex_init(&adev->ib_preempt_mutex);
 	mutex_init(&adev->gfx.reset_sem_mutex);
 
 	/* Associate locks with lockdep classes for ordering validation */
-- 
2.53.0

