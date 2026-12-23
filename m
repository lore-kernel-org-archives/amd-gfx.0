Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BF0606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 10:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Gc18j8rz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21A0010E256;
	Wed, 23 Dec 2026 10:56:23 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63C9F10E41B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 10:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=HhcLWwGe3UHy4aI7UXd/hFfTUEtdBcn1wWhgDgWI3oE=; t=1798023375; x=2113383375; 
 b=Gc18j8rzUxzjC02uwzyNEfxeg8sSV3aQiOp9R4l0bcDgMrVuercKC9QsT+1wnIgSYDb1u4weLLC
 BSdnoZIsnTw2ZtiHFuLSry5paoj78Tf5HPwdFFJ24+SZtmEfTQ30/M0DTLca7se9hs4sOj4bGdA4B
 yMsgjEAnVxPZ89PXft7NwQ0Q10nNOZ+v1FRT48EhJxQsElpMr/jKvljHMMCzPFRG7/TmLuYzogcym
 epYZGrBPguynoww/wm6A7YstaDyr4TUJNP0cISh643qF45Th52M3ALQGojD3geDZV2rjYDUhk6SIC
 SSsrpcJDaFBM6RTe+Jb6cx6e2Cc3Wk82RzNA==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xgK0z-00000009Rx7-3Cdm; Wed, 23 Dec 2026 11:56:13 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Ray Wu <ray.wu@amd.com>, Tom Chung <chiahsuan.chung@amd.com>,
 Ivan Lipski <ivan.lipski@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>,
 Alex Hung <alex.hung@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [PATCH v6 1/2] drm/amd/display: Use memdup_user_nul in debugfs code
Date: Wed, 23 Dec 2026 10:56:05 +0000
Message-ID: <20261223105606.31553-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223105606.31553-1-tvrtko.ursulin@igalia.com>
References: <20261223105606.31553-1-tvrtko.ursulin@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace kcalloc + copy_from_user with memdup_user_nul for more compact and
safer code.

