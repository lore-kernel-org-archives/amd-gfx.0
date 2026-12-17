Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C210606A331
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 05:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSymBIaq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 489761120CB;
	Thu, 17 Dec 2026 05:53:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 080EA10E73D;
 Thu, 17 Dec 2026 05:53:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7CEC041B29;
 Thu, 17 Dec 2026 05:53:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B07E1F01577;
 Thu, 17 Dec 2026 05:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486791;
 bh=1D00G4Tx8agilsLMuva1zoBthKnu3OsAVptzMOaD/pg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=NSymBIaqtXsLx+MeZ2Ukwpt98EcOCz+uB5cG0guUB1ncGbIYiKogotQiPdjgOI1/k
 be0hhG3VV7BwGfVB3YIdMG6URDfRQbYQYHyc4rGVcFfztpZ7UgbrQgSU+2TzNqePtk
 y4mESlHpatLhBnu0KHjvKe7lMbA+o36HSqF9TsjKDAQM+VYCzs5OXj5fs0s1Gh+TD7
 aAe2+gaB3s5lVOxsEp3gEhLZLestWUXo/K+XthbVz5eepH9ZNy32aVpDkl8tHGR+wM
 S3RmxjafIlC1boWXEizf+4jGixE9RU5vlfoSxogX7h+OJwANzMFxEUCFDVIl9R/MBH
 K27wkuFbgE0Mw==
From: Mario Limonciello <superm1@kernel.org>
Date: Wed, 16 Dec 2026 23:52:44 -0600
Subject: [PATCH v3 01/14] drm/sysfs: add a dev_type attribute
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-amd-staging-drm-next-v3-1-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
In-Reply-To: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Zack Rusin <zack.rusin@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>, 
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Mario Limonciello <superm1@kernel.org>, Lijo Lazar <lijo.lazar@amd.com>, 
 Ian Forbes <ian.forbes@broadcom.com>, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, virtualization@lists.linux.dev, 
 spice-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 nova-gpu@lists.linux.dev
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace has no generic way to tell whether a DRM or accel device is
integrated into the host SoC, discrete, or virtual.  A sysfs file can be
read directly by scripts and udev rules, while an IOCTL needs a program
to open the device and issue it.

Add a drm_dev_type enum and drm_dev_set_type() inline helper to
struct drm_device that drivers can set before registering the device,
and expose it as a read-only dev_type file on card, render, and accel
nodes.  It reads "integrated", "discrete", or "virtual".

The file is only present when a driver sets the type, so a driver that
has not been converted does not report a wrong answer.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 Documentation/ABI/testing/sysfs-class-drm | 11 ++++++++
 drivers/gpu/drm/drm_sysfs.c               | 46 +++++++++++++++++++++++++++++++
 include/drm/drm_device.h                  | 42 ++++++++++++++++++++++++++++
 3 files changed, 99 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-drm b/Documentation/ABI/testing/sysfs-class-drm
index d23fed5e29a74..22c809a472e6f 100644
--- a/Documentation/ABI/testing/sysfs-class-drm
+++ b/Documentation/ABI/testing/sysfs-class-drm
@@ -6,3 +6,14 @@ Description:
 		used to display the boot sequence.  If a display connected to
 		the device was used to display the boot sequence the file will
 		be present and contain "1".
+
+What:		/sys/class/drm/.../dev_type
+What:		/sys/class/accel/.../dev_type
+Date:		March 2027
+Contact:	Linux DRI developers <dri-devel@vger.kernel.org>
+Description:
+		This file indicates the locality/kind of the device.  It
+		contains "integrated" (integrated into the host SoC),
+		"discrete" (discrete from the host SoC), or "virtual"
+		(virtual or software-emulated device).  The file is not
+		present if the driver does not report the device type.
diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
index 7b16d32b6ff65..4819ad847f8a7 100644
--- a/drivers/gpu/drm/drm_sysfs.c
+++ b/drivers/gpu/drm/drm_sysfs.c
@@ -543,8 +543,53 @@ static const struct attribute_group display_attr_group = {
 	.is_visible = boot_display_visible,
 };
 
