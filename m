Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ADA606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuXQWjhh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F37E910E6CF;
	Sun, 20 Dec 2026 11:04:33 +0000 (UTC)
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com
 [209.85.222.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2866910F099
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:49 +0000 (UTC)
Received: by mail-qk1-f178.google.com with SMTP id
 af79cd13be357-94c91e29ebaso298698785a.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625368; x=1798230168; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lN0IJGeOSfp6WqPl4/OgWWFGokAzy6S8Ffp0eYwVHWA=;
 b=KuXQWjhh6E3Fj0b4W5RmbLKgnyROR1V1okyWmoQkjcqb0+MruTsgxoUZ8VoYJcLPhl
 lhw7/yEU5usMA7zs3YGHyzDJQpJebeSdx3dBax6wsIbCe0lzOmxqhluqQssybeaj1BCS
 920rWrFRp845qIVwOAD/EREa/JpIiU/Ei31GNoTyT9Me1L52JgPEMMlQ8vBM+vLCeZjn
 WZvdvy8anF0tShmlf8B0huDr1zRNHmkDPF2ycMg2qLikHm6mCiF/iJaRxPkG1Hz8HBw+
 YmUsfcHH3UFg9Jg7tPx02nYQYNKa49J8XuXEqzxYNK/+BbAuf0SeklvTQyv3ljpq5pDN
 RrhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625368; x=1798230168;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lN0IJGeOSfp6WqPl4/OgWWFGokAzy6S8Ffp0eYwVHWA=;
 b=MVwScGGMCCsbkFppqIbk0dfG/A69LQxmeFnaCWa9u9E4d73fEY2TD+Y21WewbvuZVz
 pOqlB9kbTBSqs4blHYgU7LjY/0v7Epo/1dJ2i/zfxLTLrdEd9sfvOawcIiFuXpbpto7l
 8/NM87Pl0nNJaR3Bkklhq7nF7PvNnv8Dg7Oc1FocsyV26RuGXWjgk0Dwlln5RwEfLR3k
 sZ8TF1BQ0GLd3r0VF2HJZB6ih3YCvWAPmb/suMVIfNVQLxpdVb/6YXJtw4KMMQPjhySR
 iIfz5ZWbuoQ8S+tBPjRmQ6cY0qryfpxOkPLXtVWF34z+BTnFbIMHn/Be95uTYDqzoYuM
 RJtg==
X-Forwarded-Encrypted: i=1;
 AL+hErGj9ubQcdb62eeztuI7G2Pl7zG3tep85g1L1fEhW48YZD0670+hcUWE/Af76IV9pgPNaa9a5HZ6@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFeNm2EIZP0CeOjs5UF/c0L/LPvnONW37X+koFzQ1gj56JjJSjM
 o38RKjHXIiifBoIdl+DbAF/V2dowWNaAXk59sJWmyOLv4OaPTCC0fb5W
X-Gm-Gg: AZFdTZdTB0UePJPUFrVWa55eduDFd14SgGO9tbdaGzOAVCTAvQOmZDHLNJSAqfeX0L8
 MNtPgXOf4FPWDBsLddGX3qYzx3PCNy1U+/FFtTBoE/jIyFBtS+Q4mm3vIz92B51fErqU80K4g81
 KGIeYrgEBGKeC2P/sgcWbBHjuSRLS65obRffX/aXSwrGrSDZAjoikfflUpXEk3nlG1bAOEtb5/n
 uvrNNzuzZZhkvJlqcCtp1miH6uRfgNwW8xRpckdtPbrhHp3RT3zmGD2dPs9OrTOEUGZointlO0x
 V65HynqWQ67f10EUwHFiMyHYDHL3szf8DfDb/n5zYLknM+qMw3iOUmdQmuK3L7Q7I1uFu2nPBm/
 BhSBOMJEVUfKLn9NHdSQPU00/ynaOT1Ajwi07OZfoJ6aL6IdFTamk0DR1p/A7G76LFA+tW0L/iO
 5WxxV0iGubCysTiQYCxVLcv0iFInIy8JeD/TsfniHKYh4U6dRMx/sU/reLXIU6XfAg1rAuKi2Ac
 z99rpEUMXnjR1V/nvkS84h1QE5GKHcZx+amZmRmR+YA6+pr0n9jebWEqImmqbs8TbHceKlaOYOO
 cY4EWJVZv6X5ZwkXvFy62cxEJQkHvIwBrE7AOsO9kr6pCtU1e6GNQ1U1/l/EOL2fypPhL9pRPMR
 Q5I+fG3AKFDuDhpGUKfqPAVW3S5gcnplbInadGvwYDumBxbPfCH2fr6w+ZuGFvOSyvrSRqA==
X-Received: by 2002:a05:620a:444d:b0:93e:dc30:6acc with SMTP id
 af79cd13be357-94f0f7fba31mr1197840285a.11.1797625367921; 
 Fri, 18 Dec 2026 12:22:47 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:47 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 2/5] drm/amdgpu: release the display lock when a GPU
 recovery fails
