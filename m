Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D11606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PICQIBTp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DE7B11309B;
	Thu, 17 Dec 2026 13:58:49 +0000 (UTC)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA645112F1E
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 10:47:51 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b541ca85easo10152a91.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 02:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797504471; x=1798109271; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZUrEnr08fkUnl9Dmq7HXqgIII7SeRps6+HiYnkfDI5o=;
 b=PICQIBTpx2TrzSSh078/lRXJrLLq0n/Hc4wXm6hAj6RJ7VymBBscrqk8xs2MZWjWFM
 F4nh+B/wIudb9Azspuh63P2a0lAjk2Fkcdt5HgYfCvdeYAEp4TRVBW3VaDIF6Z7C4/Td
 uoQsewgWI/q7ctFoAsebP+5yOOL5TsyjiJ6RVxAXOr9kUvhxyqpV0uaRCaKhEcKnhvPc
 y/tr5Foxbqyv3PWX/Nam5xcaq6Y0YL1Q/1cE0s/fCHS85mMAs1iQMOPfVixLzOy8L2Tw
 X3fJ5EzGUzaiSaQ21wDPlans+4QpLIX4g9jwtd9U2judGf9/1yqnLH85XT1zp4BTytEl
 eRGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504471; x=1798109271;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZUrEnr08fkUnl9Dmq7HXqgIII7SeRps6+HiYnkfDI5o=;
 b=JQzNI8tHbcM/oShNdUL8PJ3AVfdFpy028Qi0vNSrXjxHpm3BoRhzL7NjA5gkZ9kdxH
 GS0/USY2zHXJuJEfTzW68SyVvS4IrElS1V5i+FHrN0Mqc04FmGQfGrdsnZXbfTpoFaij
 9NUrvUI82Es6w3zTLohfERNvsUrB6BIYRdvw2VNbX+rY8N4FymEu9eAxfBg/wZQadMlE
 6GGpd3boJh20qSiM77pvC7mEvSqAcND728AGS0hyH+wrqjTyV9dNdVZkznekJtVcOKH/
 rILYrsnzxXb5o3SxUOcaikD6r8NfDJN+zrfP3yL9ZejlhANJm6adTlTpv2nNvoOllyWp
 n/gQ==
X-Gm-Message-State: AB4q+uHMZgj6dMkUA9Z1Pda/k/XitJ93jytQqPX8MGqtc7wIx+2oeDvT
 z2cgyLvHbbsRRMiVplZiJ27gbpgMjJ5bTJoWum3rS5Dn+aMwnAQL63Yl
X-Gm-Gg: AZFdTZckaVVzznazEvAsPKqdyxUE7WVI9xGX0f103I7xUSOBD9aK1oWGjSNkn02IT0f
 sO55o50nAwVZ/Rt1x7rDdRZ4Oa+eIwn0/Ghu1UbS4MoH9dp6gNeFFgTwrcu5jfnEj5d+7jDBqD2
 0D/ijcl5wgPwrK7ZHrSiu/Ti5X/9RQmZR1JXJ083srhC73A1qn/DIHfpWzin0pkedVNfE8P/JnV
 HLDHETXVFYZVq6KJ1y4/M54vLoaOKyg+pSS1meIMzDn1TjXC9W52PEq9EtVWuk5gOu9UkT325kx
 7VLWZOlu1KAVtwpe0c1RnVMl+XBzOnDuHAwOJZCClaFXggTbFWit4gq8qIegPHkF4XD1CLlNtlN
 /wY/i0tjsr0zlGrNqP6R4zHtsFX8Q9qYInhomxOA1kkwag2akxd7sbk8VWB338x+4Gu3L/4BUMC
 Mp+wSQRdmALqxCAFFfKIG/1ktBz46GmFq42dAmPA5IdzkyUTXxYvNI9T4MdEWtd+ZX6cQdaRHZJ
 cEQbXt27AsF60jI1ErXD+QGPaCiaDD7HBgkeE8IfkXZpgTYLaGYbyVW4QTFZdUYbiJNvCPR64sL
 YnD5FRli0JZZz0aKP075zIgGxf4322OMknc54/5/ZxVxSz0=
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id
 98e67ed59e1d1-3b96fe7c6e5mr2020345a91.3.1797504471241; 
 Thu, 17 Dec 2026 02:47:51 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm15537209a91.3.2026.12.17.02.47.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:47:51 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 1/2] drm/amdgpu: split eviction fence allocation and
 installation
Date: Thu, 17 Dec 2026 18:47:44 +0800
Message-ID: <20261217104745.583789-2-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217104745.583789-1-wirsbf@gmail.com>
References: <20261217104745.583789-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:58:42 +0000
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

amdgpu_evf_mgr_rearm() allocates the new eviction fence, publishes it on
evf_mgr, and validates each locked BO inside drm_exec before attaching
the fence. To let the userq restore path check userptr MMU notifier
validity and install the new eviction fence atomically under
adev->notifier_lock without allocating memory or sleeping under that
lock, factor allocation into amdgpu_evf_mgr_alloc_fence() and fence
publication/attachment into amdgpu_evf_mgr_install_fence().

