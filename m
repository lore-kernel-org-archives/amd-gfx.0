Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A06606A697
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX08vC4O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCB2C10F4B0;
	Fri,  1 Jan 2027 00:00:31 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E85B10E8FA
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:00:23 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-5624ef6e300so28692751cf.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761622; x=1799366422; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gXGJp6DDDvwFBUCCqJHsmipwtSTCKSW9cvdOKwX3ZbQ=;
 b=rX08vC4OUuaCw5V5ipSqMKCI1ZFXyZXDJjlb0yyp6FPE0jRoR7ewVMxAXIw6YOGnbA
 neysOcKcDVdb1BfVXZf87s5RsPAM0yW/oZ3kXnsdg0Jf33Ud/46UWL/dKrKs5nHnKOTl
 BIr15yxQCFCqbSDhPAbdGNUp3m4QuwY6TwhD2nUzubsvR4/+t3u69OOo6hyKpT4qhEFJ
 GS46l+1kvT1r6Adi/DnUaEKNklNyFNZ5ZqjjXas8/LuRAGxd8tvTK4yBITePKJe9VTky
 1Io5/Bh+5Zgrs7yb1etszhpYsZm/WX2YXlQCe2dzAwZR8j2QMVdNYGb/nfh35H//Lyzd
 5VIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761622; x=1799366422;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gXGJp6DDDvwFBUCCqJHsmipwtSTCKSW9cvdOKwX3ZbQ=;
 b=LiHCx7PaM9QGDCqQ7fME7SYsraMBGjClQ7tBgbniuLH/RIsmt0mO2+870u9GFacUgx
 COBjrvCcpPegMHuXtHkzLhCNpm6mdG+H9rilY4cPFIZ2LWGUUAg7AGt35p1tT9AZl1d8
 2jj7IoRy1pax8Vo0JMZ2vNVCXw0Y/q2G5CjCoT0nWUcszbn1cKrXfsK68hJSk0zhRGfU
 M1gkAakwNeEUUC23md0wtoNKsZt1sD60Jpag/N1wZY0u0s3dZRFlry0QarC1mB8CqV/t
 EMULbi1yqTi3m18P8H1iPlEGfSoZZCFm0+PHOPyQkbDuSnSfwARYbfv6SSK3HsPUvXn1
 iDHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHyAxRnFPzOBt9qWFmk80msxzhZO1f3uHD7CLTRKGbFUNAfR2Ond+ih0jhhaJ/QfRQcpHwSh1V/@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHz4RsfxWtZU2noTJU7JfwbHIZcvEn8a88gGpSpHbQfkDTI0S2G
 ejCjj4FfVG1jp1jZe8oS+kdhJaqwXcAvHIeeoRnZigh8lLdHKojl8Num
X-Gm-Gg: AZFdTZfHTABMjLhyrWM692uNJatiTWh9N3bVluvr3LjgjHjWBNVf18VA0NQ8QwSC2U4
 irTitfPE4xdkaPDroBuVtS7nzF/DIqoYGTaSnqHaePU8YQHINZveldce77xznb+NmEmShCU1n0B
 bmkSFTsTtCq/02ulVuXbas2nEx24pZZ2zulQzDj/Wd3+oul9CIRTLqqW2/KYKxtxBW0Cl2Wvkln
 HWdD7fZ6h+NCG4yLPSoDz3awTpSkZOtcGnM8tj80oYc1SYFxON7jpcCxSwNinY+YuRtXH6Z1mOF
 zUx7SYSDAALLe2OTbwvIqCcpTKTnC0pvxSSFAcsEgPSpjXU9lrAPcohXytxJVpDKjqmRbOZa3wZ
 /Y5eHYAXoWo/qfsTbLLP00xcBc92v0PuvcuUzujym28JCrxbjd18pj9EBbIK2VP7xppzUXC4cr2
 3iOanxA3AfsUYngX00HQ2EMZIE7iArDeSHPo+pOieRk2NgbuWhJkvT6RYQMOnh9KFzk9ZXddzwZ
 jLXyr+TUY+2Bc/9GLCmk+pHsGHo0eH6Xy6WQxuT5+WtNpoX3f2Rrz32lxeZ9xr0bTZ2AZftn8rr
 xWcAfQGGI+x4hSA12cMRZLzkOfDTQ3i3VONOBKA4uOrre8e/jqis/EVL86mV2+n072cVnlS8DvU
 km/wW5wJvjQIwHIKE/l50U80/01xiUYOBmud115PssjBcQzZm/DPTZMyg
X-Received: by 2002:a05:622a:356:b0:560:757a:55d2 with SMTP id
 d75a77b69052e-5608f3beb54mr516690851cf.10.1798761620828; 
 Thu, 31 Dec 2026 16:00:20 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68193fsm305529521cf.24.2026.12.31.16.00.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:00:20 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v3 2/5] drm/amdgpu: release the display lock when a GPU
 recovery fails
