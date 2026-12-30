Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F363606A335
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=edpRNWz3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C6A610E816;
	Wed, 30 Dec 2026 10:09:06 +0000 (UTC)
Received: from mailout-l3b-97.contactoffice.com
 (mailout-l3b-97.contactoffice.com [212.3.242.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAF1810E155;
 Wed, 30 Dec 2026 02:42:25 +0000 (UTC)
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
 by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 26D8210B4;
 Wed, 30 Dec 2026 03:42:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1798598540; 
 s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com; 
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From; 
 bh=npnGzvZDOO+XDJ9DDMG2CsHm6BdKsaiSyCcbZXk+p44=;
 b=edpRNWz3Rm0zI2baJWHfHaZrrWccAptbNSMPwgcLXsZ/laZ6AlQEMC0aOFBZ69Vu
 hOtaZV2sFjlJRdhxLDKzseTvdB5j1SC3zBPQGwjtic3bbb7ZrwCXkZsCfLrTtJKu1i+
 M3SJ5b6+3VZWIcv6FFEUnsy1tRFMq14JbaTtzVngoaxgJWsfifnfhmM1VwZVh9FM0+G
 rBhxoMivOhqUAufTDuhtIwPrl/SoWBxxurOWFLybz7JVJVNlUKy2qpZ3uKCp9sWg9Hu
 djNbEDqe1chP029cTZ2mQO+ORC0xZOMltORDJykNr3g/t3a4212MUGYwLnfxEviUPGi
 HHdS7UM/ww==
Received: by smtp.mailfence.com with ESMTPSA ;
 Wed, 30 Dec 2026 03:42:18 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Yunxiang Li <Yunxiang.Li@amd.com>, Eric Huang <jinhuieric.huang@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: update VM memory stats on
 AMDGPU_GEM_OP_SET_PLACEMENT
Date: Wed, 30 Dec 2026 03:42:20 +0100 (CET)
Message-ID: <20261230024212.5660-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: EuSAL5eC16nST2qS2bqVQFKCJAAVy3ssDAcH57pM9Sk=
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:50 +0000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since VM memory stats switched from read-time calculation to runtime
tracking, AMDGPU_GEM_OP_SET_PLACEMENT overwrites bo->preferred_domains
directly without updating per-VM stats:

  - Live fdinfo goes stale (including on other VMs for a shared BO).
  - Move or GEM_CLOSE debits the wrong bucket or an uncredited evicted
    counter, even on same-bucket changes (VRAM|GTT -> VRAM on GTT).
  - The unsigned counter underflows and amdgpu_vm_fini() warns
    "VM memory stats for proc ... is non-zero when fini".

On Navi48 (8 MiB GTT BO -> SET_PLACEMENT(VRAM) -> GEM_CLOSE, delta
after close in KiB):

                      before              after
  amd-requested-gtt   8192                0
  amd-requested-vram  -8192 (wrapped)     0
  amd-evicted-vram    -8192 (wrapped)     0

Private cross-bucket, same-bucket VRAM|GTT -> VRAM on GTT, and
PRIME-shared two-VM cases all return to baseline with no warning.

Add amdgpu_vm_bo_set_preferred_domains(), called with the BO reserved,
to debit the old bucket/evicted state and credit the new one under each
VM's stats_lock so fdinfo reads never see a partial update.

Fixes: 74ef9527bd87 ("drm/amdgpu: track bo memory stats at runtime")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Witte <brianwitte@mailfence.com>
---
Overlaps Eric Huang's Nov 9 patch 2/2 [1]. Caching bo_memtype alone
misses same-bucket eviction flips, amdgpu_vm_update_shared(), and
live fdinfo. The KFD doorbell/MMIO write stays separate because it
runs without the BO reservation lock.

[1] https://lore.kernel.org/amd-gfx/20261109155855.20471-2-jinhuieric.huang@amd.com/

 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c |  8 +--
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c  | 75 +++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h  |  1 +
 3 files changed, 69 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 65e7dd4aa14f..5d03e0b895bd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -1153,10 +1153,10 @@ int amdgpu_gem_op_ioctl(struct drm_device *dev, void *data,
 				goto out_exec;
 			}
 
-
-		robj->preferred_domains = args->value & (AMDGPU_GEM_DOMAIN_VRAM |
-							AMDGPU_GEM_DOMAIN_GTT |
-							AMDGPU_GEM_DOMAIN_CPU);
+		amdgpu_vm_bo_set_preferred_domains(robj, args->value &
+						   (AMDGPU_GEM_DOMAIN_VRAM |
+						    AMDGPU_GEM_DOMAIN_GTT |
+						    AMDGPU_GEM_DOMAIN_CPU));
 		robj->allowed_domains = robj->preferred_domains;
 		if (robj->allowed_domains == AMDGPU_GEM_DOMAIN_VRAM)
 			robj->allowed_domains |= AMDGPU_GEM_DOMAIN_GTT;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598ba..cae6027ee790 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -329,6 +329,69 @@ void amdgpu_vm_bo_update_shared(struct amdgpu_bo *bo)
 		amdgpu_vm_update_shared(base);
 }
 
+/* Total uses one preferred heap. Eviction depends on the entire mask. */
+struct amdgpu_vm_preference {
+	u32 bucket;
+	bool evicted;
+};
+
+static struct amdgpu_vm_preference
+amdgpu_vm_bo_preference(struct amdgpu_bo *bo, struct ttm_resource *res)
+{
+	return (struct amdgpu_vm_preference) {
+		.bucket = amdgpu_bo_mem_stats_placement(bo),
+		.evicted = res && res->mem_type < __AMDGPU_PL_NUM &&
+			!(bo->preferred_domains & amdgpu_mem_type_to_domain(res->mem_type)),
+	};
+}
+
+static void amdgpu_vm_account_preferred(struct amdgpu_vm_bo_base *base,
+					struct amdgpu_vm_preference pref, s64 size)
+{
+	struct amdgpu_mem_stats *stats = &base->vm->stats[pref.bucket];
+
+	if (base->shared)
+		stats->drm.shared += size;
+	else
+		stats->drm.private += size;
+	if (pref.evicted)
+		stats->evicted += size;
+}
+
+/**
+ * amdgpu_vm_bo_set_preferred_domains - update preferred domains and VM stats
+ * @bo: amdgpu buffer object
+ * @domains: new preferred domain mask
+ *
+ * Update @bo's preferred_domains and adjust per-VM memory stats for all
+ * attached VMs. Caller must hold @bo's reservation lock.
+ */
+void amdgpu_vm_bo_set_preferred_domains(struct amdgpu_bo *bo, u32 domains)
+{
+	struct amdgpu_vm_preference old, new;
+	struct amdgpu_vm_bo_base *base;
+	s64 size = amdgpu_bo_size(bo);
+
+	dma_resv_assert_held(bo->tbo.base.resv);
+	if (bo->preferred_domains == domains)
+		return;
+
+	old = amdgpu_vm_bo_preference(bo, bo->tbo.resource);
+	bo->preferred_domains = domains;
+	new = amdgpu_vm_bo_preference(bo, bo->tbo.resource);
+
+	/* A same-bucket change (e.g. VRAM|GTT to VRAM on GTT) can flip evicted. */
+	if (old.bucket == new.bucket && old.evicted == new.evicted)
+		return;
+
+	for (base = bo->vm_bo; base; base = base->next) {
+		spin_lock(&base->vm->stats_lock);
+		amdgpu_vm_account_preferred(base, old, -size);
+		amdgpu_vm_account_preferred(base, new, size);
+		spin_unlock(&base->vm->stats_lock);
+	}
+}
+
 /**
  * amdgpu_vm_update_stats_locked - helper to update normal memory stat
  * @base: base structure for tracking BO usage in a VM
@@ -345,15 +408,8 @@ static void amdgpu_vm_update_stats_locked(struct amdgpu_vm_bo_base *base,
 	struct amdgpu_vm *vm = base->vm;
 	struct amdgpu_bo *bo = base->bo;
 	int64_t size = sign * amdgpu_bo_size(bo);
-	uint32_t bo_memtype = amdgpu_bo_mem_stats_placement(bo);
 
-	/* For drm-total- and drm-shared-, BO are accounted by their preferred
-	 * placement, see also amdgpu_bo_mem_stats_placement.
-	 */
-	if (base->shared)
-		vm->stats[bo_memtype].drm.shared += size;
-	else
-		vm->stats[bo_memtype].drm.private += size;
+	amdgpu_vm_account_preferred(base, amdgpu_vm_bo_preference(bo, res), size);
 
 	if (res && res->mem_type < __AMDGPU_PL_NUM) {
 		uint32_t res_memtype = res->mem_type;
@@ -364,9 +420,6 @@ static void amdgpu_vm_update_stats_locked(struct amdgpu_vm_bo_base *base,
 		 */
 		if (bo->flags & AMDGPU_GEM_CREATE_DISCARDABLE)
 			vm->stats[res_memtype].drm.purgeable += size;
-		if (!(bo->preferred_domains &
-		      amdgpu_mem_type_to_domain(res_memtype)))
-			vm->stats[bo_memtype].evicted += size;
 	}
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index cad7f2ba7e6f..f9198fd78ccb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -487,6 +487,7 @@ int amdgpu_vm_bo_update(struct amdgpu_device *adev,
 			struct amdgpu_bo_va *bo_va,
 			bool clear);
 bool amdgpu_vm_evictable(struct amdgpu_bo *bo);
+void amdgpu_vm_bo_set_preferred_domains(struct amdgpu_bo *bo, u32 domains);
 void amdgpu_vm_bo_invalidate(struct amdgpu_bo *bo, bool evicted);
 void amdgpu_vm_update_stats(struct amdgpu_vm_bo_base *base,
 			    struct ttm_resource *new_res, int sign);

base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
-- 
2.47.3

