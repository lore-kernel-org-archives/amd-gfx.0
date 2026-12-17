Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D486606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z++rJ9B5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0B9D10EFF7;
	Thu, 17 Dec 2026 13:58:43 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7C54112F1F
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 10:47:53 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b541ca85easo10153a91.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 02:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797504473; x=1798109273; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HKxKzJ4hNEfGad8h6TBdTKPqOcfo1qvtKaQ8XhZxnC4=;
 b=z++rJ9B5cQu1Q4ssoS4K4DyUQbLJdcVEkLAASMy67jpK9bOOkeCfTPzINNmM7X89oS
 kmkIhMvpb29vmkeNeY31hz6kjn57I3W/kLXw5iVhMUl3opNpVA7dFyQAc4uByy5xDrs5
 mvlV8TECwB8ovyVq2NAh0vpTavQd/dYaXGSBFD0S9wuEipkQ5DMP4mUmDLm8P8jIXgnK
 A6Wo9vre7aIkAuWmYamAmJqvRw+Quz0yUtC7ID80K9qOZsOOHnyKCv4YpJtOpbEzPeAz
 4rfjWAkxU9bh+m73JAE3h9g8s/a/rRBcPHAirhuZOSFCUwsE5U7p2ehi6yS5t2kH/V02
 rFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504473; x=1798109273;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HKxKzJ4hNEfGad8h6TBdTKPqOcfo1qvtKaQ8XhZxnC4=;
 b=ddBceMg7zEOWzJnjLks6GPF1i+5GKdWTJMU3cnIYurqIB/vAFueOLOSadR9LliMgkj
 8YLuDe5chxtmUspotnJsL6rCmDJn2v4By8zrDUso7TiZhxBiFah9UanyD+kOLQOJm+nB
 gvmqaYclqct9dF1MOhVicnvF07Nm/aF5kaLU7bLwfP6OI3GstB3bd3+wcQtDaOc4NUJW
 ARa25i2qTI0ZbrVs9ZxH0zBCl5Xd7NlwuMYxJYzMvpPE96HhcKkoADncpiQjyk8PXxDR
 iUg0ldVwFQWtUP8mj7TaIqBRaHitHJCmj+2YBomTghA9n3nLISxPLk28T4cIo82WAm2y
 oh0w==
X-Gm-Message-State: AB4q+uEcxYmjL9OHcMRjopH1d9mBA76pbjCwjFIjS0o/ahOap0azz7nf
 Wa3BZMVljrWz+VGmZScZJHAY4V73XBiTgtGqTCVG+7M3lqVsCfmJ12xV
X-Gm-Gg: AZFdTZeGRTvaRMJOZSAY+XVuitRKKox0MSO8sLFnRMZYJLXs883s/lqNJwolizc6otg
 S8Gt4STGNcFy+fUh1W97JwfFEPaaxWKiBAsB8aSSfm97Tnoy9zKO3KKUoHq4Rg21xEKA68OHplE
 VLqXNCze113xhamsLCudbngdOB/vMWPO/ouWquzVRUzXKQhb9HAmWPwSB3856DEl1ktfQ0PUM/K
 8ohp9KHcARpoy6C+GaJxOCFcsJ+MBfstbQ7GIqN1acMG/vDFaIkjgPb+BZe582n5hSgHRY+MVZR
 fyrJAQoi8EAimokXTFMu4+CrecZMGsfaICkJzU5604EdpBFKnimGOJ7Y66tFNfWHjZDdbN8o4PH
 2IOPZJq3ejnTOC+pwI6ntJf3qyTdAsiK8oYOaXBlgTEGfRnggTdP7AOW9R4jHoR+DbBXBwySN/1
 vfEBK65fDhWKv1Vt9mHSb2CaGe7Sr/7IdmhfAlSzzQOgqnrsx0LIjaMFhji6HYLu1Z1QhM7uFRR
 rB1SN8StqriJxGYgAaE/RUwF94IYHmrVhftlPmCEEIt02exDoFgfCaxiRXCpu2jFpW8WNVAczkm
 T3WLORIuT3N2iaYS1PjhUDqYH00Kdw5ZGWDSR3VqFe5gQa8=
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id
 98e67ed59e1d1-3b96ffa7bcamr1915612a91.4.1797504473224; 
 Thu, 17 Dec 2026 02:47:53 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm15537209a91.3.2026.12.17.02.47.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:47:52 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 2/2] drm/amdgpu/userq: revalidate userptr BOs from
 individual VM list on restore
