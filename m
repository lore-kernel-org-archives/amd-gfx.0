Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A30260A3814
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5FnRUMb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01F1B112B11;
	Thu, 10 Dec 2026 13:59:55 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E92E10E051
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 13:38:28 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so1365370f8f.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 05:38:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796909906; x=1797514706; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eg7VBH25fJr0Zi6hpRGj3VdKJI8JFpqsMfVxW6woTA0=;
 b=Y5FnRUMbMkbeYB7iwKN5A4Gu3JpQMMOCHt7CvUuJSLsu6xHoV4xwJKAHW2kWwEyxcq
 eT2AykOyAf+TAR4bE1iDfeizMbWdSOs3T7tF07911tWoT0sRS+px3tiVyDMiBYvU0bNT
 g9S6fDBpT0zvZqmMG+bkKL5wITU8VmqMZqndwDOXF0VSwUc2b27Y0EXz3GKTNf+naJYN
 nyX7i4I5URLBwGAdBuXZ+mp7x9AYHTqEsNoudh+Cc5WqJjgWyfZBgtyCGRLb7CZ0MTm7
 3iPvq37X+Rs9Dglsi+uahP+ma3lWv8eW/UFchjrWDlXZl8mI4QGMudlHQJN9jWtqrv3P
 tFCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796909906; x=1797514706;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eg7VBH25fJr0Zi6hpRGj3VdKJI8JFpqsMfVxW6woTA0=;
 b=M51TaSOGpaakvkZGcELWMGhlEiaLBYqL2r1QWVcpgSh+bmetATmcUVQAAwDyyINt2j
 En0yzx3aZ4+gA68ecwMCfghY9VHFsv0mUFyoSQqxkRIjML+QpROoM2tDf/nopIzZDfoL
 Mpz+CcDq8rAIMhph7zTuu6bpYZ30FEyBzqvaivFaNjMsr0MFfUroxA70Wvm4ILW6Xo/L
 nVxrgjyNu/9aUzOGYiAOLZr5XBIjF8djSGWbpctmKexKeBMxwQMAjw7QmIag79EBN9Rq
 RsYVkFHCuOXqmDFc6I8bkkBObkteN7figDaFA74Go8g8xjEAxcPf57BD5OVj+CvL5fK+
 DqjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGCxU0h22yN4j82MXesYaM5NQg5cwESdu6KZYpZ5YxKRRl07cy1QJQDcrJz6tmfc9C0jYLt8sBa@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8zF5XRks6fj6LuQBBsFQ6cr51hUv6dseFBWc3FAYwlwJTAx0Td
 fjDGparpxXbtjwC9JujRYbraB1o6mEpEwnuK7foP0PC6tjj5tPDsHloT
X-Gm-Gg: AZFdTZfMSdMZQ4hruL67nxMx47OXEn+5s7j7c9scN3rtsX9rgkDlj7PtF2ssK3vJikh
 sZS/3YfHwA4QYDYWOFrFQaeHcipP+IcT/eTYErS/p/21EluPEqTQyC7qDVw5qSE4VeAUtQ0/ifZ
 18uzG6mEPF08thOCFdOJcDATZAHOJcg6iPDWj0vWOIZGVzoQXmp1ZhCMTPiEwUe7jYswCnJ+WtM
 4ls7ZXFlgVWLrWJNo/x5R0yodRaq1Yt941YdoymBJpeDpHX7Erw9Vi6ZoT9wgznIWa3gtaykeU5
 1gyzA2iZi/hH/DkXsnMCW0psF+7Car/aEVF30Uic4z7Ox0Yvhqs6PtUVfrcEvqUMRwC1mjK8SGc
 V//WVFRFh4A+3ml9ncntP23Z86iW3KT/Te3kytPfoMAN8v7nhkn2eiiqt+/pGgPd/yAYMQAqNLa
 xwRIdh794UcCUJeG5YIlviO7Wx0vzvCYBvMX4FtK1IZJtSJ8vdh2EuEDfJrSInMhVWETc8qHDRg
 NJniZOeZ7+CV12q1fUwPY/m52Kzd9RGuf8scT+cin2cBzc4uvRkynIH/M833Pc02uOtLzy2bl/s
 msf5SnNoc6GFWFxZxo+I8x/oXYnbcZV4dGjpeGrDe2hnGBevRCLRm/3iCQOEe4XGFS0X6niVp2c
 BADu2FuPln99IasA=
X-Received: by 2002:a05:600c:a00d:b0:4bb:f74e:eafc with SMTP id
 5b1f17b1804b1-4bc0ed28b87mr119388605e9.31.1796909906206; 
 Thu, 10 Dec 2026 05:38:26 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4b6d5asm79974535e9.7.2026.12.10.05.38.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:38:25 -0800 (PST)
From: Julian Braha <julianbraha@gmail.com>
To: harry.wentland@amd.com, sunpeng.li@amd.com, alexander.deucher@amd.com,
 christian.koenig@amd.com, airlied@gmail.com, simona@ffwll.ch,
 austin.zheng@amd.com
Cc: siqueira@igalia.com, ivan.lipski@amd.com, gaghik.khachatrian@amd.com,
 dillon.varone@amd.com, chuanyu.tseng@amd.com, linux-kernel@vger.kernel.org,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amd/display: cleanup dead dcn10_dwb.c
