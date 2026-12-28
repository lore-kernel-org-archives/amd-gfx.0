Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9BE606A68B
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rad5zkAQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5CE610F023;
	Mon, 28 Dec 2026 17:16:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15A9D10F00B;
 Mon, 28 Dec 2026 17:16:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0DDB42006;
 Mon, 28 Dec 2026 17:16:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628E61F000DE;
 Mon, 28 Dec 2026 17:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478173;
 bh=XVC2tr5kdjekviCjrtk5Aj2gXKqT4R8s3LYcJ1nHM9c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=Rad5zkAQonVTUetFlaC5efIDIYqw8bT7jXWmuWnezQBJtbMjZpvnCipoN0J0ak1Pp
 eB+Kte4hVlJkRE/sV219AnouIk5J/+I+hEFoZ/qEzug2d3tm00YxEgAbgJdGGFFFvR
 QHBdRIsp8ouFiGO1b60T0ZzqldTFkxN8fMTi/geNKzGfbLGJbrbOpEXawjm/D1YSOP
 Ilw5xUd5IE/rIFksb80E5afr9oAMmU6wa0p8Et1lmKropyw62AoQEZ6Sx0RwemtRNe
 YS1+R+KPBvc2rgQ5nXLKq1EClyH7R3qQURPiQvpplGlUVnGbpsXAbHWGVww4C3JIV0
 MU8EPjAM0fyCg==
From: Mario Limonciello <superm1@kernel.org>
Date: Mon, 28 Dec 2026 11:15:57 -0600
Subject: [PATCH v13 02/13] drm: add backlight class compatibility for
 connector LUMINANCE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-superm1-backlight-property-v13-2-ad85c77ae277@kernel.org>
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
 nouveau@lists.freedesktop.org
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

When CONFIG_DRM_LUMINANCE is enabled, migrated drivers stop registering
their own driver-specific backlight class devices so luminance has a
single owner. Without a replacement in /sys/class/backlight, existing
userspace tools and desktop environments lose brightness control.

Add a generic /sys/class/backlight compatibility layer backed by the
connector LUMINANCE property behind CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT
(enabled by default whenever DRM_LUMINANCE is enabled and
BACKLIGHT_CLASS_DEVICE is reachable from DRM):

- Register a BACKLIGHT_RAW device parented to connector->kdev during
  drm_connector_register() for atomic connectors exposing LUMINANCE,
  unless suppressed by backends that already own a backlight class device
  (such as drm_panel).
- Map the connector's [min, max] LUMINANCE range to [0, max - min] in
  sysfs and commit writes asynchronously via a work item and
  drm_atomic_commit() so backlight locks never nest around KMS modeset
  locks.
- Sync atomic LUMINANCE updates from drm_atomic_helper_swap_state() back
  to the backlight device via a notification worker and
  backlight_force_update(), avoiding duplicate uevents and cancelling
  workers cleanly on connector unregister.
- Add KUnit coverage verifying registration, bidirectional sysfs/atomic
  sync, suppression and unregistration.

Signed-off-by: Mario Limonciello <superm1@kernel.org>

---
v13:
 * New patch adding generic /sys/class/backlight compatibility on top of
   connector LUMINANCE (Ville)
---
 drivers/gpu/drm/Kconfig                    |  23 ++-
 drivers/gpu/drm/Makefile                   |   1 +
 drivers/gpu/drm/drm_atomic_helper.c        |   4 +
 drivers/gpu/drm/drm_connector.c            |   6 +
 drivers/gpu/drm/drm_crtc_internal.h        |  31 ++++
 drivers/gpu/drm/drm_luminance_backlight.c  | 275 +++++++++++++++++++++++++++++
 drivers/gpu/drm/tests/drm_connector_test.c | 107 +++++++++++
 include/drm/drm_connector.h                |  49 +++++
 8 files changed, 493 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/Kconfig b/drivers/gpu/drm/Kconfig
