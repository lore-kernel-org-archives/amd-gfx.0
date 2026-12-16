Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5B5606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieclD+Lb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94ECB112999;
	Wed, 16 Dec 2026 14:26:42 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A314A112948
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 13:59:48 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-55eba406428so20440841cf.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 05:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797429588; x=1798034388; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3eJ6srQgNL47tARGJQ36E2LpGXSgehyXLpCQaBcNTbA=;
 b=ieclD+Lb9kRhXc2O2djVEMh2w/X4Jy0gXlv2gtnvfXF0ThGdnXEWH/rCjQXrMqpNjf
 rBaGuCQCKjI5an7SwGhh6RMQU9337lV2JlHMBTBm7VC7YslDUwhFBU9lh0gBhmYMFMp0
 aj49sdIgy8hPan1r0BWnenOrY8FCyGituc50QbP6bEubwazeQrDyuB0X83oIS5UJeQdk
 cRPNZzGVREzouMPvyVYBIZs3VSl0gX8nHuRlX7dFO9uz2CWUegq0QcFFek9t1W4+KvE7
 OXDvDSb8bPnE90HbCPGub1ILaj162EAMXaELLF/yIcxxpP1gOBFtPXZGsO5HaEUIz5LC
 F7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429588; x=1798034388;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3eJ6srQgNL47tARGJQ36E2LpGXSgehyXLpCQaBcNTbA=;
 b=duv708RwwLqxPxOofcruIHCh988DPBbt2RfLC1RUFA1LmWQKJrF6L8GnNMMI+B+3Cx
 gVQKgHYfOYk0hxrN3sFoGrcXPETDGZM2d023U3nj4V4KpkzIiGJAukMn5QVn5aHjA/C4
 XzmatngOQU8fx9zMi8WlWupx6GaKXr0mR90TiGcZyJf6hzn3ED9pSYDcNQ+rBNwsioAx
 rTHuzJ80t/2FXyV3jE9KA7JpX3k1ECJ+SoPqSWwFOsQiOlFwqwzhy/arbZISLTnUlOxc
 zAldg2j+LWW+IL9U3/TA2MDhk5WsFpLo7sh12DP7bBrEmwzg5nC+jUtfE1ZHfy7V72op
 1uTg==
X-Forwarded-Encrypted: i=1;
 AL+hErHxwljfsPKytsIZBxg/hnMnHOmA4DX0sNHLthBj9acOjyLjrSmWML0258yi7BwEw73PYzcFGXMU@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH57qflo6+QjEROpVVng5QspXoP0colpqpz/Vm8bDtEbZZJS2sm
 4StCOK546z/VZaTeRj4+btwUwWdK9YXD/X9NRZ7ecVZK70eI50cScFypnJAPOppjH0EGBQ==
X-Gm-Gg: AZFdTZfDhzqk2VRu0OwJUB9NhJPDgxmCfpvj94sD8XQhEj+1mwP0bJiFLPQzPQIrDUe
 klAQXy0apobGYRMCu3n6RA8Dup+6Ya8KnCm2maylxOelVNpYUcbToFp9GQ/cZHh5JKSgn483Z2I
 qQhIepvMX75kGbXHw9+wZoBjCwBTJMPUU63UDKJTN2X0D6b+Cs09zFzGdzRndQDWrwqCKzSVif5
 GSOgJH7xZaUkCCPjplryuqR09N1yLFMrpO9JqNAniPPf239NSIXH6+FdsmuKY4EksPyszEK7m+T
 NMqsywEO0o3tb/L9IHEn37eYVPIDV8Qwe6edkyZrk4ysvhZtnfbCKx8gToJ7E10XGtvS0A6Xvcv
 fayS1huCtW/sNpYy43YZ9AkTI7wgyTychsMS3lu5rc+o4pSwtcuYV89zPE6UQX2SrvVNDPhRYGC
 cgR0TedfjdWf9YRFEcyNdRhpNDaTN5bnMQivkxnoLJYwwzPQH6xp3BBFs0PrjbgtGLB1aU/z3Pv
 RnW4SHQw5ikzz+y5nBrveXnmU9OQjoTppx0QQwvqokcqlzOYh8lHCOLU3Sp3Ty+oWo6UaWtobju
 85jqPNMMbU4ha+RkbrXT+ULI6sjLMMYeDBXf8/fPJX7z54wPma/5tfL0qPl9eVo4BpeJUSwP5+C
 aGg3junWBZWQ9Nf+sapaQRz2fmx+/bQPDmp4ud/VIreOpX1wnxYIFABWxRr9TkVAX+kTNnA==
