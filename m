Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685DE606A693
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRlsGdxq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66BEF10E905;
	Fri,  1 Jan 2027 00:00:30 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09A8D10E908
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:00:25 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-5625a37a618so10661151cf.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761624; x=1799366424; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nN46rpHIUTyPlOMWiFW+U284KYd+KdQCGDvFiy1qBXk=;
 b=hRlsGdxq6wS751GAE54vqbjWZJLFeeCuh0/SodGAt4XOwGhcks24XqcD0I/Ya8LPwu
 JrF+2XXlXFSf6JGwVWfjL7ddmjbmUlF1rkctRXb4YdFDZyu36Q0UeIjg8/VchBT0f0Zy
 vLsxlGI4GlV3WBVjwy8uVucSxqkk9mT2Odw4DVVN8YP0u7V5vI8DWifAl69kQmmHsgrI
 om1i+XGYwv8z1eGLy24rHZzWWOBDoFxt804MI39mZMcXbAGZw+Ae90MDFVIsOkQrkKQm
 eLVZANaEYQxYDfh+hkkeEtVvc8UYAJXatl+8upa1fqtlz6OGOCUC3Q73nEnbOtfXd9+M
 qqXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761624; x=1799366424;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nN46rpHIUTyPlOMWiFW+U284KYd+KdQCGDvFiy1qBXk=;
 b=y3pw0Hj/pYOC9d+PmsIrRXp7LND0w8UkEvg17POzSAqZDcEqQAzWMXawFrHIuGemZW
 7NitNQisW1RJb8MVjfvjvb/sqLuM9iqAL5UnnaFswidZZlJzVcZLwyLOvE6gegHG3/V3
 srYVzfCF0PBifYsYyJqv42qnZeZ1oYhc0xw3Bn9eQx44ZmarN2ruAPAgdohjFF/Meukz
 ooN8zxBCJKmO+Qv47JBxE5SQXoViV3hAv+1Q28Lz2WbXKugEE59G4a4fcEOSIbW/78x3
 VLxWV7835tV8O3PUxhrz1j47SXw4QoosibTY1MzD9Hqq+2Kj1gVOfdirzEhjTtmPMyJf
 aFXw==
X-Forwarded-Encrypted: i=1;
 AL+hErEzX0bjA7FTIFrdupXmjrKmU9uOWasLeKIosDaF3Y9633Dgy/sPWdl3jEVZPl8ISepgfbUziNEn@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH0lRknZzsqOihfy1OavyhShSGjiKOLp1ffYHMvAJQGbYIIWT8I
 KWddej8xLRQkwntnIXBmakrQvaWPUMSagwjnoE/sJZh2k73XE6B/Ocewlkozu1h8T7+GUQ==
X-Gm-Gg: AZFdTZf5heGdc2oNGtVU/57ReF+Jza0YSFdSafqaI19R08T1/0jTXJqSZgFpYzZOL70
 avhsJ5hnxyQaXEc3bTNWTCx7JeoPFsld0p2u8nYbj14Q2/G5WGCRNhCqCKWCqd2s6NvyL7BTnt7
 jw6ZsxGs+CyEb1CwjrdmAJ8OJWkT42gZJOsicu27EptpnFaO/aTc3hNUFMiHe9CWurhn3Fntz1k
 VUlFEoqawc7ZAmRWy55EHK+vdwEwXJabQYUvVZ/xdawpfVxfaKvq6GsygimCIGMC1nWt4pgayqm
 IV447D5DsRDJzE9IHC0x4QoxS4uIGySYmzt3WKWqSCK1prIHx2JHhu3RsKWntRZOeT8YcGLBfL3
 cYYnhImE92QBu44mvaroHmFuRFelI5E7oPTwdF5sVBQ+qUbVtfFALUYVuVsLBoDoVIMpWSH3+fL
 mXU4Ne+HyMDpZoilK0h0r9QO58emc9yfh4kqBoZoYshSOYQmxFG/zwyDraUNVG10Mg40tZKIMtZ
 XS7KUWXWHnBBiDt3L2dERQTcwcxWp4lWIUGrtFCG8vms8juSFLCs8Mgv8x8jM0692QgYM5VkDG4
 YCyY4nK6xqf56PGgj3Q3ThV1PkPYB7g/jcMp+9oFbpZ1f7m03ZAOHlIX/3thNDtytR5IRA+Krgt
 ywje6HOlo3SbqYQnhhMvRM7jpYEIF5VNu98bEyhv37MtuD49xtB3A59r1z53vHV/dwXXcdw==
