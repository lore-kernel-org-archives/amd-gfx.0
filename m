Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B796A606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yI+TBz7A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F243112982;
	Wed, 16 Dec 2026 14:26:37 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 312BE10E2F5
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 11:30:29 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f4f5bf835dso13738805ad.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 03:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420629; x=1798025429; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UcF69kHu7c3wZfwkb42gqsIjEs2TDeoSkH6L81eOgR4=;
 b=yI+TBz7AER6Rw1LI5f3S+h2urZkuwVuN3IYrKxXkw5HL/wFVFQicR3xbV8vOOhPo8W
 zWPyK+87aAUZlTGknm6PIsUWiTTf4cx7C9MM3ddFcP5rwtPVA+4xyHSmyTN8lUWaCxK/
 XKXJWh2rBEW/nucfQZgCupGd4cGxx5/a8o+A6FPAc5+U44TSdLwI2w7m/20zKRSoEkc3
 TMMNUpzP6yPAmtc1F8LSArSqlscBR7U5pNes6KD5kQsBmET8cxJSHlNu88v6rry3LhpP
 VI7OJ0Hj4aPcJefAPS7sDyg/54USR3bbOjPECG0XBR8uhYO8TH3LrBqPDn+dWa0nGY/X
 AFnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420629; x=1798025429;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UcF69kHu7c3wZfwkb42gqsIjEs2TDeoSkH6L81eOgR4=;
 b=cjanvNbBF41KrCYYVMkPbuTRci1MwQCE2mFJXWlUseDXlj9Ie131/TI/DJXFue3Mt2
 Uc8uvjPohzXl8CuvwMqyMazVseVoRsdzphUdS1aX6tZQDKmWwkY5yYHDthZ04AZK9F02
 1SnLHtYHLGX6lhIoQt6fp/Llzc92uGbYq+3joi4DJN8B24VwQ8FjXlfOU7cblf7ZRgeU
 QwTf/7YGzjpL6cG9yHgzjK7MW0Sv1q24qkYRZ0n8ROOF3Wk5DegP7OEdPT5DMxBwpjl1
 zrTtaLF5hFjINMJ+o9h1vzndk1C5STkBSq3milq0xCqW6fswxihAIVvbRFMpwVZJv7wR
 JaNA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZANYj2vEYrFXON9t2BR9HTO5ddFZ0nspFGon5fKLIukMliWUqGXLPj9fVgUxD+k83XzCrCvbe@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGiRfppwr9K1WdkdSiD1alJtiNoiS5tdArS92UbTeSeWymdqp+l
 KNI79l/8SwFoeMq9P3Ultx5NxZ2iZYZKVvrcAqtS+phttBlP/Z05MkJS
X-Gm-Gg: AZFdTZel0UltrJm7Gn7sicUYxRj2133wMfpaO9nitqywMtdaceeszzjDALZc/t21sMK
 8xSbHFUa1OkL1Ncbyu99EER7zzdXKjlwVY4SW7CLLLvla92+IrAlCDg4PXrx0YtrKrFXopyc5nD
 FCtw2YHcO5zcarEvSvyCyYw9WtHl+UUkesTpsQm+pSt6l+8nydQQlObpDCtQLy9TYYYO+dF6iBK
 sebOzTCCWKMnsacORXKexhDjto3Q5DcRggTE3oA+QjC1/N5nulzJ6xFIIn0FeqqSPvUUYhdgVM/
 MgFBu97Z4o2IRoUhGMEXQ2owsCGpC/5L4ovEIPvWvZVvAvsYuwbPI1rujQ1I0riaMkBtTc9bkNn
 QQ5fdy8HN3DVMHyg+tWgjqtDjyOcTwIIu0xPGVRms3oFFTV9WYb/W+06k7zaokjj6zh+dYu675y
 KByaafxdiLagNoYkKmp/eGfpe2nX6fClP1MnBxaAqME6qPt8qtC8OpM3aGxSovejk5Z8TVR7jVo
 JD5SsFqaMwPqP5akN6/EwrJW2lXN/ixPvEnpbpnm0on6Q6EJ5U15ZWlavBPP2SAJ7m6dWvZPLnG
 gPB30iF3k6Vur82eVPoNuE9RTXpIBhz7bf77zbOczcNR70wyvM2Q
