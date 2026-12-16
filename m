Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6566B606A68F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXrAzNMr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB60210FB17;
	Wed, 16 Dec 2026 20:17:21 +0000 (UTC)
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com
 [74.125.224.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 518E810EEC2
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:16 +0000 (UTC)
Received: by mail-yx1-f43.google.com with SMTP id
 956f58d0204a3-6804a308d57so2549757d50.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452235; x=1798057035; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
 b=wXrAzNMr8RcVAGJTWPs+6PD0jelfUMtJ+cdHBz6U/uRCOL3r0OmpNXkw9RsrOyP1Al
 r7FrDP6Ca8qvqKg7mO3aKSvaSWrYYeBrEqduA9QeooUleAlk7RN8UtCeZi5WT0HVcxC+
 fngTcd3eVLNp1D+SzUz9m/v75CERNeuZWUlm3CHJh4iv/umf3VCVWQo5L8/sH0eOmzN9
 ATQKprzSUR1+/sovX7U4SZVUw32Ph58iX4Nd6OjjRFyKEqzfxsoNtJKaMle0x6G2e2GI
 zGdyF/EzsRS9BcTbTTn0lHdhdGlDc6/9FEX76qXfwn2Bb3Gkm52nc+jZEpGJPUCou5Ru
 JT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452235; x=1798057035;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
 b=iP8CX6klnVTNnCJBoYuI2xDbAmzlXoF19TxFV34ecmunswykONuyfWZPJIhTbk9tXB
 tplG//QPYghyZf3/PfyVWWhqi5buAjNQ+UhfEDC5JhDvY2hrKUoidyvLjyPktx5gl9oe
 nSxS6OKuGMg2WADsgtRCc5dY4+NXYfFWSLxrIurpSxMh7+h2ny2A4BCcu6LPJ4WQM7OZ
 nnZNFb95SjFFYfKUl8ga0jh46O39SyzTen1wkj6XR1RMhvyg5TORxFtMOf+SAhfHNH8J
 5njJfcBJaHSBNG0rLaYudylS9HiYw7J5YQkPwHE3P9GzLcUhuWhqc1tWCZ20qu1gQp/M
 AsGg==
X-Gm-Message-State: AB4q+uH1NMC/yA0C8K6sVeTnqamYsE5/0fkXI0NJvpBvcGBaSSFbDqMI
 c8RxCduvXC9Bi6vTxQezQc880skvtC5pR3GRanwjm+iqHdQtBnDtDR/f
X-Gm-Gg: AZFdTZfo2zZkOSEfnIOYSssharovuoZLFvBnbklF/6o1YF5ePPLkA65BfR6lZgWIy6E
 lqiHWCX6AfxkaEk08x5E7DMrGuDOoaAeAnMuay/mFGXX9xCz07i1yo6HIp8cfsihYEtEO3RIQsW
 i3v+pD+qWBKB3smgy/5WHZ1nS84FK/iispAVboK0lZmH6Q3ZSdHzGR1/UNAqn9c5ksAQo4PMdSu
 q34OfJsidRtWpLTE1up7L3FsAcEIXVmQIefmqWy1j9XfQIIekOBI4rKCcvQjqH95h1K99QfAxo5
 B0tkx3TUWaOj9equEYkaZj6pnDTGYTYwz/FkNQg3e/8sPdpMGot4GvxRSvJTVvIsYSG9l6Xhy0j
 6VfhvC9FM48m+oCl8uOIjbmPeqwjb/8lDeAY0V2uyQq1NyH5Wg3h+zj/W+MD24KmlXqux2OUhbt
 Fuvo2YwNEZ07O0CBq7uVd74krDJPHXpkSuMXTlfSsyG6NiGsy9JMlzXQS0+AlDzfr1oJFcVxRVr
 xIEib+kFLU2uqUVGcKjKA1V5vQZzAvK7D2ZXOh7eMUzp6NYeUiqpY77KNcHz4kH1zC63mAQgh/R
 mZb2Li7xyDRo9Vtg48AzWdxfYRLVdcu499CbtsTDQtbQuZpm+t9UtgVLb3dyv4pEOSSGcDrzM2t
 BBXLuPhxp2JtFzndKLv44RCcHc3Rv79MO2B8xnlluvl0DhzYn/oCTj62ABkXjQg0=
X-Received: by 2002:a05:690e:419a:b0:67e:9212:9b8a with SMTP id
 956f58d0204a3-680a5c07581mr1292851d50.94.1797452235063; 
 Wed, 16 Dec 2026 12:17:15 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68095362403sm2346977d50.8.2026.12.16.12.17.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:14 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:13 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:09 -0500
Subject: [PATCH v7 2/8] drm/amdgpu: read devcoredump IBs according to their
 placement
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-2-e74b556769ce@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3601; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=auwzNVjOpxF7sPRhK9F9uctFw95j7TvD19tQi/YfonE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh65eL5a5sXP1QfLFzt/mB9zdd6VoFSnRrOo90+rP
 idMKPuh2zGRhUGMi8FSTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHSMGLk4BmGqzF4wMbedavdp6VSMnq7mLxlTWZMVxa7J3fHVvEUncsO1IcnEVI0PrDK+L6eE
 Z/MqPJwdFLHx98a/ZvqZzUjPcTGdVrV8cEcMNAA==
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

The devcoredump worker reads an IB through MM_INDEX/MM_DATA if its BO
has AMDGPU_GEM_CREATE_NO_CPU_ACCESS, and kmaps the BO otherwise. That
flag doesn't say where the BO is: BOs with it that have been moved to
GTT are skipped, BOs in CPU invisible VRAM without it fail in
ttm_bo_kmap(), and doorbell and MMIO remap BOs without it are read as
registers through ttm_bo_kmap(). ttm_bo_kmap() also maps the entire BO,
which needlessly vmaps large BOs, and the mapping is stored in
abo->kmap, clobbering any kernel mapping the driver already holds there.

Go by the placement instead. Read VRAM through MM_INDEX/MM_DATA. For
GTT, and for system memory whose pages are already allocated, kmap only
the pages covering the IB into a local map object. Skip every other
placement: GDS, GWS and OA have no CPU view (and an unvalidated GDS BO
in system memory would have its pages allocated by ttm_bo_kmap()), and
doorbell and MMIO remap BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 47 +++++++++++++++++-------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 5edf743d9dd8..0576e280bace 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -25,6 +25,7 @@
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -307,14 +308,11 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		if (!IS_ALIGNED(offset, 4))
 			goto output_ib_content;
 
-		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
+		switch (abo->tbo.resource->mem_type) {
+		case TTM_PL_VRAM: {
 			struct amdgpu_res_cursor cursor;
 
 			off = 0;
-
-			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
-				goto output_ib_content;
-
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
 			while (cursor.remaining) {
@@ -325,18 +323,41 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				amdgpu_res_next(&cursor, cursor.size);
 			}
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
+			 * A local map leaves a kernel mapping in abo->kmap
+			 * alone. None of these placements is iomem.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
-				goto output_ib_content;
+				break;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, size);
+			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
+			memcpy(ib_content, kptr + offset_in_page(offset), size);
 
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

