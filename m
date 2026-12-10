Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF8F606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 16:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpnsivrR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4934E112BE7;
	Thu, 10 Dec 2026 16:13:49 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4ABB112C2C
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 16:13:43 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b335eeb340so8287437b3.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 08:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796919223; x=1797524023; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4qq0oz4kdiCQ31ENaA6UVU7g8jVMggR+OOIgFyqqz4g=;
 b=DpnsivrRcxKZ6jjJUEdjZmrdau/lulwj14hJPeP3vsB8KoOgNsK/oK470L18PKW7zY
 p7JqkKk+5/bxD6H4uSTNUnl0YWvvM4oyVgQbvQDh9Nw8v/n6eDebOkGmEk8Lq7bZXAda
 ztTX2/PAYXIxhnTxvnx4yojxNAKJHr/WBLqWpaGxYzbMBZSOr2fZsCTCxEiqF51UBHZj
 IM8526aHcjhyyxhm7jXiYJHFw2g3MLDVVlg2aM4Pn80CKZe+CeBBoyq6mHOEhFaGhAue
 f2mjm9BnwNXD07yNJhR5jP1l7U3lXLHMqxyx6xuOcFh7Y0GYx0DUTjfTqEtyzM6AZK7B
 IdRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919223; x=1797524023;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4qq0oz4kdiCQ31ENaA6UVU7g8jVMggR+OOIgFyqqz4g=;
 b=VUP/ftegV1151M685MZiFncNxWKOQdKZ8W+fa1jPBnlknhaM+ybsIb9QU3LeEhLVYe
 d/PwCHElh4YOMzQkJMqQvN44B4RMefx1/XeTlOki3JA4M+uhyP6tEUEAiWQQZraCxsjY
 ZivJnEKxHSmgV58TxFKEkOHkfHJdnYWGUbV5/Lp7ajYS+/A8o+iW8o8hhdqXLzjl2qMp
 bCoBhwt2BCdVKb1v2/ZRgMxVm/lJwgqyEhDP4/TrT2jijaPmbhTPbEo80w6ioqjkkbdm
 SDT3kpPrTK36NeGYsIwGDMoIKUaOR49kgzeJVXeMuSPp+BmqqfQLVVeEimTeHwVspC23
 Ce8g==
X-Gm-Message-State: APuU4Z8GJ0Hfk96vCF4BSVRpFVt1UjXCtqZJy81MuUWEUOwHDTZHRakb
 wYYgCuNIcNqRQ4fLlgyl6swEk8/QWy5w2u3XouYGXltaMkzqpIhENvTb4G6/8yvt
X-Gm-Gg: AZFdTZfzzxFRw66I96pZO7CnB8+e6qP15rTyfVrAsH822Lvp8u4mHZcHlwtl51qav18
 eF51Xy9m2ZObps/ll/zuamidSBd3WVom/AoU4legbvZz+f2f3BNX/0XW1Gwk2xsRc+zfmiPeEgZ
 mW1XDVJt7nZfTxN86kMq5nUeS1d77pp8kDINzWLKgsIjm5Bkj7MrfMs2hoL3KKBQBtXIwO1IfNX
 tvSq4DjhQC6+RmADwHKOWWMgz15oEfSoNbmSEZyBbuIFaTJu4uSrGjTX7AYKUP7c7BSG0FiUf6v
 cSuAA/nmYrcXz19rgxF+PgsIOyAqEg/I51Z9Ai7h9szEHzb/09cIXA2h0xuWFQ2+JowUbObHOoU
 Iusv4EY/ca9+KaAy9OIFpcc+ET9O3oMBoAtcmxA4CvhZupXlNlZU10Jn6ZgWlURlAWVb5obUtZT
 pB/Y52T9V8BefFUT4QOmFPJArf6CkfC0QcNUbo79EmKmMosnx2oHDORD1VD8hfFUJrNvxAtyZna
 +v93bztye7jIpkOs1qYjF2opd2yDfEo35dIfw2Z8qZFI12Ujmrmbyq25iH1mZ8ozHjDfvPUWQQV
 SDs7HxRCg+Gdkb2YhPM7tBi8u/WLkiDlo0jsmqQ0w1+LPD3zuusqLfYpaWxJ0eggXz9I6JW/alq
 JQJRn6pzKGtSBDa1aNYhHG3J81WNxz11wqy6mXQS/iqRiW+vg1gVk0+kGD20dvcg=
