Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC64606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5agYk/U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A29C10E723;
	Sun, 20 Dec 2026 11:04:30 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AE37113A4B
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:51 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-93f2049ea7aso171929685a.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625370; x=1798230170; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JBumVA1wDF3GlnEiUk+bbvEXL9uSnmXM7U9o7pIim2I=;
 b=v5agYk/UNd+5B7cg1IjF0UU8xolkY+XdZuBjC0rezLyOoh2WaGJ9drRkgxsYiUNsPK
 32/P2gufkJFMkglt6lI5T1jPcWmK7n5loQQF16aKupUQXZcI/LrXKcJ+9oDb7t31pg7A
 41KfAT2J0+0nExxLRZVdn/DQZLtkUvl1EC1fi5uodnx0muqg65QXc9wjU+TLGwJu6YR+
 E9QIWUaTiLoNTJgteVikPRdemorBujwIG1Ktdsf9NGjVUCa5IlUjlSp2CsoM15DcLl4i
 iYDnpU10fZyFzbOMSVt8yBMprQPF2S5trX4zBSI9ZUbNvLUd6/cLmoE3g0jd050flN4R
 M1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625370; x=1798230170;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JBumVA1wDF3GlnEiUk+bbvEXL9uSnmXM7U9o7pIim2I=;
 b=lM5o3q1uGFWGBF2D0N39elvpwT+SQcWhQjRkizuYWJYWUUcVylRrtK5vepI1/+G0qs
 GDlH+LQh3PzS9Uk1IwF7l0cMusFJCOnS930pLs7OnGlk9/gXRjcd1lGjN5MiHDpaisZj
 dHm4vPsfFuw2pSFaaiHW3mvg6ELfh/BGFoAOceuLYaMrxKC7fs+5UvWaoVZ3lf5io/wl
 kDirIQJri6fTnzhky7eqEk+OXp/M3nsbTxOYL/0oXKVC+bAwjNCuDySNI+X62dITYDFn
 ZChhEf6+DhN3a5NfD0rNfeXAMQ8MzmkguH63gSFcP5RFfcJbTDIlzHsVc0P9EN+YqNbn
 b4cw==
X-Forwarded-Encrypted: i=1;
 AL+hErG4k08jmuPBZX/T85i0IZO83/QHqdnbmmiUW/VB4EBvQXCC02oHVWITQk3IPfswV0iKbLmLOJqA@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHUedlJnU9mX8y9Kb6ST1di9I18GygEVCtajVzBiTBtNcx5Pw3O
 OWrK4AGSeA7iwHFQY551zbGaP2HQQGtBzmO5i3WW/219RU7Fy9TihIBM
X-Gm-Gg: AZFdTZduWLZVeR0hRVMSJylDL9n70Nhs1sR6SCLT7rWi0RfSqGhbZosFzPKRyBwWytJ
 4fMp949PlIlIoCzt5SMRYXDlUnLSY+Z6E99BKgUtrBW4JKKg/jeMO7Lm1xMtqgSyHNQ2LAB/+I3
 ZaApomUHePqPyIrCxgK+wHBC0Iwb1zDpcCYAqm5V5HQ5pjLAzBdHvFZUvjiZmnWZS9OSREYGYCh
 M4eYg0QsaoW+5MQTTUEGMld+V+IY3Y1xccOCgr1CouDhKEm4Np19g0jkSONY5dUINyLwVVhUsee
 hbQBb6EUekdnjiq5DWJTt1rnFib34C75SR6bkW3q/xxHOVXam6FLB3MT1ROH2+VtW4VY8sh8N4b
 mQRRsuPQF8BG5LCVeERDW4T5rbIeTWR/2ynW8k/d8wImQxzf+8LDKDzWJewohL7ujiKcn/hMLTK
 0oQY0G0jk+mWiiWAv7PbLuoCEvTnwcrJ2RSdTp7U7ZdtcjQigGaT042ImkoJ6ODOxLrmfERyg9o
 pzvmJ5vrkjbf6yV+MYwWrU2Xt+LtmPM93MDbDTQKN08ihc9xKLPyD7i4PNQZvUUDEjq+OLfsB5p
 TSGjnhpjpDNU4agfnOCr5buKvY5/om3bjW8HFkxPvx4+vuuSshi7CYKvoXZkCBMVO379a2qesg7
 Hrv0OSp7SwqGgSif7A85rhXK8le1r0zGfKB+jpH6f9/V4pzYtnjLElD8AwSjV1R7OlWPJ2g==
X-Received: by 2002:a05:620a:4147:b0:93e:c12c:9b6d with SMTP id
 af79cd13be357-94f13944e01mr1264621085a.72.1797625370126; 
 Fri, 18 Dec 2026 12:22:50 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:49 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 4/5] drm/amdgpu: keep user work off a device whose GPU
 recovery failed
