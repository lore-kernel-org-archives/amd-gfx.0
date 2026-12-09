Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EEA606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHaWBrA0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E5141122C8;
	Wed,  9 Dec 2026 13:56:42 +0000 (UTC)
X-Greylist: delayed 396 seconds by postgrey-1.36 at gabe;
 Wed, 09 Dec 2026 10:24:42 UTC
Received: from proxy25211.mail.163.com (proxy25211.mail.163.com
 [103.129.252.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9D1410E611;
 Wed,  9 Dec 2026 10:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=aL
 +oUQ8vL+bDPWySTc9jpMa/jCp9vv3TxIvBy84h7pQ=; b=RHaWBrA0u6B1hV8BYK
 ZsRCqr4zJC+Kd3W4o/pbosL4V9wyGtbj6WQnXfmdEyc6qxCBhpKuaJP5FmtZiI6C
 /nQNlg+E/ujaKnTF937vQyHcRvjKFLcRVBSi8xQDGiguy2OgrxOkXG0iCn4/U+WT
 RqbXbeSZQrNeGbiirSSwtdghw=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wDX_0suKhlryhSBOQ--.38084S2; 
 Wed, 09 Dec 2026 18:15:10 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>,
 Cong Wu <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/amd/display: Free ILR write buffer on early returns
Date: Wed,  9 Dec 2026 18:15:10 +0800
Message-ID: <20261209101510.402-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDX_0suKhlryhSBOQ--.38084S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr4kCw4ktFyDur4Dur1fXrb_yoW5WF1xp3
 95Kry3Cr9rAr1Iq3yDCa1fWa4jk34kXF4UKrZ8Cw1a93W5JFn5GFWFkay29ayUuFZrKa1a
 qFy5AFW7Zr1qyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jF_M3UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC9A+2pGsZKi9Y2QAA3f
X-Mailman-Approved-At: Wed, 09 Dec 2026 13:56:33 +0000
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
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yi Lu <amatri@whu.edu.cn>

edp_ilr_write() allocates a 40-byte heap buffer (wr_buf) solely to parse
userspace input via parse_write_buffer_into_params(). Commit e121ccca8a4a
("drm/amd/display: Fix IGT ILR link training failure on Replay panel")
added two early return paths after parsing (when reading DPCD fails, and
when the sink has a DPCD revision below 1.3 or reports a zero link rate
entry) without freeing wr_buf, leaking 40 bytes per write on those paths.

Since wr_buf is not used after parse_write_buffer_into_params(), free it
immediately after parsing (matching trigger_hotplug() in the same file)
and drop the now-redundant later kfree(wr_buf) calls so all return paths
are covered in one place.

Found by static analysis and compile-tested with CONFIG_DRM_AMDGPU=m,
CONFIG_DRM_AMD_DC=y, and CONFIG_DEBUG_FS=y.

Fixes: e121ccca8a4a ("drm/amd/display: Fix IGT ILR link training failure on Replay panel")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v2:
  - Update Fixes: tag to commit e121ccca8a4a ("drm/amd/display: Fix IGT
    ILR link training failure on Replay panel"), which introduced the
    two leaking early returns.
  - Free wr_buf once immediately after parse_write_buffer_into_params()
    and remove the redundant later kfree(wr_buf) calls.

v1: https://lore.kernel.org/r/20261209032913.424-1-cod2643377464@163.com

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 36f32ed..87cbb56 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -3849,11 +3849,10 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 		kfree(wr_buf);
 		return -EINVAL;
 	}
+	kfree(wr_buf);
 
-	if (param_nums <= 0) {
-		kfree(wr_buf);
+	if (param_nums <= 0)
 		return -EINVAL;
-	}
 
 	switch (param[0]) {
 	case LANE_COUNT_ONE:
@@ -3869,7 +3868,6 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 		valid_input = false;
 
 	if (!valid_input) {
-		kfree(wr_buf);
 		DRM_DEBUG_DRIVER("Invalid Input value. No HW will be programmed\n");
 		prefer_link_settings.use_link_rate_set = false;
 		mutex_lock(&adev->dm.dc_lock);
@@ -3906,7 +3904,6 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 						NULL, link, false);
 	mutex_unlock(&adev->dm.dc_lock);
 
-	kfree(wr_buf);
 	return size;
 }
 
-- 
2.43.0

