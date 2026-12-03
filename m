Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2464D606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 02:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLUlZJVA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93002112652;
	Thu,  3 Dec 2026 02:02:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47B3C11272E;
 Thu,  3 Dec 2026 02:01:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F2B2640731;
 Thu,  3 Dec 2026 02:01:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796263317;
 b=J6AEr6JVXU+BkFpVnqsU39QBK7J9mt9pO4sVDU0Jwp7Kli6hPavDaHV7rpdIY+lIA9dX
 j4+8PeQ7Aymve/Mvvr6lR7MXLxlBSBH3dRmGJT1XtgLU/XjSfpsc85F2kXsGgEh05ZTZy
 UGi5F6KFHCd6wN/4T9wVZDNRNJxMNRcsFULMuD9S4kzEDmvyo6Ll0WZfckm7mh2P13N5g
 Kvf5NnefGlP5ftDT8o67dS8io4jXBguQJVtjDo+fa06zkwaAaw9b+vcuLk+z2Frq9PT6k
 a/8NSqdhD+hOasvXVFMAs+W9khIO6XtvO8v8VOrHOO7wVCujME0c2CqDhLDmg4kaWfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796263317;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=h+QpTKbrS2GUqyoLT2ItX3Y9AU35Mvxzq17Xsq0XW4Q=;
 b=NbmNnA8ypKenHeLRZpn4UGTN0ISbr9S2DQx0l8D72qORvgtutxDTWTMoLTn6eIgmulUE
 6cAFCKbeFtEkhovsKd8lKCWFRCjB/WnsRrt2tYH0RD9DDsFRnbE4iS23KuZFkBJ5n8pWp
 jFxGDz4sPpniBWmCVueZU2XZQaZQHA5oL8rDlZxoqPqd1ynKBSjMzl1nRsfBkpuqHm9nY
 /m2yi2IM0a2hinLUguOY2Sp7DvxYq9Ttw1+VZuXKn/RmY0ZN3bie4Ij5z6ZBuIybAuRN2
 xdh6EvAnUomw7Z0NAxFZtvBdK651vqlIxQe2FU1G2bLEcYyPMiQR2jKHCW3+KIy4u8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 286451F000C1;
 Thu,  3 Dec 2026 02:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796263317;
 bh=h+QpTKbrS2GUqyoLT2ItX3Y9AU35Mvxzq17Xsq0XW4Q=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=fLUlZJVAzDdubQa1oapyia2lWCb+hid4pXTW6/F92a7hY/7DfAcJnLIX3eQy2Ra82
 SaPx+M1tviSOo7fK2NEl2IeEO8LKg9G4bwCwwQcqjT5Zy4x5oGRvQq1aWSEJAGRJhj
 d//cOjCEiGYNi8boRgWhCj6uhOzoUvV909vuToeZfgOKqFg3zHV4v+8kcKj3GUwGHx
 rxCr+o3BdSAu61h9EwJT9iyOKTmcExz1Ba6f15CA+PTAgF4Xe3+uYxkn8PcxBom5Pu
 1Cxoe0XTNDO20XQAvKCua4nrm2jQ7HFz/JjX1xnXKia3XYnGqg+PQ+n59wFwCxfQ0m
 AGSR/rTZH9Qfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 970D44F735;
 Thu,  3 Dec 2026 02:01:56 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:01:53 +0300
Subject: [PATCH v2] drm/amdgpu: count FRAME_CONTROL in the gfx ring frame
 and IB sizes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-gfx-frame-cntl-v2-1-5543883833dd@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMSwqDMBAA0KuEWTtlkn6IrnqP4iI1Ex3QRBIRi
 3j3UvfdvsXboXAWLtCoHTKvUiRFaJSpFHSDiz2jeGgUGDIPbchgHzYM2U2MXVxG9PS2pr7RnSx
 BpWDOHGQ7w1dbKRikLCl/zn/VP/1brRo1uquzttZMmv1zzmlJcXIyXro0QXscxxf7pXwnsQAAA
 A==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796263315; l=9150;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=ivpD9s1qZY4ju/RDmiqzBAS3JkqgU5x0/0Qb86aJL3o=;
 b=0CoD9SWXHLSNhFizv17rSTDGHEldg7/zwmM3K9AzSMJRCcdxmGhLsmfTZZiWCETOpSVobKuBI
 CkbtHCw/KrwCJV1L/W2syOoPfRVwimanrfhFw67CbqE8VYlKA1f/3Qg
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
on gfx9, gfx10 and gfx11, but neither the gfx emit_frame_size nor
emit_ib_size of these rings counts them. Userspace sets the secure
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
rings used with MCBP), 1741 on gfx10 and 1765 on gfx11, so raise the
max_dw of these gfx rings from 1024 to 2048 (otherwise
amdgpu_ring_init() WARNs). With the default sched_hw_submission of 2
that makes each gfx ring 16 KiB instead of 8 KiB. gfx13 is not
changed: it supports TMZ only through secure queues, and its frame
control is removed by "drm/amdgpu/gfx13: remove frame cntl".

Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0) with one job per IB
count on the gfx ring, every other IB secure. Before this change every
job of 53 to 63 IBs made amdgpu_ring_commit() report the error (larger
jobs were not submitted on that kernel); with it, no job of 1 to 192
IBs did. The same jobs without secure IBs stayed clean on both kernels.
No WARNs at boot, the gfx ring is 16 KiB (debugfs amdgpu_ring_gfx is
16396 bytes), and the IB tests in debugfs amdgpu_test_ib pass. gfx10,
gfx11 and the gfx9 MCBP software rings are not tested.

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

With "drm/amdgpu/gfx11: no need to emit frame cntl on rs64", the gfx11
count only matters on parts without RS64 firmware. I can drop the gfx11
hunk if none of those use TMZ.

The test kernel also carried three unrelated amdgpu compute ring
patches, one of which is now f0e06b8eb4bb in the base.

I found this with an AI coding assistant while reviewing the ring frame
sizes. A small test program that triggers the message is available on
request.
---
Changes in v2:
- Drop the gfx13 hunks: "drm/amdgpu/gfx13: remove frame cntl" removes
  gfx13 frame control, which supports TMZ only via secure queues
  (Alex Deucher).
- Rebase onto amd-staging-drm-next f0e06b8eb4bb. The gfx9, gfx10 and
  gfx11 hunks are unchanged from v1, so the v1 test results still apply.
- Link to v1: https://lore.kernel.org/r/20261202-gfx-frame-cntl-v1-1-a3a8891e01ed@protonmail.com
---
 drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c |  8 +++++---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c |  8 +++++---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c  | 16 ++++++++++------
 3 files changed, 20 insertions(+), 12 deletions(-)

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
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
index 68282c8a2035..a55df4a155d3 100644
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
base-commit: f0e06b8eb4bb207e5742f9e1566621f0962878e0
change-id: 20261202-gfx-frame-cntl-d0b829405080

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