Date: Fri, 18 Dec 2026 16:22:31 -0400
Message-ID: <20261218202232.1584120-5-aaron.p.dyck@gmail.com>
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

amdgpu_device_gpu_recover() stores its result in reset_res of the reset
domain, but nothing reads it except the debugfs recovery file. After a
failed recovery, user submissions are accepted and their jobs reach
hardware that did not come back, and every job timeout starts another
reset attempt on it. On a Raphael iGPU whose VCN failed a MODE2 reset,
the ring reset that the next timeout started against the failed VCN
spun in a register poll (soft lockup).

Treat a nonzero reset_res as "the last recovery of this reset domain
failed" until a recovery succeeds:

 - amdgpu_cs_ioctl() returns -ENODEV. -ENODEV and not -ECANCELED:
   -ECANCELED reports a lost context (guilty or VRAM lost), which
   userspace answers by creating a new context and submitting again,
   which would fail the same way. -ENODEV reports that the device cannot
   take work.
 - amdgpu_job_run() completes user jobs with -ENODEV without running
   them. This covers the jobs queued before the failure. User jobs are
   marked in amdgpu_cs_pass1(), because job->vm does not identify them:
   the UVD and VCE physical mode clears it.
 - Kernel jobs (buffer moves, clears, page table updates) are not
   skipped. TTM and the VM code do not check the error of their fences,
   so completing them without running would leave stale or uncleared
   memory in use.
 - amdgpu_job_timedout() does not try a soft, ring or full reset. The
   job stays pending, as with amdgpu.gpu_recovery=0. Without this, a
   kernel job on an engine that failed but whose ring is still marked
   ready (for example SDMA, which keeps sched.ready over a suspend) would
   start one reset attempt per timeout against the failed device, and
   each attempt would force-complete the job with -ETIME. A recovery
   started through debugfs still runs, and if it succeeds, it clears the
   state.
 - The failure sends a wedged uevent with the rebind recovery method,
   and for a dGPU also bus reset, for each device of the reset domain:
   an XGMI hive shares reset_res. An APU gets no bus reset: its bus is
   shared with other functions of the SoC (audio, PSP/CCP, USB). The
   event with DRM_WEDGE_RECOVERY_NONE is not sent while reset_res is
   set, which a recovery without a hardware reset leaves in place. The
   prerequisites that Documentation/gpu/drm-uapi.rst lists for the
   event are not all met: kernel jobs keep running or stay pending
   (their fences are not signaled), and only command submission is
   rejected (GEM, VA and mmap ioctls still work). The device is not
   fully stopped because a later recovery, for example through debugfs,
   can still bring it back.

reset_res is now stored before the reset lock is released, so a recovery
that starts after the unlock cannot be overwritten by the result of this
one. The health check failure stores it on its own path, so a device
whose health check failed also rejects user work until a recovery
succeeds. The emergency path and a guilty job that already signaled do
not reset the hardware, so they keep the stored result instead of
clearing it. amdgpu_device_sched_resume() stores the result before it
restarts the schedulers: 0 when every device was reset, so that jobs run
as soon as a recovery after a failed one restarts them, and -ENODEV when
a device failed. The PCI error recovery calls
amdgpu_device_sched_resume() too, so a successful PCI error recovery
also clears the state.

A suspend to RAM and resume does not clear reset_res. After a failed
recovery the device rejects user work until a recovery succeeds or the
driver is reloaded.

Syncobj waits do not report fence errors, so userspace that waits
through a syncobj on a queued job completed with -ENODEV sees it as
completed.

If the failed engine is one that kernel jobs use, those jobs stay
pending and processes that wait for them, such as amdgpu_vm_fini() at
process exit, wait until a recovery succeeds or the machine reboots. A
later successful recovery force-completes these jobs, as any recovery
does with the jobs on its rings, so the buffer moves, clears and page
table updates they carried are then taken as done although they did not
run. This is the existing reset behavior; this patch only delays it.

This patch alone does not change the observed hang: the schedulers that
the failed recovery stopped are restarted in the next patch.

