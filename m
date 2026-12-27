Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EFE606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvaZVz0s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A9F410ED3A;
	Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC4CE10E5F6
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 19:07:14 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so3983416f8f.2
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798398433; x=1799003233; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LjFNPsgS4YMk8+sZgK2FtV45FDf+Llh4WgFzCpWwYeU=;
 b=jvaZVz0sE/9PyZbhHUfV+MXNXkwUElhJa/7o3Fl9SAdZDrtCUtNqg/MXro+FUG7iT5
 g5zW/saAtriWn74ASMhARPwGymfaH+DwmL/7oCgZOC7mCZdLYD1fKrUxLIWBYfBM/cYw
 JkiPpXjBmhb97K2fMgCTYV6/c2tEK6Qjs7N+lQE97whY33iytdjrSMwhAJyqambKLTKE
 UxmSJAgogYLBGGBMQJzw2j4S//ZBGKbvQYx+GezCsKxgH2FmlK8KU1SAj09esIl6n8W+
 pWHOINy5aLqUCsxJuXcqRfO4eEM5RX3+/e9wYmqxzLxiwy0dDf2TDOBeZzGCx2YAFUNP
 PSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398433; x=1799003233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LjFNPsgS4YMk8+sZgK2FtV45FDf+Llh4WgFzCpWwYeU=;
 b=fYp1gOpMFAOr1aUK0mPBae716jWLUWx//DCJD9eF4ckh/2gh0rztKzqpEEzAgroYK9
 ED1IMXwVHI/DY7BuILV+Tp6HvkZs+iGwlQZdSQOUdrg3Xk8DRMRdR33vcCIhyyiTb6Er
 mX0IW3TF1cfzvzE7K2/eFrmcblYXyrWG7xy8l3LOOuXWTZolMGtH3c5yBDfpiXS1jmDd
 payc9opcfG4uIbNbnhBI4JovfFiM7yTmzF2D9ffpucFq7vnexI3dSpitoeG7Mocz82mY
 BfRoArO0PQRzfAwrLZArhw0m8c86e7Czy6deDfg1wXxjriMgzTz07janOxcPLqW0tyhB
 hqCA==
X-Gm-Message-State: AB4q+uEFOaNpWyon4k6jlVa6LFDwMMmMxSYA2GnqvfdQp+TH4Md4Hr7S
 8wFe90EQ88NIpDQ8eQ8ToS2mVDMNXkOYu8LwYXVBbG3/kcWq16sXVfS+
X-Gm-Gg: AZFdTZdTw/SDQwOmcQmgVRURC2LudVnY6I9O5M2SCsSVzH4++GP9ZjzXEU1UiVP1oQM
 SKNTPPhQyDE/gJh2CvsazvDhhDqq3k0a4YxJhHoTYP8lXjmqEYqBfHwg0gvlzHX9Op9z0nInwim
 sRNQTX0E1U6R1SieICatHq2ezklrGImUOZ8i6RBUmhWbfd7UXSmRjY4zO4npmBirfeZCS0/BpxV
 nG7gQXhc9NesvxMwyTxQrsyu2iy5x3XhW9JjFgVNqkOnnVfsKcEua35Q2Ga651GHSOHdVInnDM1
 j5VeEu/0nFAlA1pldJ6WJLmGdVGlb8klN0JacrmbhQIl3tbZrRpxlhL1O2IRoRlWp4wy93PbSZA
 McJ50/+OEvROiLyFrAVGq3YRPNOShsRkkliiVtj1IXPD/hciQJMY7iC7Se6k/coJDIaa6p4m9TZ
 J++OGd7BC9PyC6jt/O0uaS2561l+Cwoxn3IfvMs2kLY60LJWVXe9IpKrQjKOZEn1ZW33Ysdd6h4
 4f7m1jg9lByDI7lXHmr5BTo7pvkwa0ykAfZJuyi/+UAOrowydFsJ4X+gR8Tlt10aWZK0qmxacjk
 eZYPP1XLa8cPK8eN9PS8wEtuGx1iL0jWQiObWKr2EefocvtPFfSVi8b95PAmf9MgVYtn3XwH2Qp
 NlUnagTjgihe9AyLKG6rU0XareP+6sSEwPA==
X-Received: by 2002:a05:6000:240f:b0:4f1:5b2b:5a52 with SMTP id
 ffacd0b85a97d-4f15b2b5ebamr12036055f8f.8.1798398433135; 
 Sun, 27 Dec 2026 11:07:13 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm56811080f8f.40.2026.12.27.11.07.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 11:07:12 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Shashank Sharma <shashank.sharma@amd.com>, stable@vger.kernel.org
Subject: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
Date: Sun, 27 Dec 2026 20:07:10 +0100
Message-ID: <20261227190710.877490-3-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227190710.877490-1-gyula.sbk@gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A doorbell BO mapped into the VM gets a valid system PTE, but the
address in the PTE is the BO's offset in the doorbell BAR and not a bus
address, so the GPU accesses low system memory instead of the doorbell.

Nothing can depend on doorbell BO mappings since the address was never
right. Leave the valid bit off like for GDS/GWS/OA.

Fixes: 5f2f78314c5c ("Revert "drm/amdgpu: don't allow userspace to create a doorbell BO"")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 91b43c3a8815..b6ced187220e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,11 +1451,12 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	/* GDS, GWS and OA offsets are not memory addresses */
+	/* GDS, GWS, OA and doorbell offsets are not memory addresses */
 	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
 	    mem->mem_type != AMDGPU_PL_GDS &&
 	    mem->mem_type != AMDGPU_PL_GWS &&
-	    mem->mem_type != AMDGPU_PL_OA)
+	    mem->mem_type != AMDGPU_PL_OA &&
+	    mem->mem_type != AMDGPU_PL_DOORBELL)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-- 
2.56.1