Date: Thu, 31 Dec 2026 20:00:13 -0400
Message-ID: <20270101000016.2000279-3-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a GPU recovery, amdgpu_device_ip_suspend_phase1() calls
dm_suspend(), which disables the ISM work, takes dm->dc_lock, saves the
DC state in dm->cached_dc_state and commits a state with no streams.
dm_resume() restores the saved state, enables the ISM work again and
releases the lock. It runs from amdgpu_device_ip_resume_phase3(), which
amdgpu_device_reinit_after_reset() calls after phase 2.

If the recovery fails earlier, dm_resume() does not run and dc_lock
stays held. For example, if an IP block fails to resume in
amdgpu_device_ip_resume_phase2(), the recovery goes to its out label and
then to reset_unlock. The PCI error recovery leaves the lock held in the
same way when amdgpu_pci_slot_reset() fails. The next recovery of the
device then blocks in dm_suspend(), and display commits on the device
wait for the lock as well.

dm_suspend() now sets dm->dc_lock_held_for_reset when it returns with
dc_lock held for a reset. dm_resume() clears it before it unlocks. On
the failure path of amdgpu_device_gpu_recover() and of
amdgpu_pci_slot_reset(), before the reset lock is released, the new
amdgpu_dm_reset_failed() clears the flag and releases dc_lock, without
accessing the hardware. The release runs on the thread that took the
lock. At reset_unlock it is called for every outcome: it does nothing
unless the flag is set, so a successful recovery is not changed.

When a reset of an XGMI hive is retried (-EAGAIN), dm_suspend() runs
again for a device that still holds dc_lock for this reset; it now
returns 0 instead of taking the lock a second time.

The saved DC state is kept. The hardware state of a failed reset has no
streams, so the next dm_suspend() for a reset reuses the saved state
instead of copying the empty one. When that reset succeeds, dm_resume()
commits the saved streams and the displays come back.

Until then, the display must not change behind the saved state, and the
hardware was not resumed (DMUB not initialized, display interrupts
disabled), so a commit would run against it: page flips time out, and
a modeset programs hardware that is not running. The new
dm->display_reset_failed makes amdgpu_dm_atomic_check() reject, with
-EINVAL, a commit after which a CRTC of the commit is active. A commit
that allows a modeset is also rejected while any CRTC of the device is
active after it. A commit after which no CRTC is active is accepted, so
that atomic_remove_fb() can turn the CRTC of a removed framebuffer off
after its first attempt is refused, and so that the driver can unload. A
modeset commit that is accepted makes the saved state stale;
amdgpu_dm_commit_streams() releases it, and the next reset saves the
current state. A client that drives two displays, or that removes a
framebuffer from an overlay or cursor plane, still gets the WARN from
drm_framebuffer_remove() while the reset has failed. The flag is cleared
when dm_resume() restores the displays after a reset, and at a full
resume (S3), which restores them from the atomic state and releases a
saved state that is left.

A commit that passed the check before the reset failed is not stopped by
it: if it waits for dc_lock, it runs once the lock is released. Its page
flip can then time out. A modeset, and a commit that adds, replaces or
removes a plane (see below), program DC while the hardware is not
resumed; a modeset also releases the saved state.

A client that flips every frame normally has such a commit waiting when
the reset fails. DC cannot apply its plane updates, because the stream
is not in the hardware state, and it asserts when asked to, so
amdgpu_dm_commit_planes() does not make the DC call. The commit still
unpins the previous framebuffer. The saved state shares its stream and
plane states with the commit, and its plane address is still that of the
previous framebuffer, so the next successful reset would scan out memory
that is no longer pinned. With dc_lock held, amdgpu_dm_commit_planes()
now calls amdgpu_dm_update_saved_planes(), which writes the new
framebuffer address into the saved plane state. The native cursor is
written into the stream itself (dc_stream_set_cursor_attributes() and
dc_stream_set_cursor_position()), which the saved state shares, so a
flip that carries the cursor plane keeps the saved state as well: the
cursor update is not counted as a stream update for this check. If the
commit changes more than that (a plane or scaling info update, a stream
update such as color management, ABM or VRR info packets, or a plane
that leaves the CRTC or loses its framebuffer), the saved state is
released instead, as after a modeset, and the displays stay off after
the next successful reset until a modeset. For the native cursor, the
loss of its framebuffer releases the saved state only when the same
commit also updates a plane of the CRTC. A commit that only hides the
cursor keeps the saved state: the disable is written in place into the
stream that the saved state shares. The addresses are not refreshed in
dm_resume() from the atomic state: in a reset, dm_resume() runs without
the modeset locks and cannot read the plane states safely.

The connector loop of amdgpu_dm_atomic_commit_tail() now looks up the
stream status with dc_lock held, so a commit that waited there does not
use the status of a DC state that has been freed. When the stream has no
status after a failed reset, the loop skips the DC call and keeps a new
HDR metadata packet in the stream, so that the next good reset restores
it. If the saved state was released and a later reset succeeds, a client
that kept running flips on a stream that is not in the DC state, and DC
asserts once; a connector property commit in that state warns each time.

