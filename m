Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF9260A3807
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpfQQjjI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0523C112BF8;
	Wed, 16 Dec 2026 20:17:29 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3253710EEBF
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:20 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b4c2da74c0so23643587b3.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452239; x=1798057039; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sghDm/3GwmYbwnsmrI0VCxTGfvofbCvjdzicoLSw6Cg=;
 b=rpfQQjjI7hUKfyfVOD/DBoViCYdCm9xpXUywRXlM7t69BTzOIXIuHzgMkln5Y851tk
 NE96ZCvcDrKCiY9FhQxOZijZmPcbnhaFvB9X0sEqgHztw1MRH0QGTICGSKh0OJv/bgIz
 uURNuBUbveYkwnqQDiEvOteSsEmLxsmZVB1hUmPW+tJm2rJ4Vqdwk3JySA5gBWg9YNUM
 lSRMtifTJNC1z4AL0laePffuVi2l9m2QRhxd1cEapdstBksi3YVJ0hx8ZwAAPivFLX2X
 jejbsB12Si/ZpAbpb5c7UIlZI+jP21902xcrvVKvcPZ23tNJLQS97k7t1zlmq5OTgh+U
 51Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452239; x=1798057039;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sghDm/3GwmYbwnsmrI0VCxTGfvofbCvjdzicoLSw6Cg=;
 b=ZT3m+Px/v4FTdjLmbkBy3LXOwmuEPDVdMTZZV/4h2RQ0qCphtnZQ9wmYqtlf6z7e57
 MleIgaRtf9MCnM9p6tLiu5o9ZsjP7pcsB3rcdZ86KdWGGJBj5oBJA/HiAL/gT2fNN4h3
 AKXrInH3vmnRGRh0HKcf2Y0q/dTjJr8xauxmauGCy9fAzrkU6suGxfQvBpdOJiWQkXcs
 ElsTeAnFrjfeXpWycaSDYbD9gTpLZpNHY8iMnwFZWhl0F4HleU+fE1MelXsRQoIFky/N
 g4tSBFfAt7rWJBuqWNyfyAsQh6X+Hc8H44flshYMc912Nq8UnMMxO0NJnXdXECmnr4fo
 2tLQ==
X-Gm-Message-State: AB4q+uGdDYTiRz6xqbN2qYq+ush93JFPa+v/pJifzjSgalzgykMK0j6y
 //3SuZ88qFZEY6z1/aE/031Mhd1z57HgmJDawQq4B8xU2My+Ckn1/hKp
X-Gm-Gg: AZFdTZeYaBwaBn+RWrVInUj9EefnMt/CdNLv86GWIArtmvj+ZHsg9rPHN/jM0lKkGK0
 eD3VxV3Y35qRTgTBItWxfL5L82xsgKnp66zDxIoDFhZ9wssOerMeg+oQHGYov298rpTIoxDKKpZ
 62Tv0KrWNNmyOWVOWMyu49V3BYGp0YTbyemx/Ennf+aQzoDqHtd53McsEOUEB6u5F4rQtm3Ygt/
 ET6ez7cMfaDlNfz+T8XCs51s2jCO4Os5mlU9pn8nlY58leVWcQng07tNZbKuPhfFulfUjVmqXxW
 P5mBurWwOTxOGj7UJlYd8iSctMpFfF+YJAFY+Xn+FEhSne/iGbZSE4XaZedNZZMa5GQutKTc+BH
 21Bjx8a4nslRt2zi41MQpCBteK8msPpGcuz37zyCc/Td4jh5yMa+FiL//AofsBcPN3AecQUT3Mu
 Lzu/EKsPbtf4d03R5c65SS/F9xfARIi7CODEU2h6Erm/gD+Xj0bRmE0lBU7dAnfpHa7gJCYiC04
 DVUwFHnA10sR70lGofG3JQTVCAd7FXDNKCUoxois/aihzTCnGxwAtsUAgFSgI/ZM+6MqplkpDDM
 DwFRKbLFoqRe8kJJWo3b4UtxxQ/Kk60psrS7rjNT5hwAv9wmE+tQBAwYPqPGbjj/Wsw3ZHyKXJj
 moY+gtFJw0w9ExJbIkPgEWkdRrsb+dkiPJzL76K4a3XBxqC01upfUui3A48UhPuWBfiFDaun0qK
 8CPmftnAQj
X-Received: by 2002:a05:690c:6812:b0:8b7:b238:8e9d with SMTP id
 00721157ae682-8b7bf28cb81mr12101367b3.34.1797452238946; 
 Wed, 16 Dec 2026 12:17:18 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482551sm29329387b3.38.2026.12.16.12.17.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:18 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:16 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:11 -0500
Subject: [PATCH v7 4/8] drm/amdgpu: don't read VRAM of a powered down
 device for the devcoredump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-4-e74b556769ce@gmail.com>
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
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6806; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0rx83bHsZx2INtkennM2hE4YEN+iYrrpeZ/L3m4S4TU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh5ZeteMOV+++uuFRK39ATdKnM5M6fup++JQ30vdP
 xvLD2QZdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApvqLH8Nfic3F27fymSS9/GIq4Vsi4n698VTgtpy3zCvWRIcaqIvZMjLc++fSuUN
 Dq+f49ZKaDyxPl+Q++SBqV70k59jGB3uTf03mBAA=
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

