Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5934606A696
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFjxsh4j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 295E210F014;
	Mon, 28 Dec 2026 17:16:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CF9510F002;
 Mon, 28 Dec 2026 17:16:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AA45D6117E;
 Mon, 28 Dec 2026 17:16:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74CA1F000D9;
 Mon, 28 Dec 2026 17:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478170;
 bh=EnAYJaPo+xktkxB0kQ4+Z1Ae4DZaHT+/FiH55PfjrJs=;
 h=From:Subject:Date:To:Cc;
 b=XFjxsh4jHfCmLGSqCLTG4zzR+6ucZRlrxhXRY0UeMj6dSWApkUd3ddFWMfdzaDd6h
 UdNYvrJAILQTtfeG2i8jNHhkOQGVXH8XEhUXkS6AKrTD5wyk7OBfTZJpXEM+NH7j+M
 AR1x0LGdEmQeiuZQt8XjK+HAOezWnCHJ+Gc9qCzoOPJL1DF2y5oz9j487fC/SmPtIi
 saohTL9KXJuqEm7M3xzkAk4Ls2NR4uVfhO3pCzxJJPOORjV4PXDSZHAgT2fyr0/9oA
 ex8cYyIed5FHWHYCW50QQgz1bn3j5HjKrzwNT+d/4i7/GxM9oKi0CXZA/c+5YE59rO
 uqcR/mJ6m690g==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: [PATCH v13 00/13] Add support for a DRM backlight capability
Date: Mon, 28 Dec 2026 11:15:55 -0600
Message-Id: <20261228-superm1-backlight-property-v13-0-ad85c77ae277@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm1CR2KiVzEuZoYC9Qcm7UAkh
 Ls76vK9xbeBsQobXKoNlBcxmcYSdDxUEAc/9ozSlgGudieimtDmxPoiDD4+ntIPGZNOZeUVifk
 cyDfBNS0UICl38v7p19u/bQ53jvkrwr5/AD8+S2h/AAAA
X-Change-ID: 20261101-superm1-backlight-property-1ee9b1a4b24d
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
X-Spam-Status: No, score=-24.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At Display Next Hackfest 2026 we reviewed progress moving brightness
control into the DRM connector properties.

There is a range LUMINANCE property that will default to 0->0.
Once a driver attaches a backlight it will be updated to 1->max.
If the panel supports the minimum backlight turning off the display
the range can later be updated to 0->max instead of 1->max.

Version 8 had a lot of review feedback, and the biggest change is that
this no longer has the legacy sysfs interface for brightness control.

There is a Kconfig knob introduced that turns on the new API, and when
the new API is available migrated drivers use the connector LUMINANCE
property instead of driver-specific backlight class devices. A generic
/sys/class/backlight compatibility layer backed by LUMINANCE (enabled by
default via DRM_LUMINANCE_BACKLIGHT_COMPAT) keeps existing userspace
working transparently.

The following compositors have implemented matching support, although they
need to be changed again for items modified in v10 (the dropped cap):
 * Kwin: https://invent.kde.org/plasma/kwin/-/merge_requests/9298
 * Mutter: https://gitlab.gnome.org/swick/mutter/-/commits/wip/kms-luminance-prop
 * Wlroots: https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/5384

I've tested this series using modetest on amdgpu.

The series is also available on this branch for easy testing.

