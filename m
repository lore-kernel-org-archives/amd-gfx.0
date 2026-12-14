Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC09F606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZifsPWfp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3374D10F847;
	Mon, 14 Dec 2026 17:06:05 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85EE110F84E
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:57 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b5c0d8a835so30139087b3.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797267956; x=1797872756; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QR7I13hvU8Nd2d5Rd/KqAfGYCEDOcMpU6tGA736aPg4=;
 b=ZifsPWfprS5tiAQDq/x+RElnK1Afbi5M3pr4RRO1V2ctsVllQsL53vJ2eAxp81TvIN
 nhDUwKWo5zoFZ6Ca8jKrrEp53iQSb0dcB7hHeKEcef358g7Aj9jn4JrJCEMVhlZXkfah
 7DwIQJ3xrz774w9NbPin3FIRIVI6sxbDFgeTdoZdP7fqx3qzoKd6dQZzDDrKCtmcFr+N
 LmUWN9dC6yEo0IPZAd3bMzTRlC7Xq+4w1BLrUP1jBDZRpzi5v64koakuyvO19ZYN5AOE
 FmmLHMgvTbbYPvFvheO1dINf7OkGYgUDn4SWKV5rvlSDn2mXk8h1TOXpsUEbXzOrdSOK
 nO+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797267956; x=1797872756;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QR7I13hvU8Nd2d5Rd/KqAfGYCEDOcMpU6tGA736aPg4=;
 b=ewK18RYjFt/qwAj/Alg/yf49+zd52UqloMmj5HxQkfURCeGcL2hgEVhVq9RZbksIEE
 o4qojy0EYZ3CJIEnn0+FIBvnAcwovg8bPCN0sbutXF2JAoOt0vC84Y+Q/czAoc36SCwS
 t59XGrJShtzmLOD89eDCWgsNO7ZjCmGpt1Xg6ncVJmx3PMmmEf2a8vD6/ZNTFNRAQD/K
 yvUJFJ/F+sBQF+g8O2vqqny7ZhZwrSFOc8pmMtmSzsktUD6vX/fA3JV3KLxY8aCmG1NK
 AmYljj2nkBJufoV+EXseMoksrj6FBllvWz6ygEpFnLmx+pZfej+mV0C0UVDNqKLoPaT2
 nJzw==
X-Gm-Message-State: AB4q+uFB40t7cuYDvaPNxPcU9YXbr3o74jH4C5KrF05jcBjoVDSzV2ZY
 Z+ZtKZNDKu/Lj4IO5ZpIbjC610YUqT3/jUoYvfC5fW6MCiHIHlYGugV5
X-Gm-Gg: AZFdTZexxgzEaDRrOT+2VCVa6xeYNnEVWgUvd4Dr2u7ygAt9Rvu0aWaDgBnkXe8qGu+
 Vh94k9Y2H/xmMEwKAYGrCU4vmizlguW1r9nH0/BhMc9/tKUo77NI8DP8Ey9nea0+JSUz7mr4ddv
 tmvwqCRjMq1XJlXVCom+SqN0cddS5qcg2RJxJdhB/u+Bnxs+h5i8O1w/ApZNK3rbggowTheJxBN
 XZuZs+VVfJ0vaMlrXa1syXUer7SD0Oojvs0BgXF//YEKFfcpdxDUvYr1pgV89avj+Ti/AJ7DNKC
 zwf0PKJkL7VBYuigTGNvMwI9bXvpn7+URAZPUaXXwmakfE8F2JQg5uvCRtfFfZKqOdXJm2tZifi
 ABMt40jXAOil9P1NTfM9bKRXFoF7lamA/b7+xWTwxDWVfQgnyIghXiSh+xTwf6IKXRbNh26fTln
 pXaWsAzpQ1hdarpo9DSaTQ7kZNmoG0apggDQ2DnVvyo5/1tJPsplKUfstqC09omP+6IXW1twV0c
 AZsxNVgh5htK4cybJd4UYpz5m2aYfvEBTZtdPKUxaE6CHosI2EtGxbpTGh8EH40MGCqfYX/vAtv
 cgqTPqyaAiqjyiikwcAgdxrD08+87mkj0Mk86uH1SNmkXFtPRXN/atwRNxOUt9AJfC1ubky5/Ig
 HkZlDleA/Yb1WpohOEHuAka7uoSn1r+HOLmQQ4GKXSA==
