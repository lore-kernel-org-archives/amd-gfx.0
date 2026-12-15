Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECE2606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUi1ZeHw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87EA0112198;
	Tue, 15 Dec 2026 18:09:31 +0000 (UTC)
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com
 [74.125.224.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03812112199
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 18:09:26 +0000 (UTC)
Received: by mail-yx1-f45.google.com with SMTP id
 956f58d0204a3-67da69e7c31so1255602d50.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358165; x=1797962965; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+lxU+gU0Fr/UbtL/e1ZIv1z0iMt6iwQn3sb82FxyGdw=;
 b=eUi1ZeHw6w2yusONar8Y1lAoFkX50nBtMnMaRiQHI7OPSe5KI0OdF856LqpPn7F+eG
 5dWVXutDXQQn9LsN76tAxOLLY+cKIY6eKwFCZ815kMpKWLPilJWGtDll6uztNn9T+FA9
 FnTS7EZwkWhXkREWDCoxi3b/wB4+iAfJALhdKD6QFyUk3aS1HdkpqHrOS0wCxVIhBrSo
 /H+hQxLi9+qUejct5muQ5pnQS/cQCjLGpRGSQRi7TaMpnyWqUq3lvNIrp6c8bXkGP43k
 ajaazSxwCv+kJklaSO2W0frS35HIjcYuqQlFy9Qm9TuVhWl+DXEqYIKdXZF/2dg1T4q2
 J/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358165; x=1797962965;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+lxU+gU0Fr/UbtL/e1ZIv1z0iMt6iwQn3sb82FxyGdw=;
 b=EdYLPM6XNwDcNJWcZOqi1p+debQguoARVdPK87F+pcEO17jwBhyT/sTJU7I6uSYr50
 sXH+X8HesFrMhLHvkKmTOBDR8TfTGJ7jHNemIJke2Ed1DEsfQkWoAllHklRSh82dyVaD
 sHr+z/ZQGvHaPdEz3iGIYUkpoHQZ4hP04NDTskMg7yOLrsps8s9jnTvYEr0L4rFI45lL
 Ofc11Sn5Slch5EPb7UeUszeeBNYm41k+Iu2fWVOfioSx7v3BDNz/ivve6QAFfQOZVELY
 a+XvofJNLHSA2jGzimbxQOAAetQKAKN7D52c+APlHEg6yOrPQBHhPfgQjlpMpNCodEpd
 yO/Q==
X-Gm-Message-State: AB4q+uGVcpLQp8HlIteJI6gdwS8rZsBlnKsBey7Jhnr+yf78zwd24JV8
 U6xMEvY8bhSiseCNUc6u8+tO5LtYmBCaxCC243L7it/qfjW1WgthuSwC
X-Gm-Gg: AZFdTZeRX6LpBKxowhnlGKk2o7m6Rx42Blu8DlhXC0I1VqPYQ9mNidXNJUlOGl66GEu
 3NSZtrryQpQsTy26YY8HmM3Z5j64ZS/vYOhKvkVycM08ollZcxo7Ij31+ubd/2fLA34FIim/8R7
 FF702NpHziZ/7IPdELpeVUjnaOy/7SLoHLVKCjPnZ1IRtyo4ljRDs4Bn3P3dubR51YhPBVVm1Ww
 Lda8sAtKUIh0B2bWdIMg/HTex9qK1D/GoqiFzTA/Y6YHQ4Gl08tEy6M9gLRsnorvMHXL9Zksetf
 dztkiu+073GERFbJusXdXx9lh0s7R36eOYhAx4Z+4L5B3jQVlN7jCVuZ6Q3t29vSv00BXq+uNi0
 18QthJAicHgHptfN9aHAKHYn82927qnUvW6CWk4nmT/ZNYI+eeD9va/JLJKpnYi1d2xnxCWcCyZ
 2DEC/7s5amiW2fSCTmUMsY1G8HoqEZx3W7039reQI83h1JNwIX6lG8QNTCIwNZ/w0JQ3i8Zd4pr
 bcuXxKyCWw4TCeeIJ233LEynh+5X0tcn2PwKl8ON4CtykSss0OY4UKfwlgPK/qrcjm1Zj2D8hyv
 tgOTN33ZqAP+C6gdN0q5WdQv9d8lRD/kesn8BxNIS0/giz8tf0IWMP6vV9TjoN8r9i1MPcRKKvJ
 gnjJogrxWITAZPJ7bWZKb/DKvHZECqIg50YaXHYUxnhO4gCYagZ3cA6cMwuYxt0E=
X-Received: by 2002:a05:690e:d4a:b0:67d:bcde:a150 with SMTP id
 956f58d0204a3-68093cce353mr1050389d50.65.1797358164629; 
 Tue, 15 Dec 2026 10:09:24 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68095361c8bsm1021182d50.5.2026.12.15.10.09.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:09:23 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:21 -0500
Subject: [PATCH v6 2/5] drm/amdgpu: queue the devcoredump worker once the
 recovery is done
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-2-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=12302; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=pnTm+0NZUsO6NtvBoxxA7SW2wmqBDhwVjuf310hbbms=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwLkj776KHoqOvOWycGmqTP7jqVPXb6MzfVzV+C+o
 G5l1t+5HR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHPNyX6G/+FhCjpG2s
 tlU3ISqhtmSc7sjGbwleRV2h8Z8NPi+udPSxn+2eXx6Z3d2/NRTXSS34XrU0Jcvj1+Okfwlupj3
 ubiiLMRDAA=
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
don't capture another one while adev->coredump is set. The worker takes
the coredump with xchg() when it starts, so queueing it twice, as a job
timeout that ends in a full reset does, is harmless.

The recovery can also fail, leaving the GPU in an unknown state or off
the bus, and amdgpu_device_gpu_recover() returns without a reset if a
RAS error is pending, leaving the reset to RAS recovery. Record the
result of the reset before queueing the worker, and don't read VRAM if
the last reset failed or a RAS error is pending.

At teardown, don't format a coredump that was never queued, since it
was captured by a reset that may still be running. Free it after
flushing the worker instead, and don't capture or queue a coredump once
the device is unplugged, which drm_dev_unplug() does before
amdgpu_coredump_fini() is called.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 97 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       | 12 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          | 24 ++++--
 4 files changed, 113 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 3ebda0ccbe98..d768513f9bc9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -36,6 +36,9 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job)
 {
 }
