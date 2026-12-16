Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C7C606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXDVxwmc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC6AE10EEC6;
	Wed, 16 Dec 2026 20:17:27 +0000 (UTC)
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com
 [209.85.128.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B197610EEC6
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:21 +0000 (UTC)
Received: by mail-yw1-f171.google.com with SMTP id
 00721157ae682-8b7d0db49c8so3181487b3.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452241; x=1798057041; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JohogolmpuQSh/Bna0ngle2iwUHiRId6jTjiGYY0Tlk=;
 b=NXDVxwmcLauerXIY0YLZ0lxRxxizao0rbwrXZGcbNCRjUReBF3PpTxPyJPriejueMd
 pphdf31umXAZNX08TnAGKl/fBaFYWACm+kkRTCdCDA/6GNw72Dshoij+suBhFyYiesPa
 b3XFdD12tpfs5kQdkkhzW6alVontgWkcOe6PfjkP6IPLiwYZUAbVqiZIgkaRVUj1yQwz
 CckgI7TY8UIn3OE5cgOePkhh8qsuXzyRyufc+JbknFexzh6Af/Jynl/1utFRbdCiDvkh
 kQYAOfThfHYtGP4qBNi2fDOnX2E/pqRORjQv/sj3rG98PKN5GyfYhvH8XaB3NNe++gsM
 4/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452241; x=1798057041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JohogolmpuQSh/Bna0ngle2iwUHiRId6jTjiGYY0Tlk=;
 b=TrAoUai+yGZeOazKgKWgk3n/5ztK3RXMPkJwl0qN6b5T97vbx5Lv77/rF6iS6Y/Upl
 OkkkhG8Twzz32np+ruLk3ZKo7e72ZqrXDZuwv8MHCXp6lqwJxENycRsY1oLXGp4Eiz0i
 VnPT+syKCXv0QExPUqZeBr2Q778Nqg3qPUIFtAsvf2NNedkssXafJ1sLCe2UeGnm8Yhg
 qrkexre0U9DQH4sl/b0IO9wiMaTdwmXHDwPIQeTe0VqNLtJb/KDcQN32NIN031m+WyT+
 Der5Q/FSLzA4QP4J0qbsFd1Agx4dcai4zvNRCkl4PZ1NEW8wQzsLYTGYuU6wK4Oq31OL
 Cu5Q==
X-Gm-Message-State: AB4q+uFh+CmLgIPR4kaXOHHfRm09VIBNiVvcJkjzu0U5qZmfNuX2929F
 aLBJV+CqkMJ+0nhv0afIr1zfpMRR3+nwA6DMyGAggfK+1gOfihqE+IG6
X-Gm-Gg: AZFdTZeW9PamAHWezdriO5qqH4LiheeE7KWHrChJMIlSOGcS2wFRpbPJ4JN6CpRkL4W
 f+DUeK3vDCf8ueWidaffv0/HcdbO7QmIgP0Lgoot/jMkIvRx5CUY93ULl+1cN2/jLAuFF4b0wua
 ZXMNMcnV9wO8l7wtDKGxMtf9jHf9IzINc2TnF5aM2rgOaTV59MVSmQT1+gRw4i5iT+yFSVYimRS
 40maKLEfSmmZimo3ImDcK5b0XNU8D33iaQgc8uLBeWqhGOqk6hECGMaX7Ts1VRigMGUeARr5C6N
 MM9vsmbBKlcIrS5IHby7n2ANbklGoCDtrwCEfUgMhgUpSnW5ofyW0TQmiiH8wP44FGDbMbvASxy
 +zV3dHIzly24VNUgFdYi+Grgvlhi2OmjECzEmngnKYi2xE3cEIPdqmRvhoirjIuj+lmxlanGBdK
 pwyMRbUyIELaKy4VVvtsXaG6lAWEjIw/IG7Vo4s3/ejKiFXK854WzudNjVilotBBMt568iqTDjF
 0LLG62DlQEfJ/HERcyGUpjXZQfpyoa1IrjoLHaKIaYz4CAw8HLwjqzSJiPmTUTQGdGp3oOJ3khl
 cni0ET+grLEiezlp0EQzMN5H8NHUH5qsweLDZCm/TARg3aK+wO75BlYVmlcPX+jzqxmyKN2iHX1
 HEuvWaBAPxn7IPrISRKjXKKb5o8UTdX0aVQZUyM+OLHwqAbrxJZyyPIe8ZEbt/LK8
X-Received: by 2002:a05:690e:4808:b0:67d:b5cd:d97b with SMTP id
 956f58d0204a3-680a43c4852mr822223d50.45.1797452240463; 
 Wed, 16 Dec 2026 12:17:20 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680aa6071e2sm989085d50.14.2026.12.16.12.17.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:19 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:19 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:12 -0500
Subject: [PATCH v7 5/8] drm/amdgpu: queue the devcoredump worker once the
 recovery is done
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-5-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=13623; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=1ogD77Bea+WZjzuoPyNgJeMoNf0SJL2DnMSB0yusSxg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh4x+SM9L27hdlNT+a9Lzphd+yPe1sj0X+2fbjrLI
 6+bMWeXdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApnrpGkaGJYmpVy8+SE37Zqe1hXPRDXmfiS76p5VXe6vMPKvtfkzXgOGfzpTazot
 8a1YI8eZPcarYX3H6jG/xn6R59QdlBXb/d9vPDQA=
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_coredump() is called from the job timeout handler before soft
recovery, queue reset and full reset are tried, and it queues the worker
that formats the coredump right away. Since commit 7b15fc2d1f1a
("drm/amdgpu: dump job ibs in the devcoredump") that worker reads the
IBs of the hung job from the GPU, so it reads them while the GPU is
being recovered.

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
result of the reset while still holding the reset domain lock, rather
than after dropping it, so that a worker taking that lock to read the
GPU sees it, and don't read VRAM if the last reset failed or a RAS
error is pending. PCIe error recovery takes the same lock but never
recorded its result: record the failure of amdgpu_pci_slot_reset(), and
clear the result once amdgpu_pci_resume() has brought the GPU back.

At teardown, don't format a coredump that was never queued, since it
was captured by a reset that may still be running. Free it instead,
after flushing the worker. drm_dev_unplug() runs before
amdgpu_coredump_fini(), so don't capture or queue a coredump once the
device is unplugged.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 92 ++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       | 20 +++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          | 20 ++++--
 4 files changed, 111 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 5dbc20985a00..caa327d04891 100644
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
@@ -242,6 +245,13 @@ static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
 		le32_to_cpus(&buf[i]);
 }
 
