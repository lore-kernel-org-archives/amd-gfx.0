Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261D360A5BC0
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxQiyzMW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE07D10E1A0;
	Wed, 16 Dec 2026 20:17:23 +0000 (UTC)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com
 [209.85.128.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B649610EEAF
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:17 +0000 (UTC)
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-8b51871c5c4so4593327b3.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452237; x=1798057037; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bvvr6yVUL6GsShGYuityCFxZeM+/l6ljs/8QbpA9W40=;
 b=KxQiyzMWsgidk71dd2B4zoiFIMsB1sPPdiz1srwh+c10utNkW/WyAdOnEPRZ4meQtp
 ar6AxRP3//zBxTiKdqBHnjXq7GQktSrmE/Fe+7GEoZOKHINLipPwI4GtPP3VHVjCJ3QR
 PdEVWYsmIZIm6T1rcw8tYFFQtEfBMT6wPUrrSzy8b3usaNbo+Fc98H83Ys7tZXUBisUM
 AxFNAekOyd1w8aODtLd3Vt/bZvkZgRQbYIU8nJCvxGThLk4i+ItA36F9w2N2Op4pQCxf
 kPIj3P97HH0mQVljyeJcZ/1gZiNTUJCi4wn6Lfn5F91BuC89JSV4N6H6qHJkfKN2wNJl
 kCNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452237; x=1798057037;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bvvr6yVUL6GsShGYuityCFxZeM+/l6ljs/8QbpA9W40=;
 b=UeG/rP0PomdV8ajwxUyrs0EvPhE+3opBXNz1nkHMjQhT174KER5rrqZNUVl23T7Bqv
 KN/bPA6a4XN2GFclO6n9RKXxgM8uQnk7sdJnbX13D9kNtqOiGLCiTq7GztRn0RRQZGCM
 03KOKbMpHQr7mel0572uDgGg8y1IMUFki7Cj6lB0WZ4gzqBIkCqQqudVvZoa/CX71KpB
 j/2nhv50iv8pZqPd1H8Uf77wV7Lck2pkneey5KdgcP7lIr8Jdw3IAjotxWt6Xh9URuf0
 ORpIynXD7NYQeLzD5FPfdm++T9qedIoMaKCIIjpE21bQgSGiCMpUW3j7QiNITh5ldjEd
 wHHg==
X-Gm-Message-State: AB4q+uEgdmdnCDWLX8TTrq6UQGM2TPE674VASIVatyuPHoUMc4YwwuFw
 c3hsXhogQAVhSI97qHaI/87SKTVoGofojw/9du1pjUCKTDFPTx46eQU0
X-Gm-Gg: AZFdTZfsqqzgu2c2ZgDbN2AWcc3McMIQ2iE6GTN8JQrZ1Vk1DMl/5DL3YDeS7/b/IUx
 Ag4x8vJ9mTID7zG8qbqrE/m4HQV6bpAH1ulPRbXmij3as6RZa4BEEwE3eIyFCwm+lAdEOusg6CX
 gyu0p+YTNkbYDnis8rOXds5p6D8+81gGMdqvPq5ocTLqYxKkfyB2IzG6cYERLf63RS3KLZO+a5d
 uHWfODzni27RcCN/k8fnCCNbZBXW5WPIdc/+ej0cvIxsTXs8dKbakhM9aMqEViu+iAfIkg92Jg2
 Ife/EfZhR5GVC+Q2j9ulHafdOfA6KZdyvpy7jKXe7DAm7ss0KV9ILuA5W7Uu/jU7DCnksRUqxqY
 YbICoCy99/sw3sIXsN/W/7vemtnKTc0xeZLAST1b+rsZHtN8HmFErZZTAKvK8ABTkSURJ1cABi+
 K/FnsoElzuRwmUHQ6QDsuHlEmypX5zYn4QTWNaDDCU5ucySQ+BLrwaIk5l3ZXCsXxw02cA+THEe
 0qc/8StqxK1EKFCGnnbk+7uUNOSM9c4KBbRTE6uVGBvDbSC9bSMU0FrNr7m3ZW/ZGiZNXn38Rax
 +mAPUmU3WkmcuyogodKFlPW2PXBkSkiYxnTWf5/NiiNy1ImChYTK6JB3DmEGZXfdOaXm1n0wFQE
 C4LjPP3KYs6Ngt6xtfFf5DtXGTaar7mTnumTB/kzPyNQ0wxUUCiKsQPqSEa5axbPFeN/9u1lWPV
 7DMuTz4rl8
X-Received: by 2002:a05:690c:480b:b0:8b3:50a5:b787 with SMTP id
 00721157ae682-8b7ceae1637mr4891937b3.33.1797452236618; 
 Wed, 16 Dec 2026 12:17:16 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8481742sm29523217b3.34.2026.12.16.12.17.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:15 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:15 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:10 -0500
Subject: [PATCH v7 3/8] drm/amdgpu: fix reading devcoredump IBs from VRAM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-3-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4089; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cJ3O4nQ9iaecTIloOxpO4lfQZoYhOJQ3YDPFn60zgwY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh6ZteftBTPtbelnhMy8e+1v3TqpPT1349OajXHz5
 zze6XV9csdEFgYxLgZLMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIwYuDgFYKrfJDD8My5SjHYJu+PHeOBL1IowDpYpmxa9F/JMWGT876GxW9LsS4wMq7NE1zS
 HzXuo97v17kndH3X+UjdWp805evLJTMVkpylnuQE=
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

Reading the IBs in VRAM for the devcoredump has three problems:

- VRAM is read through the device of the hung job, but KFD maps BOs in
  the VRAM of other devices in the XGMI hive into the VM directly, so
  their contents are read from the wrong device.
- amdgpu_device_mm_access() is called once per contiguous block, and
  keeps interrupts disabled for as long as it takes to read up to
  megabytes of IB.
- On a big endian host the CP and SDMA swap the dwords of an IB as they
  fetch it, so the IB is stored in host byte order, but MM_DATA returns
  each dword as the GPU sees it, which readl() swaps again. The dumped
  IB is byte swapped.

Read VRAM through the device the BO belongs to, using the CPU visible
aperture where it can and MM_INDEX/MM_DATA for the rest, as
amdgpu_device_vram_access() does, and swap what MM_DATA returns back to
host byte order. Read it 4 KiB at a time, within drm_dev_enter(), since
the aperture path doesn't check for unplug.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 51 +++++++++++++++++++++---
 1 file changed, 46 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 0576e280bace..539607a51ad6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -24,6 +24,7 @@
 
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
 #include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
@@ -217,6 +218,26 @@ amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
 	return mapping ? mapping->bo_va->base.bo : NULL;
 }
 
+/*
+ * Read VRAM into dwords in host byte order. On big endian hosts the CP and
+ * SDMA swap the dwords of an IB as they fetch it, so an IB is stored in host
+ * byte order, which the CPU visible aperture gives as is. MM_DATA reads a
+ * dword as the GPU sees it, and readl() swaps that again, so swap it back.
+ */
+static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
+					 loff_t pos, u32 *buf, size_t size)
+{
+	size_t count = amdgpu_device_aper_access(adev, pos, buf, size, false);
+
+	if (count == size)
+		return;
+
+	amdgpu_device_mm_access(adev, pos + count, buf + count / 4,
+				size - count, false);
+	for (size_t i = count / 4; i < size / 4; i++)
+		le32_to_cpus(&buf[i]);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -310,18 +331,38 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 
 		switch (abo->tbo.resource->mem_type) {
 		case TTM_PL_VRAM: {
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
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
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
+
+			drm_dev_exit(idx);
 			emit_content = true;
 			break;
 		}

-- 
2.56.1

