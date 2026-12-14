Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DC4606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUzTUw+8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A36610ECAA;
	Mon, 14 Dec 2026 21:10:04 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA53810E7CF
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 21:09:52 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b0ca1ebc8bso410227b3.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797282592; x=1797887392; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RHILfa2REZLuwtgUKVr6pGrGhWpbYxLPfxjk5UmTYRU=;
 b=mUzTUw+8wTGY7GBQFOXnxg1JNOwL7YJR0U/Ga4ay0ggWaWtsYPq+h7gl9mkL4RtB07
 1WrXc13zWzIrnQUAN/I8iWop5/UTJTCiusm0dcxf5E1LbLEfjz5YOhizDMEJ43JHZQwZ
 iY5DssdZQbHuGJmZ7ocFEFwIXWn5PtOFxCnPaIIoDOiUE38NfKdW4rWucmwPPDGaQUgO
 YsDWBKTonASc3JlJbFM4rViQOaNkCF5vcST/9jgU3jVE1WhAw0oiQkeyg31dxSIv2Rv2
 mo6nVqae52NqB9ZRc6kF0dZUYjJlb4KxGyHgtanF2DgVAy3J1XpjYHN2pU4KzkV+A/yY
 MaKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282592; x=1797887392;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RHILfa2REZLuwtgUKVr6pGrGhWpbYxLPfxjk5UmTYRU=;
 b=nQA6OCQb3qVWGfxaHOA9vTEZRd80SUHK0pmIKxbAlZtxgy7HmcjhFrubvXJhFkMjKi
 iTIvU8/xiWbr0ORCRPXl9TzInyATvtPeOq845nrTirqvalZpnMqzZg5aTWWeRncfRgX4
 MhJj5+SBy5GVPwqJIAoz7QTP7o89XatWqmSuWZh5FnwQy7ZWn6lafx6/OGoJ0cXqpiTt
 CbBClVPyQ0H44Eqdeu/yrujDdQEoPyKNNru5F4dWqWUabqqvXF3dvvP7bEr7AH3jH78F
 FSfjQ7fa0b8rA9C/YejF7+RpFYZHyrtBqfvKFJIWXRUaTry+u5LLRJi0WoOayvJRyndP
 2drA==
X-Gm-Message-State: AB4q+uFseyOyH/re+3PYm6uENhTQI1tt6A+IPCuuQQIifiRlynmhQjwu
 a+qUMyo0fkrHoJLf19KX4XYEHEoyLLswYeYlpeDDBlNx7Wcdh9J5Z0UX
X-Gm-Gg: AZFdTZd7/J46gZsk19483HqEEChaKczkGhJp6b0gO5vFEENgLQonmZu6ZkKhK3GPbNZ
 RLZP661EMpyrfkCZl5Vo0u9FJU0mdMpkq+xmOZ0vKCGu9aVOhx/pPDtKV0f2dSOqQkbVnxKMp6q
 zUzsh2tfBIcbGJavis/G26lRrygUWRN/JpIMxetQrLidaJWby3aaIieiT4yZGOHK1KeocDiECw3
 usl8xLO+tOGwiXMtivopiSDo4UrQXETWYP4LIS8n7Z239cuyIEyOcbFO6WOy2CFrn9YbOUZifgO
 CpWd7cFZ7jVcR/1XbGU32+pWsgQD1OwttZAT7/vwMj1ghyGbF9jp94tpA+OkM5I8hwvOyBDjQd1
 WNjOMLKQwTf/+6BGkpq1nQgZGzuTKFDDtp2+R87fNMNsKeW/VgCMUz85SSeFbTHUk3OGnSwzFz3
 1cphxEDADLkiHEUxYphS9JJ8ZEj+BL6aXdYeYiL/IvrK40Rs3iS8/JshAzOKZMeRNWprHcEkxXj
 PMgcnsmjc90IxZIAC5R0scPCmrFJd/L6Q7muKR8p24dZlxge5WrjU5qEcytO1Xr5LlMzyhoTGKQ
 tg6bBLbFM3206S2b4OLhar/iuZLkvu1JGauLLLSzcud+vW+7xh1qVeaTwZevv0+pCzNvIRp+ntL
 O/4xizRWJZy5GPJobD5LfVkC3kEVEZuv4niSwkm9HkQ==
X-Received: by 2002:a05:690c:c3a4:b0:8b0:a352:f994 with SMTP id
 00721157ae682-8b7a543a939mr1070007b3.10.1797282591670; 
 Mon, 14 Dec 2026 13:09:51 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b67a37asm30476947b3.3.2026.12.14.13.09.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:09:50 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:48 -0500