Also annotate accesses to evf_mgr->shutdown with WRITE_ONCE()/READ_ONCE()
since shutdown runs without holding uq_mgr->userq_mutex. Keep
amdgpu_evf_mgr_rearm() working for existing callers until userq restore
switches over in the next patch.

Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 .../drm/amd/amdgpu/amdgpu_eviction_fence.c    | 73 ++++++++++++++++---
 .../drm/amd/amdgpu/amdgpu_eviction_fence.h    |  5 ++
 2 files changed, 69 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
index f8652fd..3e891a6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
@@ -90,7 +90,7 @@ amdgpu_eviction_fence_suspend_worker(struct work_struct *work)
 	dma_fence_end_signalling(cookie);
 	dma_fence_put(ev_fence);
 
-	if (!evf_mgr->shutdown)
+	if (!READ_ONCE(evf_mgr->shutdown))
 		schedule_delayed_work(&uq_mgr->resume_work, 0);
 
 	mutex_unlock(&uq_mgr->userq_mutex);
@@ -119,16 +119,24 @@ int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 	return ret;
 }
 
-int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
-			 struct drm_exec *exec)
+/**
+ * amdgpu_evf_mgr_alloc_fence - allocate and initialize a new eviction fence
+ * @evf_mgr: eviction fence manager
+ *
+ * Allocates and initializes an eviction fence without publishing it on
+ * @evf_mgr. Callers that do not hand the returned fence to
+ * amdgpu_evf_mgr_install_fence() must drop it via dma_fence_put().
+ *
+ * Return: pointer to the allocated eviction fence, or NULL on failure.
+ */
+struct amdgpu_eviction_fence *
+amdgpu_evf_mgr_alloc_fence(struct amdgpu_eviction_fence_mgr *evf_mgr)
 {
 	struct amdgpu_eviction_fence *ev_fence;
-	struct drm_gem_object *obj;
 
-	/* Create and initialize a new eviction fence */
 	ev_fence = kzalloc_obj(*ev_fence);
 	if (!ev_fence)
-		return -ENOMEM;
+		return NULL;
 
 	ev_fence->evf_mgr = evf_mgr;
 	get_task_comm(ev_fence->timeline_name, current);
@@ -137,9 +145,56 @@ int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
 			 &ev_fence->lock, evf_mgr->ev_fence_ctx,
 			 atomic_inc_return(&evf_mgr->ev_fence_seq));
 
+	return ev_fence;
+}
+
+/**
+ * amdgpu_evf_mgr_install_fence - publish and attach a preallocated fence
+ * @evf_mgr: eviction fence manager
+ * @exec: drm execution context holding all target BO reservation locks
+ * @ev_fence: preallocated eviction fence from amdgpu_evf_mgr_alloc_fence()
+ *
+ * Replaces @evf_mgr->ev_fence and attaches @ev_fence as a BOOKKEEP fence to
+ * every object locked in @exec. Callers must reserve one fence slot on each
+ * locked object before calling this function, so installation never allocates
+ * memory or sleeps and may be called while holding locks such as
+ * adev->notifier_lock.
+ */
+void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
+				  struct drm_exec *exec,
+				  struct amdgpu_eviction_fence *ev_fence)
+{
+	struct drm_gem_object *obj;
+	struct dma_fence *old;
+
+	old = rcu_dereference_protected(evf_mgr->ev_fence, true);
+	rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
+	dma_fence_put(old);
+
+	drm_exec_for_each_locked_object(exec, obj)
+		dma_resv_add_fence(obj->resv, &ev_fence->base,
+				   DMA_RESV_USAGE_BOOKKEEP);
+}
+
+int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
+			 struct drm_exec *exec)
+{
+	struct amdgpu_eviction_fence *ev_fence;
+	struct drm_gem_object *obj;
+
+	/* Create and initialize a new eviction fence */
+	ev_fence = amdgpu_evf_mgr_alloc_fence(evf_mgr);
+	if (!ev_fence)
+		return -ENOMEM;
+
 	/* Remember it for newly added BOs */
-	dma_fence_put(evf_mgr->ev_fence);
-	evf_mgr->ev_fence = &ev_fence->base;
+	{
+		struct dma_fence *old =
+			rcu_dereference_protected(evf_mgr->ev_fence, true);
+
+		rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
+		dma_fence_put(old);
+	}
 
 	/* And add it to all existing BOs */
 	drm_exec_for_each_locked_object(exec, obj) {
@@ -171,7 +226,7 @@ void amdgpu_evf_mgr_init(struct amdgpu_eviction_fence_mgr *evf_mgr)
 
 void amdgpu_evf_mgr_shutdown(struct amdgpu_eviction_fence_mgr *evf_mgr)
 {
-	evf_mgr->shutdown = true;
+	WRITE_ONCE(evf_mgr->shutdown, true);
 	/* Make sure that the shutdown is visible to the suspend work */
 	flush_work(&evf_mgr->suspend_work);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
index 2a750ad..5828da2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
@@ -58,6 +58,11 @@ amdgpu_evf_mgr_get_fence(struct amdgpu_eviction_fence_mgr *evf_mgr)
 	return ev_fence;
 }
 
+struct amdgpu_eviction_fence *
+amdgpu_evf_mgr_alloc_fence(struct amdgpu_eviction_fence_mgr *evf_mgr);
+void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
+				  struct drm_exec *exec,
+				  struct amdgpu_eviction_fence *ev_fence);
 int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 				struct amdgpu_bo *bo);
 int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
-- 
2.56.1

