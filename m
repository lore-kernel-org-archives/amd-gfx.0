Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6925F606A6A6
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncXApAjL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA65A10E8F8;
	Fri,  1 Jan 2027 00:00:36 +0000 (UTC)
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com
 [209.85.160.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6284310E8EA
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:00:26 +0000 (UTC)
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-5606ff21b94so128206281cf.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761625; x=1799366425; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dvstbgfQ4LQzu+199l4aW2/cwiChfZCriTPtzsvq0/s=;
 b=ncXApAjL83xLCez/ValSTHyhWtuLPvdCyfeYnsBOjyvkopXV1aezGHNYwaYPap4qVm
 FeaKK5ni/1XMaWOfz4Fwc2w+vje2zawx7GjzZW0+PKHMNTSCRo/oEfqnSNp54S9Y6P32
 lHJViGzInyO8LuD8M8a3ef5XE30vTRJ428iLwi2NyYi2jjqodcOzbdiwh+ZSsQOMTsCd
 mv29ZfeujKCooZHOKGSY5lJPq74PMKrbIjfJj46O5oCFcFbPLpgKyRBZdEHWjSmDA55F
 Nc2djXYdVTbkRLJ206FVqP9pas/icP2SIsd3O1ee06U/mSYZw9sZPdVZLWz406WOdTQi
 YyXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761625; x=1799366425;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dvstbgfQ4LQzu+199l4aW2/cwiChfZCriTPtzsvq0/s=;
 b=bp7VQn4xgiXUWKrf9pt8Hk0WnNSYZ+fVObMGFCKAEkyPReeeYrU60gLTpA9v25KVMD
 cQF7vAWmV3YbkpLHZrnwOTNsfBe+DXMvpCO7e3tjjg5+9JqiGfUsq1alMrYfo8YJ3qsq
 K6ErNOLHZhLs6wY9FzRR4dnRsjCmy0dah+fsx1Ew0Y/0HedZtCL80AgCP3IUKbT3gTmo
 gvpzH8SL74Mc2+laMfB2lXEzcss57sB+XcJl3NeM7InWvzMUz280T7yLM3WGyT24HYqU
 oYdFOLdLv0ukp0q3MmqExDrnUmit+mGtkQYqDgZE6p9cBwmoyyp4KKjP7dg7f8QhFXUE
 dSsw==
X-Forwarded-Encrypted: i=1;
 AL+hErGuV+5BYweolrt4/W1ukEUtIcxdUbRbxCppm0hqgO/5v9vwmq0w7FsZ+MFtZQA0HjcBLsr+vEb9@lists.freedesktop.org
X-Gm-Message-State: AB4q+uErUKjYFR1aJnE5lsi43p+YK+BcAgL8PH6HqI8ZiNg+7ojqpKnZ
 J69OGeeYoMaVCL4wPDDSyMgYh0jeHJwnOqHdDgU90UHA+nQjTgPE2m4J
X-Gm-Gg: AZFdTZcqktUyDW8GLy5tS2p9U41HcjnIlNzQIhJfeDvFJQVUoE0zWt+/Ig2LsHpt+vj
 7YFtrVjhVxCNemdRRcARCg277dx2VhfsH+19dC/PPqJyFJVVYEGgErCRaNORIPDj7MYhHGUC+NY
 aD7oLBd9Ki3zVN/qPkytR1Q3AeRSVRXtuZOggQ3V9URionM0GQNxs33WDeobbDpoC6Qkgyus2NZ
 oeKC6zVJkrGfI8TAO5e3YGctM7Uvms58TmL2G0juMwmiLP+/yJ88drb7MbY0GruOiDYIFlJNEFU
 1tUmCuCm6hz2YW856YX5RdbAvuwGReB7BjVV+1l83Oj9PlxvgcMrdNPbdGSa7FGWzEGVRObP1hq
 eiGAKDJiER+gan7vP6PrvGKwcndBgIhToocs645uBSkwA3RpRG/doafs0mfoFtNOXk1TmLsTsLQ
 eNRpPixz4YKNL8ddkUI7Oxbr1i/uPml9NsXVrc0GnGPrE7gbtgn3EvsA6MaYPQ1PfssoDzURKmn
 tJ5ibsvb61dwkznlQdTdbI+BFx0D3S74Bs62yac7Rlh/43wTOAEnvF9abnrq57sHR9k0rGIkgKS
 T/jEFfFn/UMc0k515iiLut318WN315nTb+E5GMBuIMjeMuURmfzNUv90Hp2bxkuLA/qQBPpJFH5
 rUhezeOL5YLr3AXD0pEHuTIedP23nU6wYe9S09KNO19cVWIHZTGNH61eWNGjV3e3SQ6vyKQ==
X-Received: by 2002:a05:622a:a06:b0:560:84b7:982f with SMTP id
 d75a77b69052e-5608f48d9ffmr506354001cf.50.1798761625059; 
 Thu, 31 Dec 2026 16:00:25 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68193fsm305529521cf.24.2026.12.31.16.00.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:00:24 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v3 5/5] drm/amdgpu: clear VRAM with the CPU when a clear
 does not run