A commit that adds, replaces or removes a plane carries DM state (on DCE
and on DCN before 3.2 every commit that allows a modeset replaces its
planes), so amdgpu_dm_commit_streams() commits its streams again on the
hardware that was not resumed, as for a modeset. If DC accepts them, the
stream has a status again, amdgpu_dm_update_saved_planes() returns
early, and the next dm_suspend() for a reset saves the current state
instead of the kept one. The saved state is released by the helper only
if DC refuses the streams. Which of the two happens on hardware that was
not resumed has not been confirmed.

The ISM work stays disabled while the display block is not running:
amdgpu_dm_ism_disable() and amdgpu_dm_ism_enable() now keep a flag
(dm->ism_disabled) and do nothing when the state would not change, so
the second dm_suspend() of a failed reset does not disable it twice. The
two error exits of dm_suspend() enable it again only if that call
disabled it. Before, each of these exits left one disable count behind.

dm_resume() can also run in a reset without a completed dm_suspend() for
that reset: when dm_suspend() fails, the unwind in
amdgpu_device_ip_suspend_phase1() calls it before the ASIC reset if an
earlier failed reset left the display suspended. It now returns -EINVAL
without touching the hardware. Without the check it would restore the
displays from the saved state before the ASIC reset and unlock a mutex
that is not held. With no saved state it would also pass NULL to
link_enc_cfg_copy(). The unwind only logs the error. The display block
is not marked as resumed, so the next recovery suspends it again,
reusing a saved state that is kept, and its resume restores the
displays.

When dm_suspend() fails in a recovery while an earlier failed reset left
the display block suspended, the ASIC reset still runs (an error of
amdgpu_device_pre_asic_reset() does not stop it), and
amdgpu_device_ip_resume_phase3() calls dm_resume() again afterwards. It
returns -EINVAL, and the recovery fails with it even if every other
block came back. The displays stay off until a recovery in which
dm_suspend() succeeds.

dm_resume() for a suspend that is not a reset now releases a saved state
that a failed reset left, with dc_lock held, and clears
display_reset_failed.

With the lock released, a later recovery of the failed device reaches
amdgpu_device_ip_suspend_phase2(). The hw_fini callbacks of GFX and GMC
then call amdgpu_irq_put() for interrupt references that
amdgpu_device_ip_late_init() did not take again, because the failed
recovery did not reach late_init. amdgpu_irq_put() warns and returns
-EINVAL without changing the count. The imbalance is not new, but the
WARNING was not reachable before this change, because the recovery
blocked in dm_suspend() first.

At unload, the display block of a failed reset is still suspended, so
hw_fini and amdgpu_dm_fini() are skipped. dm_sw_fini() releases the
saved state and the DMUB service. The DC instance, the display
workqueues, the HDCP state, the DMUB and boot-time CRC buffers and the
display IRQ and HPD state are not released: they are leaked. Before this
change, unload blocked on dc_lock instead.

Testing: on one machine, a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with
an RX 5700 XT (Navi 10), on amd-staging-drm-next at commit e7b61e848adb
("drm/amdgpu: clear ring backup pointer on init failure"), built as
7.2.0, and as a backport to RHEL 9 (5.14.0-741.29.1.el9_9), with this
series and with subsets of it (the VRAM clear patch always together with
the patch that keeps user work off a failed device). The results below
are from an earlier version of that patch. The tests that run through
the code changed since then were repeated once with the series on each
kernel (see that patch), with the same results for this patch; the
counts below do not include these runs. Test-only patches injected the
failures. For the real failure, a test-only patch skipped the per-ring
reset after a VCN job timeout, so the full MODE2 reset ran and failed on
the hardware (vcn_dec_0 ring test, -110).

The backport kernel has no ISM. In the display tests the iGPU's HDMI
connector was forced on with a 1080p EDID through debugfs (no monitor
attached), and a test-only patch failed the recovery after the IP
resume, before the display resume.

 - Without this patch, a later recovery blocked in dm_suspend() and the
   hung-task check, set to panic for the tests (hung_task_panic=1),
   panicked the machine (6 of 6 runs on amd-staging, 4 of 4 on RHEL);
   with it, in none (10 and 8 runs), and a new client's modeset was
   rejected.
 - A client doing page flips (modetest): the recovery returned -110 and
   dc_lock was released once. The DC call of the flip that waited for
   dc_lock was skipped. After the next successful recovery, the same
   client was scanned out again at 1920x1080, from the framebuffer of
   the flip that had waited (6 runs on amd-staging, each with a
   different subset of the series that contains this patch; 1 run on
   RHEL).
 - When that client was killed while the reset had failed, it closed in
   0.1 s on amd-staging and in 20.7 s on RHEL, with two rejected commits
   and no WARN from drm_framebuffer_remove(). A new client then set the
   mode and was scanned out at 1920x1080.
 - A client that carries the native cursor plane in every flip commit:
   after the next successful recovery, the plane address and the cursor
   were those of the flip that had waited (same runs).

None of the display client runs showed a DC assertion or a hung task.
After the real failure and a suspend to RAM, the display came back on
RHEL (1920x1080, 6 of 6 runs with this patch, the patch that keeps user
work off a failed device and the scheduler restart). On amd-staging the
VCN failed its ring test again at the resume, every later recovery
failed, and the display stayed off (6 of 6 runs).

