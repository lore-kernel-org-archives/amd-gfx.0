Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A838E606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KBa8pjGo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9E3010FC71;
	Tue, 22 Dec 2026 20:21:09 +0000 (UTC)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5814710FC57
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:39 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b8f515db4bso10656397b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970838; x=1798575638; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5xkYu6MIIKYvzxv5nA2hyKWeElt99I1U+wK2I/I6DRE=;
 b=KBa8pjGoWN4ixNGKV8IufboAcYmPv4LQjzcx3cOQTcw/AsMsBpIFEm9aJOz1pO+tkN
 y2QCqpL9hIuIOw1YkPPhTuHEN9SD+1y8DdoacRcTAqal33khFB/IPAagnYpUHqK9D1GG
 tC2KbtFZeGaOjnC8k5hH6iKZCBT3xrktS9EUra22SyZpm+nvsLG+h6lNXC7BRvmZMwUc
 VaIw6d1GvErN4Itbc4Ry+4Pzg73spO4vE86Vc3ZHb/y/GvWbYUwJN9zzbgeaeR3feXMI
 CtP3aJ2LO/BoghCYINRwy64yyhHqw3EIxwaimcpWzFTuSPR6sSk1/zP3lgszz1bSa8NQ
 kmqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970838; x=1798575638;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5xkYu6MIIKYvzxv5nA2hyKWeElt99I1U+wK2I/I6DRE=;
 b=Y1zDuScEH99DCkOBCPBj+EXgdZdckFbdJQOiDBMZ1iwZB+HW7skklA3AMdXYIBAVJg
 A1TvVh7ba2Yzx1oUr+N7pOYfPOiorH/jPuc3JE0DGTOHKFYhv1/I97rWUt8GrZ/dsoPI
 2U4QmVtwYUO2KTTtgCYn1VZfqOZaTIsMJcHJeyqkyRZ6dX44oEFbdsEyNnrmqL4sxRfb
 mfCF+iJ9n9ECUBNolt++iGau3N13gpkVF55nX4zj9gb6Cb47lQw0b4/33ya2ftKdvLgk
 3O5YO10JuSww4QOAD/5q8HAwIO5JRbXrm2yxg5nrwftVoGEcliP8Thm8YMs1757B9Hf1
 lT8A==
X-Gm-Message-State: AB4q+uGDCa4Sj1Ej6bHaPn1Kj2ZqmnVAxYyPsLSm4V+J07DKy7nYS1Se
 I/8EOEKBKBPTSgbzNmoQOJcM42NODSo2YFsOSHIIDRNhLyDbcHfTzz/O
X-Gm-Gg: AZFdTZfnMD8RRo8xUWYV4BH26zzpm/mHxVsPvJXfUjShhlZEljmsnkwgBPmN4FMcd1S
 0fLWVL2o3Pows7YPX7XiTpsDgkZzsumllo67DNe2UReH8HIiLe1RzH8Rj1jXJ5GWt6x+Ksn6fvi
 17ZeIUEdXuzarpoEf7za8ObxQdThqpn0o3qAOuPay4VRJPN0E1UX0DixUrethTSFgTFPELCSGk3
 3oJMRNByqPQBdMKYysadCOvYyFZmlsf9n3fRmV6ixWwKlxUXN2Ljje1NzWPKPIVk/dtHCz6aAKX
 XsuGq4161cRFDxoPyeT8WgV250zbLEDlAC08hO3Esp2e7KgDv+MZnttVJhMJW1ijQUMmqRZmcBq
 Xf+i3TzqanJJjL4t/Bp7N8cbfe6GGdMS1ZYxLLfwwv1vXravFW+sGcLNZ0Gg430+rUEwjcF6/hd
 PLAMnHQxs2ulkxErjms+e1EXIZwVUdC0bPx5f8KhceT5pV6oJi7k6UXjBieea5TRy1jlrfFpBuN
 e37RXRUHSgkDuXGBNkl7+FHJJoOrs4FX2v/qj2vHt9hr306z+ZFvZ4U5cSSE0NxrW4WerqMngR+
 DSbX9SawOk4TwqcVLay5OOBZ8SDDSafOcTnFnvJS2OleWH1ILoT2TcRrcMnGryljFFu3Q6RGxkR
 zsJIR5Hb8kdGeNfJtB4xgoEAlvrLk1A64sO2wpDztJHF52kbwn32Ea5pkMMh2NZI=
