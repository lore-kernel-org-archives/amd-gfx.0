Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C199E606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE9ZNWsR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37B9C10F133;
	Wed, 23 Dec 2026 08:47:18 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DE0610E4DB
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 23:11:23 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso8874365e9.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 15:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797981082; x=1798585882; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a9ePjrwwUgxnd8sVVqNHZ2ww2hQ2lg5ByGmFvFeutvE=;
 b=bE9ZNWsR4hQwHq3zK+UKFnR6ZVgR6vRHD5amx5UqNp3P//7kd94FBnmyEqtrRxedgi
 FFNO+dqA96rlgoFRNfCMJzjgRXzRzM1LhxIteFv8GZi/H3WNo0Wk++jBa72GfMUlZEh3
 d+clDTy4jkuqm30dDyYrVhyYsxq57qSWUQZoqlnPzBm5j/rYWWYnwAJPXHJJdi5jAogA
 K9cXYkr0PHcPLKHKrtOCCN1ILeAMiy4JnSzbO52s9PhxxO1HunsOZMcpLhQm6CqhRJp7
 vB6ERMTmntFUXfvkViATzE/Bd8GFNMzYg/rLfTZ1gF7DBsMckAQJAZWnQP2Vu3P2GzcJ
 JvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797981082; x=1798585882;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a9ePjrwwUgxnd8sVVqNHZ2ww2hQ2lg5ByGmFvFeutvE=;
 b=e3WWaaW/xezpeA5s2bmjSkHHoGocxQdSos4zCIqxPINQvCWWha0f+i4G6IQ89Dn3r2
 hEhB07qZX37JINkaGTkrjPJ270MnOeBdGMD5VVx1FrpNQwCMMTTAKehtdhhWF3obZdhC
 ReKW73SZGHNukWbN7Bk4bQzzdsTsjOhNv54tYzfY09tBb17JCAMDG683f/I+pQzjmsa+
 7I1Qe1Cw3ISqjNexSx8bxmpG5qfQq2VZP1KQcihEttc7dwA3SCxD8oasK9Ak413b3SIL
 yE//Z/jNY20Wmuad6dAeGoXiG6ThbVO2mhJmOAD/sb4JNPQS04ZJEUUaC4fy8gxzrGpb
 4QDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHwzd0NkJN479P0wVYB6qCSlwb+A3o1fJ1QC+c2Y16B5EAaB46wddQPzOH5vmO26KfZF2tIlYE+@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHxEjhXzzt4D7Qr3cWuNUe/yzNlbyUK6NlmWEPyMwkLP3LGt6T3
 hQX0PbfaxC4KSkFiUDy3WHu2MIQbvEyhEMaZs1KOBBwaVtEjj02alWg4
X-Gm-Gg: AZFdTZfNfaXfW+dDTjmUtKfR1W1tocZ6rlGWK1pKs64VXyLO3qmC7Yd4Nk6370DPNmw
 1nhx/ufInJfUmkDaV7GDe1nKW+vybLXUgeU8C4ffvXwhYU1vwlNDDRhQIxLpKkN/TPwiVHPuOz5
 2TrKcsOf3ZFFvgPCmPmXtoHsTC0Tl6cwzeGtxavalWQSLEgMxicetOS85HOPOjXgJ09HCsC4M3s
 rN2DtfYuh9N5Ya0kM3mOBzK/NdUf2YNMNn2eqjeqLxNvlDXEQjkIC/fZE1nWy4v87rUtd+ynRpY
 sA3Afj9xBRKuKPKBTyzdqIVfycETZrTjDk7BBU/0eWAQjw3Hs0x+A6D0MgYYqB3dXB3Z4brlRrM
 6X8e2Zy3Lhd5AD0KiS3+8MkaLfL2L2VCgT77YeXHniiWIDbytBRnnUpcr6ftZGBWSDQXwZtwa5t
 XpQk1vja8yXxPzzeaG/UBZPtZUrP3COfSn9hInKWBXYTbjyiuJ0jZRvuGFEd+LInTI5CrDebeR/
 aoXP+wC7RznpbsEQmikqcI78Y9lveqbAB3gTw/eNYACvnX3sqAUs40oP8xxoWgIEn1so8LFs8DL
 FRbGdB7ERrHn9d5ik1pe3Vq+4kHoApQsR19z5zQxExYq9U8jdQ==
X-Received: by 2002:a05:600c:3e85:b0:4bd:803c:837 with SMTP id
 5b1f17b1804b1-4bdcf8cc201mr65693705e9.17.1797981081678; 
 Tue, 22 Dec 2026 15:11:21 -0800 (PST)
Received: from localhost ([5.83.201.169]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efc12e8f12sm18748071f8f.37.2026.12.22.15.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:11:21 -0800 (PST)
From: Colin Ian King <colin.i.king@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Gaghik Khachatrian <gaghik.khachatrian@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Cc: kernel-janitors@vger.kernel.org
Subject: [PATCH][next] drm/amd/display: remove duplicated semicolon after end
 of a statement
Date: Tue, 22 Dec 2026 23:11:19 +0000
Message-ID: <20261222231119.4136709-1-colin.i.king@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:46:20 +0000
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

There is a variable declaration statement that ends with two semicolons.
Clean this up by removing the extraneous semicolon.

Signed-off-by: Colin Ian King <colin.i.king@gmail.com>
---
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
index 384bdb0410f1..599e90e8ab47 100644
--- a/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
+++ b/drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c
@@ -102,7 +102,7 @@ void dmub_dcn60_reset(struct dmub_srv *dmub)
 	const uint32_t timeout_us = 1 * 1000 * 1000; //1s
 	const uint32_t poll_delay_us = 1; //1us
 	uint32_t i = 0;
-	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;;
+	uint32_t enabled, in_reset, scratch, pwait_mode, outstanding_req;
 
 	REG_GET(DMCUB_CNTL,
 			DMCUB_ENABLE, &enabled);
-- 
2.55.0