index 1bbe2c2d7c76f..b13405d5f440e 100644
--- a/drivers/gpu/drm/Kconfig
+++ b/drivers/gpu/drm/Kconfig
@@ -41,12 +41,29 @@ config DRM_LUMINANCE
 	  Drivers provide connector helper callbacks to program their hardware;
 	  the DRM core does not depend on a particular backend.
 
-	  Drivers migrated to this interface will use it instead of registering
-	  a legacy backlight class device. Leave this disabled to preserve the
-	  de-facto userspace ABI in /sys/class/backlight.
+	  Drivers migrated to this interface use the LUMINANCE property instead
+	  of registering a driver-specific backlight class device. Enable
+	  DRM_LUMINANCE_BACKLIGHT_COMPAT to keep exposing /sys/class/backlight
+	  through a generic compatibility layer backed by LUMINANCE.
 
 	  If in doubt, say N.
 
+config DRM_LUMINANCE_BACKLIGHT_COMPAT
+	bool "Backlight class compatibility for DRM connector luminance"
+	depends on DRM_LUMINANCE
+	depends on BACKLIGHT_CLASS_DEVICE = y || (BACKLIGHT_CLASS_DEVICE = m && DRM = m)
+	default y
+	help
+	  Register a generic /sys/class/backlight device backed by the DRM
+	  connector LUMINANCE property for connectors that do not already have
+	  a standalone backlight class device.
+
+	  This preserves backwards compatibility with userspace tools and
+	  desktop environments that control brightness through
+	  /sys/class/backlight.
+
+	  If in doubt, say Y.
+
 config DRM_MIPI_DBI
 	tristate
 	depends on DRM
diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
index 2c6bc093a923a..848615c79d4cb 100644
--- a/drivers/gpu/drm/Makefile
+++ b/drivers/gpu/drm/Makefile
@@ -86,6 +86,7 @@ drm-$(CONFIG_DEBUG_FS) += \
 	drm_debugfs.o \
 	drm_debugfs_crc.o
 drm-$(CONFIG_DRM_LOAD_EDID_FIRMWARE) += drm_edid_load.o
+drm-$(CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT) += drm_luminance_backlight.o
 drm-$(CONFIG_DRM_PRIVACY_SCREEN) += \
 	drm_privacy_screen.o \
 	drm_privacy_screen_x86.o
diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index b27e0fe16b145..da68325e9c73d 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3421,6 +3421,10 @@ int drm_atomic_helper_swap_state(struct drm_atomic_commit *state,
 
 		state->connectors[i].state_to_destroy = old_conn_state;
 		connector->state = new_conn_state;
+		if (connector->luminance_property &&
+		    old_conn_state->luminance != new_conn_state->luminance)
+			drm_connector_luminance_backlight_notify(connector,
+								 new_conn_state->luminance);
 	}
 
 	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index bd59c41d8075b..d31698ea1285b 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -285,6 +285,7 @@ static int drm_connector_init_only(struct drm_device *dev,
 	mutex_init(&connector->edid_override_mutex);
 	mutex_init(&connector->hdmi.infoframes.lock);
 	mutex_init(&connector->hdmi_audio.lock);
+	drm_connector_luminance_backlight_init(connector);
 	connector->edid_blob_ptr = NULL;
 	connector->epoch_counter = 0;
 	connector->tile_blob_ptr = NULL;
@@ -724,6 +725,7 @@ int drm_connector_attach_luminance_property(struct drm_connector *connector,
 		return -ENOMEM;
 
 	connector->luminance_property = property;
+	drm_connector_luminance_backlight_set_range(connector, min, max, value);
 	drm_object_attach_property(&connector->base, property, value);
 	if (connector->state)
 		connector->state->luminance = value;
@@ -948,6 +950,8 @@ int drm_connector_register(struct drm_connector *connector)
 	if (ret)
 		goto err_late_register;
 
+	drm_connector_luminance_backlight_register(connector);
+
 	drm_mode_object_register(connector->dev, &connector->base);
 
 	connector->registration_state = DRM_CONNECTOR_REGISTERED;
@@ -1032,6 +1036,8 @@ void drm_connector_unregister(struct drm_connector *connector)
 					connector->privacy_screen,
 					&connector->privacy_screen_notifier);
 
+	drm_connector_luminance_backlight_unregister(connector);
+
 	drm_sysfs_connector_remove_early(connector);
 
 	if (connector->funcs->early_unregister)
diff --git a/drivers/gpu/drm/drm_crtc_internal.h b/drivers/gpu/drm/drm_crtc_internal.h
index f60216adcd31a..76a0440ed3dc8 100644
--- a/drivers/gpu/drm/drm_crtc_internal.h
+++ b/drivers/gpu/drm/drm_crtc_internal.h
@@ -204,6 +204,37 @@ int drm_connector_property_set_ioctl(struct drm_device *dev,
 int drm_mode_getconnector(struct drm_device *dev,
 			  void *data, struct drm_file *file_priv);
 
+/* drm_luminance_backlight.c */
+#if IS_ENABLED(CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT)
+void drm_connector_luminance_backlight_init(struct drm_connector *connector);
+void drm_connector_luminance_backlight_set_range(struct drm_connector *connector,
+						 unsigned int min,
+						 unsigned int max,
+						 unsigned int value);
+void drm_connector_luminance_backlight_register(struct drm_connector *connector);
+void drm_connector_luminance_backlight_unregister(struct drm_connector *connector);
+#else
+static inline void
+drm_connector_luminance_backlight_init(struct drm_connector *connector)
+{
+}
+static inline void
+drm_connector_luminance_backlight_set_range(struct drm_connector *connector,
+					    unsigned int min,
+					    unsigned int max,
+					    unsigned int value)
+{
+}
+static inline void
+drm_connector_luminance_backlight_register(struct drm_connector *connector)
+{
+}
+static inline void
+drm_connector_luminance_backlight_unregister(struct drm_connector *connector)
+{
+}
+#endif
+
 /* drm_framebuffer.c */
 struct drm_framebuffer *
 drm_internal_framebuffer_create(struct drm_device *dev,
diff --git a/drivers/gpu/drm/drm_luminance_backlight.c b/drivers/gpu/drm/drm_luminance_backlight.c
new file mode 100644
index 0000000000000..410aad6f61365
--- /dev/null
+++ b/drivers/gpu/drm/drm_luminance_backlight.c
@@ -0,0 +1,275 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Generic /sys/class/backlight compatibility layer backed by the DRM
+ * connector LUMINANCE property.
+ */
+
+#include <linux/backlight.h>
+#include <linux/cleanup.h>
+#include <linux/export.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
+#include <linux/slab.h>
+#include <linux/workqueue.h>
+
+#include <drm/drm_atomic.h>
+#include <drm/drm_connector.h>
+#include <drm/drm_drv.h>
+#include <drm/drm_modeset_lock.h>
+#include <drm/drm_print.h>
+
+#include "drm_crtc_internal.h"
+
+static int drm_connector_luminance_bl_get_brightness(struct backlight_device *bd)
+{
+	struct drm_connector *connector = bl_get_data(bd);
+	struct drm_connector_luminance_backlight *bl =
+		&connector->luminance_backlight;
+	unsigned int val = READ_ONCE(bl->current_val);
+
+	if (val < bl->min)
+		return 0;
+
+	return min_t(unsigned int, val - bl->min,
+		     min_t(unsigned int, bl->max - bl->min, INT_MAX));
+}
+
+/*
+ * Commit sysfs brightness writes from a worker to avoid taking KMS modeset
+ * locks inside the backlight device locks, which would invert lock ordering
+ * with drivers that call into the backlight subsystem under KMS locks.
+ */
+static void drm_connector_luminance_bl_work(struct work_struct *work)
+{
+	struct drm_connector_luminance_backlight *bl =
+		container_of(work, struct drm_connector_luminance_backlight, work);
+	struct drm_connector *connector =
+		container_of(bl, struct drm_connector, luminance_backlight);
+	struct drm_device *drm = connector->dev;
+	struct drm_connector_state *conn_state;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_atomic_commit *state;
+	bool have_target = false;
+	unsigned int target = 0;
+	int idx, ret;
+
+	if (!drm_dev_enter(drm, &idx))
+		return;
+
+	state = drm_atomic_commit_alloc(drm);
+	if (!state) {
+		ret = -ENOMEM;
+		goto out_exit;
+	}
+
+	drm_modeset_acquire_init(&ctx, 0);
+	state->acquire_ctx = &ctx;
+
+retry:
+	conn_state = drm_atomic_get_connector_state(state, connector);
+	if (IS_ERR(conn_state)) {
+		ret = PTR_ERR(conn_state);
+		goto out;
+	}
+
+	scoped_guard(spinlock, &bl->lock) {
+		target = bl->pending_val;
+		have_target = true;
+	}
+
+	if (conn_state->luminance == target) {
+		ret = 0;
+		goto out;
+	}
+
+	conn_state->luminance = target;
+	ret = drm_atomic_commit(state);
+out:
+	if (ret == -EDEADLK) {
+		drm_atomic_commit_clear(state);
+		drm_modeset_backoff(&ctx);
+		goto retry;
+	}
+
+	drm_atomic_commit_put(state);
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+out_exit:
+	drm_dev_exit(idx);
+
+	if (ret) {
+		drm_dbg_kms(drm, "[CONNECTOR:%d:%s] failed to commit luminance: %d\n",
+			    connector->base.id, connector->name, ret);
+		guard(spinlock)(&bl->lock);
+		if (have_target && bl->pending_val == target)
+			bl->pending_val = READ_ONCE(bl->current_val);
+		if (bl->dev)
+			schedule_work(&bl->notify_work);
+	}
+}
+
+static void drm_connector_luminance_bl_notify_work(struct work_struct *work)
+{
+	struct drm_connector_luminance_backlight *bl =
+		container_of(work, struct drm_connector_luminance_backlight, notify_work);
+	struct backlight_device *bd;
+	unsigned int brightness;
+
+	scoped_guard(spinlock, &bl->lock)
+		bd = bl->dev;
+	if (!bd)
+		return;
+
+	/*
+	 * bd stays registered until drm_connector_luminance_backlight_unregister()
+	 * completes cancel_work_sync(&bl->notify_work).
+	 */
+	scoped_guard(mutex, &bd->ops_lock) {
+		brightness = drm_connector_luminance_bl_get_brightness(bd);
+		if (bd->props.brightness == brightness)
+			return;
+	}
+
+	backlight_force_update(bd, BACKLIGHT_UPDATE_SYSFS);
+}
+
+static int drm_connector_luminance_bl_update_status(struct backlight_device *bd)
+{
+	struct drm_connector *connector = bl_get_data(bd);
+	struct drm_connector_luminance_backlight *bl =
+		&connector->luminance_backlight;
+	unsigned int target;
+
+	target = bl->min + min_t(unsigned int, bd->props.brightness,
+				 bl->max - bl->min);
+
+	guard(spinlock)(&bl->lock);
+	if (target == bl->pending_val && target == READ_ONCE(bl->current_val))
+		return 0;
+	bl->pending_val = target;
+	if (bl->dev)
+		schedule_work(&bl->work);
+
+	return 0;
+}
+
+static const struct backlight_ops drm_connector_luminance_bl_ops = {
+	.update_status = drm_connector_luminance_bl_update_status,
+	.get_brightness = drm_connector_luminance_bl_get_brightness,
+};
+
+void drm_connector_luminance_backlight_init(struct drm_connector *connector)
+{
+	struct drm_connector_luminance_backlight *bl =
+		&connector->luminance_backlight;
+
+	spin_lock_init(&bl->lock);
+	INIT_WORK(&bl->work, drm_connector_luminance_bl_work);
+	INIT_WORK(&bl->notify_work, drm_connector_luminance_bl_notify_work);
+}
+
+void drm_connector_luminance_backlight_set_range(struct drm_connector *connector,
+						 unsigned int min,
+						 unsigned int max,
+						 unsigned int value)
+{
+	struct drm_connector_luminance_backlight *bl =
+		&connector->luminance_backlight;
+
+	guard(spinlock)(&bl->lock);
+	bl->min = min;
+	bl->max = max;
+	bl->pending_val = value;
+	WRITE_ONCE(bl->current_val, value);
+}
+
+void drm_connector_luminance_backlight_register(struct drm_connector *connector)
+{
+	struct drm_connector_luminance_backlight *bl =
+		&connector->luminance_backlight;
+	struct backlight_properties props = {
+		.type = BACKLIGHT_RAW,
+	};
+	struct backlight_device *bd;
+	unsigned int max_brightness;
+	unsigned int current_val;
+
+	if (!connector->luminance_property || bl->suppress || !connector->kdev ||
+	    !drm_drv_uses_atomic_modeset(connector->dev))
+		return;
+
+	current_val = READ_ONCE(bl->current_val);
+	max_brightness = min_t(unsigned int, bl->max - bl->min, INT_MAX);
+	props.max_brightness = max_brightness;
+	props.brightness = current_val > bl->min ?
+		min(current_val - bl->min, max_brightness) : 0;
+
+	char *name __free(kfree) = kasprintf(GFP_KERNEL, "%s-backlight",
+					     dev_name(connector->kdev));
+	if (!name)
+		return;
+
+	bd = backlight_device_register(name, connector->kdev, connector,
+				       &drm_connector_luminance_bl_ops, &props);
+	if (IS_ERR(bd)) {
+		drm_err(connector->dev,
+			"[CONNECTOR:%d:%s] failed to register backlight device: %pe\n",
+			connector->base.id, connector->name, bd);
+		return;
+	}
+
+	guard(spinlock)(&bl->lock);
+	bl->dev = bd;
+	if (bl->pending_val != READ_ONCE(bl->current_val))
+		schedule_work(&bl->work);
+	else if (READ_ONCE(bl->current_val) != current_val)
+		schedule_work(&bl->notify_work);
+}
+
+void drm_connector_luminance_backlight_unregister(struct drm_connector *connector)
+{
+	struct drm_connector_luminance_backlight *bl =
+		&connector->luminance_backlight;
+	struct backlight_device *bd;
+
+	scoped_guard(spinlock, &bl->lock) {
+		bd = bl->dev;
+		bl->dev = NULL;
+	}
+
+	if (!bd)
+		return;
+
+	/*
+	 * Stop notify_work before unregistering bd so it cannot call
+	 * backlight_force_update() after unregister. No new notify_work can
+	 * be queued once bl->dev is NULL.
+	 */
+	cancel_work_sync(&bl->notify_work);
+	backlight_device_unregister(bd);
+	/* No new update_status() callbacks can run after unregister. */
+	cancel_work_sync(&bl->work);
+}
+
+/**
+ * drm_connector_luminance_backlight_notify - sync atomic luminance to sysfs
+ * @connector: connector whose LUMINANCE state changed
+ * @luminance: newly committed LUMINANCE value
+ *
+ * Updates the cached luminance reported by the generic /sys/class/backlight
+ * compatibility device and schedules a sysfs notification when the value
+ * differs from the current backlight device brightness.
+ */
+void drm_connector_luminance_backlight_notify(struct drm_connector *connector,
+					      unsigned int luminance)
+{
+	struct drm_connector_luminance_backlight *bl =
+		&connector->luminance_backlight;
+
+	WRITE_ONCE(bl->current_val, luminance);
+
+	guard(spinlock)(&bl->lock);
+	if (bl->dev)
+		schedule_work(&bl->notify_work);
+}
+EXPORT_SYMBOL(drm_connector_luminance_backlight_notify);
diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm/tests/drm_connector_test.c
index 21a37ad1dbd3d..f1f13f476a787 100644
--- a/drivers/gpu/drm/tests/drm_connector_test.c
+++ b/drivers/gpu/drm/tests/drm_connector_test.c
@@ -3,8 +3,11 @@
  * Kunit test for drm_modes functions
  */
 
+#include <linux/backlight.h>
 #include <linux/i2c.h>
+#include <linux/workqueue.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_state_helper.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_drv.h>
@@ -12,6 +15,7 @@
 #include <drm/drm_file.h>
 #include <drm/drm_kunit_helpers.h>
 #include <drm/drm_modes.h>
+#include <drm/drm_modeset_helper_vtables.h>
 
 #include <drm/display/drm_hdmi_helper.h>
 
@@ -82,6 +86,11 @@ static const struct drm_connector_hdmi_funcs dummy_hdmi_funcs_scrambler = {
 	},
 };
 
+#if IS_ENABLED(CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT)
+static const struct drm_connector_helper_funcs dummy_helper_funcs = {
+};
+#endif
+
 static const struct drm_connector_funcs dummy_funcs = {
 	.atomic_create_state	= drm_atomic_helper_connector_create_state,
 	.atomic_destroy_state	= drm_atomic_helper_connector_destroy_state,
@@ -200,6 +209,102 @@ static void drm_test_connector_attach_luminance_property(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, connector->state->luminance, 50u);
 }
 
+static void drm_test_connector_luminance_backlight_sync(struct kunit *test)
+{
+#if IS_ENABLED(CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT)
+	struct drm_connector_init_priv *priv = test->priv;
+	struct drm_connector *connector = &priv->connector;
+	struct drm_connector_state *conn_state;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_atomic_commit *state;
+	struct backlight_device *bd;
+	int ret;
+
+	ret = drmm_connector_init(&priv->drm, connector, &dummy_funcs,
+				  DRM_MODE_CONNECTOR_eDP, NULL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	drm_connector_helper_add(connector, &dummy_helper_funcs);
+
+	ret = drm_connector_attach_luminance_property(connector, 10, 100, 50);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = drm_mode_config_create_initial_state(&priv->drm);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = drm_dev_register(&priv->drm, 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	bd = connector->luminance_backlight.dev;
+	KUNIT_ASSERT_NOT_NULL(test, bd);
+	KUNIT_EXPECT_EQ(test, bd->props.type, BACKLIGHT_RAW);
+	KUNIT_EXPECT_EQ(test, bd->props.max_brightness, 90);
+	KUNIT_EXPECT_EQ(test, bd->props.brightness, 40);
+	KUNIT_EXPECT_EQ(test, bd->ops->get_brightness(bd), 40);
+
+	/* Writing sysfs brightness commits the mapped LUMINANCE value */
+	ret = backlight_device_set_brightness(bd, 70);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	flush_work(&connector->luminance_backlight.work);
+	KUNIT_EXPECT_EQ(test, connector->state->luminance, 80u);
+	KUNIT_EXPECT_EQ(test, bd->ops->get_brightness(bd), 70);
+
+	/* Committing LUMINANCE via atomic KMS updates the backlight device */
+	state = drm_atomic_commit_alloc(&priv->drm);
+	KUNIT_ASSERT_NOT_NULL(test, state);
+	drm_modeset_acquire_init(&ctx, 0);
+	state->acquire_ctx = &ctx;
+
+	conn_state = drm_atomic_get_connector_state(state, connector);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, conn_state);
+	conn_state->luminance = 35;
+
+	ret = drm_atomic_commit(state);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	drm_atomic_commit_put(state);
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+
+	flush_work(&connector->luminance_backlight.notify_work);
+	KUNIT_EXPECT_EQ(test, bd->props.brightness, 25);
+	KUNIT_EXPECT_EQ(test, bd->ops->get_brightness(bd), 25);
+
+	drm_dev_unregister(&priv->drm);
+	KUNIT_EXPECT_NULL(test, connector->luminance_backlight.dev);
+#else
+	kunit_skip(test, "CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT is disabled");
+#endif
+}
+
+static void drm_test_connector_luminance_backlight_suppressed(struct kunit *test)
+{
+#if IS_ENABLED(CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT)
+	struct drm_connector_init_priv *priv = test->priv;
+	struct drm_connector *connector = &priv->connector;
+	int ret;
+
+	ret = drmm_connector_init(&priv->drm, connector, &dummy_funcs,
+				  DRM_MODE_CONNECTOR_eDP, NULL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	drm_connector_helper_add(connector, &dummy_helper_funcs);
+
+	ret = drm_connector_attach_luminance_property(connector, 0, 100, 50);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	connector->luminance_backlight.suppress = true;
+
+	ret = drm_mode_config_create_initial_state(&priv->drm);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = drm_dev_register(&priv->drm, 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_NULL(test, connector->luminance_backlight.dev);
+
+	drm_dev_unregister(&priv->drm);
+#else
+	kunit_skip(test, "CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT is disabled");
+#endif
+}
+
 /*
  * Test that the registration of a connector succeeds for all possible
  * connector types.
@@ -254,6 +359,8 @@ static struct kunit_case drmm_connector_init_tests[] = {
 	KUNIT_CASE(drm_test_drmm_connector_init),
 	KUNIT_CASE(drm_test_drmm_connector_init_null_ddc),
 	KUNIT_CASE(drm_test_connector_attach_luminance_property),
+	KUNIT_CASE(drm_test_connector_luminance_backlight_sync),
+	KUNIT_CASE(drm_test_connector_luminance_backlight_suppressed),
 	KUNIT_CASE_PARAM(drm_test_drmm_connector_init_type_valid,
 			 drm_connector_init_type_valid_gen_params),
 	{ }
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index 1ce3ec4638a85..1ed613b7c017c 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -35,6 +35,7 @@
 
 #include <uapi/drm/drm_mode.h>
 
+struct backlight_device;
 struct drm_connector_helper_funcs;
 struct drm_modeset_acquire_ctx;
 struct drm_device;
@@ -2314,6 +2315,38 @@ struct drm_writeback_connector {
 	char timeline_name[32];
 };
 
+/**
+ * struct drm_connector_luminance_backlight - backlight class compatibility state
+ *
+ * State for the generic /sys/class/backlight device automatically registered
+ * for connectors exposing the ``LUMINANCE`` property when
+ * ``CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT`` is enabled.
+ */
+struct drm_connector_luminance_backlight {
+	/** @dev: Backlight class device registered for this connector */
+	struct backlight_device *dev;
+	/** @lock: Protects @dev and @pending_val */
+	spinlock_t lock;
+	/** @work: Worker committing sysfs brightness writes through atomic KMS */
+	struct work_struct work;
+	/** @notify_work: Worker syncing atomic luminance changes back to sysfs */
+	struct work_struct notify_work;
+	/** @min: Minimum LUMINANCE property value */
+	unsigned int min;
+	/** @max: Maximum LUMINANCE property value */
+	unsigned int max;
+	/** @current_val: Last committed LUMINANCE value */
+	unsigned int current_val;
+	/** @pending_val: Latest LUMINANCE value requested through sysfs */
+	unsigned int pending_val;
+	/**
+	 * @suppress: Suppress registration of the generic compatibility
+	 * backlight device when the luminance backend already exposes its own
+	 * backlight class device (such as &struct drm_panel).
+	 */
+	bool suppress;
+};
+
 /**
  * struct drm_connector - central DRM connector control structure
  *
@@ -2765,6 +2798,12 @@ struct drm_connector {
 	 * drm_connector_attach_luminance_property().
 	 */
 	struct drm_property *luminance_property;
+
+	/**
+	 * @luminance_backlight: Generic /sys/class/backlight compatibility
+	 * state backed by @luminance_property.
+	 */
+	struct drm_connector_luminance_backlight luminance_backlight;
 };
 
 #define obj_to_connector(x) container_of(x, struct drm_connector, base)
@@ -3026,6 +3065,16 @@ int drm_connector_attach_luminance_property(struct drm_connector *connector,
 					    unsigned int min,
 					    unsigned int max,
 					    unsigned int value);
+#if IS_ENABLED(CONFIG_DRM_LUMINANCE_BACKLIGHT_COMPAT)
+void drm_connector_luminance_backlight_notify(struct drm_connector *connector,
+					      unsigned int luminance);
+#else
+static inline void
+drm_connector_luminance_backlight_notify(struct drm_connector *connector,
+					 unsigned int luminance)
+{
+}
+#endif
 
 /**
  * drm_for_each_connector_iter - connector_list iterator macro

-- 
2.53.0