+/* Not if the last reset failed, or RAS recovery has yet to reset the GPU. */
+static bool amdgpu_devcoredump_can_read_vram(struct amdgpu_device *adev)
+{
+	return !atomic_read(&adev->reset_domain->reset_res) &&
+	       !amdgpu_ras_is_err_state(adev, AMDGPU_RAS_BLOCK__ANY);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -345,6 +355,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			bool aborted = false;
 			int idx, pm;
 
+			if (!amdgpu_devcoredump_can_read_vram(bo_adev))
+				break;
+
 			/* The aperture path doesn't check for unplug itself. */
 			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
 				break;
@@ -636,10 +649,16 @@ static void amdgpu_devcoredump_free(void *data)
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
@@ -649,7 +668,7 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	coredump->formatted = kvzalloc(coredump->formatted_size, GFP_KERNEL);
 	if (!coredump->formatted) {
 		amdgpu_devcoredump_free(coredump);
-		goto end;
+		return;
 	}
 
 	amdgpu_devcoredump_format(coredump->formatted, coredump->formatted_size, coredump);
@@ -659,9 +678,6 @@ static void amdgpu_devcoredump_deferred_work(struct work_struct *work)
 	 */
 	dev_coredumpm(coredump->adev->dev, THIS_MODULE, coredump, 0, GFP_NOWAIT,
 		      amdgpu_devcoredump_read, amdgpu_devcoredump_free);
-
-end:
-	adev->coredump = NULL;
 }
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
@@ -673,18 +689,29 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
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
@@ -757,13 +784,35 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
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
@@ -774,8 +823,23 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
 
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
 
 /**
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 7e941423a456..39c5ecdb170c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -70,6 +70,7 @@ struct amdgpu_coredump_info {
 
 void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job);
+void amdgpu_coredump_queue(struct amdgpu_device *adev);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
 void amdgpu_coredump_fini(struct amdgpu_device *adev);
 void amdgpu_coredump_suspend(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 1a004d50cede..9894a5405825 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5869,6 +5869,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	struct list_head device_list;
 	bool job_signaled = false;
 	struct amdgpu_hive_info *hive = NULL;
+	struct amdgpu_device *tmp_adev;
 	int r = 0;
 	bool need_emergency_restart = false;
 	/* save the pasid here as the job may be freed before the end of the reset */
