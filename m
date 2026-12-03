Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD137606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCidW/Nq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 427881128ED;
	Thu,  3 Dec 2026 14:04:02 +0000 (UTC)
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com
 [74.125.227.139])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B47D10E415
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 01:03:56 +0000 (UTC)
Received: by mail-pj2-f11.google.com with SMTP id
 d9443c01a7336-2f138cc0a18so15358015ad.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 17:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796259836; x=1796864636; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yAnt5055A+TIpS6z7auAV6B0gBlfdOOnHThXuKFupmc=;
 b=gCidW/Nqcvwq52tmSaXKejw6Dk5CGZq0vl2NSXm8GNgLQoN6OZfLeFguxraRblP323
 rY7VaetrLdL0MFxluS6DNp3QMkBZf982CMgOaoFG2mNIVWrFXZEd/7Vw5VciPHYETUpb
 52o1S+XBRYz9ok8UJuPryfwLuPY4FM9sPApHBRiribx8vWu6alkP+Qw6BETHysrkqFfk
 r/H5g9J1sYMVvamTDXgkQ0ha8aiA4Nu4/nMFmTBhCtvW9OM3TKd+ar/yUeluFog4TPWa
 zzOaP4qh2SOPid9VwSt3UnhsFGovsQu5y1wfCK564yi7Flvb4X/Vsgbb4H0g7QcM8NQc
 TScQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796259836; x=1796864636;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yAnt5055A+TIpS6z7auAV6B0gBlfdOOnHThXuKFupmc=;
 b=Wkkl26tH+XtxfJ0QgzH7esnrsbuEDqXcproDtGOX9oqFcAUBlbOLfzpp7yFhHU9E6b
 qf+bOmQRPKMF0+M3gs/Axm5HPc0mmdi0ilNQm5n5ifb2rAJ3EDVdFSqKEz+uKR2AOieu
 PbHcsCVJtLFfLVjcg59cQratTlD14DpsAGVHMpNdQTDhtWlvPfArFPjkhckcvFc1CosE
 Il35VVrsbM/RD04CbznSCpN4tELMeCo0u4Bg/kV9M7qCT5WbE+IWU1jxNhzpJhLL35mH
 FQ70iUUwCfGSOv8Q3ishZtwrToI9IEfPiutXBa/j8IipZm3Pl3fyr0nwAPwvPloiZnZ2
 tqbw==
X-Forwarded-Encrypted: i=1;
 AL+hErE5amQkJwSIjSMFqAdsqee1ibdH6nMnXPUgJxwWW8S0f6G2eNjuN3wtPhZ0M5VY6UrThXm9HkFY@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9eYhMWmlEHhuddArIz7MSSffWzlKh0u7Z5C7Kisbd7523zNeXQ
 jliW258TZmFdMweKUcTG7OeVsxnt0gG+T6kjxnkKOt0u9oz+Qv12Ckwg
X-Gm-Gg: AZFdTZfzAIYVAQLcUaGAvUfFsq+ZMgyeMtlTdMoL7icUCfb/iAxEW0LP2nCbHWH/lwf
 0WEYkO75jdKL3ZFUXkYxZFZlL+jtVdR+mUMvSGXsZADmfGg/MAQ30s/oy7Wgk+CcY00Rg7tN6zl
 gSFErxHaeGepSWhys1Tah/LSUa9+gB/viO+DauyBDYLutXbEUYhO9HgmksVJJdMEJbZxRq/1jyL
 wIopWikhCdNwJykFXOgQJRUeFySu8w/ar+Rnt9RWPXqnyUlaax/mR3qBv8Ye6E3zBIadthmsYi8
 tlLGFkPYctEN+z4tjak8CeYsY+a5MTYBxcT9E9sm46R/1g9eEwOlLVed9zQZTWoudXf09lVlIK9
 C+1Mgb3Y+2TkGup1KI/fXJFRgJqulqO4ZlXvtXodKxMCkDbWq69W0tlY51ZUYD+qp5FtfU74W83
 94GfRiE2Mb+gSQQ+EYXbsKela3mEfrYyCGbkh9Akdylj1R0tixFtwb4ki0gRz216mDfabNgXUv7
 PnWAOiHkXZuJdjOz44psLh+O0983LFmhbfkadifa6ZpOADr5y9+ty3tOL5yX4dWuRQ+TqYHO+td
 MvKc9OBEo/ECPNm8A56v8BhIIc1l2uMKVJmtVkDdGUF8C1Z7emRAH9r0bw==
X-Received: by 2002:a17:903:2903:b0:2eb:162e:37 with SMTP id
 d9443c01a7336-2f03f17d1d3mr316342995ad.16.1796259835907; 
 Wed, 02 Dec 2026 17:03:55 -0800 (PST)
Received: from Yanzzps-Mini.lan ([14.155.122.40])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1a69sm204173335ad.18.2026.12.02.17.03.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 17:03:55 -0800 (PST)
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
Date: Thu,  3 Dec 2026 09:03:47 +0800
Message-ID: <20261203010347.19707-1-pavee.zheng@gmail.com>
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

