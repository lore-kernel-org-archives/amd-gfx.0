Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07987606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DB7gHDkR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9832C1128EE;
	Thu,  3 Dec 2026 14:04:06 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 859DB1125A7
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 21:22:51 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so7862791f8f.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 13:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796246570; x=1796851370; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0yqrcKSdzlCs8nXuVf7us6bMe4eOMwiTbWugotvHCAo=;
 b=DB7gHDkRq776YXVfJUqKzIUPfY/bG0SqJY0KDrrokDZ5OuwlUINgFE9DKMM7CboMM6
 RN6v0VnQ5geopG3wR/jHfvSoDspn685fnspGUiVJ2B2TS99Wag3tBZ/K1867tIlKlnw+
 0kaajmonZazY0AEV1FiF37JxgR71FwxE3BVeLoCMS/d8w8gTktBY+v1A5dvt2KkAyOX+
 fZoij34YsrOUVK28+XtfRqnNeJKhsCbHMQwNNfpbPMNiAXOxwG2zITOzXh8UpJIjEOBe
 RYJHnI/GzMsmmWh3BTQe+oKaiiOhmb1oHLLWCZVH1VR4Y7W2eqGvH4ZF+7FHIjNmGgJK
 Sn4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246570; x=1796851370;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0yqrcKSdzlCs8nXuVf7us6bMe4eOMwiTbWugotvHCAo=;
 b=IeNWqVLVzrkoG4As46Wg18eOimrTD61vnEzbbp2phLXRXuc/4CBv5VkQtjErNh5DzK
 2e+XeV9jRvC8mqidbkPKk4f70eJ9sp4zhggW6zE2v1A9PlhNKWy7YyM7AD1ed1sPIwt0
 uocA9Q720qHVWDawTrl4ufRC++x8nofhAGffoEET50998zb887q68CXL7weQEsF6bD7g
 YBLEkfmA1UEJvAfYooIjlm2l1PdthmcYkmzXX+SIc6wDuJ/rwZ8E4GmhTQQT4B2ar2mT
 mm6K5LiitSvmYm/0aCpMpz4SCXtKyu+MR2MW6pHXJLFl/KfxsW27TaKUHOf21o0fvnWR
 OfYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE6AIFwDG8zfb3pGfMvBFFTY4BUg0YKn/oGUOEQzvpawJP9FOZE+hy5SP2fRkFw2ISPm33B+zQl@lists.freedesktop.org
X-Gm-Message-State: APuU4Z//KuGaw6nDxT+3M0nCW4CO6p6oJQXmE3MXwcf4HWfGiqevqXrW
 8HQ4RWVvj6omA9BdcurIDdnPbOBTqMiSaNRcmRpONFaHdUFolTNPUntdc7dmC1OQwFM=
X-Gm-Gg: AZFdTZfEiHrp88FSST3OV9fatl2yAFAcWgUnPUG+ABK51obBlDw0GZ4YUWYQsH6Owyy
 1G6jC7y7mRVC6t5NAw0p2ZvsgKaTQ4cOGPM4HgRewA4zIYjfizIh1wf5G4+2POPr6vp+2bF2Qf+
 jmfiSjiT+S/5hGw2JNej5qnVWrz4TS2PS6kz5iAudRgOnc2+D9Pkhi7bCt5Lu68fgTIJPQC2Vl9
 SvVyLoNpdLienQ6hzg9dukr5bo1TOyfLL7oPX7EppbY5zrNhDa77g5pn6snspZuV/Nr0dRE4hKm
 W9JnEpycL5Qvmpvq4P15LzxSDK8hptTVYmltaZ5ce2qXVZPxFr7Q2NVpDBG9GfT3p+hrxgQkCAX
 BY4Cvsdm8b7lILeDK622Txgo1oCEhhnO8OU8/Xv98H8L8v4zD1lPtcsneZEUJuGGeyGwmIzx51/
 s3I5BJAgg/iHHQrnK3P+TLx+4zW55fh+Z8bPg+zdXJ/Wpq0PhQDziblAW2gq1WMG3Mofc+3Mz7Y
 2vQhcp+UWpoh6+m4N6ESHqVpmppFZfhj3Irr5WayC1GcIYLpEq7v8ZOFLDzDYg0VBp1HmNMVYlw
 SPoo/y2YDlxL4j+X8Ast6Z1sjqaa8M90aUoTe0bKP9QxIFOL3UxEPqyG6eQ2fjBMfcWWQZougcC
 6iabJTmP7Xib5FVmOS86W2tljkVzcggLmcZAaJNU=
