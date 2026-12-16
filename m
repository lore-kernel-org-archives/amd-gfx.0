Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11394606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toxlg9J/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6122112D9D;
	Thu, 17 Dec 2026 08:06:05 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A315610E40E
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:18:12 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-ce1a6b24b52so1142418a12.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797434292; x=1798039092; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J3RxVLj4QkOpwvNrj+sntnGmOLlSyDZoxHltaUpkWGM=;
 b=toxlg9J/YrqQibH3VO9wlRHDF2LoO+y+fgOe+oz+aq7wT7CRSrg96KZFJrhmQZTDOJ
 f5h4Dq52bHYsyxe7IxDAUQ8XlB4WZRrnzqVCvkknVaqYhL5D+eiT8t0N51xBnohAfGP8
 2n/9241ZJiJtMHi4EzRwQxWu2aj5MUMu0J9rERoRULVYMZ5cOlstAGURiboy5E+Ssvkt
 p9fxfIiNS0fD3oAiF8sFGkpGDv5+rDW6zFl4gjpEfa9OzHWEBqQnTnlulkGl/BIsWA9H
 dHjPe4VotnZucVcd+u7OfPZhsbL500w3OiexYsnaXV27i1Mx73CxLr+ul8jOr+lxw2jU
 gbtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434292; x=1798039092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J3RxVLj4QkOpwvNrj+sntnGmOLlSyDZoxHltaUpkWGM=;
 b=2Dd0N6IsskupZ6X18B7ZgKXyj7jTSYejua01BmVxc+u/tpnladjz4Coeo7WFd66n7L
 AXMEdyMpbV5ugXBSQYTpLvMvB1UoUUN0xzNRAkxqUS45Z/YwrHzJxMYgWphZX4l3Mbwc
 Wm1fg18OfX+IeUPSMPfqyR33lOaS//piqteSBsONOODWeV7dFFsjRXB1eBK3zD4wxJ73
 QCWj6/EyD8S4/SL56GlKP96354NZEuvGBXJbhKd64gpIMCrpJvvS5ZBxo6/eHl40fGqR
 QzCchOrJMtHZ06dTH3urtrpxFZvzmXKuRz7AeymCTQ/ewNnvDKAb8jbHQUiRB58maOnp
 +zvQ==
X-Gm-Message-State: AB4q+uHzX+An6/ZKHQjrHuG03ysaI9MCFQEv9Fjr/W3uGcRlBpUMECbt
 PxdX7TaUDRplbx2mQnEX92UQInfw05MhRZCdCfR/Bu+7THFH5HZMjlA/
X-Gm-Gg: AZFdTZdGj9ogLqO7K2FtJ9RkhMpRTS6N0PrLsfk302IZoYSkGm/qCqrUg979jVUAmOf
 SyxYgKszk8UTqTr6w2QX4xpkIGHpVYN+cgs00d3z6rE2bcB1LzqVHtLlQEE8FokZrhpR++pxgtQ
 Wzl2Ss2WkWHrH3vNFrsUyPDhLh+OIyYTDnHSy4JFQUZ3O8uMeulx3sQJ/xY7HkezpuluK/NSHH+
 IKuRpdsodHhJQsPyX4xUyz9PVQzFtm6Sk1i1NgL/eKFsjodi2e776HtBNmYEIHHuoR1qSsRUE2I
 2nN1GL4J8BxRjyAbPwit3T6l7x2WFP7DADni8UfudYjBHwoSz2EJ03KxKm0bj01btYJWQmFfA0s
 OI+7cRsVU1FzH33QSrEScdLC6FGGGv/pefzfZrHxnGJOGm7u5kcGBQzj2SQTRNtWpDHZCHCwHwf
 i34GynvnXKzbCM5FeikasHyYOmzk6uwHgdBTGfCza1fhODKfClco61O+EB0t67Z/ViEzjLCErGq
 RsLDokoUTY1AH4PpzoKW64OYrUhMbYkCUcQH8UMFVkkh4xVRT7sID6aNmzm8PdWuFWXVSSz7Up4
 XaEipo3qkwg2kqXeHHkyZVW6KPcg56cwxhkHxdlb5xecM8v7SwZTXWfp/qCe7rZjLUt7y1igpxk
 N2jlobeJXTJqi6DQO8gGwLboQgjq9D09gUZg=
