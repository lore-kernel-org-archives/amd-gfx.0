Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F26606A33C
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 12:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=XTVSmQJF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73FF610E84D;
	Wed, 23 Dec 2026 12:01:07 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6833510E84D
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 12:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=3sJjbnOoGfjqVhSVQK4XWj+wTehf4V9UNH3h/rSO2l8=; t=1798027261; x=2113387261; 
 b=XTVSmQJFhdlXS7J8HRNratbXOvrE7Cy1eXMAXxPF+kGTP5u05aeVOtyvqYJfYEssOR31/R7c/rA
 Tyom5+tvN0OpgMfTqslo59HJkhUBYqMRANaLp8K2/KHi9LxflRRVeXSepobtjioUg9j+891twjw70
 Kc5XvNIcBmrWgue1uGOqZtk+0o/yjDZWif62KIBANH37CtTMKlIWG50Wr08RIr+Vvmv0X0WWV1ANA
 LvDoIXKWoCHMfEMcd61fed0hUcto0MepB4Fu/jxiFlnNy3ZBbjpNnlxzUJ3R7WYISzh+9sZBtR4Z7
 01aW0CuwC0PHYSTGzUrVUJ8OksNO3un1uvmg==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xgL1f-00000009TAC-2Kes; Wed, 23 Dec 2026 13:00:59 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Alex Hung <alex.hung@amd.com>, Ray Wu <ray.wu@amd.com>,
 Tom Chung <chiahsuan.chung@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Dan Wheeler <daniel.wheeler@amd.com>
Subject: [PATCH v7 2/2] drm/amd/display: Simplify debugfs token parsing
Date: Wed, 23 Dec 2026 12:00:57 +0000
Message-ID: <20261223120057.33495-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223105606.31553-3-tvrtko.ursulin@igalia.com>
References: <20261223105606.31553-3-tvrtko.ursulin@igalia.com>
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

The current token parsing is complicated, conflicting with itself, broken,
and also results in a lot of duplicated code throughout.

Lets simplify it by replacing the two pass (count arguments + parse them)
with a single strsep driven pass. The current two passes disagree on the
set of separators and this makes it consistent.

Then we also pull all of the repeated boiler plate into the helper -
buffer allocation, copying, checking pre- and post-conditions. This
removes a lot of the error handling from all the callers.

And another bug fixed, lucikly mostly harmless, where copy_from_user was
always copying a hardcoded length regardless of what the userspace had
actually written. Assuming the userspace memory was backed it would copy
neighbouring garbage into the string to be passed, or -EFAULT in theory
but probably none of the exercised callers to date constructed their
buffers in a way that can hit the latter.

There are some behavioural differences though to call out:

 * Before tabs were counted as separators but never split on. Now they
   become full separators.

 * Previously argument counting stopped on a newline but parsing was
   considering them as separators. Now they are always considered
   separators.

 * kstrotol failures used to be logged but assumed zero argument. Now the
   code errors out.

 * dp_dsc_passthrough_set had no error handling and writes with no
   parameters but not otherwise invalid would silently result in a
   successful disable of dsc_force_disable_passthrough. Now the debugfs
   write would fail.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: Harry Wentland <harry.wentland@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Ray Wu <ray.wu@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>
Cc: Ivan Lipski <ivan.lipski@amd.com>
Cc: Dan Wheeler <daniel.wheeler@amd.com>
---
v2:
 * Fixed buffer leak.
 * Improved commit text.

v3:
 * Undo some over-eager initialization removals. (Alex)

v4:
 * Fix checkpatch errors.

v5:
 *  Rebased for e3b643d7864d ("drm/amd/display: Simplify hdmi_automation debugfs with debugfs_create_bool").

v6:
 * Rebased for 0e785287a26d ("drm/amd/display: Validate link rate set index in edp_ilr_write").

v7:
 * Fix bugs introduced in v6 rebase.
---
This was a somewhat annoying rebase after recent patches which touched
this file. Lets see how it goes.
---
 .../amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 524 +++++-------------
 1 file changed, 129 insertions(+), 395 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 3d6ff0944ac1..b9f1a6413b2c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -67,76 +67,48 @@ static const char *const mst_progress_status[] = {
 	"clear_allocated_payload",
 };
 