Testing: the series was tested as a backport to RHEL 9
(5.14.0-741.29.1.el9_9), not on mainline or amd-staging, on a Ryzen 5
7600X (Raphael iGPU, VCN 3.1.2), single runs. The backport sets
DRM_GPU_SCHED_STAT_NO_HANG explicitly in amdgpu_job_timedout(), where
5.14 returns the reset status at its exit label.

 - Real failure: a test-only patch skipped the per-ring reset, so a full
   MODE2 reset ran and failed on the hardware (vcn_dec_0 ring test,
   -110). One recovery ran, no second ring reset and no lockup followed,
   and encodes were rejected. A 64 MiB VRAM buffer allocated as cleared
   after the failure read back as all zero, and a 64 MiB pattern stayed
   intact across eviction (whether by SDMA or by the CPU was not
   recorded). A reboot from the failed state worked. After a suspend to
   RAM and resume, command submission still returned -ENODEV; the next
   recovery succeeded and an encode ran.
 - A failure injected by a test-only patch: command submission returned
   -ENODEV and one wedged uevent (WEDGED=rebind) was sent.
 - sdma0 kept stalled by a test-only patch after an injected failure,
   the ring still marked ready: no soft, ring or full reset started in
   60 s. A recovery through debugfs cleared the state, and a VRAM pattern
   stayed intact. Meanwhile, a CPU move of a BO waited 15 s in
   ttm_bo_wait_free_node(), returned -EBUSY and hit the WARN_ON(ret) in
   ttm_bo_move_sync_cleanup() (two WARNINGs, from amdgpu_evict_vram()).
   A dead SDMA engine with a pending kernel job would do the same.

Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c     |  5 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 62 ++++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c    | 23 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h    |  2 +
 4 files changed, 88 insertions(+), 4 deletions(-)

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
index 0a1579986..0453a5e80 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5789,8 +5789,34 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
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
+			atomic_set(&tmp_adev->reset_domain->reset_res,
+				   reset_failed ? -ENODEV : 0);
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
 
@@ -5902,6 +5928,23 @@ static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
  * Returns 0 for success or an error on failure.
  */
 
+/*
+ * User work is rejected until a recovery succeeds: tell userspace that each
+ * device of the reset domain needs a rebind. No bus reset for an APU: its bus
+ * is shared with other functions of the SoC (audio, PSP/CCP, USB).
+ */
+static void amdgpu_device_wedged_event(struct list_head *device_list)
+{
+	struct amdgpu_device *tmp_adev;
+
+	list_for_each_entry(tmp_adev, device_list, reset_list)
+		drm_dev_wedged_event(adev_to_drm(tmp_adev),
+				     (tmp_adev->flags & AMD_IS_APU) ?
+				     DRM_WEDGE_RECOVERY_REBIND :
+				     DRM_WEDGE_RECOVERY_REBIND |
+				     DRM_WEDGE_RECOVERY_BUS_RESET, NULL);
+}
+
 int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 			      struct amdgpu_job *job,
 			      struct amdgpu_reset_context *reset_context)
@@ -5961,8 +6004,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 
 	if (!amdgpu_sriov_vf(adev)) {
 		r = amdgpu_device_health_check(&device_list);
-		if (r)
+		if (r) {
+			atomic_set(&adev->reset_domain->reset_res, r);
 			goto end_reset;
+		}
 	}
 
 	/* Cannot be called after locking reset domain */
@@ -6004,12 +6049,22 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	/*
+	 * Store the result before another recovery can run. The emergency path
+	 * and a guilty job that has signaled did not reset the hardware: keep
+	 * the result of the last reset.
+	 */
+	if (r || !(job_signaled || need_emergency_restart))
+		atomic_set(&adev->reset_domain->reset_res, r);
 	if (r)
 		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
 	amdgpu_device_display_reset_failed(&device_list);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
+	/* Under hive_lock, which protects the device list of a hive */
+	if (r)
+		amdgpu_device_wedged_event(&device_list);
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
 		amdgpu_put_xgmi_hive(hive);
@@ -6018,9 +6073,8 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		dev_info(adev->dev, "GPU reset end with ret = %d\n", r);
 
-	atomic_set(&adev->reset_domain->reset_res, r);
-
-	if (!r) {
+	/* A recovery that did not reset the hardware keeps an earlier failure */
+	if (!r && !atomic_read(&adev->reset_domain->reset_res)) {
 		struct amdgpu_task_info *ti = NULL;
 
 		/*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c93..bcf0e0428 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -102,6 +102,20 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 		return DRM_GPU_SCHED_STAT_ENODEV;
 	}
 
+	/*
+	 * The last GPU recovery of this reset domain failed. Do not try another
+	 * reset from a job timeout: it would run against the failed device, and
+	 * the reset would force-complete the job, whose fence TTM and the VM
+	 * code then treat as done. Leave the job pending, as with
+	 * amdgpu.gpu_recovery=0. A recovery started through debugfs still runs.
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
@@ -439,6 +453,15 @@ static struct dma_fence *amdgpu_job_run(struct drm_sched_job *sched_job)
 	    (job->job_run_counter && job->gang_submit))
 		dma_fence_set_error(finished, -ECANCELED);
 
+	/*
+	 * The last GPU recovery of this reset domain failed: do not run user
+	 * command submissions on the device. Kernel jobs (buffer moves, clears,
+	 * page table updates) still run, because TTM and the VM code do not
+	 * check the error of their fences.
+	 */
+	if (job->user_submission && atomic_read(&adev->reset_domain->reset_res))
+		dma_fence_set_error(finished, -ENODEV);
+
 	if (finished->error < 0) {
 		dev_dbg(adev->dev, "Skip scheduling IBs in ring(%s)",
 			ring->name);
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
-- 
2.52.1

