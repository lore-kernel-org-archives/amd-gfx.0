Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780F8606A321
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIsm5rC+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA39010E89E;
	Mon, 14 Dec 2026 21:10:00 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D36210E89E
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 21:09:54 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b76a7ecf59so409737b3.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797282593; x=1797887393; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a/y52K547/Dln9U6tOfMU4H/XAURTh+RdIKUAUQE0W4=;
 b=fIsm5rC+PsPssLAsRuIviWJ+WU1ThjswFQeQCeKu+oO7A535iZQ1Zwk+Jc3nZiwmpo
 v9F2Rr5ehwYhPAGpXtVYxatwlNJFQY5yJJKZuJFedrBjRXuNKJtZTATtGGCYLb6R5BYe
 APUtO3YAXNj1b9isds0Vs4rucAthBuE8s0kXMAxxFXgMZzQxhX54XSNpiZgOY9hnWw0t
 dSBM+P82neZw21rovAH+MiaKI2IFvyFg3tiixRHrSBJ94vVUJ3SOcnP9Za4NWwdElX7u
 8rbE47LxznqVHHdQRibgeUj/jPPPqtLYYXfFu6X5DtZS6wmgVSA0L2Khmcep4SdNJVXO
 ZTCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282593; x=1797887393;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a/y52K547/Dln9U6tOfMU4H/XAURTh+RdIKUAUQE0W4=;
 b=1Gvjo3dOK51WZi2j3fINzz/hYSRlGR8ZS7kqJ/SwZ5G37gqNIdVRo3OYWGbaj3v3JY
 +9uNTNlpGZl2mt+1M1p+df0mNEFKMTvUAUEBqse8uQ7DdfCSA7Ho4sL3UbOCxfQdhjc3
 Y+MtF5uJdYtRfqtJRgI6Lz9LCF0wXQgYAQ1iosRu9Ww+dWC24M8A1MTJdxNK+wHw+Lsl
 13k7p3yXCsDGTR3rHIZ+LOtKG9ZVHRlYqRuzK8Lh5rtDn5ZBOusNMn0O97k4uLfdP+7+
 D8PJ7gLkH/dZ4gbqpCtaru1KWwlW6VbywvmWNxC0zbzv0rvv7PHpXYPParj9FPnu3m+X
 KYOQ==
X-Gm-Message-State: AB4q+uH/KnzRlc+1kvtzOszyYzDC0L4IDrut4XBpaJRNzIbX7uX5JlEp
 Zqd/4dVrx6zdgewM1BG6KX3iLIgTEGmiA2dazMqSb8iTXMmTYscrT14y
X-Gm-Gg: AZFdTZeqil4VdK3VvIO+b8ulACBLz/QbRVfZfGrEkrAEm+FJDFQdR648GR7e1oLaLZT
 B6I6xwShSb+fHuTDIfNupjzJMIACWTQzc4xdARtwQArEInt7DiRJlkO+Z/VJC9YulEsLcPmvPb8
 cN3mnbkYhB0NgoQMXLqwPC4Vv9yOzMO1wOHI8f14MFdzGsTOoiGRMdiweehtIxMHld2GHvclWRP
 sQUxSYtgrcwzbHE4096weNRAKs235XOYFCy7djZ58vWhprrHFeTy8wT7ckrde8KMASvxE1hofpm
 RPtynlsMTscazjbtVaA4Wq3uJeOnNkokzS3yVhjog/vEm5K2oY/xQhrda9gATnycS7HlwcSvpbJ
 xVi1j949pQQwPwqKkc2GjAW9cGLCiD1Pl9eL0n73DwrN7JEPvSWavpi/i7IjBmCXDLDZkymLtqu
 XXC50jWHnycFmEcyUwmC4kv+zlfnvUKNLESBD8KWgbzsft0KyKirW3QQwyerDxAc0bY8Dvt5bAA
 HI9ro6seXrh4kfAZ6Gkf9p9NBAM8/zq88A9fit5d2AsohV8Y6gomFqSQnNLy/WSBjdd0r0+v31i
 Nv69XtYabEeiq3W1E03GePNIKZ4JusKBewOlnKT7Ma+tBHnO3JQEqYr8KBEeGttQQUi1nTDERdQ
 YgKdD8Md9UrQlPPywl/GbAZA2YByr659ilf2SWCDnhA==
X-Received: by 2002:a05:690c:660d:b0:8b1:8aba:b011 with SMTP id
 00721157ae682-8b777637dbdmr32730797b3.48.1797282593159; 
 Mon, 14 Dec 2026 13:09:53 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b813533sm30896967b3.18.2026.12.14.13.09.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:09:52 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:49 -0500
Subject: [PATCH v5 2/4] drm/amdgpu: queue the devcoredump worker once the
 recovery is done
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-2-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7368; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=uJVFb+T2ymGUrjoM5x9vwUHt4koYj9B1BmhatujpNlE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomW+LQrpm8W15nlGz+SuL3t0O3a0Traxtub4M09cu
 un0hSL+jo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnGS5DhD8cSQbWymv
 2ei42emSxfMH+e+AuZS47fIir7n/gL9i9lKWJkuOTzlPHNqog4t40xn7eYq+5nPnpBMm/Hhn/hj
 /yeTLpnywUA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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

