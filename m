Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51006606A339
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyocuQ4s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C806710FC5C;
	Tue, 22 Dec 2026 20:20:40 +0000 (UTC)
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com
 [74.125.224.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6677410FC6E
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:34 +0000 (UTC)
Received: by mail-yx1-f52.google.com with SMTP id
 956f58d0204a3-681e52d248bso930380d50.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970833; x=1798575633; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
 b=nyocuQ4s6e/YdRYPqvw4NQxOlcXcR3AxpEgeFAC+JyP5x8U9m30/BuuT8C6atqt4Qv
 uKTmw4wuG2mLviH+C+Rx1AMjAXBUeM9oWPEb/ERkpal2MQJ8KY35Cq6eHM6GzX+BkX00
 RkDghw4P+8qv7lyEKW9bkKUeu9TD7dERkVIXQgR1ig5ONlvTU613Akr+/JIWSmrbccOw
 AGAztyAIDo12p++36dAmQ1UJSuvaVzGhpCRRcK3JG5VEviYqZqu8RJ5dBcGvSzOHE++u
 yeBBU0q/E+jhYDONdU91ubSNmrhzeMh0HpIld3Aum5Iyyjf09uW0GYTqFThojdpO/KJ4
 OmEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970833; x=1798575633;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
 b=hkl3usUNFhTFoJKIDaayf+mI0jWv7fP5IQMvKHqOLpq3ZsTK0xTj7vPeccQ9jhDA7A
 ZLltpN1sOsbQ0HT7vPCFgonb7vQL+BxjHH19lwwsTFK4NQs7c+8+27UMBy9LxD8kOL0d
 3Qdos0LWEjajKjNnP7UfK5I5nRNFlwV4haRj1vkdkNbkSgk7CvWcRsTrKAQEEtFYbp5A
 XQ97sz1I8NxEEwx5+cjSiJE8SDaglcaUnkycXDJblh2us1+GlVzk2lwupYYk5IQKbEm2
 WCic8VL+ijS4RmmA+Bx+nNQ0y5cQJVIfmPrZ2be450yBDc/OJuuzIqBxJ2fqJ/TIGlJt
 /QDQ==
X-Gm-Message-State: AB4q+uFpO9I0WymTkHsyrN8uZNgjogpUmXkp4rDmuFOOi7BtMR57k1wB
 RYewDhL42GVCTpY/8OrE4zhS66GKuvBp1CPrZt1dnP22cA1zR9LMXINR
X-Gm-Gg: AZFdTZea4meY0I+byq6XnE+qukJ1sai5sgBECykAMeCcWVqRYTDhLlYpGbFNz1nOXqu
 B3WXUwwJt54m8BPDnhv/4mIWCT/pWnt2NMw2xTcC7i4Q9QUHrSUledX+2r20tuXTYullaJr0Xpg
 RVClSvsLpZUF58+GMLDNWO+nC5zQ+OkimzWArgdp0CaxMDCJWmJDKIPJvFtgX5JNaKXeyrSLSaM
 eujeoAV1fI9pT1k2KW+CIp2OZk/zOB0Qhtlgsd/FQoiNbmp6kw7PlFlD/HYnhXvzC+QeT1Mb57n
 jQKj8m56TIRD3yXfnKoTPJ5x+mh0CjiCi+WjC7WxPVeQ+pvAZ06ajrd8VWKpulHsw8wj+l2Somm
 AkinGd4fdR92M8xGK4rJddBdFtMi5wbY/uAkcJShaMGMnjv6aqpGM5DukdJtIlhqCE6o6T6XYQw
 RlORcOEpS3GnFTKTMEyThSWl5nnrecRpuU0bg87sqwjBbkJ3tK0B9lMSuJvyFY7jAXKhNlT1Wox
 /3Huwazj0IAFWdfTGjsIbpOFLQ7jj6LYqRwPJW0iIIQIUScmM0LJV8CWGI25wQxd0rNYka849XY
 BCYXh3sh976Ym/jtLYnm2Qfs27VMAfObKkunyeWTF5zusnj9bDzmVMNzDlMIsZuYjtr3hBsDq/e
 vE2GOrqkuQkroWh9rcSlJKQiLYuzYueCmoLWIaF8ovF4oMkB9vi4hKT9dL7ucrCg=
X-Received: by 2002:a05:690e:4889:10b0:681:eea6:4a7e with SMTP id
 956f58d0204a3-6820e999b5bmr798636d50.22.1797970833233; 
 Tue, 22 Dec 2026 12:20:33 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2ed63b0sm52634147b3.31.2026.12.22.12.20.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:32 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:31 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:28 -0500
Subject: [PATCH RFC 2/5] drm/radeon: make ring and IB writes visible to the
 GPU on parisc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-2-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3778; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cY5i4Y+B4nxpMHnmzZiLpmvh8ZQ1crlvY9cmGXv83h0=;
 b=kA0DAAoWrOspdAyaTpcByyZiAGsq24uh3n0hscvdnrAzwf84t7nkcKN5heegmH3aTm9C8088j
 oiRBAAWCgA5FiEEXq8hBJqGuKVMyxv6rOspdAyaTpcFAmsq24sbFIAAAAAABAAObWFudTIsMi41
 KzEuMTIsMiwyAAoJEKzrKXQMmk6XpQIBAMWmWA9IK943JIKkw8WLm1l/ZE7Kerpc3GXFRiwd8c6
 mAP9KVPjRkwlTPLxJX7/sqZRe5aaOwqCyQtpGT73SbkAECg==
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon writes the CP ring and indirect buffers through ttm_bo_kmap(),
which vmap()s the GTT pages of multi-page buffers. On CPUs with
virtually indexed data caches the vmap alias can sit in cache lines
that DMA does not snoop. On PA-RISC, the IOMMU programs each mapping's
coherence index from the linear-map address of the page, not the vmap
address the CPU wrote through. The GPU then fetches stale ring or IB
contents and the ring test or IB test times out. On an HP C8000
(PA8900, Pluto IOMMU), a Radeon 9100 (R200), a Radeon 7500 (R100) and
a Radeon HD 4650 (RV730) all fail the ring test.

Flushing the vmap alias with flush_kernel_vmap_range() fixes that, but
on PA8800/PA8900 it flushes the whole data cache on every CPU with an
IPI. Doing that for the ring and each IB made every DRM_RADEON_CS ioctl
take about 10 ms.

Instead, have radeon_bo_kmap() return the linear-map address of a cached
GTT BO on parisc when its pages are physically contiguous. The GPU's
snoop finds those lines, so no flush is needed. On the C8000 the rings,
the IB pool and the writeback page were all contiguous. If a BO's pages
are not, warn and vmap() them as before; the ring and IB tests then
catch a ring or an IB pool that the GPU cannot see.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_object.c | 44 ++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index bf94fa86f29c..b8975895e6bd 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -36,6 +36,7 @@
 
 #include <drm/drm_cache.h>
 #include <drm/drm_prime.h>
+#include <drm/ttm/ttm_tt.h>
 #include <drm/radeon_drm.h>
 
 #include "radeon.h"
@@ -215,6 +216,38 @@ int radeon_bo_create(struct radeon_device *rdev,
 	return 0;
 }
 
+/*
+ * ttm_bo_kmap() vmap()s a buffer of more than one page. PA-RISC DMA snoops
+ * the cache at the kernel linear-map address, so writes through the vmap
+ * alias must be flushed, and flush_kernel_vmap_range() on PA8800/PA8900
+ * flushes the whole data cache on every CPU. If the pages of a cached GTT
+ * BO are physically contiguous, return their linear-map address instead,
+ * which needs no flush. TTM allocates the largest blocks it can, so only
+ * fragmented memory should break up a BO as small as the ring.
+ */
+static void *radeon_bo_kmap_linear(struct radeon_bo *bo)
+{
+	struct ttm_buffer_object *tbo = &bo->tbo;
+	struct ttm_tt *ttm = tbo->ttm;
+	unsigned long i, pfn;
+
+	if (!IS_ENABLED(CONFIG_PARISC) || !tbo->resource ||
+	    tbo->resource->mem_type != TTM_PL_TT || !ttm || !ttm->pages ||
+	    !ttm_tt_is_populated(ttm) || ttm->caching != ttm_cached)
+		return NULL;
+
+	pfn = page_to_pfn(ttm->pages[0]);
+	for (i = 1; i < ttm->num_pages; i++) {
+		if (page_to_pfn(ttm->pages[i]) != pfn + i) {
+			dev_warn_once(bo->rdev->dev,
+				      "GTT BO is not contiguous, its kernel mapping is not coherent\n");
+			return NULL;
+		}
+	}
+
+	return page_address(ttm->pages[0]);
+}
+
 int radeon_bo_kmap(struct radeon_bo *bo, void **ptr)
 {
 	bool is_iomem;
@@ -231,11 +264,14 @@ int radeon_bo_kmap(struct radeon_bo *bo, void **ptr)
 		}
 		return 0;
 	}
-	r = ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size), &bo->kmap);
-	if (r) {
-		return r;
+	bo->kptr = radeon_bo_kmap_linear(bo);
+	if (!bo->kptr) {
+		r = ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size),
+				&bo->kmap);
+		if (r)
+			return r;
+		bo->kptr = ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
 	}
-	bo->kptr = ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
 	if (ptr) {
 		*ptr = bo->kptr;
 	}

-- 
2.56.1

