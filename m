Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF575606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=Kj8GygSg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EA0C10EDEE;
	Mon, 21 Dec 2026 08:36:23 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6819710E0FA
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:02:19 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 5A6CE280280E;
 Sun, 20 Dec 2026 22:02:16 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Sun, 20 Dec 2026 22:02:16 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id E7EF95FF719; Mon, 21 Dec 2026 01:02:14 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797832934;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=c0zTAT22Ck4NWm46NSKikrDuwA3j7r229D+9B5VuJBE=;
 b=Kj8GygSgkGjoWrYNc25sDnATdNPu4p2K0OCEN1O5w5eGKmIwenvokQa0AFQuEFg7mQbiYd
 NNhcj8/PAWLoeTetqLo8UvZx8fo6BRSeEBDYH4A3gq7WAd3o/4rzvmwb8coMLAiLB3d45m
 xGlSR2q4Xmt2rOfQZOrOzN90hI2eeUT14h+/3zD9fce+iu9ywyCVjdLCjC6hAlGjZSyKvN
 cC/4LUrb/A+wP4kpTn+OWEPfM0H4yVw0ck9FBbM4Hevt4hwBItFF0G5LIxw+dX7s5Di/wj
 6edueTNj3jfMr8pb4FLBZ+1Zzq2s33nlY3fNffwrQuopCMmY2GXBuG8+tnBgaSrNuDBRou
 7vekjHdYujTN2Bg6MY6E+p2WAj5w7vtnOQujFVYLqhfUDKPAvIulxynny3Qf3iTsnPyvKk
 Uckeek/lFcVaVLepEoLl7S4peM7uHZjHwe+WYvSnt7AT2Etf5JwpQk6wOUDduESJYiMeOF
 yo6ZUcxQC5PIvMlLAu4GDqVllh/uK3nbskLh+2Oqsg99FHQnVdMHi/f9L1RyFIG9PI5bfI
 IdWRIp8Q0/taGdK0fw8lDMRhsyFAlMVtt7hItWJOR6BzEGuC4NH0lpuHGgbUB+D+0+rBE6
 hM9nmyoK7qemxJGWBiZAzbf13bXJ+KwctAtSI5adRQBFq2MbBIUKw=
From: Craig Andrews <candrews@integralblue.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Craig Andrews <candrews@integralblue.com>
Subject: [PATCH 3/3] drm/amdgpu: give running jobs a second chance when blame
 is unclear
Date: Mon, 21 Dec 2026 01:02:09 -0500
Message-ID: <20261221060209.195066-4-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221060209.195066-1-candrews@integralblue.com>
References: <20261221060209.195066-1-candrews@integralblue.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1c5019.6b28c0e8.4d960.0
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:21 +0000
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

Jobs on different rings of the same IP block share the shader engines.
A compute dispatch that runs longer than lockup_timeout can keep a short
job on another ring from finishing. If the short job's timeout fires
first, the multi-ring reset fails its context although it did nothing
wrong. Seen on Polaris (gfx8) with a long Vulkan compute dispatch and a
VA-API transcode (radeonsi uses a compute ring): the transcode times out
first and is killed with

  amdgpu: The CS has cancelled because the context is lost. This context is guilty of a hard recovery.

and the ring of the long dispatch times out right after it:

  ring comp_1.3.0 timeout, signaled seq=14067, emitted seq=14069
  Process ffmpeg pid 12196 thread ffmpeg:cs0 pid 12198
  Starting gfx_v8_0 IP block soft reset
  Successful gfx_v8_0 IP block soft reset
  ring comp_1.2.0 timeout, signaled seq=14215, emitted seq=14216
  Process vkload pid 12299 thread vkload pid 12299

amdgpu_multi_ring_reset_helper_begin() already waits up to usec_timeout
for the other rings to finish their work. When they are still busy
after that, it is not known which job is responsible. In that case give
every running job one more chance, as a full GPU reset does when it
resubmits the jobs of innocent contexts: re-emit the timed out job too,
without an error, and mark it and the job that runs on each busy ring as
spared. All of them start over with a full timeout. A short job that was
starved completes when it runs again; a job that hangs times out again,
and a spared job that times out is guilty as before.

Only jobs that were running are marked. A job that has not started yet
keeps its own second chance.

A job that got its second chance in an earlier reset keeps its timeout
when a later reset, caused by another job, re-emits its ring. Otherwise a
hung job that starves new jobs on other rings would get a full timeout
again at each of their resets. This way it times out at most one timeout
after it was spared, however many other jobs time out in between.

Signed-off-by: Craig Andrews <candrews@integralblue.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 70 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  5 ++
 2 files changed, 73 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 538c6a7f4159..130b30d5bb6b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -926,6 +926,41 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
 	return 0;
 }
 
