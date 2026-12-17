Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A461E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/xrOyUw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7730112DBC;
	Thu, 17 Dec 2026 08:06:17 +0000 (UTC)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2620210E010
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 05:33:05 +0000 (UTC)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b53c453402so16118a91.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797485585; x=1798090385; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Xxu3wYVo3gi/JdcsCevTmbKljgFhn75WSHrOdAZMyIs=;
 b=j/xrOyUwlmjBRxCrgDffj37BCu0adKQUtBxcEJPz5zWkX+EKADOXuu1HQ8FhzD+YxX
 ff5LrXtZxrHP3yfOhzNn8KQNFNWodi1+82zmfY2FgTnSp1SfJ8YKYPlzkjdb3MWMzn8h
 CJUrRGoXQEfF/ribFy7Prev28uwEAc6rGYna+pAPzaXdqax4CUsVXlx9ZwNdFVfWDlnu
 kWM0DgzysDNS05MVshdrRXRructDiVvaObUOipepFY2/ADfjBRzRAxYTqqI/yBsf9o7p
 zRWhHLUC29IvQc2sMizYCMH8SduNszg/crnjzwdyF9O4DcR2qVxgwR7zZSMxWKiuoVNP
 oCZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797485585; x=1798090385;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Xxu3wYVo3gi/JdcsCevTmbKljgFhn75WSHrOdAZMyIs=;
 b=B+0ohwQvoCpaOfngwQHkn3nZPYUkUOs44AgyVT0eHMHiW+0rZiXpmichRVT5Q5pg8O
 sgAmkJ3fF4DzWVSWlXYbCfHyDuuMtLp8xVwammjbMbCHE6yh4AGb82auPCSyiWJqNHtC
 kCTEG0f4jhtDwc2qRw25ixz5d7RtIf1CuH9NRK+OpLSH29V9+Ro6rJTHcKuHP/3BqxTV
 I84Qek+05YW48LP2OzPDd3Pn2PSUYWZ3afeL5VIouK0Lu+to7p2E76h6dVtpUsJm704o
 RAjX6Yx5D7oWsvLPWb9BLPW46w5Jyfa5K+Tmvrolujjgu1uwVoKDqmIMmwwPI6AjsKfb
 /yRw==
X-Gm-Message-State: AB4q+uGctKxyMSt5FH49OeMpqjK2vBlhk+se3jJRDuPEjp93qtQk5eyU
 iyWtigeWZ5dEbbM5wF3hN1BX/zRrEHfqd7h3kvQU798upRoYJiS9+/b1
X-Gm-Gg: AZFdTZd2v+/5RlkCjOzbGoDvXSNCq8c9gCvCPQvoizwX+l7gw+0k9jqcPqCITn0OHyk
 D27mbPns+Q7v5Odh7/Qm+bl9TpTUBwV3yD0koWJeQGYwO0R1uE+zDxQTZ+umGFxteYr5Z/qYfr7
 qnk+ciBzRMls5NiRDotrYNnWUn7AGc8+M8k3hcd3K/3KnPD93Or2Dvf6Zt4jTTeVM/kAbMWbC/R
 OcF4vnN/Oqy1ZvivDXiz+eLoyQuWsVt/mpwKpdsVxA7z9q21I3rFgNjA/mEIfSXmjf2z73fB6WD
 y8oEewTAorXPxpX6kMdVxNa4WIE1P99tYrxjYdtYqH2lptSDQ6C92yfKs9mZBmv0rGLxS5pzgEq
 mdhQX67iS8+t/KpUhTqcBpLMrRv2JQYbEJ8UenUMrGdGsEfse7g8eXlJ0ke/X1WeF5YR+RkDYCO
 lqHKNeyAU77+cCNZsY5Qtc1mxPI3WPagm8yFAeSx06JBRj8i6yuOyv+n7e6aMTN+L2n2n0rdzKn
 cE7hHHtUwebsZpm3krDS1a+cCiIM72504vTeUgBTLu5eHIGJkrl0Jrwc/7WwcEyVn0D4PE41a3b
 DII6xu96eOz7XIB64bpCdnGBlbglCtxwV0NHRRvr6cn4BIW6u1KHGZ0Aj+jiTjFbB0IsVOw=
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id
 98e67ed59e1d1-3b970165039mr825433a91.4.1797485584340; 
 Wed, 16 Dec 2026 21:33:04 -0800 (PST)
Received: from [169.254.0.1] ([159.226.94.124])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b96e788d9asm1236917a91.16.2026.12.16.21.33.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 21:33:03 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 Christian König <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu/userq: revalidate userptr BOs from individual VM
 list on restore
Date: Thu, 17 Dec 2026 13:33:00 +0800
Message-ID: <179748558063.92748.11984445384620247673@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
switched the userptr revalidation and page-table fence wait loops in
amdgpu_userq_vm_validate_and_restore_queue() from vm->done to
vm->always_valid.idle.

