Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFAE60A260B
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N06u+4Q5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CCA410FC5E;
	Tue, 22 Dec 2026 20:20:55 +0000 (UTC)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com
 [209.85.128.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C8D610FC5E
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:49 +0000 (UTC)
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-8b5f67966adso10060737b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970848; x=1798575648; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jILNGTegPoJ+pQ2Rqd1YwYtY7GjAfOCxLlXwJjxTgQA=;
 b=N06u+4Q5czwmCqbErmgPiD0aTi3UqiS3zrlQNpwVN/dgcTRaUtLSxT8p+cHmL3Lt2e
 IxCSAkoyHh3OxGKBiX3V24vAamSH2ZnE67fLzSxRkYCngIthkARe317+23iUtxYSW6WD
 RWzuVciBvdeiBQjNzfM3r2MEWbgrRBGI9W7BA/G+oQflSIZCSTM417ngkorQoExn/HB1
 +4MKd/Tix5ro/okDUr+pfnlgVmyoErWmo9XE13nxL4k8NrLMD8/wYDwLlUos2CUz+8GK
 yuGcq8JoVbZCs++l1g4wDYllIujRkhJ2RybEMBidEnGlF7ZEV604/AjCfoYW/9dlFxYR
 pitQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970848; x=1798575648;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jILNGTegPoJ+pQ2Rqd1YwYtY7GjAfOCxLlXwJjxTgQA=;
 b=QByf+5t0LqeEuobem9gPCoXHHF7odb2YGaPudrHkRri16n0JzgEmDwHOG+KIGcVbEV
 faH7G5hrHyuAv1gvX3zKgmsW4x3b8Mc3JParMZN8yUvDFYBFUQnSQOQVjFLkts/knOzC
 xINgxSLfOEQTlG0zqkN9z6gAs5tgZGB1cSB45T5ZUHDn/wWx/oL2eiQ/8N8C8yAhQEO/
 rJXJX2LElcJ6PTyLNyxBQU7j4+1pRK/HUBcsNPJKQQCPh1SFgrZRtY8tJ1QpeW4ZEUAa
 objpb4Dry0R6gKcOhWzIvXH6C/bqe+xaM8kBNOciiYq0iwkfEq3sgP53p4HECyUnAwa2
 27NA==
X-Forwarded-Encrypted: i=1;
 AL+hErHV8XBs7YfGyJ3iFLJq/Mu2uu+Iw4lujt8DP6GpwVL4VRJSzWMfTTzpOJPAIv+/EE0cTNFB9vtC@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH1IVUzHyB9n3oXARDYiFADdhW24gatWe/+4J/8uQf1Z1jKQazp
 6eOLxJBflvjY/UiFh4bv7LXs4hYyHSthYThdxOqnDQbvi+mVCr4xyKntHb6ZDHom
X-Gm-Gg: AZFdTZdzWIoiP+wkvTCFVXzZ6FJ6+5/ezthXZPDnfPMY/kAFfAXL47EG3bKhfmNhVPz
 6vu9A3kfObD0G2zoXOLAPWLv9YeiLMwvFb1mDKB+Lu59wkCU0b7KP7drO9dXxtyyam/COqIFNl7
 8am5w0V1/lW1nu/LHRzrobbOO7Y4+QoMZVIfbpjTbAAKwW+114hIIa6bdWot+PnfHMyhLLlAcVs
 DULnYO+ZFe9mgfUSYxU2IGrXr9TXut3SQP5lC8JmdDNCQToxVqYjK8zz2brt4tl/wXTb4wHwFyG
 ArrxDrYn70mvk/i6+0c94aaNV+r1HilkEYAvw8qXZWyjsaVxVa1i8NdJMdQa2C1ZP+zgk/1Rfxn
 fzw3VWBBetJxHtBiSUitE79lGACWTbZwGKMPsqQuZ8QVHin0k/6aO8xnI5KXepRjeS6PvFbNpV8
 jiSLU6kBKftNXM+V0J4Djwfgmyy5lTnmIv6MvVvoNOCGsiHh8j2xl8xnDUC3/SRaIA8F/JaRrxo
 8xvW1V4LdrBCENFs2BlZSb2+wrXeTZwebUKaeZGx5o7KMdkfLOynxnhMK8IXRYh6rlLSgO4yyvL
 2sAbh0cLOzXx/FT5ghiCgsDe/rPoQsyhF9gMV4FVM/MFnIKUCduABwA3JIChjEAKK19Azoej0eg
 12CF3mU/eoB3XHlekenpsUDeRnYiLrnoviiNbJ/nfQAMzPE82j/mSuH+0qD9GyNY=
X-Received: by 2002:a05:690c:6f85:b0:8b7:ca68:899b with SMTP id
 00721157ae682-8b9192cf745mr13317957b3.56.1797970847941; 
 Tue, 22 Dec 2026 12:20:47 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2d3fdcesm52126317b3.4.2026.12.22.12.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:47 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:46 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:43 -0500
Subject: [PATCH 2/6] drm/radeon: reset the GPU when a lockup blocks
 suballocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-reset-v1-2-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5100; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=KHoXvu4u1C4jW6Q0CEACcM4O2/InOACHDL9PusZbyQA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs/iW7x00ZTgukNq3edWLZtroXbeRM1BUiI43/L3o
 rVyW9eLdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAplq1j+E3e77sz9I+DTWZnRVfTxovlxeIqdnLWijmt+CW3uTfu1LvMPzP/tfb1Bf
 t9vqK3ePu9zsX1xd/k1r+13C6ectrzzrOEn12AA==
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

When the GPU hangs, the lockup work sets rdev->needs_reset and wakes
the fence queue. A waiter then returns -EDEADLK, and the ioctl that
caught it calls radeon_gpu_reset() after dropping exclusive_lock.

Before the conversion to the drm suballocation helper, radeon_sa_bo_new()
waited with radeon_fence_wait_any(), which returned -EDEADLK this way.
drm_suballoc_new() waits with dma_fence_wait_any_timeout() and
MAX_SCHEDULE_TIMEOUT instead, and that wait never sees needs_reset. A
hang that fills the IB pool therefore leaves every CS ioctl blocked
in radeon_ib_get() while holding exclusive_lock for reading, and the
GPU is never reset:

  radeon 0000:80:00.0: ring 0 stalled for more than 1049480msec
  radeon 0000:80:00.0: GPU lockup (current fence id 0x00000000000198d1 last fence id 0x00000000000198e1 on ring 0)
  INFO: task tex-miple:rcs0:7878 blocked for more than 368 seconds.
   dma_fence_wait_any_timeout+0x254/0x360
   drm_suballoc_insert+0x610/0x880 [drm_suballoc_helper]
   drm_suballoc_new+0xb4/0x7bc [drm_suballoc_helper]
   radeon_sa_bo_new+0x34/0x84 [radeon]
   radeon_ib_get+0x5c/0x10c [radeon]
   radeon_cs_ioctl+0x1ac/0xa20 [radeon]

Wait with drm_suballoc_insert_timeout() in steps of
RADEON_FENCE_JIFFIES_TIMEOUT, the period of the lockup check, and
return -EDEADLK once needs_reset is set, as before.

Fixes: 254986e324ad ("drm/radeon: Use the drm suballocation manager implementation.")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_ib.c        |  2 +-
 drivers/gpu/drm/radeon/radeon_object.h    |  3 ++-
 drivers/gpu/drm/radeon/radeon_sa.c        | 31 ++++++++++++++++++++++++++-----
 drivers/gpu/drm/radeon/radeon_semaphore.c |  2 +-
 4 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_ib.c b/drivers/gpu/drm/radeon/radeon_ib.c
index 1aa41cc3f991..09e4d8451f49 100644
--- a/drivers/gpu/drm/radeon/radeon_ib.c
+++ b/drivers/gpu/drm/radeon/radeon_ib.c
@@ -63,7 +63,7 @@ int radeon_ib_get(struct radeon_device *rdev, int ring,
 {
 	int r;
 
-	r = radeon_sa_bo_new(&rdev->ring_tmp_bo, &ib->sa_bo, size, 256);
+	r = radeon_sa_bo_new(rdev, &rdev->ring_tmp_bo, &ib->sa_bo, size, 256);
 	if (r) {
 		dev_err(rdev->dev, "failed to get a new IB (%d)\n", r);
 		return r;
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index d7bbb52db546..32b32e74b1dd 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -197,7 +197,8 @@ extern int radeon_sa_bo_manager_start(struct radeon_device *rdev,
 				      struct radeon_sa_manager *sa_manager);
 extern int radeon_sa_bo_manager_suspend(struct radeon_device *rdev,
 					struct radeon_sa_manager *sa_manager);
-extern int radeon_sa_bo_new(struct radeon_sa_manager *sa_manager,
+extern int radeon_sa_bo_new(struct radeon_device *rdev,
+			    struct radeon_sa_manager *sa_manager,
 			    struct drm_suballoc **sa_bo,
 			    unsigned int size, unsigned int align);
 extern void radeon_sa_bo_free(struct drm_suballoc **sa_bo,
diff --git a/drivers/gpu/drm/radeon/radeon_sa.c b/drivers/gpu/drm/radeon/radeon_sa.c
index 22dd8b445685..a4e22c3c0c98 100644
--- a/drivers/gpu/drm/radeon/radeon_sa.c
+++ b/drivers/gpu/drm/radeon/radeon_sa.c
@@ -118,16 +118,37 @@ int radeon_sa_bo_manager_suspend(struct radeon_device *rdev,
 	return r;
 }
 
-int radeon_sa_bo_new(struct radeon_sa_manager *sa_manager,
+int radeon_sa_bo_new(struct radeon_device *rdev,
+		     struct radeon_sa_manager *sa_manager,
 		     struct drm_suballoc **sa_bo,
 		     unsigned int size, unsigned int align)
 {
-	struct drm_suballoc *sa = drm_suballoc_new(&sa_manager->base, size,
-						   GFP_KERNEL, false, align);
+	struct drm_suballoc *sa;
+	int r;
 
-	if (IS_ERR(sa)) {
-		*sa_bo = NULL;
+	*sa_bo = NULL;
+
+	sa = drm_suballoc_alloc(GFP_KERNEL);
+	if (IS_ERR(sa))
 		return PTR_ERR(sa);
+
+	/*
+	 * After a GPU lockup the fences of earlier suballocations never
+	 * signal, so wait in steps and give up once the lockup check has
+	 * flagged a reset. The caller then resets the GPU on -EDEADLK.
+	 */
+	do {
+		r = drm_suballoc_insert_timeout(&sa_manager->base, sa, size,
+						false, align,
+						RADEON_FENCE_JIFFIES_TIMEOUT);
+	} while (r == -ETIMEDOUT && !rdev->needs_reset);
+
+	if (r == -ETIMEDOUT)
+		r = -EDEADLK;
+
+	if (r) {
+		drm_suballoc_free(sa, NULL);
+		return r;
 	}
 
 	*sa_bo = sa;
diff --git a/drivers/gpu/drm/radeon/radeon_semaphore.c b/drivers/gpu/drm/radeon/radeon_semaphore.c
index da0a0b28f2b8..743110624d09 100644
--- a/drivers/gpu/drm/radeon/radeon_semaphore.c
+++ b/drivers/gpu/drm/radeon/radeon_semaphore.c
@@ -40,7 +40,7 @@ int radeon_semaphore_create(struct radeon_device *rdev,
 	if (*semaphore == NULL) {
 		return -ENOMEM;
 	}
-	r = radeon_sa_bo_new(&rdev->ring_tmp_bo,
+	r = radeon_sa_bo_new(rdev, &rdev->ring_tmp_bo,
 			     &(*semaphore)->sa_bo, 8, 8);
 	if (r) {
 		kfree(*semaphore);

-- 
2.56.1