X-Received: by 2002:a05:690c:c616:b0:8b3:615b:71d5 with SMTP id
 00721157ae682-8b735b92b45mr18661157b3.107.1796919222644; 
 Thu, 10 Dec 2026 08:13:42 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b73690b611sm25910427b3.0.2026.12.10.08.13.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:13:41 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Thu, 10 Dec 2026 11:13:39 -0500
Subject: [PATCH v2 1/2] drm/amdgpu: fix IB content read in the devcoredump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-amdgpu-devcoredump-fixes-v2-1-1ed5c3eed76b@gmail.com>
References: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
In-Reply-To: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6297; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=WTinNh6Bk7Kt2uEXq9IHtVAxUu+KzSJbrDgKTI3Zp7U=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlzm+eImuTMW2v96bPS901Pvt/0f41R22J2xedb97/L
 /gvyfZw7/jIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrRAIY/sr2ZSpJur
 jWL5ddo+KpH3NK5cTZ4v5rby5HLe3yLZToecfIME+/Z5LZ+yqr83tvaiS3Tpx+YRHbUWmL9hD3D
 V2mIq/WMwIA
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
  in ttm_bo_kmap().
- The CS ioctl accepts an IB address that is not dword aligned, for which
  amdgpu_device_mm_access() returns without reading anything, so the
  uninitialized ib_content buffer is dumped.

Skip mappings with no BO, BOs with no resource and IBs that are not
dword aligned, honor mapping->offset, and check that the IB lies within
its mapping, which amdgpu_vm_verify_parameters() already keeps within
the BO. Zero ib_content, since amdgpu_device_vram_access() doesn't
report failure. Read VRAM through amdgpu_device_vram_access(), which
uses the CPU visible aperture where it can and MM_INDEX/MM_DATA for the
rest, and kmap only the pages covering the IB into a local map object
for everything else.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Acked-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 79 +++++++++++++++++-------
 1 file changed, 56 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..693c05cb845c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -209,6 +209,16 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
 	}
 }
 
+static struct amdgpu_bo *
+amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
+{
+	/* PRT mappings have a bo_va with no BO behind it. */
+	if (!mapping || !mapping->bo_va)
+		return NULL;
+
+	return mapping->bo_va->base.bo;
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -259,10 +269,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
@@ -271,50 +281,73 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
 		bool emit_content = false;
 
-		ib_content = kvmalloc_array(coredump->ibs[i].ib_size_dw, 4,
-					    GFP_KERNEL);
+		/* amdgpu_device_vram_access() can fail without telling us. */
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
+		if (abo->tbo.resource->mem_type == TTM_PL_VRAM) {
 			struct amdgpu_res_cursor cursor;
 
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
+				amdgpu_device_vram_access(adev, cursor.start,
+							  &ib_content[off],
+							  cursor.size, false);
 				off += cursor.size / 4;
 				amdgpu_res_next(&cursor, cursor.size);
 			}
 			emit_content = true;
 		} else {
-			r = ttm_bo_kmap(&abo->tbo, 0, PFN_UP(abo->tbo.base.size),
-					&abo->kmap);
+			struct ttm_bo_kmap_obj map;
+			unsigned long first = offset >> PAGE_SHIFT;
+			bool is_iomem;
+
+			/*
+			 * Map only the pages backing the IB, into a local map
+			 * object so a kernel mapping held in abo->kmap is left
+			 * untouched.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
 				goto output_ib_content;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
+			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
+			kptr += offset_in_page(offset);
+			if (is_iomem)
+				memcpy_fromio(ib_content,
+					      (void __iomem *)kptr, size);
+			else
+				memcpy(ib_content, kptr, size);
 
-			amdgpu_bo_kunmap(abo);
+			ttm_bo_kunmap(&map);
 			emit_content = true;
 		}
 

-- 
2.56.1