With a test-only stand-in for the PCI core on the RX 5700 XT (see the
patch that keeps user work off a failed device), the failure path of
amdgpu_pci_slot_reset() released dc_lock on both kernels.

Not shown: a commit that waited for dc_lock and runs dc_commit_streams()
after the release. A test on amd-staging with overlay, plane replacement
and modeset commits did not produce one, so that path, and the release
of the saved state by amdgpu_dm_update_saved_planes(), were not tested.
The change to the connector loop and the ISM changes were not tested
either. The recovery after a failed one prints the amdgpu_irq_put()
WARNINGs described above.

The mode2 reset handlers (sienna_cichlid, smu_v13_0_10) do not suspend
or resume the display. After a failed full reset, a later successful
mode2 recovery leaves the displays off until a full resume or a later
successful full reset.

Fixes: cdaae8371aa9 ("drm/amd/display: Handle GPU reset for DC block")
Cc: Harry Wentland <harry.wentland@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  21 ++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 350 ++++++++++++++++--
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  34 ++
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |   9 +
 4 files changed, 389 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7e5068d1b..9d7f27093 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5842,6 +5842,25 @@ static void amdgpu_device_clear_asic_reset_res(struct list_head *device_list,
 	}
 }
 
+/*
+ * dm_suspend() takes dc_lock for a GPU reset and dm_resume() releases it. A
+ * recovery can end without dm_resume(): a failed recovery that returns before
+ * it, or a failed slot reset in the PCI error recovery. The next recovery and
+ * every display commit on the device would then block on dc_lock. Release it.
+ * Does nothing when dm_resume() has released it.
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
@@ -5986,6 +6005,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 reset_unlock:
 	if (r)
 		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
+	amdgpu_device_display_reset_failed(&device_list);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
@@ -6558,6 +6578,7 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 			list_for_each_entry(tmp_adev, &device_list, reset_list)
 				amdgpu_device_unset_mp1_state(tmp_adev);
 		}
+		amdgpu_device_display_reset_failed(&device_list);
 		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 		adev->pcie_reset_ctx.reset_prepared = false;
 	}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a1..8ee583f8e 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -1063,6 +1063,15 @@ static void amdgpu_dm_fini(struct amdgpu_device *adev)
 
 	amdgpu_dm_irq_fini(adev);
 
+	/*
+	 * Released here before dc_destroy() if a failed GPU reset left one
+	 * (see dm_sw_fini()). Normally already NULL.
+	 */
+	if (adev->dm.cached_dc_state) {
+		dc_state_release(adev->dm.cached_dc_state);
+		adev->dm.cached_dc_state = NULL;
+	}
+
 	/* DC Destroy TODO: Replace destroy DAL */
 	if (adev->dm.dc)
 		dc_destroy(&adev->dm.dc);