https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git/log/?h=superm1/backlight-property-v13

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
Changes in v13:
 * Rebased onto drm-misc-next
 * Core: added a generic /sys/class/backlight compatibility layer backed
   by the connector LUMINANCE property (DRM_LUMINANCE_BACKLIGHT_COMPAT,
   default y when BACKLIGHT_CLASS_DEVICE is reachable) with bidirectional
   sysfs <-> atomic KMS synchronization and KUnit tests, so existing
   userspace continues working when DRM_LUMINANCE is enabled (Ville)
 * Core and amdgpu KUnit tests: switched from the removed
   drm_atomic_helper_connector_reset() to
   drm_mode_config_create_initial_state() (Intel CI)
 * panel: suppress generic compat backlight registration since drm_panel
   already exposes its hardware driver's backlight class device
 * amdgpu: drop LUMINANCE panels from the unlocked commit-tail retry loop
   to avoid cross-CRTC brightness races and post-plane-commit PSR/Replay
   exits (Sashiko)
 * amdgpu KUnit: drop duplicate drmm_mode_config_init() calls in
   setup_test_connector() and dm_test_register_backlight_device_success()
   since dm_kunit_alloc_adev() already initializes mode_config (Sashiko)
 * gud: serialize GUD_REQ_SET_STATE_CHECK and GUD_REQ_SET_STATE_COMMIT
   under a new state_lock mutex and re-send/commit the full display state
   from gud_crtc_atomic_enable() and gud_connector_set_luminance() so
   nonblocking luminance or TEST_ONLY commits cannot clobber staged state
   (Sashiko)
 * ssd130x: adapted to upstream device_info->init() and
   device_info->set_contrast() callbacks (including SSD1322 support)
 * Link to v12: https://lore.kernel.org/dri-devel/20261119-superm1-backlight-property-v12-0-89d5217d3618@amd.com/

Changes in v12:
 * Collected Acked-by and Reviewed-by tags from Javier on the bridge,
   panel, bridge_connector, PS8622 and SSD130x patches
 * amdgpu: let drm_atomic_helper_commit_luminance_enables() reprogram
   LUMINANCE panels after a modeset instead of amdgpu_dm_commit_streams(),
   which restored a stale cached level, raced with concurrent luminance
   commits and exited PSR/Replay/IPS on unaffected panels; always program
   the level from .set_luminance and retry unapplied levels in the commit
   tail (Sashiko)
 * panel: only store the brightness while the panel is disabled, leaving
   the hardware update to drm_panel_enable(), and skip unchanged updates
   (Sashiko)
 * nouveau: clamp the initial brightness before attaching the property, an
   out of range hardware level failed the device probe (Sashiko)
 * gud: resend the display state with the new luminance from
   .set_luminance and apply it, instead of mirroring LUMINANCE into
   tv.brightness which forced a modeset and rejected commits without
   DRM_MODE_ATOMIC_ALLOW_MODESET (Sashiko)
 * ps8622: keep restoring the backlight class device brightness from its
   properties, a blanked backlight clobbered the cached level while the
   bridge was disabled (Sashiko)
 * ssd130x: drop the enabled flag, the atomic helpers only call the
   luminance callbacks while the pipeline is active (Javier)
 * Link to v11: https://lore.kernel.org/dri-devel/20261103-superm1-backlight-property-v11-0-00cce7b2ba22@kernel.org/