Date: Fri, 18 Dec 2026 16:22:29 -0400
Message-ID: <20261218202232.1584120-3-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:27 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a GPU recovery, amdgpu_device_ip_suspend_phase1() calls
dm_suspend(), which disables the ISM work, takes dm->dc_lock, saves the
DC state in dm->cached_dc_state and commits a state with no streams.
dm_resume() restores the saved state, enables the ISM work again and
releases the lock. It runs from amdgpu_device_ip_resume_phase3(), which
amdgpu_device_reinit_after_reset() calls after phase 2.

If the recovery fails earlier, dm_resume() does not run and dc_lock stays
held. For example, if an IP block fails to resume in
amdgpu_device_ip_resume_phase2(), the recovery goes to its out label and
then to reset_unlock. The PCI error recovery leaves the lock held in the
same way when amdgpu_pci_slot_reset() fails. The next recovery of the
device then blocks in dm_suspend(), and display commits on the device
wait for the lock as well.

dm_suspend() now sets dm->dc_lock_held_for_reset when it returns with
dc_lock held for a reset. dm_resume() clears it before it unlocks. On the
failure path of amdgpu_device_gpu_recover() and of amdgpu_pci_slot_reset(),
before the reset lock is released, the new amdgpu_dm_reset_failed()
enables the ISM work again, clears the flag and releases dc_lock, without
accessing the hardware. The release runs on the thread that took the
lock. At reset_unlock it is called for every outcome: it does nothing
unless the flag is set, so a successful recovery is not changed.

The ISM work is also enabled again on the two error exits of dm_suspend()
and on the DMUB initialization failure in dm_resume(). Before, each of
these exits left one disable count behind, and the ISM work did not run
again until the driver was reloaded.

The saved DC state is kept. The hardware state of a failed reset has no
streams, so the next dm_suspend() for a reset reuses the saved state
instead of copying the empty one. When that reset succeeds, dm_resume()
commits the saved streams and the displays come back. A modeset on the
device after the failure (a display turned off, on, or set to another
mode) makes the saved state stale: amdgpu_dm_commit_streams() releases
it, in the dc_lock section that commits the new streams, so that a reset
which saves the state and fails cannot run between the two. The next
reset then saves the current state instead. A failed zero-stream commit
in dm_suspend() and a DMUB initialization failure in dm_resume() keep a
state that an earlier failed reset saved. A full resume (S3) restores
the displays from the atomic state and releases a saved state that is
left. At unload, the display block of a failed reset is still suspended,
so hw_fini and amdgpu_dm_fini() are skipped; dm_sw_fini() releases the
state then.

dm_resume() can also run in a reset without a completed dm_suspend() for
that reset: when dm_suspend() fails, the unwind in
amdgpu_device_ip_suspend_phase1() calls it before the ASIC reset if an
earlier failed reset left the display suspended. It now returns -EINVAL
without touching the hardware. Without the check it would pass a NULL
saved state to link_enc_cfg_copy() and unlock a mutex that is not held.
The unwind only logs the error. The display block is not marked as
resumed, so the suspend of the next recovery saves the state again and
its resume restores the displays. If the ASIC reset of that recovery
worked, the -EINVAL from phase 3 still fails the recovery, and the
device then rejects user work (patch 4) for a display-only problem.

Until a later reset succeeds, the displays of the failed device stay off.
Display commits on it are not rejected: they run against hardware that
was not resumed (DMUB not initialized, display interrupts disabled).
Page flips time out after the flip_done timeout instead of blocking. A
commit that updates a stream which is no longer in the DC state can
trigger the WARN_ON(!status) in amdgpu_dm_atomic_commit_tail() and DC
asserts. A modeset can program the display hardware that was not
resumed.