+static ssize_t dev_type_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct drm_minor *minor = dev_get_drvdata(dev);
+
+	switch (minor->dev->dev_type) {
+	case DRM_DEV_TYPE_INTEGRATED:
+		return sysfs_emit(buf, "integrated\n");
+	case DRM_DEV_TYPE_DISCRETE:
+		return sysfs_emit(buf, "discrete\n");
+	case DRM_DEV_TYPE_VIRTUAL:
+		return sysfs_emit(buf, "virtual\n");
+	default:
+		return -ENODEV;
+	}
+}
+static DEVICE_ATTR_RO(dev_type);
+
+static struct attribute *dev_type_attrs[] = {
+	&dev_attr_dev_type.attr,
+	NULL
+};
+
+static umode_t dev_type_visible(struct kobject *kobj, struct attribute *a,
+				int n)
+{
+	struct drm_minor *minor = dev_get_drvdata(kobj_to_dev(kobj));
+
+	if (minor->dev->dev_type == DRM_DEV_TYPE_UNKNOWN)
+		return 0;
+
+	return a->mode;
+}
+
+static const struct attribute_group dev_type_attr_group = {
+	.attrs = dev_type_attrs,
+	.is_visible = dev_type_visible,
+};
+
 static const struct attribute_group *card_dev_groups[] = {
 	&display_attr_group,
+	&dev_type_attr_group,
+	NULL
+};
+
+static const struct attribute_group *accel_dev_groups[] = {
+	&dev_type_attr_group,
 	NULL
 };
 
@@ -563,6 +608,7 @@ struct device *drm_sysfs_minor_alloc(struct drm_minor *minor)
 	if (minor->type == DRM_MINOR_ACCEL) {
 		minor_str = "accel%d";
 		accel_set_device_instance_params(kdev, minor->index);
+		kdev->groups = accel_dev_groups;
 	} else {
 		if (minor->type == DRM_MINOR_RENDER)
 			minor_str = "renderD%d";
diff --git a/include/drm/drm_device.h b/include/drm/drm_device.h
index 75f030d027ee4..8856195807a5d 100644
--- a/include/drm/drm_device.h
+++ b/include/drm/drm_device.h
@@ -67,6 +67,23 @@ enum switch_power_state {
 	DRM_SWITCH_POWER_DYNAMIC_OFF = 3,
 };
 
+/**
+ * enum drm_dev_type - kind of device a &drm_device drives
+ */
+enum drm_dev_type {
+	/** @DRM_DEV_TYPE_UNKNOWN: The driver does not report the device type. */
+	DRM_DEV_TYPE_UNKNOWN = 0,
+	/**
+	 * @DRM_DEV_TYPE_INTEGRATED: An integrated device on the host SoC, for
+	 * example an APU or SoC GPU/accelerator.
+	 */
+	DRM_DEV_TYPE_INTEGRATED,
+	/** @DRM_DEV_TYPE_DISCRETE: A discrete device separate from the host SoC. */
+	DRM_DEV_TYPE_DISCRETE,
+	/** @DRM_DEV_TYPE_VIRTUAL: A virtual or software-emulated device. */
+	DRM_DEV_TYPE_VIRTUAL,
+};
+
 /**
  * struct drm_device - DRM device structure
  *
@@ -105,6 +122,17 @@ struct drm_device {
 	 */
 	struct device *dma_dev;
 
+	/**
+	 * @dev_type:
+	 *
+	 * Whether the device is integrated, discrete, or virtual. Drivers that
+	 * know should set this via drm_dev_set_type() before calling
+	 * drm_dev_register(). It is exposed to userspace through the
+	 * "dev_type" sysfs attribute, which is hidden while this is
+	 * %DRM_DEV_TYPE_UNKNOWN.
+	 */
+	enum drm_dev_type dev_type;
+
 	/**
 	 * @managed:
 	 *
@@ -404,4 +432,18 @@ static inline struct device *drm_dev_dma_dev(struct drm_device *dev)
 	return dev->dev;
 }
 
+/**
+ * drm_dev_set_type - set the device type for a DRM device
+ * @dev: DRM device
+ * @type: device type to report
+ *
+ * Sets the device type reported through the "dev_type" sysfs attribute.
+ * Drivers should call this before drm_dev_register().
+ */
+static inline void drm_dev_set_type(struct drm_device *dev,
+				    enum drm_dev_type type)
+{
+	dev->dev_type = type;
+}
+
 #endif

-- 
2.53.0