Changes in v11:
 * Rebased on drm-tip (fixes Intel CI failing to apply the KUnit patch)
 * Squashed the amdgpu KUnit fixture update into the amdgpu luminance
   patch and moved the bios_scratch_reg_offset fix before it, so every
   commit builds and passes KUnit
 * Dropped drm/radeon and drm/gma500 patches: both are non-atomic drivers,
   so userspace can't use an atomic connector property there (Sashiko)
 * Restored the unconditional select of BACKLIGHT_CLASS_DEVICE in all
   migrated drivers, fixing ACPI_VIDEO unmet dependencies and link
   failures (Sashiko)
 * Core: don't call .disable_luminance when entering self refresh, and
   only call .set_luminance when the luminance changes or on a modeset
   that isn't a self refresh exit (Leo Li, Sashiko)
 * Drivers on ACPI systems (amdgpu, i915/xe) only attach LUMINANCE when
   acpi_video_backlight_use_native() allows it, keeping the acpi_video
   fallback otherwise (Sashiko)
 * Non-atomic paths (legacy non-DC amdgpu, nouveau NV04 and
   nouveau.atomic=0) keep the backlight class device (Sashiko)
 * bridge/panel: removed rebase artifacts from drm_bridge.h/drm_panel.h,
   fixed an invalid container_of() in the panel bridge, cleaned up the
   connector on error, and left backlight power to drm_panel_enable()/
   drm_panel_disable() (Sashiko)
 * bridge_connector: dropped .disable_luminance, which clobbered the
   bridge's saved level
 * amdgpu: restore brightness after GPU reset and modesets for LUMINANCE
   panels, and skip programming unchanged values (Leo Li, Sashiko)
 * amdgpu KUnit: fixed connector_type IDA mismatch (Sashiko)
 * amdgpu: seed LUMINANCE from the hardware level; left the unrelated
   privacy screen code in commit_tail unchanged
 * i915: fall back to the backlight class device if attaching LUMINANCE
   fails
 * panel: don't attach LUMINANCE for panel bridges attached after device
   registration, and update brightness under the backlight ops_lock
 * ps8622: program the committed luminance in pre_enable
 * i915: enable the backlight at the committed level, and fix the build
   with BACKLIGHT_CLASS_DEVICE=n (Sashiko)
 * nouveau: call the luminance helpers from the NV50 commit tail, attach
   the property before drm_dev_register(), and fix a stale eDP brightness
   on the class device path (Sashiko)
 * gud: apply LUMINANCE within the atomic commit instead of a worker,
   fixing an endless commit loop, a use-after-free on disconnect and
   brightness clobbering; attach the property at init (Sashiko)
 * ps8622: track internal PWM mode explicitly and don't touch I2C while
   powered down (Sashiko)
 * ssd130x: register the backlight device only without DRM_LUMINANCE,
   use the committed contrast on enable, don't clobber it on disable,
   skip writes while unpowered, and unify contrast dispatch (Sashiko)
 * Known limitation: with DRM_LUMINANCE, amdgpu ATIF firmware brightness
   requests are not forwarded (i915 OpRegion ASLE requests are already
   ignored when native backlight control is in use)
 * Link to v10: https://lore.kernel.org/dri-devel/20261102-superm1-backlight-property-v10-0-b2a6f24131f5@kernel.org/

Changes in v10:

* Split patch 7 (panel/bridge connector luminance forwarding) into three
   separate patches:
  - drm/bridge: add connector luminance operations
  - drm/panel: add connector luminance forwarding
  - drm/bridge_connector: add luminance support
 * Dropped MIPI-DBI tiny driver migrations and the new mipi_dbi connector
   luminance helpers (Javier): backlight is always NULL when
   CONFIG_BACKLIGHT_CLASS_DEVICE is disabled, so these drivers can't
   support LUMINANCE without DT binding changes or a new
   CONFIG_BACKLIGHT_SYSFS option. Will revisit later.
 * Added IS_ENABLED(CONFIG_DRM_LUMINANCE) conditional guards to all
   individual DRM driver patches that call drm_connector_attach_luminance_property()
 * Moved the LUMINANCE property patch after the new "Add support for a
   DRM backlight capability" patch to better separate backlight vs
   luminance functionality
 * Link to v9: https://lore.kernel.org/dri-devel/20261002190030.211356-1-mario.limonciello@amd.com/

To: Maxime Ripard <mripard@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
To: Javier Martinez Canillas <javierm@redhat.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Harry Wentland <harry.wentland@amd.com>
To: Leo Li <sunpeng.li@amd.com>
To: Rodrigo Siqueira <siqueira@igalia.com>
Cc: Xaver Hugl <xaver.hugl@gmail.com>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: amd-gfx@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org