-/* parse_write_buffer_into_params - Helper function to parse debugfs write buffer into an array
+/* parse_params - Helper function to parse debugfs write buffer into an array
  *
- * Function takes in attributes passed to debugfs write entry
- * and writes into param array.
- * The user passes max_param_num to identify maximum number of
- * parameters that could be parsed.
+ * Function takes in attributes passed to debugfs write entry and writes into
+ * param array.
  *
+ * The user passes max_param_num to identify maximum number of parameters that
+ * could be parsed.
+ *
+ * Returns number of found parameters on success or a negative error code.
  */
-static int parse_write_buffer_into_params(char *wr_buf, uint32_t wr_buf_size,
-					  long *param, int max_param_num,
-					  uint8_t *param_nums)
+static int parse_params(const char __user *ubuf, size_t size,
+			long *param, unsigned int max_params)
 {
-	char *wr_buf_ptr = NULL;
-	uint32_t wr_buf_count = 0;
-	int r;
-	char *sub_str = NULL;
-	const char delimiter[3] = {' ', '\n', '\0'};
-	uint8_t param_index = 0;
+	char *buf, *tmp, *token;
+	unsigned int i;
+	int ret;
 
-	*param_nums = 0;
+	if (size == 0 || size > PAGE_SIZE)
+		return -EINVAL;
 
-	wr_buf_ptr = wr_buf;
+	buf = memdup_user_nul(ubuf, size);
+	if (IS_ERR(buf))
+		return PTR_ERR(buf);
 
-	/* check number of parameters. isspace could not differ space and\n */
-	while ((wr_buf_count < wr_buf_size) && (*wr_buf_ptr != 0xa)) {
-		/* skip space*/
-		while ((wr_buf_count < wr_buf_size) && isspace(*wr_buf_ptr)) {
-			wr_buf_ptr++;
-			wr_buf_count++;
-			}
+	i = 0;
+	tmp = buf;
+	ret = -EINVAL; /* At least one parameter must be there. */
+	while ((token = strsep(&tmp, " \t\r\n")) != NULL) {
+		if (!*token)
+			continue;
 
-		if (wr_buf_count == wr_buf_size)
+		if (i == max_params)
 			break;
 
-		/* skip non-space*/
-		while ((wr_buf_count < wr_buf_size) && (!isspace(*wr_buf_ptr))) {
-			wr_buf_ptr++;
-			wr_buf_count++;
-		}
-
-		(*param_nums)++;
-
-		if (wr_buf_count == wr_buf_size)
+		ret = kstrtol(token, 16, &param[i++]);
+		if (ret)
 			break;
 	}
 
-	if (*param_nums > max_param_num)
-		*param_nums = max_param_num;
-
-	wr_buf_ptr = wr_buf; /* reset buf pointer */
-	wr_buf_count = 0; /* number of char already checked */
-
-	while ((wr_buf_count < wr_buf_size) && isspace(*wr_buf_ptr)) {
-		wr_buf_ptr++;
-		wr_buf_count++;
-	}
-
-	while (param_index < *param_nums) {
-		/* after strsep, wr_buf_ptr will be moved to after space */
-		sub_str = strsep(&wr_buf_ptr, delimiter);
-
-		r = kstrtol(sub_str, 16, &(param[param_index]));
-
-		if (r)
-			DRM_DEBUG_DRIVER("string to int convert error code: %d\n", r);
-
-		param_index++;
-	}
+	kfree(buf);
 
-	return 0;
+	return ret ? ret : i;
 }
 
 /* function description
@@ -232,36 +204,18 @@ static ssize_t dp_link_settings_write(struct file *f, const char __user *buf,
 				 size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *connector = file_inode(f)->i_private;
-	struct dc_link *link = connector->dc_link;
 	struct amdgpu_device *adev = drm_to_adev(connector->base.dev);
-	struct dc *dc = (struct dc *)link->dc;
 	struct dc_link_settings prefer_link_settings = {0};
-	const uint32_t wr_buf_size = 40;
+	struct dc_link *link = connector->dc_link;
+	struct dc *dc = (struct dc *)link->dc;
+	bool valid_input = true;
 	/* 0: lane_count; 1: link_rate */
-	int max_param_num = 2;
-	uint8_t param_nums = 0;
 	long param[2];
-	char *wr_buf;
-	bool valid_input = true;
+	int r;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		kfree(wr_buf);
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, ARRAY_SIZE(param));
+	if (r != ARRAY_SIZE(param))
+		return r < 0 ? r : -EINVAL;
 
 	switch (param[0]) {
 	case LANE_COUNT_ONE:
@@ -292,7 +246,6 @@ static ssize_t dp_link_settings_write(struct file *f, const char __user *buf,
 	}
 
 	if (!valid_input) {
-		kfree(wr_buf);
 		DRM_DEBUG_DRIVER("Invalid Input value No HW will be programmed\n");
 		mutex_lock(&adev->dm.dc_lock);
 		dc_link_set_preferred_training_settings(dc, NULL, NULL, link, false);
@@ -312,7 +265,6 @@ static ssize_t dp_link_settings_write(struct file *f, const char __user *buf,
 	dc_link_set_preferred_training_settings(dc, &prefer_link_settings, NULL, link, false);
 	mutex_unlock(&adev->dm.dc_lock);
 
-	kfree(wr_buf);
 	return size;
 }
 
@@ -364,39 +316,21 @@ static ssize_t dp_mst_link_setting(struct file *f, const char __user *buf,
 				 size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
-	struct dc_link *link = aconnector->dc_link;
 	struct amdgpu_device *adev = drm_to_adev(aconnector->base.dev);
-	struct dc *dc = (struct dc *)link->dc;
 	struct dc_link_settings prefer_link_settings = {0};
-	const uint32_t wr_buf_size = 40;
+	struct dc_link *link = aconnector->dc_link;
+	struct dc *dc = (struct dc *)link->dc;
 	/* 0: lane_count; 1: link_rate */
-	int max_param_num = 2;
-	uint8_t param_nums = 0;
-	long param[2];
-	char *wr_buf;
 	bool valid_input = true;
+	long param[2];
+	int r;
 
 	if (!dp_mst_is_end_device(aconnector))
 		return -EINVAL;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		kfree(wr_buf);
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, ARRAY_SIZE(param));
+	if (r != ARRAY_SIZE(param))
+		return r < 0 ? r : -EINVAL;
 
 	switch (param[0]) {
 	case LANE_COUNT_ONE:
@@ -424,7 +358,6 @@ static ssize_t dp_mst_link_setting(struct file *f, const char __user *buf,
 	}
 
 	if (!valid_input) {
-		kfree(wr_buf);
 		DRM_DEBUG_DRIVER("Invalid Input value No HW will be programmed\n");
 		mutex_lock(&adev->dm.dc_lock);
 		dc_link_set_preferred_training_settings(dc, NULL, NULL, link, false);
@@ -457,7 +390,6 @@ static ssize_t dp_mst_link_setting(struct file *f, const char __user *buf,
 	mutex_unlock(&aconnector->base.dev->mode_config.mutex);
 	drm_kms_helper_hotplug_event(aconnector->base.dev);
 
-	kfree(wr_buf);
 	return size;
 }
 
@@ -567,41 +499,20 @@ static ssize_t dp_phy_settings_write(struct file *f, const char __user *buf,
 				 size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *connector = file_inode(f)->i_private;
-	struct dc_link *link = connector->dc_link;
-	struct dc *dc = (struct dc *)link->dc;
-	uint32_t wr_buf_size = 40;
-	long param[3];
-	bool use_prefer_link_setting;
 	struct link_training_settings link_lane_settings = {0};
-	int max_param_num = 3;
-	uint8_t param_nums = 0;
-	char *wr_buf;
-	int r = 0;
-
-
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		kfree(wr_buf);
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		return -EINVAL;
-	}
+	struct dc_link *link = connector->dc_link;
+	struct dc *dc = (struct dc *)link->dc;
+	bool use_prefer_link_setting;
+	long param[3];
+	int r;
+
+	r = parse_params(buf, size, param, ARRAY_SIZE(param));
+	if (r != ARRAY_SIZE(param))
+		return r < 0 ? r : -EINVAL;
 
 	if ((param[0] > VOLTAGE_SWING_MAX_LEVEL) ||
 			(param[1] > PRE_EMPHASIS_MAX_LEVEL) ||
 			(param[2] > POST_CURSOR2_MAX_LEVEL)) {
-		kfree(wr_buf);
 		DRM_DEBUG_DRIVER("Invalid Input No HW will be programmed\n");
 		return size;
 	}
@@ -642,7 +553,6 @@ static ssize_t dp_phy_settings_write(struct file *f, const char __user *buf,
 	/* program ASIC registers and DPCD registers */
 	dc_link_set_drive_settings(dc, &link_lane_settings, link);
 
-	kfree(wr_buf);
 	return size;
 }
 
@@ -708,47 +618,27 @@ static ssize_t dp_phy_test_pattern_debugfs_write(struct file *f, const char __us
 				 size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *connector = file_inode(f)->i_private;
-	struct dc_link *link = connector->dc_link;
-	uint32_t wr_buf_size = 100;
-	long param[11] = {0x0};
-	int max_param_num = 11;
+	struct dc_link_settings prefer_link_settings = {
+		LANE_COUNT_UNKNOWN, LINK_RATE_UNKNOWN, LINK_SPREAD_DISABLED
+	};
+	struct dc_link_settings cur_link_settings = {
+		LANE_COUNT_UNKNOWN, LINK_RATE_UNKNOWN, LINK_SPREAD_DISABLED
+	};
 	enum dp_test_pattern test_pattern = DP_TEST_PATTERN_UNSUPPORTED;
-	bool disable_hpd = false;
+	struct dc_link *link = connector->dc_link;
 	bool supports_hpd = link->irq_source_hpd != DC_IRQ_SOURCE_INVALID;
-	bool valid_test_pattern = false;
-	uint8_t param_nums = 0;
 	/* init with default 80bit custom pattern */
-	uint8_t custom_pattern[10] = {
-			0x1f, 0x7c, 0xf0, 0xc1, 0x07,
-			0x1f, 0x7c, 0xf0, 0xc1, 0x07
-			};
-	struct dc_link_settings prefer_link_settings = {LANE_COUNT_UNKNOWN,
-			LINK_RATE_UNKNOWN, LINK_SPREAD_DISABLED};
-	struct dc_link_settings cur_link_settings = {LANE_COUNT_UNKNOWN,
-			LINK_RATE_UNKNOWN, LINK_SPREAD_DISABLED};
+	uint8_t custom_pattern[10] = { 0x1f, 0x7c, 0xf0, 0xc1, 0x07,
+				       0x1f, 0x7c, 0xf0, 0xc1, 0x07 };
 	struct link_training_settings link_training_settings = {0};
-	char *wr_buf;
-	int i;
-
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		kfree(wr_buf);
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		return -EINVAL;
-	}
-
+	bool valid_test_pattern = false;
+	bool disable_hpd = false;
+	long param[11] = {};
+	int i, r;
+
+	r = parse_params(buf, size, param, ARRAY_SIZE(param));
+	if (r < 0)
+		return r;
 
 	test_pattern = param[0];
 
@@ -779,7 +669,6 @@ static ssize_t dp_phy_test_pattern_debugfs_write(struct file *f, const char __us
 	}
 
 	if (!valid_test_pattern) {
-		kfree(wr_buf);
 		DRM_DEBUG_DRIVER("Invalid Test Pattern Parameters\n");
 		return size;
 	}
@@ -846,8 +735,6 @@ static ssize_t dp_phy_test_pattern_debugfs_write(struct file *f, const char __us
 	if (valid_test_pattern && supports_hpd && disable_hpd)
 		dc_link_disable_hpd(link);
 
-	kfree(wr_buf);
-
 	return size;
 }
 
@@ -1158,29 +1045,15 @@ static ssize_t dp_dsc_passthrough_set(struct file *f, const char __user *buf,
 				 size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
-	uint32_t wr_buf_size = 42;
-	int max_param_num = 1;
 	long param;
-	uint8_t param_nums = 0;
-	char *wr_buf;
+	int r;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   &param, max_param_num,
-					   &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, &param, 1);
+	if (r < 0)
+		return r;
 
 	aconnector->dsc_settings.dsc_force_disable_passthrough = param;
 
-	kfree(wr_buf);
 	return 0;
 }
 
@@ -1413,40 +1286,20 @@ static ssize_t trigger_hotplug(struct file *f, const char __user *buf,
 							size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
-	struct drm_connector *connector = &aconnector->base;
-	struct dc_link *link = NULL;
-	struct drm_device *dev = connector->dev;
-	struct amdgpu_device *adev = drm_to_adev(dev);
 	enum dc_connection_type new_connection_type = dc_connection_none;
-	uint32_t wr_buf_size = 42;
-	int max_param_num = 1;
+	struct drm_connector *connector = &aconnector->base;
+	struct drm_device *dev = connector->dev;
+	struct amdgpu_device *adev = drm_to_adev(dev);
+	struct dc_link *link = NULL;
 	long param[1] = {0};
-	uint8_t param_nums = 0;
-	bool ret = false;
-	char *wr_buf;
+	int r;
 
 	if (!aconnector->dc_link)
 		return -EINVAL;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	kfree(wr_buf);
-
-	if (param_nums <= 0) {
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, 1);
+	if (r < 0)
+		return r;
 
 	mutex_lock(&aconnector->hpd_lock);
 
@@ -1457,6 +1310,7 @@ static ssize_t trigger_hotplug(struct file *f, const char __user *buf,
 	}
 
 	if (param[0] == 1) {
+		bool ret;
 
 		if (!dc_link_detect_connection_type(aconnector->dc_link, &new_connection_type) &&
 			new_connection_type != dc_connection_none)
@@ -1595,34 +1449,15 @@ static ssize_t dp_dsc_clock_en_write(struct file *f, const char __user *buf,
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
 	struct drm_connector *connector = &aconnector->base;
 	struct drm_device *dev = connector->dev;
+	struct dm_crtc_state *dm_crtc_state;
 	struct drm_crtc *crtc = NULL;
-	struct dm_crtc_state *dm_crtc_state = NULL;
 	struct pipe_ctx *pipe_ctx;
-	int i;
-	uint32_t wr_buf_size = 42;
-	int max_param_num = 1;
 	long param[1] = {0};
-	uint8_t param_nums = 0;
-	char *wr_buf;
+	int i, r;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		kfree(wr_buf);
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, 1);
+	if (r < 0)
+		return r;
 
 	for (i = 0; i < MAX_PIPES; i++) {
 		pipe_ctx = &aconnector->dc_link->dc->current_state->res_ctx.pipe_ctx[i];
@@ -1634,7 +1469,7 @@ static ssize_t dp_dsc_clock_en_write(struct file *f, const char __user *buf,
 	}
 
 	if (!pipe_ctx->stream)
-		goto done;
+		return size;
 
 	// Get CRTC state
 	mutex_lock(&dev->mode_config.mutex);
@@ -1670,8 +1505,6 @@ static ssize_t dp_dsc_clock_en_write(struct file *f, const char __user *buf,
 	drm_modeset_unlock(&dev->mode_config.connection_mutex);
 	mutex_unlock(&dev->mode_config.mutex);
 
-done:
-	kfree(wr_buf);
 	return size;
 }
 
@@ -1757,36 +1590,17 @@ static ssize_t dp_dsc_slice_width_write(struct file *f, const char __user *buf,
 				     size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
-	struct pipe_ctx *pipe_ctx;
 	struct drm_connector *connector = &aconnector->base;
 	struct drm_device *dev = connector->dev;
+	struct dm_crtc_state *dm_crtc_state;
 	struct drm_crtc *crtc = NULL;
-	struct dm_crtc_state *dm_crtc_state = NULL;
-	int i;
-	uint32_t wr_buf_size = 42;
-	int max_param_num = 1;
+	struct pipe_ctx *pipe_ctx;
 	long param[1] = {0};
-	uint8_t param_nums = 0;
-	char *wr_buf;
+	int i, r;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		kfree(wr_buf);
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, 1);
+	if (r < 0)
+		return r;
 
 	for (i = 0; i < MAX_PIPES; i++) {
 		pipe_ctx = &aconnector->dc_link->dc->current_state->res_ctx.pipe_ctx[i];
@@ -1798,7 +1612,7 @@ static ssize_t dp_dsc_slice_width_write(struct file *f, const char __user *buf,
 	}
 
 	if (!pipe_ctx->stream)
-		goto done;
+		return size;
 
 	// Safely get CRTC state
 	mutex_lock(&dev->mode_config.mutex);
@@ -1834,8 +1648,6 @@ static ssize_t dp_dsc_slice_width_write(struct file *f, const char __user *buf,
 	drm_modeset_unlock(&dev->mode_config.connection_mutex);
 	mutex_unlock(&dev->mode_config.mutex);
 
-done:
-	kfree(wr_buf);
 	return size;
 }
 
@@ -1923,34 +1735,15 @@ static ssize_t dp_dsc_slice_height_write(struct file *f, const char __user *buf,
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
 	struct drm_connector *connector = &aconnector->base;
 	struct drm_device *dev = connector->dev;
+	struct dm_crtc_state *dm_crtc_state;
 	struct drm_crtc *crtc = NULL;
-	struct dm_crtc_state *dm_crtc_state = NULL;
 	struct pipe_ctx *pipe_ctx;
-	int i;
-	uint32_t wr_buf_size = 42;
-	int max_param_num = 1;
-	uint8_t param_nums = 0;
 	long param[1] = {0};
-	char *wr_buf;
+	int i, r;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		kfree(wr_buf);
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, 1);
+	if (r < 0)
+		return r;
 
 	for (i = 0; i < MAX_PIPES; i++) {
 		pipe_ctx = &aconnector->dc_link->dc->current_state->res_ctx.pipe_ctx[i];
@@ -1962,7 +1755,7 @@ static ssize_t dp_dsc_slice_height_write(struct file *f, const char __user *buf,
 	}
 
 	if (!pipe_ctx->stream)
-		goto done;
+		return size;
 
 	// Get CRTC state
 	mutex_lock(&dev->mode_config.mutex);
@@ -1998,8 +1791,6 @@ static ssize_t dp_dsc_slice_height_write(struct file *f, const char __user *buf,
 	drm_modeset_unlock(&dev->mode_config.connection_mutex);
 	mutex_unlock(&dev->mode_config.mutex);
 
-done:
-	kfree(wr_buf);
 	return size;
 }
 
@@ -2080,34 +1871,15 @@ static ssize_t dp_dsc_bits_per_pixel_write(struct file *f, const char __user *bu
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
 	struct drm_connector *connector = &aconnector->base;
 	struct drm_device *dev = connector->dev;
+	struct dm_crtc_state *dm_crtc_state;
 	struct drm_crtc *crtc = NULL;
-	struct dm_crtc_state *dm_crtc_state = NULL;
 	struct pipe_ctx *pipe_ctx;
-	int i;
-	uint32_t wr_buf_size = 42;
-	int max_param_num = 1;
-	uint8_t param_nums = 0;
 	long param[1] = {0};
-	char *wr_buf;
+	int i, r;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		kfree(wr_buf);
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, 1);
+	if (r < 0)
+		return r;
 
 	for (i = 0; i < MAX_PIPES; i++) {
 		pipe_ctx = &aconnector->dc_link->dc->current_state->res_ctx.pipe_ctx[i];
@@ -2119,7 +1891,7 @@ static ssize_t dp_dsc_bits_per_pixel_write(struct file *f, const char __user *bu
 	}
 
 	if (!pipe_ctx->stream)
-		goto done;
+		return size;
 
 	// Get CRTC state
 	mutex_lock(&dev->mode_config.mutex);
@@ -2150,8 +1922,6 @@ static ssize_t dp_dsc_bits_per_pixel_write(struct file *f, const char __user *bu
 	drm_modeset_unlock(&dev->mode_config.connection_mutex);
 	mutex_unlock(&dev->mode_config.mutex);
 
-done:
-	kfree(wr_buf);
 	return size;
 }
 
@@ -2431,36 +2201,17 @@ static ssize_t dp_max_bpc_write(struct file *f, const char __user *buf,
 {
 	struct amdgpu_dm_connector *aconnector = file_inode(f)->i_private;
 	struct drm_connector *connector = &aconnector->base;
-	struct dm_connector_state *state;
 	struct drm_device *dev = connector->dev;
-	uint32_t wr_buf_size = 42;
-	int max_param_num = 1;
+	struct dm_connector_state *state;
 	long param[1] = {0};
-	uint8_t param_nums = 0;
-	char *wr_buf;
+	int r;
 
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		DRM_DEBUG_DRIVER("user data not be read\n");
-		kfree(wr_buf);
-		return -EINVAL;
-	}
+	r = parse_params(buf, size, param, 1);
+	if (r < 0)
+		return r;
 
 	if (param[0] < 6 || param[0] > 16) {
 		DRM_DEBUG_DRIVER("bad max_bpc value\n");
-		kfree(wr_buf);
 		return -EINVAL;
 	}
 
@@ -2476,7 +2227,6 @@ static ssize_t dp_max_bpc_write(struct file *f, const char __user *buf,
 	drm_modeset_unlock(&dev->mode_config.connection_mutex);
 	mutex_unlock(&dev->mode_config.mutex);
 
-	kfree(wr_buf);
 	return size;
 }
 
@@ -3618,40 +3368,23 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 				 size_t size, loff_t *pos)
 {
 	struct amdgpu_dm_connector *connector = file_inode(f)->i_private;
-	struct dc_link *link = connector->dc_link;
 	struct amdgpu_device *adev = drm_to_adev(connector->base.dev);
-	struct dc *dc = (struct dc *)link->dc;
 	struct dc_link_settings prefer_link_settings;
-	const uint32_t wr_buf_size = 40;
-	/* 0: lane_count; 1: link_rate */
-	int max_param_num = 2;
-	uint8_t param_nums = 0;
-	long param[2] = {0};
-	long rate_idx;
-	bool valid_input = true;
-	uint8_t supported_link_rates[16] = {0};
-	uint32_t entry = 0;
+	struct dc_link *link = connector->dc_link;
+	struct dc *dc = (struct dc *)link->dc;
+	uint8_t supported_link_rates[16] = {};
 	uint32_t link_rate_in_khz = 0;
+	/* 0: lane_count; 1: link_rate */
+	bool valid_input = true;
 	uint8_t dpcd_rev = 0;
-	char *wr_buf;
-
-	if (size == 0)
-		return -EINVAL;
-
-	wr_buf = memdup_user_nul(buf, wr_buf_size);
-	if (IS_ERR(wr_buf))
-		return PTR_ERR(wr_buf);
-
-	if (parse_write_buffer_into_params(wr_buf, wr_buf_size,
-					   param, max_param_num, &param_nums)) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
-
-	if (param_nums <= 0) {
-		kfree(wr_buf);
-		return -EINVAL;
-	}
+	uint32_t entry = 0;
+	long param[2] = {0};
+	long rate_idx;
+	int r;
+
+	r = parse_params(buf, size, param, 2);
+	if (r < 0)
+		return r;
 
 	switch (param[0]) {
 	case LANE_COUNT_ONE:
@@ -3664,9 +3397,11 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 	}
 
 	rate_idx = param[1];
-	if (!valid_input || param_nums < 2 || rate_idx < 0 ||
-	    rate_idx >= link->dpcd_caps.edp_supported_link_rates_count) {
-		kfree(wr_buf);
+	if (r < 2 || rate_idx < 0 ||
+	    rate_idx >= link->dpcd_caps.edp_supported_link_rates_count)
+		valid_input = false;
+
+	if (!valid_input) {
 		DRM_DEBUG_DRIVER("Invalid Input value. No HW will be programmed\n");
 		prefer_link_settings.use_link_rate_set = false;
 		mutex_lock(&adev->dm.dc_lock);
@@ -3703,7 +3438,6 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 						NULL, link, false);
 	mutex_unlock(&adev->dm.dc_lock);
 
-	kfree(wr_buf);
 	return size;
 }
 
-- 
2.56.1

