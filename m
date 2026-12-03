Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B7F606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 17:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=KGJSNdaz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BEE310E064;
	Thu,  3 Dec 2026 17:40:40 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAD4B10E53A;
 Thu,  3 Dec 2026 17:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=05lYPWhD/8SCMuFcKMuPsJSBiCuLeHzW4p+8+27XVjs=; t=1796319634; x=2111679634; 
 b=KGJSNdaz71QJ+971Vpl1P5XvofMRdEXE6Nzv6YGCqZVC/vkAJEMNWqMzGbiiXwKe+7QR9SxiWzq
 XywWTCNaF5qswIsYYPQvabMll97b9gweJM5QJ3sFh1A6qnv6sz05XGNclEtkJxseTkGYgbiX7GxKP
 4b8hwGN0Capi7IqXH1L2lupp6zHyTsmiEs4Ym0x2J0Xn/xLPSg6NKC/6uMySGIUHDorEnZIHLVUGO
 Th4Q1Xn5iBGbNlaCBFRDn7DIU5jZutkcAjTU4TGMaMv7cxqLJmnLChrW/s7Lr0doWsQJViUcwC2Km
 vyErcScj8a5dTxVura1RS5/lgxoUfqOX+KVA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xZAnI-00000001kb3-33Ui; Thu, 03 Dec 2026 18:40:32 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Philipp Stanner <phasta@kernel.org>, amd-gfx@lists.freedesktop.org
Subject: [PATCH v4] drm/sched: Track sched fence scheduled and finished time
 directly
Date: Thu,  3 Dec 2026 17:40:25 +0000
Message-ID: <20261203174025.10557-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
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

Philipp reports the current usage of overwriting the dma-fence timestamp
from the free_job worker is racy and unsafe due missing memory ordering
and especially with drivers which use own unordered submit workqueue for
the scheduler. Consider also that the timestamp field is the union in the
dma-fence object.

On top of these serious issues, there is also a smaller problem where the
said race can cause GPU time overaccounting.

Lets try and solve all issues in one swoop by stopping messing with
dma-fence internals and just track what we want in our own derived fence
object.

We care about fence submit and finish times and by adding a dedicated
lock to manage them we can safely access both and adjust the former
without any races, and without needing to overwrite the internal dma-fence
timestamp field.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
References: https://lore.kernel.org/dri-devel/20261119131830.2535266-2-phasta@kernel.org/
References: https://lore.kernel.org/dri-devel/20261117094324.8256-1-tvrtko.ursulin@igalia.com/
Cc: Christian König <christian.koenig@amd.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org
---
v2:
 * Fix kerneldoc copy and paste.
 * Grab timestamps after obtaing locks.
 * Prevent negative job durations on canceled/timedout jobs.

v3:
 * Do not miss timestamp adjustment when multiple jobs complete.

v4:
 * Rebase for upstream changes.
 * More consolidate advance timestamp helper with a better kerneldoc.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c    | 15 ++++----
 drivers/gpu/drm/scheduler/sched_entity.c   |  6 ++--
 drivers/gpu/drm/scheduler/sched_fence.c    | 21 +++++++++--
 drivers/gpu/drm/scheduler/sched_internal.h | 41 ++++++++++++++++++++++
 drivers/gpu/drm/scheduler/sched_main.c     | 19 ++--------
 include/drm/gpu_scheduler.h                | 39 ++++++++++++++++++++
 6 files changed, 113 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