Date: Thu, 17 Dec 2026 18:47:45 +0800
Message-ID: <20261217104745.583789-3-wirsbf@gmail.com>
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

Commit 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
switched the userptr revalidation and page-table fence wait loops in
amdgpu_userq_vm_validate_and_restore_queue() from vm->done to
vm->always_valid.idle. Because userptr BOs use private reservation
objects, they live on vm->individual.*, never vm->always_valid.*.

Fix individual/userptr validation and close the MMU notifier race on
userqueue VM restore:
- Leave userptr BOs off ttm_bo_validate(allowed_domains) in
  amdgpu_userq_bo_validate() and WPTR locking, and clear stale PTEs on
  invalidated userptrs (ignoring KFD-managed userptr BOs whose HMM
  notifiers are managed separately by KFD).
- Walk locked objects in &exec for both DRM userptr revalidation and
  individual last_pt_update waits (skipping always_valid, kernel, and
  unbound/KFD BOs, plus BOs no longer present in the VM).
- Track the validated MMU interval sequence on struct amdgpu_ttm_tt so
  already-valid userptrs avoid redundant HMM faults, key the HMM xarray
  by BO pointer, check xa_store() errors, free hmm_pfns early, and
  handle -EFAULT/-EPERM/-ESRCH (leaving PTEs cleared) and bounded
  -EAGAIN retries cleanly.
- Lock tracked range->bo entries across retry passes, reserve one
  BOOKKEEP fence slot per locked BO prior to acquiring
  adev->notifier_lock, and verify all userptr BOs under
  adev->notifier_lock before installing the eviction fence and calling
  amdgpu_vm_handle_moved(adev, vm, &exec.ticket).

Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 .../drm/amd/amdgpu/amdgpu_eviction_fence.c    |  29 --
 .../drm/amd/amdgpu/amdgpu_eviction_fence.h    |   2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  36 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h       |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 281 +++++++++++++++---
 5 files changed, 287 insertions(+), 67 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
index 3e891a6..e824e02 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
@@ -176,35 +176,6 @@ void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 				   DMA_RESV_USAGE_BOOKKEEP);
 }
 
-int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
-			 struct drm_exec *exec)
-{
-	struct amdgpu_eviction_fence *ev_fence;
-	struct drm_gem_object *obj;
-
-	/* Create and initialize a new eviction fence */
-	ev_fence = amdgpu_evf_mgr_alloc_fence(evf_mgr);
-	if (!ev_fence)
-		return -ENOMEM;
-
-	/* Remember it for newly added BOs */
-	{
-		struct dma_fence *old =
-			rcu_dereference_protected(evf_mgr->ev_fence, true);
-
-		rcu_assign_pointer(evf_mgr->ev_fence, &ev_fence->base);
-		dma_fence_put(old);
-	}
-
-	/* And add it to all existing BOs */
-	drm_exec_for_each_locked_object(exec, obj) {
-		struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
-
-		amdgpu_evf_mgr_attach_fence(evf_mgr, bo);
-	}
-	return 0;
-}
-
 void amdgpu_evf_mgr_detach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 				 struct amdgpu_bo *bo)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
index 5828da2..5335d39 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.h
@@ -65,8 +65,6 @@ void amdgpu_evf_mgr_install_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 				  struct amdgpu_eviction_fence *ev_fence);
 int amdgpu_evf_mgr_attach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 				struct amdgpu_bo *bo);
-int amdgpu_evf_mgr_rearm(struct amdgpu_eviction_fence_mgr *evf_mgr,
-			 struct drm_exec *exec);
 void amdgpu_evf_mgr_detach_fence(struct amdgpu_eviction_fence_mgr *evf_mgr,
 				 struct amdgpu_bo *bo);
 void amdgpu_evf_mgr_init(struct amdgpu_eviction_fence_mgr *evf_mgr);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 642150d..f913832 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -743,6 +743,8 @@ struct amdgpu_ttm_tt {
 	uint64_t		userptr;
 	struct task_struct	*usertask;
 	uint32_t		userflags;
+	unsigned long		notifier_seq;
+	bool			notifier_seq_valid;
 	bool			bound;
 	int32_t			pool_id;
 };
@@ -804,6 +806,32 @@ out_unlock:
 	return r;
 }
 