X-Received: by 2002:a05:622a:4d0:b0:560:83fa:fbbc with SMTP id
 d75a77b69052e-5608f45b369mr482268201cf.30.1798761623673; 
 Thu, 31 Dec 2026 16:00:23 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68193fsm305529521cf.24.2026.12.31.16.00.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:00:23 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v3 4/5] drm/amdgpu: restart the schedulers of a failed GPU
 recovery
Date: Thu, 31 Dec 2026 20:00:15 -0400
Message-ID: <20270101000016.2000279-5-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_halt_activities() stops the scheduler of every ready ring
with drm_sched_wqueue_stop() before the reset.
amdgpu_device_sched_resume() starts them again. When the ASIC reset or
the reinitialization fails, amdgpu_device_gpu_recover() goes to
reset_unlock and amdgpu_device_sched_resume() does not run, so the
schedulers stay stopped.

The fences of the jobs that were queued on these schedulers then never
signal, and processes that wait for them do not return. The finished
jobs of a stopped scheduler are not freed, and drm_sched_job_timedout()
puts the timed-out job back on the pending list, so the timeout fires
again for a job that the reset already completed.

On the failure path, start the schedulers that the recovery stopped. The
previous patch stores the failure in reset_res first, so user jobs
complete with -ECANCELED instead of running. Kernel jobs run on rings
that are ready. On a ring that is not ready, amdgpu_ib_schedule()
rejects every job, and the fence signals with an error. For the rings
that serve TTM buffer moves and clears (mman.buffer_funcs_scheds) or VM
page table updates (vm_manager.vm_pte_scheds), that would let TTM and
the VM code take memory operations that never ran as done: stale VRAM
handed out as cleared, or pages freed while page table entries still
point at them. These rings are not started while they are not ready (see
below for the suspend and the resume), and their jobs stay pending until
a recovery makes the ring ready again. All other rings that are not
ready are started, for example VCN, JPEG, GFX, compute, UVD, VCE, and
the SDMA gfx ring on ASICs with a page queue. Their user jobs complete
with -ECANCELED. Their kernel jobs, such as the cleaner shader and the
UVD and VCE destroy messages, complete with an error from
amdgpu_ib_schedule(); the error stays on the UVD or VCE kernel entity,
as after any reset that cancels such a job. None of these rings is in
the buffer move or page table lists, so no TTM or VM operation is
affected. On an SR-IOV VF the failed recovery does not restart the
schedulers, as before, and sched_stopped_for_reset (below) is not set.

The barrier before the restart orders the reset_res store before the
write of pause_submit in drm_sched_wqueue_start(). A run_job work item
queued on another CPU by drm_sched_wakeup(), which reads pause_submit
before it calls queue_work(), then also sees the store.

A failed reset can leave a ring not ready, for example after a failed
ring test. Such a ring is skipped by the stop and start loops of the
next recovery. A new flag, sched_stopped_for_reset, marks the rings that
the recovery stopped. The halt and resume of later recoveries also stop
and start rings that keep the flag. The flag is cleared when a recovery
or the teardown starts a ring that is ready, and when a suspend that
fails or the end of a system resume finds the ring ready. Without it, a
ring whose test failed in one recovery would stay stopped after the next
one, even if that one succeeds, and on the next failure it would not be
stopped before the reset. Rings that a per-ring or engine reset left
stopped and not ready are not flagged and are not changed, also when the
full recovery that the failed ring reset escalates to fails; their
schedulers stay stopped until a recovery makes the ring ready. On these
rings, and on the buffer move and page table rings that are kept
stopped, the timeout of a job that the failed reset completed still
fires again every timeout period and logs "not resetting" until a
recovery or the teardown frees the job.

