Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A91606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 06:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeiY9epp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1496210EA0B;
	Wed,  2 Dec 2026 06:39:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16D9410EA0B;
 Wed,  2 Dec 2026 06:39:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C83C61D4C;
 Wed,  2 Dec 2026 06:39:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796193544;
 b=RUoJI1tyGJU3HsTCDjb1rMO6f1NdjxcjpUf8R+/miZGWgRW/AgQGjRTf1TdhTY9n1Zic
 18DrfNCh7+U/NPIBQoOJPXtxhEGMx/JR8wQLpsKFqAuxDaCrgHW7+F+20ve7ZWEm9faIp
 kl2DtoIIAPTUrWtfEUq/kFs6MbHnLfHtU5pWKPRoJ8BGNDzk4xuzG2QbOAM72Vk83JbZr
 dqOixT2F/yBXzCZIH7sjfbWG4qH5i/KySCiKgdx+m9Y8d0oqW1zcmQJOLbpI0hN2lYiqG
 yG+VNhpdgJUFf8EcLqnr6rRGxiSK/e2xvDLm7c7vAEBxcP5fbxaa31s8mNNhnpr+wqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796193544;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Ez2wCbqR6eXwjbYzbTVfZu40L9AcwH+1hwAEsZpvEwk=;
 b=RNdKxUusEvQVnuG+u61ahsgMB7IAtOanEcYJrzKhUcew9ELzRr+4ZzKMxIPxnBoCVFpT
 NAU/b6WbE6UPRA1PZXq2/VePaB+EBTzszcmINye+DMKtI6QatUhBDSAKzcIvOx64ALkIE
 seDzLFGtSPBlfTW4SIEabXmUlU1hWh8fxcz/lKpNnIP0+xXopgnki5yvqryuxJhj/vfNV
 M6szW/ZiRPP5GNPbt1YcCPSZLmb7qbUUBOVoQljj9ho8kbCU3VDkLZgmUzHBlT1oIUqlQ
 vCBAT8e4oUCOib83+nUEvPrIBV7XYo2ZO8hgK2hZFwp9jd7GH/Vx7sBv9HMRbaKJ2eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D2C2E1F00896;
 Wed,  2 Dec 2026 06:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796193544;
 bh=Ez2wCbqR6eXwjbYzbTVfZu40L9AcwH+1hwAEsZpvEwk=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=SeiY9eppOygOJd4dSZI2lpwbrWzqitulLTqvHgVcEPjo4Y1ONclbtSITH/bk+WJVW
 RPttL2VlBZTbrYtD97fcQfYfHIaU71PJ+x2HiyU5xFN3XqDWAWQISs79MrVPV/LpXj
 GakO9guVVcov7yui+zLZpVmGi3SSND+ukbXeWJ2Kje3SxDiSYY7PQqEbeFL+qFnRuL
 rhijlYH9VBiAcV3bGqn320XFMtsnNxCkVdRuiBCnzJI+k2gPdZAXqrQ0UirX5J+75/
 sGgm6DiaUrDwXaykvSHmC52DjbYKeG9G41GabRu825gyU1wLnIGDN2TkUWEQTD9X9t
 OX69Fr4sYCC7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2CFAD4F2AA;
 Wed,  2 Dec 2026 06:39:00 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Wed, 02 Dec 2026 09:38:58 +0300
Subject: [PATCH] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame and
 IB sizes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-gfx-frame-cntl-v1-1-a3a8891e01ed@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDQAwF0K2E+20gBlt0tiJ++MhoQKdlphRB3
 HuhZwHnQrHsVhDoQravF38lBKorwryNaTX2BYGgos9aRXmNJ8c8HsZz+uy8yNRq18hDWkFFeGe
 Lfv7DfrjvHzUam9lgAAAA
