Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23AF606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 17:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=H07TQ9UK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAF401124ED;
	Wed,  9 Dec 2026 17:13:49 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E5201124D3
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 17:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=MxzAClSXFqTr88fNrOc/yiwD+Mwc4+CF1i3w3qqgxlI=; t=1796836423; x=2112196423; 
 b=H07TQ9UKtHDlX0HtNsgR+c+SkMhbNa4P9/3C6LTcvXt6j2OISHPrrGh9yoLKtNXwKg+Rv1Q23pS
 JkRBhcJy2oFIqAuWFtJ+EQR3MWYI/ceCAahYUqKt5RtcQKlcPOXVetm31TC2/NxiFBZhgTkkf43QT
 +X+0Z5PIc4dfk55H5IN37HX3aDOHD/nH7xuxgQd3rh9GLS/lBSMdrKcafaf5iAxMcnPIOI9ZtI2bi
 rpnQzrlzMle6oB5bmSnc2RYhAMCQdW0po9RZJURyV98V2vXoiTSCZagb69dbiDfK4UU2bWEV8T4Sd
 5fMSRtksctZ0C4cQDqFHPkU+tu/C7mmmiJXg==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbLEc-000000041sp-22Xs; Wed, 09 Dec 2026 18:13:42 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH v6 4/7] drm/amdgpu: Extend listing of buffer handles with the
 userptr object flag
Date: Wed,  9 Dec 2026 17:13:34 +0000
Message-ID: <20261209171337.57970-5-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
References: <20261209171337.57970-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new flag (AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR) to the
DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES ioctl.

This is required to allow for checkpoint and restore of userptr objects.

The existing struct drm_amdgpu_gem_list_handles_entry is used with the
userptr creation flags places in alloc_flags, while the alignment field
contains the userspace address.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: David Francis <David.Francis@amd.com> # v1
Reviewed-by: Christian König <christian.koenig@amd.com> # v1
---
v2:
 * Fix ioctl name in commit message.
 * Move "is userptr" check to object flag.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c    | 25 ++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.h |  6 ++++++
 include/uapi/drm/amdgpu_drm.h              | 14 ++++++++----
 3 files changed, 35 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 65e7dd4aa14f..8ef04463cf12 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -183,6 +183,9 @@ int amdgpu_gem_object_create(struct amdgpu_device *adev, unsigned long size,
 	*obj = NULL;
 	flags |= AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE;
 
+	if (WARN_ON_ONCE(flags & AMDGPU_BO_INTERNAL_FLAGS))
+		return -EINVAL;
+
 	bp.size = size;
 	bp.byte_align = alignment;
 	bp.type = type;
@@ -610,6 +613,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_device *dev, void *data,
 	bo->preferred_domains = AMDGPU_GEM_DOMAIN_GTT;
 	bo->allowed_domains = AMDGPU_GEM_DOMAIN_GTT;
 	bo->parent = amdgpu_bo_ref(fpriv->vm.root.bo);
+	bo->flags |= AMDGPU_BO_FLAG_USERPTR;
 	r = amdgpu_ttm_tt_set_userptr(&bo->tbo, args->addr, args->flags);
 	if (r)
 		goto release_object;
@@ -1295,14 +1299,23 @@ int amdgpu_gem_list_handles_ioctl(struct drm_device *dev, void *data,
 
 		bo_entry = &bo_entries[bo_index];
 
-		bo_entry->size = amdgpu_bo_size(bo);
-		bo_entry->alloc_flags = bo->flags & AMDGPU_GEM_CREATE_SETTABLE_MASK;
-		bo_entry->preferred_domains = bo->preferred_domains;
 		bo_entry->gem_handle = id;
-		bo_entry->alignment = (u64)bo->tbo.page_alignment << PAGE_SHIFT;
+		bo_entry->size = amdgpu_bo_size(bo);
+		if (bo->flags & AMDGPU_BO_FLAG_USERPTR) {
+			u32 flags;
 
-		if (bo->tbo.base.import_attach)
-			bo_entry->flags |= AMDGPU_GEM_LIST_HANDLES_FLAG_IS_IMPORT;
+			bo_entry->flags = AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR;
+			amdgpu_ttm_tt_get_userptr(&bo->tbo, &bo_entry->userptr,
+						  &flags);
+			bo_entry->alloc_flags = flags;
+		} else {
+			bo_entry->alloc_flags = bo->flags & AMDGPU_GEM_CREATE_SETTABLE_MASK;
+			bo_entry->preferred_domains = bo->preferred_domains;
+			bo_entry->alignment = (u64)bo->tbo.page_alignment << PAGE_SHIFT;
+
+			if (bo->tbo.base.import_attach)
+				bo_entry->flags = AMDGPU_GEM_LIST_HANDLES_FLAG_IS_IMPORT;
+		}
 
 		bo_index += 1;
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
index 33a1bfce79e1..226e0d7b67d0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.h
@@ -100,6 +100,12 @@ struct amdgpu_bo_va {
 	bool				userq_va_mapped;
 };
 
+/* Internal flags growing top-down, while UAPI flags grow bottom-up. */
+#define AMDGPU_BO_FLAG_USERPTR BIT_ULL(63)
+
+/* Update when adding new internal flags. */
+#define AMDGPU_BO_INTERNAL_FLAGS (AMDGPU_BO_FLAG_USERPTR)
+
 struct amdgpu_bo {
 	/* Protected by tbo.reserved */
 	u32				preferred_domains;
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 894fca0a79cc..cf2f78f3878d 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -851,6 +851,7 @@ struct drm_amdgpu_gem_op {
 };
 
 #define AMDGPU_GEM_LIST_HANDLES_FLAG_IS_IMPORT	(1 << 0)
+#define AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR	(1 << 1)
 
 struct drm_amdgpu_gem_list_handles {
 	/* User pointer to array of drm_amdgpu_gem_bo_info_entry */
@@ -866,7 +867,7 @@ struct drm_amdgpu_gem_list_handles_entry {
 	/* gem handle of buffer object */
 	__u32 gem_handle;
 
-	/* Currently just one flag: IS_IMPORT */
+	/* AMDGPU_GEM_LIST_HANDLES_FLAG_* */
 	__u32 flags;
 
 	/* Size of bo */
@@ -875,11 +876,16 @@ struct drm_amdgpu_gem_list_handles_entry {
 	/* Preferred domains for GEM_CREATE */
 	__u64 preferred_domains;
 
-	/* GEM_CREATE flags for re-creation of buffer */
+	/* GEM_CREATE flags for re-creation of buffer or drm_amdgpu_gem_userptr.flags */
 	__u64 alloc_flags;
 
-	/* physical start_addr alignment in bytes for some HW requirements */
-	__u64 alignment;
+	union {
+		/* physical start_addr alignment in bytes for some HW requirements - AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR not in flags */
+		__u64 alignment;
+
+		/* drm_amdgpu_gem_userptr.addr for userptr objects - AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR in flags */
+		__u64 userptr;
+	};
 };
 
 #define AMDGPU_VA_OP_MAP			1
-- 
2.56.0

