Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F28606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=FoAl1AN7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADAA810F642;
	Mon, 14 Dec 2026 13:55:22 +0000 (UTC)
X-Greylist: delayed 426 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 19:39:44 UTC
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5D1C10E6ED;
 Sun, 13 Dec 2026 19:39:44 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 9EB992801E03;
 Sun, 13 Dec 2026 11:32:31 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Sun, 13 Dec 2026 11:32:31 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id AB557479910; Sun, 13 Dec 2026 14:32:27 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797190347;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=AxulV3/leUjo0ju8QldNzSJYtAdpe9X2svUyEuEsVQ0=;
 b=FoAl1AN7UlkxeTOk1pCoZxZhiU1GQ5YdpfWu/bDJPB+38DdDe4Q3xmInd7jX9TDtUF1K9Z
 Un9Kp3bOrMDvNO/LlwrN9MsD46VCSDHDKa9sH4UM57i1WHjSNTnnYR6zpjJ2grztukDQN5
 exzOg1fLieJGo/TKzGoC//MnomlD6QkFMFmBL4BVVwrtH9jwGmhjeX4LhbokPILns69th2
 YawJMT0/74m5UzA1DPUxeunmlYus7T7a0SDHBghImhookAjidlFmvsXnoEE9PL79hS2Ofz
 ayy/xy0eP6SrYefU8lc1iXWuEJhEodm3LeUAUJ/Zfy0aE68OMgstBNTqlMGldGcUigPVL5
 JCMpWqW5/4BEJPgtNNuQ+U9whq00Z3+goDy9pePcqUptnp05xQwm20C4Od6241NwkLq0WX
 /0kPa7P9YJ1udZaIDXUYv4fnbeBOpmPCIsQaap+MNRnHBfJg4xpX/S17p/JgMtcGr5+BE6
 /PnkNEvt9P7kvhv0UKg6dEAKGwQZ2ImOGR3lj3SPSjtpF+fZ7cQkJqKsz+xWezMf3JmwIo
 FEfWzhFpxhoJDzqbARs9uUrqRfpTEVTEQQdKQWyZh9ChVtvxgUU28yqXD7Qxb2GjDEp4B1
 /ioOVZEIccXUeKQBwqX3z69bu9HXECImfozTx3oaH4mwiKbcLjQ/8=
From: Craig Andrews <candrews@integralblue.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>,
 Craig Andrews <candrews@integralblue.com>
Subject: [PATCH] drm/amdgpu: don't miss job errors hidden behind later queued
 jobs
Date: Sun, 13 Dec 2026 14:32:23 -0500
Message-ID: <20261213193223.66958-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 194079.6b1ef2cf.5c537.0
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:20 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_ctx_get_entity() fails with the error of the entity's last
scheduled job, so that userspace learns that its context is lost after
a soft recovery (-ENODATA) or a ring reset (-ETIME). Mesa RADV, for
example, turns -ENODATA on a CS into VK_ERROR_DEVICE_LOST.

But entity->last_scheduled is the newest job handed to the hardware,
not the one that failed. When userspace has already queued more jobs
behind the failed one, last_scheduled points to a later job without an
error, and the error is never reported. The application keeps using the
incomplete results of the killed job. Applications that keep the queue
full, like compute workloads, hit this every time.

Reproduced on Polaris10 with a Vulkan compute dispatch that runs longer
than lockup_timeout, with one more submission queued behind it:

  amdgpu 0000:08:00.0: ring comp_1.1.0 timeout, but soft recovered

About two thirds of the dispatch results are never written, but every
later vkQueueSubmit() returns VK_SUCCESS. Without the extra queued
submission, the next vkQueueSubmit() returns VK_ERROR_DEVICE_LOST as
expected.

Also check the fences of the entity's recent jobs, which the context
already keeps in amdgpu_ctx_entity::fences[]. A submission that fails
this check adds no fence, so once an error is seen it is returned for
every later submission on that entity. The other users of
amdgpu_ctx_get_entity() (CS dependencies, AMDGPU_WAIT_CS and
AMDGPU_FENCE_TO_HANDLE) already returned the error of the last
scheduled job and now return it in the same cases as the CS ioctl.

Fixes: 71eaac368dcc ("drm/amdgpu: add entity error check in amdgpu_ctx_get_entity")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6294
Signed-off-by: Craig Andrews <candrews@integralblue.com>
---
Notes, not for the changelog:

Tested on an RX 580 (Polaris10) with kernel 7.3.8 (gentoo-sources;
amdgpu_ctx.c has the same code as amd-staging-drm-next here), Mesa
26.3.1 RADV and the default lockup_timeout, using the reproducer
attached to the issue above:

- "repro 5 queued" (one job queued behind the long dispatch): the next
  vkQueueSubmit() returned VK_SUCCESS before, VK_ERROR_DEVICE_LOST after.
- "repro 5 probe" (nothing queued behind it): VK_ERROR_DEVICE_LOST
  before and after.
- "repro 1" (no timeout): all results correct and no error, before and
  after.
- The llama.cpp Vulkan workload where I first saw this: before, wrong
  output with no error; after, the request fails with ErrorDeviceLost.

Built with W=1, no new warnings.

Not tested: other GPU generations, the ring reset (-ETIME) path (this
GPU only uses soft recovery), gang submits, and lockdep, KASAN or
sparse. In a gang submit only the leader's fence goes into fences[], so
an error on another gang member is still only seen while that job is
the last one scheduled on its entity.

The scan adds up to amdgpu_sched_jobs (32 by default) pointer reads
under ring_lock to each amdgpu_ctx_get_entity() call.

Tool use: the investigation, the reproducer, this patch and the
changelog were made with an AI coding assistant (Claude Code with
Claude Opus 5.5) in a session I directed. The tests ran on my machine.
I reviewed the change and can answer questions about it.


 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 27 ++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
index 2f03492..ba87a78 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -439,6 +439,31 @@ void amdgpu_ctx_fini(struct kref *ref)
 	kfree(ctx);
 }
 
+/*
+ * Return the error of a recent job on this entity. Checking only the last
+ * scheduled job is not enough: when more jobs were queued behind the failed
+ * one, last_scheduled no longer has the error. A submission rejected here
+ * adds no fence, so the error stays in the ring.
+ */
+static int amdgpu_ctx_entity_error(struct amdgpu_ctx *ctx,
+				   struct amdgpu_ctx_entity *centity)
+{
+	int i, r;
+
+	r = drm_sched_entity_error(&centity->entity);
+	if (r)
+		return r;
+
+	spin_lock(&ctx->ring_lock);
+	for (i = 0; i < amdgpu_sched_jobs && !r; ++i) {
+		if (centity->fences[i])
+			r = READ_ONCE(centity->fences[i]->error);
+	}
+	spin_unlock(&ctx->ring_lock);
+
+	return r;
+}
+
 int amdgpu_ctx_get_entity(struct amdgpu_ctx *ctx, u32 hw_ip, u32 instance,
 			  u32 ring, struct drm_sched_entity **entity)
 {
@@ -471,7 +496,7 @@ int amdgpu_ctx_get_entity(struct amdgpu_ctx *ctx, u32 hw_ip, u32 instance,
 	}
 
 	ctx_entity = &ctx->entities[hw_ip][ring]->entity;
-	r = drm_sched_entity_error(ctx_entity);
+	r = amdgpu_ctx_entity_error(ctx, ctx->entities[hw_ip][ring]);
 	if (r) {
 		DRM_DEBUG("error entity %p\n", ctx_entity);
 		return r;

base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.56.1