X-Change-ID: 20261202-gfx-frame-cntl-d0b829405080
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Huang Rui <ray.huang@amd.com>, Luben Tuikov <ltuikov89@gmail.com>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796193539; l=9764;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=9XZPj5+bMRCLPMwd3rvQFzEWpiuz1vrxwbH5Dde+Wl8=;
 b=MOXqlAwUSsVfB0agwRuhj1twpOBqRmIjFWCgZvt6rzChvXUaqMR7N+DvXx0T/EuzFRSV1/P06
 p/SLBEBM2k+AsY/Etug8GvDaSRmXdqkFwBACG7RXMHaCj3m2WBEumG1
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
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
Reply-To: erenozen@protonmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eren Özen <erenozen@protonmail.com>

On rings with emit_frame_cntl, amdgpu_ib_schedule() writes a
FRAME_CONTROL start before the first IB and an end after the last one,
and whenever AMDGPU_IB_FLAGS_SECURE changes between two IBs of a job it
writes an end and a start back to back. Each FRAME_CONTROL is 2 dwords
on gfx9, gfx10, gfx11 and gfx13, but neither the gfx emit_frame_size
nor emit_ib_size of these rings counts them. Userspace sets the secure
flag per IB (amdgpu_cs.c copies the IB flags unchanged), and nothing
requires the IBs of a job to agree, so a job that switches the flag
often enough between its IBs writes more than amdgpu_ring_alloc()
reserved for it.

On gfx9, one job of 63 NOP IBs that alternate the flag makes
amdgpu_ring_commit() report "writing more dwords to the ring than
expected!". A job of 192 such IBs, the gfx limit, needs up to about 1740
dwords, while the reservation and max_dw are 1024. With the default
sched_hw_submission of 2 the gfx ring holds 2048 dwords, so such a job
can overwrite commands of another job that is still in flight
(inferred, not tested).

Count 4 dwords for the start and end in emit_frame_size, and 4 more per
IB in emit_ib_size for the end and start of a switch. The worst cases
become 208 + 192 * 8 = 1744 dwords on gfx9 (also for the gfx9 software
rings used with MCBP), 1741 on gfx10, 1765 on gfx11 and 1699 on gfx13,
so raise the max_dw of these gfx rings from 1024 to 2048 (otherwise
amdgpu_ring_init() WARNs). With the default sched_hw_submission of 2
that makes each gfx ring 16 KiB instead of 8 KiB.

Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0) with one job per IB
count on the gfx ring, every other IB secure. Before this change every
job of 53 to 63 IBs made amdgpu_ring_commit() report the error (larger
jobs were not submitted on that kernel); with it, no job of 1 to 192
IBs did. The same jobs without secure IBs stayed clean on both kernels.
No WARNs at boot, the gfx ring is 16 KiB (debugfs amdgpu_ring_gfx is
16396 bytes), and the IB tests in debugfs amdgpu_test_ib pass. gfx10,
gfx11, gfx13 and the gfx9 MCBP software rings are not tested.

Fixes: 0bb5d5b03f78 ("drm/amdgpu: Move to a per-IB secure flag (TMZ)")
Fixes: f77c9aff85ca ("drm/amdgpu: Fix per-IB secure flag GFX hang")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
An alternative is to limit the secure-flag switches per job in
amdgpu_cs and count only that limit. Rejecting mixed flags outright
would break RADV, which does not set the flag on its postamble IBs, so
a secure RADV submission can already switch once. I chose the static
count because the ring has to be sized for the worst case anyway, but I
can rework it if you prefer a limit.

The test kernel also carried three unrelated amdgpu compute ring
patches.

I found this with an AI coding assistant while reviewing the ring frame
sizes. A small test program that triggers the message is available on
request.
---
 drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c |  8 +++++---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |  8 +++++---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c |  8 +++++---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c  | 16 ++++++++++------
 4 files changed, 25 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