Date: Thu, 31 Dec 2026 20:00:16 -0400
Message-ID: <20270101000016.2000279-6-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A clear of VRAM that the GPU does not run leaves the old contents for
the buffer that relies on it. After a failed GPU recovery, a suspend or
a runtime suspend cancels the pending kernel jobs. A process keeps a
buffer whose create-time clear was cancelled, when the suspend is
aborted and also after the resume, and can read the previous contents of
the memory. All GEM buffers in VRAM are created with
AMDGPU_GEM_CREATE_VRAM_CLEARED. An APU does not evict VRAM except for
hibernation, and when the buffer move ring is not ready,
amdgpu_bo_move() falls back to a CPU copy (ttm_bo_move_memcpy()) of the
uncleared memory. A new buffer that gets memory freed by a pipelined
eviction relies on the wipe of that memory in the same way.

Do such a clear with the CPU, through the VRAM aperture, before its
fence signals: in amdgpu_job_run() for a clear that is cancelled,
skipped or rejected, and in amdgpu_device_complete_failed_work() for the
clears on the rings before their fences are force-completed. The
hardware fence of the job records the range. A suspend cancels the jobs
before amdgpu_device_suspend() tears down the TTM entities and suspends
the non-display IP blocks, so the aperture is accessible. After an
unbind has unplugged the device, drm_dev_enter() fails and nothing is
cleared or reported; the memory can no longer be reached then.

The GPU jobs and the CPU mappings of a buffer wait for that fence
through its reservation object, and the next owner of memory freed by a
pipelined eviction waits through the fences of the VRAM manager. Two
CPU readers did not wait:

 - amdgpu_bo_move() fell back to ttm_bo_move_memcpy(), which waits for
   the fences of the buffer only after the copy. An eviction in
   amdgpu_device_prepare() could copy a buffer whose clear the scheduler
   had not run yet. Wait for the buffer before the CPU copy, as radeon
   and nouveau do.
 - amdgpu_ttm_access_memory(), which ttm_bo_vm_access() uses for ptrace
   and /proc/<pid>/mem access to a mapping of the buffer, read the
   memory without waiting. Wait for the kernel fences of the buffer (its
   clear and moves) first, interruptibly and for at most 15 seconds, as
   TTM waits for a buffer. A reset that force-completes a clear had the
   same effect before this series.

amdgpu_device_complete_failed_work() takes the jobs on the rings as not
run, as its force completion of their fences does. From the first CPU
clear to the force completion it stops the fence interrupt
(amdgpu_fence_driver_isr_toggle(), as amdgpu_device_pre_asic_reset()
does) and the fallback timers, so that these do not signal a fence of
the rings while the CPU still writes the memory of its job. A waiter
that enables signaling on such a fence starts the fallback timer of its
ring again, which then signals the fence only if the engine has run the
job. An engine that still runs jobs after the failed recovery is not
covered: it can run a copy that precedes such a clear on its ring while
the CPU clears the memory that the copy reads, for example the copy of
the same buffer move (amdgpu_move_blit() queues the copy and the wipe of
the old memory on one entity, ordered only by the ring), and the moved
buffer then holds zeros. The same applies to a clear that
amdgpu_job_run() does with the CPU while the copy before it on its
entity is on the ring: when the cancellation starts between the two
jobs, or when the ring rejects the clear. A dependency on the copy would
not order them, because the scheduler ignores dependencies on fences of
the same entity, and a wait for the copy in amdgpu_job_run() would wait
for a fence that only the force completion signals, after the scheduler
has been stopped. The force completion takes the results of these copies
as lost in any case.

