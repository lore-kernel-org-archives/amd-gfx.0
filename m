Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F7606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdibX7wk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACE2610F0A6;
	Mon, 28 Dec 2026 17:16:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A6F810F03A;
 Mon, 28 Dec 2026 17:16:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB016613FF;
 Mon, 28 Dec 2026 17:16:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB981F008B3;
 Mon, 28 Dec 2026 17:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478189;
 bh=CIru++/vQwN9FRyzZg5WngDuQweT5fUJThi+CRBuJcs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=LdibX7wkgEJhzBRGBqkSQ/NZzE6dX74mtcLpOlyWqQU0q3s3sBvqe6tYNUNh/Fs+9
 zjV/dABrDpdGGdFtdthhhngprJVv5eRd5fQorquC5uOJstkxlFEsFj0TJfnI1cHWWo
 X9Nz/KWsHsSNNod3VEMO8SUYCvwRr7foyVmSRMTgaZoDSVGbqKRGp5v4y2mZuoqG+d
 zf8X30iz09OGYjdZae5UpHOsZWMe7ZzF8Lo5ZMJVoZq9xzh/9HT5Mny8mGoXXZtiVD
 HGWltr3/vpWHcdEGzeebmjevizK1hk0zRbrwbdzKJIOU4IrUiAi4mO28CvqLt06Wkt
 9wWn4VZImBzag==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Mon, 28 Dec 2026 11:16:06 -0600
Subject: [PATCH v13 11/13] drm/gud: add connector luminance support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-superm1-backlight-property-v13-11-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
In-Reply-To: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
To: Maxime Ripard <mripard@kernel.org>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Harry Wentland <harry.wentland@amd.com>, 
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>
Cc: Mario Limonciello <superm1@kernel.org>, 
 Xaver Hugl <xaver.hugl@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, 
 Mario Limonciello <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mario Limonciello <mario.limonciello@amd.com>

Expose GUD display brightness through the connector LUMINANCE property
when DRM_LUMINANCE is enabled.

The device receives brightness as part of its display state and the
protocol has no dedicated brightness request. The backlight class device
works around that with a full modeset, which userspace can't rely on for a
connector property since commits without DRM_MODE_ATOMIC_ALLOW_MODESET
would be rejected. Send the committed luminance with the state check
during a modeset, and for a luminance-only commit resend the current
configuration with the new value and apply it with a state commit.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
v13:
 * Serialize GUD_REQ_SET_STATE_CHECK and GUD_REQ_SET_STATE_COMMIT under
   gdrm->state_lock and re-send/commit the display state from
   gud_crtc_atomic_enable() and gud_connector_set_luminance() so
   nonblocking luminance or TEST_ONLY commits cannot clobber staged state
   (Sashiko)
v12:
 * Resend the display state with the new luminance from .set_luminance
   and apply it, instead of mirroring LUMINANCE into tv.brightness in
   atomic check which forced a modeset and rejected commits without
   DRM_MODE_ATOMIC_ALLOW_MODESET (Sashiko)
v11:
 * Apply LUMINANCE in the atomic commit instead of a worker, fixing an
   endless commit loop, a use-after-free on disconnect and brightness
   being clobbered on DPMS off (Sashiko)
 * Attach the property at connector init (Sashiko)
 * Keep selecting BACKLIGHT_CLASS_DEVICE (Sashiko)
---
 drivers/gpu/drm/gud/gud_connector.c |  56 ++++++++--
 drivers/gpu/drm/gud/gud_drv.c       |   2 +
 drivers/gpu/drm/gud/gud_internal.h  |   6 +-
 drivers/gpu/drm/gud/gud_pipe.c      | 201 ++++++++++++++++++++++--------------
 4 files changed, 181 insertions(+), 84 deletions(-)

diff --git a/drivers/gpu/drm/gud/gud_connector.c b/drivers/gpu/drm/gud/gud_connector.c
index ba607b66d2370..78f20dbd83af1 100644
--- a/drivers/gpu/drm/gud/gud_connector.c
+++ b/drivers/gpu/drm/gud/gud_connector.c
@@ -13,6 +13,7 @@
 #include <drm/drm_edid.h>
 #include <drm/drm_encoder.h>
 #include <drm/drm_file.h>
+#include <drm/drm_framebuffer.h>
 #include <drm/drm_modeset_helper_vtables.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -314,17 +315,47 @@ static int gud_connector_atomic_check(struct drm_connector *connector,
 	return 0;
 }
 
