Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E863606A33E
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVljJTyw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4F0410FC74;
	Tue, 22 Dec 2026 20:21:12 +0000 (UTC)
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com
 [209.85.128.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A06410FC74
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:21:07 +0000 (UTC)
Received: by mail-yw1-f175.google.com with SMTP id
 00721157ae682-8b90f99dfb4so12564127b3.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970866; x=1798575666; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cV+vpQKXOgHWXE6z3oYPhAUEffddY/69eAoTbzThS7M=;
 b=bVljJTywnri5NdEwWfQb+8Fs8tXH1F5fPk63YA+Pys9P9Z1/Z6JIXhJ9yzUY6PpFrL
 ewEtvzDFsPDoh+MWUXKP0EtYhBkDjsq+q2tlVhTqciQHaGmJRaOjp9pT6bv3hW+Pl0Rk
 s9kEXukrkyIfRiOKRe3bhsaIEl3iGjSLqzHHMPTjwVpiDeiC11l5G0nPS+5Xw5fizYp4
 J5qHjhuDbb3kNnia5QOLD2JgbNILzkWq3pz9Rg2Yp4mJhWyq2mtUfgeooSNYicMJskVL
 Im9Tg0NAKJltluPX/gLlgcaN19m5I4hWRC8ZAk2kvqPXCZOMnlog4WhUWjf9KJeZtWcJ
 BPbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970866; x=1798575666;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cV+vpQKXOgHWXE6z3oYPhAUEffddY/69eAoTbzThS7M=;
 b=Qrc4/zf7sn546uS5cBZ88UFccLF76UMtPP5VhsMz6OX/yOq1nAQIfJPRGEKtjHdK/M
 hMA2OrqL/BSMEGF8yahcakcsijJeCC/TvT99ymSyCCCkrvFFEuzLD/5Mj2b166kTFmaV
 FdSgBDaSWKbpJPZ17lpWX+ZKTVUoJrh4XVlkKWxowwg2Hgir3MYUTNbYEfCtt7mShF2N
 pfg56XRQ1SnxKFKOMDtnhEAVOKh8TKuSekTjH9Ic230Rsc05iT2Tfn5HON5QYIYSth2Q
 PvpJAadDaKxhivbcCtCeiJrbFBqKilEPR70T3xaD8VHw/4RpHMzhxRxMsLJtFEZo2NCb
 twaw==
X-Gm-Message-State: AB4q+uFKSqBEb0IFSXGSexml2VV/jmscvQbmNR74DXHkhcRA+XkDh43q
 3o+IATPjCfMg9EVPtlyLU6n90GMEfDb60FsWBuyK//jA46+IYc3qqsyF
X-Gm-Gg: AZFdTZcTGTWyvgHVru0jVa8eBxweqUmc8kYLLhTEUoQxNl1AEOE2liRqvJcF2EPrtqQ
 /iWSlhirsZQfBGphuhmzSScjXbJwqqcxIpGKSh296vUYxHwAq6aIh+GyjzeEBLFYl0y63OA4i45
 VSODFq6z0T23pokxVBDeyaMADZ7whbPTdKUJ9sySQAjj32ONhFtGqbmGU9vyFEIsJxHQruuTfqQ
 p2yIby7NBj0q9ebXYA2FMGMqGpFMa1tiBBVSPNkwdb9drtg20jPG93a/6VKabYysP48BiatgJBJ
 Ii2Njt5Z9xDu9X620evbnsW4lVRLcCb3i+izBGgwePCywAx2SbvbufWHyEDt6Qra3fhxPvH1Mtk
 zftbcbM9oGaTP3PvGvIl0KZq5XLwjP/qUrz89Sumv63cQIUPEUy9/FJY8X0/OJJrBwbFvXHwXJ/
 wH6r635lFPXFJ2EtyjH+lWpiq5VES83CPsdN4At51e/JYVKSzdUBECoUH1VhH8EgDO/Idu5RBTh
 CYyVO9d7yrHj0k6k0dQIfi9q3IgUWe5+Z1jbFA0880aaryNfXdLW3jdp2/CQLPcHieUtqdXU12F
 uE6V4P/x44+XbCA0R6r/qjMaLKkr/cvv4criJP3SOlkQZ64jvV0qHYi22sqHh03LRJa5r4mpESG
 d6lJ/nZodAIj08WM7TsUsH3SbJv7ILDDKX+NC657icT3EKm+sjp9GSjkz6A3foEYk4oW/m6pSBU
 dp2EhkY78G
X-Received: by 2002:a05:690e:1202:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-6820ebdf884mr946515d50.127.1797970866320; 
 Tue, 22 Dec 2026 12:21:06 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3677767d50.19.2026.12.22.12.21.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:21:05 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:21:04 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:21:02 -0500
Subject: [PATCH RFC 2/2] drm/radeon: optionally clear new VRAM buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-vramclear-v1-2-542c2476ef3a@gmail.com>
References: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
In-Reply-To: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4726; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=tP8AKCx3z2DAinvnCzGQwcbPch46xk86X2iVtWY/wI8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bq9VNd8aPVc5NH82/+8tb5VKuV0TJrVbVeRpVqrv/
 S7H+uZ0x0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqlXMGP7nyV3ZK1LtaG9tntTGx2WUo9ZyMWTXU6/+NYydTpekr5Qx/LOUevnjfve
 NgMvH/b/MbVgQm5BTHXnjtszes4XCT20mSnIBAA==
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

A buffer that is placed in VRAM when it is created gets that VRAM
without a copy from anywhere, so it holds whatever an earlier user,
possibly another process, left there. TTM already zeroes the pages of
a new system or GTT buffer; VRAM is the only placement that is not
cleared. piglit's security initialized-fbo, initialized-texmemory and
initialized-vbo tests read such buffers back and warn.

Add a vramclear module parameter. When it is set, fill VRAM with
zeroes using the asic's DMA fill before a user buffer gets it without a
move. The fill's fence goes into the buffer's reservation object as a
kernel fence, which CPU mappings, waits and command submission already
sync to, so the allocation does not stall on it. Only rv7xx implements
the fill, because an RV730 is the only hardware I could test;
evergreen's CS checker accepts the same packet. If the DMA ring is not
running, buffers are not cleared.

It is off by default because of its cost: on an RV730, creating a VRAM
buffer takes 115 to 137 us instead of about 101 us, and the GPU then
spends 5.6 ms on a 64 MB buffer.

Tested on an RV730 (HD 4650 AGP) in an HP C8000 with vramclear=1: the
three initialized-* tests pass, also after other tests have used VRAM.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon.h     |  1 +
 drivers/gpu/drm/radeon/radeon_drv.c |  4 ++++
 drivers/gpu/drm/radeon/radeon_ttm.c | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon.h b/drivers/gpu/drm/radeon/radeon.h
index 1fe04b829ebc..babe5c674607 100644
--- a/drivers/gpu/drm/radeon/radeon.h
+++ b/drivers/gpu/drm/radeon/radeon.h
@@ -119,6 +119,7 @@ extern int radeon_bapm;
 extern int radeon_backlight;
 extern int radeon_auxch;
 extern int radeon_uvd;
+extern int radeon_vram_clear;
 extern int radeon_vce;
 extern int radeon_si_support;
 extern int radeon_cik_support;
diff --git a/drivers/gpu/drm/radeon/radeon_drv.c b/drivers/gpu/drm/radeon/radeon_drv.c
index ad5dc88fd9bb..9dcf8d87c8ae 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -145,6 +145,7 @@ int radeon_bapm = -1;
 int radeon_backlight = -1;
 int radeon_auxch = -1;
 int radeon_uvd = 1;
+int radeon_vram_clear;
 int radeon_vce = 1;
 
 MODULE_PARM_DESC(no_wb, "Disable AGP writeback for scratch registers");
@@ -237,6 +238,9 @@ module_param_named(auxch, radeon_auxch, int, 0444);
 MODULE_PARM_DESC(uvd, "uvd enable/disable uvd support (1 = enable, 0 = disable)");
 module_param_named(uvd, radeon_uvd, int, 0444);
 
+MODULE_PARM_DESC(vramclear, "Clear VRAM given to new buffers, rv7xx only (1 = enable, 0 = disable (default))");
+module_param_named(vramclear, radeon_vram_clear, int, 0444);
+
 MODULE_PARM_DESC(vce, "vce enable/disable vce support (1 = enable, 0 = disable)");
 module_param_named(vce, radeon_vce, int, 0444);
 
diff --git a/drivers/gpu/drm/radeon/radeon_ttm.c b/drivers/gpu/drm/radeon/radeon_ttm.c
index e7ab8162ac69..c41e2caf2119 100644
--- a/drivers/gpu/drm/radeon/radeon_ttm.c
+++ b/drivers/gpu/drm/radeon/radeon_ttm.c
@@ -185,6 +185,34 @@ static int radeon_move_blit(struct ttm_buffer_object *bo,
 	return r;
 }
 
+/*
+ * A buffer that gets VRAM without a move from elsewhere would otherwise show
+ * whatever an earlier user left there. With radeon.vramclear=1, zero it
+ * if the DMA ring is running.
+ */
+static int radeon_clear_new_vram(struct radeon_device *rdev,
+				 struct ttm_buffer_object *bo,
+				 struct ttm_resource *new_mem)
+{
+	struct radeon_fence *fence;
+	u64 addr;
+
+	if (!radeon_vram_clear || bo->type != ttm_bo_type_device ||
+	    !rdev->asic->copy.fill ||
+	    !rdev->ring[radeon_copy_dma_ring_index(rdev)].ready)
+		return 0;
+
+	addr = rdev->mc.vram_start + ((u64)new_mem->start << PAGE_SHIFT);
+	fence = rdev->asic->copy.fill(rdev, addr,
+				      new_mem->size / RADEON_GPU_PAGE_SIZE, 0);
+	if (IS_ERR(fence))
+		return PTR_ERR(fence);
+
+	dma_resv_add_fence(bo->base.resv, &fence->base, DMA_RESV_USAGE_KERNEL);
+	radeon_fence_unref(&fence);
+	return 0;
+}
+
 static int radeon_bo_move(struct ttm_buffer_object *bo, bool evict,
 			  struct ttm_operation_ctx *ctx,
 			  struct ttm_resource *new_mem,
@@ -207,6 +235,11 @@ static int radeon_bo_move(struct ttm_buffer_object *bo, bool evict,
 	rdev = radeon_get_rdev(bo->bdev);
 	if (!old_mem || (old_mem->mem_type == TTM_PL_SYSTEM &&
 			 bo->ttm == NULL)) {
+		if (new_mem->mem_type == TTM_PL_VRAM) {
+			r = radeon_clear_new_vram(rdev, bo, new_mem);
+			if (r)
+				return r;
+		}
 		ttm_bo_move_null(bo, new_mem);
 		goto out;
 	}

-- 
2.56.1

