Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9570606A325
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOrOCdVn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A47010E66F;
	Sun, 20 Dec 2026 11:04:28 +0000 (UTC)
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com
 [209.85.222.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68EB110E154
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:52 +0000 (UTC)
Received: by mail-qk1-f178.google.com with SMTP id
 af79cd13be357-93f20c3aaa5so198280685a.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625371; x=1798230171; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aJ5vDBJhBhWPLegNhXQ729DdEcIrB8uGuL4U41Zr7qM=;
 b=uOrOCdVnM7bUHuvLCvvkp/CmRIDkzFZUgH+HK49eQC7HN3tHr/8nFXpD+S9kI+WNbI
 xgR4WRmmi8kCLdwLYd88JBDspgP3BmGxzt+Kp8VengPT5XcylBKU9Mv+d9+ykHR28Wis
 ROebajIZUq7Ft2age2Fnxfuge34n5FeVzlcN0WVGxjOQrn5mLo+/TERqIiMXFdDS1WKz
 Qn4GKB7DcNKAjSW0pmhpWxmYHY8e2Weda7ZunUZ2bs2/NflqYZts1UYxobkDkEdLHpQY
 xxyAXx0M7Qa+Rjiwh3vL7A0sMYAwy8ChXgJsvfIz71jHgJ8X2ohnWcjSW47e5Ox0D3LX
 TDXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625371; x=1798230171;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aJ5vDBJhBhWPLegNhXQ729DdEcIrB8uGuL4U41Zr7qM=;
 b=NkV1a0qKKQau0WuGIM0cezw3vudwTqnzom52+7X19COflttgQxo0wUIFTNMAQ2pRQD
 bHX8IJpw/gV6T2VN3qID4YAwrv0wYMAh5aosISJoACo2qbvZZVrS/QVJ3nEwEcv59P8f
 Ou9IfSxZcN3U9Uw7FbwEM+j/CG4iqM/1b4HqwDC35l3NwIiirkBDA/X6852iroYKAd2r
 sj/pRu3be1i0i999YlkTYPuZtxUTq1QxJorJOsuyxaGVV4tKJJDhbSxNlptNCTipCxJi
 /D+mTAZjdVOcEEsMmIAXptohGn1UQd6HrklhbM9HhhP/O4/BjXirBKoHnmt70bQ+R2fR
 WlnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGvk+khUQPd+w+QbnIds6xXRFfqT1ufqp112EB9DFUrUwy6Ukq2tgywHjK8rlVKInpwL0TH9DfI@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE54v2KQOEr4Bkg6T4mQ1yz6rgGSvLVa9JIBcgONmiAnAh1lyug
 yzc3ShpWNmu0132Z56uWXuiEcXgszSesR0gMxdBBzgs5YCo9emPCwGuO
X-Gm-Gg: AZFdTZcQS9620bs5eoVn71KJFkiQjlBg9rCusnXEVPEOWbLy2BQ9HKF30NNxpuCkGqH
 vNznGZQW/tWw0b7ku+XnTlZjHoMpKnJAxEyFXKcxgyLS52CJSsVqdPEvO42qclfxIvJqU20sQdG
 CRmieWCS8xV3P5iYHaNNp5iV18VQxgBK26P0VMYMJk26ADxjExYZOoMK+lab3uj0hSnX+VX7B+c
 aVvJNRRAnIDon+FFl6fVbBEKV/KGmtWNplg+mp6mblLnqTiwlottIfhTeXNdtkVJCaS7QH9LjUo
 +2Mi671PZlta2VoVZVfsl7d9vJ4+TeEg09KAhXkHSjjrnffJxpFnTr4YqxT8DR8Y8bG89mfOcfE
 DD1KIxKvsMgNDquW6Oxet6PBgxuZPV90rWRs1L9xCnDlimiwhGzZ6j8NVzKnQO+P81wRr0wvlei
 t0ejmau5mGKu2uTodWCZqamvIviHqhfQCPYHzZqFBGGw3HZNaFptCmodj1cV+CmodlqFvqZyU/b
 Fg6KsC4hxAmptYwUYVH+V/OOB8D/JGQnilSUgXLPtCnvuCWdHnrLSMAQVBV/kKuC+j3yHXw4hCf
 g2jua5j8lNrUWrLUy2+NbGVOkca5s24ihSH3J7WNwHFZm8VPKUZKEXCqCukyKaVYiBDul0jKqA6
 1zvnPE5wIBbmrAmHsIGM9E2Hdy+quRUDPidA6KGagYnbCu03wRJ/esnO1pIjBZ/37VbqVIyk=
X-Received: by 2002:a05:620a:a8c3:20b0:94d:1827:bf86 with SMTP id
 af79cd13be357-94f129af5a1mr910438985a.48.1797625371201; 
 Fri, 18 Dec 2026 12:22:51 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:50 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 5/5] drm/amdgpu: restart the schedulers of a failed GPU
 recovery