With the lock released, a later recovery of the failed device reaches
amdgpu_device_ip_suspend_phase2(). The hw_fini callbacks of GFX and GMC
then call amdgpu_irq_put() for interrupt references that
amdgpu_device_ip_late_init() did not take again, because the failed
recovery did not reach late_init. amdgpu_irq_put() warns and returns
-EINVAL without changing the count. The imbalance is not new, but the
WARNING was not reachable before this change, because the recovery
blocked in dm_suspend() first.

Testing: the series was tested as a backport to RHEL 9
(5.14.0-741.29.1.el9_9), not on mainline or amd-staging, on a Ryzen 5
7600X (Raphael iGPU, VCN 3.1.2) with a 1080p HDMI display on the iGPU,
single runs, display checked visually. A test-only patch failed the
reinitialization after phase 2, before the display resume:

 - The recovery returned -110, dc_lock was released once and the
   display went dark. The next successful recovery brought the same
   picture back for the same KMS client, without a new modeset.
 - A modeset to 1280x1024 while failed left the display dark. The next
   successful recovery showed the new mode, not the saved state.
 - A KMS client (1280x1024) closed while failed: the next successful
   recovery did not restore its mode; the 1920 wide fbcon was shown.
 - Three successful recoveries without a failure restored the picture
   each time.

With a real MODE2 failure (a test-only patch skipped the per-ring reset;
vcn_dec_0 ring test, -110), a recovery through debugfs returned -110
within 1 s. After a suspend to RAM and resume, the display came back.

While the device was failed, closing a page-flipping KMS client took
25-35 s (three runs), closing one with a static mode 3 s, and DMCUB
logged diagnostic errors. The recovery after a failed one printed the
amdgpu_irq_put() WARNINGs described above.

The backport kernel has no ISM, so the ISM changes were not tested. The
PCI error recovery path was not tested.

The mode2 reset handlers (sienna_cichlid, smu_v13_0_10) do not suspend
or resume the display. After a failed full reset, a later successful
mode2 recovery leaves the displays off until a full resume.

Fixes: cdaae8371aa9 ("drm/amd/display: Handle GPU reset for DC block")
Cc: Harry Wentland <harry.wentland@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  21 +++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 150 ++++++++++++++++--
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 ++
 3 files changed, 171 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index bd755f7d2..ca9be154f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5841,6 +5841,25 @@ static void amdgpu_device_clear_asic_reset_res(struct list_head *device_list,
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
@@ -5985,6 +6004,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 reset_unlock:
 	if (r)
 		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
+	amdgpu_device_display_reset_failed(&device_list);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
@@ -6543,6 +6563,7 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 			list_for_each_entry(tmp_adev, &device_list, reset_list)
 				amdgpu_device_unset_mp1_state(tmp_adev);
 		}
+		amdgpu_device_display_reset_failed(&device_list);
 		amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 		adev->pcie_reset_ctx.reset_prepared = false;
 	}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a1..fd34f0453 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -1063,6 +1063,12 @@ static void amdgpu_dm_fini(struct amdgpu_device *adev)
 
 	amdgpu_dm_irq_fini(adev);
 
+	/* Normally released by dm_resume(); see also dm_sw_fini() */
+	if (adev->dm.cached_dc_state) {
+		dc_state_release(adev->dm.cached_dc_state);
+		adev->dm.cached_dc_state = NULL;
+	}
+
 	/* DC Destroy TODO: Replace destroy DAL */
 	if (adev->dm.dc)
 		dc_destroy(&adev->dm.dc);