The jobs of a ring that is kept stopped are never freed while the ring
stays stopped, and a teardown that waits for them (the unbind and the
suspend, see the previous patch) would wait for ever. Once the fences
are force-completed there, amdgpu_device_complete_failed_work() starts
these schedulers with the others, so that drm_sched_fini() can free the
jobs. It clears the flag only on a ring that is ready; a ring that is
not ready keeps it, so that the next recovery stops it again.

A suspend that fails or is aborted, and the end of a system resume
(amdgpu_device_complete()), stop these schedulers again while the ring
is still not ready (amdgpu_device_settle_kept_rings()). Their jobs then
stay pending: they are neither run nor completed with an error, so TTM
and the VM code do not take a buffer move, clear or page table update as
done. A process that waits for such a job waits until a recovery makes
the ring ready, the device is unbound, or a suspend that reaches prepare
completes the jobs. A system suspend can be aborted with -EBUSY by the
freezer while such a waiter is uninterruptible. The jobs that are
submitted during a resume, before its end, are rejected with an error as
before, because the resume must run its own jobs first. A runtime resume
does not stop these schedulers again. A system sleep that the device
spends runtime suspended does not settle them either, and neither does a
system sleep while vga_switcheroo has switched the device off:
amdgpu_device_settle_kept_rings() skips the settle for both. The
scheduler that the runtime suspend started then stays started, and when
the runtime resume makes the ring ready, its jobs run. The end of a
vga_switcheroo switch-on settles the kept rings as the end of a system
resume does, unless the device is runtime suspended then: it starts the
scheduler of a ring that the resume made ready, also one that a failed
amdgpu_device_suspend_hw() of the switch-off had stopped again, and
stops a kept ring that is still not ready. A client without PX power
control (apple-gmux) can use BACO runtime PM, and the switch-on does not
runtime resume it. If it was runtime suspended while switched off, the
settle is skipped, as for a system sleep: a ring that the switch-off
stopped stays stopped until a recovery, an unbind or the next prepare,
and a kept ring that is still not ready stays started, as after a
runtime resume. This is from the code only and was not confirmed on
hardware. The settle of the switch-on takes reset_domain->sem with
vgasr_mutex held, in the order that the switch-off already uses through
amdgpu_device_complete_failed_work() in amdgpu_device_prepare() and
amdgpu_device_suspend(). The settle is skipped while a PCI error
recovery holds the reset lock, for the reason given in the previous
patch for the completion.

Note for backports: this patch depends on the previous one, which keeps
user work off the failed device. Without it, the restarted schedulers
would run user jobs on hardware that was not recovered.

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

5.14 stops the schedulers with drm_sched_stop(), so the backport
restarts with drm_sched_start(sched, -ENODEV) and keeps stop and start
paired per ring. On a ring kept stopped, the jobs that were on the
hardware stay pending there instead of being force-completed.

 - Real failure: on RHEL the program that hit the failure exited within
   48 s with this patch (8 of 8 runs) and was stuck without it (4 of
   4). On amd-staging it exited in every run, with and without this
   patch, because the scheduler there force-completes the fences, so
   that effect was not shown there. With the previous patch and this
   one, a new encode was rejected with -ENODEV; with the previous patch
   and without this one, it hung (both kernels).
 - Kept rings, on the iGPU, with sdma0 marked not ready by a test-only
   patch at an injected failure (8 runs on each kernel): the failed
   recovery left the sdma0 scheduler stopped. At a suspend that failed
   in prepare, the completion started it and the settle stopped it
   again; a suspend that failed in suspend and a suspend to RAM after
   which sdma0 was still not ready also ended with it stopped, and no
   sdma0 job ran after that. A suspend to RAM that made sdma0 ready
   started it, and its jobs ran.
 - Runtime PM of the RX 5700 XT (BACO), on RHEL only: after a failed
   recovery with sdma0 marked not ready, the runtime suspend ran the
   completion, which started sdma0. A system suspend that failed in
   prepare while the device was runtime suspended skipped the settle,
   and after the runtime resume the jobs on sdma0 ran. A second failure
   on the active device, followed by a failed prepare, stopped sdma0
   again, and the next recovery succeeded. On amd-staging the device
   did not runtime suspend after the failed recovery (see the previous
   patch), so this was not tested there.