Nothing holds a runtime PM reference while the devcoredump worker reads
VRAM, so the device can be runtime suspended under the worker, which
runs after the hung job's fence has signaled. Nothing keeps system
suspend from powering it down under the worker either. A failed resume
also leaves no_hw_access set without unplugging the device; the MM_DATA
path checks it, the aperture path doesn't.

Don't read VRAM once no_hw_access is set. Read only if the device is
runtime active, holding a reference meanwhile; pm_runtime_get_if_active()
always fails without CONFIG_PM, where nothing can suspend the device.

System suspend disables runtime PM only after amdgpu_device_suspend()
has suspended the IPs, so the reference doesn't cover it. The worker
holds a new lock while it reads the VRAM of a device and checks
in_suspend under it, and amdgpu_device_suspend() takes and drops that
lock after setting in_suspend, so no read is in flight once the IPs are
suspended, and none starts until the device has resumed.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 60 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  1 +
 4 files changed, 62 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 9d7fa1aa63a0..7ec1addffede 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -939,6 +939,8 @@ struct amdgpu_device {
 #ifdef CONFIG_DEV_COREDUMP
 	struct amdgpu_coredump_info	*coredump;
 	struct work_struct		coredump_work;
+	/* Held by the coredump worker while it reads this device's VRAM. */
+	struct mutex			coredump_vram_lock;
 #endif
 
 	struct mutex			benchmark_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 539607a51ad6..5dbc20985a00 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -23,6 +23,7 @@
  */
 
 #include <linux/devcoredump.h>
+#include <linux/pm_runtime.h>
 #include <linux/utsname.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
@@ -41,6 +42,9 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
 {
 }
+void amdgpu_coredump_suspend(struct amdgpu_device *adev)
+{
+}
 #else
 
 #define AMDGPU_CORE_DUMP_SIZE_MAX (256 * 1024 * 1024)
@@ -338,12 +342,40 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			struct amdgpu_device *bo_adev =
 				amdgpu_ttm_adev(abo->tbo.bdev);
 			struct amdgpu_res_cursor cursor;
-			int idx;
+			bool aborted = false;
+			int idx, pm;
 
 			/* The aperture path doesn't check for unplug itself. */
 			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
 				break;
 
+			/*
+			 * A failed resume sets no_hw_access without
+			 * unplugging the device.
+			 */
+			if (bo_adev->no_hw_access) {
+				drm_dev_exit(idx);
+				break;
+			}
+
+			/*
+			 * Without CONFIG_PM this always returns -EINVAL. With
+			 * it, -EINVAL means system suspend has disabled runtime
+			 * PM.
+			 */
+			pm = pm_runtime_get_if_active(bo_adev->dev);
+			if (!pm || (pm < 0 && IS_ENABLED(CONFIG_PM))) {
+				drm_dev_exit(idx);
+				break;
+			}
+
+			/*
+			 * The PM reference doesn't cover system suspend, which
+			 * disables runtime PM only after the IPs are suspended.
+			 * amdgpu_coredump_suspend() waits for the reads
+			 * instead.
+			 */
+			mutex_lock(&bo_adev->coredump_vram_lock);
 			off = 0;
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
@@ -355,15 +387,23 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				 */
 				u64 len = min_t(u64, cursor.size, SZ_4K);
 
+				if (READ_ONCE(bo_adev->in_suspend)) {
+					aborted = true;
+					break;
+				}
+
 				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
 							     &ib_content[off], len);
 				off += len / 4;
 				amdgpu_res_next(&cursor, len);
 				cond_resched();
 			}
+			mutex_unlock(&bo_adev->coredump_vram_lock);
 
+			if (pm > 0)
+				pm_runtime_put_autosuspend(bo_adev->dev);
 			drm_dev_exit(idx);
-			emit_content = true;
+			emit_content = !aborted;
 			break;
 		}
 		case TTM_PL_SYSTEM:
@@ -729,6 +769,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 	INIT_WORK(&adev->coredump_work, amdgpu_devcoredump_deferred_work);
+	mutex_init(&adev->coredump_vram_lock);
 }
 
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
@@ -736,4 +777,19 @@ void amdgpu_coredump_fini(struct amdgpu_device *adev)
 	/* Finish deferred coredump formatting before HW/IP teardown. */
 	flush_work(&adev->coredump_work);
 }
+
+/**
+ * amdgpu_coredump_suspend - wait for the coredump worker to stop reading VRAM
+ * @adev: amdgpu device pointer
+ *
+ * Called by amdgpu_device_suspend() once adev->in_suspend is set. The worker
+ * checks that flag with adev->coredump_vram_lock held before each read of the
+ * VRAM of @adev, so once the lock has been taken here, it doesn't read the
+ * VRAM again until the device has resumed.
+ */
+void amdgpu_coredump_suspend(struct amdgpu_device *adev)
+{
+	mutex_lock(&adev->coredump_vram_lock);
+	mutex_unlock(&adev->coredump_vram_lock);
+}
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..7e941423a456 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -72,4 +72,5 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
 void amdgpu_coredump_fini(struct amdgpu_device *adev);
+void amdgpu_coredump_suspend(struct amdgpu_device *adev);
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index ba41776184dd..1a004d50cede 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4671,6 +4671,7 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
 	amdgpu_vm_flush_entities(adev);
 
 	adev->in_suspend = true;
+	amdgpu_coredump_suspend(adev);
 
 	if (amdgpu_sriov_vf(adev)) {
 		if (!adev->in_runpm)

-- 
2.56.1