@@ -5921,8 +5922,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 
 	if (!amdgpu_sriov_vf(adev)) {
 		r = amdgpu_device_health_check(&device_list);
-		if (r)
+		if (r) {
+			atomic_set(&adev->reset_domain->reset_res, r);
 			goto end_reset;
+		}
 	}
 
 	/* Cannot be called after locking reset domain */
@@ -5964,9 +5967,18 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	/*
+	 * The coredump worker doesn't read the GPU if the reset failed. Record
+	 * the result before dropping the lock, which the worker takes to read.
+	 */
+	atomic_set(&adev->reset_domain->reset_res, r);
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
@@ -5975,8 +5987,6 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		dev_info(adev->dev, "GPU reset end with ret = %d\n", r);
 
-	atomic_set(&adev->reset_domain->reset_res, r);
-
 	if (!r) {
 		struct amdgpu_task_info *ti = NULL;
 
@@ -6522,6 +6532,8 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 			list_for_each_entry(tmp_adev, &device_list, reset_list)
 				amdgpu_device_unset_mp1_state(tmp_adev);
 		}
+		/* Keep the coredump worker from reading the GPU. */
+		atomic_set(&adev->reset_domain->reset_res, r);
 		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 		adev->pcie_reset_ctx.reset_prepared = false;
 	}
@@ -6574,6 +6586,8 @@ void amdgpu_pci_resume(struct pci_dev *pdev)
 	}
 	amdgpu_device_sched_resume(&device_list, NULL, NULL);
 	amdgpu_device_gpu_resume(adev, &device_list, false);
+	/* Clear a failure an earlier reset recorded. */
+	atomic_set(&adev->reset_domain->reset_res, 0);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	adev->pcie_reset_ctx.reset_prepared = false;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..2991bff6a6da 100644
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
@@ -75,9 +75,12 @@ static void amdgpu_job_core_dump(struct amdgpu_device *adev,
 		device_list_handle = &device_list;
 	}
 
-	/* Do the coredump for each device */
-	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
-		amdgpu_job_do_core_dump(tmp_adev, job);
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
+		if (queue)
+			amdgpu_coredump_queue(tmp_adev);
+		else
+			amdgpu_job_do_core_dump(tmp_adev, job);
+	}
 
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
@@ -109,7 +112,7 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	 * before job timeout
 	 */
 	if (!amdgpu_sriov_vf(adev))
-		amdgpu_job_core_dump(adev, job);
+		amdgpu_job_core_dump(adev, job, false);
 
 	if (amdgpu_gpu_recovery &&
 	    amdgpu_ring_is_reset_type_supported(ring, AMDGPU_RESET_TYPE_SOFT_RECOVERY) &&
@@ -190,6 +193,13 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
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

