Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCF2606A68F
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ktl+gdR2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6A88113001;
	Thu, 17 Dec 2026 13:04:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B52B210E49C;
 Thu, 17 Dec 2026 13:04:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6CE8244634;
 Thu, 17 Dec 2026 13:04:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7AB1F01564;
 Thu, 17 Dec 2026 13:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512650;
 bh=BJrNWEAH7fNxj27NSHOy+u1cgYjsYdIe2589L79pgXc=;
 h=From:To:Cc:Subject:Date;
 b=Ktl+gdR2PlKr8QP1r85TXTynxWLO/pbtriMbeaWgg3BlMqdubwpRWj+gP5YCkF3Lr
 glgDH6CBWd6vygv1bi+9h/m5jyaa0FrxOF50aYw1E5uqzpoHB6pM7jVdqpRzYUUZJX
 4IwOb+DeYm76WINLVKB/wGwqgoNcB28zg5JFjYFfX1Nf5tsMCti8veOiAS1nXsY9/J
 0pTBmjdLARTCADpZjLVWQMMIvm8myyfRWKsaUESdRJUcN1urRY7oT0B3Uk/JUEfjbJ
 YpHx3LTgllTrIB6Yu21Vb/M9J7fGTGjKAVPk34lH3eZEgVAoe7KSGMooIFhJp6/Des
 WM0segK6aVVgQ==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH] drm/amdgpu/gfx9: don't run isolation hooks under spinlocks
Date: Thu, 17 Dec 2026 08:04:08 -0500
Message-ID: <20261217130408.2741153-1-sashal@kernel.org>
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

On Vega, Raven and Renoir with recent CP firmware and MCBP enabled
(amdgpu.mcbp=1, or any SR-IOV VF), every gfx submission takes a mutex
with a spinlock held, and any process that can open the render node
triggers it. This gives "sleeping function called from invalid context"
warnings, and when the mutex is contended or enforce_isolation makes
the hook msleep(), the task schedules while atomic. The muxer also
replays preempted work from a timer, where the same happens in softirq
context. With MCBP off, root can reach the same through the
amdgpu_preempt_ib debugfs file.

On these parts the cleaner shader is enabled, so the gfx ring's
begin_use and end_use hooks always take enforce_isolation_mutex, and
with enforce_isolation on they can also msleep() or stop the KFD
scheduler. Two paths call them on the real gfx ring with a spinlock
held:

 - With MCBP, the software ring muxer copies every gfx submission to
   the real ring under mux->lock, and resubmits preempted work from a
   timer callback.

 - gfx_v9_0_ring_preempt_ib() allocates space on the gfx ring while
   holding the KIQ ring_lock with interrupts off. The muxer calls it
   under mux->lock, and root can call it through the amdgpu_preempt_ib
   debugfs file.

With MCBP the real ring only receives what the muxer copies from the
software rings, plus kernel internal setup and test packets. The
copies made in process context already run inside the software ring's
own hooks. Skip the hooks on the real ring in that case, so the timer
replay no longer runs them at all. In gfx_v9_0_ring_preempt_ib(),
allocate the gfx ring space outside the KIQ lock, as
gfx_v9_0_reset_kgq() does, and undo it if the KIQ allocation fails.

Found with slockdep.

Fixes: 99808926d0ea ("drm/amdgpu/gfx9: Add Cleaner Shader Support for GFX9.x GPUs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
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