A force completion leaves -ECANCELED on the entity of a job. A completed
suspend and resume creates the TTM entities again, but after an aborted
suspend or a reset the TTM entity keeps the error, and every later clear
on it is skipped. A clear of VRAM writes only memory that its buffer
owns and uses no GART window that an earlier job of the entity programs.
Do not skip it because of the error of its entity or because of a
VRAM-loss count after its creation. This also applies to a healthy
device after a reset. Copies are still skipped: a copy whose GART
window job was force-completed would read through a window that was not
programmed. A clear that runs without an error ends the error of its
entity, so the buffer moves and window jobs that follow it on the same
entity run again, while those before it are skipped as before this
patch: which moves are skipped depends on the order of the jobs on the
entity. A move into VRAM whose copy is skipped leaves the previous
contents of the new memory in the buffer, as before this patch.

Not covered:

 - VRAM that the CPU cannot reach through the aperture, beyond the
   CPU-visible size or without an aperture mapping, is not cleared, and
   a warning is logged, because clearing it through MM_INDEX/MM_DATA
   would take minutes per GiB with interrupts disabled. A buffer in that
   memory keeps the previous contents; the GPU, and
   amdgpu_ttm_access_memory() through MM_INDEX/MM_DATA, can read them.
 - The write through the aperture is not checked. A device whose
   recovery failed after its memory controller was reset may drop
   writes through the BAR without an error.
 - A clear that is still queued when its TTM entity is destroyed, and
   whose wait for the entity ends early (a fatal signal, or the timeout
   for an exiting task), is completed by the scheduler without
   amdgpu_job_run() and is not done by the CPU.
 - A recovery, successful or not, and a ring reset complete the clears
   on their rings without the CPU (a ring reset those of the guilty
   context, or all of the ring when nothing is re-emitted). The memory
   of a wipe that it force-completes is not handed out as cleared (see
   the patch that keeps user work off a failed device), but a buffer
   whose create-time clear it force-completes, and a buffer that got
   memory from a pipelined eviction before the recovery, keep the
   previous contents. This is the existing reset behavior.

Testing: on one machine, a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with
an RX 5700 XT (Navi 10), on amd-staging-drm-next at commit e7b61e848adb
("drm/amdgpu: clear ring backup pointer on init failure"), built as
7.2.0, and as a backport to RHEL 9 (5.14.0-741.29.1.el9_9), with this
series and with subsets of it (this patch always together with the patch
that keeps user work off a failed device). The results below are from an
earlier version of that patch. The tests that run through the code
changed since then were repeated once with the series on each kernel
(see that patch), with the same results for this patch; the counts below
do not include these runs. Test-only patches injected the failures. For
the real failure, a test-only patch skipped the per-ring reset after a
VCN job timeout, so the full MODE2 reset ran and failed on the hardware
(vcn_dec_0 ring test, -110).

 - VRAM clears after an entity error, on the healthy iGPU: a test-only
   patch set -ECANCELED on the fence of a VRAM clear, as a force
   completion leaves it. With the patch that keeps user work off a
   failed device and this one (3 runs on each kernel), the clear was
   done by the CPU and the buffer read as zero, the wipe of a buffer
   released afterwards on the same entity ran, and two new VRAM_CLEARED
   buffers read as zero. Without these two patches (1 run on each
   kernel), the wipe was skipped, and the new buffers held the contents
   of the freed buffer (16384 of 16384 pages non-zero).
 - The wait in amdgpu_ttm_access_memory(): with the CPU clear delayed by
   1.5 s by a test-only patch, a read of a new buffer through
   /proc/self/mem waited in that function until the CPU clear had ended
   (traced) and read only zeros (3 runs on each kernel). Without these
   two patches, the read returned after 1 ms and found non-zero pages. A
   first run on RHEL used a 3 s delay. There the 2 s SDMA job timeout
   fired for the clear job while it still slept in amdgpu_job_run(),
   before its hardware fence existed, and the machine reset; in the one
   boot whose log was kept, this happened during the sdma0 ring reset
   that followed. Why it reset was not found. The trigger was the test
   delay, but a CPU clear that takes longer than the job timeout would
   reach the same path. A 64 MiB CPU clear took 2.1 ms on the iGPU,
   whose VRAM is system memory; the time through the BAR of the RX 5700
   XT was not measured.
 - After failed recoveries and failed suspend attempts on the iGPU (the
   test in the patch that keeps user work off a failed device), the
   clears that the completion cancelled read as zero (8 runs on each
   kernel).
 - On RHEL only, on the RX 5700 XT: a buffer whose clear a runtime
   suspend cancelled, and which that suspend evicted with the CPU copy
   while sdma0 was not ready, read as zero after the resume (the wait
   in amdgpu_bo_move() itself was not traced), and a buffer created
   after a successful recovery that lost VRAM read as zero. On
   amd-staging the device did not runtime suspend after the failed
   recovery, so neither ran there.