Subject: [PATCH v5 1/4] drm/amdgpu: fix IB content read in the devcoredump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-1-20eb1499f00b@gmail.com>
References: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9310; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=Fe++M0XMzktngMczf16RFKA/hCiZ+3kaaJ9zrbuJTxw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomWkXXo3mdu8yP4kaS9wRsdTyqLWQdlY7GXrkQvhn
 0Susizu+MjCIMbFMFNMkSVuvSLLrLYdS31OS/+CmcPKBDZEpIEBCFgY+HIT80qNdIz0TLUN9QyB
 DB2jeIicHoNGZnFxaWqRblpBkUNefkliSWZ+XrFefkFqXkF6gV5aZlpJRkZ+UXEq0Ai9vNQSU1d
 HNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dLcwYuTgGYa1Q8GX4x3WwyClwj/+
 PhJd8pK9/PXsYbelypKFXi7Fm1AGeHvPvLGBm+2J1PlHvveE7PoKtwx7agHa3njrLXbT/Q8GZZr
 p70dmNOAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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

amdgpu_devcoredump_print_ibs() has several problems when reading the
contents of the IBs of the hung job:

- PRT mappings have a bo_va with no BO behind it, so an IB address that
  falls into a PRT range dereferences a NULL BO in both the lock loop
  and the copy loop.
- A BO without a resource (e.g. purged) is dereferenced via
  tbo.resource->mem_type.
- The offset into the BO ignores mapping->offset, so for a mapping that
  does not start at the beginning of its BO the wrong data is dumped.
- There is no check that the IB lies within the mapping, so a bogus IB
  address or size from a misbehaving process reads outside the mapping,
  possibly past the end of the BO.
- ttm_bo_kmap() maps the entire BO, which needlessly vmaps large BOs,
  and the mapping is stored in abo->kmap, clobbering any kernel mapping
  the driver already holds there.
- BOs with AMDGPU_GEM_CREATE_NO_CPU_ACCESS that have been moved to GTT
  are skipped, while BOs in CPU invisible VRAM without that flag fail
  in ttm_bo_kmap(), and doorbell and MMIO remap BOs without it are read
  as registers through ttm_bo_kmap().
- VRAM is read through the device of the hung job, but KFD maps BOs in
  the VRAM of other devices in the XGMI hive into the VM directly, so
  their contents are read from the wrong device.
- CPU invisible VRAM is read through amdgpu_device_mm_access() in a
  single call per contiguous block, which keeps interrupts disabled
  for as long as it takes to read up to megabytes of IB.
- The CS ioctl accepts an IB address that is not dword aligned, for which
  amdgpu_device_mm_access() returns without reading anything, so the
  uninitialized ib_content buffer is dumped.
- IBs in system memory are copied as bytes but printed as dwords, so
  on a big endian host they are dumped byte swapped.

Skip mappings with no BO, BOs with no resource and IBs that are not
dword aligned, honor mapping->offset, and check that the IB lies within
its mapping, which amdgpu_vm_verify_parameters() already keeps within
the BO. Zero ib_content, since amdgpu_device_mm_access() doesn't
report failure.

Read VRAM through the device the BO belongs to, using the CPU visible
aperture where it can and MM_INDEX/MM_DATA for the rest, as
amdgpu_device_vram_access() does. The aperture gives the bytes as they
are in VRAM while MM_DATA gives dwords, so convert the former to host
byte order. Read it 4 KiB at a time, and within drm_dev_enter(), since
the aperture path doesn't check for unplug. For GTT, and for system
memory whose pages are already allocated, kmap only the pages covering
the IB into a local map object, and convert them to host byte order as
well. Skip every other placement: GDS, GWS and OA have no CPU view (and
an unvalidated GDS BO in system memory would have its pages allocated by
ttm_bo_kmap()), and doorbell and MMIO remap BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 136 ++++++++++++++++++-----
 1 file changed, 109 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..f093f924986b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -24,7 +24,9 @@
 
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -209,6 +211,30 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
 	}
 }
 
