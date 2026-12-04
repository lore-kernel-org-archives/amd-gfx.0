Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D58606A321
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6oj+2f8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8267410E954;
	Mon,  7 Dec 2026 04:11:48 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D061510ECF5
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 23:13:32 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so11204535e9.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 15:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796426011; x=1797030811; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bRAqNxF7H+ym+4gIonx65Bmt/wJ8borLUfOz8Id3Up4=;
 b=g6oj+2f80zFc5qCZaWpwazOWBImzdXH0EQVi/5n4kVInQI3SIDfbYmaAQa2wJwy27o
 s3kpk+dmuJZ8HCjFQ9bP6oVr3c+WjWqPal1Dnfav45w/wn7NcF3XD6k/jr6m1CCDx1E+
 /6WybKDs2f8diG/PO/hNQ/447OyuN3gvVu9rJ7s0pnQBuL1YrEP5RD5kTS+e13uCaxZ9
 jPodLm0MefXDh6VHM+ae2fI2NufWaSlqQvaOtBsXVITvCQp6U7jKwVldxd3nVAEEcG7E
 FndOeOxy6xy4pzhhREufLHonZyDxQBPsOu+1kbu63pfthQThvGnHMhNCP/EnCUn+/4Wb
 Yn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796426011; x=1797030811;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bRAqNxF7H+ym+4gIonx65Bmt/wJ8borLUfOz8Id3Up4=;
 b=VbaJIC3FibSDYPCG3w8Lh6+ER7Z1gFrC8hqq/FCFnLcRAIjIZimAHOuiMansujex2H
 KmirJiIES5cv9bFsfL6bxTrSRESRmGXNwCmJkWRj+JHqoaPxvLRotXNVfXS3kS7whLkW
 eFJAZqbRRsRXkawg2/SFzlRlvkPvZ2oV9vXqc3iCkR00w37tCAZZY3SOWEZpLDuYHmBQ
 m9Poojp0RNvkhs59yV/Mtvhtzlj8EqXHNT++7MI5FDqHLVVCnH0mwPt2gpqzA3yuRsUe
 fFRnJJb/j4q3IaCcm7YRiZonte5GE3ivJUnoVPJJS4Ux045fY9PU8HZq3YcEBK/jaZZO
 IFqw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQJv8pxi0bp19hhVk76Vu2E0Amr/kUWH/NeLmsbNIwRvQHuxgr9x4/BgrKeb0VUVbDG7WgjKRP@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ptUI73i9qmL6904RnFBo7OHBcbWXpUBYoQpMAK5mYtlwLj+1W
 VHhJQYRMalV1unMCcmLhobvdmncjdMXIepkB7GuTe0q7vh8qKjvvX9P1
X-Gm-Gg: AZFdTZfQveJONEcVNi5U1mmIcbp8K4qekv4pRw7/jcm6ge10Qss8puLcmLcl95YjZ//
 z5TjoCuVR2B2ED57SyvQBZPw5NKtZGQnXcZ1ywfhaSozWWR7Fx3894a/gVoTwT87s5c77dyCq2m
 zoru8iGoMl/fnrUoEmUHdO7ce9Y6Uun4HRPuzadMoCc309R9Hj6sgCKHK/35kU3OuHWoWdb9NKH
 Tzaym2BTiFefotudfMbsoLrmzEy7Icfx1WMkiw9qbY3i4f66sMmrsIweOw6bVlpHmUPMjgL9c81
 dNo6lcG7KZOn57c3BZYN2ZgG6glY572MRv6BsxkGbf4Jn9l+RmEKMOcrVAEf1A4vJj/aY+fsRUF
 mjeb7e1Ql7iYR8TqXGGKTeJbaqRmQMwKbLAkCAEmvBer6A2ERlIsDNJWvXkj4OJATPB7U26mbov
 GueQvc7XrP3+x+6If2sGrPJHki31WuusqOMRTkwrL6Ld9eGF4U0CRo3GBpD8FHvYJV6vvYhsevP
 Mjd/InBFLh93AVU3zkyEFKQR4Cf/mrKwLikJpl7fXsEtp8O2+nKmVpsysy/vUDIP7VSDkB/qaMA
 zcGoJnCi1wh7fWrm9GT5uKH7JV/r77kZRnICBc4BkNBts3tn/+VrftkLNRlRsRBzd5Jf6RzoLPP
 6VRXCuhuy+xdko+wihIWnJxeAmKsxpS0cG61so7w=