Not tested: the CPU clear in amdgpu_device_complete_failed_work() of a
clear that was already on a ring (no test produced one), VRAM outside
the CPU-visible aperture (the BAR covers all VRAM on both GPUs), the
return after an unplug with an observable effect, and lockdep.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 22 ++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 38 ++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c    | 31 ++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  4 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c    | 71 +++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h    |  1 +
 6 files changed, 159 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 1737b72f1..9308b55b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4368,7 +4368,8 @@ static void amdgpu_device_unmap_mmio(struct amdgpu_device *adev)
  * buffer moves and page table updates are lost: a suspend counts a VRAM
  * loss in amdgpu_device_evict_resources(), also on an APU, so that the VMs
  * write their page tables again; a teardown does not need them.
- * Freed VRAM whose wipe is cancelled is not handed out as cleared.
+ * Freed VRAM whose wipe is cancelled is not handed out as cleared, and the
+ * clears of VRAM that do not run are done by the CPU.
  */
 void amdgpu_device_complete_failed_work(struct amdgpu_device *adev)
 {
@@ -4418,6 +4419,23 @@ void amdgpu_device_complete_failed_work(struct amdgpu_device *adev)
 	 */
 	amdgpu_vram_mgr_cancel_wipes(adev);
 
+	/*
+	 * The hardware did not run the jobs on the rings: do their clears. The
+	 * fence interrupt and the fallback timers stay off until the force
+	 * completion below, so that they do not signal a fence whose memory the
+	 * CPU still writes. A waiter that enables signaling starts a fallback
+	 * timer again, which signals only jobs that the engine has run.
+	 */
+	amdgpu_fence_driver_isr_toggle(adev, true);
+	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+		struct amdgpu_ring *ring = adev->rings[i];
+
+		if (ring && ring->fence_drv.initialized) {
+			timer_delete_sync(&ring->fence_drv.fallback_timer);
+			amdgpu_fence_driver_cpu_clear(ring);
+		}
+	}
+
 	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 		struct amdgpu_ring *ring = adev->rings[i];
 
@@ -4425,6 +4443,8 @@ void amdgpu_device_complete_failed_work(struct amdgpu_device *adev)
 			amdgpu_fence_driver_force_completion(ring, NULL);
 	}
 
+	amdgpu_fence_driver_isr_toggle(adev, false);
+
 	/*
 	 * The schedulers that the failed recovery kept stopped start with the
 	 * others: their jobs would never be freed (see
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index faeaa6535..09c50acf3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -658,6 +658,44 @@ void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error)
 	spin_unlock_irqrestore(&drv->lock, flags);
 }
 
+/**
+ * amdgpu_fence_driver_cpu_clear - do the pending clears of a ring with the CPU
+ *
+ * @ring: ring whose fences are force-completed next
+ *
+ * For amdgpu_device_complete_failed_work(): the hardware did not run the jobs
+ * on the ring. Clear the VRAM of the clears among them with the CPU before
+ * their fences signal, see amdgpu_ttm_cpu_clear(). The caller stops the
+ * fence interrupt and the fallback timer of the ring until it force-completes
+ * the fences.
+ */
+void amdgpu_fence_driver_cpu_clear(struct amdgpu_ring *ring)
+{
+	struct amdgpu_fence_driver *drv = &ring->fence_drv;
+	unsigned long flags;
+	unsigned int i;
+
+	for (i = 0; i <= drv->num_fences_mask; ++i) {
+		struct amdgpu_fence *af = NULL;
+		struct dma_fence *fence;
+
+		spin_lock_irqsave(&drv->lock, flags);
+		fence = rcu_dereference_protected(drv->fences[i],
+						  lockdep_is_held(&drv->lock));
+		if (fence && !dma_fence_is_signaled_locked(fence) &&
+		    to_amdgpu_fence(fence)->cpu_clear_size)
+			af = to_amdgpu_fence(dma_fence_get(fence));
+		spin_unlock_irqrestore(&drv->lock, flags);
+
+		if (!af)
+			continue;
+
+		amdgpu_ttm_cpu_clear(ring->adev, af->cpu_clear_pos,
+				     af->cpu_clear_size);
+		dma_fence_put(&af->base);
+	}
+}
+
 /**
  * amdgpu_fence_driver_force_completion - force signal latest fence of ring
  *
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 3c2c09e86..1515696cb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -409,9 +409,17 @@ amdgpu_job_prepare_job(struct drm_sched_job *sched_job,
 	struct dma_fence *fence;
 	int r;
 
-	r = drm_sched_entity_error(s_entity);
-	if (r)
-		goto error;
+	/*
+	 * A clear of VRAM writes only memory that its buffer owns and uses no
+	 * GART window that an earlier job of the entity programs. An error that
+	 * a reset or a cancelled job left on the entity does not skip it: TTM
+	 * takes its fence as done, and the memory would keep its contents.
+	 */
+	if (!job->hw_fence->cpu_clear_size) {
+		r = drm_sched_entity_error(s_entity);
+		if (r)
+			goto error;
+	}
 
 	/*
 	 * The last GPU recovery failed: complete user jobs with an error
@@ -469,8 +477,12 @@ static struct dma_fence *amdgpu_job_run(struct drm_sched_job *sched_job)
 	 */
 	cancel = !job->user_submission && READ_ONCE(adev->cancel_kernel_jobs);
 
