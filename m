Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A93606A32F
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kqkh63Ng
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7ED8D1128FB;
	Thu,  3 Dec 2026 14:04:02 +0000 (UTC)
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E006D1126E5
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 01:07:57 +0000 (UTC)
Received: by mail-pj2-f8.google.com with SMTP id
 98e67ed59e1d1-3b3fa8df5c4so5894674a91.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 17:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796260077; x=1796864877; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yAnt5055A+TIpS6z7auAV6B0gBlfdOOnHThXuKFupmc=;
 b=Kqkh63NgnwCikhQjNYxrmWFzYz8jOWyIZlsIPOGU23SpB8gryrQdN5qOsQ4rmJn1XG
 EqQEfYc9cXjGt4h9rOSqY5tpST61pGQ3Z3qmRgB9VMR1Cz2fbG/jtk/R82DbrfYJznGA
 9+zDmy2QCA94tAHKEf60Caf9mUguG21vlEqvRsgIUSMhTkkAEoK/uazOsGMGiY2poI/O
 nPv6D8tHG72Ow/HmGJY8+mcUcsDDKl7uiqmXY23TVGcyRWAEum7564gBl5K1FwIUWbww
 uYb3Tfn0KlQ4eslEz8Zh41NzCIMWM1Eb1cyjMIODMqCuRqNRpbiMfrcJM6eO/tUYTa4e
 cLug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796260077; x=1796864877;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yAnt5055A+TIpS6z7auAV6B0gBlfdOOnHThXuKFupmc=;
 b=fEumTWKZLCSu42oiDQbWSRPwrLsjQFv2zPwWOSXmVay/p9Xr7C2BZPMSUN5bYmWzwQ
 0XbO/MSbFvZaqkmOm/jEwkZNSVMtKBulBpX/pofaiM5V7z/eXguj/BUeRqUUaRec9t77
 iFWfcr1SrAHMj5w7j/G+19jjDHME2B16zuEHqianDNx6GzsRLTIPzeD2oMYHk0Q7RDKx
 xX933bo00syMK43wVTpwhpOOTOhRt2zESmDQzjsCigcUBYLi1p5DcSloHsf4MrQv8hKx
 VuZbHaCnQD1BJnHN/hq1yGGYtMYIcFzB7T2ymSDoWtnlHpmBENm3J74UqqxFyXdNl1Ci
 kCuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFv9TpzQRxYEgLQP5wIESYj63O7yAPmPabc0BS0jS/sef8u+IfuNRVnDp/eN/PvYfc/xptIC4ZM@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9YgY77+u6QxQoQf02dVPkYiDYcCgQYYVPmA8AiqOtzGUbI/7gm
 D49QFdLQ6/7Lxsc5OmNOGPjbaAXZmmUsdajDtLSyZzimNnpPWgpRdlQE
X-Gm-Gg: AZFdTZfDZclJq5Wo8Z1sTtfv+6iAzaRVG0Uo3zVPFD8WY+gCt5Eaj+ssiDRIw7OsWZe
 p56htphaPKANldJKFmQHyL5nlHzgtIqPzpE7CjfXoNqFWDM0A1mTdxpiUxaFuvlGz7A9XVNylpI
 FC4hWC20/1SU1gkdyXP2EWrN6U4y6idZK978m3Nk+FgZxhXI/VaifTh9GAxkxH9nEOAHaOQNerr
 /1rSIakN5X5chd8ZraqDzpDR0YTtDhmvjGeuG/fX4me43u56lGbAsQLztNze3E/+fP8nOMB20JC
 UnOIpeHHvHsMCSnCYiJwxaDlOz3oejtn2btF2nbuPNk4Jb+o3vNTzGRhbrkmSklbvXauLVA56q5
 hTOCqHvAILjF7+w/Dn3VCovVuMcPCqLpC0wUPxs5kDvOjLngEo+DRDwYn545NJRuAaRD0bVDyh0
 wW4TICWkHsmIQV3UgzmGb8zkLgcrYxA8ppfgGyqJDX9RgFmRUyaDkrxyEHvdsWYvkBXg9jjRzID
 Lkizq00GrEkSdrr/mDz4uAllheYGI/OH0B5i09TYJ1z/KKCI/3OxdfOgV31x/4mcKPxkWRC7Q5n
 bQtX7QSetBd0hiDCCrC7uA+lEYMbHwDxYYjy
X-Received: by 2002:a17:90b:1dcd:b0:3b4:bef:9bc7 with SMTP id
 98e67ed59e1d1-3b41c7d075fmr44797447a91.7.1796260077098; 
 Wed, 02 Dec 2026 17:07:57 -0800 (PST)
Received: from Yanzzps-Mini.lan ([14.155.122.40])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d06ee37sm21854070a12.28.2026.12.02.17.07.53
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 17:07:56 -0800 (PST)
From: Pavee Zheng <pavee.zheng@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 George Zhang <george.zhang@amd.com>, Wayne Lin <Wayne.Lin@amd.com>,
 James Lin <pinglei.lin@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Pavee Zheng <pavee.zheng@gmail.com>
Subject: [PATCH] drm/amd/display: fix kernel-doc warnings in amdgpu_dm.h
Date: Thu,  3 Dec 2026 09:07:49 +0800
Message-ID: <20261203010749.21924-1-pavee.zheng@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the missing trailing colons to the inline kernel-doc member comments
for @sw_counter_lock and @use_sw_vblank_counter in struct
amdgpu_display_manager. Without the colons, kernel-doc fails to parse
both member descriptions and emits four warnings when processing
Documentation/gpu/amdgpu/display/display-manager.rst:

  492: Incorrect use of kernel-doc format: * @sw_counter_lock
  499: Incorrect use of kernel-doc format: * @use_sw_vblank_counter
  809: struct member 'sw_counter_lock' not described in
       'amdgpu_display_manager'
  809: struct member 'use_sw_vblank_counter' not described in
       'amdgpu_display_manager'

Detected with tools/docs/kernel-doc and an AI coding assistant
(Antigravity/Gemini), which was also used to check sibling files and
draft this patch and commit message. Verified in a Linux container
(Sphinx 9.0.4) with "make SPHINXDIRS=gpu/amdgpu/display htmldocs"
(4 warnings on amdgpu_dm.h before, 0 after; verified rendered HTML for
both members), tools/docs/kernel-doc -none -internal -Wall -Werror, and
scripts/checkpatch.pl --strict. Full-tree "make htmldocs" and kernel C
compilation were not run.

Fixes: e2c1e6c20106 ("drm/amd/display: Queue vblank control work to sleepable context")
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index ad7e7d1a5051..c34185641695 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -490,14 +490,14 @@ struct amdgpu_display_manager {
 	struct mutex dc_lock;
 
 	/**
-	 * @sw_counter_lock
+	 * @sw_counter_lock:
 	 *
 	 * Guards sw_vblank counter.
 	 */
 	spinlock_t sw_counter_lock;
 
 	/**
-	 * @use_sw_vblank_counter
+	 * @use_sw_vblank_counter:
 	 *
 	 * use sw vblank counter instead of hw vblank counter. Can only be set
 	 * under dc_lock and sw_counter_lock.
-- 
2.54.0 (Apple Git-157)