@@ -1225,6 +1231,16 @@ STATIC_IFN_KUNIT int dm_sw_fini(struct amdgpu_ip_block *ip_block)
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
@@ -1730,6 +1746,7 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 	struct amdgpu_display_manager *dm = &adev->dm;
 
 	if (amdgpu_in_reset(adev)) {
+		bool saved_now = false;
 		enum dc_status res;
 
 		/* Quiesce ISM workers before taking dc_lock (workers take
@@ -1742,21 +1759,40 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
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
+				amdgpu_dm_ism_enable(dm);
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
+			amdgpu_dm_ism_enable(dm);
 			mutex_unlock(&dm->dc_lock);
 			return -EINVAL;
 		}
@@ -1765,6 +1801,8 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
 
 		amdgpu_dm_hpd_rx_irq_work_suspend(dm);
 
+		dm->dc_lock_held_for_reset = true;
+
 		return 0;
 	}
 
@@ -1803,6 +1841,43 @@ static int dm_suspend(struct amdgpu_ip_block *ip_block)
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
+ * dm_resume() restores the displays. Until then the displays stay off.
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
+	/* Undo amdgpu_dm_ism_disable() in dm_suspend(), as dm_resume() does */
+	amdgpu_dm_ism_enable(dm);
+
+	dm->dc_lock_held_for_reset = false;
+	mutex_unlock(&dm->dc_lock);
+}
+
 void amdgpu_dm_emulated_link_detect(struct dc_link *link)
 {
 	struct dc_sink_init_data sink_init_data = { 0 };
@@ -2020,6 +2095,19 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 	int i, r, j;
 	struct dc_commit_streams_params commit_params = {};
 
+	/*
+	 * In a GPU reset, dm_resume() can run without a completed dm_suspend()
+	 * for that reset: the unwind of a failed suspend calls it before the
+	 * ASIC reset when the display was left suspended by an earlier failed
+	 * reset. dc_lock is not held and nothing was saved, so there is nothing
+	 * to restore yet. Return an error, so that the block is not marked as
+	 * resumed and the next successful reset suspends and restores it.
+	 */
+	if (amdgpu_in_reset(adev) && !dm->dc_lock_held_for_reset) {
+		drm_warn(ddev, "display not suspended for this GPU reset, not resuming it\n");
+		return -EINVAL;
+	}
+
 	if (dm->dc->caps.ips_support) {
 		if (!amdgpu_in_reset(adev))
 			mutex_lock(&dm->dc_lock);
@@ -2057,8 +2145,9 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 		r = dm_dmub_hw_init(adev);
 		if (r) {
 			drm_err(adev_to_drm(adev), "DMUB interface failed to initialize: status=%d\n", r);
-			dc_state_release(dm->cached_dc_state);
-			dm->cached_dc_state = NULL;
+			/* Keep the saved state for the next reset, see dm_suspend() */
+			amdgpu_dm_ism_enable(dm);
+			dm->dc_lock_held_for_reset = false;
 			mutex_unlock(&dm->dc_lock);
 			return r;
 		}
@@ -2097,6 +2186,7 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 
 		amdgpu_dm_irq_resume_late(adev);
 
+		dm->dc_lock_held_for_reset = false;
 		mutex_unlock(&dm->dc_lock);
 
 		/* set the backlight after a reset */
@@ -2107,6 +2197,15 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
 
 		return 0;
 	}
+	/*
+	 * A state saved by a failed GPU reset is stale after a full resume,
+	 * which restores the displays from the atomic state.
+	 */
+	if (dm->cached_dc_state) {
+		dc_state_release(dm->cached_dc_state);
+		dm->cached_dc_state = NULL;
+	}
+
 	/* Recreate dc_state - DC invalidates it when setting power state to S3. */
 	dc_state_release(dm_state->context);
 	dm_state->context = dc_state_create(dm->dc, NULL);
@@ -4883,6 +4982,34 @@ STATIC_IFN_KUNIT void amdgpu_dm_mod_power_setup_streams(struct drm_atomic_commit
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
@@ -5046,6 +5173,7 @@ static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
 
 	dm_enable_per_frame_crtc_master_sync(dc_state);
 	mutex_lock(&dm->dc_lock);
+	amdgpu_dm_release_stale_dc_state(dm, state);
 	dc_exit_ips_for_hw_access(dm->dc);
 	WARN_ON(!dc_commit_streams(dm->dc, &params));
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc..2555a6f80 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -664,6 +664,15 @@ struct amdgpu_display_manager {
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
 	struct dm_compressor_info compressor;
 
 	const struct firmware *fw_dmcu;
@@ -1181,6 +1190,8 @@ struct dm_connector_state {
 
 void amdgpu_dm_trigger_timing_sync(struct drm_device *dev);
 
+void amdgpu_dm_reset_failed(struct amdgpu_device *adev);
+
 /* 3D LUT max size is 17x17x17 (4913 entries) */
 #define MAX_COLOR_3DLUT_SIZE 17
 #define MAX_COLOR_3DLUT_BITDEPTH 12
-- 
2.52.1