X-Received: by 2002:a05:600c:8b86:b0:4bb:b7a7:8377 with SMTP id
 5b1f17b1804b1-4bbeb8df0dcmr58877365e9.32.1796426010992; 
 Fri, 04 Dec 2026 15:13:30 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm187638245e9.10.2026.12.04.15.13.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 15:13:30 -0800 (PST)
From: Julian Braha <julianbraha@gmail.com>
To: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com,
 simona@ffwll.ch
Cc: linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] drm/amd/display: cleanup dead link_hwss_hpo_frl.c
Date: Fri,  4 Dec 2026 23:13:27 +0000
Message-ID: <20261204231327.2982965-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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

The link_hwss_hpo_frl.c file in drivers/gpu/drm/amd/display/dc/link/ has
always been dead code, since it was created with:
commit fd2492667680 ("drm/amd/display: move link_hwss to link folder and
break down to files").

Commit bc33f5e5f05b ("drm/amd/display: create accessories, hwss and
protocols sub folders in link") deleted the header link_hwss_hpo_frl.h but
seemed to miss this link_hwss_hpo_frl.c file, when creating hwss/. 

Later, commit cbb8e2044b9e ("drm/amd/display: Add DC link support for
FRL") created a copy of link_hwss_hpo_frl.c in hwss/ which is not dead.

drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c is not referenced
by any Makefile, and is not included as a header.

Let's clean up this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 .../amd/display/dc/link/link_hwss_hpo_frl.c   | 62 -------------------
 1 file changed, 62 deletions(-)
 delete mode 100644 drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c

diff --git a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c b/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
deleted file mode 100644
index 4b5eccd994c4..000000000000
--- a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
+++ /dev/null
@@ -1,62 +0,0 @@
-/*
- * Copyright 2022 Advanced Micro Devices, Inc.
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
-#include "link_hwss_hpo_frl.h"
-#include "core_types.h"
-#include "virtual/virtual_link_hwss.h"
-
-static void setup_hpo_frl_stream_attribute(struct pipe_ctx *pipe_ctx)
-{
-	struct hpo_frl_stream_encoder *stream_enc = pipe_ctx->stream_res.hpo_frl_stream_enc;
-	struct dc_stream_state *stream = pipe_ctx->stream;
-	struct pipe_ctx *odm_pipe;
-	int odm_combine_num_segments = 1;
-
-	/* get number of ODM combine input segments */
-	for (odm_pipe = pipe_ctx->next_odm_pipe; odm_pipe; odm_pipe = odm_pipe->next_odm_pipe)
-		odm_combine_num_segments++;
-
-	stream_enc->funcs->hdmi_frl_set_stream_attribute(
-			stream_enc,
-			&stream->timing,
-			&stream->link->frl_link_settings.borrow_params,
-			odm_combine_num_segments);
-}
-
-static const struct link_hwss hpo_frl_link_hwss = {
-	.setup_stream_encoder = virtual_setup_stream_encoder,
-	.reset_stream_encoder = virtual_reset_stream_encoder,
-	.setup_stream_attribute = setup_hpo_frl_stream_attribute,
-};
-
-bool can_use_hpo_frl_link_hwss(const struct dc_link *link,
-		const struct link_resource *link_res)
-{
-	return link_res->hpo_frl_link_enc != NULL;
-}
-
-const struct link_hwss *get_hpo_frl_link_hwss(void)
-{
-	return &hpo_frl_link_hwss;
-}
-- 
2.56.1