+/* Value stored in amdgpu_fence.spared_reset by the reset in progress */
+static unsigned int amdgpu_ring_spare_mark(struct amdgpu_device *adev)
+{
+	return atomic_read(&adev->gpu_reset_counter) + 1;
+}
+
+/*
+ * Give the running job of the ring, its oldest unfinished job, its second
+ * chance, unless it already had it. Returns the mark of the reset that spared
+ * it, 0 if the ring has no job.
+ */
+static unsigned int amdgpu_ring_spare_running_job(struct amdgpu_ring *ring,
+						  unsigned int mark)
+{
+	struct drm_sched_job *s_job;
+	struct amdgpu_fence *af;
+	unsigned int spared = 0;
+
+	if (!amdgpu_ring_sched_ready(ring))
+		return 0;
+
+	spin_lock(&ring->sched.job_list_lock);
+	s_job = list_first_entry_or_null(&ring->sched.pending_list,
+					 struct drm_sched_job, list);
+	if (s_job) {
+		af = to_amdgpu_job(s_job)->hw_fence;
+		if (mark && !af->spared_reset)
+			af->spared_reset = mark;
+		spared = af->spared_reset;
+	}
+	spin_unlock(&ring->sched.job_list_lock);
+
+	return spared;
+}
+
 /**
  * amdgpu_multi_ring_reset_helper_begin() - Prepare multiple rings for a reset.
  *
@@ -955,7 +990,7 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
 	struct amdgpu_device *adev = guilty_ring->adev;
 	struct amdgpu_fence *ring_guilty_fence;
 	struct amdgpu_ring *ring;
-	bool rings_busy;
+	bool rings_busy, unclear;
 	int i;
 	u32 t;
 
@@ -1016,6 +1051,24 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
 		mdelay(10);
 	}
 
+	/*
+	 * If other rings are still busy, the timed out job may only be
+	 * starved by one of their jobs, for example by a long compute
+	 * dispatch that holds all CUs. Then give every running job one more
+	 * chance: re-emit the timed out job too, without an error, and mark
+	 * it and the running job of each busy ring as spared. A spared job
+	 * that times out again is guilty, as a short job that was starved
+	 * completes when it runs again.
+	 */
+	unclear = rings_busy && guilty_fence && !guilty_fence->spared_reset;
+	if (unclear) {
+		dev_warn(adev->dev,
+			 "ring %s timeout while other rings are busy, re-running the running jobs once\n",
+			 guilty_ring->name);
+		guilty_fence->spared_reset = amdgpu_ring_spare_mark(adev);
+		guilty_fence = NULL;
+	}
+
 	for (i = 0; i < adev->num_rings; ++i) {
 		ring = adev->rings[i];
 
@@ -1031,6 +1084,10 @@ void amdgpu_multi_ring_reset_helper_begin(const u32 ring_type_mask,
 		 */
 		ring_guilty_fence = ring == guilty_ring ? guilty_fence : NULL;
 
+		if (unclear && ring != guilty_ring)
+			amdgpu_ring_spare_running_job(ring,
+						      amdgpu_ring_spare_mark(adev));
+
 		/*
 		 * Backup current contents of the ring.
 		 * The helper takes care to only reemit unsignalled fences
@@ -1059,7 +1116,9 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
 				       struct amdgpu_ring *guilty_ring, int ret)
 {
 	struct amdgpu_device *adev = guilty_ring->adev;
+	unsigned int mark = amdgpu_ring_spare_mark(adev);
 	struct amdgpu_ring *ring;
+	unsigned int spared;
 	int i, r;
 
 	/* Set preempt condition, rings are now allowed to execute submissions */
@@ -1107,6 +1166,9 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
 		if (!amdgpu_ring_sched_ready(ring))
 			continue;
 
+		/* The scheduler is still stopped, so the job cannot be freed. */
+		spared = amdgpu_ring_spare_running_job(ring, 0);
+
 		drm_sched_wqueue_start(&ring->sched);
 
 		/*
@@ -1115,8 +1177,12 @@ int amdgpu_multi_ring_reset_helper_end(const u32 ring_type_mask,
 		 * before the reset is judged by the time it already spent, and
 		 * its timeout can fire right after this reset. The scheduler
 		 * re-arms the timeout of the guilty ring itself.
+		 *
+		 * A running job that got its second chance in an earlier reset
+		 * keeps its timeout, so that resets caused by other jobs cannot
+		 * keep extending it.
 		 */
-		if (ring != guilty_ring)
+		if (ring != guilty_ring && (!spared || spared == mark))
 			drm_sched_resume_timeout(&ring->sched, ring->sched.timeout);
 	}
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 6224a9f94826..6dd2d21fc558 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -152,6 +152,11 @@ struct amdgpu_fence {
 	u64				context;
 	/* idx for ring backups */
 	unsigned int			backup_idx;
+	/*
+	 * gpu_reset_counter + 1 at the multi-ring reset that gave the job its
+	 * second chance, 0 if it did not get one yet
+	 */
+	unsigned int			spared_reset;
 };
 
 extern const struct drm_sched_backend_ops amdgpu_sched_ops;
-- 
2.56.1

