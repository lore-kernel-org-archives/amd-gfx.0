Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00033606A6AD
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7TFO7Zp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A15510E8F9;
	Fri,  1 Jan 2027 00:00:31 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 894C810E903
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:00:23 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-5607be82928so138076641cf.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761622; x=1799366422; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PDQEGgit1c1eVFfyJt0TT6fr4+9MnYZt/HqUzz1I3/Q=;
 b=r7TFO7ZpXHcnSEuy3Gw9nrnboOmf1oyQGNqDRUH9zly2TkFd6/OCy10KP0BYiE+VPg
 OlF3N6XXO5h9Id5vIbQtoU71GGy1YjtNj7ZrSy/2kgr/50aQ47Rd2XV4CniNUkmciRJ7
 7kmtFQ8XgA5xpsvlNy1IvsgUVXLkpyDLeNUqOBa3l30XtyRdtmRnWqChmId7ZPoLvzks
 rbV4La6qF5enYpeHk54aoMih2Pd44QLGDPW8Kn6sMfp4u4W45X1l5lY4IV+1MiIzfiLE
 5w6WjJwaRgj+IKN4JRwQbxekRGbgwct/iJFbyZWW2RyHnHbjX3WtW54DGFEm5I2b9+Td
 vbQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761622; x=1799366422;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PDQEGgit1c1eVFfyJt0TT6fr4+9MnYZt/HqUzz1I3/Q=;
 b=vUw2V7cfFKh1wSHLpmG3s026teFBCbNik3BaEy4tFgrp+5fpw+dn5p/lb6S/FqZVq9
 IQZlxExKricu+n0BDvslsVYbRngzWJ1Hm8Xk5xZs6em660YP2ZK55zoxqGBs0FkuLLC9
 j5wka1mgIiKVfuCqcx/nHMR+9UhyvQhDTp87jt5PVt+mVli6/OFvvsYd+xMUm/+B9EM2
 0Rrq+3USAP26fG4di+Nh6dmAK28LOxgyHh8Hq61TuIPtxzYQkCiaRuseMux5qTAu0byX
 b6iCW4JK9mfdHYQV/I06iE28lPKw0fP+n5EvAHEzgagdk+rgz4AeK1OAqmMLlujVPhnD
 T7rA==
X-Forwarded-Encrypted: i=1;
 AL+hErFx5uvkVnmsCoOlg1C/v851oZijRVbe6bn5VzQeSFoDk7mCO+/pP5Gll8NVYVe9DmmupNEOryab@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFErGD2tA7UygCyjDxc+wwK5R1ylT7x/w/5j+XmE9Vv8ZyNttoG
 cwqS/VJxuRFw+Ce3Q4KzRnBvz+RXp/3M6q5w5e6pK+utj4TA/vI4YT3d
X-Gm-Gg: AZFdTZf/JggppyX7CYTwifmHbO1bZ6NsGTCci78BIN8lhQ35/mPKUyBMlhAws8b5Ljg
 GgC49XuN5th0UxrbWI7BbXH6KBw3zvVM5lsVFrVJoK1fWIMqyxM3b+g7qjQZ3V8If0z+3bkx0sw
 GbnTe3ORcN7PLdiHEOUIOZ34EQeCyj1PppXFibqKwcY7y/sHKh3wc42fbw7yajQtqBUA6gSDwV4
 spIHGebIFdjKbzMe86w0IzZlGtqa9pm91aSJHN75ptNL84ESz+m2lUpDrgQzxCdxJKIboNNkVAX
 QErr2uIHMYwf5ekdbDcfrC8dV2OEmmi6ZDeduJINsKH9lmt7YukfctCBz8LechSdVdZY8hDF59F
 +b22KDrxiSx8vHqM+hXnf0RBG6rukJ6sjqBDmBs09pbztsqnZNQBNGfQNi7Y3tYZIBJBeeZCz0O
 sZgW6PP+5S6U8GxJ0HkhbCQkRd8wi38lPn6WDc5bo+dUIoQ7ZAq+mEoi1wKaPmG1fkx/C94uSZX
 h1htMf7tcN5CD3A7kENXjUDhgD05qCWcNU53I7DOlLNPgVGYf2QCc142ofEB3A6W1Idxz5Hx6hV
 09wpaXAvFaCD0Y1A03rwKiA0OX8ZCiCzBcKDRsWAtOVJQXyOSeDqcGhVbYTIS9T5zsM2XVOI9A8
 rQiXTnVA2vqob9qub1yF5BhmF7fdEKg+oMh6+PLIzVQM36F3/xj1DeOTsuMg71Whx5j87rQ==
X-Received: by 2002:ac8:5703:0:b0:562:5a97:5184 with SMTP id
 d75a77b69052e-5625a975961mr59629281cf.57.1798761622139; 
 Thu, 31 Dec 2026 16:00:22 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68193fsm305529521cf.24.2026.12.31.16.00.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:00:21 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v3 3/5] drm/amdgpu: keep user work off a device whose GPU
 recovery failed
Date: Thu, 31 Dec 2026 20:00:14 -0400
Message-ID: <20270101000016.2000279-4-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A failed GPU recovery is recorded in reset_res of the reset domain, but
only the debugfs recovery file reads it. User submissions are still
accepted, their jobs reach hardware that was not recovered, and every
job timeout starts another reset on it. On a Raphael iGPU whose VCN
failed a MODE2 reset, the ring reset started by the next timeout spun in
a register poll (soft lockup).

While reset_res is nonzero, that is until a recovery succeeds:

 - Command submission and user queue creation and signaling return
   -ENODEV. -ECANCELED would make userspace create a new context and
   submit again, only to fail the same way.
 - User jobs already queued are completed with -ECANCELED without
   running, once the next patch restarts the stopped schedulers.
 - Job timeouts and the user queue hang detection start no reset. A
   recovery started through debugfs still runs and clears the state if
   it succeeds, as does a successful PCI error recovery.

The -ECANCELED stays on the entity of the context, so after a
successful recovery later submissions to that context fail with it and
userspace creates a new context. User jobs are marked with a new flag
in amdgpu_cs_pass1(), because job->vm does not identify them (the UVD
and VCE physical mode clears it).

A failed recovery sends a wedged uevent after the reset locks are
released, with the rebind and bus reset methods for a dGPU. An APU gets
no method (WEDGED=unknown): a rebind did not restore the Raphael iGPU,
and the APU shares its bus with other functions of the SoC.

The health check failure path and a failed reset of the PCI error
recovery store their failure the same way. The latter sends no event, as
the PCI core reports it. Also release the reset lock on
pci_channel_io_perm_failure, where neither slot_reset() nor resume()
follows and the lock was held for ever. None of this applies to an
SR-IOV VF: its reset result is not stored.

