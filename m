Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EBA606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHHjIW82
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DC0E10F687;
	Mon, 14 Dec 2026 13:55:36 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C1F410E6ED
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 19:43:30 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-386ab9ab619so4318503eec.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797191010; x=1797795810; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GvcAuEZ4ld5bO9XjYc1LLQi1f7hGFqIlkJtMsNv/Q6g=;
 b=WHHjIW82DSuPArJXCWZqAwTo4t+YiLtyUz4gzyCwlKPCS61jZSiLwyoQpKhukcwbHe
 tWTpAhdKYQ9tzhEQmwdsebRAJMFYcq6b1ylCnyNOCvzKiif/7tw+rUiemi2OJUkIj1+N
 FdWdV7WTEMAEdTxQ9j0jD40bSMCTySeI1JNF9Dqj2AUZ8MI0nrAfEGgChWQ0wieEATgP
 erAxoEJgSY+B42vpEvJ4HegSwAtt3mbI+FPw49oCv8eUXCnAxYPrC/HVkRR9lQJbUAQI
 qjCS633SZ1enmUC60FwCsu6vx2qyyW8qqmM49T59VEEvLQltp6E626B1uXvbehbaVuht
 QSFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797191010; x=1797795810;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GvcAuEZ4ld5bO9XjYc1LLQi1f7hGFqIlkJtMsNv/Q6g=;
 b=oOoQGBaheOdqmhIdi2ruFZgVx1lm5ww1ovLfabRZDiKZBl9cHNwApsOjA1uD9GDtIy
 lng6zGKKPqK+pv2J5WqDS9Jp1P0Tk8GGnkN1B/vnKkeNYdfROldTilPRO/17TTdDWIb6
 nlIrLsMDYgyTpW7VbdGI77TK3nWvZ6L+BPYPV0CI1ykc079kyH+PgBCOWxjrIGTspeq4
 gQ5tjBwBymd0aWQmHqTOtW4xw1G/jT51DcMNEMObAqOmGn5Eg2CYfPnPa6lR8texwdA/
 acpMCsuQAz2ZPzGUiGgr9er5uSn8xaMbmw1WsvLJ6rm+y2wfLHnzzayFzBykQGaE++9r
 RNmQ==
X-Gm-Message-State: AB4q+uGxTj7eP44Yj4BKE0SP/q6vPdsA4ecAcREK0dOQxDOXLcgHMIHR
 4jnW2dGolT+eWMdOrdiMRztmV0T0l8xOnGQ4P+kG7Ws3etNlkB0fqnFJ/3+elFJz
X-Gm-Gg: AZFdTZdaPUY5f8WwinQEqIVsZ3Cp6YYKbuT59eqOfm/V2ghM/GoRSUdBaH+Rb3dX4K0
 BGzx3C/nMfewQStRx9Qx4wZ/i5SgPP7yVpfdCYLp039Dm3VnmXdgAFLMnrA4o/ecbzmWMjaKf87
 5ULKCBQ8mR4CN+lxBpWJJy8VS85OAFrBpfQ1/T3WqYQ22MlFVdIHCP6K2sjtJF8xAOto0Ulg5Il
 hmtwZxIhhRLL0fDjCr/xPhI37kEuPuKtgQffK5fwHSVbgzSJBXNmo0XoFWLCFMtrlqpk3qJn+No
 PJ1RWyZF+Z/h4I//wXGrZ0cQNqK0lK8zplgXBewKtymsc4jS8zRc0xkSIZj8W2n8TyOYJ1uRdFh
 NljwBz1XSdhw48m6PFbB32Sc/2H033zt9Jv02Ti5bWjcs3e4u+obd7QFi31sbApcgGCopadhy7r
 hwVr2hGu3sGR1MhfcNS3CG7x4MG2A2gqLj43qqBAZZybeF05084/6E+JEsyTeMK7q278fGoioxD
 Lv5eNDF2cLd2Clyjkn58hVjczEF6wAhudHzPGJ/4NvkVGX1JzJLuO2Wzx1EkxptrUPtm0Y4hjqe
 HEfsW+OR3pdzvrDIUK+XUD+r12+edIJALv9c6KQR0oJO1r39FDOQ0t0v/yjXaKNjxwX+Dy4zQe3
 9PXuuRfCiyWI7ZacNHH8ilKLZL6tgZu+tgXFrc2au4HEGxv8M9Pi5
X-Received: by 2002:a05:7300:1486:b0:384:6487:b155 with SMTP id
 5a478bee46e88-389f63ca50cmr6493877eec.29.1797191009792; 
 Sun, 13 Dec 2026 11:43:29 -0800 (PST)