X-Received: by 2002:a05:690c:9990:b0:8b4:c1ef:79a3 with SMTP id
 00721157ae682-8b7727e34b8mr40545677b3.54.1797267956218; 
 Mon, 14 Dec 2026 09:05:56 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b81a3b3sm27846707b3.20.2026.12.14.09.05.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:05:55 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:05:46 -0500
Subject: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4219; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=d4aKSA6+NXdM1UuPBZomlBBy6pBVvTPJHVE4EN1dcYc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF/MKg59Ihm9v8Tk0bVV26Z5B7fbLfr76pWQdgNvU
 PDJmUwfOz6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaADOG/3V+t2yP/2
 y/Jp6pcezV6Z5og8fTj74W/RzoktVbZvf99QeGv9L/Ks4pWDe2uCZVLVxf96rC9uTB35JSrS8q1
 /DdaXg+mRcA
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_coredump() queues the coredump worker right before
amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
reads the IBs from VRAM while the GPU is being reset. Through the CPU
visible aperture that reads the BAR, and writes the HDP invalidate
register, in the middle of the reset, and through MM_INDEX/MM_DATA it
programs registers of a GPU that is being reset. Both trip the lockdep
assertion in amdgpu_device_skip_hw_access(), and a reset that loses
VRAM leaves nothing worth dumping anyway.

Wait for the reset to finish before reading. This has to happen before
the reservations of the VM and the IB BOs are taken, since the reset
can need those, so take and drop the reset domain lock first, and then
only trylock it around the VRAM read, skipping the read if another
reset has started since. Skip it as well if a reset lost VRAM since the
hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 35 ++++++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index ae8cc076b635..02e1b6e2ea6f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -254,6 +254,15 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		return;
 	}
 
+	/*
+	 * amdgpu_coredump() queues this worker right before the recovery from
+	 * the hang starts, so wait for the reset to finish before reading the
+	 * GPU. Do it before locking anything, since the reset can need the
+	 * reservation locks taken below.
+	 */
+	down_read(&adev->reset_domain->sem);
+	up_read(&adev->reset_domain->sem);
+
 	/*
 	 * Lock the VM root PD and every IB BO together in a single drm_exec
 	 * ticket. Reserving the IB BOs one by one while the root PD is held
@@ -323,10 +332,30 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			struct amdgpu_res_cursor cursor;
 			int idx;
 
-			/* The aperture path doesn't check for unplug itself. */
-			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+			/*
+			 * Don't wait for a reset that started since, as it can
+			 * need the reservations held here.
+			 */
+			if (!down_read_trylock(&bo_adev->reset_domain->sem))
 				break;
 
+			/*
+			 * The IB is gone if a reset lost VRAM since the hang.
+			 * The devices of an XGMI hive are reset together, so
+			 * this covers the VRAM of a peer as well.
+			 */
+			if (atomic_read(&adev->vram_lost_counter) !=
+			    coredump->vram_lost_counter) {
+				up_read(&bo_adev->reset_domain->sem);
+				break;
+			}
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx)) {
+				up_read(&bo_adev->reset_domain->sem);
+				break;
+			}
+
 			off = 0;
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
@@ -346,6 +375,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				cond_resched();
 			}
 			drm_dev_exit(idx);
+			up_read(&bo_adev->reset_domain->sem);
 			emit_content = true;
 			break;
 		}
@@ -632,6 +662,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 
 	coredump->skip_vram_check = skip_vram_check;
 	coredump->reset_vram_lost = vram_lost;
+	coredump->vram_lost_counter = atomic_read(&adev->vram_lost_counter);
 
 	if (job && job->pasid) {
 		struct amdgpu_task_info *ti;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..93271434d301 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -50,6 +50,7 @@ struct amdgpu_coredump_info {
 
 	bool                            skip_vram_check;
 	bool                            reset_vram_lost;
+	int				vram_lost_counter;
 	struct amdgpu_ring              *ring;
 
 	struct amdgpu_coredump_ring	*rings;

-- 
2.56.1

