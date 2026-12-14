Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E765F606A326
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=UcndF5lg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA38310FC10;
	Tue, 15 Dec 2026 08:05:19 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78C7D10FAB9;
 Mon, 14 Dec 2026 21:26:14 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id EF0F8280085F;
 Mon, 14 Dec 2026 13:26:08 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Mon, 14 Dec 2026 13:26:08 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 031574A4C05; Mon, 14 Dec 2026 16:25:55 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797283556;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Nu/srrEw7bdijchM3QNgSN2yjRJwdOJU5Ymjwi9BLhc=;
 b=UcndF5lgMlZU+SLvj69ggbXM8DX49GlTu9FZgEiIrgZOgqMUXG5D8VZvGo3iVeugztg/O2
 MShq7YR8iXNfLhaTmZWS59rK0Pkli0++QOUqamK8DQwxjvjDJ6FnKF5fUP+L+RJjq9M4xq
 hUTNkaIKefM5RvBw4ZBZxhtZbDvvghcEzizZPRUdFV+WLuHzOBKpcBTEpqpiHV9ES9exOW
 OeLe9zC8p0Y0pt0HB7btsQY5tP0mT0PJ8qfHjijXF16CPYrW4FXiJ6QlurQaxdAO4nr8gY
 ydkcdmzE0QIJgzEHbaVi4G60dJAsHNXkr603aE9P6bFlzrzCXG66T3pGux7nfQlsrXzFX2
 aDEJvzeE7MXT8Aa2EsLyX+cQaEPDG7AzsKSiFXkNK1UvgBhyFnVyhm8IRfUvAEzDh8oWCV
 GnMHdV4WmB2mFHmOBedTKZE/eS/XS8qyNCFFRPtJ3DKfGnJpG4MR2s2p/XURDef7h/ifiA
 AcdEpB16BQN+5bklnlXyTTHxr+2smev+NxxQDC5mvoYISazvmlU9NZXnVQWrd0EDrbrjeX
 Sg+RCBgMNZIlJjFi+QsR0g0+zK7o3vlbBExEz4aXpgd1FmwBNkBCmzsN2nXF90k8zbh1mX
 104j8P8H72EjnRZzXexc05zzVcQPFDgwiZuaYBecVju3C15MUrnWw=
From: Craig Andrews <candrews@integralblue.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>,
 Craig Andrews <candrews@integralblue.com>
Subject: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on soft
 recovery
Date: Mon, 14 Dec 2026 16:25:42 -0500
Message-ID: <20261214212544.37708-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ed850bcc-6bde-4849-b6c5-148f1ace2fbe@amd.com>
References: <ed850bcc-6bde-4849-b6c5-148f1ace2fbe@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 19aceb.6b205ef0.de470.0
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Soft recovery sets -ENODATA only on the fence of the timed out job. The
jobs of the same context that are already on the ring then run normally
and signal without an error.

The error is meant to be passed on to later jobs of the context:
amdgpu_job_prepare_job() fails a job when the job popped before it
has an error, and the CS ioctl fails when the last scheduled job has
one. But the job after the timed out one is usually already on the
ring, and the job after that is popped as soon as the timed out job
signals, while the one before it still runs without an error. So the
error is lost, and userspace keeps using the incomplete results of the
killed job.

Reproduced on Polaris10 with a Vulkan compute dispatch that runs longer
than lockup_timeout, with more submissions queued behind it:

  amdgpu 0000:08:00.0: ring comp_1.1.0 timeout, but soft recovered

About two thirds of the dispatch results are never written, but every
later vkQueueSubmit() returns VK_SUCCESS. Without the extra queued
submissions, the next vkQueueSubmit() returns VK_ERROR_DEVICE_LOST as
expected.

Before the soft recovery, also set the error on the scheduler fences of
the unfinished jobs of the same context on this ring. Do it before the
recovery, so that none of them can signal without the error in between.
The next job then gets the error from amdgpu_job_prepare_job(), and so
does every job after it.