Received: from amd-user-HP-ZBook-Ultra-G1a-14-inch-Mobile-Workstation-PC..
 ([2405:201:c00e:d187:4b5e:4c10:6980:d241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76abdf4sm35816833eec.14.2026.12.13.11.43.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 11:43:29 -0800 (PST)
From: Satya Devineni <meghasri.devineni@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>
Subject: [PATCH 1/3] drm/amdkfd: charge VRAM allocations by the domain they
 are placed in
Date: Sun, 13 Dec 2026 11:43:00 -0800
Message-ID: <20261213194302.42173-2-meghasri.devineni@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213194302.42173-1-meghasri.devineni@gmail.com>
References: <20261213194302.42173-1-meghasri.devineni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:20 +0000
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

From: Mario Limonciello <mario.limonciello@amd.com>

amdgpu_amdkfd_reserve_mem_limit() and amdgpu_amdkfd_unreserve_mem_limit()
use adev->apu_prefer_gtt to decide how a KFD_IOC_ALLOC_MEM_FLAGS_VRAM
allocation is charged: to system and TTM memory when the BO is placed in
GTT, to VRAM otherwise. This relies on every VRAM allocation on a device
landing in the same domain.

Pass the placement domain down instead, and have
amdgpu_amdkfd_release_notify() use the domain recorded in the BO's
kgd_mem. bo->preferred_domains is not used for this because
AMDGPU_GEM_OP_SET_PLACEMENT can change it after the allocation.

The exported functions keep their signature and default to the domain
apu_prefer_gtt selects, which is what the SVM migration callers expect.
All VRAM allocations still land in that domain, so there is no
functional change.

This allows a VRAM allocation on an APU to be placed in either VRAM or
GTT and still be released with matching accounting.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Satya Devineni <meghasri.devineni@gmail.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 92 ++++++++++++-------
 1 file changed, 61 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index a6616447abc8..4600a328ab6a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -148,22 +148,14 @@ void amdgpu_amdkfd_reserve_system_mem(uint64_t size)
 
 #define ESTIMATE_PT_SIZE(mem_size) max(((mem_size) >> 14), AMDGPU_VM_RESERVED_VRAM)
 
-/**
- * amdgpu_amdkfd_reserve_mem_limit() - Decrease available memory by size
- * of buffer.
- *
- * @adev: Device to which allocated BO belongs to
- * @size: Size of buffer, in bytes, encapsulated by B0. This should be
- * equivalent to amdgpu_bo_size(BO)
- * @alloc_flag: Flag used in allocating a BO as noted above
- * @xcp_id: xcp_id is used to get xcp from xcp manager, one xcp is
- * managed as one compute node in driver for app
- *
- * Return:
- *	returns -ENOMEM in case of error, ZERO otherwise
+/*
+ * Charge a BO against the KFD memory limits. @domain is where a
+ * KFD_IOC_ALLOC_MEM_FLAGS_VRAM BO is placed, which decides whether it is
+ * charged to VRAM or to system and TTM memory.
  */
-int amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
-		uint64_t size, u32 alloc_flag, int8_t xcp_id)
+static int __amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
+					     u64 size, u32 alloc_flag,
+					     s8 xcp_id, u32 domain)
 {
 	size_t system_mem_needed, ttm_mem_needed, vram_needed;
 	int ret = 0;
@@ -187,7 +179,7 @@ int amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 		if (WARN_ONCE(xcp_id < 0, "invalid XCP ID %d", xcp_id))
 			return -EINVAL;
 
-		if (adev->apu_prefer_gtt) {
+		if (domain == AMDGPU_GEM_DOMAIN_GTT) {
 			system_mem_needed = size;
 			ttm_mem_needed = size;
 		}
@@ -217,12 +209,11 @@ int amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 		goto release;
 	}
 
-	/*if is_app_apu is false and apu_prefer_gtt is true, it is an APU with
-	 * carve out < gtt. In that case, VRAM allocation will go to gtt domain, skip
-	 * VRAM check since ttm_mem_limit check already cover this allocation
+	/* On APUs other than the APP APU a VRAM allocation placed in GTT is
+	 * already covered by the ttm_mem_limit check, so skip the VRAM check.
 	 */
-
-	if (adev && xcp_id >= 0 && (!adev->apu_prefer_gtt || adev->gmc.is_app_apu) &&
+	if (adev && xcp_id >= 0 &&
+	    (domain != AMDGPU_GEM_DOMAIN_GTT || adev->gmc.is_app_apu) &&
 	    vram_needed > __get_available_memory(adev, xcp_id,
 						 adev->kfd.vram_used[xcp_id])) {
 		ret = -ENOMEM;
@@ -237,7 +228,7 @@ int amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 	if (adev && xcp_id >= 0) {
 		adev->kfd.vram_used[xcp_id] += vram_needed;
 		adev->kfd.vram_used_aligned[xcp_id] +=
-				adev->apu_prefer_gtt ?
+				domain == AMDGPU_GEM_DOMAIN_GTT ?
 				vram_needed :
 				ALIGN(vram_needed, VRAM_AVAILABLITY_ALIGN);
 	}
@@ -249,8 +240,39 @@ int amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 	return ret;
 }
 
-void amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
+/* Domain a KFD_IOC_ALLOC_MEM_FLAGS_VRAM allocation is placed in by default */
+static u32 kfd_mem_default_vram_domain(struct amdgpu_device *adev)
+{
+	if (adev && adev->apu_prefer_gtt)
+		return AMDGPU_GEM_DOMAIN_GTT;
+
+	return AMDGPU_GEM_DOMAIN_VRAM;
+}
+
+/**
+ * amdgpu_amdkfd_reserve_mem_limit() - Decrease available memory by size
+ * of buffer.
+ *
+ * @adev: Device to which allocated BO belongs to
+ * @size: Size of buffer, in bytes, encapsulated by B0. This should be
+ * equivalent to amdgpu_bo_size(BO)
+ * @alloc_flag: Flag used in allocating a BO as noted above
+ * @xcp_id: xcp_id is used to get xcp from xcp manager, one xcp is
+ * managed as one compute node in driver for app
+ *
+ * Return:
+ *	returns -ENOMEM in case of error, ZERO otherwise
+ */
+int amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 		uint64_t size, u32 alloc_flag, int8_t xcp_id)
+{
+	return __amdgpu_amdkfd_reserve_mem_limit(adev, size, alloc_flag, xcp_id,
+						 kfd_mem_default_vram_domain(adev));
+}
+
+static void __amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
+						u64 size, u32 alloc_flag,
+						s8 xcp_id, u32 domain)
 {
 	spin_lock(&kfd_mem_limit.mem_limit_lock);
 
@@ -265,7 +287,7 @@ void amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
 
 		if (adev) {
 			adev->kfd.vram_used[xcp_id] -= size;
-			if (adev->apu_prefer_gtt) {
+			if (domain == AMDGPU_GEM_DOMAIN_GTT) {
 				adev->kfd.vram_used_aligned[xcp_id] -= size;
 				kfd_mem_limit.system_mem_used -= size;
 				kfd_mem_limit.ttm_mem_used -= size;
@@ -293,16 +315,23 @@ void amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
 	spin_unlock(&kfd_mem_limit.mem_limit_lock);
 }
 
+void amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
+		uint64_t size, u32 alloc_flag, int8_t xcp_id)
+{
+	__amdgpu_amdkfd_unreserve_mem_limit(adev, size, alloc_flag, xcp_id,
+					    kfd_mem_default_vram_domain(adev));
+}
+
 void amdgpu_amdkfd_release_notify(struct amdgpu_bo *bo)
 {
 	struct amdgpu_device *adev = amdgpu_ttm_adev(bo->tbo.bdev);
-	u32 alloc_flags = bo->kfd_bo->alloc_flags;
+	struct kgd_mem *mem = bo->kfd_bo;
 	u64 size = amdgpu_bo_size(bo);
 
-	amdgpu_amdkfd_unreserve_mem_limit(adev, size, alloc_flags,
-					  bo->xcp_id);
+	__amdgpu_amdkfd_unreserve_mem_limit(adev, size, mem->alloc_flags,
+					    bo->xcp_id, mem->domain);
 
-	kfree(bo->kfd_bo);
+	kfree(mem);
 }
 
 void amdgpu_amdkfd_account_vram_pin(struct amdgpu_bo *bo, int xcp_id)
@@ -1834,8 +1863,8 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 
 	amdgpu_sync_create(&(*mem)->sync);
 
-	ret = amdgpu_amdkfd_reserve_mem_limit(adev, aligned_size, flags,
-					      xcp_id);
+	ret = __amdgpu_amdkfd_reserve_mem_limit(adev, aligned_size, flags,
+						xcp_id, domain);
 	if (ret) {
 		pr_debug("Insufficient memory\n");
 		goto err_reserve_limit;
@@ -1918,7 +1947,8 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 	/* Don't unreserve system mem limit twice */
 	goto err_reserve_limit;
 err_bo_create:
-	amdgpu_amdkfd_unreserve_mem_limit(adev, aligned_size, flags, xcp_id);
+	__amdgpu_amdkfd_unreserve_mem_limit(adev, aligned_size, flags, xcp_id,
+					    domain);
 err_reserve_limit:
 	amdgpu_sync_free(&(*mem)->sync);
 err_alignment_size:
-- 
2.43.0