X-Received: by 2002:a05:6a20:a10c:b0:425:32e2:3572 with SMTP id
 adf61e73a8af0-4282fb04ac3mr3403969637.21.1797434291971; 
 Wed, 16 Dec 2026 07:18:11 -0800 (PST)
Received: from ubuntu ([110.9.142.4]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:18:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/amdgpu: remove unused doorbell_ida
Date: Thu, 17 Dec 2026 00:17:57 +0900
Message-ID: <20261216151801.418652-2-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151801.418652-1-ekffu200098@gmail.com>
References: <20261216151801.418652-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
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

Since commit 664c3b03f9ca ("drm/amdgpu: cleanup MES process level
doorbells") and commit 2105a15a2046 ("drm/amdgpu: use doorbell mgr for kfd
process doorbells"), doorbell_ida and max_doorbell_slices in struct
amdgpu_mes and struct kfd_dev are unused.

So remove them.

No functional change.

Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 3 ---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 3 ---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
 4 files changed, 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
index 9ff3c1dd4842..f9379029d9a1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -144,7 +144,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 
 	adev->mes.adev = adev;
 
-	ida_init(&adev->mes.doorbell_ida);
 	spin_lock_init(&adev->mes.queue_id_lock);
 	mutex_init(&adev->mes.mutex_hidden);
 	mutex_init(&adev->mes.dbgext_lock);
@@ -302,7 +301,6 @@ int amdgpu_mes_init(struct amdgpu_device *adev)
 				      &adev->mes.hung_queue_db_array_gpu_addr,
 				      &adev->mes.hung_queue_db_array_cpu_addr);
 
-	ida_destroy(&adev->mes.doorbell_ida);
 	mutex_destroy(&adev->mes.mutex_hidden);
 	return r;
 }
@@ -338,7 +336,6 @@ void amdgpu_mes_fini(struct amdgpu_device *adev)
 	if (adev->mes.use_rs64mem)
 		amdgpu_mes_rs64mem_fini(&adev->mes);
 
-	ida_destroy(&adev->mes.doorbell_ida);
 	mutex_destroy(&adev->mes.mutex_hidden);
 	mutex_destroy(&adev->mes.dbgext_lock);
 	mutex_destroy(&adev->mes.dbgext_drain_lock);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index b29633ede051..d87315f6a153 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -79,8 +79,6 @@ struct amdgpu_mes {
 
 	struct mutex                    mutex_hidden;
 
-	struct ida                      doorbell_ida;
-
 	spinlock_t                      queue_id_lock;
 
 	uint32_t			sched_version;
@@ -89,7 +87,6 @@ struct amdgpu_mes {
 	bool                            enable_legacy_queue_map;
 
 	uint32_t                        total_max_queue;
-	uint32_t                        max_doorbell_slices;
 
 	/* GFX11 usermode queue oversubscription notify timer */
 	atomic_t                        userq_hw_queue_count;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 2200f5c7c38d..b418c2f3c65c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -515,7 +515,6 @@ struct kfd_dev *kgd2kfd_probe(struct amdgpu_device *adev, bool vf)
 
 	mutex_init(&kfd->doorbell_mutex);
 
-	ida_init(&kfd->doorbell_ida);
 	atomic_set(&kfd->kfd_processes_count, 0);
 
 	return kfd;
@@ -1008,7 +1007,6 @@ void kgd2kfd_device_fini(struct kfd_dev *kfd)
 		kfd_cleanup_nodes(kfd, kfd->num_nodes);
 		/* Cleanup common/shared resources */
 		kfd_doorbell_fini(kfd);
-		ida_destroy(&kfd->doorbell_ida);
 		kfd_gtt_sa_fini(kfd);
 		amdgpu_amdkfd_free_kernel_mem(kfd->adev, &kfd->gtt_mem);
 		mutex_destroy(&kfd->profiler_lock);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4950a8b9d162..59a67a35870f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -371,9 +371,6 @@ struct kfd_dev {
 	/* Compute Profile ref. count */
 	atomic_t compute_profile;
 
-	struct ida doorbell_ida;
-	unsigned int max_doorbell_slices;
-
 	int noretry;
 
 	struct kfd_node *nodes[MAX_KFD_NODES];
-- 
2.53.0