Kernel jobs are not skipped while the device is in use, because TTM and
the VM code do not check the error of their fences. An unbind, shutdown
or suspend must not wait for them, so these paths call
amdgpu_device_complete_failed_work() (the teardown completion): it
cancels the queued kernel jobs and force-completes those on the rings,
and a suspend then counts a VRAM loss. The hardware may not be stopped
at this point and could still access memory; this risk is accepted so
that teardown does not block.

The unbind of a failed device can still print WARNINGs from
amdgpu_irq_put() and gpu_buddy_fini(), because of the state that the
failed recovery left (interrupt references not taken again, VRAM still
allocated).

A VRAM wipe that is cancelled, or force-completed by any recovery or
SDMA ring reset (also on a healthy device), no longer leaves its memory
marked as cleared. GTT pages of moves made in the failed state are
allocated zeroed.

Known limits:

 - Kernel jobs on a failed engine, and all jobs that were on the
   hardware when a health check failed, stay pending until a recovery
   succeeds or a teardown, and processes waiting for them block. In
   the RHEL 9 backport a process with such a job stays in D state at
   exit until an unbind.
 - A later successful recovery force-completes pending kernel jobs, so
   their moves, clears and page table updates are taken as done
   (existing reset behavior).
 - A buffer whose clear is cancelled by a suspend or runtime suspend can
   expose old VRAM contents. A later patch of this series clears such
   buffers with the CPU.
 - A wipe skipped because of an error left on a TTM entity can still
   leave its memory marked as cleared. A later patch of this series
   runs VRAM clears despite that error.
 - A suspend to RAM and resume does not clear reset_res. Syncobj waits
   do not report fence errors, so a job completed with -ECANCELED looks
   completed to them.
 - The teardown completion is skipped while a PCI error recovery is in
   progress: waiting for the reset lock under device_lock would
   deadlock with it. A runtime suspend of a dGPU can block before
   reaching the completion, and then blocks an unbind or shutdown too;
   a system suspend with a task in uninterruptible wait is aborted
   with -EBUSY. Both as before this patch.
 - After a failed slot reset or a permanent failure of the PCI error
   recovery, the schedulers that amdgpu_pci_error_detected() stopped
   stay stopped until a later recovery or a teardown.
 - A link failure that the PCI core has not yet flagged can still be
   reported as a failed recovery.
 - The wedged event prerequisites of drm-uapi.rst are not all met: GEM,
   VA and mmap ioctls still work.