-	/* Skip job if VRAM is lost and never resubmit gangs */
-	if ((!cancel && job->generation != amdgpu_vm_generation(adev, job->vm)) ||
+	/*
+	 * Skip job if VRAM is lost and never resubmit gangs. A clear of VRAM
+	 * still runs: it writes only memory that its buffer owns.
+	 */
+	if ((!cancel && !job->hw_fence->cpu_clear_size &&
+	     job->generation != amdgpu_vm_generation(adev, job->vm)) ||
 	    (job->job_run_counter && job->gang_submit))
 		dma_fence_set_error(finished, -ECANCELED);
 
@@ -501,6 +513,15 @@ static struct dma_fence *amdgpu_job_run(struct drm_sched_job *sched_job)
 				ring->name);
 	}
 
+	/*
+	 * A clear of VRAM that does not reach the ring is done by the CPU
+	 * before its fence signals, so that its buffer, or the buffer that gets
+	 * the memory next, does not read the previous contents.
+	 */
+	if (!fence && job->hw_fence->cpu_clear_size)
+		amdgpu_ttm_cpu_clear(adev, job->hw_fence->cpu_clear_pos,
+				     job->hw_fence->cpu_clear_size);
+
 	job->job_run_counter++;
 	amdgpu_job_free_resources(job);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 7e343b94e..27c57bbad 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -152,6 +152,9 @@ struct amdgpu_fence {
 	u64				context;
 	/* idx for ring backups */
 	unsigned int			backup_idx;
+	/* VRAM range of a clear, cleared by the CPU if the GPU does not run it */
+	u64				cpu_clear_pos;
+	u64				cpu_clear_size;
 };
 
 extern const struct drm_sched_backend_ops amdgpu_sched_ops;
@@ -159,6 +162,7 @@ extern const struct drm_sched_backend_ops amdgpu_sched_ops;
 void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error);
 void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 					  struct dma_fence *timedout_fence);
+void amdgpu_fence_driver_cpu_clear(struct amdgpu_ring *ring);
 void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
 					     struct amdgpu_fence *guilty_fence);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 59d53328e..cceaf4391 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -643,6 +643,11 @@ static int amdgpu_bo_move(struct ttm_buffer_object *bo, bool evict,
 			return r;
 		}
 
+		/* ttm_bo_move_memcpy() waits only after the copy */
+		r = ttm_bo_wait_ctx(bo, ctx);
+		if (r)
+			return r;
+
 		r = ttm_bo_move_memcpy(bo, ctx, new_mem);
 		if (r)
 			return r;
@@ -1693,11 +1698,20 @@ static int amdgpu_ttm_access_memory(struct ttm_buffer_object *bo,
 	struct amdgpu_bo *abo = ttm_to_amdgpu_bo(bo);
 	struct amdgpu_device *adev = amdgpu_ttm_adev(abo->tbo.bdev);
 	struct amdgpu_res_cursor cursor;
+	long timeout;
 	int ret = 0;
 
 	if (bo->resource->mem_type != TTM_PL_VRAM)
 		return -EIO;
 
+	/* Not before a pending clear or move of the memory has run */
+	timeout = dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_KERNEL,
+					true, 15 * HZ);
+	if (timeout < 0)
+		return timeout;
+	if (!timeout)
+		return -EBUSY;
+
 	if (amdgpu_device_has_timeouts_enabled(adev) &&
 			!amdgpu_ttm_access_memory_sdma(bo, offset, buf, len, write))
 		return len;
