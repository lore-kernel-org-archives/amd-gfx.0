Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9AD606A691
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brMtBXvZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5262C10E095;
	Fri, 18 Dec 2026 01:10:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99DD510EAD5;
 Fri, 18 Dec 2026 01:10:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1BE5661829;
 Fri, 18 Dec 2026 01:10:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111331F000DE;
 Fri, 18 Dec 2026 01:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797556210;
 bh=ciB95c37TEtmu6VUSbZkytkVfMX8zQAdp07XPs5XjcM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=brMtBXvZA4pJ9gbCLcrZEA61gw+tc1xn/0x5mIexWWTCoO4T2WxvpYA+TDkekVUQ9
 A06s3PCzRN7rhzzqR+8e8nOOq3mnjS5MyOwBnNFs1j967+TAWw50cQpWSxpFNGNS/s
 BmylQqkMj7TehQTb9rMPynosvjpN1lge78Cj5GiklEkxiGKXAG9PdbPvxpJoYNpink
 k6nqILz+qDcdAD/vsouE3pjMw9sgrjTNPzh9+KfG7+Wy+CqTvytfna+drrSCvqwBv8
 Op7tXkg0krVOS5J7vIq9pYw0MmzMOr0OEQmyWX4EGkv1Onv2EEaZkrlZbyde4QMIWh
 Vpa50IlEJ2GMw==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v2 2/2] drm/amdgpu/gfx9: don't run isolation hooks under
 spinlocks
Date: Thu, 17 Dec 2026 20:10:07 -0500
Message-ID: <20261218011007.1667543-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218011007.1667543-1-sashal@kernel.org>
References: <20261218011007.1667543-1-sashal@kernel.org>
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

On Vega, Raven and Renoir with recent CP firmware and MCBP enabled
(amdgpu.mcbp=1, or any SR-IOV VF), gfx submissions take a mutex with a
spinlock held, and any process that can open the render node triggers
it. This gives "sleeping function called from invalid context"
warnings, and when the mutex is contended or enforce_isolation makes
the hook msleep(), the task schedules while atomic. The muxer also
replays preempted work from a timer, where the same happens in softirq
context. With MCBP off, root can reach the same through the
amdgpu_preempt_ib debugfs file.

On these parts the cleaner shader is enabled, so the gfx ring's
begin_use and end_use hooks always take enforce_isolation_mutex, and
with enforce_isolation on they can also msleep() or stop the KFD
scheduler. These two paths call them on the real gfx ring with a
spinlock held:

 - With MCBP, the software ring muxer copies gfx submissions to the
   real ring under mux->lock, and resubmits preempted work from a
   timer callback.

 - gfx_v9_0_ring_preempt_ib() allocates space on the gfx ring while
   holding the KIQ ring_lock with interrupts off. The muxer calls it
   under mux->lock, and root can call it through the amdgpu_preempt_ib
   debugfs file.

With MCBP the real ring only receives what the muxer copies from the
software rings, plus kernel internal setup, test and preemption
packets. The copies made in process context already run inside the
software ring's own hooks. Skip the hooks on the real ring in that
case, so the timer replay no longer runs them at all. In
gfx_v9_0_ring_preempt_ib(), allocate the gfx ring space before taking
the KIQ lock, and undo it if the KIQ allocation fails.

The amdgpu_preempt_ib debugfs file has one more such path: when the
ring still has unsignaled fences after the preemption, it runs the
scheduler's pending jobs again while holding the scheduler's
job_list_lock. With MCBP off this can run the real ring's hooks, and
amdgpu_vm_flush() takes a mutex there regardless of the hooks. This
change does not touch that path.

The timer replay is the one copy that does not run inside a software
ring's hooks. Before this change, with enforce_isolation on, the real
ring's hooks made it stop the KFD scheduler, or keep it stopped, from
softirq context, through mutex_lock() and possibly msleep() and
cancel_delayed_work_sync(). With the previous patch, the isolation
handler counts the fences of the software rings, and the muxer only
arms the replay while the preempted job still has fences emitted. So
if enforce_isolation stays enabled from the preempted job's submission
to the replay, the begin_use hook of that job's software ring stopped
the KFD scheduler, or kept it stopped, if KFD is initialized, and the
handler does not restart it before those fences signal, which normally
happens when the replayed packets complete. In that case, skipping the
hooks on the real ring does not let the KFD scheduler restart while
the preempted job's fences are outstanding.

