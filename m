Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A6B606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 10:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4qCmA8U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAE7A10E20A;
	Tue, 15 Dec 2026 10:24:26 +0000 (UTC)
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com
 [209.85.222.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 791B510E20A
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:24:20 +0000 (UTC)
Received: by mail-qk1-f171.google.com with SMTP id
 af79cd13be357-94c71ef500aso41310085a.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 02:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797330259; x=1797935059; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SGjiRI44l1RkHWowv2kx8V4bGtQMTXVThkatwwVwpAA=;
 b=i4qCmA8UKc1e50VlI+Xkt8b6fX8ZnhA5zYq9nGUAQR0YME7uMFQnAhBrUlY3CtRRUF
 tGmdI6hiak5nBmsF7QiU+nSEeYJSyEgIkFEvYcLbaueekAyTJ+rLOZdinq4cmbNy3LOA
 jBgoUy1q1Q2Fe+WsxxoFALwOCjpxfi0FIh5Ef6vW9ZkUzdg+6hbe1hr3md4fJFret/6y
 imOJYsLIJ/woiq3R0R07h/FVGiq6xty4l6l+Nx7zrCgXRXaChZSglUxuZD5vVOWj571B
 A2w9xGqNls2KIG/RIx74f+/IKailw/2aJB/WcOzT4HO540oDdatKQy7+km6pbJM9jER5
 vXdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797330259; x=1797935059;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SGjiRI44l1RkHWowv2kx8V4bGtQMTXVThkatwwVwpAA=;
 b=roEc6/lP1KflAt8Bakae2Xx9Xwj402X6jn2f6JkaEtP1oxdwPstyxWxgQ888u9R/CV
 Fm5PZ/GqZx0LeX8CSIvP562cwijpRwfw6zdiLBCnCxHdnIJkj7xxmakLk79uyC1cZcx4
 pPNtww0Ik1Bdyk2cL7XJt19d0c6GHlCVAqTBYZ8Yh74te2swzx7Lr7/1kuLnX20a6g4G
 x5xsQ5Wl2gxHl60QcbCWAckKnvrFOFBlta8VXk3oldKsQ3Z4vsaTee9O8dLNn0ZIM8Ag
 sPi366DiuWayqWlJlmyqvciqmzGq9vs1FQcZyUUhFSFBqVbh37TkC8Yposiu3MdeWOpR
 Ijxg==
X-Forwarded-Encrypted: i=1;
 AL+hErHlRlbNNblHsvBt6REm1RlXoy3rXRxFIIHIO3xLGNyf3IlzIzXurgYzQ6r5fohNqEGeDQ6aL918@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+/ilB4wRHgygpiDzL5brgpQDa0PcFqxLbu4hWKmqzspiriTX8R
 cTnxUajracqUHHoCOmrN1LUWH+WxTvdki4kXJ0JbB9y0REYRyaYkraUJ
X-Gm-Gg: AZFdTZdKjRet99y3yzsu6QGKUbMrJ0TfI41KKGxBV5W32vN675CIMRDRY1S5bqbCsBj
 nKqj5+/FzbW871ccvRevLDTRWw49Z49ZMRMnhdalLE0L6ub14imGzxdR5OZDt4ZKT0H45ZVbMMk
 lm4QZnTHVaU9ULXWnHKluwaX3QAaMbVNeJ7jTdckcADuuEoHObeoshuA+YpL+5uIbEuEXGiZGFP
 HWshGsNBDB48WPKwxdJJkpgF3QJJTcUUmP1f+apmB+Gt3HsD4JsmwHf34zyNtkKdweeyrPxzQMN
 hewt1x0irQ6Xa2vQgqHCxBwIzrdTQDdHP4tgKHPvX7iYR3IAhOBK9XHMEG51C5g24ufd1kNXIFA
 L6Ubbqd/16pvGqNaqbYGeXer/T8Lq9CcI49rooUO3RaQLd+pktDjRyyINcEk8xTXnzmAO09FoU0
 /Af+24kGGbUYwbNsOEWFqfuHuUtcHILS0mzdfoozTJ0mte7QzZ8uAzVvaetCQIE29oxP1V3bly1
 ZJqyjmmG6VS8qQyLvXGgttAGRQ47XLF6iIiAxARRaY9toj5jjAHZ6o9tHsw/0EbzZd7KeDAGJTV
 xJo77vPyuC/IJ2xrJg7sl2P9koPlmNwSsToNCgQxhJLSW4LQ
X-Received: by 2002:a05:620a:4505:b0:943:e946:8c6d with SMTP id
 af79cd13be357-94b00314657mr1765232585a.72.1797330259328; 
 Tue, 15 Dec 2026 02:24:19 -0800 (PST)
Received: from laptop.fritz.box (munvpn.amd.com. [165.204.72.6])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92426a6afe4sm7467326d6.45.2026.12.15.02.24.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:24:18 -0800 (PST)
From: "=?UTF-8?q?Christian=20K=C3=B6nig?=" <ckoenig.leichtzumerken@gmail.com>
X-Google-Original-From: =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>
To: tvrtko.ursulin@igalia.com,
	zakaria.belkadi@inria.fr
Cc: alexander.deucher@amd.com, amd-gfx@lists.freedesktop.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Subject: [PATCH] drm/amdgpu: fix userptr checks
Date: Tue, 15 Dec 2026 11:24:14 +0100
Message-ID: <20261215102414.1615620-1-christian.koenig@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In most cases we need to check if the BO is an userptr and not if the
mm_struct is available.

Signed-off-by: Christian König <christian.koenig@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index fb518667bcaa..f8b21efe05a3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -239,12 +239,11 @@ static int amdgpu_gem_object_open(struct drm_gem_object *obj,
 	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
 	struct amdgpu_vm *vm = &fpriv->vm;
 	struct amdgpu_bo_va *bo_va;
-	struct mm_struct *mm;
 	struct drm_exec exec;
 	int r = 0;
 
-	mm = amdgpu_ttm_tt_get_usermm(abo->tbo.ttm);
-	if (mm && mm != current->mm)
+	if (amdgpu_ttm_tt_is_userptr(abo->tbo.ttm) &&
+	    current->mm != amdgpu_ttm_tt_get_usermm(abo->tbo.ttm))
 		return -EPERM;
 
 	if (abo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID &&
@@ -386,7 +385,7 @@ static int amdgpu_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_str
 {
 	struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
 
-	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
+	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
 		return -EPERM;
 	if (bo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)
 		return -EPERM;
@@ -656,7 +655,7 @@ int amdgpu_mode_dumb_mmap(struct drm_file *filp,
 		return -ENOENT;
 
 	robj = gem_to_amdgpu_bo(gobj);
-	if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm) ||
+	if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm) ||
 	    (robj->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)) {
 		drm_gem_object_put(gobj);
 		return -EPERM;
@@ -1118,7 +1117,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
 			r = -EINVAL;
 			goto out_exec;
 		}
-		if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm)) {
+		if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm)) {
 			r = -EPERM;
 			goto out_exec;
 		}
-- 
2.43.0