Not tested: the force completion of jobs that were on the hardware of a
kept ring, the skipped settle during a PCI error recovery,
vga_switcheroo (no client on this machine), a ring that really failed
its ring test (the test-only patch marks a ring not ready after its test
passed), and lockdep.

Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
Cc: Christian König <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Philipp Stanner <phasta@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 161 ++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  13 ++
 2 files changed, 169 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index bc5167ba3..1737b72f1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -188,6 +188,7 @@ struct amdgpu_init_level amdgpu_init_minimal_xgmi = {
 static int amdgpu_device_ip_resume_phase1(struct amdgpu_device *adev);
 static int amdgpu_device_ip_resume_phase2(struct amdgpu_device *adev);
 static int amdgpu_device_ip_resume_phase3(struct amdgpu_device *adev);
+static void amdgpu_device_settle_kept_rings(struct amdgpu_device *adev);
 
 static void amdgpu_device_load_switch_state(struct amdgpu_device *adev);
 
@@ -1696,6 +1697,8 @@ static void amdgpu_switcheroo_set_state(struct pci_dev *pdev,
 		amdgpu_device_resume(dev, true);
 
 		dev->switch_power_state = DRM_SWITCH_POWER_ON;
+		/* As at the end of a system resume, see amdgpu_device_complete() */
+		amdgpu_device_settle_kept_rings(drm_to_adev(dev));
 	} else {
 		dev_info(&pdev->dev, "switched off\n");
 		dev->switch_power_state = DRM_SWITCH_POWER_CHANGING;
@@ -4422,8 +4425,20 @@ void amdgpu_device_complete_failed_work(struct amdgpu_device *adev)
 			amdgpu_fence_driver_force_completion(ring, NULL);
 	}
 
-	for_each_set_bit(i, stopped, AMDGPU_MAX_RINGS)
+	/*
+	 * The schedulers that the failed recovery kept stopped start with the
+	 * others: their jobs would never be freed (see
+	 * amdgpu_ring.sched_stopped_for_reset).
+	 */
+	for_each_set_bit(i, stopped, AMDGPU_MAX_RINGS) {
 		drm_sched_wqueue_start(&adev->rings[i]->sched);
+		/*
+		 * A ring that is not ready is stopped again by the next
+		 * recovery.
+		 */
+		if (amdgpu_ring_sched_ready(adev->rings[i]))
+			adev->rings[i]->sched_stopped_for_reset = false;
+	}
 
 	up_write(&adev->reset_domain->sem);
 }
@@ -4682,6 +4697,7 @@ int amdgpu_device_prepare(struct drm_device *dev)
 
 fail:
 	/* The device keeps running, the kernel jobs must run again */
+	amdgpu_device_settle_kept_rings(adev);
 	WRITE_ONCE(adev->cancel_kernel_jobs, false);
 	return r;
 }
@@ -4699,6 +4715,7 @@ void amdgpu_device_complete(struct drm_device *dev)
 	struct amdgpu_device *adev = drm_to_adev(dev);
 	int i;
 
+	amdgpu_device_settle_kept_rings(adev);
 	WRITE_ONCE(adev->cancel_kernel_jobs, false);
 
 	for (i = 0; i < adev->num_ip_blocks; i++) {
@@ -4883,9 +4900,11 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
 	amdgpu_device_complete_failed_work(adev);
 
 	r = amdgpu_device_suspend_hw(dev, notify_clients);
-	if (r)
+	if (r) {
 		/* The device keeps running, the kernel jobs must run again */
+		amdgpu_device_settle_kept_rings(adev);
 		WRITE_ONCE(adev->cancel_kernel_jobs, false);
+	}
 
 	return r;
 }
@@ -5767,6 +5786,94 @@ static void amdgpu_device_recovery_put_reset_lock(struct amdgpu_device *adev,
 	amdgpu_device_unlock_reset_domain(tmp_adev->reset_domain);
 }
 
