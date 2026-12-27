Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A9F606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvPpNo3x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA49510EAC2;
	Mon, 28 Dec 2026 08:25:41 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 460B510E3FC
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 19:07:14 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4f1579078b9so1575582f8f.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798398432; x=1799003232; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
 b=PvPpNo3xv3B0vGmdH0ot/sri5vujPR8pM4pkA9bKXLal4Qy6zFu2R0IB+RE+UvwuT7
 OoOXqm1zcmKFtrlgvEqfGuI/5za6/FYGJ08WLNoxVmi9mlRNxZ5GuvQIbeRdvw83zE8W
 MBcb7N226OoIbdEfihuPoDRVuOwXzdqISoA9LU1rx3NFP02s8y5l0C/c/YnvUr2VcPgN
 vtmWf759JwebK0x4doy1zBAY6Zr+EOeRDVJvhpG3BWl+lnfxx7OJiJm3WTkAUCI6gnr2
 /LUAFq30FSLcZCBSvUpNGHmYHKn8hIwgqy28qHv4wtDvDnvfOfrx7/llou40G64heVHi
 hv1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398432; x=1799003232;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
 b=GjfVgY1hJQUOQvaww7Aq+5pgDBhe5MXnyHRNBq0PPQ2/qmMAof/7UulrfLiWLQmE+G
 9Lcg1yv9aAh5U+S+pH/rPFfrgH5h9Z6zVwvFTaztroVW99cyWa01oV/TwSluPr8VqoYE
 AayalJtSMeL/YSxA4PPjswL9HTL572pxyeeimwGgTHyqtodznMwFj5ngWZhiuI/0rINA
 MzLQ9FIgg3JpN0gd1Z7lhNn3gNiV8mO3f5Cg/rpyu2n72FqwCVULwDaQrpXHUBnnGvOq
 gG3Fz8mZPH2LFxur4IOQu0AH5uKfpy4gWy7j2CZiJswF4LtvYrMjeGSTGpklvXG2RREU
 F/9Q==
X-Gm-Message-State: AB4q+uFHNuq6x1FHio41GXQExuXfEI33+vGgwsWbR6uRyCT/oVt9k9Xg
 Gizj5owpKEe5DnUXqoXoxjSQasw2CtTVvxM1jiS37AIf+wuTp4rA8/d8
X-Gm-Gg: AZFdTZcwSEnhlRev9bpUL47+UlaSnOTMS4/xTkv1dEnXuygfhuy4jAVzv2qNArX5awC
 FXAia77zm5DWR2+X3VdHK5sAWCbwefjcmB8GT3VSnVL+vSAsewy9rU/SWdpCAB3822Ko257mHYa
 RcrGMhvqFRAR09q8VYstLYJcZLwY1oYp9P2XhUXm9tIcoKubSRO2JTpIXb4/2aZqu3AvFR1wzaI
 RCSQ1zdm0Orqbt8wTS9vIUvn8E8vb+RNr9MMV0wU4Uwzu8reSIz6pdykpxNS4iqNja47lP5mcsQ
 5IxKBTg6skhe9CoWIGZbZHB/nu5FdlEtd/qZigTHfe/z+SVQJZJXHLFNDi3Z0Bu+dVXX3ZM834d
 BsYy5N22NkZegXD0qSlciVqcjlMcEh8XW/It+C8LCJJpxyKI+k/rQDbz1+rzD5yKzPv5OJYJ5Ei
 Ahm7qraM3Y+32ReF21uX76vaajmjknVWG+89sYmJydRtjK7seHhjw0czIHssa44pszKmZtkI1E1
 3Z8RMLTFmbaoA1S1lJkxV5Pc4XE/3g8cM/7jnbahEJTtoVlZU+t1x7f5D0l8i1dhDWdpPA2wkz5
 ofWU/Pj4OTRC9vqA6dp/jpQK0a+LLYCb//PaNLK2foFSSAVQx3/0Ko9aVH8YDsilni3T+gYM2D8
 Vbf+VbbJvTkIs+/zn5il3YWQWbRhKOsRyIxztu1bPv5sxTpsZVPcEt3w=
X-Received: by 2002:a05:6000:41d1:b0:4ef:a931:2d12 with SMTP id
 ffacd0b85a97d-4f00e1d6b87mr27619323f8f.47.1798398432546; 
 Sun, 27 Dec 2026 11:07:12 -0800 (PST)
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
Subject: [PATCH 1/2] drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
Date: Sun, 27 Dec 2026 20:07:09 +0100
Message-ID: <20261227190710.877490-2-gyula.sbk@gmail.com>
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

When userspace maps a GDS, GWS or OA BO into its VM we write a valid
PTE for it. GDS, GWS and OA are on-chip memory and not VRAM, but the
PTE still gets a VRAM address and ends up pointing at the start of
VRAM, at memory owned by other BOs.

radv maps every BO it creates, GDS and OA included, so we can't just
refuse the mapping. Leave the valid bit off instead.

Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 9ad3b6fa6853..91b43c3a8815 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,7 +1451,11 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	if (mem && mem->mem_type != TTM_PL_SYSTEM)
+	/* GDS, GWS and OA offsets are not memory addresses */
+	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
+	    mem->mem_type != AMDGPU_PL_GDS &&
+	    mem->mem_type != AMDGPU_PL_GWS &&
+	    mem->mem_type != AMDGPU_PL_OA)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-- 
2.56.1