+void amdgpu_coredump_queue(struct amdgpu_device *adev)
+{
+}
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 }
@@ -239,6 +242,18 @@ static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
 		le32_to_cpus(&buf[i]);
 }
 
+/*
+ * The worker is queued once the recovery from the hang is done, but that
+ * recovery may have failed, leaving the GPU in an unknown state or off the
+ * bus, or the job timeout handler may have left it to RAS recovery, which
+ * resets the GPU later.
+ */
+static bool amdgpu_devcoredump_can_read_vram(struct amdgpu_device *adev)
+{
+	return !atomic_read(&adev->reset_domain->reset_res) &&
+	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -341,6 +356,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			struct amdgpu_res_cursor cursor;
 			int idx, pm;
 
+			if (!amdgpu_devcoredump_can_read_vram(bo_adev))
+				break;
+
 			/* The aperture path doesn't check for unplug itself. */
 			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
 				break;
@@ -610,10 +628,16 @@ static void amdgpu_devcoredump_free(void *data)
 static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 {
 	struct amdgpu_device *adev = container_of(work, typeof(*adev), coredump_work);
-	struct amdgpu_coredump_info *coredump = adev->coredump;
+	struct amdgpu_coredump_info *coredump;
 
+	/*
+	 * Take the coredump, so that queueing the worker again while it runs
+	 * finds nothing to do. Until the worker returns, work_busy() keeps
+	 * amdgpu_coredump() from capturing another one.
+	 */
+	coredump = xchg(&adev->coredump, NULL);
 	if (!coredump)
-		goto end;
+		return;
 
 	/* Do a one-time preparation of the coredump output because
 	 * repeatingly calling drm_coredump_printer is very slow.
@@ -623,7 +647,7 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	coredump->formatted = kvzalloc(coredump->formatted_size, GFP_KERNEL);
 	if (!coredump->formatted) {
 		amdgpu_devcoredump_free(coredump);
-		goto end;
+		return;
 	}
 
 	amdgpu_devcoredump_format(coredump->formatted, coredump->formatted_size, coredump);
@@ -633,9 +657,6 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	 */
 	dev_coredumpm(coredump->adev->dev, THIS_MODULE, coredump, 0, GFP_NOWAIT,
 		      amdgpu_devcoredump_read, amdgpu_devcoredump_free);
-
-end:
-	adev->coredump = NULL;
 }
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
@@ -647,18 +668,29 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	struct drm_sched_job *s_job;
 	u64 ring_count;
 	struct amdgpu_ring *ring;
-	int i, idx;
+	int i, idx, dev_idx;
 
-	/* No need to generate a new coredump if there's one in progress already. */
-	if (work_busy(&adev->coredump_work))
+	/*
+	 * amdgpu_coredump_fini() frees a coredump that is never queued once
+	 * the device is unplugged, so don't capture one after that.
+	 */
+	if (!drm_dev_enter(dev, &dev_idx))
 		return;
 
+	/*
+	 * No need to generate a new coredump if there's one in progress
+	 * already, either waiting for the recovery to finish or being
+	 * formatted.
+	 */
+	if (READ_ONCE(adev->coredump) || work_busy(&adev->coredump_work))
+		goto exit;
+
 	if (job && job->pasid)
 		size += sizeof(struct amdgpu_coredump_ib_info) * job->num_ibs;
 
 	coredump = kvzalloc(size, GFP_NOWAIT);
 	if (!coredump)
-		return;
+		goto exit;
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
@@ -731,13 +763,35 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 	/* Update the current coredump pointer (no lock needed, this function can only be called
 	 * from a single thread)
 	 */
-	adev->coredump = coredump;
-	/* Kick off coredump formatting to a worker thread. */
-	queue_work(system_dfl_wq, &adev->coredump_work);
+	WRITE_ONCE(adev->coredump, coredump);
 
 	drm_info(dev, "AMDGPU device coredump file has been created\n");
 	drm_info(dev, "Check your /sys/class/drm/card%d/device/devcoredump/data\n",
 		 dev->primary->index);
+exit:
+	drm_dev_exit(dev_idx);
+}
+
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
+	int idx;
+
+	/* Once unplugged, amdgpu_coredump_fini() frees it instead. */
+	if (!drm_dev_enter(adev_to_drm(adev), &idx))
+		return;
+
+	if (READ_ONCE(adev->coredump))
+		queue_work(system_dfl_wq, &adev->coredump_work);
+
+	drm_dev_exit(idx);
 }
 
 void amdgpu_coredump_init(struct amdgpu_device *adev)