Because userptr BOs are created with private reservation objects,
their bo_va entries live on vm->individual.*, never vm->always_valid.*.
As a result:

- amdgpu_userq_bo_validate() updates userptr BOs with clear=false,
  leaving stale PTEs valid instead of clearing them before re-faulting.
- amdgpu_userq_vm_validate_and_restore_queue() never sees any userptr
  BOs on vm->always_valid.idle, skipping amdgpu_ttm_tt_get_user_pages(),
  PTE updates, and dma_fence_wait(bo_va->last_pt_update, false).

Clear stale PTEs on userptr BOs in amdgpu_userq_bo_validate(), update
userptr PTEs after re-binding pages, and walk locked objects in &exec
for both userptr revalidation and individual last_pt_update waits while
skipping always_valid BOs and the root page directory.

Fixes: 4cdbba5a16aa ("drm/amdgpu: restructure VM state machine v4")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Notes:
- Compile-tested drivers/gpu/drm/amd/amdgpu/amdgpu_userq.o (x86_64, W=1)
  with CONFIG_DRM_AMDGPU_USERPTR=y; not hardware-tested on GFX11/GFX12.
- Found by static code inspection with AI-assisted review; all changes
  were reviewed and verified by the author.

 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 47 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f..073241c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1076,6 +1076,15 @@ amdgpu_userq_bo_validate(struct amdgpu_device *adev, struct drm_exec *exec,
 		if (unlikely(ret))
 			return ret;
 
+		if (amdgpu_ttm_tt_is_userptr(bo->tbo.ttm)) {
+			ret = amdgpu_vm_bo_update(adev, bo_va, true);
+			if (ret)
+				return ret;
+
+			spin_lock(&vm->individual_lock);
+			continue;
+		}
+
 		amdgpu_bo_placement_from_domain(bo, bo->allowed_domains);
 		ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
 		if (ret)
@@ -1106,6 +1115,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 	unsigned long key, tmp_key;
 	struct amdgpu_bo_va *bo_va;
 	struct amdgpu_usermode_queue *queue;
+	struct drm_gem_object *obj;
 	struct amdgpu_bo *bo;
 	struct drm_exec exec;
 	struct xarray xa;
@@ -1178,6 +1188,13 @@ retry_lock:
 	if (invalidated) {
 		xa_for_each(&xa, tmp_key, range) {
 			bo = range->bo;
+			bo_va = amdgpu_vm_bo_find(vm, bo);
+			if (!bo_va) {
+				xa_erase(&xa, tmp_key);
+				amdgpu_hmm_range_free(range);
+				continue;
+			}
+
 			amdgpu_bo_placement_from_domain(bo, AMDGPU_GEM_DOMAIN_CPU);
 			ret = ttm_bo_validate(&bo->tbo, &bo->placement, &ctx);
 			if (ret)
@@ -1189,6 +1206,10 @@ retry_lock:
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
@@ -1209,11 +1230,8 @@ retry_lock:
 
 	key = 0;
 	/* Validate User Ptr BOs */
-	list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status) {
-		bo = bo_va->base.bo;
-		if (!bo)
-			continue;
-
+	drm_exec_for_each_locked_object(&exec, obj) {
+		bo = gem_to_amdgpu_bo(obj);
 		if (!amdgpu_ttm_tt_is_userptr(bo->tbo.ttm))
 			continue;
 
@@ -1243,6 +1261,8 @@ retry_lock:
 			if (!range)
 				continue;
 			bo = range->bo;
+			kvfree(range->hmm_range.hmm_pfns);
+			range->hmm_range.hmm_pfns = NULL;
 			ret = amdgpu_ttm_tt_get_user_pages(bo, range);
 			if (ret)
 				goto free_ranges;
@@ -1258,12 +1278,19 @@ retry_lock:
 		goto unlock_all;
 
 	/*
-	 * We need to wait for all VM updates to finish before restarting the
-	 * queues. Using the idle list like that is now ok since everything is
-	 * locked in place.
+	 * Wait for locked individual/userptr BO page-table updates to finish
+	 * before restarting the queues (vm->last_update covers always_valid
+	 * BOs and page directories/tables).
 	 */
-	list_for_each_entry(bo_va, &vm->always_valid.idle, base.vm_status)
-		dma_fence_wait(bo_va->last_pt_update, false);
+	drm_exec_for_each_locked_object(&exec, obj) {
+		bo = gem_to_amdgpu_bo(obj);
+		if (amdgpu_vm_is_bo_always_valid(vm, bo))
+			continue;
+
+		bo_va = amdgpu_vm_bo_find(vm, bo);
+		if (bo_va)
+			dma_fence_wait(bo_va->last_pt_update, false);
+	}
 	/*
 	 * The PRT bo_va is kept off the state lists, so its PTE update fence
 	 * lands in prt_va->last_pt_update rather than vm->last_update; wait on