+/**
+ * amdgpu_ttm_tt_userptr_valid - check if bound userptr pages match CPU mappings
+ * @bo: userptr buffer object to test
+ * @locked: true when caller holds @adev->notifier_lock
+ *
+ * Return: true if @bo has bound userptr pages whose recorded MMU interval
+ * sequence has not been invalidated, false otherwise.
+ */
+bool amdgpu_ttm_tt_userptr_valid(struct amdgpu_bo *bo, bool locked)
+{
+	struct amdgpu_ttm_tt *gtt;
+
+	if (!bo || !bo->tbo.ttm)
+		return false;
+
+	gtt = ttm_to_amdgpu_ttm_tt(bo->tbo.ttm);
+	if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) || !gtt->notifier_seq_valid)
+		return false;
+
+	if (locked)
+		return !mmu_interval_read_retry(&bo->notifier,
+						gtt->notifier_seq);
+
+	return !mmu_interval_check_retry(&bo->notifier, gtt->notifier_seq);
+}
+
 #endif
 
 /*
@@ -815,10 +843,18 @@ out_unlock:
  */
 void amdgpu_ttm_tt_set_user_pages(struct ttm_tt *ttm, struct amdgpu_hmm_range *range)
 {
+	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
 	unsigned long i;
 
 	for (i = 0; i < ttm->num_pages; ++i)
 		ttm->pages[i] = range ? hmm_pfn_to_page(range->hmm_range.hmm_pfns[i]) : NULL;
+
+	if (range) {
+		gtt->notifier_seq = range->hmm_range.notifier_seq;
+		gtt->notifier_seq_valid = true;
+	} else {
+		gtt->notifier_seq_valid = false;
+	}
 }
 
 /*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
index 19b2389..3752d84 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
@@ -214,12 +214,18 @@ uint64_t amdgpu_ttm_domain_start(struct amdgpu_device *adev, uint32_t type);
 #if IS_ENABLED(CONFIG_DRM_AMDGPU_USERPTR)
 int amdgpu_ttm_tt_get_user_pages(struct amdgpu_bo *bo,
 				 struct amdgpu_hmm_range *range);
+bool amdgpu_ttm_tt_userptr_valid(struct amdgpu_bo *bo, bool locked);
 #else
 static inline int amdgpu_ttm_tt_get_user_pages(struct amdgpu_bo *bo,
 					       struct amdgpu_hmm_range *range)
 {
 	return -EPERM;
 }
+
+static inline bool amdgpu_ttm_tt_userptr_valid(struct amdgpu_bo *bo, bool locked)
+{
+	return false;
+}
 #endif
 
 #if IS_ENABLED(CONFIG_HMM_MIRROR)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f..4fbdf5a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1063,6 +1063,8 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
 
 	spin_lock(&vm->individual_lock);
 	while (!list_empty(&vm->individual.needs_update)) {
+		bool is_userptr, clear;
+
 		bo_va = list_first_entry(&vm->individual.needs_update,
 					 struct amdgpu_bo_va,
 					 base.vm_status);
@@ -1076,13 +1078,22 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
 		if (unlikely(ret))
 			return ret;
 
-		amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
-		ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
-		if (ret)
-			return ret;
+		is_userptr = amdgpu_ttm_tt_is_userptr(bo->tbo.ttm);
+		if (!is_userptr) {
+			amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
+			ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
+			if (ret)
+				return ret;
+		}
+
+		clear = false;
+		if (is_userptr)
+			clear = !bo->kfd_bo || !bo->tbo.resource ||
+				bo->tbo.resource->mem_type == TTM_PL_SYSTEM ||
+				READ_ONCE(bo->kfd_bo->invalid);
 
 		/* This moves the bo_va to the idle list */
-		ret = amdgpu_vm_bo_update(adev, bo_va, false);
+		ret = amdgpu_vm_bo_update(adev, bo_va, clear);
 		if (ret)
 			return ret;
 
@@ -1093,6 +1104,80 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
 	return 0;
 }
 
