Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04641606A681
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWJ5jCv9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E9C410EAEC;
	Fri, 18 Dec 2026 01:10:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFEC610F16D;
 Fri, 18 Dec 2026 01:10:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C776245B73;
 Fri, 18 Dec 2026 01:10:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E602A1F000D9;
 Fri, 18 Dec 2026 01:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797556226;
 bh=yZLe7i3jPhQNwgaO6BVDKV+BR1muatyKPCRbbC3uPm0=;
 h=From:To:Cc:Subject:Date;
 b=FWJ5jCv9y/joQ00umV4ZNSnUqCpKGdfh7W7JOn/zzVykx+VITqYJKjLKRBPnxjD1D
 qaEPY0/MQxKqYSf94YYE8n6gCV7eWq8vN51Q9FobCM7o4CdNeiaQPwm611uaS5Rbvi
 7+2dDr7joQavz8xMUr9Of3MiSQTtCbY7SPDJUO1/g8IbzAtTzB21DkbHaFCo1KMgtw
 jOENg3tjxjNUcybS1uGE7wXHLTQfqgoXreHby6G3x446EoyrJg/xcirrNXCfqexESa
 TFmqX+pgoYDG4CRsL28E3bVgvrDRsoAZQBtvU3T3P9/N7r5SAl8fem7MQR8+S5L548
 KZLhIR7oMzdsQ==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH] drm/amdgpu: release the isolation reference taken by begin_use
Date: Thu, 17 Dec 2026 20:10:24 -0500
Message-ID: <20261218011024.1678754-1-sashal@kernel.org>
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

Writing to the enforce_isolation sysfs file while a gfx or compute
submission is between amdgpu_ring_alloc() and amdgpu_ring_commit() can
leave the KFD and user queue schedulers of that partition halted. On a
GPU with the cleaner shader enabled, with the setting at 1 for the
partition and KFD initialised, the ring begin_use hook takes a reference
in userq_sch_req_count and halts the schedulers if they are running, and
the end_use hook drops the reference; dropping the last one queues the
work that restarts them. Each hook decides on its own, from the value of
adev->enforce_isolation[] it reads at that moment, and the sysfs store
can change that value in between.

If the setting changes from 1 (enabled) to another value during the
submission, end_use does not drop the reference that begin_use took.
userq_sch_req_count stays above zero, so the restart work is not queued
again and the isolation code does not restart the KFD compute queues and
the gfx and compute user queues of that partition. If it changes to 1
during the submission, end_use releases a reference that begin_use never
took. If no other submission holds one, the count is already zero and
this hits the WARN_ON_ONCE() in amdgpu_gfx_kfd_sch_ctrl(). Otherwise the
count reaches zero too early, the restart work can be queued while that
other submission still holds its reference, and a later end_use can find
the count at zero and hit the WARN_ON_ONCE().

Record in the ring which partition begin_use took a reference on, if
any, and have end_use release exactly that reference, whatever the
current setting and the current partition index of the ring are. The
field is written only from amdgpu_ring_alloc() and from
amdgpu_ring_commit() or amdgpu_ring_undo(), and relies on the same
serialization of the ring's writer as ring->wptr_old.

Found while reviewing a fix for a report from slockdep.

Fixes: afefd6f24502 ("drm/amdgpu: Implement Enforce Isolation Handler for KGD/KFD serialization")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c  | 26 +++++-------------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  2 ++
 2 files changed, 7 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 0ae6e990c3102..bcf6a3262a05b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2848,6 +2848,7 @@ void amdgpu_gfx_enforce_isolation_ring_begin_use(struct amdgpu_ring *ring)
 	}
 	mutex_unlock(&adev->enforce_isolation_mutex);
 
+	ring->enforce_isolation_ref = sched_work ? idx + 1 : 0;
 	if (sched_work)
 		amdgpu_gfx_kfd_sch_ctrl(adev, idx, false);
 }
@@ -2863,30 +2864,13 @@ void amdgpu_gfx_enforce_isolation_ring_begin_use(struct amdgpu_ring *ring)
  */
 void amdgpu_gfx_enforce_isolation_ring_end_use(struct amdgpu_ring *ring)
 {
-	struct amdgpu_device *adev = ring->adev;
-	u32 idx;
-	bool sched_work = false;
-
-	if (!adev->gfx.enable_cleaner_shader)
-		return;
-
-	if (ring->xcp_id == AMDGPU_XCP_NO_PARTITION)
-		idx = 0;
-	else
-		idx = ring->xcp_id;
+	u8 ref = ring->enforce_isolation_ref;
 
-	if (idx >= MAX_XCP)
+	if (!ref)
 		return;
 
-	mutex_lock(&adev->enforce_isolation_mutex);
-	if (adev->enforce_isolation[idx] == AMDGPU_ENFORCE_ISOLATION_ENABLE) {
-		if (adev->kfd.init_complete)
-			sched_work = true;
-	}
-	mutex_unlock(&adev->enforce_isolation_mutex);
-
-	if (sched_work)
-		amdgpu_gfx_kfd_sch_ctrl(adev, idx, true);
+	ring->enforce_isolation_ref = 0;
+	amdgpu_gfx_kfd_sch_ctrl(ring->adev, ref - 1, true);
 }
 
 void amdgpu_gfx_profile_idle_work_handler(struct work_struct *work)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 6224a9f94826a..52a4c8f85b8fa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -417,6 +417,8 @@ struct amdgpu_ring {
 	bool			has_compute_vm_bug;
 	bool			no_scheduler;
 	bool			no_user_submission;
+	/* xcp index + 1 of the reference begin_use took, 0 for none */
+	u8			enforce_isolation_ref;
 	int			hw_prio;
 	unsigned 		num_hw_submission;
 	atomic_t		*sched_score;
-- 
2.53.0