amdgpu_coredump() is called from the job timeout handler before soft
recovery, queue reset and full reset are tried, and it queues the worker
that formats the coredump right away. Since "drm/amdgpu: dump job ibs in
the devcoredump" that worker reads the IBs of the hung job from the GPU,
so it reads them while the GPU is being recovered.

Only capture the state in amdgpu_coredump(), and queue the worker once
the recovery is done: at the end of the timeout handler for the
coredumps taken there, and at the end of amdgpu_device_gpu_recover() for
those taken during the reset. A captured coredump now waits for that, so
don't capture another one while adev->coredump is set, and queue a
pending one before the worker is flushed at teardown.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 28 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  5 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          | 24 +++++++++++++++-----
 4 files changed, 49 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index f093f924986b..46f21db293cb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -35,6 +35,9 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
 }
+void amdgpu_coredump_queue(struct amdgpu_device *adev)
+{
+}
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 }
@@ -634,8 +637,12 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	struct amdgpu_ring *ring;
 	int i, idx;
 
-	/* No need to generate a new coredump if there's one in progress already. */
-	if (work_busy(&adev->coredump_work))
+	/*
+	 * No need to generate a new coredump if there's one in progress
+	 * already, either waiting for the recovery to finish or being
+	 * formatted.
+	 */
+	if (adev->coredump || work_busy(&adev->coredump_work))
 		return;
 
 	if (job && job->pasid)
@@ -717,14 +724,26 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	 * from a single thread)
 	 */
 	adev->coredump = coredump;
-	/* Kick off coredump formatting to a worker thread. */
-	queue_work(system_dfl_wq, &adev->coredump_work);
 
 	drm_info(dev, "AMDGPU device coredump file has been created\n");
 	drm_info(dev, "Check your /sys/class/drm/card%d/device/devcoredump/data\n",
 		 dev->primary->index);
 }
 
+/**
+ * amdgpu_coredump_queue - format a captured coredump
+ * @adev: amdgpu_device pointer
+ *
+ * The worker that formats the coredump reads the GPU, so it is only queued
+ * once the recovery from the hang has finished. Called after that recovery,
+ * whether or not a coredump was captured.
+ */
+void amdgpu_coredump_queue(struct amdgpu_device *adev)
+{
+	if (adev->coredump)
+		queue_work(system_dfl_wq, &adev->coredump_work);
+}
+
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 	INIT_WORK(&adev->coredump_work, amdgpu_devcoredump_deferred_work);
@@ -733,6 +752,7 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
 {
 	/* Finish deferred coredump formatting before HW/IP teardown. */
+	amdgpu_coredump_queue(adev);
 	flush_work(&adev->coredump_work);
 }
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..500bc0782488 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -70,6 +70,7 @@ struct amdgpu_coredump_info {
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job);
+void amdgpu_coredump_queue(struct amdgpu_device *adev);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
 void amdgpu_coredump_fini(struct amdgpu_device *adev);
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index d0ed92761ef9..babdc2aed9ad 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5825,6 +5825,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	struct list_head device_list;
 	bool job_signaled = false;
 	struct amdgpu_hive_info *hive = NULL;
+	struct amdgpu_device *tmp_adev;
 	int r = 0;
 	bool need_emergency_restart = false;
 	/* save the pasid here as the job may be freed before the end of the reset */
@@ -5923,6 +5924,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
+	/* Format the coredumps taken during the reset now that it is done. */
+	list_for_each_entry(tmp_adev, &device_list, reset_list)
+		amdgpu_coredump_queue(tmp_adev);
+
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
 		amdgpu_put_xgmi_hive(hive);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..0efb3a4c57c8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -49,7 +49,7 @@ static void amdgpu_job_do_core_dump(struct amdgpu_device *adev,
 }
 
 static void amdgpu_job_core_dump(struct amdgpu_device *adev,
-				 struct amdgpu_job *job)
+				 struct amdgpu_job *job, bool queue)
 {
 	struct list_head device_list, *device_list_handle =  NULL;
 	struct amdgpu_device *tmp_adev = NULL;
@@ -75,9 +75,16 @@ static void amdgpu_job_core_dump(struct amdgpu_device *adev,
 		device_list_handle = &device_list;
 	}
 
-	/* Do the coredump for each device */
-	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
-		amdgpu_job_do_core_dump(tmp_adev, job);
+	/*
+	 * Take the coredump of each device, or queue the worker for the
+	 * coredumps taken.
+	 */
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
+		if (queue)
+			amdgpu_coredump_queue(tmp_adev);
+		else
+			amdgpu_job_do_core_dump(tmp_adev, job);
+	}
 
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
@@ -109,7 +116,7 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	 * before job timeout
 	 */
 	if (!amdgpu_sriov_vf(adev))
-		amdgpu_job_core_dump(adev, job);
+		amdgpu_job_core_dump(adev, job, false);
 
 	if (amdgpu_gpu_recovery &&
 	    amdgpu_ring_is_reset_type_supported(ring, AMDGPU_RESET_TYPE_SOFT_RECOVERY) &&
@@ -190,6 +197,13 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	}
 
 exit:
+	/*
+	 * The recovery is done, so the coredumps can be formatted, which reads
+	 * the GPU. Don't pass the job, which the recovery may have freed.
+	 */
+	if (!amdgpu_sriov_vf(adev))
+		amdgpu_job_core_dump(adev, NULL, true);
+
 	amdgpu_vm_put_task_info(ti);
 	drm_dev_exit(idx);
 	/* This is needed to add the job back to the pending list */

-- 
2.56.1