Date: Fri, 18 Dec 2026 16:22:32 -0400
Message-ID: <20261218202232.1584120-6-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_halt_activities() stops the scheduler of every ready ring
with drm_sched_wqueue_stop() before the reset.
amdgpu_device_sched_resume() starts them again. When the ASIC reset or
the reinitialization fails, amdgpu_device_gpu_recover() goes to
reset_unlock and amdgpu_device_sched_resume() does not run, so the
schedulers stay stopped.

The fences of the jobs that were queued on these schedulers then never
signal, and processes that wait for them do not return. The finished
jobs of a stopped scheduler are not freed, and drm_sched_job_timedout()
puts the timed-out job back on the pending list, so the timeout fires
again for a job that the reset already completed. Before commit
11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover"), a
failed ASIC reset fell through to the scheduler restart.

On the failure path, start the schedulers that the recovery stopped.
The previous patch stores the failure in reset_res first, so user jobs
complete with -ENODEV instead of running. Kernel jobs run on rings that
are ready. On a ring that is not ready, amdgpu_ib_schedule() rejects
every job, and the fence signals with an error. For the rings that
serve TTM buffer moves and clears (mman.buffer_funcs_scheds) or VM page
table updates (vm_manager.vm_pte_scheds), that would let TTM and the VM
code take memory operations that never ran as done: stale VRAM handed
out as cleared, or pages freed while page table entries still point at
them. These rings are not started while they are not ready, and their
jobs stay pending until a recovery makes the ring ready again. Other
rings that are not ready (VCN, JPEG, GFX, compute) are started: their
jobs are user jobs, which are skipped, or ring and IB tests.

The barrier before the restart orders the reset_res store before the
write of pause_submit in drm_sched_wqueue_start(). A run_job work item
queued on another CPU by drm_sched_wakeup(), which reads pause_submit
before it calls queue_work(), then also sees the store.

A failed reset can leave a ring not ready, for example after a failed
ring test. Such a ring is skipped by the stop and start loops of the
next recovery. A new flag, sched_stopped_for_reset, marks the rings that
the recovery stopped. The halt and resume of later recoveries also stop
and start rings that keep the flag, and the flag is cleared only when the
ring is ready again. Without it, a ring whose test failed in one
recovery would stay stopped after the next one, even if that one
succeeds, and on the next failure it would not be stopped before the
reset. Rings that a per-ring or engine reset left stopped and not ready,
outside a full recovery, are not flagged and are not changed.

Note for backports: the Fixes tag names the commit that removed the
restart, but this patch depends on the previous one, which keeps user
work off the failed device. Without it, the restarted schedulers would
run user jobs on hardware that did not come back. Kernels up to v7.0 also
stop the schedulers with drm_sched_stop(), which detaches the pending
jobs, and need drm_sched_start() instead. The patch does not apply to
them as is.

Testing: the series was tested as a backport to RHEL 9
(5.14.0-741.29.1.el9_9), not on mainline or amd-staging, on a Ryzen 5
7600X (Raphael iGPU, VCN 3.1.2), single runs. 5.14 stops the schedulers
with drm_sched_stop(), so the backport restarts with
drm_sched_start(sched, -ENODEV) and keeps stop and start paired per
ring. On a ring kept stopped, the jobs that were on the hardware stay
pending there instead of being force-completed. The
drm_sched_wqueue_start() restart and the force-completed fences of this
version were not exercised. Results:

 - Real MODE2 failure (per-ring reset skipped by a test-only patch):
   one recovery, no second ring reset, no lockup.
 - vcn_dec_0 marked not ready by a test-only patch before an injected
   failure: decoding worked after each of the next two successful
   recoveries.
 - sdma0, the TTM buffer and VM page table ring on this iGPU, marked not
   ready the same way: no job was scheduled on sdma0 or completed
   without running, and the next successful recovery brought it back. A
   running encode client blocked until then.

Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 85 +++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  8 ++
 2 files changed, 90 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 0453a5e80..d65d36e48 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5644,6 +5644,45 @@ static void amdgpu_device_recovery_put_reset_lock(struct amdgpu_device *adev,
 	amdgpu_device_unlock_reset_domain(tmp_adev->reset_domain);
 }
 