Tested on a Ryzen 5 7600X (Raphael iGPU) with an RX 5700 XT, on
amd-staging-drm-next at commit e7b61e848adb ("drm/amdgpu: clear ring
backup pointer on init failure") and on a RHEL 9 backport
(5.14.0-741.29.1.el9_9), with injected and forced reset failures. Most
results are from an earlier version of this patch. The tests that reach
the code changed since were repeated once per kernel, with the same
results. With the series, a forced failure was followed by no further
reset, new submissions got -ENODEV and one wedged event was sent. With
this, the display lock and the scheduler restart patches, an unbind with
a kernel job pending returned; without this patch it hung on
amd-staging. Also run with injected failures: the suspend paths (8 runs
per kernel, new VRAM_CLEARED buffers read as zero), the health check
path, and the PCI error callbacks through a test-only stand-in.

A MODE2 reset also failed by itself twice on RHEL, with versions that
differed from this one only in the APU wedged method: -ENODEV, one
wedged event, no hung task, and the unbind returned. This version, one
run per kernel: the iGPU sent WEDGED=unknown; an injected health check
failure of the RX 5700 XT sent WEDGED=rebind,bus-reset.

Not tested: a real PCI error or bus failure, XGMI, partition devices,
SR-IOV and user queues (compiled only), the job_signaled change, the
early returns of the health check failure path, runtime PM on
amd-staging (the RX 5700 XT did not runtime suspend there; the path ran
on RHEL), and lockdep.

Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 388 ++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c       |  55 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h       |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c    |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h     |   3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c      |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  17 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h       |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     |   8 +
 .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c   |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c  |  99 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h  |  10 +-
 15 files changed, 587 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index ee64efdce..608dfb229 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -893,6 +893,8 @@ struct amdgpu_device {
 
 	/* s3/s4 mask */
 	bool                            in_suspend;
+	/* A teardown after a failed GPU recovery does not run kernel jobs */
+	bool                            cancel_kernel_jobs;
 	bool				in_s3;
 	bool				in_s4;
 	bool				in_s0ix;
@@ -906,6 +908,8 @@ struct amdgpu_device {
 	int asic_reset_res;
 	struct work_struct		xgmi_reset_work;
 	struct list_head		reset_list;
+	/* for the wedged event of a failed recovery */
+	struct list_head		wedged_node;
 
 	long				gfx_timeout;
 	long				sdma_timeout;
@@ -1052,6 +1056,7 @@ static inline bool amdgpu_is_multi_aid(struct amdgpu_device *adev)
 int amdgpu_device_init(struct amdgpu_device *adev,
 		       uint32_t flags);
 void amdgpu_device_fini_hw(struct amdgpu_device *adev);
+void amdgpu_device_complete_failed_work(struct amdgpu_device *adev);
 void amdgpu_device_fini_sw(struct amdgpu_device *adev);
 
 int amdgpu_gpu_wait_for_idle(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index 71e2b83fa..0bf6e328b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -311,6 +311,7 @@ static int amdgpu_cs_pass1(struct amdgpu_cs_parser *p,
 				       GFP_KERNEL, &p->jobs[i]);
 		if (ret)
 			goto free_all_kdata;
+		p->jobs[i]->user_submission = true;
 		switch (p->adev->enforce_isolation[fpriv->xcp_id]) {
 		case AMDGPU_ENFORCE_ISOLATION_DISABLE:
 		default:
@@ -1467,6 +1468,10 @@ int amdgpu_cs_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 	if (!adev->accel_working)
 		return -EBUSY;
 
+	/* The last GPU recovery of the device failed */
+	if (atomic_read(&adev->reset_domain->reset_res))
+		return -ENODEV;
+
 	PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(dev->dev, lock);
 
 	r = PM_RUNTIME_ACQUIRE_ERR(&lock);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 9d7f27093..bc5167ba3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -3947,6 +3947,7 @@ int amdgpu_device_init(struct amdgpu_device *adev,
 	mutex_init(&adev->lsdma.lock);
 
 	INIT_LIST_HEAD(&adev->reset_list);
+	INIT_LIST_HEAD(&adev->wedged_node);
 
 	INIT_LIST_HEAD(&adev->ras_list);
 
@@ -4351,6 +4352,82 @@ static void amdgpu_device_unmap_mmio(struct amdgpu_device *adev)
 	}
 }
 
+/*
+ * After a failed GPU recovery the kernel jobs that stay pending do not finish:
+ * the hardware does not signal their fences, and no reset is started for
+ * them. A teardown that waits for those fences (unbind, suspend, shutdown)
+ * would wait for ever, and the kernel jobs that the teardown itself creates,
+ * such as the clearing of freed buffers, would wait as well. Cancel the
+ * kernel jobs that are not on the ring yet, and complete the fences of the
+ * ones that are. The schedulers are stopped for the completion, which waits
+ * for a run_job that read the flag before it was set, and no recovery runs
+ * meanwhile. Nothing is copied while the flag is set, and the cancelled
+ * buffer moves and page table updates are lost: a suspend counts a VRAM
+ * loss in amdgpu_device_evict_resources(), also on an APU, so that the VMs
+ * write their page tables again; a teardown does not need them.
+ * Freed VRAM whose wipe is cancelled is not handed out as cleared.
+ */
+void amdgpu_device_complete_failed_work(struct amdgpu_device *adev)
+{
+	DECLARE_BITMAP(stopped, AMDGPU_MAX_RINGS) = { 0 };
+	int i;
+
+	if (!atomic_read(&adev->reset_domain->reset_res))
+		return;
+
+	/*
+	 * A PCI error recovery holds the reset lock from
+	 * amdgpu_pci_error_detected() until slot_reset, resume or a permanent
+	 * failure releases it, and the PCI core takes device_lock for each of
+	 * these callbacks. Unbind, shutdown and system sleep call this with
+	 * device_lock held: waiting for the reset lock would block them and the
+	 * PCI error recovery for ever. The flag does not change while
+	 * device_lock is held. Leave the jobs to the PCI error recovery. Runtime
+	 * PM and vga_switcheroo call this without device_lock; the PCI error
+	 * recovery does not need a lock that they hold, so they can wait.
+	 */
+	if (READ_ONCE(adev->pcie_reset_ctx.reset_prepared))
+		return;
+
+	down_write(&adev->reset_domain->sem);
+
+	/* A recovery that succeeded meanwhile has cleared it */
+	if (!atomic_read(&adev->reset_domain->reset_res)) {
+		up_write(&adev->reset_domain->sem);
+		return;
+	}
+
+	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+		struct amdgpu_ring *ring = adev->rings[i];
+
+		/* sched_rq is only set by a drm_sched_init() that succeeded */
+		if (!ring || ring->no_scheduler || !ring->sched.sched_rq)
+			continue;
+
+		drm_sched_wqueue_stop(&ring->sched);
+		__set_bit(i, stopped);
+	}
+
+	/*
+	 * Sets the flag; freed VRAM whose wipe is cancelled is not cleared.
+	 * The schedulers are stopped first, so that a run_job that reads the
+	 * flag as set runs after the count is raised.
+	 */
+	amdgpu_vram_mgr_cancel_wipes(adev);
+
+	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+		struct amdgpu_ring *ring = adev->rings[i];
+
+		if (ring && ring->fence_drv.initialized)
+			amdgpu_fence_driver_force_completion(ring, NULL);
+	}
+
+	for_each_set_bit(i, stopped, AMDGPU_MAX_RINGS)
+		drm_sched_wqueue_start(&adev->rings[i]->sched);
+
+	up_write(&adev->reset_domain->sem);
+}
+
 /**
  * amdgpu_device_fini_hw - tear down the driver
  *
@@ -4364,6 +4441,8 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
 	dev_info(adev->dev, "finishing device.\n");
 	flush_delayed_work(&adev->delayed_init_work);
 
+	amdgpu_device_complete_failed_work(adev);
+
 	if (adev->mman.initialized)
 		drain_workqueue(adev->mman.bdev.wq);
 
@@ -4500,6 +4579,16 @@ static int amdgpu_device_evict_resources(struct amdgpu_device *adev)
 {
 	int ret;
 
+	/*
+	 * After a failed GPU recovery the kernel jobs are cancelled (see
+	 * amdgpu_device_complete_failed_work()): the eviction copies nothing,
+	 * and the queued buffer moves and page table updates did not run.
+	 * Count a VRAM loss, also on an APU that keeps its VRAM, so that the
+	 * VMs write their page tables again once a recovery succeeds.
+	 */
+	if (READ_ONCE(adev->cancel_kernel_jobs))
+		amdgpu_inc_vram_lost(adev);
+
 	/* No need to evict vram on APUs unless going to S4 */
 	if (!adev->in_s4 && (adev->flags & AMD_IS_APU))
 		return 0;
@@ -4569,10 +4658,13 @@ int amdgpu_device_prepare(struct drm_device *dev)
 	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	/* The eviction waits for the kernel jobs of a failed device */
+	amdgpu_device_complete_failed_work(adev);
+
 	/* Evict the majority of BOs before starting suspend sequence */
 	r = amdgpu_device_evict_resources(adev);
 	if (r)
-		return r;
+		goto fail;
 
 	flush_delayed_work(&adev->gfx.gfx_off_delay_work);
 
@@ -4583,10 +4675,15 @@ int amdgpu_device_prepare(struct drm_device *dev)
 			continue;
 		r = adev->ip_blocks[i].version->funcs->prepare_suspend(&adev->ip_blocks[i]);
 		if (r)
-			return r;
+			goto fail;
 	}
 
 	return 0;
+
+fail:
+	/* The device keeps running, the kernel jobs must run again */
+	WRITE_ONCE(adev->cancel_kernel_jobs, false);
+	return r;
 }
 
 /**
@@ -4602,6 +4699,8 @@ void amdgpu_device_complete(struct drm_device *dev)
 	struct amdgpu_device *adev = drm_to_adev(dev);
 	int i;
 
+	WRITE_ONCE(adev->cancel_kernel_jobs, false);
+
 	for (i = 0; i < adev->num_ip_blocks; i++) {
 		if (!adev->ip_blocks[i].status.valid)
 			continue;
@@ -4644,17 +4743,7 @@ static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
 	}
 }
 
-/**
- * amdgpu_device_suspend - initiate device suspend
- *
- * @dev: drm dev pointer
- * @notify_clients: notify in-kernel DRM clients
- *
- * Puts the hw in the suspend state (all asics).
- * Returns 0 for success or an error on failure.
- * Called at driver suspend.
- */
-int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
+static int amdgpu_device_suspend_hw(struct drm_device *dev, bool notify_clients)
 {
 	struct amdgpu_device *adev = drm_to_adev(dev);
 	int r, rec;
@@ -4773,6 +4862,34 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
 	return r;
 }
 