+static struct amdgpu_bo *
+amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
+{
+	/* PRT mappings have a bo_va with no BO behind it. */
+	return mapping ? mapping->bo_va->base.bo : NULL;
+}
+
+/*
+ * Read VRAM into dwords in host byte order. The CPU visible aperture gives
+ * the bytes as they are in VRAM, while MM_DATA gives dwords.
+ */
+static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
+					 loff_t pos, u32 *buf, size_t size)
+{
+	size_t count = amdgpu_device_aper_access(adev, pos, buf, size, false);
+
+	for (size_t i = 0; i < count / 4; i++)
+		le32_to_cpus(&buf[i]);
+
+	if (count < size)
+		amdgpu_device_mm_access(adev, pos + count, buf + count / 4,
+					size - count, false);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -259,10 +285,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 
 			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
-			if (!mapping)
+			abo = amdgpu_devcoredump_mapping_bo(mapping);
+			if (!abo)
 				continue;
 
-			abo = mapping->bo_va->base.bo;
 			r = drm_exec_lock_obj(&exec, &abo->tbo.base);
 			drm_exec_retry_on_contention(&exec);
 			if (r)
@@ -271,51 +297,107 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
 		bool emit_content = false;
 
-		ib_content = kvmalloc_array(coredump->ibs[i].ib_size_dw, 4,
-					    GFP_KERNEL);
+		/* amdgpu_device_mm_access() can fail without telling us. */
+		ib_content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
+				      GFP_KERNEL);
 		if (!ib_content)
 			continue;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
-		if (!mapping)
+		abo = amdgpu_devcoredump_mapping_bo(mapping);
+		if (!abo || !abo->tbo.resource)
 			goto output_ib_content;
 
-		abo = mapping->bo_va->base.bo;
-		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE;
+		if (va_start + size >
+		    (mapping->last + 1) * AMDGPU_GPU_PAGE_SIZE)
+			goto output_ib_content;
 
-		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
+		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
+			 mapping->offset;
+
+		/*
+		 * Userspace can submit an IB at an address that isn't dword
+		 * aligned, which the VRAM access helpers refuse to read.
+		 */
+		if (!IS_ALIGNED(offset, 4))
+			goto output_ib_content;
+
+		switch (abo->tbo.resource->mem_type) {
+		case TTM_PL_VRAM: {
+			/*
+			 * The BO can be in the VRAM of another device in the
+			 * XGMI hive, which KFD maps into this VM directly.
+			 */
+			struct amdgpu_device *bo_adev =
+				amdgpu_ttm_adev(abo->tbo.bdev);
 			struct amdgpu_res_cursor cursor;
+			int idx;
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+				break;
 
 			off = 0;
-
-			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
-				goto output_ib_content;
-
-			amdgpu_res_first(abo->tbo.resource, offset,
-					 coredump->ibs[i].ib_size_dw * 4, &cursor);
+			amdgpu_res_first(abo->tbo.resource, offset, size,
+					 &cursor);
 			while (cursor.remaining) {
-				amdgpu_device_mm_access(adev, cursor.start,
-							&ib_content[off], cursor.size,
-							false);
-				off += cursor.size / 4;
-				amdgpu_res_next(&cursor, cursor.size);
+				/*
+				 * The MM_INDEX/MM_DATA fallback for CPU invisible
+				 * VRAM keeps interrupts disabled for the whole
+				 * call, so read 4 KiB at a time.
+				 */
+				u64 len = min_t(u64, cursor.size, SZ_4K);
+
+				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
+							     &ib_content[off], len);
+				off += len / 4;
+				amdgpu_res_next(&cursor, len);
+				cond_resched();
 			}
+			drm_dev_exit(idx);
 			emit_content = true;
-		} else {
-			r = ttm_bo_kmap(&abo->tbo, 0, PFN_UP(abo->tbo.base.size),
-					&abo->kmap);
+			break;
+		}
+		case TTM_PL_SYSTEM:
+			/* Don't allocate the pages of a BO just to dump them. */
+			if (!abo->tbo.ttm || !ttm_tt_is_populated(abo->tbo.ttm))
+				break;
+			fallthrough;
+		case TTM_PL_TT:
+		case AMDGPU_PL_PREEMPT: {
+			struct ttm_bo_kmap_obj map;
+			unsigned long first = offset >> PAGE_SHIFT;
+			bool is_iomem;
+
+			/*
+			 * Map only the pages backing the IB, into a local map
+			 * object so a kernel mapping held in abo->kmap is left
+			 * untouched. None of these placements is iomem.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
-				goto output_ib_content;
+				break;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
+			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
+			memcpy(ib_content, kptr + offset_in_page(offset), size);
+			for (int j = 0; j < coredump->ibs[i].ib_size_dw; j++)
+				le32_to_cpus(&ib_content[j]);
 
-			amdgpu_bo_kunmap(abo);
+			ttm_bo_kunmap(&map);
 			emit_content = true;
+			break;
+		}
+		default:
+			/*
+			 * GDS, GWS and OA have no CPU view, and doorbell and
+			 * MMIO remap BOs are registers.
+			 */
+			break;
 		}
 
 output_ib_content:

-- 
2.56.1

