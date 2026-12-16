Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFA6606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=mtGbR4TU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F198112D97;
	Thu, 17 Dec 2026 08:06:10 +0000 (UTC)
Received: from mail3-relais-sop.national.inria.fr
 (mail3-relais-sop.national.inria.fr [192.134.164.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2563C10E3CA
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 23:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inria.fr; s=dc;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KtYvpXGd9tulV5hirs1XmtKRER66eDd1BKQ2w1iwd6o=;
 b=mtGbR4TU635xuAK0nErzzFt2K0v9wvTV7aKrf59FDEzWVNjW26uXE5Ix
 r7mlNPJLhxj+C74CjbcVa1vReMCu7uT55QI33VIudEG23dFVDycqPEjyt
 H2w7I8rUOaNzENflGTNT+CLzhgADAoLp5KM+CbPgWlLgdwbz16N8vMPdH M=;
X-CSE-ConnectionGUID: PtXCRhBtQv659gW6CRsTQQ==
X-CSE-MsgGUID: pUhb6b8jSN22tE6M6jsi6w==
Authentication-Results: mail3-relais-sop.national.inria.fr;
 dkim=none (message not signed) header.i=none;
 spf=SoftFail smtp.mailfrom=zakaria.belkadi@inria.fr;
 dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; d="scan'208";a="165898935"
Received: from 88-161-169-128.subs.proxad.net (HELO localhost.localdomain)
 ([88.161.169.128]) by mail3-relais-sop.national.inria.fr with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 00:14:32 +0100
From: Zakaria <zakaria.belkadi@inria.fr>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org,
 florence.schadle@ssi.gouv.fr, frederic.tronel@centralesupelec.fr,
 louis.rilling@irisa.fr
Subject: [PATCH] drm/amdgpu: Stop using the creator's mm in the userptr checks
Date: Thu, 17 Dec 2026 00:14:30 +0100
Message-Id: <20261216231430.75603-1-zakaria.belkadi@inria.fr>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215102414.1615620-1-christian.koenig@amd.com>
References: <20261215102414.1615620-1-christian.koenig@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zakaria Belkadi <zakaria.belkadi@inria.fr>

The checks which refuse mmap, export, pinning and a placement change of
a userptr BO test for the creator's mm, which is NULL once the creating
task's group leader has exited. The BO can then be mapped, and a write
through the mapping's access handler lands in user pages which may be
read-only.

Test whether the BO is a userptr instead.

The check in amdgpu_gem_object_open() compares the same mm with the
current one, and is skipped as well once the group leader has exited.
Compare with the mm the BO is registered for notifier updates instead,
which stays valid as long as the BO is registered.

Fixes: 0919195f2b0d ("drm/amdgpu: Enable amdgpu_ttm_tt_get_user_pages in worker threads")
Cc: stable@vger.kernel.org
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
---
The mmap and placement checks in amdgpu_gem.c are the ones from
Christian's patch [1]. Export and pin are added as Tvrtko suggested.

For amdgpu_gem_object_open() the patch does not take the change from
[1], which refuses userptr creation from the remaining threads once the
group leader has exited. It compares with the notifier's mm instead, as
the Sashiko review of [1] suggested. The notifier is registered before
the handle is created.

Compile-tested only on x86_64, with and without
CONFIG_DRM_AMDGPU_USERPTR.

[1] https://lore.kernel.org/amd-gfx/20261215102414.1615620-1-christian.koenig@amd.com/

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
index 7b85152d6..3c574c82b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
@@ -426,7 +426,7 @@ struct dma_buf *amdgpu_gem_prime_export(struct drm_gem_object *gobj,
 	};
 	int ret;
 
-	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm) ||
+	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm) ||
 	    bo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID)
 		return ERR_PTR(-EPERM);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 665175c35..d0cfb76a8 100644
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
+	    !amdgpu_hmm_is_current_mm(abo))
 		return -EPERM;
 
 	if (abo->flags & AMDGPU_GEM_CREATE_VM_ALWAYS_VALID &&
@@ -389,7 +388,7 @@ static int amdgpu_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_str
 {
 	struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
 
-	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
+	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
 		return -EPERM;
 	if (bo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)
 		return -EPERM;
@@ -667,7 +666,7 @@ int amdgpu_mode_dumb_mmap(struct drm_file *filp,
 		return -ENOENT;
 
 	robj = gem_to_amdgpu_bo(gobj);
-	if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm) ||
+	if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm) ||
 	    (robj->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS)) {
 		drm_gem_object_put(gobj);
 		return -EPERM;
@@ -1131,7 +1130,7 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
 			r = -EINVAL;
 			goto out_exec;
 		}
-		if (amdgpu_ttm_tt_get_usermm(robj->tbo.ttm)) {
+		if (amdgpu_ttm_tt_is_userptr(robj->tbo.ttm)) {
 			r = -EPERM;
 			goto out_exec;
 		}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
index 7badbdf22..f3d495ed5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
@@ -165,6 +165,21 @@ void amdgpu_hmm_unregister(struct amdgpu_bo *bo)
 	bo->notifier.mm = NULL;
 }
 
+/**
+ * amdgpu_hmm_is_current_mm - check which mm a BO is registered for
+ *
+ * @bo: amdgpu buffer object
+ *
+ * Returns true if the BO is registered for notifier updates of the mm of the
+ * current task.
+ */
+bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo)
+{
+	struct mm_struct *mm = bo->notifier.mm;
+
+	return mm && mm == current->mm;
+}
+
 int amdgpu_hmm_range_get_pages(struct mmu_interval_notifier *notifier,
 			       uint64_t start, uint64_t npages, bool readonly,
 			       void *owner,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
index 140bc9cd5..a40761438 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.h
@@ -47,6 +47,7 @@ struct amdgpu_hmm_range *amdgpu_hmm_range_alloc(struct amdgpu_bo *bo);
 void amdgpu_hmm_range_free(struct amdgpu_hmm_range *range);
 int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr);
 void amdgpu_hmm_unregister(struct amdgpu_bo *bo);
+bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo);
 #else
 static inline int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr)
 {
@@ -57,6 +58,11 @@ static inline int amdgpu_hmm_register(struct amdgpu_bo *bo, unsigned long addr)
 
 static inline void amdgpu_hmm_unregister(struct amdgpu_bo *bo) {}
 
+static inline bool amdgpu_hmm_is_current_mm(struct amdgpu_bo *bo)
+{
+	return false;
+}
+
 static inline bool amdgpu_hmm_range_valid(struct amdgpu_hmm_range *range)
 {
 	return false;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
index 6aa895f63..422953099 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
@@ -958,7 +958,7 @@ int amdgpu_bo_pin(struct amdgpu_bo *bo, u32 domain)
 	struct ttm_operation_ctx ctx = { false, false };
 	int r, i;
 
-	if (amdgpu_ttm_tt_get_usermm(bo->tbo.ttm))
+	if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
 		return -EPERM;
 
 	/* Check domain to be pinned to against preferred domains */