---
Mario Limonciello (12):
      drm: add connector LUMINANCE property
      drm: add backlight class compatibility for connector LUMINANCE
      drm/amd/display: Pass up errors reading actual brightness
      drm/amd: add luminance property support
      drm/i915/display: add luminance property support
      drm/bridge: add connector luminance operations
      drm/panel: add connector luminance forwarding
      drm/bridge_connector: add luminance support
      drm/nouveau: add connector luminance support
      drm/gud: add connector luminance support
      drm/bridge: add PS8622 connector luminance support
      drm/solomon: add SSD130x connector luminance support

Mario Limonciello (AMD) (1):
      drm/amdgpu: Check bios_scratch_reg_offset in backlight level helper

 drivers/gpu/drm/Kconfig                            |  31 +++
 drivers/gpu/drm/Makefile                           |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_atombios.c       |   7 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  23 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |   7 +
 .../amd/display/amdgpu_dm/amdgpu_dm_backlight.c    |  90 ++++++-
 .../amd/display/amdgpu_dm/amdgpu_dm_backlight.h    |   5 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c    |   5 +-
 .../amdgpu_dm/tests/amdgpu_dm_backlight_test.c     |  70 +++++-
 .../amdgpu_dm/tests/amdgpu_dm_kunit_helpers.c      |   7 +-
 drivers/gpu/drm/bridge/parade-ps8622.c             |  66 ++++-
 drivers/gpu/drm/display/drm_bridge_connector.c     |  39 +++
 drivers/gpu/drm/drm_atomic_helper.c                | 102 +++++++-
 drivers/gpu/drm/drm_atomic_state_helper.c          |   7 +
 drivers/gpu/drm/drm_atomic_uapi.c                  |   5 +
 drivers/gpu/drm/drm_connector.c                    |  63 +++++
 drivers/gpu/drm/drm_crtc_internal.h                |  31 +++
 drivers/gpu/drm/drm_luminance_backlight.c          | 275 +++++++++++++++++++++
 drivers/gpu/drm/drm_panel.c                        | 104 ++++++++
 drivers/gpu/drm/gud/gud_connector.c                |  56 ++++-
 drivers/gpu/drm/gud/gud_drv.c                      |   2 +
 drivers/gpu/drm/gud/gud_internal.h                 |   6 +-
 drivers/gpu/drm/gud/gud_pipe.c                     | 201 +++++++++------
 drivers/gpu/drm/i915/display/icl_dsi.c             |   1 +
 drivers/gpu/drm/i915/display/intel_backlight.c     |  74 +++++-
 drivers/gpu/drm/i915/display/intel_backlight.h     |   1 +
 drivers/gpu/drm/i915/display/intel_display.c       |   2 +
 drivers/gpu/drm/i915/display/intel_dp.c            |   1 +
 drivers/gpu/drm/i915/display/intel_lvds.c          |   1 +
 drivers/gpu/drm/i915/display/intel_panel.c         |   8 +-
 drivers/gpu/drm/i915/display/vlv_dsi.c             |   1 +
 drivers/gpu/drm/nouveau/dispnv50/disp.c            |  13 +-
 drivers/gpu/drm/nouveau/nouveau_backlight.c        | 154 ++++++++++--
 drivers/gpu/drm/nouveau/nouveau_connector.c        |   3 +
 drivers/gpu/drm/nouveau/nouveau_connector.h        |  23 ++
 drivers/gpu/drm/nouveau/nouveau_drm.c              |   6 +
 drivers/gpu/drm/solomon/ssd130x.c                  |  74 +++++-
 drivers/gpu/drm/tests/drm_connector_test.c         | 136 ++++++++++
 include/drm/drm_atomic_helper.h                    |   3 +
 include/drm/drm_bridge.h                           |  20 ++
 include/drm/drm_connector.h                        |  65 +++++
 include/drm/drm_modeset_helper_vtables.h           |  28 +++
 include/drm/drm_panel.h                            |   4 +
 43 files changed, 1649 insertions(+), 172 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261101-superm1-backlight-property-1ee9b1a4b24d

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