@@ -1225,6 +1234,16 @@ STATIC_IFN_KUNIT int dm_sw_fini(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_device *adev = ip_block->adev;
 	struct dal_allocation *da;
 
+	/*
+	 * Saved by a GPU reset that failed before dm_resume(). hw_fini, and
+	 * with it amdgpu_dm_fini(), is skipped for a block left suspended, so
+	 * the state is still here and DC was not destroyed.
+	 */
+	if (adev->dm.cached_dc_state) {
+		dc_state_release(adev->dm.cached_dc_state);
+		adev->dm.cached_dc_state = NULL;
+	}
+
 	list_for_each_entry(da, &adev->dm.da_list, list) {
 		if (adev->dm.bb_from_dmub == (void *) da->cpu_ptr) {
 			amdgpu_bo_free_kernel(&da->bo, &da->gpu_addr, &da->cpu_ptr);
@@ -1730,8 +1749,18 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_display_manager *dm = &adev->dm;
 
 	if (amdgpu_in_reset(adev)) {
+		bool saved_now = false;
+		/* A failed reset leaves the ISM work disabled */
+		bool ism_disabled_here = !dm->ism_disabled;
 		enum dc_status res;
 
+		/*
+		 * A retry of the same reset (hive, -EAGAIN): this device was
+		 * suspended and still holds dc_lock. Its state is saved.
+		 */
+		if (dm->dc_lock_held_for_reset)
+			return 0;
+
 		/* Quiesce ISM workers before taking dc_lock (workers take
 		 * dc_lock themselves; syncing under it would deadlock).
 		 */
@@ -1742,21 +1771,42 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 		amdgpu_dm_ism_force_full_power(dm);
 		dc_allow_idle_optimizations(adev->dm.dc, false);
 
-		dm->cached_dc_state = dc_state_create_copy(dm->dc->current_state);
-		if (!dm->cached_dc_state) {
-			drm_err(adev_to_drm(adev),
-				"Failed to allocate cached DC state during suspend\n");
-			mutex_unlock(&dm->dc_lock);
-			return -ENOMEM;
+		/*
+		 * A failed GPU reset keeps the state saved here, and the
+		 * hardware state is left with no streams. Reuse the saved state
+		 * so that the next successful reset restores the displays.
+		 * Its interrupts were already disabled.
+		 */
+		if (dm->cached_dc_state && dm->dc->current_state->stream_count) {
+			dc_state_release(dm->cached_dc_state);
+			dm->cached_dc_state = NULL;
 		}
 
-		dm_gpureset_toggle_interrupts(adev, dm->cached_dc_state, false);
+		if (!dm->cached_dc_state) {
+			saved_now = true;
+			dm->cached_dc_state = dc_state_create_copy(dm->dc->current_state);
+			if (!dm->cached_dc_state) {
+				drm_err(adev_to_drm(adev),
+					"Failed to allocate cached DC state during suspend\n");
+				if (ism_disabled_here)
+					amdgpu_dm_ism_enable(dm);
+				mutex_unlock(&dm->dc_lock);
+				return -ENOMEM;
+			}
+
+			dm_gpureset_toggle_interrupts(adev, dm->cached_dc_state, false);
+		}
 
 		res = amdgpu_dm_commit_zero_streams(dm->dc);
 		if (res != DC_OK) {
 			drm_err(adev_to_drm(adev), "Failed to commit zero streams: %d\n", res);
-			dc_state_release(dm->cached_dc_state);
-			dm->cached_dc_state = NULL;
+			/* Keep a state saved by an earlier failed reset */
+			if (saved_now) {
+				dc_state_release(dm->cached_dc_state);
+				dm->cached_dc_state = NULL;
+			}
+			if (ism_disabled_here)
+				amdgpu_dm_ism_enable(dm);
 			mutex_unlock(&dm->dc_lock);
 			return -EINVAL;
 		}
@@ -1765,6 +1815,8 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 
 		amdgpu_dm_hpd_rx_irq_work_suspend(dm);
 
+		dm->dc_lock_held_for_reset = true;
+
 		return 0;
 	}
 
@@ -1803,6 +1855,47 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 	return 0;
 }
 
+/**
+ * amdgpu_dm_reset_failed - release dc_lock after a failed GPU reset
+ *
+ * @adev: amdgpu_device pointer
+ *
+ * dm_suspend() takes dc_lock and saves the DC state for a GPU reset.
+ * dm_resume() restores the state and releases dc_lock. If the reset fails
+ * before dm_resume() runs, dc_lock stays held, and the next GPU reset and
+ * every display commit on the device block on it.
+ *
+ * Release dc_lock without accessing the hardware. The saved DC state is kept:
+ * the next GPU reset reuses it in dm_suspend(), and when that reset succeeds,
+ * dm_resume() restores the displays. Until then the displays stay off, the
+ * ISM work stays disabled, and atomic_check rejects commits that leave a
+ * CRTC active, so that the displays cannot change behind the saved state.
+ *
+ * Called from the GPU recovery code before the reset domain is unlocked, on
+ * the thread that ran dm_suspend(). Does nothing when dm_suspend() did not
+ * take dc_lock for the reset, or when dm_resume() has already released it.
+ */
+void amdgpu_dm_reset_failed(struct amdgpu_device *adev)
+{
+	struct amdgpu_display_manager *dm = &adev->dm;
+
+	if (!dm->dc_lock_held_for_reset)
+		return;
+
+	lockdep_assert_held(&dm->dc_lock);
+
+	drm_warn(adev_to_drm(adev),
+		 "display not resumed after the GPU reset, releasing the display lock\n");
+
+	/*
+	 * The ISM work stays disabled: the display block is not running, and
+	 * the work would be armed again by commits. dm_resume() enables it.
+	 */
+	WRITE_ONCE(dm->display_reset_failed, true);
+	dm->dc_lock_held_for_reset = false;
+	mutex_unlock(&dm->dc_lock);
+}
+
 void amdgpu_dm_emulated_link_detect(struct dc_link *link)
 {
 	struct dc_sink_init_data sink_init_data = { 0 };
@@ -2020,6 +2113,20 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 	int i, r, j;
 	struct dc_commit_streams_params commit_params = {};
 
+	/*
+	 * In a GPU reset, dm_resume() can run without a completed dm_suspend()
+	 * for that reset: the unwind of a failed suspend calls it before the
+	 * ASIC reset when the display was left suspended by an earlier failed
+	 * reset. dc_lock is not held for this reset, so the displays cannot be
+	 * restored yet. A state saved by the earlier reset, if one is kept,
+	 * stays for the next successful reset. Return an error, so that the
+	 * block is not marked as resumed and that reset suspends and restores it.
+	 */
+	if (amdgpu_in_reset(adev) && !dm->dc_lock_held_for_reset) {
+		drm_warn(ddev, "display not suspended for this GPU reset, not resuming it\n");
+		return -EINVAL;
+	}
+
 	if (dm->dc->caps.ips_support) {
 		if (!amdgpu_in_reset(adev))
 			mutex_lock(&dm->dc_lock);
@@ -2057,8 +2164,12 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 		r = dm_dmub_hw_init(adev);
 		if (r) {
 			drm_err(adev_to_drm(adev), "DMUB interface failed to initialize: status=%d\n", r);
-			dc_state_release(dm->cached_dc_state);
-			dm->cached_dc_state = NULL;
+			/*
+			 * Keep the saved state for the next reset, see
+			 * dm_suspend(), and the ISM work disabled.
+			 */
+			WRITE_ONCE(dm->display_reset_failed, true);
+			dm->dc_lock_held_for_reset = false;
 			mutex_unlock(&dm->dc_lock);
 			return r;
 		}
@@ -2097,6 +2208,8 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 
 		amdgpu_dm_irq_resume_late(adev);
 
+		WRITE_ONCE(dm->display_reset_failed, false);
+		dm->dc_lock_held_for_reset = false;
 		mutex_unlock(&dm->dc_lock);
 
 		/* set the backlight after a reset */
@@ -2107,6 +2220,18 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 
 		return 0;
 	}
+	/*
+	 * A state saved by a failed GPU reset is stale after a full resume,
+	 * which restores the displays from the atomic state.
+	 */
+	scoped_guard(mutex, &dm->dc_lock) {
+		if (dm->cached_dc_state) {
+			dc_state_release(dm->cached_dc_state);
+			dm->cached_dc_state = NULL;
+		}
+		WRITE_ONCE(dm->display_reset_failed, false);
+	}
+
 	/* Recreate dc_state - DC invalidates it when setting power state to S3. */
 	dc_state_release(dm_state->context);
 	dm_state->context = dc_state_create(dm->dc, NULL);
@@ -4030,6 +4155,84 @@ static void dm_release_self_refresh(struct amdgpu_display_manager *dm,
 		amdgpu_dm_replay_set_event(dm, stream, false, replay_event_hw_programming, false);
 }
 
+/*
+ * A commit that passed atomic_check before a GPU reset failed can run after
+ * amdgpu_dm_reset_failed() released dc_lock. DC does not apply its plane
+ * updates: the stream is not in the hardware state. The DC state saved for the
+ * next reset shares its stream and plane states with the commit, but the plane
+ * address there is still that of the previous framebuffer, which the commit
+ * unpins. Write the new address into the saved plane state, so that the next
+ * successful reset scans out the framebuffer of the atomic state. A native
+ * cursor that stays on the CRTC is written into the stream, which the saved
+ * state shares, and needs nothing here. A commit that adds, replaces or
+ * removes a plane carries DM state: amdgpu_dm_commit_streams() has committed
+ * its streams to the hardware that was not resumed. If DC accepted them, the
+ * stream has a status, nothing is done here, and the next reset saves the
+ * current state. If DC refused them, or if the commit changes more than the
+ * address of planes in the saved state in another way, the saved state is
+ * stale: release it, as amdgpu_dm_release_stale_dc_state() does for a
+ * modeset.
+ */
+static void amdgpu_dm_update_saved_planes(struct amdgpu_display_manager *dm,
+					  struct drm_atomic_commit *state,
+					  struct drm_crtc *pcrtc,
+					  struct dc_stream_state *stream,
+					  struct dc_surface_update *updates,
+					  int count, bool other_updates)
+{
+	struct drm_plane_state *old_plane_state, *new_plane_state;
+	struct dc_state *saved = dm->cached_dc_state;
+	struct dc_stream_status *status = NULL;
+	struct drm_plane *plane;
+	int i, j;
+
+	lockdep_assert_held(&dm->dc_lock);
+
+	if (!dm->display_reset_failed || !saved || dc_stream_get_status(stream))
+		return;
+
+	if (other_updates)
+		goto stale;
+
+	for (i = 0; i < saved->stream_count; i++) {
+		if (saved->streams[i] == stream) {
+			status = &saved->stream_status[i];
+			break;
+		}
+	}
+	if (!status)
+		goto stale;
+
+	/* A plane that leaves the CRTC would stay in the saved state */
+	for_each_oldnew_plane_in_state(state, plane, old_plane_state,
+				       new_plane_state, i) {
+		if (old_plane_state->crtc == pcrtc && old_plane_state->fb &&
+		    (new_plane_state->crtc != pcrtc || !new_plane_state->fb))
+			goto stale;
+	}
+
+	for (i = 0; i < count; i++) {
+		if (updates[i].plane_info || updates[i].scaling_info)
+			goto stale;
+
+		for (j = 0; j < status->plane_count; j++)
+			if (status->plane_states[j] == updates[i].surface)
+				break;
+		if (j == status->plane_count)
+			goto stale;
+	}
+
+	for (i = 0; i < count; i++)
+		if (updates[i].flip_addr)
+			updates[i].surface->address = updates[i].flip_addr->address;
+
+	return;
+
+stale:
+	dc_state_release(dm->cached_dc_state);
+	dm->cached_dc_state = NULL;
+}
+
 static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 				    struct drm_device *dev,
 				    struct amdgpu_display_manager *dm,
@@ -4058,7 +4261,9 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 	bool dirty_rects_changed = false;
 	bool updated_planes_and_streams = false;
 	bool stream_update_needed = false;
+	bool cursor_stream_update = false;
 	struct dm_sr_hold sr_hold = {};
+	struct dc_stream_update *stream_update;
 	struct {
 		struct dc_surface_update surface_updates[MAX_SURFACES];
 		struct dc_plane_info plane_infos[MAX_SURFACES];
@@ -4118,7 +4323,7 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 				cursor_update = true;
 				if (amdgpu_ip_version(dm->adev, DCE_HWIP, 0) != 0) {
 					amdgpu_dm_update_cursor(plane, old_plane_state, &bundle->stream_update);
-					stream_update_needed = true;
+					cursor_stream_update = true;
 				}
 			}
 
@@ -4407,6 +4612,18 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);
 		}
 		mutex_lock(&dm->dc_lock);
+		stream_update = stream_update_needed || cursor_stream_update ?
+				&bundle->stream_update : NULL;
+		/*
+		 * The native cursor is written into the stream itself, which
+		 * the saved state shares, so a cursor update does not make the
+		 * saved state stale.
+		 */
+		amdgpu_dm_update_saved_planes(dm, state, pcrtc,
+					      acrtc_state->stream,
+					      bundle->surface_updates,
+					      planes_count,
+					      stream_update_needed);
 		/*
 		 * Tearing (immediate) flips cannot work with panel self-refresh
 		 * features. The event is cleared by
@@ -4423,11 +4640,13 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			dc_exit_ips_for_hw_access(dm->dc);
 			sr_hold = dm_hold_self_refresh(dm, acrtc_state->stream);
 		}
-		update_planes_and_stream_adapter(dm->dc,
-					 planes_count,
-					 acrtc_state->stream,
-					 stream_update_needed ? &bundle->stream_update : NULL,
-					 bundle->surface_updates);
+		if (!dm->display_reset_failed ||
+		    dc_stream_get_status(acrtc_state->stream))
+			update_planes_and_stream_adapter(dm->dc,
+							 planes_count,
+							 acrtc_state->stream,
+							 stream_update,
+							 bundle->surface_updates);
 		dm_release_self_refresh(dm, acrtc_state->stream, sr_hold);
 		updated_planes_and_streams = true;
 
@@ -4883,6 +5102,34 @@ STATIC_IFN_KUNIT void amdgpu_dm_mod_power_setup_streams(struct drm_atomic_commit
 }
 EXPORT_IF_KUNIT(amdgpu_dm_mod_power_setup_streams);
 
+/*
+ * A failed GPU reset keeps the saved DC state for the next reset (see
+ * dm_suspend()). A modeset since then makes it stale: release it, so that the
+ * next reset saves the current state instead. Called with dc_lock held, in the
+ * same critical section as the commit, so that a reset which saves the state
+ * and fails cannot run between the two.
+ */
+static void amdgpu_dm_release_stale_dc_state(struct amdgpu_display_manager *dm,
+					     struct drm_atomic_commit *state)
+{
+	struct drm_crtc_state *new_crtc_state;
+	struct drm_crtc *crtc;
+	int i;
+
+	lockdep_assert_held(&dm->dc_lock);
+
+	if (!dm->cached_dc_state)
+		return;
+
+	for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
+		if (drm_atomic_crtc_needs_modeset(new_crtc_state)) {
+			dc_state_release(dm->cached_dc_state);
+			dm->cached_dc_state = NULL;
+			return;
+		}
+	}
+}
+
 static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
 					struct dc_state *dc_state)
 {
@@ -5046,6 +5293,7 @@ static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
 
 	dm_enable_per_frame_crtc_master_sync(dc_state);
 	mutex_lock(&dm->dc_lock);
+	amdgpu_dm_release_stale_dc_state(dm, state);
 	dc_exit_ips_for_hw_access(dm->dc);
 	WARN_ON(!dc_commit_streams(dm->dc, &params));
 
@@ -5568,13 +5816,6 @@ static void amdgpu_dm_atomic_commit_tail(struct drm_atomic_commit *state)
 			stream_update.hdr_static_metadata = &hdr_packet;
 		}
 
