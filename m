Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A14A606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=euItmctJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED0241122B7;
	Wed,  9 Dec 2026 13:56:36 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBB5E10E32F;
 Wed,  9 Dec 2026 03:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hE
 A5NxyNrrT6oqoF2wsjG83U1ghg1mNhWM4FKL69jes=; b=euItmctJLAxT7W/TeD
 NVKylGsr9cCOfhT/SqiyfwnRRdXhrDGrihJqzLBjRmn4tIPyVVfAkj21aa2Owvv5
 AMYMIerjCoQ2KnmT5gQKe1X70OL/PEKt+lQSoH/BNBvfEiJhNGDYw/tsE1ZteosE
 XmddZkxWHTLOow9ANFJ+rqRxE=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wDnq8sJyxhr71+eNA--.10403S2; 
 Wed, 09 Dec 2026 11:29:13 +0800 (CST)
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
Subject: [PATCH] drm/amd/display: Free ILR write buffer on early returns
Date: Wed,  9 Dec 2026 11:29:13 +0800
Message-ID: <20261209032913.424-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnq8sJyxhr71+eNA--.10403S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJryrJF47KFyUurWrurWkCrg_yoW8Cw15p3
 98Gry3Xry7AF12q3s8CF1S9FW8CFykXF17KrWUC34av3W5JF15JFWrKFy3G3y3Wrs2k39x
 AFsIy3y7uF1qyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j8Ma8UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0QrVw2sYywprAgAA3W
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

edp_ilr_write() allocates a 40-byte heap buffer (wr_buf) to parse
userspace input written to the eDP ILR debugfs node. Two subsequent
early return paths forget to free wr_buf: when reading DPCD fails, and
when the sink has a DPCD revision below 1.3 or reports a zero link rate
entry. Writing to the debugfs node on a pre-DP 1.3 panel or when DPCD
access fails therefore leaks 40 bytes per write.

Free wr_buf before returning on both paths.

Found by static analysis and compile-tested with CONFIG_DRM_AMDGPU=m,
CONFIG_DRM_AMD_DC=y, and CONFIG_DEBUG_FS=y.

Fixes: 70487a99eeff ("drm/amd/display: Add debugfs entry for ILR")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 36f32ed..4f938af 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -3879,12 +3879,15 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 	}
 
 	if (!dm_helpers_dp_read_dpcd(link->ctx, link, DP_SUPPORTED_LINK_RATES,
-		supported_link_rates, sizeof(supported_link_rates)))
+		supported_link_rates, sizeof(supported_link_rates))) {
+		kfree(wr_buf);
 		return -EINVAL;
+	}
 
 	dpcd_rev = link->dpcd_caps.dpcd_rev.raw;
 	if (dpcd_rev < DP_DPCD_REV_13 ||
 		(supported_link_rates[entry + 1] == 0 && supported_link_rates[entry] == 0)) {
+		kfree(wr_buf);
 		return size;
 	}
 
-- 
2.43.0

