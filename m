Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22ED8606A68F
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNfkU3ot
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB08B10FC7D;
	Tue, 22 Dec 2026 20:21:13 +0000 (UTC)
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com
 [209.85.128.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9316F10FC63
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:21:05 +0000 (UTC)
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b92245c36dso5512267b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970864; x=1798575664; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E8hgjfykyY1a6hBybIYVmdAy7c7k97GzlPbgYohtGzA=;
 b=hNfkU3otvUFYXoLCV/KKzlBb6nV3+LwE9utK7w8wP+hiwTwRZ1B25ocy4EeW2Rmkg+
 qAbKRZRH25rPQtT5cOJ04elLnzKS52aoXdepIKKwbG2Dm577/VoImeUwzp2x4P9w6jmg
 N/MCMWVRlRbiAEuR8L3IIRWgfNoHN44/GwQffnimEuxO/9RQ8YPQ3WjXfY5TExSz9VSn
 EWbt+LYasDUmnVufhuVsH+ZfNlBf48ba64tDF6GbnC8ZZo19ynwVsAlAUcA2PF+lE1bh
 dVLZnM+0H9ZWm3hnVJo/x4pjIf/i54RnIqB4QirkW/XVxY2iTBT7wJor8/pkabkgt5zb
 4wcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970864; x=1798575664;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E8hgjfykyY1a6hBybIYVmdAy7c7k97GzlPbgYohtGzA=;
 b=iKWVcNp5n66edYZc3KW6S7omSbNWf7jwx484Mplut5UfpIFV+QkRdVgRtyF28Z71wf
 RyrMUp2jMe4TwNhkpTHiEVa+1i9mAt//1dCIKC/FmeVESI82SCicrLGNBkP1Lt1o1Tpx
 PsSMLTbIiCpzw8pELXNeKUfMfyb6zgcVVKcaFNip/MhdpgxdUgfqBSZsXb7Wa0Ryw0qS
 WnRp4X55DmXiielMUpTslph8R7CA6iIAsAscnl7ScfH2zNXOAUhxgX5jwZumawN8OfJ8
 kNB2Ue6UKBDvNTNsOUVOkVxq6hleel2zzpN6YwbRJjuiKEuzVpLGVzS9wX1C5kuURuUm
 RLXA==
X-Gm-Message-State: AB4q+uE4pZVExNbb/75iyUSVrkIZfhGSj4MSrV/l+afgM8i/iBxCIoCP
 +a4JZ/vIgY06PTNTYvgGsB4/IzfGwf/XiVXXz7h2N5BUYlfsbNFS07sOjw1a5v5O
X-Gm-Gg: AZFdTZcxXQOt+tlvQIFEkNKOpz2osoyk617pgihAkPnkzWEB5IlDZ8tXp0ZAdTqMeER
 ffeJruPC1ZSKgtjegiXGCUGLMz+APRxnQILrjtGDpreNKp7Zt/rx2tm1aDuiW7VbjB9gdnMZRpI
 YTf3bvuzwAvyHT2lJIfHCuppg8PxtSxg7XAvRTZ3nMX3SrXoNQpS+9Fa+Dzf9jkTl92kigEK/vw
 F1VjvYOj01k9kZBQNUIUzO+mqJIcTsPLtA5sD0d12N6NnRaG7oTuE3cyjzfA71HOCBAkPaMH0BF
 CXSeG8tjV0fXGvSkGtPfGXzNxWCF7YEpGu+27r3/aUa74gntE2ShUGOdtmWljHiTR7ynok20jXh
 PnLy3aF73zbQdTOfOhWRmfWFO1ZAG7w2n5Tx7Xo48NOS2heCdZ7nbgkg+QVRfbkAB8kfDRICTa7
 k34dpT0k0Kp5IBkKYI4Gb3ZOBCt+t3suKMxVtKE5rh0noLdgd+QNfd3E271rZv2O4iAwspHXGW6
 9rNSYUCZNECQvPUlJVKOsoqogZbYnxbUAqRYcErFuBnq/fBpX5HQeM0x2N04QkGMvxDSBUM9OMb
 TNaf0i90dj4VCy3AQiJ83KZMMrHe8i/bSi+D7qgTBBCcGECRJitJiA5IqE7rNljRJ+AuxtYBRrw
 HSGaWVvXAxPh7qoNj2s5q+Z/m5A7bkM1GKgAyYs6BAoAahO3y0n1sxxsicPywOAhwnp3XH89iKM
 POoeNkd2eG
X-Received: by 2002:a05:690c:c390:b0:8b4:dc5f:a85a with SMTP id
 00721157ae682-8b9194bafc2mr8472897b3.63.1797970864557; 
 Tue, 22 Dec 2026 12:21:04 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2ecb6f3sm52932167b3.29.2026.12.22.12.21.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:21:03 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:21:03 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:21:01 -0500
Subject: [PATCH RFC 1/2] drm/radeon: add a DMA fill hook for rv7xx
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-vramclear-v1-1-542c2476ef3a@gmail.com>
References: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
In-Reply-To: <20261222-b4-radeon-vramclear-v1-0-542c2476ef3a@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4461; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=bnQh0cP7QfTp1dA5Uc/hh77xCEYqgAZybqWP6BM7OY4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bq8VSXz2w8LIx6y3aqfPj3VP2m04NNX337Br3/ftj
 9HcS+XCHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqX7Nwciw5GQFg+X0FtesOVKhETcm+FevsnEvOzj50lwbLY7tjqfCGRm+/P3/LqL
 tXe937h6rf3WTFnBr2ZSs+JsZ/mSfmWLwv2QOAA==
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

The next patch clears VRAM with the DMA engine's constant fill packet.
Add a fill hook to the asic copy functions and implement it for rv7xx,
whose packet layout is the one the r7xx CS checker accepts. Families
without a fill function leave the hook NULL.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon.h      |  5 ++++
 drivers/gpu/drm/radeon/radeon_asic.c |  1 +
 drivers/gpu/drm/radeon/radeon_asic.h |  3 +++
 drivers/gpu/drm/radeon/rv770_dma.c   | 50 ++++++++++++++++++++++++++++++++++++
 4 files changed, 59 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon.h b/drivers/gpu/drm/radeon/radeon.h
index 527b9d19d730..1fe04b829ebc 100644
--- a/drivers/gpu/drm/radeon/radeon.h
+++ b/drivers/gpu/drm/radeon/radeon.h
@@ -1910,6 +1910,11 @@ struct radeon_asic {
 					    uint64_t dst_offset,
 					    unsigned num_gpu_pages,
 					    struct dma_resv *resv);
+		/* constant fill on dma_ring_index, NULL if not implemented */
+		struct radeon_fence *(*fill)(struct radeon_device *rdev,
+					     u64 dst_offset,
+					     unsigned int num_gpu_pages,
+					     u32 value);
 		u32 dma_ring_index;
 		/* method used for bo copy */
 		struct radeon_fence *(*copy)(struct radeon_device *rdev,
diff --git a/drivers/gpu/drm/radeon/radeon_asic.c b/drivers/gpu/drm/radeon/radeon_asic.c
index b5a0109b2e2c..31a4281dc29d 100644
--- a/drivers/gpu/drm/radeon/radeon_asic.c
+++ b/drivers/gpu/drm/radeon/radeon_asic.c
@@ -1250,6 +1250,7 @@ static struct radeon_asic rv770_asic = {
 		.blit = &r600_copy_cpdma,
 		.blit_ring_index = RADEON_RING_TYPE_GFX_INDEX,
 		.dma = &rv770_copy_dma,
+		.fill = &rv770_fill_dma,
 		.dma_ring_index = R600_RING_TYPE_DMA_INDEX,
 		.copy = &rv770_copy_dma,
 		.copy_ring_index = R600_RING_TYPE_DMA_INDEX,
diff --git a/drivers/gpu/drm/radeon/radeon_asic.h b/drivers/gpu/drm/radeon/radeon_asic.h
index 9e697f10f9ca..feb20f042b45 100644
--- a/drivers/gpu/drm/radeon/radeon_asic.h
+++ b/drivers/gpu/drm/radeon/radeon_asic.h
@@ -472,6 +472,9 @@ struct radeon_fence *rv770_copy_dma(struct radeon_device *rdev,
 				    uint64_t src_offset, uint64_t dst_offset,
 				    unsigned num_gpu_pages,
 				    struct dma_resv *resv);
+struct radeon_fence *rv770_fill_dma(struct radeon_device *rdev,
+				    u64 dst_offset, unsigned int num_gpu_pages,
+				    u32 value);
 u32 rv770_get_xclk(struct radeon_device *rdev);
 int rv770_set_uvd_clocks(struct radeon_device *rdev, u32 vclk, u32 dclk);
 int rv770_get_temp(struct radeon_device *rdev);
diff --git a/drivers/gpu/drm/radeon/rv770_dma.c b/drivers/gpu/drm/radeon/rv770_dma.c
index 4c91614b5e70..540ac6815fcf 100644
--- a/drivers/gpu/drm/radeon/rv770_dma.c
+++ b/drivers/gpu/drm/radeon/rv770_dma.c
@@ -92,3 +92,53 @@ struct radeon_fence *rv770_copy_dma(struct radeon_device *rdev,
 
 	return fence;
 }
+
+/**
+ * rv770_fill_dma - fill memory using the DMA engine
+ *
+ * @rdev: radeon_device pointer
+ * @dst_offset: dst GPU address
+ * @num_gpu_pages: number of GPU pages to fill
+ * @value: dword to write
+ *
+ * Fill GPU pages with a constant dword using the DMA engine (r7xx).
+ * The commands must fit in the DMA ring, which limits a fill to about 1 GB.
+ * Returns the fence of the fill or an ERR_PTR.
+ */
+struct radeon_fence *rv770_fill_dma(struct radeon_device *rdev,
+				    u64 dst_offset, unsigned int num_gpu_pages,
+				    u32 value)
+{
+	struct radeon_fence *fence;
+	struct radeon_ring *ring = &rdev->ring[R600_RING_TYPE_DMA_INDEX];
+	u32 size_in_dw, cur_size_in_dw;
+	int i, num_loops;
+	int r;
+
+	size_in_dw = (num_gpu_pages << RADEON_GPU_PAGE_SHIFT) / 4;
+	num_loops = DIV_ROUND_UP(size_in_dw, 0xFFFF);
+	r = radeon_ring_lock(rdev, ring, num_loops * 4 + 8);
+	if (r)
+		return ERR_PTR(r);
+
+	for (i = 0; i < num_loops; i++) {
+		cur_size_in_dw = min(size_in_dw, 0xFFFFu);
+		size_in_dw -= cur_size_in_dw;
+		radeon_ring_write(ring, DMA_PACKET(DMA_PACKET_CONSTANT_FILL,
+						   0, 0, cur_size_in_dw));
+		radeon_ring_write(ring, dst_offset & 0xfffffffc);
+		radeon_ring_write(ring, value);
+		radeon_ring_write(ring, (upper_32_bits(dst_offset) & 0xff) << 16);
+		dst_offset += cur_size_in_dw * 4;
+	}
+
+	r = radeon_fence_emit(rdev, &fence, ring->idx);
+	if (r) {
+		radeon_ring_unlock_undo(rdev, ring);
+		return ERR_PTR(r);
+	}
+
+	radeon_ring_unlock_commit(rdev, ring, false);
+
+	return fence;
+}

-- 
2.56.1

