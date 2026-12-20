Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D46606A68D
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 17:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rc/pwXho
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CC8110EBE0;
	Sun, 20 Dec 2026 17:19:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 916F510E905;
 Sun, 20 Dec 2026 17:19:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A2E5B600FC;
 Sun, 20 Dec 2026 17:19:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149C51F000D9;
 Sun, 20 Dec 2026 17:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797787166;
 bh=KQa5O0CbIivVTYA87Ox494oARBjji39aPVwHBDhue2I=;
 h=From:Subject:Date:To:Cc;
 b=Rc/pwXhovI0cWq3wasaNUdK61dvsFTAXS9iZJ0QmP6/0Z6EUWqBPGuUyGFRf2xHFM
 1LYxHHDALjoDtu4c1UCKpaaX83UhiOxlK3TnyP8yLnDIe4Ta7rTYSE1bhM1utS42M/
 rCV0xj3wBag4+gz6w1E1MGnjJWwxAwDfl6mSCBDnRMz9CrukF/CCpEEJ+NXrg6sndp
 Y4PQX0W/mGciLiBtYFMeiz0xModW5VaLf+Ik0pe+lfS+vAU0I0PZfFAseZvC3W1ynB
 e/UPECEEYvKvZocn1aKXNBVsn4qoxovsbouUe48LHAmXhSGGdqS9A9gUWtOQqB4uOt
 kZI15nzwcdh7A==
From: Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v4 00/14] drm: add a generic dev_type sysfs attribute
Date: Sun, 20 Dec 2026 11:19:16 -0600
Message-Id: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNyw6CMBQFf4V07SV9WdAV/2FYlPYCVSmmRYIh/
 LuAGzfG5SRz5swkYnAYyTmZScDRRdf7FeQhIabVvkFwdmXCKVeM0xx0ZyEOunG+ARs68DgNoCg
 7aqGEyaQg6/QRsHbTnr2UH47P6opm2Fqb0bo49OG1/45s8/5cjAwYGHWqM13ZSjJRrFpq+o5sB
 6P4SjD1IyGAgs1VLanMlap5ccPg8Z72oSHlsixvY52YyQ4BAAA=
X-Change-ID: 20261208-amd-staging-drm-next-6015a363c743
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
integrated into the host SoC, discrete, or virtual.  This series adds a
dev_type file on card, render, and accel nodes that reads "integrated",
"discrete", or "virtual", and has amdgpu, i915, xe, radeon, nouveau,
vmwgfx, virtio, qxl, vkms, amdxdna, nova, and tyr report it.

The file is not present for drivers that don't set the type.

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
Changes in v4:
- In drm/i915, check intel_vgpu_active() and report DRM_DEV_TYPE_VIRTUAL
  for Intel GVT-g guest vGPUs, as flagged by Sashiko AI review.
- Replace UnregisteredDevice::set_type() with an Option<DeviceType>
  parameter on UnregisteredDevice::new() (dropping DeviceType::Unknown),
  update existing Rust callers (shmem KUnit test, nova, and tyr), and
  pass the device type directly in drm/nova and drm/tyr, as suggested by
  Danilo Krummrich.
- Pick up Reviewed-by tags from Oarora Etimis and Louis Chauvet on
  drm/vkms, and from Lizhi Hou on accel/amdxdna.
- Link to v3: https://patch.msgid.link/20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org

Changes in v3:
- Rename the sysfs attribute from gpu_type to dev_type (and enum
  drm_gpu_type to drm_dev_type), expose it on accel nodes as well as
  card and render nodes, and report it in amdxdna, as suggested by Lijo
  Lazar.
- Add an inline drm_dev_set_type() helper (and Rust drm::DeviceType /
  UnregisteredDevice::set_type() bindings) and use it across C and Rust
  drivers (including nova and tyr), as suggested by Matthew Brost and
  Jani Nikula.
- Add DRM_DEV_TYPE_VIRTUAL ("virtual") as requested by Ian Forbes, and
  report it in vmwgfx, virtio, qxl, and vkms.
- Clarify documentation to describe host SoC locality (integrated vs
  discrete vs virtual).
- Pick up Christian König's Reviewed-by on amdgpu and radeon, and
  Acked-by on i915, xe, and nouveau (and Matthew Brost's Reviewed-by on
  xe).