+#define AMDGPU_USERQ_MAX_RESTORE_RETRIES 8
+#define AMDGPU_USERQ_RESTORE_DELAY_MS 1
+#define AMDGPU_USERQ_XA_FETCH XA_MARK_0
+#define AMDGPU_USERQ_XA_FAILED XA_MARK_1
+
+static bool amdgpu_userq_userptrs_valid_locked(struct amdgpu_vm *vm,
+					       struct drm_exec *exec,
+					       struct xarray *xa)
+{
+	struct amdgpu_hmm_range *range;
+	struct drm_gem_object *obj;
+	unsigned long tmp_key;
+
+	dma_resv_assert_held(vm->root.bo->tbo.base.resv);
+
+	xa_for_each(xa, tmp_key, range) {
+		if (xa_get_mark(xa, tmp_key, AMDGPU_USERQ_XA_FAILED))
+			continue;
+		if (!amdgpu_hmm_range_valid(range))
+			return false;
+	}
+
+	drm_exec_for_each_locked_object(exec, obj) {
+		struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
+		struct amdgpu_bo_va *bo_va;
+
+		if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) || bo->kfd_bo)
+			continue;
+		if (xa_load(xa, (unsigned long)bo))
+			continue;
+
+		bo_va = amdgpu_vm_bo_find(vm, bo);
+		if (!bo_va)
+			continue;
+
+		if (!bo->tbo.resource ||
+		    bo->tbo.resource->mem_type != TTM_PL_TT ||
+		    !amdgpu_ttm_tt_userptr_valid(bo, true))
+			return false;
+	}
+
+	return true;
+}
+
+static void amdgpu_userq_unbind_invalid_userptrs(struct amdgpu_device *adev,
+						 struct amdgpu_vm *vm,
+						 struct xarray *xa)
+{
+	struct ttm_operation_ctx ctx = { false, false };
+	struct amdgpu_hmm_range *range;
+	unsigned long tmp_key;
+
+	xa_for_each(xa, tmp_key, range) {
+		struct amdgpu_bo *bo = range->bo;
+		struct amdgpu_bo_va *bo_va;
+
+		if (xa_get_mark(xa, tmp_key, AMDGPU_USERQ_XA_FAILED) ||
+		    amdgpu_hmm_range_valid(range))
+			continue;
+
+		if (bo->tbo.resource &&
+		    bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
+			amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
+			ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
+		}
+
+		bo_va = amdgpu_vm_bo_find(vm, bo);
+		if (bo_va)
+			amdgpu_vm_bo_update(adev, bo_va, true);
+
+		xa_set_mark(xa, tmp_key, AMDGPU_USERQ_XA_FETCH);
+	}
+}
+
 /* Make sure the whole VM is ready to be used */
 static int
 amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
@@ -1101,11 +1186,14 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 	bool invalidated = false, new_addition = false;
 	struct ttm_operation_ctx ctx = { true, false };
 	struct amdgpu_device *adev = uq_mgr->adev;
+	struct amdgpu_eviction_fence *ev_fence = NULL;
 	struct amdgpu_hmm_range *range;
 	struct amdgpu_vm *vm = &fpriv->vm;
-	unsigned long key, tmp_key;
+	unsigned int retries = 0;
+	unsigned long tmp_key;
 	struct amdgpu_bo_va *bo_va;
 	struct amdgpu_usermode_queue *queue;
+	struct drm_gem_object *obj;
 	struct amdgpu_bo *bo;
 	struct drm_exec exec;
 	struct xarray xa;
@@ -1150,6 +1238,14 @@ retry_lock:
 		if (unlikely(ret))
 			goto unlock_all;
 