X-Received: by 2002:a17:902:cf0d:b0:2f1:5992:73ee with SMTP id
 d9443c01a7336-2f51f2cd3c5mr19993745ad.52.1797420628459; 
 Wed, 16 Dec 2026 03:30:28 -0800 (PST)
Received: from operator.. ([59.152.121.5]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f511ee0c82sm41371115ad.45.2026.12.16.03.30.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:30:27 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Ashutosh Yadav <yadavxashutosh@gmail.com>
Subject: [PATCH] drm/amdgpu: Replace deprecated strcpy() with strscpy()
Date: Wed, 16 Dec 2026 16:59:22 +0530
Message-ID: <20261216112922.33846-1-yadavxashutosh@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 14:26:36 +0000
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

Replace deprecated strcpy() calls used to populate ras_comm.name
across AMDGPU RAS blocks with safer 2 argument strscpy() helper.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c   | 2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c  | 2 +-
 9 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98098..86e799299a7e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -1223,7 +1223,7 @@ int amdgpu_gfx_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "gfx");
+	strscpy(ras->ras_block.ras_comm.name, "gfx");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__GFX;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->gfx.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c
index 5a60d69a3e1f..3fa533d5b18c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hdp.c
@@ -39,7 +39,7 @@ int amdgpu_hdp_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "hdp");
+	strscpy(ras->ras_block.ras_comm.name, "hdp");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__HDP;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->hdp.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
index ec3833c79a01..34e4c6eb22cb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c
@@ -348,7 +348,7 @@ int amdgpu_jpeg_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "jpeg");
+	strscpy(ras->ras_block.ras_comm.name, "jpeg");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__JPEG;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__POISON;
 	adev->jpeg.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c
index 0f6b1021fef3..9796428e44e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.c
@@ -36,7 +36,7 @@ int amdgpu_mmhub_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "mmhub");
+	strscpy(ras->ras_block.ras_comm.name, "mmhub");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__MMHUB;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->mmhub.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c
index 55049a8635bd..8358f3f23be2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nbio.c
@@ -38,7 +38,7 @@ int amdgpu_nbio_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "pcie_bif");
+	strscpy(ras->ras_block.ras_comm.name, "pcie_bif");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__PCIE_BIF;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->nbio.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c
index 87ecbd429f95..2e9f329e78a0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_sdma.c
@@ -306,7 +306,7 @@ int amdgpu_sdma_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "sdma");
+	strscpy(ras->ras_block.ras_comm.name, "sdma");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__SDMA;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->sdma.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
index 31267be2bc7e..1cd0ce73dcc4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_umc.c
@@ -319,7 +319,7 @@ int amdgpu_umc_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(adev->umc.ras->ras_block.ras_comm.name, "umc");
+	strscpy(adev->umc.ras->ras_block.ras_comm.name, "umc");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__UMC;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->umc.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
index 1df2725d31e0..a3a73d1ec12e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c
@@ -1371,7 +1371,7 @@ int amdgpu_vcn_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "vcn");
+	strscpy(ras->ras_block.ras_comm.name, "vcn");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__VCN;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__POISON;
 	adev->vcn.ras_if = &ras->ras_block.ras_comm;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
index ccd6429ad7b2..3e20a7250d96 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
@@ -1344,7 +1344,7 @@ int amdgpu_xgmi_ras_sw_init(struct amdgpu_device *adev)
 		return err;
 	}
 
-	strcpy(ras->ras_block.ras_comm.name, "xgmi_wafl");
+	strscpy(ras->ras_block.ras_comm.name, "xgmi_wafl");
 	ras->ras_block.ras_comm.block = AMDGPU_RAS_BLOCK__XGMI_WAFL;
 	ras->ras_block.ras_comm.type = AMDGPU_RAS_ERROR__MULTI_UNCORRECTABLE;
 	adev->gmc.xgmi.ras_if = &ras->ras_block.ras_comm;
-- 
2.43.0