Date: Thu, 10 Dec 2026 13:38:22 +0000
Message-ID: <20261210133822.555802-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dcn10_dwb.c has been dead code since it was introduced in
commit 345429a67c48 ("drm/amd/display: Add DCN2 DWB") and it may have been
checked in with the commit accidentally.

No Makefile builds it, and no C file includes it.
Let's remove this dead file.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c  | 131 ------------------
 1 file changed, 131 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c

diff --git a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c b/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
deleted file mode 100644
index e9efbb49586e..000000000000
--- a/drivers/gpu/drm/amd/display/dc/dcn10/dcn10_dwb.c
+++ /dev/null
@@ -1,131 +0,0 @@
-/*
- * Copyright 2012-17 Advanced Micro Devices, Inc.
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
- * Authors: AMD
- *
- */
-
-#include "reg_helper.h"
-#include "resource.h"
-#include "dwb.h"
-#include "dcn10_dwb.h"
-
-
-#define REG(reg)\
-	dwbc10->dwbc_regs->reg
-
-#define CTX \
-	dwbc10->base.ctx
-
-#undef FN
-#define FN(reg_name, field_name) \
-	dwbc10->dwbc_shift->field_name, dwbc10->dwbc_mask->field_name
-
-#define TO_DCN10_DWBC(dwbc_base) \
-	container_of(dwbc_base, struct dcn10_dwbc, base)
-
-static bool dwb1_get_caps(struct dwbc *dwbc, struct dwb_caps *caps)
-{
-	(void)dwbc;
-	if (caps) {
-		caps->adapter_id = 0;	/* we only support 1 adapter currently */
-		caps->hw_version = DCN_VERSION_1_0;
-		caps->num_pipes = 2;
-		memset(&caps->reserved, 0, sizeof(caps->reserved));
-		memset(&caps->reserved2, 0, sizeof(caps->reserved2));
-		caps->sw_version = dwb_ver_1_0;
-		caps->caps.support_dwb = true;
-		caps->caps.support_ogam = false;
-		caps->caps.support_wbscl = true;
-		caps->caps.support_ocsc = false;
-		return true;
-	} else {
-		return false;
-	}
-}
-
-static bool dwb1_enable(struct dwbc *dwbc, struct dc_dwb_params *params)
-{
-	(void)params;
-	struct dcn10_dwbc *dwbc10 = TO_DCN10_DWBC(dwbc);
-
-	/* disable first. */
-	dwbc->funcs->disable(dwbc);
-
-	/* disable power gating */
-	REG_UPDATE_5(WB_EC_CONFIG, DISPCLK_R_WB_GATE_DIS, 1,
-		 DISPCLK_G_WB_GATE_DIS, 1, DISPCLK_G_WBSCL_GATE_DIS, 1,
-		 WB_LB_LS_DIS, 1, WB_LUT_LS_DIS, 1);
-
-	REG_UPDATE(WB_ENABLE, WB_ENABLE, 1);
-
-	return true;
-}
-
-static bool dwb1_disable(struct dwbc *dwbc)
-{
-	struct dcn10_dwbc *dwbc10 = TO_DCN10_DWBC(dwbc);
-
-	/* disable CNV */
-	REG_UPDATE(CNV_MODE, CNV_FRAME_CAPTURE_EN, 0);
-
-	/* disable WB */
-	REG_UPDATE(WB_ENABLE, WB_ENABLE, 0);
-
-	/* soft reset */
-	REG_UPDATE(WB_SOFT_RESET, WB_SOFT_RESET, 1);
-	REG_UPDATE(WB_SOFT_RESET, WB_SOFT_RESET, 0);
-
-	/* enable power gating */
-	REG_UPDATE_5(WB_EC_CONFIG, DISPCLK_R_WB_GATE_DIS, 0,
-		 DISPCLK_G_WB_GATE_DIS, 0, DISPCLK_G_WBSCL_GATE_DIS, 0,
-		 WB_LB_LS_DIS, 0, WB_LUT_LS_DIS, 0);
-
-	return true;
-}
-
-const struct dwbc_funcs dcn10_dwbc_funcs = {
-	.get_caps			= dwb1_get_caps,
-	.enable				= dwb1_enable,
-	.disable			= dwb1_disable,
-	.update				= NULL,
-	.set_stereo			= NULL,
-	.set_new_content		= NULL,
-	.set_warmup			= NULL,
-	.dwb_set_scaler			= NULL,
-};
-
-void dcn10_dwbc_construct(struct dcn10_dwbc *dwbc10,
-		struct dc_context *ctx,
-		const struct dcn10_dwbc_registers *dwbc_regs,
-		const struct dcn10_dwbc_shift *dwbc_shift,
-		const struct dcn10_dwbc_mask *dwbc_mask,
-		int inst)
-{
-	dwbc10->base.ctx = ctx;
-
-	dwbc10->base.inst = inst;
-	dwbc10->base.funcs = &dcn10_dwbc_funcs;
-
-	dwbc10->dwbc_regs = dwbc_regs;
-	dwbc10->dwbc_shift = dwbc_shift;
-	dwbc10->dwbc_mask = dwbc_mask;
-}
-- 
2.56.1