+		xa_for_each(&xa, tmp_key, range) {
+			ret = drm_exec_prepare_obj(&exec, &range->bo->tbo.base,
+						   TTM_NUM_MOVE_FENCES + 1);
+			drm_exec_retry_on_contention(&exec);
+			if (unlikely(ret))
+				goto unlock_all;
+		}
+
 		/*
 		 * WPTR BOs are VM-mapped, but each BO has its own reservation
 		 * object. Lock them into this drm_exec ww context so the later
@@ -1168,6 +1264,9 @@ retry_lock:
 			if (unlikely(ret))
 				goto unlock_all;
 
+			if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
+				continue;
+
 			amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
 			ret = ttm_bo_validate(&bo->tbo, &bo->placement, &wptr_ctx);
 			if (unlikely(ret))
@@ -1178,22 +1277,53 @@ retry_lock:
 	if (invalidated) {
 		xa_for_each(&xa, tmp_key, range) {
 			bo = range->bo;
-			amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
-			ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
-			if (ret)
-				goto unlock_all;
+			bo_va = amdgpu_vm_bo_find(vm, bo);
+			if (!bo_va) {
+				xa_erase(&xa, tmp_key);
+				amdgpu_hmm_range_free(range);
+				continue;
+			}
+
+			if (xa_get_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FAILED)) {
+				if (bo->tbo.resource &&
+				    bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
+					amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
+					ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
+				}
+				ret = amdgpu_vm_bo_update(adev, bo_va, true);
+				if (ret)
+					goto unlock_all;
+				continue;
+			}
+
+			if (xa_get_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FETCH))
+				continue;
+
+			if (bo->tbo.resource &&
+			    bo->tbo.resource->mem_type != TTM_PL_SYSTEM) {
+				amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
+				ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
+				if (ret)
+					goto unlock_all;
+			}
 
 			amdgpu_ttm_tt_set_user_pages(bo->tbo.ttm, range);
+			kvfree(range->hmm_range.hmm_pfns);
+			range->hmm_range.hmm_pfns = NULL;
 
 			amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_GTT);
 			ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
 			if (ret)
 				goto unlock_all;
+
+			ret = amdgpu_vm_bo_update(adev, bo_va, false);
+			if (ret)
+				goto unlock_all;
 		}
 		invalidated = false;
 	}
 
-	ret = amdgpu_vm_handle_moved(adev, vm, NULL);
+	ret = amdgpu_vm_handle_moved(adev, vm, &exec.ticket);
 	if (ret)
 		goto unlock_all;
 
@@ -1207,45 +1337,73 @@ retry_lock:
 	if (ret)
 		goto unlock_all;
 
-	key = 0;
 	/* Validate User Ptr BOs */
-	list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status) {
-		bo = bo_va->base.bo;
-		if (!bo)
+	drm_exec_for_each_locked_object(&exec, obj) {
+		unsigned long bo_key;
+
+		bo = gem_to_amdgpu_bo(obj);
+		if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) || bo->kfd_bo)
 			continue;
 
-		if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
+		bo_va = amdgpu_vm_bo_find(vm, bo);
+		if (!bo_va)
 			continue;
 
-		range = xa_load(&xa, key);
-		if (range && range->bo != bo) {
-			xa_erase(&xa, key);
-			amdgpu_hmm_range_free(range);
-			range = NULL;
+		bo_key = (unsigned long)bo;
+		range = xa_load(&xa, bo_key);
+		if (range) {
+			if (xa_get_mark(&xa, bo_key, AMDGPU_USERQ_XA_FETCH))
+				new_addition = true;
+			continue;
 		}
 
+		if (bo->tbo.resource &&
+		    bo->tbo.resource->mem_type == TTM_PL_TT &&
+		    amdgpu_ttm_tt_userptr_valid(bo, false) &&
+		    !bo_va->cleared && !bo_va->base.moved &&
+		    list_empty(&bo_va->invalids))
+			continue;
+
+		range = amdgpu_hmm_range_alloc(bo);
 		if (!range) {
-			range = amdgpu_hmm_range_alloc(bo);
-			if (!range) {
-				ret = -ENOMEM;
-				goto unlock_all;
-			}
+			ret = -ENOMEM;
+			goto unlock_all;
+		}
 
-			xa_store(&xa, key, range, GFP_KERNEL);
-			new_addition = true;
+		ret = xa_err(xa_store(&xa, bo_key, range, GFP_KERNEL));
+		if (ret) {
+			amdgpu_hmm_range_free(range);
+			goto unlock_all;
 		}
-		key++;
+		xa_set_mark(&xa, bo_key, AMDGPU_USERQ_XA_FETCH);
+		new_addition = true;
 	}
 
 	if (new_addition) {
+		if (++retries > AMDGPU_USERQ_MAX_RESTORE_RETRIES) {
+			ret = -EAGAIN;
+			goto unlock_all;
+		}
+
 		drm_exec_fini(&exec);
-		xa_for_each(&xa, tmp_key, range) {
-			if (!range)
+		xa_for_each_marked(&xa, tmp_key, range, AMDGPU_USERQ_XA_FETCH) {
+			kvfree(range->hmm_range.hmm_pfns);
+			range->hmm_range.hmm_pfns = NULL;
+			ret = amdgpu_ttm_tt_get_user_pages(range->bo, range);
+			if (ret == -EFAULT || ret == -EPERM || ret == -ESRCH) {
+				xa_clear_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FETCH);
+				xa_set_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FAILED);
+				ret = 0;
 				continue;
-			bo = range->bo;
-			ret = amdgpu_ttm_tt_get_user_pages(bo, range);
+			}
+			if (ret == -EAGAIN) {
+				ret = 0;
+				continue;
+			}
 			if (ret)
 				goto free_ranges;
+
+			xa_clear_mark(&xa, tmp_key, AMDGPU_USERQ_XA_FETCH);
 		}
 
 		invalidated = true;
