Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1C9606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rp1CYEUi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB1EC10F668;
	Mon, 14 Dec 2026 13:55:23 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94F7610E6ED
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 19:43:40 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-3282db206d3so6214102eec.0
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 11:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797191020; x=1797795820; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5LTJmiKuw8Z1uAEN5sz/5xSuJw/ojDhnNYcRmz+4+I8=;
 b=Rp1CYEUiW6AInO5SzYzN3wHRA7enXPoZ8z0oNkweesPUie2N5KvJ1Ym1wDvuQjKq2o
 FLWUT2BLUA7l44jCC1TILrbR2WB+1UmzPmrJQBVAjR0N5vR5Y3HH8F7Tgob54HJUKrpi
 tAKXAPcMr3RiTJ5ZjuwkfNHbuvpWH/qDDkwO7+4ST3N0AQ66NHB9bBkmm/LNqzpYzLt8
 b6/a8IwV7K6NYsDf+rnhkKp/CNmrUmjvM3W1i6ocBSj4WKIWmy7bOWAKjmjqvKuXSE/B
 fGUUrythD3QW3JVaN1KmTLLxroMlkL78fzwHrhQkt44Iddw0wpykHEYaJ106U0lVLTca
 uYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797191020; x=1797795820;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5LTJmiKuw8Z1uAEN5sz/5xSuJw/ojDhnNYcRmz+4+I8=;
 b=x8HmTfZz4zQJrXmqzxB3vMy5KBom0dQrmM8cfw6l0Pqe/aw5IDC9ydZsJKce0OVQ/S
 9jGbKr4DwfT7p1rsO05caStTNaG11m+lF8ZSpyMeld9GvKoUq6IndYWqsbUbkfk2WLHE
 Z7B+fP+2nalFhrKFczHf6oKjQ562XXbDl8zSxHIbj2BA23uJU7zyWgZhxIdr5GHIe0N1
 oFt22uyQfS8RQYcqRSfCQ/RJSvQk8ac1X5++uE9pKl816wLFZWoInOZH8oX3ZFjwZXXB
 murYFwn58DuchJ30ES1VoS07dF3yCVPDPytImsT1BXT4fadLc793xZqShC7lecRomCxN
 460w==
X-Gm-Message-State: AB4q+uGBJNEYl9lm80pZbKAq0J0Z/2ksUvNbx94C7UoHkAfcV6DMdeUv
 Z9YTcQak77rJwv3T8hqsyUpwhYY4wX9/iPek1n6M/61XvtAEjmre5HQypen2ZPqb
X-Gm-Gg: AZFdTZerIMxE7W8Wd4klz6Tkq8leqrhJCM1DsbG17JLvJOFr2yKeJ8Jv5DeOMi+K16u
 qgicC80qUkXS+MMBAe7phpuwkCQtkB0GXbzfeS3ub59EOBP9W4JZNkRZ3IxkpyaARGPDwpqhITy
 4Q53HXt60rgnNM+Bp1ZHuyPabos5QXmby6WBAejjmuXO0f1gAJd76y+kdIg/HDpkBZUE5pxOqpt
 l3dB2nYzUKigvs5QjWhV2WCLFM4hbVw/ZWqHEltWL87k6/U4Gs24v/O1JdYraRtW/ZJhy6So9L7
 a80DHP8+nlj/3oLX6iRGxfosc+jvZQ71jgdZFLGZbLynv1LEVfwrx2Xq98NqOvqbZPMt42KfinS
 3OOKdTlO1qBvg06K8T32PlHe+IoFhfUjl/PW3402kXrJaj8I/ZE3iOOHEwi4GB/aWTz9SPP1bHw
 cOdf7anQ7Dyu2IWjS1O/XF7BE+hUXFC47VhNQbqUmoNPXLCVHyHFM/HBLa6qFHutgDGYRcaIQB3
 Nedg7MyV7zhI2zUSfklScpbA5vU5eTV+6SGnkQ81DvIs8LjCt6we6yi8TDf8AxBh9VYFbhuwO9d
 nP13JV660MQ2U9xgkUcBnM3uYZGLkYzDwr4eHmuh7wmtng8MTQJiyUU1+SUnKPvg5Vx9n4nJv7O
 4DmZUOjUWkfOn5y9eQ3m2P4lQivf5uLs=