+/**
+ * amdgpu_device_suspend - initiate device suspend
+ *
+ * @dev: drm dev pointer
+ * @notify_clients: notify in-kernel DRM clients
+ *
+ * Puts the hw in the suspend state (all asics).
+ * Returns 0 for success or an error on failure.
+ * Called at driver suspend.
+ */
+int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
+{
+	struct amdgpu_device *adev = drm_to_adev(dev);
+	int r;
+
+	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
+		return 0;
+
+	amdgpu_device_complete_failed_work(adev);
+
+	r = amdgpu_device_suspend_hw(dev, notify_clients);
+	if (r)
+		/* The device keeps running, the kernel jobs must run again */
+		WRITE_ONCE(adev->cancel_kernel_jobs, false);
+
+	return r;
+}
+
 static inline int amdgpu_virt_resume(struct amdgpu_device *adev)
 {
 	int r;
@@ -4829,6 +4946,9 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 	if (dev->switch_power_state == DRM_SWITCH_POWER_OFF)
 		return 0;
 
+	/* The kernel jobs of the resume and after it must run, see suspend */
+	WRITE_ONCE(adev->cancel_kernel_jobs, false);
+
 	if (adev->in_s0ix)
 		amdgpu_dpm_gfx_state_change(adev, sGpuChangeState_D0Entry);
 
@@ -5190,6 +5310,9 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 	if (job)
 		fence = &job->hw_fence->base;
 
+	/* Wipes of freed VRAM that are force-completed below do not run */
+	amdgpu_vram_mgr_reset_cleared(adev);
+
 	/* block all schedulers and reset given job's ring */
 	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 		struct amdgpu_ring *ring = adev->rings[i];
@@ -5788,8 +5911,35 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 			      bool   job_signaled)
 {
 	struct amdgpu_device *tmp_adev = NULL;
+	bool reset_failed = false;
 	int i, r = 0;
 
+	list_for_each_entry(tmp_adev, device_list, reset_list)
+		if (tmp_adev->asic_reset_res)
+			reset_failed = true;
+
+	/*
+	 * amdgpu_job_run() and amdgpu_cs_ioctl() reject user submissions while
+	 * reset_res is set. Store the result of this reset before the
+	 * schedulers restart: a successful reset clears the error of an earlier
+	 * failed one, a failed reset keeps user jobs off the device. Without a
+	 * hardware reset (job_signaled), keep the stored result.
+	 */
+	if (!job_signaled) {
+		list_for_each_entry(tmp_adev, device_list, reset_list)
+			if (!amdgpu_sriov_vf(tmp_adev))
+				atomic_set(&tmp_adev->reset_domain->reset_res,
+					   reset_failed ? -ENODEV : 0);
+		/*
+		 * Order the store before the write of pause_submit in
+		 * drm_sched_wqueue_start(). A run_job work item queued by
+		 * drm_sched_wakeup() on another CPU, which reads pause_submit
+		 * and then calls queue_work(), then sees it too; the barrier of
+		 * our own queue_work() does not cover that work item.
+		 */
+		smp_wmb();
+	}
+
 	/* Post ASIC reset for all devs .*/
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
 
@@ -5889,6 +6039,128 @@ static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 }
 
 
+/*
+ * User work is rejected until a recovery succeeds: tell userspace how to
+ * recover each device of the reset domain. A dGPU needs a rebind or a bus
+ * reset. An APU gets no method, which is sent as WEDGED=unknown: its probe
+ * does not reset the ASIC in general, so a rebind can find the hardware as
+ * the failed reset left it, and its bus is shared with other functions of the
+ * SoC (audio, PSP/CCP, USB).
+ *
+ * The event allocates memory, and reclaim can wait for fences that only a PCI
+ * error recovery or amdgpu_device_complete_failed_work() signals, which both
+ * take the reset lock. amdgpu_device_wedged_collect() takes a reference to
+ * each device of the list and adds it to @wedged while the locks protect the
+ * list, and amdgpu_device_wedged_event() sends the events after they are
+ * released. The GPU recoveries of a reset domain run one at a time on its
+ * ordered workqueue, so a device is on at most one such list, and the next
+ * GPU recovery starts only after this one has returned.
+ */
+static void amdgpu_device_wedged_collect(struct list_head *device_list,
+					 struct list_head *wedged)
+{
+	struct amdgpu_device *tmp_adev;
+	int idx;
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		if (WARN_ON_ONCE(!list_empty(&tmp_adev->wedged_node)))
+			continue;
+		/*
+		 * A hive member is removed from the hive only in its release,
+		 * after its last reference is gone. While drm_dev_enter()
+		 * holds off the unplug, the unbind still holds a reference.
+		 */
+		if (!drm_dev_enter(adev_to_drm(tmp_adev), &idx))
+			continue;
+		drm_dev_get(adev_to_drm(tmp_adev));
+		drm_dev_exit(idx);
+		list_add_tail(&tmp_adev->wedged_node, wedged);
+	}
+}
+
+static void amdgpu_device_wedged_event(struct amdgpu_device *adev,
+				       struct list_head *wedged)
+{
+	/* A PCI error recovery that succeeded meanwhile has cleared it */
+	bool failed = atomic_read(&adev->reset_domain->reset_res);
+	struct amdgpu_device *tmp_adev, *next;
+	int idx;
+
+	list_for_each_entry_safe(tmp_adev, next, wedged, wedged_node) {
+		struct drm_device *ddev = adev_to_drm(tmp_adev);
+
+		list_del_init(&tmp_adev->wedged_node);
+		/*
+		 * No event for a device that was unplugged meanwhile.
+		 * drm_unplug_srcu is shared by all DRM devices: if the
+		 * allocation of the event waits in reclaim for a fence of the
+		 * failed device, drm_dev_unplug() of any DRM device waits until
+		 * a teardown or a PCI error recovery of the failed device
+		 * signals that fence.
+		 */
+		if (failed && drm_dev_enter(ddev, &idx)) {
+			unsigned long method = 0;
+
+			if (!(tmp_adev->flags & AMD_IS_APU))
+				method = DRM_WEDGE_RECOVERY_REBIND |
+					 DRM_WEDGE_RECOVERY_BUS_RESET;
+			drm_dev_wedged_event(ddev, method, NULL);
+			drm_dev_exit(idx);
+		}
+		drm_dev_put(ddev);
+	}
+}
+
+/*
+ * The bus check failed: nothing was stopped or reset. Record the failure under
+ * the reset lock, as the other writers of reset_res do, and collect the devices
+ * for the wedged event, which the caller sends. If the lock is held, a
+ * GPU recovery or a PCI error recovery runs and stores its own result, or a
+ * reader holds it for a short time and a later attempt checks again: do not
+ * wait for it. The bus check also fails while a PCI error recovery has the
+ * link down; that recovery reports its own result, so store nothing and send
+ * no event while the PCI core handles an error of a device, or while
+ * amdgpu_pci_error_detected() has prepared it. Check the bus again with the
+ * lock held, so that a PCI error recovery that has just brought the device
+ * back is not overwritten with a failure.
+ *
+ * No scheduler is stopped and no fence is completed here: the jobs on the
+ * hardware, user and kernel jobs, stay pending, and a job whose timeout
+ * started this recovery is timed out again (see amdgpu_job_timedout()).
+ * The device is not reset, because it does not respond on the bus, and
+ * whether it still accesses memory cannot be checked. Completing the
+ * fences would let the memory of these jobs be freed and used again, and
+ * a sequence number of an earlier job that the device writes later would
+ * signal the fences emitted after the completion before their jobs run
+ * (see amdgpu_fence_process()). A recovery that succeeds completes them,
+ * and so does amdgpu_device_complete_failed_work() at an unbind, a
+ * shutdown or a suspend: it does not stop the device either; the risk is
+ * accepted because a teardown must not block.
+ */
+static void amdgpu_device_health_check_failed(struct amdgpu_device *adev,
+					      struct list_head *device_list,
+					      int r, struct list_head *wedged)
+{
+	struct amdgpu_device *tmp_adev;
+
+	if (!down_write_trylock(&adev->reset_domain->sem))
+		return;
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		if (pci_channel_offline(tmp_adev->pdev) ||
+		    READ_ONCE(tmp_adev->pcie_reset_ctx.reset_prepared))
+			goto unlock;
+	}
+
+	if (!amdgpu_device_health_check(device_list))
+		goto unlock;
+
+	atomic_set(&adev->reset_domain->reset_res, r);
+	amdgpu_device_wedged_collect(device_list, wedged);
+unlock:
+	up_write(&adev->reset_domain->sem);
+}
+
 /**
  * amdgpu_device_gpu_recover - reset the asic and recover scheduler
  *
@@ -5905,6 +6177,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 			      struct amdgpu_job *job,
 			      struct amdgpu_reset_context *reset_context)
 {
+	LIST_HEAD(wedged);
 	struct list_head device_list;
 	bool job_signaled = false;
 	struct amdgpu_hive_info *hive = NULL;
@@ -5960,8 +6233,11 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 
 	if (!amdgpu_sriov_vf(adev)) {
 		r = amdgpu_device_health_check(&device_list);
-		if (r)
+		if (r) {
+			amdgpu_device_health_check_failed(adev, &device_list, r,
+							  &wedged);
 			goto end_reset;
+		}
 	}
 
 	/* Cannot be called after locking reset domain */
