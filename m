Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BC1606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SaLRKGy8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05F7610F653;
	Mon, 14 Dec 2026 13:55:23 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6C5410E59E;
 Sat, 12 Dec 2026 15:05:42 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70b06d005;
 Sat, 12 Dec 2026 23:05:39 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/radeon: initialize backlight data before registering
 device
Date: Sat, 12 Dec 2026 23:05:38 +0800
Message-ID: <20261212150538.3853426-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26ac9ca9f03a1kunm19f1a0fc121097
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTh0dVkoaSEpDGB5MSUJIHVYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
 ++
DKIM-Signature: a=rsa-sha256;
 b=SaLRKGy8Uo9Bl+W5fjcQqlZKfQcSOQmuetemwie2PyvS1+pEzVepBFeVygRO3SJ9pBth816gT5oHgnFqehG4dMiGAMER50KzkDodZbHsaQAlJiLwon3z2ScowC/oWxNuW/A3n4GAitUSf19evNf9Hd1q+0/SNzT1R1l8b6mfsnw=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=UpjbDzpVYdHePjHZJ2+oddH9aqsHY0Q9wfDOX3SDKpg=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon_legacy_backlight_init() allocates pdata with kmalloc_obj(),
which does not zero the memory, and registers the backlight device
before assigning pdata->encoder.  backlight_device_register() creates
the sysfs attributes, including actual_brightness and brightness, so
userspace can call radeon_legacy_backlight_get_brightness() or
radeon_legacy_backlight_update_status() while pdata->encoder still
holds uninitialized heap data.  Both callbacks dereference that
pointer.  KASAN reports the read, and the same callback then faults
on the stale value and kills the accessing task:

 BUG: KASAN: use-after-free in radeon_legacy_backlight_get_brightness+0x35/0x80 [radeon]
 Read of size 8 at addr ffff888009456000 by task cat/945
 Call Trace:
  <TASK>
  radeon_legacy_backlight_get_brightness+0x35/0x80 [radeon]
  actual_brightness_show+0x5d/0xc0
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  do_sendfile+0x5a2/0x670
  __x64_sys_sendfile64+0x142/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>

Move the assignment of pdata->encoder and the backlight level and
polarity setup before backlight_device_register().  The setup reads
RADEON_LVDS_GEN_CNTL and only stores into pdata, so it has no failure
path and does not affect error handling: when registration fails,
pdata is still freed as before.

Fixes: 63ec0119d3720034dfd626c9785aefa5a6f972ca ("radeon: expose backlight class device for legacy LVDS encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/radeon/radeon_legacy_encoders.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, using
QEMU's ati-vga device (model=rv100) and the radeon module built from
the same tree.  The driver was loaded with backlight=1
connector_table=2; a kretprobe on backlight_device_register() held the
probe for 1 s after registration, and a reader on the second CPU read
actual_brightness during that window:

- unmodified driver: KASAN use-after-free in
  radeon_legacy_backlight_get_brightness() and the subsequent NULL
  dereference in the same callback, 3/3 runs
- with this patch applied: no report and the probe completed, 1/1 run

The module builds with no warnings before and after the patch (W=1 V=1,
x86_64).  checkpatch --strict is clean.  On master b3b75d4f18c4 the
order is unchanged and the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/gpu/drm/radeon/radeon_legacy_encoders.c b/drivers/gpu/drm/radeon/radeon_legacy_encoders.c
index 1f82e2b57f5d..a7f45786b034 100644
--- a/drivers/gpu/drm/radeon/radeon_legacy_encoders.c
+++ b/drivers/gpu/drm/radeon/radeon_legacy_encoders.c
@@ -405,13 +405,6 @@ void radeon_legacy_backlight_init(struct radeon_encoder *radeon_encoder,
 	props.type = BACKLIGHT_RAW;
 	snprintf(bl_name, sizeof(bl_name),
 		 "radeon_bl%d", dev->primary->index);
-	bd = backlight_device_register(bl_name, drm_connector->kdev,
-				       pdata, &radeon_backlight_ops, &props);
-	if (IS_ERR(bd)) {
-		DRM_ERROR("Backlight registration failed\n");
-		goto error;
-	}
-
 	pdata->encoder = radeon_encoder;
 
 	backlight_level = (RREG32(RADEON_LVDS_GEN_CNTL) >>
@@ -441,6 +434,13 @@ void radeon_legacy_backlight_init(struct radeon_encoder *radeon_encoder,
 #endif
 	}
 
+	bd = backlight_device_register(bl_name, drm_connector->kdev,
+				       pdata, &radeon_backlight_ops, &props);
+	if (IS_ERR(bd)) {
+		DRM_ERROR("Backlight registration failed\n");
+		goto error;
+	}
+
 	if (rdev->is_atom_bios) {
 		struct radeon_encoder_atom_dig *lvds = radeon_encoder->enc_priv;
 		lvds->bl_dev = bd;