@@ -2648,7 +2662,8 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
 			       struct dma_resv *resv,
 			       struct dma_fence **fence,
 			       bool vm_needs_flush,
-			       u64 k_job_id)
+			       u64 k_job_id,
+			       const struct amdgpu_res_cursor *vram)
 {
 	unsigned int num_loops, num_dw;
 	struct amdgpu_job *job;
@@ -2665,6 +2680,12 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	/* A clear of VRAM that does not run is done by the CPU, see amdgpu_job_run() */
+	if (vram && !src_data) {
+		job->hw_fence->cpu_clear_pos = vram->start;
+		job->hw_fence->cpu_clear_size = byte_count;
+	}
+
 	for (i = 0; i < num_loops; i++) {
 		uint32_t cur_size = min(byte_count, max_bytes);
 
@@ -2729,7 +2750,9 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 
 		r = amdgpu_ttm_fill_mem(adev, entity,
 					0, to, cur_size, resv,
-					&next, vm_needs_flush, k_job_id);
+					&next, vm_needs_flush, k_job_id,
+					bo->tbo.resource->mem_type == TTM_PL_VRAM ?
+					&dst : NULL);
 		if (r)
 			goto error;
 
@@ -2746,6 +2769,50 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 	return r;
 }
 
+/**
+ * amdgpu_ttm_cpu_clear - clear VRAM with the CPU
+ * @adev: amdgpu device
+ * @pos: offset of the memory in VRAM
+ * @size: number of bytes
+ *
+ * For a clear of VRAM that the GPU does not run: a job that
+ * amdgpu_device_complete_failed_work() cancels or force-completes, or that is
+ * skipped because of an error. The memory belongs to the buffer of the clear
+ * until the fence of the clear signals, and the readers of the buffer wait
+ * for that fence, so it is written before the fence signals. Only the part
+ * that the CPU reaches through the VRAM aperture is cleared; clearing the
+ * rest through MM_INDEX/MM_DATA would take minutes per GiB with interrupts
+ * disabled.
+ */
+void amdgpu_ttm_cpu_clear(struct amdgpu_device *adev, u64 pos, u64 size)
+{
+	u64 end = pos + size;
+	u64 visible = min(end, adev->gmc.visible_vram_size);
+	u64 len;
+	int idx;
+
+	/* After an unplug the memory can no longer be reached */
+	if (!drm_dev_enter(adev_to_drm(adev), &idx))
+		return;
+
+	if (adev->mman.aper_base_kaddr && pos < visible) {
+		for (; pos < visible; pos += len) {
+			len = min(visible - pos, (u64)SZ_2M);
+			memset_io(adev->mman.aper_base_kaddr + pos, 0, len);
+			cond_resched();
+		}
+		/* As amdgpu_device_aper_access(): flush the HDP write cache */
+		mb();
+		amdgpu_device_flush_hdp(adev, NULL);
+	}
+	drm_dev_exit(idx);
+
+	if (pos < end)
+		dev_warn_ratelimited(adev->dev,
+				     "%llu bytes of VRAM at 0x%llx not cleared\n",
+				     end - pos, pos);
+}
+
 struct amdgpu_ttm_buffer_entity *
 amdgpu_ttm_next_clear_entity(struct amdgpu_device *adev)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
index ebb071307..614014c55 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
@@ -209,6 +209,7 @@ int amdgpu_ttm_clear_buffer(struct amdgpu_ttm_buffer_entity *entity,
 			    bool consider_clear_status,
 			    u64 k_job_id);
 struct amdgpu_ttm_buffer_entity *amdgpu_ttm_next_clear_entity(struct amdgpu_device *adev);
+void amdgpu_ttm_cpu_clear(struct amdgpu_device *adev, u64 pos, u64 size);
 
 int amdgpu_ttm_alloc_gart(struct ttm_buffer_object *bo);
 void amdgpu_ttm_recover_gart(struct ttm_buffer_object *tbo);
-- 
2.52.1