X-Received: by 2002:a05:690c:388:b0:8b4:fc2d:2fbc with SMTP id
 00721157ae682-8b9193229a4mr8417627b3.17.1797970838130; 
 Tue, 22 Dec 2026 12:20:38 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b9236de8cfsm5105897b3.20.2026.12.22.12.20.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:36 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:35 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:30 -0500
Subject: [PATCH RFC 4/5] drm/radeon: flush userspace aliases of GTT BOs in
 each command stream
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-4-116577b78bd9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3834; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0+lmigsU+40zzWixB7DsMbHPY111qaf0GQBchcNjj9M=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnfnPFPljWN++iFR/RRHwSfhiMthly/naCx+ddb5Q
 WxjmPDpjoksDGJcDJZiiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGDFwcQrAVGsdYPjv8WSJs4CSiMTuJ6GV1RV/XKSt54SdLig7czTx04l1G67JMvyPr5HJKc2
 8rqrF937L8bvtKwyrK6dOWVl/0iilTVnp9SMmAA==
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

Userspace maps GTT BOs cached at arbitrary cache colors. On PA-RISC
the GART snoops the cache at the kernel linear-map address, so lines at
the userspace color are not coherent with the GPU in either direction:
Mesa's query buffers read back the values the CPU wrote into them, not
the GPU's results (piglit occlusion-query-discard,
ext_timer_query-time-elapsed). A whole-cache flush on every submission
hides this.

Flush the userspace aliases of every GTT BO in a command stream once it
is validated, with flush_mapping_user_aliases().

This finds only mappings made through the DRM device. It misses a BO
that is mmap()ed through its dma-buf, and userptr BOs, whose pages
userspace mapped before radeon saw them. Mesa's r600 driver does not
expose userptr on big-endian.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c     |  3 +++
 drivers/gpu/drm/radeon/radeon_object.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_object.h |  5 +++++
 3 files changed, 37 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 2b3a2e3377ff..1bbd7db63e19 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -203,6 +203,9 @@ static int radeon_cs_parser_relocs(struct radeon_cs_parser *p)
 	if (need_mmap_lock)
 		mmap_read_unlock(current->mm);
 
+	for (i = 0; !r && i < p->nrelocs; i++)
+		radeon_bo_flush_user_aliases(p->relocs[i].robj);
+
 	return r;
 }
 
diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index b8975895e6bd..ef7ed80d5cf4 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -30,6 +30,7 @@
  *    Dave Airlie
  */
 
+#include <linux/cacheflush.h>
 #include <linux/io.h>
 #include <linux/list.h>
 #include <linux/slab.h>
@@ -288,6 +289,34 @@ void radeon_bo_kunmap(struct radeon_bo *bo)
 	ttm_bo_kunmap(&bo->kmap);
 }
 
+#ifdef CONFIG_PARISC
+/**
+ * radeon_bo_flush_user_aliases - write back and invalidate userspace's
+ * cached mappings of a GTT buffer object
+ * @bo: buffer object, reserved
+ *
+ * Call this before the GPU uses @bo; see flush_mapping_user_aliases().
+ */
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
+{
+	struct ttm_buffer_object *tbo = &bo->tbo;
+	struct address_space *mapping = tbo->bdev->dev_mapping;
+	struct ttm_tt *ttm = tbo->ttm;
+	pgoff_t first;
+
+	if (!mapping || !ttm || !ttm_tt_is_populated(ttm) ||
+	    ttm->caching != ttm_cached || !tbo->resource ||
+	    tbo->resource->mem_type != TTM_PL_TT)
+		return;
+
+	/* 0 if the BO has no mmap offset, so userspace cannot map it */
+	first = drm_vma_node_start(&tbo->base.vma_node);
+	if (!first)
+		return;
+	flush_mapping_user_aliases(mapping, first, ttm->num_pages, false);
+}
+#endif
+
 struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo)
 {
 	if (bo == NULL)
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index d7bbb52db546..ac4eac949a2f 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -141,6 +141,11 @@ extern int radeon_bo_create(struct radeon_device *rdev,
 			    struct radeon_bo **bo_ptr);
 extern int radeon_bo_kmap(struct radeon_bo *bo, void **ptr);
 extern void radeon_bo_kunmap(struct radeon_bo *bo);
+#ifdef CONFIG_PARISC
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo);
+#else
+static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo) { }
+#endif
 extern struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo);
 extern void radeon_bo_unref(struct radeon_bo **bo);
 extern int radeon_bo_pin(struct radeon_bo *bo, u32 domain, u64 *gpu_addr);

-- 
2.56.1