X-Received: by 2002:a05:622a:1791:b0:555:e775:5d84 with SMTP id
 d75a77b69052e-5603ff879c6mr36125611cf.44.1797429587498; 
 Wed, 16 Dec 2026 05:59:47 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e08703asm19696581cf.5.2026.12.16.05.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:59:47 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH 2/3] drm/amdgpu: release the display lock when a GPU
 recovery fails
Date: Wed, 16 Dec 2026 09:59:40 -0400
Message-ID: <20261216135941.1116114-3-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
References: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 14:26:36 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a GPU recovery, amdgpu_device_ip_suspend_phase1() calls
dm_suspend(), which takes dm->dc_lock. dm_resume() releases the lock.
dm_resume() runs from amdgpu_device_ip_resume_phase3(), which
amdgpu_device_reinit_after_reset() calls after phase 2.

If the recovery fails earlier, dm_resume() does not run and dc_lock
stays held. For example, if an IP block fails to resume in
amdgpu_device_ip_resume_phase2(), the recovery goes to its out label and
then to reset_unlock. dm_resume() also returns before the unlock when
DMUB initialization fails, and dm_suspend() returns with the lock held
when the zero-stream commit fails.

In a test with a real failed MODE2 reset and without this change, the
next recovery of the device blocked in dm_suspend() on the leaked lock,
and the hung-task detector panicked. Display commits on the device also
take dc_lock and wait for it.

On a failed recovery, release dc_lock without accessing the hardware.
dm_suspend() sets a new flag, dm->dc_lock_held_for_reset, after it takes
dc_lock for a reset. dm_resume() clears the flag before it unlocks. The
release helper tests the flag, not cached_dc_state, because
dc_state_create_copy() can return NULL while the lock is held. The
helper releases cached_dc_state if it is set, clears the flag and
unlocks.

A successful recovery is not changed. dm_resume() has already cleared
the flag and unlocked, so the helper returns at once.

After the release, display commits and hotplug handling on the failed
device run against hardware that was not resumed, with display
interrupts disabled. They are expected to time out instead of blocking.
The display of the failed device stays off until a later successful reset
resumes it.

With the lock released, a later recovery of the failed device reaches
amdgpu_device_ip_suspend_phase2(). The hw_fini callbacks of GFX and GMC
then call amdgpu_irq_put() for interrupt references that
amdgpu_device_ip_late_init() did not take again, because the failed
recovery did not reach late_init. amdgpu_irq_put() warns and returns
-EINVAL without changing the count. This imbalance is not new. Before
this change, the recovery blocked in dm_suspend() before it reached
this point.

The PCI error recovery path can leave dc_lock held in the same way:
amdgpu_pci_slot_reset() puts the reset lock on failure without calling
dm_resume(). This change does not modify that path.

Testing: RHEL 9 backport of this series (5.14.0-741.29.1.el9_9), not
mainline, on a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with an RX 5700
XT dGPU. A test-only patch skipped the per-ring reset, so a full MODE2
reset ran and failed on the hardware (vcn_dec_0 ring test, -110).
With patches 2 and 3 (8 runs, 4 of them with patch 1), the lock was
released once, a manual recovery through debugfs returned -110 at once,
and a reboot from the failed state completed cleanly. Without this
patch (patch 3 alone or with patch 1, 8 runs), the next recovery
blocked in dm_suspend() on the leaked lock in 8 of 8 runs, and the
hung-task detector panicked. On v7.0 the change compiles with
DRM_AMD_DC on and off; it was not run there.

Fixes: cdaae8371aa9 ("drm/amd/display: Handle GPU reset for DC block")
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 21 ++++++++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 45 +++++++++++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  8 ++++
 3 files changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 01096b69a..6ee158d9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6465,6 +6465,23 @@ static void amdgpu_device_clear_asic_reset_res(struct list_head *device_list)
 		tmp_adev->asic_reset_res = 0;
 }
 