index b28dd5eaf1bb..fb87fd059b3f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
@@ -4680,7 +4680,7 @@ static int gfx_v10_0_gfx_ring_init(struct amdgpu_device *adev, int ring_id,
 	irq_type = AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
 	hw_prio = amdgpu_gfx_is_high_priority_graphics_queue(adev, ring) ?
 			AMDGPU_GFX_PIPE_PRIO_HIGH : AMDGPU_GFX_PIPE_PRIO_NORMAL;
-	return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq_type,
+	return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq_type,
 				hw_prio, NULL);
 }
 
@@ -9724,8 +9724,10 @@ static const struct amdgpu_ring_funcs gfx_v10_0_ring_funcs_gfx = {
 		8 + 8 + /* FENCE x2 */
 		2 + /* SWITCH_BUFFER */
 		8 + /* gfx_v10_0_emit_mem_sync */
-		2, /* gfx_v10_0_ring_emit_cleaner_shader */
-	.emit_ib_size =	4, /* gfx_v10_0_ring_emit_ib_gfx */
+		2 + /* gfx_v10_0_ring_emit_cleaner_shader */
+		4, /* FRAME_CONTROL start and end */
+	.emit_ib_size =	4 + /* gfx_v10_0_ring_emit_ib_gfx */
+		4, /* FRAME_CONTROL end and start when the secure flag changes */
 	.emit_ib = gfx_v10_0_ring_emit_ib_gfx,
 	.emit_fence = gfx_v10_0_ring_emit_fence,
 	.emit_pipeline_sync = gfx_v10_0_ring_emit_pipeline_sync,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 16b211174c8d..24495d07fd6a 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -1247,7 +1247,7 @@ static int gfx_v11_0_gfx_ring_init(struct amdgpu_device *adev, int ring_id,
 	irq_type = AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
 	hw_prio = amdgpu_gfx_is_high_priority_graphics_queue(adev, ring) ?
 		AMDGPU_GFX_PIPE_PRIO_HIGH : AMDGPU_GFX_PIPE_PRIO_NORMAL;
-	return amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq_type,
+	return amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq_type,
 				hw_prio, NULL);
 }
 
@@ -7047,8 +7047,10 @@ static const struct amdgpu_ring_funcs gfx_v11_0_ring_funcs_gfx = {
 		22 + /* SET_Q_PREEMPTION_MODE */
 		8 + 8 + /* FENCE x2 */
 		8 + /* gfx_v11_0_emit_mem_sync */
-		2, /* gfx_v11_0_ring_emit_cleaner_shader */
-	.emit_ib_size =	4, /* gfx_v11_0_ring_emit_ib_gfx */
+		2 + /* gfx_v11_0_ring_emit_cleaner_shader */
+		4, /* FRAME_CONTROL start and end */
+	.emit_ib_size =	4 + /* gfx_v11_0_ring_emit_ib_gfx */
+		4, /* FRAME_CONTROL end and start when the secure flag changes */
 	.emit_ib = gfx_v11_0_ring_emit_ib_gfx,
 	.emit_fence = gfx_v11_0_ring_emit_fence,
 	.emit_pipeline_sync = gfx_v11_0_ring_emit_pipeline_sync,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index c06fa6b9b299..48bb10bba677 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -998,7 +998,7 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_device *adev, int ring_id,
 	sprintf(ring->name, "gfx_%d.%d.%d", ring->me, ring->pipe, ring->queue);
 
 	irq_type = AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP + ring->pipe;
-	r = amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq, irq_type,
+	r = amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq, irq_type,
 			     AMDGPU_RING_PRIO_DEFAULT, NULL);
 	if (r)
 		return r;