- Link to v2: https://patch.msgid.link/20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com

Changes in v2:
- Replace the amdgpu-only apu file with a generic gpu_type file in the
  DRM core, as suggested by Alex.
- Report "integrated" or "discrete" from an enum, and hide the file
  when the driver does not set it.
- Convert i915, xe, radeon and nouveau as well as amdgpu.
- Link to v1: https://patch.msgid.link/20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com

To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Alex Deucher <alexander.deucher@amd.com>
To: Christian König <christian.koenig@amd.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Tvrtko Ursulin <tursulin@ursulin.net>
To: Matthew Brost <matthew.brost@intel.com>
To: Thomas Hellström <thomas.hellstrom@linux.intel.com>
To: Lyude Paul <lyude@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Zack Rusin <zack.rusin@broadcom.com>
To: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
To: David Airlie <airlied@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
To: Gurchetan Singh <gurchetansingh@chromium.org>
To: Chia-I Wu <olvaffe@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>
To: Melissa Wen <melissa.srw@gmail.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
To: Min Ma <mamin506@gmail.com>
To: Lizhi Hou <lizhi.hou@amd.com>
To: Oded Gabbay <ogabbay@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>
To: Boqun Feng <boqun@kernel.org>
To: Gary Guo <gary@garyguo.net>
To: Björn Roy Baron <bjorn3_gh@protonmail.com>
To: Benno Lossin <lossin@kernel.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
To: Trevor Gross <tmgross@umich.edu>
To: Daniel Almeida <daniel.almeida@collabora.com>
To: Tamir Duberstein <tamird@kernel.org>
To: Alexandre Courbot <acourbot@nvidia.com>
To: Onur Özkan <work@onurozkan.dev>
Cc: Lijo Lazar <lijo.lazar@amd.com>
Cc: Ian Forbes <ian.forbes@broadcom.com>
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org
Cc: virtualization@lists.linux.dev
Cc: spice-devel@lists.freedesktop.org
Cc: rust-for-linux@vger.kernel.org
Cc: nova-gpu@lists.linux.dev

---
Mario Limonciello (14):
      drm/sysfs: add a dev_type attribute
      drm/amdgpu: report the device type
      drm/i915: report the device type
      drm/xe: report the device type
      drm/radeon: report the device type
      drm/nouveau: report the device type
      drm/vmwgfx: report the device type
      drm/virtio: report the device type
      drm/qxl: report the device type
      drm/vkms: report the device type
      accel/amdxdna: report the device type
      rust: drm: add DeviceType and pass it to UnregisteredDevice::new()
      drm/nova: report the device type
      drm/tyr: report the device type

 Documentation/ABI/testing/sysfs-class-drm | 11 ++++++++
 drivers/accel/amdxdna/amdxdna_pci_drv.c   |  2 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   |  3 ++
 drivers/gpu/drm/drm_sysfs.c               | 46 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/i915/i915_driver.c        |  7 +++++
 drivers/gpu/drm/nouveau/nouveau_drm.c     | 10 +++++++
 drivers/gpu/drm/nova/driver.rs            |  6 +++-
 drivers/gpu/drm/qxl/qxl_drv.c             |  2 ++
 drivers/gpu/drm/radeon/radeon_drv.c       |  3 ++
 drivers/gpu/drm/tyr/driver.rs             |  6 +++-
 drivers/gpu/drm/virtio/virtgpu_drv.c      |  2 ++
 drivers/gpu/drm/vkms/vkms_drv.c           |  2 ++
 drivers/gpu/drm/vmwgfx/vmwgfx_drv.c       |  2 ++
 drivers/gpu/drm/xe/xe_device.c            |  3 ++
 include/drm/drm_device.h                  | 42 ++++++++++++++++++++++++++++
 rust/helpers/drm.c                        |  7 +++++
 rust/kernel/drm/device.rs                 | 26 +++++++++++++++++
 rust/kernel/drm/gem/shmem.rs              |  2 +-
 rust/kernel/drm/mod.rs                    |  1 +
 19 files changed, 180 insertions(+), 3 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
change-id: 20261208-amd-staging-drm-next-6015a363c743

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