Found with slockdep.

Fixes: 99808926d0ea ("drm/amdgpu/gfx9: Add Cleaner Shader Support for GFX9.x GPUs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes in v2:
 - Code unchanged.
 - New paragraph on the timer replay and the KFD scheduler, which 1/2
   keeps stopped while the preempted job's fences are outstanding, as
   long as enforce_isolation stays enabled.
 - New paragraph on the job recovery in the amdgpu_preempt_ib debugfs
   file, which runs jobs under job_list_lock and is not changed here;
   "Two paths" is now "These two paths".
 - "every gfx submission" is now "gfx submissions", since the muxer
   skips some copies; the real ring's input also lists preemption
   packets; the preempt_ib sentence no longer compares with
   gfx_v9_0_reset_kgq(), which allocates after dropping the KIQ lock.

v1: https://lore.kernel.org/all/20261217130408.2741153-1-sashal@kernel.org/

 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
index 411aa5e6d280a..0208fde432363 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
@@ -5840,10 +5840,13 @@ static int gfx_v9_0_ring_preempt_ib(struct amdgpu_ring *ring)
 	if (!kiq->pmf || !kiq->pmf->kiq_unmap_queues)
 		return -EINVAL;
 
+	amdgpu_ring_alloc(ring, 13);
+
 	spin_lock_irqsave(&kiq->ring_lock, flags);
 
 	if (amdgpu_ring_alloc(kiq_ring, kiq->pmf->unmap_queues_size)) {
 		spin_unlock_irqrestore(&kiq->ring_lock, flags);
+		amdgpu_ring_undo(ring);
 		return -ENOMEM;
 	}
 
@@ -5851,7 +5854,6 @@ static int gfx_v9_0_ring_preempt_ib(struct amdgpu_ring *ring)
 	amdgpu_ring_set_preempt_cond_exec(ring, false);
 
 	ring->trail_seq += 1;
-	amdgpu_ring_alloc(ring, 13);
 	gfx_v9_0_ring_emit_fence(ring, ring->trail_fence_gpu_addr,
 				 ring->trail_seq, AMDGPU_FENCE_FLAG_EXEC | AMDGPU_FENCE_FLAG_INT);
 
@@ -7577,6 +7579,18 @@ static void gfx_v9_0_ring_end_use_compute(struct amdgpu_ring *ring)
 	amdgpu_gfx_enforce_isolation_ring_end_use(ring);
 }
 
+static void gfx_v9_0_ring_begin_use_gfx(struct amdgpu_ring *ring)
+{
+	if (!ring->adev->gfx.mcbp)
+		amdgpu_gfx_enforce_isolation_ring_begin_use(ring);
+}
+
+static void gfx_v9_0_ring_end_use_gfx(struct amdgpu_ring *ring)
+{
+	if (!ring->adev->gfx.mcbp)
+		amdgpu_gfx_enforce_isolation_ring_end_use(ring);
+}
+
 static const struct amd_ip_funcs gfx_v9_0_ip_funcs = {
 	.name = "gfx_v9_0",
 	.early_init = gfx_v9_0_early_init,
@@ -7648,8 +7662,8 @@ static const struct amdgpu_ring_funcs gfx_v9_0_ring_funcs_gfx = {
 	.emit_mem_sync = gfx_v9_0_emit_mem_sync,
 	.emit_cleaner_shader = gfx_v9_0_ring_emit_cleaner_shader,
 	.reset = gfx_v9_0_reset_kgq,
-	.begin_use = amdgpu_gfx_enforce_isolation_ring_begin_use,
-	.end_use = amdgpu_gfx_enforce_isolation_ring_end_use,
+	.begin_use = gfx_v9_0_ring_begin_use_gfx,
+	.end_use = gfx_v9_0_ring_end_use_gfx,
 };
 
 static const struct amdgpu_ring_funcs gfx_v9_0_sw_ring_funcs_gfx = {
-- 
2.53.0

