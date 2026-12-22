Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877AE60A2607
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ketWQTLa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D43310FC68;
	Tue, 22 Dec 2026 20:20:54 +0000 (UTC)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com
 [209.85.128.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B80110FC65
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:47 +0000 (UTC)
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-8b7bf894fecso16995397b3.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970846; x=1798575646; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
 b=ketWQTLaIQqTYZtxEK1DTTGVdmdStaRzbqu+spuW2Gd3paJIab3bXzk6grw7bjX8Mf
 dd3SFFxgEt5zdlLoLZMx3wJt94lpvlKuOkqiWL+HyYxnYSzfTbQAWJ8Uujnpd/ESn5dd
 XrNwtU+JITH2v7WqfpToGGbRej4BZ+zEEOj+mmtHSbBIGOoehR3IZEkVcLQ90pQgvAm+
 4RrzeCK75fWtu1Pw0MY7RPl7ayAkrlJQ2Fp52MM3FXsRNS4zgkbHHbjiOvCdD4J9+N97
 OpEEDYxZDOtu20Hc+B3HpRBbUA+Tl+ePVix2y3lTUOdbexN8HPgyCs1q+l7UhZ3SKyTg
 Pk4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970846; x=1798575646;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Lotd7Qst4o0+3cA8mSG/cJjTK2OjIaIIdYgVtWHmvuo=;
 b=WoFl/eL7fdTibFPxiGnN93P4Uvkcjk2OPF2wMfeFuVhfh5d4GZSDF/83E6+RUx2BIs
 pMdbtWTU2947FZ/Z7ew9luZItIPbm9tvoEYsDDfVLPRJVJaorMDGtVHFwiHruDozb9Xg
 xRaRpJp5TnqOklNW9WsdKfT8QK0IQx1aVsv+fp42S/PiJvNqNuO2E9vl+4zHi/dI6UUl
 a7heozbZv4em9G1PAvpGehRQqEErTCCecVMjsjkoHOvcAbh+hvySNuWBCjNgKv5daJ3X
 klarKgwO87gASkPprWxH9lIbf71XlV0hjXZTq/IabzWlHPbzBeIYjq77fWL3It4IX3jH
 BaYg==
X-Forwarded-Encrypted: i=1;
 AL+hErEs+JGJft5Pz4qhak6PLsdq3LfjGmuJVdFiP0/YcLosNb2ejWj+LYwhPcGlgEqTS2nhPeEKy0Iy@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBPxJsys8aFZCySz21/77tcRfNTNS8to5gmVsgqNcWc799PUUY
 UzgD6csTRiOVWnbbG7czb1SdXedtkb0rZmNLtTlNv9XVDBQrihF0A9BS/fDurBJw
X-Gm-Gg: AZFdTZdQ9XStRIkb9Dv5OW3o/XyfBKihOtisZZ/icxiWH5KCZIzvz+zQatE2o3A8KeO
 R5RXIS/0sLHYNmwmOy8CkLtYb+1Jak6qpuWmo483lzEuEP7d1WvjLWFtOyW3s8RJo/ocnHJaZ5z
 bcIoHlndXlsC/7WjJNCB4iou/xRH/zwiomNNBeV/r6ypHN/4xHJnMjRL2c/R4zyHBhKo22eaOuv
 1zQ1fYoIPEbjn/hJJXk60CX2plT7lD/TEg6yV+MMId1ELYr3l7Kudn/zw8RJ6a9iDvT0ti9yw0A
 mSTz2IXl65VQZwRBKFG1S8rb4Do0GXg99sj02Fh8gUB9n4wwhd7cnF9FuATLXYYt6PmWhokFL56
 HaYVvbzPX0jB0dit/VpjeW0/VAtLizUvnhfpRlZokO/vJRjDP2TxKfZ3ZxWuWzjwVd3UBSNLQ4B
 GNlchu7Ky3IRFVknLY0rgc8znyZmxR9MtLLCtxjNHA8r4Zz8rh2+6w1/CiyPPPuDIqNABLtopFw
 mxie5Spzvqk+035UB29bQyW7IOFgcdzQN1+3lk3FW/evD0Bx6Juck5boTJ+shlQPcKck8Yi92v6
 tPgZt5mj+cz9lj1VZwDuAXXd3tJGTt96HczsFEnNSZL7PA0G+pUkyMvFFvH5t7BD+xblrgWMVAm
 GrRHxR6Spopd8x24D1F8mn8X1b6UocoDTU/h/zr+NfuQ/soEOTwq6dfynHZmHnJw=
X-Received: by 2002:a05:690c:450e:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b911a78552mr16215467b3.29.1797970846389; 
 Tue, 22 Dec 2026 12:20:46 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e6d0e23fsm3798632d50.14.2026.12.22.12.20.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:45 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:45 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:42 -0500
Subject: [PATCH 1/6] drm/suballoc: add drm_suballoc_insert_timeout()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-reset-v1-1-7ad648958880@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5672; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=q7jcWpiKTuRjonvfThlJQXSDfPONKOmTY0tRsQZ9Lf0=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs/aWT6hT1vobfTMf9XBIWICrxpn+Rk+n1tu7W6y5
 1vzx9etHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqeYIZfjvs55VusMz/sUkQzEjRw3mE7mTDjxJqGqNKMv6EiH0q+MyI8Pl1TeUBKN
 LXnN6zl+QUfPQY6ILs2Ks/N8Qp2szHsi+0GIBAA==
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

drm_suballoc_insert() waits for the fences of earlier suballocations
with MAX_SCHEDULE_TIMEOUT. A driver whose fences stop signaling when
the GPU hangs, and which only resets the GPU after a waiter has
returned, then blocks forever in the suballocator.

Add drm_suballoc_insert_timeout(), which bounds the total time spent
waiting for fences and returns -ETIMEDOUT when it runs out, so such a
driver can wait in steps and check for a hang in between.
drm_suballoc_insert() calls it with MAX_SCHEDULE_TIMEOUT.

Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/drm_suballoc.c | 57 +++++++++++++++++++++++++++++++++---------
 include/drm/drm_suballoc.h     |  4 +++
 2 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_suballoc.c b/drivers/gpu/drm/drm_suballoc.c
index b74277bbc14b..0e222f4c013d 100644
--- a/drivers/gpu/drm/drm_suballoc.c
+++ b/drivers/gpu/drm/drm_suballoc.c
@@ -320,7 +320,7 @@ struct drm_suballoc *drm_suballoc_alloc(gfp_t gfp)
 EXPORT_SYMBOL(drm_suballoc_alloc);
 
 /**
- * drm_suballoc_insert() - Initialize a suballocation and insert a hole.
+ * drm_suballoc_insert_timeout() - Insert a suballocation, bounding fence waits
  * @sa_manager: pointer to the sa_manager
  * @sa: The struct drm_suballoc.
  * @size: number of bytes we want to suballocate.
@@ -329,16 +329,19 @@ EXPORT_SYMBOL(drm_suballoc_alloc);
  *        non-interruptible context from above layers.
  * @align: Alignment. Must not exceed the default manager alignment.
  *         If @align is zero, then the manager alignment is used.
+ * @timeout: The total time in jiffies to spend waiting for the fences of
+ *           earlier suballocations, or MAX_SCHEDULE_TIMEOUT.
  *
- * Try to make a suballocation on a pre-allocated suballoc object of size @size,
- * which will be rounded up to the alignment specified in specified in
- * drm_suballoc_manager_init().
+ * Like drm_suballoc_insert(), but give up once @timeout has been spent
+ * waiting for fences. If there is no fence to wait for, waiting for another
+ * suballocation to be freed is not bounded by @timeout.
  *
- * Return: zero on success, errno on failure.
+ * Return: zero on success, -ETIMEDOUT if @timeout expired, or another errno
+ * on failure.
  */
-int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
-			struct drm_suballoc *sa, size_t size,
-			bool intr, size_t align)
+int drm_suballoc_insert_timeout(struct drm_suballoc_manager *sa_manager,
+				struct drm_suballoc *sa, size_t size,
+				bool intr, size_t align, long timeout)
 {
 	struct dma_fence *fences[DRM_SUBALLOC_MAX_QUEUES];
 	unsigned int tries[DRM_SUBALLOC_MAX_QUEUES];
@@ -384,12 +387,16 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 
 			spin_unlock(&sa_manager->wq.lock);
 			t = dma_fence_wait_any_timeout(fences, count, intr,
-						       MAX_SCHEDULE_TIMEOUT,
-						       NULL);
+						       timeout, NULL);
 			for (i = 0; i < count; ++i)
 				dma_fence_put(fences[i]);
 