@@ -6000,11 +6276,30 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 post_resume:
 	amdgpu_device_gpu_resume(adev, &device_list, need_emergency_restart);
 	r = amdgpu_device_sched_resume(&device_list, reset_context, job_signaled);
+	/*
+	 * No hardware reset ran for a guilty job that has signaled. An
+	 * error that amdgpu_device_sched_resume() reported comes from
+	 * an earlier operation: it is not stored, and no wedged event
+	 * is sent for it.
+	 */
+	if (job_signaled)
+		r = 0;
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	/*
+	 * Store the result before another recovery can run. The emergency path
+	 * and a guilty job that has signaled did not reset the hardware: keep
+	 * the result of the last reset.
+	 */
+	if (!amdgpu_sriov_vf(adev) &&
+	    (r || !(job_signaled || need_emergency_restart)))
+		atomic_set(&adev->reset_domain->reset_res, r);
 	if (r)
 		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
+	/* The device list is protected by the reset lock, released below */
+	if (r && !amdgpu_sriov_vf(adev))
+		amdgpu_device_wedged_collect(&device_list, &wedged);
 	amdgpu_device_display_reset_failed(&device_list);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
@@ -6014,12 +6309,13 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 		amdgpu_put_xgmi_hive(hive);
 	}
 
+	amdgpu_device_wedged_event(adev, &wedged);
+
 	if (r)
 		dev_info(adev->dev, "GPU reset end with ret = %d\n", r);
 
-	atomic_set(&adev->reset_domain->reset_res, r);
-
-	if (!r) {
+	/* A recovery that did not reset the hardware keeps an earlier failure */
+	if (!r && !atomic_read(&adev->reset_domain->reset_res)) {
 		struct amdgpu_task_info *ti = NULL;
 
 		/*
@@ -6366,6 +6662,31 @@ int amdgpu_device_baco_exit(struct amdgpu_device *adev)
 	return 0;
 }
 
+/*
+ * A PCI error recovery that amdgpu_pci_error_detected() prepared has failed:
+ * store the failure in reset_res, so that user work is rejected and a
+ * teardown completes the jobs, report and clear the errors, as a failed GPU
+ * recovery does, and release the display lock and the reset lock. Called with
+ * the hive lock held for a hive.
+ */
+static void amdgpu_pci_recovery_failed(struct amdgpu_device *adev,
+				       struct list_head *device_list,
+				       struct amdgpu_hive_info *hive, int r)
+{
+	struct amdgpu_device *tmp_adev;
+
+	if (!amdgpu_sriov_vf(adev))
+		atomic_set(&adev->reset_domain->reset_res, r);
+	amdgpu_device_clear_asic_reset_res(device_list, NULL);
+	if (hive) {
+		list_for_each_entry(tmp_adev, device_list, reset_list)
+			amdgpu_device_unset_mp1_state(tmp_adev);
+	}
+	amdgpu_device_display_reset_failed(device_list);
+	amdgpu_device_recovery_put_reset_lock(adev, device_list);
+	adev->pcie_reset_ctx.reset_prepared = false;
+}
+
 /**
  * amdgpu_pci_error_detected - Called when a PCI error is detected.
  * @pdev: PCI device struct
@@ -6382,6 +6703,7 @@ pci_ers_result_t amdgpu_pci_error_detected(struct pci_dev *pdev, pci_channel_sta
 	struct amdgpu_hive_info *hive __free(xgmi_put_hive) =
 		amdgpu_get_xgmi_hive(adev);
 	struct amdgpu_reset_context reset_context;
+	struct amdgpu_device *tmp_adev;
 	struct list_head device_list;
 
 	dev_info(adev->dev, "PCI error: detected callback!!\n");
@@ -6429,6 +6751,28 @@ pci_ers_result_t amdgpu_pci_error_detected(struct pci_dev *pdev, pci_channel_sta
 	case pci_channel_io_perm_failure:
 		/* Permanent error, prepare for device removal */
 		dev_info(adev->dev, "pci_channel_io_perm_failure: state(%d)!!\n", state);
+		/*
+		 * The PCI core can end recovery after error_detected(frozen)
+		 * without calling slot_reset() or resume(), for example when
+		 * the reset of the link fails. Release what error_detected()
+		 * took, or the reset lock stays held for ever.
+		 */
+		if (adev->pcie_reset_ctx.reset_prepared) {
+			INIT_LIST_HEAD(&device_list);
+			if (hive) {
+				mutex_lock(&hive->hive_lock);
+				list_for_each_entry(tmp_adev, &hive->device_list,
+						    gmc.xgmi.head)
+					list_add_tail(&tmp_adev->reset_list,
+						      &device_list);
+			} else {
+				list_add_tail(&adev->reset_list, &device_list);
+			}
+			amdgpu_pci_recovery_failed(adev, &device_list, hive,
+						   -ENODEV);
+			if (hive)
+				mutex_unlock(&hive->hive_lock);
+		}
 		return PCI_ERS_RESULT_DISCONNECT;
 	}
 
@@ -6572,15 +6916,7 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 		dev_info(adev->dev, "PCIe error recovery succeeded\n");
 	} else {
 		dev_err(adev->dev, "PCIe error recovery failed, err:%d\n", r);
-		/* Report and clear the errors, as a failed GPU recovery does */
-		amdgpu_device_clear_asic_reset_res(&device_list, NULL);
-		if (hive) {
-			list_for_each_entry(tmp_adev, &device_list, reset_list)
-				amdgpu_device_unset_mp1_state(tmp_adev);
-		}
-		amdgpu_device_display_reset_failed(&device_list);
-		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
-		adev->pcie_reset_ctx.reset_prepared = false;
+		amdgpu_pci_recovery_failed(adev, &device_list, hive, r);
 	}
 
 	if (hive) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb..c7dd17960 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2580,6 +2580,12 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	struct amdgpu_device *adev = drm_to_adev(dev);
 
 	amdgpu_ras_eeprom_check_and_recover(adev);