X-Received: by 2002:a05:7300:730e:b0:387:2030:3894 with SMTP id
 5a478bee46e88-389fc981476mr5756119eec.35.1797191019714; 
 Sun, 13 Dec 2026 11:43:39 -0800 (PST)
Received: from amd-user-HP-ZBook-Ultra-G1a-14-inch-Mobile-Workstation-PC..
 ([2405:201:c00e:d187:4b5e:4c10:6980:d241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76abdf4sm35816833eec.14.2026.12.13.11.43.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 11:43:39 -0800 (PST)
From: Satya Devineni <meghasri.devineni@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>
Subject: [PATCH 3/3] drm/amdkfd: add a secondary local memory pool on APUs
Date: Sun, 13 Dec 2026 11:43:02 -0800
Message-ID: <20261213194302.42173-4-meghasri.devineni@gmail.com>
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

On APUs, KFD local memory is either the VRAM carve-out or GTT, whichever
is larger. When the carve-out is smaller than GTT, apu_prefer_gtt places
every KFD_IOC_ALLOC_MEM_FLAGS_VRAM allocation in GTT, and compute cannot
use the carve-out. Otherwise compute cannot use GTT as local memory. A
workload that is larger than either pool, such as the weights of a large
language model, does not fit, although both pools together have room.

Expose the smaller pool as a secondary local memory pool:

- The topology reports it as a memory bank with the new heap type
  HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY. User mode that does not know this
  type ignores the bank. The primary bank and the gpu_id do not change.
- KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
  KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places the BO in the secondary pool.
  There is no fallback to the primary pool: user mode selects the pool.
  Allocations without the flag are placed as before.
- AMDKFD_IOC_AVAILABLE_MEMORY reports the free memory of the secondary
  pool when KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the new
  flags field, which was pad. Unknown flags return -EINVAL.

A secondary BO in GTT is charged to system and TTM memory. A secondary
BO in VRAM is charged to a separate counter. So the accounting of the
primary pool does not change.

The size of a secondary pool in GTT is the GTT manager size, capped by
the TTM page limit. The TTM page limit alone can be larger than system
memory.

A dma-buf import of a KFD BO from the same device now uses the domain of
the exporter. Otherwise validating the import can move a secondary BO
to the other domain.

One BO must still fit in one pool. User mode splits large allocations
into several BOs.

dGPUs and the APP APU do not change.

Bump the KFD ioctl minor version to 1.26.

Co-developed-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Satya Devineni <meghasri.devineni@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 113 +++++++++++++++++-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +++-
 drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 +++
 .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
 include/uapi/linux/kfd_ioctl.h                |  12 +-
 include/uapi/linux/kfd_sysfs.h                |   5 +
 8 files changed, 198 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
index 0dab267eb382..a9aed9da92eb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
@@ -521,6 +521,31 @@ uint32_t amdgpu_amdkfd_get_fw_version(struct amdgpu_device *adev,
 	return 0;
 }
 
+/*
+ * On APUs, KFD local memory is the larger of the VRAM carve-out and GTT.
+ * The smaller one is a secondary pool that user mode selects explicitly.
+ * The APP APU has no carve-out to add.
+ */
+u64 amdgpu_amdkfd_secondary_mem_size(struct amdgpu_device *adev)
+{
+	if (!(adev->flags & AMD_IS_APU) || adev->gmc.is_app_apu ||
+	    adev->gmc.num_mem_partitions)
+		return 0;
+
+	if (adev->apu_prefer_gtt)
+		return adev->gmc.real_vram_size;
+
+	/* The GTT manager is capped at system memory, the TTM limit is not */
+	return min(ttm_manager_type(&adev->mman.bdev, TTM_PL_TT)->size,
+		   (u64)ttm_tt_pages_limit() << PAGE_SHIFT);
+}
+
+u32 amdgpu_amdkfd_secondary_mem_domain(struct amdgpu_device *adev)
+{
+	return adev->apu_prefer_gtt ? AMDGPU_GEM_DOMAIN_VRAM :
+				      AMDGPU_GEM_DOMAIN_GTT;
+}
+
 void amdgpu_amdkfd_get_local_mem_info(struct amdgpu_device *adev,
 				      struct kfd_local_mem_info *mem_info,
 				      struct amdgpu_xcp *xcp)
@@ -542,12 +567,15 @@ void amdgpu_amdkfd_get_local_mem_info(struct amdgpu_device *adev,
 		mem_info->local_mem_size_private = adev->gmc.real_vram_size -
 						adev->gmc.visible_vram_size;
 	}
+	mem_info->local_mem_size_secondary =
+			amdgpu_amdkfd_secondary_mem_size(adev);
 	mem_info->vram_width = adev->gmc.vram_width;
 
-	pr_debug("Address base: %pap public 0x%llx private 0x%llx\n",
+	pr_debug("Address base: %pap public 0x%llx private 0x%llx secondary 0x%llx\n",
 			&adev->gmc.aper_base,
 			mem_info->local_mem_size_public,
-			mem_info->local_mem_size_private);
+			mem_info->local_mem_size_private,
+			mem_info->local_mem_size_secondary);
 
 	if (adev->pm.dpm_enabled) {
 		if (amdgpu_emu_mode == 1)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 74dc307e5140..943d97b2b09c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -113,6 +113,8 @@ struct amdgpu_kfd_dev {
 	int64_t vram_used[MAX_XCP];
 	uint64_t vram_used_aligned[MAX_XCP];
 	atomic64_t vram_pinned[MAX_XCP];
+	/* VRAM used by BOs in the secondary local memory pool of an APU */
+	int64_t secondary_vram_used;
 	bool init_complete;
 	struct work_struct reset_work;
 
@@ -326,6 +328,7 @@ int amdgpu_amdkfd_gpuvm_acquire_process_vm(struct amdgpu_device *adev,
 uint64_t amdgpu_amdkfd_gpuvm_get_process_page_dir(void *drm_priv);
 size_t amdgpu_amdkfd_get_available_memory(struct amdgpu_device *adev,
 					uint8_t xcp_id);
+size_t amdgpu_amdkfd_get_secondary_available_memory(struct amdgpu_device *adev);
 int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 		struct amdgpu_device *adev, uint64_t va, uint64_t size,
 		void *drm_priv, struct kgd_mem **mem,
@@ -378,6 +381,8 @@ void amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
 void amdgpu_amdkfd_clear_kfd_mapping(struct amdgpu_device *adev);
 
 u64 amdgpu_amdkfd_xcp_memory_size(struct amdgpu_device *adev, int xcp_id);
+u64 amdgpu_amdkfd_secondary_mem_size(struct amdgpu_device *adev);
+u32 amdgpu_amdkfd_secondary_mem_domain(struct amdgpu_device *adev);
 
 #define KFD_XCP_MEM_ID(adev, xcp_id) \
 		((adev)->xcp_mgr && (xcp_id) >= 0 ?\
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 86a7f7748209..2581f2500bf4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -69,6 +69,7 @@ static const char * const domain_bit_to_string[] = {
 static void amdgpu_amdkfd_restore_userptr_worker(struct work_struct *work);
 static size_t __get_available_memory(struct amdgpu_device *adev,
 				     uint8_t xcp_id, int64_t vram_used);
+static u64 __get_secondary_available_memory(struct amdgpu_device *adev);
 
 static bool kfd_mem_is_attached(struct amdgpu_vm *avm,
 		struct kgd_mem *mem)
@@ -157,12 +158,13 @@ static int __amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 					     u64 size, u32 alloc_flag,
 					     s8 xcp_id, u32 domain)
 {
-	size_t system_mem_needed, ttm_mem_needed, vram_needed;
+	size_t system_mem_needed, ttm_mem_needed, vram_needed, secondary_needed;
 	int ret = 0;
 
 	system_mem_needed = 0;
 	ttm_mem_needed = 0;
 	vram_needed = 0;
+	secondary_needed = 0;
 	if (alloc_flag & KFD_IOC_ALLOC_MEM_FLAGS_GTT) {
 		system_mem_needed = size;
 		ttm_mem_needed = size;
@@ -183,6 +185,13 @@ static int __amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 			system_mem_needed = size;
 			ttm_mem_needed = size;
 		}
+
+		/* The secondary pool is charged on its own, not to KFD VRAM */
+		if (alloc_flag & KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY) {
+			vram_needed = 0;
+			if (domain == AMDGPU_GEM_DOMAIN_VRAM)
+				secondary_needed = size;
+		}
 	} else if (alloc_flag & KFD_IOC_ALLOC_MEM_FLAGS_USERPTR) {
 		system_mem_needed = size;
 	} else if (!(alloc_flag &
@@ -220,6 +229,12 @@ static int __amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 		goto release;
 	}
 
+	if (secondary_needed &&
+	    secondary_needed > __get_secondary_available_memory(adev)) {
+		ret = -ENOMEM;
+		goto release;
+	}
+
 	/* Update memory accounting by decreasing available system
 	 * memory, TTM memory and GPU memory as computed above
 	 */
@@ -231,6 +246,7 @@ static int __amdgpu_amdkfd_reserve_mem_limit(struct amdgpu_device *adev,
 				domain == AMDGPU_GEM_DOMAIN_GTT ?
 				vram_needed :
 				ALIGN(vram_needed, VRAM_AVAILABLITY_ALIGN);
+		adev->kfd.secondary_vram_used += secondary_needed;
 	}
 	kfd_mem_limit.system_mem_used += system_mem_needed;
 	kfd_mem_limit.ttm_mem_used += ttm_mem_needed;
@@ -285,7 +301,14 @@ static void __amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
 		if (WARN_ONCE(xcp_id < 0, "invalid XCP ID %d", xcp_id))
 			goto release;
 
-		if (adev) {
+		if (adev && (alloc_flag & KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY)) {
+			if (domain == AMDGPU_GEM_DOMAIN_GTT) {
+				kfd_mem_limit.system_mem_used -= size;
+				kfd_mem_limit.ttm_mem_used -= size;
+			} else {
+				adev->kfd.secondary_vram_used -= size;
+			}
+		} else if (adev) {
 			adev->kfd.vram_used[xcp_id] -= size;
 			if (domain == AMDGPU_GEM_DOMAIN_GTT) {
 				adev->kfd.vram_used_aligned[xcp_id] -= size;
@@ -306,6 +329,8 @@ static void __amdgpu_amdkfd_unreserve_mem_limit(struct amdgpu_device *adev,
 	}
 	WARN_ONCE(adev && xcp_id >= 0 && adev->kfd.vram_used[xcp_id] < 0,
 		  "KFD VRAM memory accounting unbalanced for xcp: %d", xcp_id);
+	WARN_ONCE(adev && adev->kfd.secondary_vram_used < 0,
+		  "KFD secondary VRAM memory accounting unbalanced");
 	WARN_ONCE(kfd_mem_limit.ttm_mem_used < 0,
 		  "KFD TTM memory accounting unbalanced");
 	WARN_ONCE(kfd_mem_limit.system_mem_used < 0,
@@ -1751,6 +1776,64 @@ static size_t __get_available_memory(struct amdgpu_device *adev,
 	return available;
 }
 
+/* Caller must hold kfd_mem_limit.mem_limit_lock. */
+static u64 __get_gtt_available_memory(void)
+{
+	s64 system_mem_available, ttm_mem_available;
+
+	lockdep_assert_held(&kfd_mem_limit.mem_limit_lock);
+
+	system_mem_available = no_system_mem_limit ?
+				kfd_mem_limit.max_system_mem_limit :
+				kfd_mem_limit.max_system_mem_limit -
+				kfd_mem_limit.system_mem_used;
+
+	ttm_mem_available = kfd_mem_limit.max_ttm_mem_limit -
+			    kfd_mem_limit.ttm_mem_used;
+
+	return max(min(system_mem_available, ttm_mem_available), 0LL);
+}
+
+/*
+ * Free memory in the secondary local memory pool of an APU: GTT, or the VRAM
+ * carve-out if GTT is the primary pool.
+ *
+ * Caller must hold kfd_mem_limit.mem_limit_lock.
+ */
+static u64 __get_secondary_available_memory(struct amdgpu_device *adev)
+{
+	struct amdgpu_ras *con = amdgpu_ras_get_context(adev);
+	u64 size = amdgpu_amdkfd_secondary_mem_size(adev);
+	s64 available;
+
+	lockdep_assert_held(&kfd_mem_limit.mem_limit_lock);
+
+	if (amdgpu_amdkfd_secondary_mem_domain(adev) == AMDGPU_GEM_DOMAIN_GTT)
+		return min(__get_gtt_available_memory(), size);
+
+	/* An APU has one partition, so KFD VRAM pins are counted at index 0 */
+	available = size
+		- adev->kfd.secondary_vram_used
+		- atomic64_read(&adev->vram_pin_size_xcp[0])
+		- atomic64_read(&adev->vram_pin_size_common)
+		+ atomic64_read(&adev->kfd.vram_pinned[0])
+		- ESTIMATE_PT_SIZE(amdgpu_amdkfd_total_mem_size)
+		- (con ? con->reserved_pages_in_bytes : 0);
+
+	return max(available, 0LL);
+}
+
+size_t amdgpu_amdkfd_get_secondary_available_memory(struct amdgpu_device *adev)
+{
+	size_t available;
+
+	spin_lock(&kfd_mem_limit.mem_limit_lock);
+	available = __get_secondary_available_memory(adev);
+	spin_unlock(&kfd_mem_limit.mem_limit_lock);
+
+	return available;
+}
+
 size_t amdgpu_amdkfd_get_available_memory(struct amdgpu_device *adev,
 					  uint8_t xcp_id)
 {
@@ -1803,7 +1886,21 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(
 	/*
 	 * Check on which domain to allocate BO
 	 */
-	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
+	if ((flags & KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY) &&
+	    (!(flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) ||
+	     !amdgpu_amdkfd_secondary_mem_size(adev)))
+		return -EINVAL;
+
+	if (flags & KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY) {
+		domain = alloc_domain = amdgpu_amdkfd_secondary_mem_domain(adev);
+		/* GTT is not physically contiguous */
+		if (domain == AMDGPU_GEM_DOMAIN_GTT &&
+		    (flags & KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS))
+			return -EINVAL;
+		alloc_flags = 0;
+		xcp_id = fpriv->xcp_id == AMDGPU_XCP_NO_PARTITION ?
+					0 : fpriv->xcp_id;
+	} else if (flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) {
 		domain = alloc_domain = kfd_mem_default_vram_domain(adev);
 		alloc_flags = 0;
 		xcp_id = fpriv->xcp_id == AMDGPU_XCP_NO_PARTITION ?
@@ -2491,9 +2588,13 @@ static int import_obj_create(struct amdgpu_device *adev,
 	(*mem)->dmabuf = dma_buf;
 	(*mem)->bo = bo;
 	(*mem)->va = va;
-	(*mem)->domain = (bo->preferred_domains & AMDGPU_GEM_DOMAIN_VRAM) &&
-			 !adev->apu_prefer_gtt ?
-			 AMDGPU_GEM_DOMAIN_VRAM : AMDGPU_GEM_DOMAIN_GTT;
+	/* Follow the exporter's placement so a KFD BO isn't moved between domains */
+	if (bo->kfd_bo)
+		(*mem)->domain = bo->kfd_bo->domain;
+	else
+		(*mem)->domain = (bo->preferred_domains & AMDGPU_GEM_DOMAIN_VRAM) &&
+				 !adev->apu_prefer_gtt ?
+				 AMDGPU_GEM_DOMAIN_VRAM : AMDGPU_GEM_DOMAIN_GTT;
 
 	(*mem)->mapped_to_gpu_memory = 0;
 	(*mem)->process_info = avm->process_info;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 2d4d05b601dd..cd61320895f1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -1109,16 +1109,34 @@ static int kfd_ioctl_get_available_memory(struct file *filep,
 					  struct kfd_process *p, void *data)
 {
 	struct kfd_ioctl_get_available_memory_args *args = data;
-	struct kfd_process_device *pdd = kfd_lock_pdd_by_id(p, args->gpu_id);
+	struct kfd_process_device *pdd;
 	struct amdgpu_device *adev;
 	size_t available;
+	u32 domain;
+
+	if (args->flags & ~KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY)
+		return -EINVAL;
 
+	pdd = kfd_lock_pdd_by_id(p, args->gpu_id);
 	if (!pdd)
 		return -EINVAL;
 
 	adev = pdd->dev->adev;
-	available = amdgpu_amdkfd_get_available_memory(adev, pdd->dev->node_id);
-	if (adev->apu_prefer_gtt)
+	if (args->flags & KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY) {
+		if (!amdgpu_amdkfd_secondary_mem_size(adev)) {
+			kfd_unlock_pdd(pdd);
+			return -EINVAL;
+		}
+		available = amdgpu_amdkfd_get_secondary_available_memory(adev);
+		domain = amdgpu_amdkfd_secondary_mem_domain(adev);
+	} else {
+		available = amdgpu_amdkfd_get_available_memory(adev,
+							       pdd->dev->node_id);
+		domain = adev->apu_prefer_gtt ? AMDGPU_GEM_DOMAIN_GTT :
+						AMDGPU_GEM_DOMAIN_VRAM;
+	}
+
+	if (domain == AMDGPU_GEM_DOMAIN_GTT)
 		args->available = ALIGN_DOWN(available, PAGE_SIZE);
 	else
 		args->available = ALIGN_DOWN(available, VRAM_AVAILABLITY_ALIGN);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_crat.c b/drivers/gpu/drm/amd/amdkfd/kfd_crat.c
index f41ed327b5b3..a9f594b9b9fe 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_crat.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_crat.c
@@ -2375,6 +2375,25 @@ static int kfd_create_vcrat_image_gpu(void *pcrat_image,
 	crat_table->length += sizeof(struct crat_subtype_memory);
 	crat_table->total_entries++;
 
+	/* On APUs, the smaller of the VRAM carve-out and GTT. It has its own
+	 * heap type, so user mode that doesn't know it ignores it.
+	 */
+	if (local_mem_info.local_mem_size_secondary) {
+		sub_type_hdr = (typeof(sub_type_hdr))((char *)sub_type_hdr +
+				sub_type_hdr->length);
+		ret = kfd_fill_gpu_memory_affinity(&avail_size,
+				kdev, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY,
+				local_mem_info.local_mem_size_secondary,
+				(struct crat_subtype_memory *)sub_type_hdr,
+				proximity_domain,
+				&local_mem_info);
+		if (ret < 0)
+			return ret;
+
+		crat_table->length += sizeof(struct crat_subtype_memory);
+		crat_table->total_entries++;
+	}
+
 	/* Fill in Subtype: IO_LINKS
 	 *  Only direct links are added here which is Link from GPU to
 	 *  its NUMA node. Indirect links are added by userspace.
diff --git a/drivers/gpu/drm/amd/include/kgd_kfd_interface.h b/drivers/gpu/drm/amd/include/kgd_kfd_interface.h
index d749669f8e6d..841fec9dbc87 100644
--- a/drivers/gpu/drm/amd/include/kgd_kfd_interface.h
+++ b/drivers/gpu/drm/amd/include/kgd_kfd_interface.h
@@ -62,6 +62,7 @@ struct kfd_vm_fault_info {
 struct kfd_local_mem_info {
 	uint64_t local_mem_size_private;
 	uint64_t local_mem_size_public;
+	uint64_t local_mem_size_secondary;
 	uint32_t vram_width;
 	uint32_t mem_clk_max;
 };
diff --git a/include/uapi/linux/kfd_ioctl.h b/include/uapi/linux/kfd_ioctl.h
index 13cceaa634b8..4f37c2ad751c 100644
--- a/include/uapi/linux/kfd_ioctl.h
+++ b/include/uapi/linux/kfd_ioctl.h
@@ -51,9 +51,10 @@
  * - 1.23 - Add profiler control ioctl to enable/disable profiler on a process
  * - 1.24 - Enable SVM no-access attributes
  * - 1.25 - Add  PCI domain in kfd_dbg_device_info_entry
+ * - 1.26 - Add a secondary local memory pool on APUs
  */
 #define KFD_IOCTL_MAJOR_VERSION 1
-#define KFD_IOCTL_MINOR_VERSION 25
+#define KFD_IOCTL_MINOR_VERSION 26
 
 struct kfd_ioctl_get_version_args {
 	__u32 major_version;	/* from KFD */
@@ -122,10 +123,13 @@ struct kfd_ioctl_get_queue_wave_state_args {
 	__u32 pad;
 };
 
+/* Report the secondary local memory pool instead of the primary one */
+#define KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY	(1 << 0)
+
 struct kfd_ioctl_get_available_memory_args {
 	__u64 available;	/* from KFD */
 	__u32 gpu_id;		/* to KFD */
-	__u32 pad;
+	__u32 flags;		/* to KFD, KFD_IOC_AVAILABLE_MEMORY_* */
 };
 
 struct kfd_dbg_device_info_entry {
@@ -428,6 +432,10 @@ struct kfd_ioctl_acquire_vm_args {
 #define KFD_IOC_ALLOC_MEM_FLAGS_UNCACHED	(1 << 25)
 #define KFD_IOC_ALLOC_MEM_FLAGS_EXT_COHERENT	(1 << 24)
 #define KFD_IOC_ALLOC_MEM_FLAGS_CONTIGUOUS	(1 << 23)
+/* With KFD_IOC_ALLOC_MEM_FLAGS_VRAM: place the BO in the secondary local
+ * memory pool (HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY)
+ */
+#define KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY	(1 << 22)
 
 /* Allocate memory for later SVM (shared virtual memory) mapping.
  *
diff --git a/include/uapi/linux/kfd_sysfs.h b/include/uapi/linux/kfd_sysfs.h
index 0b6ce2f3c887..68023835d82b 100644
--- a/include/uapi/linux/kfd_sysfs.h
+++ b/include/uapi/linux/kfd_sysfs.h
@@ -83,6 +83,11 @@
 #define HSA_MEM_HEAP_TYPE_GPU_GDS	3
 #define HSA_MEM_HEAP_TYPE_GPU_LDS	4
 #define HSA_MEM_HEAP_TYPE_GPU_SCRATCH	5
+/* 6 and 7 are used by user mode for banks that it adds itself */
+/* On APUs, the smaller of the VRAM carve-out and GTT. The larger one is the
+ * FB_PUBLIC or FB_PRIVATE bank.
+ */
+#define HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY	8
 
 /* Flag bits in memory properties */
 #define HSA_MEM_FLAGS_HOT_PLUGGABLE		0x00000001
-- 
2.43.0