@@ -1264,6 +1422,16 @@ retry_lock:
 	 */
 	list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status)
 		dma_fence_wait(bo_va->last_pt_update, false);
+	drm_exec_for_each_locked_object(&exec, obj) {
+		bo = gem_to_amdgpu_bo(obj);
+		if (amdgpu_vm_is_bo_always_valid(vm, bo) ||
+		    bo->tbo.type == ttm_bo_type_kernel)
+			continue;
+
+		bo_va = amdgpu_vm_bo_find(vm, bo);
+		if (bo_va)
+			dma_fence_wait(bo_va->last_pt_update, false);
+	}
 	/*
 	 * The PRT bo_va is kept off the state lists, so its PTE update fence
 	 * lands in prt_va->last_pt_update rather than vm->last_update; wait on
@@ -1279,6 +1447,11 @@ retry_lock:
 			goto unlock_all;
 		}
 
+		if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) &&
+		    (!bo->tbo.resource ||
+		     bo->tbo.resource->mem_type != TTM_PL_TT))
+			continue;
+
 		ret = amdgpu_ttm_alloc_gart(&bo->tbo);
 		if (unlikely(ret)) {
 			drm_file_err(uq_mgr->file,
@@ -1290,15 +1463,42 @@ retry_lock:
 		queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo) + queue->wptr_offset;
 	}
 
-	ret = amdgpu_evf_mgr_rearm(&fpriv->evf_mgr, &exec);
-	if (ret) {
-		drm_file_err(uq_mgr->file, "Failed to replace eviction fence\n");
+	ev_fence = amdgpu_evf_mgr_alloc_fence(&fpriv->evf_mgr);
+	if (!ev_fence) {
+		drm_file_err(uq_mgr->file, "Failed to allocate eviction fence\n");
+		ret = -ENOMEM;
 		goto unlock_all;
 	}
 
+	drm_exec_for_each_locked_object(&exec, obj) {
+		ret = dma_resv_reserve_fences(obj->resv, 1);
+		if (ret)
+			goto unlock_all;
+	}
+
+	mutex_lock(&adev->notifier_lock);
+	if (!amdgpu_userq_userptrs_valid_locked(vm, &exec, &xa)) {
+		mutex_unlock(&adev->notifier_lock);
+		dma_fence_put(&ev_fence->base);
+		ev_fence = NULL;
+		amdgpu_userq_unbind_invalid_userptrs(adev, vm, &xa);
+		if (++retries > AMDGPU_USERQ_MAX_RESTORE_RETRIES) {
+			ret = -EAGAIN;
+			goto unlock_all;
+		}
+		drm_exec_fini(&exec);
+		invalidated = false;
+		goto retry_lock;
+	}
+	amdgpu_evf_mgr_install_fence(&fpriv->evf_mgr, &exec, ev_fence);
+	ev_fence = NULL;
+	mutex_unlock(&adev->notifier_lock);
+
 	ret = amdgpu_userq_restore_all(uq_mgr);
 
 unlock_all:
+	if (ev_fence)
+		dma_fence_put(&ev_fence->base);
 	drm_exec_fini(&exec);
 free_ranges:
 	xa_for_each(&xa, tmp_key, range) {
@@ -1323,6 +1523,15 @@ static void amdgpu_userq_restore_worker(struct work_struct *work)
 		goto put_fence;
 
 	ret = amdgpu_userq_vm_validate_and_restore_queue(uq_mgr);
+	if (ret == -EAGAIN) {
+		if (!READ_ONCE(fpriv->evf_mgr.shutdown)) {
+			unsigned long delay =
+				msecs_to_jiffies(AMDGPU_USERQ_RESTORE_DELAY_MS);
+
+			schedule_delayed_work(&uq_mgr->resume_work, delay);
+		}
+		goto put_fence;
+	}
 	if (ret) {
 		drm_file_err(uq_mgr->file, "Failed to validate BOs to restore ret=%d\n", ret);
 		goto put_fence;
-- 
2.56.1