-		status = dc_stream_get_status(dm_new_crtc_state->stream);
-
-		if (WARN_ON(!status))
-			continue;
-
-		WARN_ON(!status->plane_count);
-
 		/*
 		 * TODO: DC refuses to perform stream updates without a dc_surface_update.
 		 * Here we create an empty update on each plane.
@@ -5583,13 +5824,39 @@ static void amdgpu_dm_atomic_commit_tail(struct drm_atomic_commit *state)
 		dummy_updates = kzalloc(sizeof(struct dc_surface_update) * MAX_SURFACES, GFP_KERNEL);
 		if (!dummy_updates)
 			continue;
+
+		mutex_lock(&dm->dc_lock);
+
+		/*
+		 * The status is part of the DC state, which only changes with
+		 * dc_lock held. After a failed reset the stream is not in it.
+		 */
+		status = dc_stream_get_status(dm_new_crtc_state->stream);
+		if (!status) {
+			WARN_ON(!dm->display_reset_failed);
+
+			/*
+			 * The other changes are already in the stream. Keep the
+			 * HDR packet there too, for the restore after the next
+			 * good reset.
+			 */
+			if (hdr_changed)
+				dm_new_crtc_state->stream->hdr_static_metadata =
+					hdr_packet;
+
+			mutex_unlock(&dm->dc_lock);
+			kfree(dummy_updates);
+			continue;
+		}
+
+		WARN_ON(!status->plane_count);
+
 		for (j = 0; j < status->plane_count; j++)
 			dummy_updates[j].surface = status->plane_states[j];
 
 		sort(dummy_updates, status->plane_count,
 		     sizeof(*dummy_updates), dm_plane_layer_index_cmp, NULL);
 