+/*
+ * The device receives brightness as part of its display state, there is no
+ * dedicated request. Resend the current configuration with the new luminance
+ * and apply it, so that a luminance change doesn't need a modeset.
+ */
+static void gud_connector_set_luminance(const struct drm_connector_state *conn_state)
+{
+	struct drm_connector *connector = conn_state->connector;
+	struct gud_device *gdrm = to_gud_device(connector->dev);
+	struct drm_crtc_state *crtc_state = conn_state->crtc->state;
+	struct drm_plane_state *plane_state = gdrm->plane.state;
+	int ret;
+
+	/*
+	 * gud_crtc_atomic_enable() already sent and committed the display
+	 * state with the committed luminance for modesets.
+	 */
+	if (drm_atomic_crtc_needs_modeset(crtc_state))
+		return;
+
+	if (drm_WARN_ON_ONCE(connector->dev, !plane_state->fb))
+		return;
+
+	ret = gud_state_commit(gdrm, &crtc_state->mode, plane_state->fb->format,
+			       plane_state->rotation, conn_state);
+	if (ret)
+		gud_conn_err(connector, "Failed to set luminance", ret);
+}
+
 static const struct drm_connector_helper_funcs gud_connector_helper_funcs = {
 	.detect_ctx = gud_connector_detect,
 	.get_modes = gud_connector_get_modes,
 	.atomic_check = gud_connector_atomic_check,
+	.set_luminance = gud_connector_set_luminance,
 };
 
 static int gud_connector_late_register(struct drm_connector *connector)
 {
 	struct gud_connector *gconn = to_gud_connector(connector);
 
-	if (gconn->initial_brightness < 0)
+	if (IS_ENABLED(CONFIG_DRM_LUMINANCE) || gconn->initial_brightness < 0)
 		return 0;
 
 	return gud_connector_backlight_register(gconn);
@@ -593,10 +624,12 @@ static int gud_connector_add_properties(struct gud_device *gdrm, struct gud_conn
 	return ret;
 }
 
-int gud_connector_fill_properties(struct drm_connector_state *connector_state,
+int gud_connector_fill_properties(const struct drm_connector_state *connector_state,
 				  struct gud_property_req *properties)
 {
-	struct gud_connector *gconn = to_gud_connector(connector_state->connector);
+	struct drm_connector *connector = connector_state->connector;
+	struct gud_connector *gconn = to_gud_connector(connector);
+	struct drm_tv_connector_state tv = connector_state->tv;
 	unsigned int i;
 
 	for (i = 0; i < gconn->num_properties; i++) {
@@ -604,12 +637,16 @@ int gud_connector_fill_properties(struct drm_connector_state *connector_state,
 		u64 val;
 
 		if (prop == GUD_PROPERTY_BACKLIGHT_BRIGHTNESS) {
-			val = connector_state->tv.brightness;
+			/* The backlight device reuses tv.brightness to avoid subclassing */
+			if (connector->luminance_property)
+				val = connector_state->luminance;
+			else
+				val = tv.brightness;
 		} else {
 			unsigned int *state_val;
 
-			state_val = gud_connector_tv_state_val(prop, &connector_state->tv);
-			if (drm_WARN_ON_ONCE(connector_state->connector->dev, IS_ERR(state_val)))
+			state_val = gud_connector_tv_state_val(prop, &tv);
+			if (drm_WARN_ON_ONCE(connector->dev, IS_ERR(state_val)))
 				return PTR_ERR(state_val);
 
 			val = *state_val;
@@ -699,6 +736,13 @@ static int gud_connector_create(struct gud_device *gdrm, unsigned int index,
 		return ret;
 	}
 
+	if (IS_ENABLED(CONFIG_DRM_LUMINANCE) && gconn->initial_brightness >= 0) {
+		ret = drm_connector_attach_luminance_property(connector, 0, 100,
+							      gconn->initial_brightness);
+		if (ret)
+			return ret;
+	}
+
 	gconn->encoder.possible_crtcs = drm_crtc_mask(&gdrm->crtc);
 	ret = drm_encoder_init(drm, &gconn->encoder, &gud_drm_simple_encoder_funcs_cleanup,
 			       DRM_MODE_ENCODER_NONE, NULL);
diff --git a/drivers/gpu/drm/gud/gud_drv.c b/drivers/gpu/drm/gud/gud_drv.c
index 14f5c33be3c41..1f0951e19fc1a 100644
--- a/drivers/gpu/drm/gud/gud_drv.c
+++ b/drivers/gpu/drm/gud/gud_drv.c
@@ -432,6 +432,7 @@ static void gud_free_buffers_and_mutex(void *data)
 	sg_free_table(&gdrm->bulk_sgt);
 	vfree(gdrm->bulk_buf);
 	gdrm->bulk_buf = NULL;
+	mutex_destroy(&gdrm->state_lock);
 	mutex_destroy(&gdrm->ctrl_lock);
 }
 
@@ -583,6 +584,7 @@ static int gud_probe(struct usb_interface *intf, const struct usb_device_id *id)
 		return -EINVAL;
 
 	mutex_init(&gdrm->ctrl_lock);
+	mutex_init(&gdrm->state_lock);
 	mutex_init(&gdrm->damage_lock);
 	INIT_WORK(&gdrm->work, gud_flush_work);
 	gud_clear_damage(gdrm);
diff --git a/drivers/gpu/drm/gud/gud_internal.h b/drivers/gpu/drm/gud/gud_internal.h
index 95744b0b6c727..ce661de6d7f38 100644
--- a/drivers/gpu/drm/gud/gud_internal.h
+++ b/drivers/gpu/drm/gud/gud_internal.h
@@ -37,6 +37,7 @@ struct gud_device {
 	unsigned int stats_num_errors;
 
 	struct mutex ctrl_lock; /* Serialize get/set and status transfers */
+	struct mutex state_lock; /* Serialize state check and commit transfers */
 
 	struct mutex damage_lock; /* Protects the following members: */
 	struct drm_framebuffer *fb;
@@ -70,7 +71,10 @@ int gud_plane_atomic_check(struct drm_plane *plane,
 			   struct drm_atomic_commit *state);
 void gud_plane_atomic_update(struct drm_plane *plane,
 			     struct drm_atomic_commit *atomic_state);
-int gud_connector_fill_properties(struct drm_connector_state *connector_state,
+int gud_state_commit(struct gud_device *gdrm, const struct drm_display_mode *mode,
+		     const struct drm_format_info *format, unsigned int rotation,
+		     const struct drm_connector_state *connector_state);
+int gud_connector_fill_properties(const struct drm_connector_state *connector_state,
 				  struct gud_property_req *properties);
 int gud_get_connectors(struct gud_device *gdrm);
 
diff --git a/drivers/gpu/drm/gud/gud_pipe.c b/drivers/gpu/drm/gud/gud_pipe.c
index 5aa5ac2f37274..d4f5b14a194c1 100644
--- a/drivers/gpu/drm/gud/gud_pipe.c
+++ b/drivers/gpu/drm/gud/gud_pipe.c
@@ -450,86 +450,25 @@ static void gud_fb_handle_damage(struct gud_device *gdrm, struct drm_framebuffer
 	gud_flush_damage(gdrm, fb, src, !drm_gem_is_imported(fb->obj[0]), damage);
 }
 
-int gud_plane_atomic_check(struct drm_plane *plane,
-			   struct drm_atomic_commit *state)
+/*
+ * Send the display configuration to the device with GUD_REQ_SET_STATE_CHECK,
+ * optionally applying it with GUD_REQ_SET_STATE_COMMIT under gdrm->state_lock
+ * so concurrent atomic checks cannot overwrite the staged state.
+ */
+static int gud_state_set(struct gud_device *gdrm, const struct drm_display_mode *mode,
+			 const struct drm_format_info *format, unsigned int rotation,
+			 const struct drm_connector_state *connector_state,
+			 bool commit)
 {
-	struct gud_device *gdrm = to_gud_device(plane->dev);
-	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
-	struct drm_plane_state *new_plane_state = drm_atomic_get_new_plane_state(state, plane);
-	struct drm_crtc *crtc = new_plane_state->crtc;
-	struct drm_crtc_state *crtc_state = NULL;
-	const struct drm_display_mode *mode;
-	struct drm_framebuffer *old_fb = old_plane_state->fb;
-	struct drm_connector_state *connector_state = NULL;
-	struct drm_framebuffer *fb = new_plane_state->fb;
-	const struct drm_format_info *format;
-	struct drm_connector *connector;
+	struct drm_device *drm = &gdrm->drm;
 	unsigned int i, num_properties;
 	struct gud_state_req *req;
 	int idx, ret;
 	size_t len;
 
-	if (crtc)
-		crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
-
-	ret = drm_atomic_helper_check_plane_state(new_plane_state, crtc_state,
-						  DRM_PLANE_NO_SCALING,
-						  DRM_PLANE_NO_SCALING,
-						  false, false);
-	if (ret)
-		return ret;
-
-	if (!new_plane_state->visible)
-		return 0;
-
-	if (gdrm->flags & GUD_DISPLAY_FLAG_FULL_UPDATE)
-		new_plane_state->ignore_damage_clips = true;
-
-	if (old_plane_state->rotation != new_plane_state->rotation)
-		crtc_state->mode_changed = true;
-
-	mode = &crtc_state->mode;
-	format = fb->format;
-
-	if (old_fb && old_fb->format != format)
-		crtc_state->mode_changed = true;
-
-	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
-		return 0;
-
-	/* Only one connector is supported */
-	if (hweight32(crtc_state->connector_mask) != 1)
-		return -EINVAL;
-
 	if (format->format == DRM_FORMAT_XRGB8888 && gdrm->xrgb8888_emulation_format)
 		format = gdrm->xrgb8888_emulation_format;
 
-	for_each_new_connector_in_state(state, connector, connector_state, i) {
-		if (connector_state->crtc)
-			break;
-		connector_state = NULL;
-	}
-
-	/*
-	 * DRM_IOCTL_MODE_OBJ_SETPROPERTY on the rotation property will not have
-	 * the connector included in the state.
-	 */
-	if (!connector_state) {
-		struct drm_connector_list_iter conn_iter;
-
-		drm_connector_list_iter_begin(plane->dev, &conn_iter);
-		drm_for_each_connector_iter(connector, &conn_iter) {
-			if (connector->state->crtc) {
-				connector_state = connector->state;
-				break;
-			}
-		}
-		drm_connector_list_iter_end(&conn_iter);
-	}
-
-	if (drm_WARN_ON_ONCE(plane->dev, !connector_state))
-		return -ENOENT;
-
 	len = struct_size(req, properties,
 			  size_add(GUD_PROPERTIES_MAX_NUM, GUD_CONNECTOR_PROPERTIES_MAX_NUM));
 	req = kzalloc(len, GFP_KERNEL);
@@ -539,7 +478,7 @@ int gud_plane_atomic_check(struct drm_plane *plane,
 	gud_from_display_mode(&req->mode, mode);
 
 	req->format = gud_from_fourcc(format->format);
-	if (drm_WARN_ON_ONCE(plane->dev, !req->format)) {
+	if (drm_WARN_ON_ONCE(drm, !req->format)) {
 		ret = -EINVAL;
 		goto out;
 	}
@@ -558,10 +497,10 @@ int gud_plane_atomic_check(struct drm_plane *plane,
 		switch (prop) {
 		case GUD_PROPERTY_ROTATION:
 			/* DRM UAPI matches the protocol so use value directly */
-			val = new_plane_state->rotation;
+			val = rotation;
 			break;
 		default:
-			drm_WARN_ON_ONCE(plane->dev, 1);
+			drm_WARN_ON_ONCE(drm, 1);
 			ret = -EINVAL;
 			goto out;
 		}
@@ -571,11 +510,15 @@ int gud_plane_atomic_check(struct drm_plane *plane,
 		num_properties++;
 	}
 
-	if (drm_dev_enter(fb->dev, &idx)) {
+	if (drm_dev_enter(drm, &idx)) {
 		len = struct_size(req, properties, num_properties);
+		mutex_lock(&gdrm->state_lock);
 		ret = gud_usb_set(gdrm, GUD_REQ_SET_STATE_CHECK, 0, req, len);
+		if (!ret && commit)
+			ret = gud_usb_set(gdrm, GUD_REQ_SET_STATE_COMMIT, 0, NULL, 0);
+		mutex_unlock(&gdrm->state_lock);
 		drm_dev_exit(idx);
-	}  else {
+	} else {
 		ret = -ENODEV;
 	}
 out:
@@ -584,18 +527,122 @@ int gud_plane_atomic_check(struct drm_plane *plane,
 	return ret;
 }
 
+int gud_state_commit(struct gud_device *gdrm, const struct drm_display_mode *mode,
+		     const struct drm_format_info *format, unsigned int rotation,
+		     const struct drm_connector_state *connector_state)
+{
+	return gud_state_set(gdrm, mode, format, rotation, connector_state, true);
+}
+
+static const struct drm_connector_state *
+gud_find_active_connector_state(struct drm_device *drm,
+				struct drm_atomic_commit *state)
+{
+	struct drm_connector_state *connector_state;
+	struct drm_connector *connector;
+	struct drm_connector_list_iter conn_iter;
+	unsigned int i;
+
+	for_each_new_connector_in_state(state, connector, connector_state, i) {
+		if (connector_state->crtc)
+			return connector_state;
+	}
+
+	/*
+	 * DRM_IOCTL_MODE_OBJ_SETPROPERTY on the rotation property will not have
+	 * the connector included in the state.
+	 */
+	connector_state = NULL;
+	drm_connector_list_iter_begin(drm, &conn_iter);
+	drm_for_each_connector_iter(connector, &conn_iter) {
+		if (connector->state->crtc) {
+			connector_state = connector->state;
+			break;
+		}
+	}
+	drm_connector_list_iter_end(&conn_iter);
+
+	return connector_state;
+}
+
+int gud_plane_atomic_check(struct drm_plane *plane,
+			   struct drm_atomic_commit *state)
+{
+	struct gud_device *gdrm = to_gud_device(plane->dev);
+	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	struct drm_plane_state *new_plane_state = drm_atomic_get_new_plane_state(state, plane);
+	struct drm_crtc *crtc = new_plane_state->crtc;
+	struct drm_crtc_state *crtc_state = NULL;
+	struct drm_framebuffer *old_fb = old_plane_state->fb;
+	const struct drm_connector_state *connector_state;
+	struct drm_framebuffer *fb = new_plane_state->fb;
+	const struct drm_format_info *format;
+	int ret;
+
+	if (crtc)
+		crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
+
+	ret = drm_atomic_helper_check_plane_state(new_plane_state, crtc_state,
+						  DRM_PLANE_NO_SCALING,
+						  DRM_PLANE_NO_SCALING,
+						  false, false);
+	if (ret)
+		return ret;
+
+	if (!new_plane_state->visible)
+		return 0;
+
+	if (gdrm->flags & GUD_DISPLAY_FLAG_FULL_UPDATE)
+		new_plane_state->ignore_damage_clips = true;
+
+	if (old_plane_state->rotation != new_plane_state->rotation)
+		crtc_state->mode_changed = true;
+
+	format = fb->format;
+
+	if (old_fb && old_fb->format != format)
+		crtc_state->mode_changed = true;
+
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
+
+	/* Only one connector is supported */
+	if (hweight32(crtc_state->connector_mask) != 1)
+		return -EINVAL;
+
+	connector_state = gud_find_active_connector_state(plane->dev, state);
+	if (drm_WARN_ON_ONCE(plane->dev, !connector_state))
+		return -ENOENT;
+
+	return gud_state_set(gdrm, &crtc_state->mode, format, new_plane_state->rotation,
+			     connector_state, false);
+}
+
 void gud_crtc_atomic_enable(struct drm_crtc *crtc,
 			    struct drm_atomic_commit *state)
 {
 	struct drm_device *drm = crtc->dev;
 	struct gud_device *gdrm = to_gud_device(drm);
+	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
+	struct drm_plane_state *plane_state = gdrm->plane.state;
+	const struct drm_connector_state *connector_state;
 	int idx;
 
 	if (!drm_dev_enter(drm, &idx))
 		return;
 
+	connector_state = gud_find_active_connector_state(drm, state);
+
 	gud_usb_set_u8(gdrm, GUD_REQ_SET_CONTROLLER_ENABLE, 1);
-	gud_usb_set(gdrm, GUD_REQ_SET_STATE_COMMIT, 0, NULL, 0);
+	if (plane_state->fb && connector_state) {
+		gud_state_commit(gdrm, &crtc_state->mode,
+				 plane_state->fb->format, plane_state->rotation,
+				 connector_state);
+	} else {
+		mutex_lock(&gdrm->state_lock);
+		gud_usb_set(gdrm, GUD_REQ_SET_STATE_COMMIT, 0, NULL, 0);
+		mutex_unlock(&gdrm->state_lock);
+	}
 	gud_usb_set_u8(gdrm, GUD_REQ_SET_DISPLAY_ENABLE, 1);
 
 	drm_dev_exit(idx);

-- 
2.53.0

