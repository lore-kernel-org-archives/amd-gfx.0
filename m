Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E21B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JQr4CSL4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68E4010EFA1;
	Mon,  7 Dec 2026 04:12:17 +0000 (UTC)
Received: from mail-proxy25229.mail.163.com (mail-proxy25229.mail.163.com
 [103.129.252.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B87D110E16A;
 Sun,  6 Dec 2026 08:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5k
 y1EXY8GTR+61MVgDwq6UGMcMqEU+mOEwOrSn1IkyA=; b=JQr4CSL4owuuGFU4B3
 PfmL/geK6s29vCIPfB/sNaTfr5dnyav9FAKprXpGBesRMaCYwEvlx62Gd+1TsxX8
 VtwCC+zV+BKnCF3IGMZsD8QzNqHIps95JCrnmMq56NSYIQmpP1LIHRr7lyVrbTqK
 6+u7VYAuaegx87xVULvHYHvZc=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3d4zHFhVr6oHGMw--.27282S2; 
 Sun, 06 Dec 2026 16:03:20 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/amd/display: use kvfree() to free kvcalloc() DTN log
 buffer
Date: Sun,  6 Dec 2026 16:03:18 +0800
Message-ID: <20261206080318.94419-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3d4zHFhVr6oHGMw--.27282S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFW3JFW5Cr4UurWftw17GFg_yoW8Cw4xpw
 s5Jr15XryUZFnFqa47C3WruFyUGa93XFWjkrWUCw1avw15Arn8J3s8C3y0gr9rWFZrCa13
 XFZrJay29Fyq9w7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j6CJPUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QjXKGsVFsi6fAAA38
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dm_dtn_log_append_v() allocates log_ctx->buf with kvcalloc(), which may
fall back to vmalloc() for large DTN logs.  Both dm_dtn_log_append_v()
on reallocation and dtn_log_read() on completion free it with kfree()
instead of kvfree(), which corrupts allocator metadata if the buffer is
vmalloc-backed.

Use kvfree() in both places, matching amdgpu_dm_helpers_test.c.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 46659a83e466 ("drm/amd/display: Support reading hw state from debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 2 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 36f32ed4b..9c3346bd5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -4279,7 +4279,7 @@ static ssize_t dtn_log_read(
 		}
 	}
 
-	kfree(log_ctx.buf);
+	kvfree(log_ctx.buf);
 
 	return result;
 }
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 52c084f3b..5881cc0a6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -587,7 +587,7 @@ void dm_dtn_log_append_v(struct dc_context *ctx,
 
 		if (buf) {
 			memcpy(buf, log_ctx->buf, log_ctx->pos);
-			kfree(log_ctx->buf);
+			kvfree(log_ctx->buf);
 
 			log_ctx->buf = buf;
 			log_ctx->size = total;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