X-Received: by 2002:a05:6000:29d8:b0:4ce:4963:cbe3 with SMTP id
 ffacd0b85a97d-4ce4963ce23mr1877108f8f.17.1796246569839; 
 Wed, 02 Dec 2026 13:22:49 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b1ebsm78545313f8f.33.2026.12.02.13.22.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:22:49 -0800 (PST)
From: Julian Braha <julianbraha@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com,
 simona@ffwll.ch
Cc: linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amdgpu: cleanup dead dimgrey_cavefish_reg_init.c
Date: Wed,  2 Dec 2026 21:22:47 +0000
Message-ID: <20261202212247.2174902-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 03 Dec 2026 14:04:01 +0000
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0d055f09e121 ("drm/amdgpu: drop navi reg init functions") removed
several other navi register init files, but seems to have accidentally
missed this file:
    drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c

It is not referenced in any Makefiles and not included by any other
C source files, making it dead code. Let's remove it.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../amd/amdgpu/dimgrey_cavefish_reg_init.c    | 54 -------------------
 1 file changed, 54 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c

diff --git a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c b/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
deleted file mode 100644
index e9f177e9e3cf..000000000000
--- a/drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
+++ /dev/null
@@ -1,54 +0,0 @@
-/*
- * Copyright 2020 Advanced Micro Devices, Inc.
- *
- * Permission is hereby granted, free of charge, to any person obtaining a
- * copy of this software and associated documentation files (the "Software"),
- * to deal in the Software without restriction, including without limitation
- * the rights to use, copy, modify, merge, publish, distribute, sublicense,
- * and/or sell copies of the Software, and to permit persons to whom the
- * Software is furnished to do so, subject to the following conditions:
- *
- * The above copyright notice and this permission notice shall be included in
- * all copies or substantial portions of the Software.
- *
- * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
- * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
- * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
- * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
- * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
- * OTHER DEALINGS IN THE SOFTWARE.
- *
- */
-#include "amdgpu.h"
-#include "nv.h"
-
-#include "soc15_common.h"
-#include "soc15_hw_ip.h"
-#include "dimgrey_cavefish_ip_offset.h"
-
-int dimgrey_cavefish_reg_base_init(struct amdgpu_device *adev)
-{
-	/* HW has more IP blocks,  only initialize the block needed by driver */
-	uint32_t i;
-	for (i = 0 ; i < MAX_INSTANCE ; ++i) {
-		adev->reg_offset[GC_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[HDP_HWIP][i] = (uint32_t *)(&(HDP_BASE.instance[i]));
-		adev->reg_offset[MMHUB_HWIP][i] = (uint32_t *)(&(MMHUB_BASE.instance[i]));
-		adev->reg_offset[ATHUB_HWIP][i] = (uint32_t *)(&(ATHUB_BASE.instance[i]));
-		adev->reg_offset[NBIO_HWIP][i] = (uint32_t *)(&(NBIO_BASE.instance[i]));
-		adev->reg_offset[MP0_HWIP][i] = (uint32_t *)(&(MP0_BASE.instance[i]));
-		adev->reg_offset[MP1_HWIP][i] = (uint32_t *)(&(MP1_BASE.instance[i]));
-		adev->reg_offset[VCN_HWIP][i] = (uint32_t *)(&(VCN0_BASE.instance[i]));
-		adev->reg_offset[DF_HWIP][i] = (uint32_t *)(&(DF_BASE.instance[i]));
-		adev->reg_offset[DCE_HWIP][i] = (uint32_t *)(&(DCN_BASE.instance[i]));
-		adev->reg_offset[OSSSYS_HWIP][i] = (uint32_t *)(&(OSSSYS_BASE.instance[i]));
-		adev->reg_offset[SDMA0_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA1_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA2_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SDMA3_HWIP][i] = (uint32_t *)(&(GC_BASE.instance[i]));
-		adev->reg_offset[SMUIO_HWIP][i] = (uint32_t *)(&(SMUIO_BASE.instance[i]));
-		adev->reg_offset[THM_HWIP][i] = (uint32_t *)(&(THM_BASE.instance[i]));
-	}
-	return 0;
-}
-- 
2.56.0