index 415f23aa08a0..1a6985283acc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -171,21 +171,20 @@ static unsigned int amdgpu_ctx_get_hw_prio(struct amdgpu_ctx *ctx, u32 hw_ip)
 static ktime_t amdgpu_ctx_fence_time(struct dma_fence *fence)
 {
 	struct drm_sched_fence *s_fence;
+	ktime_t start, end;
 
 	if (!fence)
 		return ns_to_ktime(0);
 
-	/* When the fence is not even scheduled it can't have spend time */
 	s_fence = to_drm_sched_fence(fence);
-	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
-		return ns_to_ktime(0);
+	drm_sched_fence_get_times(s_fence, &start, &end);
+
+	/* When the fence is not even scheduled it can't have spend time */
+	if (!start)
+		return start;
 
 	/* When it is still running account how much already spend */
-	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
-		return ktime_sub(ktime_get(), s_fence->scheduled.timestamp);
-
-	return ktime_sub(s_fence->finished.timestamp,
-			 s_fence->scheduled.timestamp);
+	return ktime_sub(end ?: ktime_get(), start);
 }
 
 static ktime_t amdgpu_ctx_entity_time(struct amdgpu_ctx *ctx,
diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index bc5141c85fbc..fd59844cb989 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -78,8 +78,10 @@ ktime_t drm_sched_entity_stats_job_add_gpu_time(struct drm_sched_job *job)
 	struct drm_sched_fence *s_fence = job->s_fence;
 	ktime_t start, end, duration;
 
-	start = dma_fence_timestamp(&s_fence->scheduled);
-	end = dma_fence_timestamp(&s_fence->finished);
+	drm_sched_fence_get_times(s_fence, &start, &end);
+	if (WARN_ON_ONCE(!start || !end || ktime_after(start, end)))
+		return ns_to_ktime(0);
+
 	duration = ktime_sub(end, start);
 
 	spin_lock(&stats->lock);
diff --git a/drivers/gpu/drm/scheduler/sched_fence.c b/drivers/gpu/drm/scheduler/sched_fence.c
index 9f938f5a7e55..181790ebf369 100644
--- a/drivers/gpu/drm/scheduler/sched_fence.c
+++ b/drivers/gpu/drm/scheduler/sched_fence.c
@@ -65,6 +65,8 @@ static void drm_sched_fence_set_parent(struct drm_sched_fence *s_fence,
 void drm_sched_fence_scheduled(struct drm_sched_fence *fence,
 			       struct dma_fence *parent)
 {
+	ktime_t now;
+
 	/* Set the parent before signaling the scheduled fence, such that,
 	 * any waiter expecting the parent to be filled after the job has
 	 * been scheduled (which is the case for drivers delegating waits
@@ -74,14 +76,28 @@ void drm_sched_fence_scheduled(struct drm_sched_fence *fence,
 	if (!IS_ERR_OR_NULL(parent))
 		drm_sched_fence_set_parent(fence, parent);
 
-	dma_fence_signal(&fence->scheduled);
+	spin_lock_irq(&fence->ts_lock);
+	now = ktime_get();
+	fence->start_ts = now;
+	spin_unlock_irq(&fence->ts_lock);
+
+	dma_fence_signal_timestamp(&fence->scheduled, now);
 }
 
 void drm_sched_fence_finished(struct drm_sched_fence *fence, int result)
 {
+	unsigned long flags;
+	ktime_t now;
+
 	if (result)
 		dma_fence_set_error(&fence->finished, result);
-	dma_fence_signal(&fence->finished);
+
+	spin_lock_irqsave(&fence->ts_lock, flags);
+	now = ktime_get();
+	fence->finished_ts = now;
+	spin_unlock_irqrestore(&fence->ts_lock, flags);
+
+	dma_fence_signal_timestamp(&fence->finished, now);
 }
 
 static const char *drm_sched_fence_get_driver_name(struct dma_fence *fence)
@@ -217,6 +233,7 @@ struct drm_sched_fence *drm_sched_fence_alloc(void *owner,
 	fence->owner = owner;
 	fence->drm_client_id = drm_client_id;
 	spin_lock_init(&fence->lock);
+	spin_lock_init(&fence->ts_lock);
 
 	return fence;
 }
diff --git a/drivers/gpu/drm/scheduler/sched_internal.h b/drivers/gpu/drm/scheduler/sched_internal.h
index 32d3ddb820be..c9d328920d42 100644
--- a/drivers/gpu/drm/scheduler/sched_internal.h
+++ b/drivers/gpu/drm/scheduler/sched_internal.h
@@ -67,6 +67,47 @@ void drm_sched_fence_scheduled(struct drm_sched_fence *fence,
 			       struct dma_fence *parent);
 void drm_sched_fence_finished(struct drm_sched_fence *fence, int result);
 
+/**
+ * drm_sched_fence_advance_start_time - Advance a scheduler fence start time
+ * @next: scheduler fence whose start time is to be advanced
+ * @prev: completed scheduler fence which preceded @next on the same timeline
+ *
+ * The start time of a job is recorded when it is handed to the backend, which
+ * with pipelined submission can be before it actually starts executing on the
+ * hardware, since the backend defines the queue depth. Jobs on a timeline run
+ * in order so the earliest @next can have started is when @prev finished. When
+ * @prev is retired, this will move @next's start time forward to @prev's finish
+ * time so that only the time actually spent on the hardware is accounted.
+ *
+ * The start timestamp is only changed if:
+ *
+ * - @next has been scheduled - otherwise there is nothing to adjust since the
+ *   start timestap is yet to be recorded.
+ *
+ * - @prev finished after @next's current start so we can never pull the start
+ *   earlier to what it already was.
+ *
+ * - @prev did not finish after @next, for example if finished timestamp has
+ *   been recorded out of order due run_job() failing.
+ *
+ * As we lock both fences these rules guarantees start_ts is always before or
+ * equal to finished_ts.
+ */
+static inline void
+drm_sched_fence_advance_start_time(struct drm_sched_fence *next,
+				   struct drm_sched_fence *prev)
+{
+	spin_lock_irq(&prev->ts_lock);
+	spin_lock_nested(&next->ts_lock, SINGLE_DEPTH_NESTING); /* Timeline order */
+	if (next->start_ts &&
+	    ktime_after(prev->finished_ts, next->start_ts) &&
+	    (!next->finished_ts ||
+	     !ktime_after(prev->finished_ts, next->finished_ts)))
+		next->start_ts = prev->finished_ts;
+	spin_unlock(&next->ts_lock);
+	spin_unlock_irq(&prev->ts_lock);
+}
+
 /**
  * drm_sched_entity_queue_pop - Low level helper for popping queued jobs
  *
diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index dfd7d4702f0b..8025f5abb855 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -952,22 +952,9 @@ drm_sched_get_finished_job(struct drm_gpu_scheduler *sched)
 		next = list_first_entry_or_null(&sched->pending_list,
 						typeof(*next), list);
 		if (next) {
-			/* Make the scheduled timestamp more accurate.
-			 *
-			 * TODO:
-			 * Stop overwriting a fence's timestamp.
-			 *
-			 * test_bit_acquire() ensures ordering so that only
-			 * timestamps that are actually present already get
-			 * overwritten (timestamp is a union).
-			 *
-			 * The counter-part of the barrier is located in
-			 * dma_fence_signal_timestamp_locked().
-			 */
-			if (test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT,
-				     &next->s_fence->scheduled.flags))
-				next->s_fence->scheduled.timestamp =
-					dma_fence_timestamp(&job->s_fence->finished);
+			/* make the scheduled timestamp more accurate */
+			drm_sched_fence_advance_start_time(next->s_fence,
+							   job->s_fence);
 
 			/* start TO timer for next job */
 			drm_sched_start_timeout(sched);
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index 748a93f5a0a4..8fbe527feced 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -308,6 +308,25 @@ struct drm_sched_fence {
          */
 	struct dma_fence		finished;
 
+	/**
+	 * @ts_lock: Lock used for @start_ts and @finished_ts.
+	 */
+	spinlock_t			ts_lock;
+
+	/**
+	 * @start_ts: ktime of fence GPU execution start or 0 is not started.
+	 *
+	 * Must be accessed via helpers.
+	 */
+	ktime_t				start_ts;
+
+	/**
+	 * @finished_ts: ktime of fence GPU execution end or 0 if not finished.
+	 *
+	 * Must be accessed via helpers.
+	 */
+	ktime_t				finished_ts;
+
 	/**
 	 * @deadline: deadline set on &drm_sched_fence.finished which
 	 * potentially needs to be propagated to &drm_sched_fence.parent
@@ -344,6 +363,26 @@ struct drm_sched_fence {
 
 struct drm_sched_fence *to_drm_sched_fence(struct dma_fence *f);
 
+/**
+ * drm_sched_fence_get_times() - Get scheduler fence start and finished times
+ * @fence: Scheduler fence
+ * @scheduled: Pointer to scheduled time storage
+ * @finished: Pointer to finished time storage
+ *
+ * Obtains scheduler fence scheduled and finished times.
+ */
+static inline void
+drm_sched_fence_get_times(struct drm_sched_fence *fence,
+			  ktime_t *scheduled, ktime_t *finished)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&fence->ts_lock, flags);
+	*scheduled = fence->start_ts;
+	*finished = fence->finished_ts;
+	spin_unlock_irqrestore(&fence->ts_lock, flags);
+}
+
 /**
  * struct drm_sched_job - A job to be run by an entity.
  *
-- 
2.56.0