Until commit
0e387d83953b ("drm/amd/display: Test the bound before dereferencing in debugfs parser"
there was scope for out of bounds reads in parse_write_buffer_into_params
because it used to check for newline before it checked for end of buffer.

This has now been fixes in the above commit and what remains is to
simplify the code by using the available helper.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Harry Wentland <harry.wentland@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>
Cc: Ray Wu <ray.wu@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>
Cc: Ivan Lipski <ivan.lipski@amd.com>
Cc: Dan Wheeler <daniel.wheeler@amd.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
---
v2:
 *  Rebased for e3b643d7864d ("drm/amd/display: Simplify hdmi_automation debugfs with debugfs_create_bool").

v3:
 * Rebased for 0e387d83953b ("drm/amd/display: Test the bound before dereferencing in debugfs parser").
 * Therefore dropped the Fixes tag as well.
---
I sent a version of this patch in September or so, and a few times after,
but since AMD has fixed the out of bounds since I rebased it to keep just
the memdup_user_nul consolidation.
---
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 173 ++++++------------
 1 file changed, 61 insertions(+), 112 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 58eb418bdf32..3d6ff0944ac1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -76,8 +76,7 @@ static const char *const mst_progress_status[] = {
  *
  */
 static int parse_write_buffer_into_params(char *wr_buf, uint32_t wr_buf_size,
-					  long *param, const char __user *buf,
-					  int max_param_num,
+					  long *param, int max_param_num,
 					  uint8_t *param_nums)
 {
 	char *wr_buf_ptr = NULL;
@@ -91,12 +90,6 @@ static int parse_write_buffer_into_params(char *wr_buf, uint32_t wr_buf_size,
 
 	wr_buf_ptr = wr_buf;
 
-	/* r is bytes not be copied */
-	if (copy_from_user(wr_buf_ptr, buf, wr_buf_size)) {
-		DRM_DEBUG_DRIVER("user data could not be read successfully\n");
-		return -EFAULT;
-	}
-
 	/* check number of parameters. isspace could not differ space and\n */
 	while ((wr_buf_count < wr_buf_size) && (*wr_buf_ptr != 0xa)) {
 		/* skip space*/
@@ -243,25 +236,23 @@ static ssize_t dp_link_settings_write(struct file *f, const char __user *buf,
 	struct amdgpu_device *adev = drm_to_adev(connector->base.dev);
 	struct dc *dc = (struct dc *)link->dc;
 	struct dc_link_settings prefer_link_settings = {0};
-	char *wr_buf = NULL;
 	const uint32_t wr_buf_size = 40;
 	/* 0: lane_count; 1: link_rate */
 	int max_param_num = 2;
 	uint8_t param_nums = 0;
 	long param[2];
+	char *wr_buf;
 	bool valid_input = true;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-	if (!wr_buf)
-		return -ENOSPC;
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   (long *)param, buf,
-					   max_param_num,
-					   &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -377,12 +368,12 @@ static ssize_t dp_mst_link_setting(struct file *f, const char __user *buf,
 	struct amdgpu_device *adev = drm_to_adev(aconnector->base.dev);
 	struct dc *dc = (struct dc *)link->dc;
 	struct dc_link_settings prefer_link_settings = {0};
-	char *wr_buf = NULL;
 	const uint32_t wr_buf_size = 40;
 	/* 0: lane_count; 1: link_rate */
 	int max_param_num = 2;
 	uint8_t param_nums = 0;
 	long param[2];
+	char *wr_buf;
 	bool valid_input = true;
 
 	if (!dp_mst_is_end_device(aconnector))
@@ -391,14 +382,12 @@ static ssize_t dp_mst_link_setting(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-	if (!wr_buf)
-		return -ENOSPC;
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   (long *)param, buf,
-					   max_param_num,
-					   &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -580,27 +569,25 @@ static ssize_t dp_phy_settings_write(struct file *f, const char __user *buf,
 	struct amdgpu_dm_connector *connector = file_inode(f)->i_private;
 	struct dc_link *link = connector->dc_link;
 	struct dc *dc = (struct dc *)link->dc;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 40;
 	long param[3];
 	bool use_prefer_link_setting;
 	struct link_training_settings link_lane_settings = {0};
 	int max_param_num = 3;
 	uint8_t param_nums = 0;
+	char *wr_buf;
 	int r = 0;
 
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-	if (!wr_buf)
-		return -ENOSPC;
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   (long *)param, buf,
-					   max_param_num,
-					   &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -722,7 +709,6 @@ static ssize_t dp_phy_test_pattern_debugfs_write(struct file *f, const char __us
 {
 	struct amdgpu_dm_connector *connector = file_inode(f)->i_private;
 	struct dc_link *link = connector->dc_link;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 100;
 	long param[11] = {0x0};
 	int max_param_num = 11;
@@ -741,19 +727,18 @@ static ssize_t dp_phy_test_pattern_debugfs_write(struct file *f, const char __us
 	struct dc_link_settings cur_link_settings = {LANE_COUNT_UNKNOWN,
 			LINK_RATE_UNKNOWN, LINK_SPREAD_DISABLED};
 	struct link_training_settings link_training_settings = {0};
+	char *wr_buf;
 	int i;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-	if (!wr_buf)
-		return -ENOSPC;
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   (long *)param, buf,
-					   max_param_num,
-					   &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -1173,25 +1158,21 @@ static ssize_t dp_dsc_passthrough_set(struct file *f, const char __user *buf,
 				 size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 42;
 	int max_param_num = 1;
 	long param;
 	uint8_t param_nums = 0;
+	char *wr_buf;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-
-	if (!wr_buf) {
-		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
-		return -ENOSPC;
-	}
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   &param, buf,
-					   max_param_num,
+					   &param, max_param_num,
 					   &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
@@ -1437,12 +1418,12 @@ static ssize_t trigger_hotplug(struct file *f, const char __user *buf,
 	struct drm_device *dev = connector->dev;
 	struct amdgpu_device *adev = drm_to_adev(dev);
 	enum dc_connection_type new_connection_type = dc_connection_none;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 42;
 	int max_param_num = 1;
 	long param[1] = {0};
 	uint8_t param_nums = 0;
 	bool ret = false;
+	char *wr_buf;
 
 	if (!aconnector->dc_link)
 		return -EINVAL;
@@ -1450,17 +1431,12 @@ static ssize_t trigger_hotplug(struct file *f, const char __user *buf,
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-
-	if (!wr_buf) {
-		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
-		return -ENOSPC;
-	}
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-						(long *)param, buf,
-						max_param_num,
-						&param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -1623,26 +1599,21 @@ static ssize_t dp_dsc_clock_en_write(struct file *f, const char __user *buf,
 	struct dm_crtc_state *dm_crtc_state = NULL;
 	struct pipe_ctx *pipe_ctx;
 	int i;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 42;
 	int max_param_num = 1;
 	long param[1] = {0};
 	uint8_t param_nums = 0;
+	char *wr_buf;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-
-	if (!wr_buf) {
-		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
-		return -ENOSPC;
-	}
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					    (long *)param, buf,
-					    max_param_num,
-					    &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -1792,26 +1763,21 @@ static ssize_t dp_dsc_slice_width_write(struct file *f, const char __user *buf,
 	struct drm_crtc *crtc = NULL;
 	struct dm_crtc_state *dm_crtc_state = NULL;
 	int i;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 42;
 	int max_param_num = 1;
 	long param[1] = {0};
 	uint8_t param_nums = 0;
+	char *wr_buf;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-
-	if (!wr_buf) {
-		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
-		return -ENOSPC;
-	}
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					    (long *)param, buf,
-					    max_param_num,
-					    &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -1961,26 +1927,21 @@ static ssize_t dp_dsc_slice_height_write(struct file *f, const char __user *buf,
 	struct dm_crtc_state *dm_crtc_state = NULL;
 	struct pipe_ctx *pipe_ctx;
 	int i;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 42;
 	int max_param_num = 1;
 	uint8_t param_nums = 0;
 	long param[1] = {0};
+	char *wr_buf;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-
-	if (!wr_buf) {
-		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
-		return -ENOSPC;
-	}
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					    (long *)param, buf,
-					    max_param_num,
-					    &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -2123,26 +2084,21 @@ static ssize_t dp_dsc_bits_per_pixel_write(struct file *f, const char __user *bu
 	struct dm_crtc_state *dm_crtc_state = NULL;
 	struct pipe_ctx *pipe_ctx;
 	int i;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 42;
 	int max_param_num = 1;
 	uint8_t param_nums = 0;
 	long param[1] = {0};
+	char *wr_buf;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-
-	if (!wr_buf) {
-		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
-		return -ENOSPC;
-	}
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					    (long *)param, buf,
-					    max_param_num,
-					    &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -2477,26 +2433,21 @@ static ssize_t dp_max_bpc_write(struct file *f, const char __user *buf,
 	struct drm_connector *connector = &aconnector->base;
 	struct dm_connector_state *state;
 	struct drm_device *dev = connector->dev;
-	char *wr_buf = NULL;
 	uint32_t wr_buf_size = 42;
 	int max_param_num = 1;
 	long param[1] = {0};
 	uint8_t param_nums = 0;
+	char *wr_buf;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-
-	if (!wr_buf) {
-		DRM_DEBUG_DRIVER("no memory to allocate write buffer\n");
-		return -ENOSPC;
-	}
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   (long *)param, buf,
-					   max_param_num,
-					   &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
@@ -3671,7 +3622,6 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 	struct amdgpu_device *adev = drm_to_adev(connector->base.dev);
 	struct dc *dc = (struct dc *)link->dc;
 	struct dc_link_settings prefer_link_settings;
-	char *wr_buf = NULL;
 	const uint32_t wr_buf_size = 40;
 	/* 0: lane_count; 1: link_rate */
 	int max_param_num = 2;
@@ -3683,18 +3633,17 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 	uint32_t entry = 0;
 	uint32_t link_rate_in_khz = 0;
 	uint8_t dpcd_rev = 0;
+	char *wr_buf;
 
 	if (size == 0)
 		return -EINVAL;
 
-	wr_buf = kcalloc(wr_buf_size + 1, sizeof(char), GFP_KERNEL);
-	if (!wr_buf)
-		return -ENOMEM;
+	wr_buf = memdup_user_nul(buf, wr_buf_size);
+	if (IS_ERR(wr_buf))
+		return PTR_ERR(wr_buf);
 
 	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   (long *)param, buf,
-					   max_param_num,
-					   &param_nums)) {
+					   param, max_param_num, &param_nums)) {
 		kfree(wr_buf);
 		return -EINVAL;
 	}
-- 
2.56.1