+
+	/*
+	 * drm_dev_unplug(), also of the partitions, waits for page faults
+	 * that can wait for the kernel jobs of a failed device.
+	 */
+	amdgpu_device_complete_failed_work(adev);
 	amdgpu_xcp_dev_unplug(adev);
 	amdgpu_gmc_prepare_nps_mode_change(adev);
 	drm_dev_unplug(dev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c93..3c2c09e86 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -102,6 +102,24 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 		return DRM_GPU_SCHED_STAT_ENODEV;
 	}
 
+	/*
+	 * The last GPU recovery of this reset domain failed. Do not try another
+	 * reset from a job timeout: it would run against the failed device, and
+	 * the reset would force-complete the job, whose fence TTM and the VM
+	 * code then treat as done. Leave the job pending, as with
+	 * amdgpu.gpu_recovery=0. This includes a user job that was on the
+	 * hardware when the bus check of a recovery failed: the device was not
+	 * stopped, so the memory of the job must not be freed yet. A teardown
+	 * still completes it (amdgpu_device_complete_failed_work()), because it
+	 * must not block. A recovery started through debugfs still runs.
+	 */
+	if (atomic_read(&adev->reset_domain->reset_res)) {
+		dev_err_ratelimited(adev->dev,
+				    "ring %s timeout after a failed GPU recovery, not resetting\n",
+				    s_job->sched->name);
+		goto exit;
+	}
+
 	/*
 	 * Do the coredump immediately after a job timeout to get a very
 	 * close dump/snapshot/representation of GPU's current error status
@@ -395,6 +413,16 @@ amdgpu_job_prepare_job(struct drm_sched_job *sched_job,
 	if (r)
 		goto error;
 
+	/*
+	 * The last GPU recovery failed: complete user jobs with an error
+	 * without taking a VMID or switching the gang, which could wait for a
+	 * kernel job that does not finish.
+	 */
+	if (job->user_submission && atomic_read(&ring->adev->reset_domain->reset_res)) {
+		r = -ECANCELED;
+		goto error;
+	}
+
 	if (job->gang_submit) {
 		fence = amdgpu_device_switch_gang(ring->adev, job->gang_submit);
 		if (fence)
@@ -428,18 +456,41 @@ static struct dma_fence *amdgpu_job_run(struct drm_sched_job *sched_job)
 	struct dma_fence *fence = NULL, *finished;
 	struct amdgpu_job *job;
 	int r = 0;
+	bool cancel;
 
 	job = to_amdgpu_job(sched_job);
 	finished = &job->base.s_fence->finished;
 
 	trace_amdgpu_sched_run_job(job);
 
+	/*
+	 * A kernel job that a suspend or unbind cancels gets no error, see
+	 * below, also when a VRAM loss was counted after it was created.
+	 */
+	cancel = !job->user_submission && READ_ONCE(adev->cancel_kernel_jobs);
+
 	/* Skip job if VRAM is lost and never resubmit gangs */
-	if (job->generation != amdgpu_vm_generation(adev, job->vm) ||
+	if ((!cancel && job->generation != amdgpu_vm_generation(adev, job->vm)) ||
 	    (job->job_run_counter && job->gang_submit))
 		dma_fence_set_error(finished, -ECANCELED);
 
-	if (finished->error < 0) {
+	/*
+	 * The last GPU recovery of this reset domain failed: do not run user
+	 * command submissions on the device. Kernel jobs (buffer moves, clears,
+	 * page table updates) still run, because TTM and the VM code do not
+	 * check the error of their fences.
+	 */
+	if (job->user_submission && atomic_read(&adev->reset_domain->reset_res))
+		dma_fence_set_error(finished, -ECANCELED);
+
+	/*
+	 * A suspend or unbind after a failed GPU recovery waits for the kernel
+	 * jobs, and the hardware does not finish them. Do not run any more, see
+	 * amdgpu_device_complete_failed_work(). Set no error: it would stay on
+	 * the entity (drm_sched_entity_error() in amdgpu_job_prepare_job()) and
+	 * fail every later job on it, also after a recovery succeeds.
+	 */
+	if (finished->error < 0 || READ_ONCE(adev->cancel_kernel_jobs)) {
 		dev_dbg(adev->dev, "Skip scheduling IBs in ring(%s)",
 			ring->name);
 	} else {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
index 18e788f0e..6684331ac 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
@@ -99,6 +99,8 @@ struct amdgpu_job {
 	/* enforce isolation */
 	bool			enforce_isolation;
 	bool			run_cleaner_shader;
+	/* created by amdgpu_cs_ioctl() */
+	bool			user_submission;
 
 	uint32_t		num_ibs;
 	struct amdgpu_ib	ibs[];
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
index 16267d1b8..3d45edbfc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
@@ -1380,6 +1380,8 @@ void amdgpu_bo_release_notify(struct ttm_buffer_object *bo)
 	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->bdev);
 	struct dma_fence *fence = NULL;
 	struct amdgpu_bo *abo;
+	bool mark_cleared;
+	u32 reset_seq;
 	int r;
 
 	if (!amdgpu_bo_is_amdgpu_bo(bo))
@@ -1412,13 +1414,15 @@ void amdgpu_bo_release_notify(struct ttm_buffer_object *bo)
 	if (r)
 		goto out;
 
+	mark_cleared = amdgpu_vram_mgr_wipe_begin(adev, &reset_seq);
 	r = amdgpu_ttm_clear_buffer(amdgpu_ttm_next_clear_entity(adev),
 				    abo, &bo->base._resv, &fence,
 				    false, AMDGPU_KERNEL_JOB_ID_CLEAR_ON_RELEASE);
 	if (WARN_ON(r))
 		goto out;
 
-	amdgpu_vram_mgr_set_cleared(bo->resource);
+	if (mark_cleared)
+		amdgpu_vram_mgr_set_cleared(bo->resource, reset_seq);
 	dma_resv_add_fence(&bo->base._resv, fence, DMA_RESV_USAGE_KERNEL);
 	dma_fence_put(fence);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
index c9f23a8e8..6b5e81559 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
@@ -139,7 +139,8 @@ struct amdgpu_reset_domain {
 	enum amdgpu_reset_domain_type type;
 	struct rw_semaphore sem;
 	atomic_t in_gpu_reset;
-	atomic_t reset_res;
+	/* Read for each submission: keep it off the cacheline of @sem */
+	atomic_t reset_res ____cacheline_aligned_in_smp;
 };
 
 int amdgpu_reset_init(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index e5ecf0c0d..46cab6960 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -920,6 +920,14 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
 	if (r)
 		return r;
 
+	/*
+	 * The jobs of the guilty context, or all jobs of the ring when nothing
+	 * is re-emitted, complete without running. Only SDMA rings carry the
+	 * wipes of freed VRAM.
+	 */
+	if (guilty_fence && ring->funcs->type == AMDGPU_RING_TYPE_SDMA)
+		amdgpu_vram_mgr_reset_cleared(ring->adev);
+
 	/* set an error on all fences from the context and reemit */
 	amdgpu_ring_set_fence_errors_and_reemit(ring, guilty_fence);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 642150d60..59d53328e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -436,12 +436,18 @@ static int amdgpu_move_blit(struct ttm_buffer_object *bo,
 	if (old_mem->mem_type == TTM_PL_VRAM &&
 	    (abo->flags & AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE)) {
 		struct dma_fence *wipe_fence = NULL;
+		bool mark_cleared;
+		u32 reset_seq;
+
+		mark_cleared = amdgpu_vram_mgr_wipe_begin(adev, &reset_seq);
 		r = amdgpu_ttm_clear_buffer(entity, abo, NULL, &wipe_fence,
 					    false, AMDGPU_KERNEL_JOB_ID_MOVE_BLIT);
 		if (r) {
 			goto error;
 		} else if (wipe_fence) {
-			amdgpu_vram_mgr_set_cleared(bo->resource);
+			if (mark_cleared)
+				amdgpu_vram_mgr_set_cleared(bo->resource,
+							    reset_seq);
 			dma_fence_put(fence);
 			fence = wipe_fence;
 		}
@@ -1222,6 +1228,15 @@ static struct ttm_tt *amdgpu_ttm_tt_create(struct ttm_buffer_object *bo,
 	else
 		caching = ttm_cached;
 
+	/*
+	 * A move made while the device is in the failed state can be
+	 * cancelled by amdgpu_device_complete_failed_work() and then
+	 * copies nothing: allocate its pages zeroed.
+	 */
+	if (READ_ONCE(adev->cancel_kernel_jobs) ||
+	    atomic_read(&adev->reset_domain->reset_res))
+		page_flags |= TTM_TT_FLAG_ZERO_ALLOC;
+
 	/* allocate space for the uninitialized page entries */
 	if (ttm_sg_tt_init(&gtt->ttm, bo, page_flags, caching)) {
 		kfree(gtt);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
index 19b2389a6..ebb071307 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
@@ -175,6 +175,9 @@ int amdgpu_vram_mgr_reserve_range(struct amdgpu_vram_mgr *mgr,
 int amdgpu_vram_mgr_query_page_status(struct amdgpu_vram_mgr *mgr,
 				      uint64_t start);
 void amdgpu_vram_mgr_clear_reset_blocks(struct amdgpu_device *adev);
+void amdgpu_vram_mgr_reset_cleared(struct amdgpu_device *adev);
+void amdgpu_vram_mgr_cancel_wipes(struct amdgpu_device *adev);
+bool amdgpu_vram_mgr_wipe_begin(struct amdgpu_device *adev, u32 *reset_seq);
 
 bool amdgpu_res_cpu_visible(struct amdgpu_device *adev,
 			    struct ttm_resource *res);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c..cdc1600b6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -140,6 +140,10 @@ static void amdgpu_userq_hang_detect_work(struct work_struct *work)
 	if (!amdgpu_gpu_recovery)
 		return;
 
+	/* The last GPU recovery failed: do not start another one from here */
+	if (atomic_read(&adev->reset_domain->reset_res))
+		return;
+
 	if (queue->vm && queue->vm->pasid) {
 		ti = amdgpu_vm_get_task_info_pasid(adev, queue->vm->pasid);
 		if (ti) {
@@ -678,6 +682,10 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	u32 qid;
 	int r;
 
+	/* The last GPU recovery of the device failed */
+	if (atomic_read(&adev->reset_domain->reset_res))
+		return -ENODEV;
+
 	priority =
 		(args->in.flags & AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_MASK)
 		>> AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_SHIFT;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index dd976a50e..3bfc5fc6b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -487,6 +487,10 @@ int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
 	if (!amdgpu_userq_enabled(dev))
 		return -ENOTSUPP;
 
+	/* The last GPU recovery of the device failed */
+	if (atomic_read(&adev->reset_domain->reset_res))
+		return -ENODEV;
+
 	if (args->num_bo_write_handles > AMDGPU_USERQ_MAX_HANDLES ||
 	    args->num_bo_read_handles > AMDGPU_USERQ_MAX_HANDLES)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
index 249f07f30..c0709ad94 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.c
@@ -431,6 +431,23 @@ int amdgpu_vram_mgr_query_address_block_info(struct amdgpu_vram_mgr *mgr,
 	return ret;
 }
 
+/*
+ * Reset the cleared state of the free blocks if kernel jobs were completed
+ * without running since the last reset, see amdgpu_vram_mgr_reset_cleared().
+ * Only the allocation reads the cleared state of free blocks.
+ */
+static void amdgpu_vram_mgr_apply_reset_cleared(struct amdgpu_vram_mgr *mgr)
+{
+	u32 seq = atomic_read(&mgr->reset_seq);
+
+	lockdep_assert_held(&mgr->lock);
+
+	if (seq != mgr->reset_seq_applied) {
+		gpu_buddy_reset_clear(&mgr->mm, false);
+		mgr->reset_seq_applied = seq;
+	}
+}
+
 /**
  * amdgpu_vram_mgr_new - allocate new ranges
  *
@@ -523,6 +540,7 @@ static int amdgpu_vram_mgr_new(struct ttm_resource_manager *man,
 	}
 
 	mutex_lock(&mgr->lock);
+	amdgpu_vram_mgr_apply_reset_cleared(mgr);
 	while (remaining_size) {
 		if (tbo->page_alignment)
 			min_block_size = (u64)tbo->page_alignment << PAGE_SHIFT;
@@ -646,6 +664,21 @@ static void amdgpu_vram_mgr_del(struct ttm_resource_manager *man,
 
 	mutex_lock(&mgr->lock);
 
+	/*
+	 * Kernel jobs were cancelled, or completed without running, after the
+	 * wipe was queued: the wipe may not have run, see
+	 * amdgpu_vram_mgr_reset_cleared(). The count is raised before the
+	 * fence of such a wipe signals. TTM frees the memory after it has seen
+	 * that fence signaled, which can be a plain test of the fence flag:
+	 * order that test before the read of the count. Pairs with the full
+	 * barrier of atomic_inc_return() there. A pipelined eviction frees the
+	 * memory before its wipe has run, and this check does not cover it.
+	 */
+	smp_rmb();
+	if ((vres->flags & GPU_BUDDY_CLEARED) &&
+	    vres->reset_seq != (u32)atomic_read(&mgr->reset_seq))
+		vres->flags &= ~GPU_BUDDY_CLEARED;
+
 	list_del(&vres->vres_node);
 	memset(&vres->task, 0, sizeof(vres->task));
 
@@ -802,6 +835,72 @@ void amdgpu_vram_mgr_clear_reset_blocks(struct amdgpu_device *adev)
 	mutex_unlock(&mgr->lock);
 }
 
+/**
+ * amdgpu_vram_mgr_reset_cleared - drop the cleared state of wiped VRAM
+ *
+ * @adev: amdgpu device pointer
+ *
+ * A wipe of freed VRAM marks the memory as cleared when it is queued. Call
+ * this before kernel jobs that may include such wipes are completed without
+ * running: by a cancellation, a GPU recovery or an SDMA ring reset. Count the
+ * event, so that the next allocation resets the cleared state of the free
+ * blocks, and the blocks freed later whose wipe was queued before are not
+ * marked as cleared either (see amdgpu_vram_mgr_del()).
+ *
+ * The callers signal fences, and an allocation under the lock of the manager
+ * can wait for such fences in reclaim, so this takes no lock. The increment is
+ * fully ordered: after the stores that amdgpu_vram_mgr_wipe_begin() reads, and
+ * before the fences of the jobs signal.
+ */
+void amdgpu_vram_mgr_reset_cleared(struct amdgpu_device *adev)
+{
+	atomic_inc_return(&adev->mman.vram_mgr.reset_seq);
+}
+
+/**
+ * amdgpu_vram_mgr_cancel_wipes - start the cancellation of kernel jobs
+ *
+ * @adev: amdgpu device pointer
+ *
+ * Sets adev->cancel_kernel_jobs for amdgpu_device_complete_failed_work(), and
+ * drops the cleared state of VRAM with amdgpu_vram_mgr_reset_cleared(),
+ * because a cancelled wipe does not clear the memory. The flag is set first,
+ * so that amdgpu_vram_mgr_wipe_begin() sees it when it reads the new count.
+ * The caller must stop the schedulers of the device before this call, so that
+ * a run_job that reads the flag as set runs after the count is raised.
+ */
+void amdgpu_vram_mgr_cancel_wipes(struct amdgpu_device *adev)
+{
+	WRITE_ONCE(adev->cancel_kernel_jobs, true);
+	amdgpu_vram_mgr_reset_cleared(adev);
+}
+
+/**
+ * amdgpu_vram_mgr_wipe_begin - check whether wiped VRAM may be marked as cleared
+ *
+ * @adev: amdgpu device pointer
+ * @reset_seq: returns the value to pass to amdgpu_vram_mgr_set_cleared()
+ *
+ * Call before the wipe is queued. A wipe queued while kernel jobs are
+ * cancelled does not run. A wipe queued while the last GPU recovery of the
+ * device failed can be cancelled, or completed without running by a later
+ * recovery. A wipe queued during a recovery can be skipped because of the
+ * VRAM loss that the recovery counts. The flag and the reset domain's
+ * in-reset state are set before the count is raised: a wipe that reads the
+ * new count sees them, and a wipe that reads the old count is dropped by
+ * amdgpu_vram_mgr_del().
+ *
+ * Returns: true if the memory may be marked as cleared.
+ */
+bool amdgpu_vram_mgr_wipe_begin(struct amdgpu_device *adev, u32 *reset_seq)
+{
+	*reset_seq = atomic_read_acquire(&adev->mman.vram_mgr.reset_seq);
+
+	return !READ_ONCE(adev->cancel_kernel_jobs) &&
+	       !atomic_read(&adev->reset_domain->reset_res) &&
+	       !amdgpu_in_reset(adev);
+}
+
 /**
  * amdgpu_vram_mgr_intersects - test each drm buddy block for intersection
  *
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
index e581cbf52..586e14e19 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vram_mgr.h
@@ -39,6 +39,10 @@ struct amdgpu_vram_mgr {
 	u64 default_page_size;
 	struct list_head allocated_vres_list;
 	struct dmem_cgroup_region *cg_region;
+	/* kernel jobs completed without running, see amdgpu_vram_mgr_reset_cleared() */
+	atomic_t reset_seq;
+	/* @reset_seq at the last reset of the cleared state; protected by @lock */
+	u32 reset_seq_applied;
 };
 
 struct amdgpu_vres_task {
@@ -58,6 +62,8 @@ struct amdgpu_vram_mgr_resource {
 	unsigned long flags;
 	struct list_head vres_node;
 	struct amdgpu_vres_task task;
+	/* amdgpu_vram_mgr.reset_seq when GPU_BUDDY_CLEARED was set */
+	u32 reset_seq;
 };
 
 static inline u64 amdgpu_vram_mgr_block_start(struct gpu_buddy_block *block)
@@ -81,12 +87,14 @@ to_amdgpu_vram_mgr_resource(struct ttm_resource *res)
 	return container_of(res, struct amdgpu_vram_mgr_resource, base);
 }
 
-static inline void amdgpu_vram_mgr_set_cleared(struct ttm_resource *res)
+static inline void amdgpu_vram_mgr_set_cleared(struct ttm_resource *res,
+					       u32 reset_seq)
 {
 	struct amdgpu_vram_mgr_resource *ares = to_amdgpu_vram_mgr_resource(res);
 
 	WARN_ON(ares->flags & GPU_BUDDY_CLEARED);
 	ares->flags |= GPU_BUDDY_CLEARED;
+	ares->reset_seq = reset_seq;
 }
 
 int amdgpu_vram_mgr_query_address_block_info(struct amdgpu_vram_mgr *mgr,
-- 
2.52.1