@@ -747,7 +801,22 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
 
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
 {
-	/* Finish deferred coredump formatting before HW/IP teardown. */
+	struct amdgpu_coredump_info *coredump;
+
+	/*
+	 * Finish deferred coredump formatting before HW/IP teardown. On
+	 * removal the device is unplugged by now, so the worker can't be
+	 * queued again.
+	 */
 	flush_work(&adev->coredump_work);
+
+	/*
+	 * A coredump captured during a reset that is still running is never
+	 * queued. Don't format it here, as the worker would read the GPU in
+	 * the middle of that reset.
+	 */
+	coredump = xchg(&adev->coredump, NULL);
+	if (coredump)
+		amdgpu_devcoredump_free(coredump);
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
index d0ed92761ef9..955ffc7cad0a 100644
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
@@ -5923,6 +5924,15 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
+	/*
+	 * Format the coredumps taken during the reset now that it is done.
+	 * The worker doesn't read the GPU if the reset failed, so record the
+	 * result first.
+	 */
+	atomic_set(&adev->reset_domain->reset_res, r);
+	list_for_each_entry(tmp_adev, &device_list, reset_list)
+		amdgpu_coredump_queue(tmp_adev);
+
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
 		amdgpu_put_xgmi_hive(hive);
@@ -5931,8 +5941,6 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		dev_info(adev->dev, "GPU reset end with ret = %d\n", r);
 
-	atomic_set(&adev->reset_domain->reset_res, r);
-
 	if (!r) {
 		struct amdgpu_task_info *ti = NULL;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..38133a7285c0 100644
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
+	 * The recovery is done, or left to RAS recovery, so the coredumps can
+	 * be formatted. Don't pass the job, which the recovery may have freed.
+	 */
+	if (!amdgpu_sriov_vf(adev))
+		amdgpu_job_core_dump(adev, NULL, true);
+
 	amdgpu_vm_put_task_info(ti);
 	drm_dev_exit(idx);
 	/* This is needed to add the job back to the pending list */

-- 
2.56.1