+/*
+ * The schedulers that a GPU recovery stops and starts again: those of ready
+ * rings, and those that an earlier recovery stopped while the ring is not
+ * ready (see amdgpu_ring.sched_stopped_for_reset).
+ */
+static bool amdgpu_device_ring_sched_for_reset(struct amdgpu_ring *ring)
+{
+	if (amdgpu_ring_sched_ready(ring))
+		return true;
+
+	return ring && !ring->no_scheduler && ring->sched_stopped_for_reset;
+}
+
+/*
+ * A ring that is not ready and that serves TTM buffer moves and clears or VM
+ * page table updates stays stopped. amdgpu_ib_schedule() rejects its jobs, so
+ * their fences would signal with an error, and TTM and the VM code would take
+ * a move, clear or page table update that never ran as done. Its jobs stay
+ * pending until a recovery makes the ring ready again.
+ */
+static bool amdgpu_device_ring_keep_stopped(struct amdgpu_ring *ring)
+{
+	struct amdgpu_device *adev = ring->adev;
+	unsigned int i;
+
+	if (amdgpu_ring_sched_ready(ring))
+		return false;
+
+	for (i = 0; i < adev->mman.num_buffer_funcs_scheds; i++)
+		if (adev->mman.buffer_funcs_scheds[i] == &ring->sched)
+			return true;
+
+	for (i = 0; i < adev->vm_manager.vm_pte_num_scheds; i++)
+		if (adev->vm_manager.vm_pte_scheds[i] == &ring->sched)
+			return true;
+
+	return false;
+}
+
+/*
+ * After a failed recovery, amdgpu_device_complete_failed_work() also
+ * starts the schedulers that amdgpu_device_ring_keep_stopped() keeps
+ * stopped, so that a suspend can complete their jobs. When the suspend
+ * fails or is aborted, at the end of a system resume and at the end of a
+ * vga_switcheroo switch-on, stop them again while the ring is not ready,
+ * and start a ring that is ready by now and clear its flag. A runtime
+ * resume does not call this: it would take reset_domain->sem in every
+ * context that resumes the device.
+ */
+static void amdgpu_device_settle_kept_rings(struct amdgpu_device *adev)
+{
+	int i;
+
+	/*
+	 * A runtime suspended device is not settled. The runtime suspend
+	 * started its kept schedulers, and the runtime resume does not
+	 * stop them again. A device that vga_switcheroo has switched off
+	 * is not settled either: its prepare and suspend started them, and
+	 * the switch-on settles them, unless the device is runtime
+	 * suspended then. While a PCI error recovery holds the reset lock,
+	 * the schedulers are its own, and waiting for the lock with
+	 * device_lock held would block it for ever, see
+	 * amdgpu_device_complete_failed_work().
+	 */
+	if (!atomic_read(&adev->reset_domain->reset_res) ||
+	    adev_to_drm(adev)->switch_power_state == DRM_SWITCH_POWER_OFF ||
+	    pm_runtime_suspended(adev->dev) ||
+	    READ_ONCE(adev->pcie_reset_ctx.reset_prepared))
+		return;
+
+	down_write(&adev->reset_domain->sem);
+	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+		struct amdgpu_ring *ring = adev->rings[i];
+
+		if (!ring || ring->no_scheduler ||
+		    !ring->sched_stopped_for_reset)
+			continue;
+
+		if (amdgpu_ring_sched_ready(ring)) {
+			drm_sched_wqueue_start(&ring->sched);
+			ring->sched_stopped_for_reset = false;
+		} else if (amdgpu_device_ring_keep_stopped(ring)) {
+			drm_sched_wqueue_stop(&ring->sched);
+		}
+	}
+	up_write(&adev->reset_domain->sem);
+}
+
 static void amdgpu_device_halt_activities(struct amdgpu_device *adev,
 					  struct amdgpu_job *job,
 					  struct amdgpu_reset_context *reset_context,
@@ -5782,10 +5889,11 @@ static void amdgpu_device_halt_activities(struct amdgpu_device *adev,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
-			if (!amdgpu_ring_sched_ready(ring))
+			if (!amdgpu_device_ring_sched_for_reset(ring))
 				continue;
 
 			drm_sched_wqueue_stop(&ring->sched);
+			ring->sched_stopped_for_reset = !amdgpu_sriov_vf(tmp_adev);
 
 			if (need_emergency_restart)
 				amdgpu_job_stop_all_jobs_on_sched(&ring->sched);
@@ -5946,10 +6054,13 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
 			struct amdgpu_ring *ring = tmp_adev->rings[i];
 
-			if (!amdgpu_ring_sched_ready(ring))
+			if (!amdgpu_device_ring_sched_for_reset(ring) ||
+			    amdgpu_device_ring_keep_stopped(ring))
 				continue;
 
 			drm_sched_wqueue_start(&ring->sched);
+			if (amdgpu_ring_sched_ready(ring))
+				ring->sched_stopped_for_reset = false;
 		}
 
 		if (!drm_drv_uses_atomic_modeset(adev_to_drm(tmp_adev)) && !job_signaled)
@@ -6011,6 +6122,43 @@ static void amdgpu_device_display_reset_failed(struct list_head *device_list)
 #endif
 }
 