-		mutex_lock(&dm->dc_lock);
 		dc_exit_ips_for_hw_access(dm->dc);
 		if (abm_changed)
 			sr_hold = dm_hold_self_refresh(dm, dm_new_crtc_state->stream);
@@ -6602,6 +6869,39 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_check(struct drm_device *dev,
 		goto fail;
 	}
 
+	/*
+	 * A GPU reset failed before the displays were restored: the DC state
+	 * saved for the next reset must stay the state of the displays. Reject
+	 * a commit after which a CRTC of the commit is active. A commit that
+	 * allows a modeset is also rejected when any CRTC of the device is
+	 * active after it. A commit after which no CRTC is active is accepted.
+	 * -EINVAL lets atomic_remove_fb() retry with the CRTC turned off.
+	 */
+	if (READ_ONCE(adev->dm.display_reset_failed)) {
+		bool active = false;
+
+		if (state->allow_modeset) {
+			drm_for_each_crtc(crtc, dev) {
+				new_crtc_state = drm_atomic_get_crtc_state(state, crtc);
+				if (IS_ERR(new_crtc_state)) {
+					ret = PTR_ERR(new_crtc_state);
+					goto fail;
+				}
+				active |= new_crtc_state->active;
+			}
+		} else {
+			for_each_new_crtc_in_state(state, crtc, new_crtc_state, i)
+				active |= new_crtc_state->active;
+		}
+
+		if (active) {
+			drm_dbg_atomic(dev,
+				       "display not resumed after a GPU reset, commit rejected\n");
+			ret = -EINVAL;
+			goto fail;
+		}
+	}
+
 	/* Check connector changes */
 	for_each_oldnew_connector_in_state(state, connector, old_con_state, new_con_state, i) {
 		struct dm_connector_state *dm_old_con_state = to_dm_connector_state(old_con_state);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc..acafa5805 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -664,6 +664,38 @@ struct amdgpu_display_manager {
 	struct drm_atomic_commit *cached_state;
 	struct dc_state *cached_dc_state;
 
+	/**
+	 * @dc_lock_held_for_reset:
+	 *
+	 * Set by dm_suspend() when it returns with @dc_lock held for a GPU
+	 * reset, cleared by dm_resume() or amdgpu_dm_reset_failed() before
+	 * they release @dc_lock.
+	 */
+	bool dc_lock_held_for_reset;
+
+	/**
+	 * @display_reset_failed:
+	 *
+	 * Set when a GPU reset failed before dm_resume() restored the
+	 * displays: by amdgpu_dm_reset_failed(), or by dm_resume() when the
+	 * DMUB interface fails to initialize. Cleared by dm_resume() when it
+	 * restores the displays after a reset, and by a full resume (S3)
+	 * before it restores them from the atomic state. While it is set,
+	 * amdgpu_dm_atomic_check() rejects commits that leave a CRTC active,
+	 * so that the display state does not change behind the DC state
+	 * saved for the next reset.
+	 */
+	bool display_reset_failed;
+
+	/**
+	 * @ism_disabled:
+	 *
+	 * The ISM delayed work is disabled. Kept disabled while
+	 * @display_reset_failed is set, so that no work is armed on a display
+	 * block that is not running.
+	 */
+	bool ism_disabled;
+
 	struct dm_compressor_info compressor;
 
 	const struct firmware *fw_dmcu;
@@ -1181,6 +1213,8 @@ struct dm_connector_state {
 
 void amdgpu_dm_trigger_timing_sync(struct drm_device *dev);
 
+void amdgpu_dm_reset_failed(struct amdgpu_device *adev);
+
 /* 3D LUT max size is 17x17x17 (4913 entries) */
 #define MAX_COLOR_3DLUT_SIZE 17
 #define MAX_COLOR_3DLUT_BITDEPTH 12
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
index 593f370d3..51cba946d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
@@ -590,6 +590,11 @@ void amdgpu_dm_ism_disable(struct amdgpu_display_manager *dm)
 	 */
 	lockdep_assert_not_held(&dm->dc_lock);
 
+	/* A failed GPU reset leaves the work disabled: do not disable it twice */
+	if (dm->ism_disabled)
+		return;
+	dm->ism_disabled = true;
+
 	drm_for_each_crtc(crtc, dm->ddev) {
 		acrtc = to_amdgpu_crtc(crtc);
 		ism = &acrtc->ism;
@@ -650,6 +655,10 @@ void amdgpu_dm_ism_enable(struct amdgpu_display_manager *dm)
 	struct amdgpu_crtc *acrtc;
 	struct amdgpu_dm_ism *ism;
 
+	if (!dm->ism_disabled)
+		return;
+	dm->ism_disabled = false;
+
 	drm_for_each_crtc(crtc, dm->ddev) {
 		acrtc = to_amdgpu_crtc(crtc);
 		ism = &acrtc->ism;
-- 
2.52.1