+/*
+ * The schedulers that a GPU recovery stops and starts again: those of ready
+ * rings, and those that an earlier recovery stopped while the ring is not
+ * ready (see amdgpu_ring.sched_stopped_for_reset).
+ */
+static bool amdgpu_device_ring_sched_for_reset(struct amdgpu_ring *ring)
+{
+	if (amdgpu_ring_sched_ready(ring))
+		return true;
+
+	return ring && !ring->no_scheduler && ring->sched_stopped_for_reset;
+}
+
+/*
+ * A ring that is not ready and that serves TTM buffer moves and clears or VM
+ * page table updates stays stopped. amdgpu_ib_schedule() rejects its jobs, so
+ * their fences would signal with an error, and TTM and the VM code would take
+ * a move, clear or page table update that never ran as done. Its jobs stay
+ * pending until a recovery makes the ring ready again.
+ */
+static bool amdgpu_device_ring_keep_stopped(struct amdgpu_ring *ring)
+{
+	struct amdgpu_device *adev = ring->adev;
+	unsigned int i;
+
+	if (amdgpu_ring_sched_ready(ring))
+		return false;
+
+	for (i = 0; i < adev->mman.num_buffer_funcs_scheds; i++)
+		if (adev->mman.buffer_funcs_scheds[i] == &ring->sched)
+			return true;
+
+	for (i = 0; i < adev->vm_manager.vm_pte_num_scheds; i++)
+		if (adev->vm_manager.vm_pte_scheds[i] == &ring->sched)
+			return true;
+
+	return false;
+}
+
 static void amdgpu_device_halt_activities(struct amdgpu_device *adev,
 					  struct amdgpu_job *job,
 					  struct amdgpu_reset_context *reset_context,
@@ -5659,10 +5698,11 @@ static void amdgpu_device_halt_activities(struct amdgpu_device *adev,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
-			if (!amdgpu_ring_sched_ready(ring))
+			if (!amdgpu_device_ring_sched_for_reset(ring))
 				continue;
 
 			drm_sched_wqueue_stop(&ring->sched);
+			ring->sched_stopped_for_reset = true;
 
 			if (need_emergency_restart)
 				amdgpu_job_stop_all_jobs_on_sched(&ring->sched);
@@ -5823,10 +5863,13 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
-			if (!amdgpu_ring_sched_ready(ring))
+			if (!amdgpu_device_ring_sched_for_reset(ring) ||
+			    amdgpu_device_ring_keep_stopped(ring))
 				continue;
 
 			drm_sched_wqueue_start(&ring->sched);
+			if (amdgpu_ring_sched_ready(ring))
+				ring->sched_stopped_for_reset = false;
 		}
 
 		if (!drm_drv_uses_atomic_modeset(adev_to_drm(tmp_adev)) && !job_signaled)
@@ -5888,6 +5931,40 @@ static void amdgpu_device_display_reset_failed(struct list_head *device_list)
 #endif
 }
 
+/*
+ * A failed recovery returns without restarting the schedulers that
+ * amdgpu_device_halt_activities() stopped. Jobs queued on them never run and
+ * their fences never signal, so processes waiting on them do not return.
+ * Finished jobs are not freed, and the timed-out job that
+ * drm_sched_job_timedout() puts back on the pending list keeps the timeout
+ * armed. Start the stopped schedulers again, including those whose ring is
+ * no longer ready, except the memory management rings that
+ * amdgpu_device_ring_keep_stopped() keeps stopped. The caller has stored the
+ * failure in reset_res, so amdgpu_job_run() does not run user jobs on the
+ * device.
+ */
+static void amdgpu_device_sched_reset_failed(struct list_head *device_list)
+{
+	struct amdgpu_device *tmp_adev = NULL;
+	int i;
+
+	/* Order the reset_res store, see amdgpu_device_sched_resume() */
+	smp_wmb();
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+			struct amdgpu_ring *ring = tmp_adev->rings[i];
+
+			if (!ring || ring->no_scheduler ||
+			    !ring->sched_stopped_for_reset ||
+			    amdgpu_device_ring_keep_stopped(ring))
+				continue;
+
+			drm_sched_wqueue_start(&ring->sched);
+		}
+	}
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -6056,8 +6133,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	 */
 	if (r || !(job_signaled || need_emergency_restart))
 		atomic_set(&adev->reset_domain->reset_res, r);
-	if (r)
+	if (r) {
 		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
+		amdgpu_device_sched_reset_failed(&device_list);
+	}
 	amdgpu_device_display_reset_failed(&device_list);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 6224a9f94..01702ab6b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -312,6 +312,14 @@ struct amdgpu_ring {
 	uint32_t		*ring_backup;
 	unsigned int		ring_backup_entries_to_copy;
 	bool			reemit;
+	/*
+	 * Set when amdgpu_device_halt_activities() stops the scheduler for a
+	 * GPU recovery, cleared when a successful recovery starts it again
+	 * while the ring is ready. A ring that is not ready keeps the flag, so
+	 * that every later recovery stops it before the reset and starts it
+	 * again afterwards.
+	 */
+	bool			sched_stopped_for_reset;
 	struct amdgpu_fence	*guilty_fence;
 	unsigned		rptr_offs;
 	u64			rptr_gpu_addr;
-- 
2.52.1