+/*
+ * A failed recovery can return before dm_resume() runs. The dc_lock taken by
+ * dm_suspend() then stays held, and the next recovery and every display commit
+ * on the device block on it. Release it here.
+ */
+static void amdgpu_device_display_reset_failed(struct list_head *device_list)
+{
+#if defined(CONFIG_DRM_AMD_DC)
+	struct amdgpu_device *tmp_adev = NULL;
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		if (tmp_adev->dc_enabled)
+			amdgpu_dm_reset_failed(tmp_adev);
+	}
+#endif
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -6600,8 +6617,10 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 skip_sched_resume:
 	amdgpu_device_gpu_resume(adev, &device_list, need_emergency_restart);
 reset_unlock:
-	if (r)
+	if (r) {
 		amdgpu_device_clear_asic_reset_res(&device_list);
+		amdgpu_device_display_reset_failed(&device_list);
+	}
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 2328c1aa0..3da9bbaa1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -3201,6 +3201,7 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 		enum dc_status res;
 
 		mutex_lock(&dm->dc_lock);
+		dm->dc_lock_held_for_reset = true;
 
 		dc_allow_idle_optimizations(adev->dm.dc, false);
 
@@ -3247,6 +3248,49 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 	return 0;
 }
 
+/**
+ * amdgpu_dm_reset_failed - release dc_lock after a failed GPU reset
+ *
+ * @adev: amdgpu_device pointer
+ *
+ * dm_suspend() takes dc_lock and caches the DC state for a GPU reset.
+ * dm_resume() restores the state and releases dc_lock. If the reset fails
+ * before dm_resume() runs, or dm_resume() returns early, dc_lock stays held.
+ * The next GPU reset then blocks in dm_suspend(), and so does every display
+ * commit on the device.
+ *
+ * Drop the cached state and release dc_lock. The hardware is not accessed.
+ * The display stays off until a later successful reset resumes it.
+ *
+ * Called from amdgpu_device_gpu_recover() on the failure path, with the reset
+ * domain still locked.
+ */
+void amdgpu_dm_reset_failed(struct amdgpu_device *adev)
+{
+	struct amdgpu_display_manager *dm = &adev->dm;
+
+	/*
+	 * dc_lock is held exactly while dm_suspend() has set this flag and
+	 * dm_resume() has not yet cleared it. Keying on cached_dc_state would
+	 * skip the unlock when dc_state_create_copy() returned NULL.
+	 */
+	if (!dm->dc_lock_held_for_reset)
+		return;
+
+	lockdep_assert_held(&dm->dc_lock);
+
+	drm_warn(adev_to_drm(adev),
+		 "GPU reset failed before the display was resumed, releasing the display lock\n");
+
+	if (dm->cached_dc_state) {
+		dc_state_release(dm->cached_dc_state);
+		dm->cached_dc_state = NULL;
+	}
+
+	dm->dc_lock_held_for_reset = false;
+	mutex_unlock(&dm->dc_lock);
+}
+
 struct drm_connector *
 amdgpu_dm_find_first_crtc_matching_connector(struct drm_atomic_state *state,
 					     struct drm_crtc *crtc)
@@ -3554,6 +3598,7 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 
 		amdgpu_dm_irq_resume_late(adev);
 
+		dm->dc_lock_held_for_reset = false;
 		mutex_unlock(&dm->dc_lock);
 
 		/* set the backlight after a reset */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index d15812d51..6c78a35d6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -586,6 +586,12 @@ struct amdgpu_display_manager {
 
 	struct drm_atomic_state *cached_state;
 	struct dc_state *cached_dc_state;
+	/*
+	 * Set by dm_suspend() when it takes dc_lock for a GPU reset, cleared
+	 * by dm_resume() before it unlocks. cached_dc_state cannot serve as
+	 * this marker: it may be NULL while dc_lock is held.
+	 */
+	bool dc_lock_held_for_reset;
 
 	struct dm_compressor_info compressor;
 
@@ -1063,6 +1069,8 @@ void amdgpu_dm_update_freesync_caps(struct drm_connector *connector,
 
 void amdgpu_dm_trigger_timing_sync(struct drm_device *dev);
 
+void amdgpu_dm_reset_failed(struct amdgpu_device *adev);
+
 /* 3D LUT max size is 17x17x17 (4913 entries) */
 #define MAX_COLOR_3DLUT_SIZE 17
 #define MAX_COLOR_3DLUT_BITDEPTH 12
-- 
2.52.0