@@ -5524,8 +5524,10 @@ static const struct amdgpu_ring_funcs gfx_v13_0_ring_funcs_gfx = {
 		5 + /* HDP_INVL */
 		8 + 8 + /* FENCE x2 */
 		8 + /* gfx_v13_0_emit_mem_sync */
-		2, /* gfx_v13_0_ring_emit_cleaner_shader */
-	.emit_ib_size =	4, /* gfx_v13_0_ring_emit_ib_gfx */
+		2 + /* gfx_v13_0_ring_emit_cleaner_shader */
+		4, /* FRAME_CONTROL start and end */
+	.emit_ib_size =	4 + /* gfx_v13_0_ring_emit_ib_gfx */
+		4, /* FRAME_CONTROL end and start when the secure flag changes */
 	.emit_ib = gfx_v13_0_ring_emit_ib_gfx,
 	.emit_fence = gfx_v13_0_ring_emit_fence,
 	.emit_pipeline_sync = gfx_v13_0_ring_emit_pipeline_sync,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
index c343224423d3..7b90715a2060 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
@@ -2355,7 +2355,7 @@ static int gfx_v9_0_sw_init(struct amdgpu_ip_block *ip_block)
 		/* disable scheduler on the real ring */
 		ring->no_scheduler = adev->gfx.mcbp;
 		ring->vm_hub = AMDGPU_GFXHUB(0);
-		r = amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq,
+		r = amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq,
 				     AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP,
 				     AMDGPU_RING_PRIO_DEFAULT, NULL);
 		if (r)
@@ -2373,7 +2373,7 @@ static int gfx_v9_0_sw_init(struct amdgpu_ip_block *ip_block)
 			ring->is_sw_ring = true;
 			hw_prio = amdgpu_sw_ring_priority(i);
 			ring->vm_hub = AMDGPU_GFXHUB(0);
-			r = amdgpu_ring_init(adev, ring, 1024, &adev->gfx.eop_irq,
+			r = amdgpu_ring_init(adev, ring, 2048, &adev->gfx.eop_irq,
 					     AMDGPU_CP_IRQ_GFX_ME0_PIPE0_EOP, hw_prio,
 					     NULL);
 			if (r)
@@ -7631,8 +7631,10 @@ static const struct amdgpu_ring_funcs gfx_v9_0_ring_funcs_gfx = {
 		8 + 8 + /* FENCE x2 */
 		2 + /* SWITCH_BUFFER */
 		7 + /* gfx_v9_0_emit_mem_sync */
-		2, /* gfx_v9_0_ring_emit_cleaner_shader */
-	.emit_ib_size =	4, /* gfx_v9_0_ring_emit_ib_gfx */
+		2 + /* gfx_v9_0_ring_emit_cleaner_shader */
+		4, /* FRAME_CONTROL start and end */
+	.emit_ib_size =	4 + /* gfx_v9_0_ring_emit_ib_gfx */
+		4, /* FRAME_CONTROL end and start when the secure flag changes */
 	.emit_ib = gfx_v9_0_ring_emit_ib_gfx,
 	.emit_fence = gfx_v9_0_ring_emit_fence,
 	.emit_pipeline_sync = gfx_v9_0_ring_emit_pipeline_sync,
@@ -7689,8 +7691,10 @@ static const struct amdgpu_ring_funcs gfx_v9_0_sw_ring_funcs_gfx = {
 		8 + 8 + /* FENCE x2 */
 		2 + /* SWITCH_BUFFER */
 		7 + /* gfx_v9_0_emit_mem_sync */
-		2, /* gfx_v9_0_ring_emit_cleaner_shader */
-	.emit_ib_size =	4, /* gfx_v9_0_ring_emit_ib_gfx */
+		2 + /* gfx_v9_0_ring_emit_cleaner_shader */
+		4, /* FRAME_CONTROL start and end */
+	.emit_ib_size =	4 + /* gfx_v9_0_ring_emit_ib_gfx */
+		4, /* FRAME_CONTROL end and start when the secure flag changes */
 	.emit_ib = gfx_v9_0_ring_emit_ib_gfx,
 	.emit_fence = gfx_v9_0_ring_emit_fence,
 	.emit_pipeline_sync = gfx_v9_0_ring_emit_pipeline_sync,

---
base-commit: 38541b3d475e3eac453e1064014d5d4356383075
change-id: 20261202-gfx-frame-cntl-d0b829405080

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