Fixes: 71eaac368dcc ("drm/amdgpu: add entity error check in amdgpu_ctx_get_entity")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6294
Signed-off-by: Craig Andrews <candrews@integralblue.com>
---
v2: rework as suggested by Christian König: instead of also checking
older fences in amdgpu_ctx_get_entity(), fail the guilty context's jobs
on the ring when the soft recovery happens.

The error is set on the scheduler (finished) fences, not on the
hardware fences. A hardware fence error reaches the finished fence only
when the job signals, but the job after it is popped as soon as the
timed out job signals, so amdgpu_job_prepare_job() would still see no
error there.

This also changes what happens when the soft recovery fails: the
context's jobs on the ring keep -ENODATA, so after a full GPU reset
they are skipped instead of run again. That context is marked guilty in
that case anyway.

v1: https://lore.kernel.org/amd-gfx/20261213193223.66958-1-candrews@integralblue.com/

Tested on an RX 580 (Polaris10) with kernel 7.3.8 (gentoo-sources;
amdgpu_ring.c has the same soft recovery code as amd-staging-drm-next),
Mesa RADV and the default lockup_timeout, using the reproducer attached
to the issue. Each mode runs one dispatch for about 5 s and is soft
recovered after 2 s; the "probe" step is one more vkQueueSubmit() after
the dispatch:

- 1 short job queued behind the dispatch: the probe returned
  VK_SUCCESS before, VK_ERROR_DEVICE_LOST after.
- 4 short jobs queued behind it: VK_ERROR_DEVICE_LOST after (not run
  before the patch).
- nothing queued behind it: VK_ERROR_DEVICE_LOST before and after.
- llama.cpp (Vulkan) under VRAM pressure, the workload where I first
  saw this: before, wrong output with no error (26k token prompt);
  after, the request fails with ErrorDeviceLost (50k token prompt; at
  26k this run had no soft recovery).

No new warnings in the kernel log. Built with W=1, no warnings in
amdgpu_ring.c.

Not tested: other GPU generations, gang submits, and lockdep, KASAN or
sparse.

Tool use: the investigation, the reproducer, this patch and the
changelog were made with an AI coding assistant (Claude Code with
Claude Opus 5.5) in a session I directed. The tests ran on my machine.
I reviewed the change and can answer questions about it.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 411c748..306fcb2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -428,6 +428,33 @@ void amdgpu_ring_emit_reg_write_reg_wait_helper(struct amdgpu_ring *ring,
 	amdgpu_ring_emit_reg_wait(ring, reg1, mask, mask);
 }
 
+/*
+ * Fail the jobs of the guilty context that are already on the ring, so that
+ * none of them signals without an error. Jobs not yet on the ring get the
+ * error from amdgpu_job_prepare_job().
+ */
+static void amdgpu_ring_set_context_error(struct amdgpu_ring *ring,
+					  struct dma_fence *guilty, int error)
+{
+	u64 context = container_of(guilty, struct amdgpu_fence, base)->context;
+	struct drm_sched_job *s_job;
+	struct dma_fence *f;
+	unsigned long flags;
+
+	spin_lock(&ring->sched.job_list_lock);
+	list_for_each_entry(s_job, &ring->sched.pending_list, list) {
+		f = &s_job->s_fence->finished;
+		if (f->context != context)
+			continue;
+
+		dma_fence_lock_irqsave(f, flags);
+		if (!dma_fence_is_signaled_locked(f))
+			dma_fence_set_error(f, error);
+		dma_fence_unlock_irqrestore(f, flags);
+	}
+	spin_unlock(&ring->sched.job_list_lock);
+}
+
 /**
  * amdgpu_ring_soft_recovery - try to soft recover a ring lockup
  *
@@ -453,6 +480,7 @@ bool amdgpu_ring_soft_recovery(struct amdgpu_ring *ring, unsigned int vmid,
 	if (!dma_fence_is_signaled_locked(fence))
 		dma_fence_set_error(fence, -ENODATA);
 	dma_fence_unlock_irqrestore(fence, flags);
+	amdgpu_ring_set_context_error(ring, fence, -ENODATA);
 
 	while (!dma_fence_is_signaled(fence) &&
 	       ktime_to_ns(ktime_sub(deadline, ktime_get())) > 0)
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.56.1