+/*
+ * A failed recovery returns without restarting the schedulers that
+ * amdgpu_device_halt_activities() stopped. Jobs queued on them never run and
+ * their fences never signal, so processes waiting on them do not return.
+ * Finished jobs are not freed, and the timed-out job that
+ * drm_sched_job_timedout() puts back on the pending list keeps the timeout
+ * armed. Start the stopped schedulers again, including those whose ring is
+ * no longer ready, except the memory management rings that
+ * amdgpu_device_ring_keep_stopped() keeps stopped. The caller has stored the
+ * failure in reset_res, so amdgpu_job_run() does not run user jobs on the
+ * device.
+ */
+static void amdgpu_device_sched_reset_failed(struct list_head *device_list)
+{
+	struct amdgpu_device *tmp_adev = NULL;
+	int i;
+
+	/* Order the reset_res store, see amdgpu_device_sched_resume() */
+	smp_wmb();
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+			struct amdgpu_ring *ring = tmp_adev->rings[i];
+
+			if (!ring || ring->no_scheduler ||
+			    !ring->sched_stopped_for_reset ||
+			    amdgpu_device_ring_keep_stopped(ring))
+				continue;
+
+			drm_sched_wqueue_start(&ring->sched);
+			/* A ring that is not ready is stopped again by the next recovery */
+			if (amdgpu_ring_sched_ready(ring))
+				ring->sched_stopped_for_reset = false;
+		}
+	}
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -6295,8 +6443,11 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (!amdgpu_sriov_vf(adev) &&
 	    (r || !(job_signaled || need_emergency_restart)))
 		atomic_set(&adev->reset_domain->reset_res, r);
-	if (r)
+	if (r) {
 		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
+		if (!amdgpu_sriov_vf(adev))
+			amdgpu_device_sched_reset_failed(&device_list);
+	}
 	/* The device list is protected by the reset lock, released below */
 	if (r && !amdgpu_sriov_vf(adev))
 		amdgpu_device_wedged_collect(&device_list, &wedged);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 6224a9f94..7e343b94e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -312,6 +312,19 @@ struct amdgpu_ring {
 	uint32_t		*ring_backup;
 	unsigned int		ring_backup_entries_to_copy;
 	bool			reemit;
+	/*
+	 * Set when amdgpu_device_halt_activities() stops the scheduler
+	 * of a ring for a GPU recovery. Cleared when a recovery,
+	 * successful or not, or amdgpu_device_complete_failed_work()
+	 * starts the scheduler while the ring is ready, and by
+	 * amdgpu_device_settle_kept_rings() when the ring is ready.
+	 * While it is set on a ring that is not ready, later recoveries
+	 * stop the scheduler again and start it unless
+	 * amdgpu_device_ring_keep_stopped() applies. Never set on an
+	 * SR-IOV VF, whose failed recoveries do not restart the
+	 * schedulers.
+	 */
+	bool			sched_stopped_for_reset;
 	struct amdgpu_fence	*guilty_fence;
 	unsigned		rptr_offs;
 	u64			rptr_gpu_addr;
-- 
2.52.1