-			r = (t > 0) ? 0 : t;
+			if (t > 0) {
+				timeout = t;
+				r = 0;
+			} else {
+				r = t ?: -ETIMEDOUT;
+			}
 			spin_lock(&sa_manager->wq.lock);
 		} else if (intr) {
 			/* if we have nothing to wait for block */
@@ -409,6 +416,32 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 	sa->manager = NULL;
 	return r;
 }
+EXPORT_SYMBOL(drm_suballoc_insert_timeout);
+
+/**
+ * drm_suballoc_insert() - Initialize a suballocation and insert a hole.
+ * @sa_manager: pointer to the sa_manager
+ * @sa: The struct drm_suballoc.
+ * @size: number of bytes we want to suballocate.
+ * @intr: Whether to perform waits interruptible. This should typically
+ *        always be true, unless the caller needs to propagate a
+ *        non-interruptible context from above layers.
+ * @align: Alignment. Must not exceed the default manager alignment.
+ *         If @align is zero, then the manager alignment is used.
+ *
+ * Try to make a suballocation on a pre-allocated suballoc object of size @size,
+ * which will be rounded up to the alignment specified in
+ * drm_suballoc_manager_init().
+ *
+ * Return: zero on success, errno on failure.
+ */
+int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
+			struct drm_suballoc *sa, size_t size,
+			bool intr, size_t align)
+{
+	return drm_suballoc_insert_timeout(sa_manager, sa, size, intr, align,
+					   MAX_SCHEDULE_TIMEOUT);
+}
 EXPORT_SYMBOL(drm_suballoc_insert);
 
 /**
@@ -426,7 +459,7 @@ EXPORT_SYMBOL(drm_suballoc_insert);
  *         If @align is zero, then the manager alignment is used.
  *
  * Try to make a suballocation of size @size, which will be rounded
- * up to the alignment specified in specified in drm_suballoc_manager_init().
+ * up to the alignment specified in drm_suballoc_manager_init().
  *
  * Return: a new suballocated bo, or an ERR_PTR.
  */
diff --git a/include/drm/drm_suballoc.h b/include/drm/drm_suballoc.h
index 29befdda35d2..f6d873798947 100644
--- a/include/drm/drm_suballoc.h
+++ b/include/drm/drm_suballoc.h
@@ -59,6 +59,10 @@ int drm_suballoc_insert(struct drm_suballoc_manager *sa_manager,
 			struct drm_suballoc *sa, size_t size, bool intr,
 			size_t align);
 
+int drm_suballoc_insert_timeout(struct drm_suballoc_manager *sa_manager,
+				struct drm_suballoc *sa, size_t size,
+				bool intr, size_t align, long timeout);
+
 struct drm_suballoc *
 drm_suballoc_new(struct drm_suballoc_manager *sa_manager, size_t size,
 		 gfp_t gfp, bool intr, size_t align);

-- 
2.56.1

