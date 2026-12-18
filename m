Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FDB606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkLrDlwi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4273F10E7B2;
	Sun, 20 Dec 2026 11:04:42 +0000 (UTC)
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com
 [209.85.222.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3952410E470
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:47 +0000 (UTC)
Received: by mail-qk1-f174.google.com with SMTP id
 af79cd13be357-94caa6bc4d1so316607685a.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625366; x=1798230166; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EWtUFvsZVoSJnnfdIioq7mweFVtgrvdG4W/Rw1c1kvc=;
 b=BkLrDlwiSxopZycWx6538DbuGwWOw6384753ee58vYxjN4I/dYuksihhrU8Vwo279v
 jlPVW0+zlMgq9wIntNjcjPLduVEGs6OKjyp0YyX6GflCQlBq0keyBpB8WmFlj4hgSWYs
 Do5Rial3ta7HetpFVCn6YdqKN/Y470WRIyr+yNQTouWJbEZyLcUGeS1QLIRwJDV04jF4
 3AWi/p17NHvbqQ3c0PHgXWRuNIqgY6s+RHUixFkW6QDKqwAgqG3sMKPOlvHX6880nB0E
 S+V2ZZVpEtbSj+5Ny6jcrqYTz5iGeaR0GOf9UfGTMj+wcN49LSjcapyw35+ETY+YIheS
 Z+qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625366; x=1798230166;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EWtUFvsZVoSJnnfdIioq7mweFVtgrvdG4W/Rw1c1kvc=;
 b=uGUyQY9zvWxywUR849KcnHHdV7QSAH/MqK1MGTO1ewajtUp9fYv8YJyx8keMiLvUwY
 T8PcSeTwiPY6szretv3nSHwdPkVYXsPFm+zCR0uy67NdmRRj+LitETvG+NnHGZx71DJe
 olvS9rqPAxdNRCHdQQh1DGPCSnyoTFauClByuhZodZCrgBVhVariNPZfKkoBoBqoWWWR
 f8taadUTvB8L/30C7y1N/OsLe8fGvYcp5SmCV9ZvdcO62cNWS/w1SFRsE7vQI8VLgFue
 3gF7V30dYgYC8cJI0hzfjUbES/dhr/ixWFdOhIP87nMlV7YmjMaWUDJmPtwsJpt3yZWv
 Ffrg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTO3xGmy7N5ML0i1mBlL2akHCj3b0uWiNSOUSk7gWKYFjsrxg2zrpp6kupx5M1fM410BbdBzXm@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFSTazYH5hgtPZdGNqxjEx8ssjdXZUe6VqY9tjgsmctDKtFZTCv
 VFzxzAD7JJLCRn4Z5NR9jqV42yDqtUBFBm5bO9gtBINYY4sfBtmR+j6N
X-Gm-Gg: AZFdTZemnqpXkGSMHgKXD2QA9IoYbr+pPZvgDp+iFeNCGwlFDjM9wN3V+lrNhmhtY3t
 jIQjhZw2ZWor238dsY7u1MrGXzBYnZs0xjCPQAhYNFHX91FXsFq64zNQjmiTToURIwULFmsOhwT
 WB5r7OpGHe5Qmgo+I7cbWh1RnC37l0HWsE3rY+ZzL7UuapKZ3/EnGyiHbMny0ais6WUBHgyjIEG
 EM+UR2M3ckxUMTXiNCp7AenXfMNS6sAlP0YAZzKedAQ3NXnADUKCrbIdnAuEn8fBXFFv5G1teOu
 kWzVvhHpLo9fzecxuJ0zB08lbVRnTvu/GRtBJwSb3VyPNL0HrjGZpQihSiganotzam/iyf6eNak
 Ps/HAaP4NQdaDIKmpAkP99sU8fMPJyCH8P4SdkCT2+vLVhqtd7pRECR4YtKaDTyA8bo2+tPrCsB
 1L1EF7viMwX8JkZ6Vvgq2o32KHZhe3XcDp8OEiobEvYjh2+0FLkVFTtGKrOGGyCFMhxlSCQt/9n
 9OVtwS4Fl8doYiPFCPY/bm72puA4nmQ8m72x6A6YUEsYm5i46uGQnyIwvh4oGJXokP7jVx/XnSN
 bZ8X1lxh/uipo5/y5YT51FpXOFvCjSPqzzHhWOhgFlI5mpdwXKSFMGgN4cYZtgdfrW3bcl+cBDn
 QSiTD/9MRSCakcIwUH16XfcLvjjsrKzyUKdu9baobTQSGM8CRdRARMMyN/nqV/q96ql0QtjwLZF
 mVTJG1iiQt4MqUnFA=
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id
 af79cd13be357-94f11ff6c8emr1294102685a.23.1797625365816; 
 Fri, 18 Dec 2026 12:22:45 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:45 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 0/5] drm/amdgpu: fix the state left behind by a failed
 GPU recovery
Date: Fri, 18 Dec 2026 16:22:27 -0400
Message-ID: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series changes what amdgpu does after a GPU recovery fails. A failed
recovery leaves the following state in place:

 - asic_reset_res keeps the error of the failed reset, and the next
   successful recovery reports it as a failure.
 - dc_lock, taken by dm_suspend(), stays held when dm_resume() does not
   run. The next recovery and display commits on the device block on it.
 - The schedulers stopped for the recovery stay stopped. Queued jobs never
   run and their fences never signal, the timed-out job is never freed,
   and the job timeout fires again and starts a ring reset on the failed
   engine.

 1. Clear asic_reset_res on the failure path, and log it.
 2. Release dc_lock on the failure path, keep the saved display state for
    the next reset, and cover the PCI error recovery.
 3. Do not fail a recovery for an error before the ASIC reset, when the
    reset itself succeeds. Without this, patch 4 would reject user work
    on a device that works.
 4. Keep user work off a device whose last recovery failed: reject
    submissions, complete queued user jobs with -ENODEV, start no reset
    from a job timeout, send a wedged uevent. Kernel jobs still run.
 5. Restart the stopped schedulers on the failure path, except the
    memory management rings (TTM buffer functions, VM page table
    updates) that are not ready; those stay stopped.

Patch 5 depends on patch 4: without it, the restarted schedulers would
run user jobs on hardware that did not come back. Patch 5 carries the
Fixes tag of the refactor that removed the restart, but neither patch
applies to kernels up to v7.0 as is (see below).

Patch 2 carries Cc: trailers for the display maintainers, patches 4 and
5 for the scheduler maintainers.

Why not only drm_dev_wedged_event() after a failed recovery: the event
tells userspace that the device needs a rebind or a bus reset, but it
does not change the kernel side. The stopped schedulers, the held
dc_lock and the reset attempts from job timeouts stay. Patch 4 sends the
event with the rebind method, and for a dGPU also bus reset; an APU
gets no bus reset, because its bus is shared with other functions of
the SoC (audio, PSP/CCP, USB). The prerequisites in
Documentation/gpu/drm-uapi.rst are not all met: fences of kernel jobs
are not all signaled, kernel jobs still run, and only command
submission is rejected. This is on purpose: a later recovery can still
bring the device back. The series does not mark the device unplugged
(drm_dev_unplug()): that would also end the display and the buffer
object handling of the device, and a later recovery through debugfs
could no longer clear the state.

Changes since v1:

v1: https://lore.kernel.org/amd-gfx/20261216135849.1115262-1-aaron.p.dyck@gmail.com/
v1 received an automated review from sashiko-bot, which prompted most
of these changes.

 - Rebased onto amd-staging-drm-next: the restart uses
   drm_sched_wqueue_start(), because the recovery now stops the
   schedulers with drm_sched_wqueue_stop() and force-completes the
   hardware fences. v1 patch 3 is split into patches 4 and 5.
 - Patch 1: Fixes tag; the error report is shared with
   amdgpu_device_sched_resume().
 - Patch 2: the saved DC state is kept for the next reset and released
   when a modeset makes it stale, on a full resume and in dm_sw_fini().
   dm_resume() returns -EINVAL in a reset without a completed
   dm_suspend(). The ISM work is enabled again on every exit that skips
   dm_resume(). amdgpu_pci_slot_reset() releases the lock too. The retry
   deadlock reported on v1 is not reachable on this base, where
   dm_suspend() already unlocks when the zero-stream commit fails.
 - Patch 3: new.
 - Patch 4: only user jobs are skipped; kernel jobs run.
   amdgpu_cs_ioctl() returns -ENODEV, amdgpu_job_timedout() starts no
   reset, a wedged uevent is sent, and reset_res is stored before the
   reset lock is released.
 - Patch 5: a per-ring flag records the stopped schedulers; not-ready
   TTM and VM page table rings stay stopped; smp_wmb() before the
   restart.
 - Tested on hardware with a display on the iGPU (below). Link,
   Closes and Cc trailers added.

Testing:

Tested as a backport to RHEL 9 (5.14.0-741.29.1.el9_9), not on mainline
or amd-staging, on a Ryzen 5 7600X with the Raphael iGPU (VCN 3.1.2)
driving a 1080p HDMI display and an RX 5700 XT as second GPU. The
display was checked visually. The cases under "Results" ran once each;
the patch combinations at the end of this section ran three times each.

The backport differs where 5.14 requires it: the restart uses
drm_sched_start(sched, -ENODEV) with a guard that keeps stop and start
paired, jobs that were on the hardware of a ring kept stopped stay
pending instead of being force-completed, there is no ISM, and
amdgpu_job_timedout() sets DRM_GPU_SCHED_STAT_NO_HANG explicitly.

Two kinds of failure were used:
 - Injected: a test-only patch fails the reinitialization with
   -ETIMEDOUT after phase 2, before the display resume, optionally after
   marking vcn_dec_0 or sdma0 not ready.
 - Real: a test-only patch skips the per-ring reset after a VCN job
   timeout, and the full MODE2 reset then fails on the hardware
   (vcn_dec_0 ring test, -110).

Results (details in the patches):
 - Three successful recoveries: the picture came back each time.
 - Injected failure: dc_lock released once, display dark, command
   submission -ENODEV, one WEDGED=rebind uevent. The next successful
   recovery restored the same picture for the same KMS client, showed
   the new mode after a modeset while failed, and did not restore the
   mode of a client that closed while failed.
 - vcn_dec_0 not ready: decoding worked after the next successful
   recoveries. sdma0 not ready: no job ran on it or completed without
   running until a recovery succeeded.
 - Suspend error reported by a test-only patch, MODE2 reset successful:
   encodes kept working. With patch 4 and without patch 3, they were
   rejected until another recovery ran.
 - sdma0 stalled by a test-only patch, ring still ready: no reset
   started in 60 s.
 - Real failure: one recovery, no second ring reset, no lockup; a manual
   recovery returned -110 within 1 s; encodes rejected; a cleared VRAM
   allocation read back as zero and data survived an eviction. A reboot
   from the failed state worked. After S3 the display came back,
   command submission still returned -ENODEV, and the next recovery
   succeeded.

All 32 combinations of the five patches, including none, were also run
three times each (96 runs, all valid). Each run had three parts, the
last on a fresh boot of its own:
 - A test-only patch makes the suspend step of a recovery report -EIO
   while the MODE2 reset itself succeeds. Then a new encode is started.
 - A test-only patch makes a recovery report -ETIMEDOUT after the display
   resume. Then another recovery is run.
 - The real failure described above, with a new encode, a manual
   recovery and, where the display recovery allowed it, a suspend to
   RAM and a recovery after it.
All three runs of every combination had the same outcome, and each
patch decided the following (48 combination runs with it, 48 without):
 - Patch 1: the recovery after the reported failure returned 0 in all 48
   with it and -110 in all 48 without it.
 - Patch 2: a later manual recovery returned -110 and the machine stayed
   up in all 48 with it. In all 48 without it, a task was blocked for
   over 120 s and the hung-task check panicked the machine
   (panic_on_hung_task is set on the test machine). dm_suspend(), which
   takes dc_lock, was in the blocked trace in 35 of the 48.
 - Patch 3: the recovery with the suspend error returned 0 in all 48
   with it and -5 in all 48 without it. With patch 4 and without
   patch 3, a new encode was refused after it in all 24 runs; with both,
   in none.
 - Patch 4: no automatic reset followed the real failure in all 48 with
   it; one did in all 48 without it.
 - Patch 5: the client that hit the failure exited in all 48 with it
   and was stuck in all 48 without it.
 - Patches 4 and 5 together: a new encode was refused and exited in all
   24 runs. In the other 72 it hung.
 - Patches 2, 4 and 5 together (12 runs): the suspend and resume worked,
   the display scanned out the same 1920x1080 mode afterwards, and the
   first recovery after the resume returned 0 with patch 1 and -110
   without it (the second returned 0). An encode worked afterwards.

Not tested: mainline and amd-staging, the drm_sched_wqueue_start()
restart and the force-completed fences, ISM, a failed PCI slot reset,
XGMI, user queues, weakly ordered CPUs. The v1 runs, including control
runs without the patches, are described in the v1 posting.

Build: on amd-staging-drm-next, each patch compiles without warnings
with W=1 for the touched objects, with DRM_AMD_DC on and off (x86_64,
gcc 11.5.0), and drivers/gpu/drm/amd/amdgpu/ builds and links in both
configurations at the end of the series. checkpatch --strict is clean,
and kernel-doc reports no new warnings.

Known limits:

 - Stable: up to v7.0 the recovery uses drm_sched_stop() and
   drm_sched_start(). Patch 5 does not apply there and needs a different
   restart (drm_sched_start() with an error for the detached jobs).
   Patch 5 must not be taken without patch 4, and patch 4 not without
   patch 3. Patch 2's Fixes tag reaches back to v5.8, where the failure
   path differs.
 - amdgpu_cs_ioctl() returns -ENODEV after a failed recovery, which is
   new to userspace. How radeonsi and RADV report it (device lost or an
   unknown error) was not checked.
 - A suspend to RAM does not clear reset_res. After a failed recovery the
   device rejects user work until a recovery succeeds or the driver is
   reloaded.
 - Kernel jobs run on the failed device. If the engine they use failed
   while its ring is still marked ready (SDMA keeps sched.ready over a
   suspend), they time out. No reset is started then, and the jobs stay
   pending. If the SDMA ring is not ready, patch 5 keeps it stopped and
   its jobs stay pending as well. Processes that wait for them, such as
   amdgpu_vm_fini() at exit, wait until a recovery succeeds or the
   machine reboots. This avoids a reset loop at the cost of hung
   waiters. A later successful recovery force-completes the pending
   jobs, as every recovery does, so the moves, clears and page table
   updates they carried are taken as done without having run. The
   memory state is not consistent after that recovery either; this is
   the existing reset behavior. Counting a failed recovery as VRAM lost
   would invalidate the old VMs, and is not done here. In testing, an
   encode client blocked with sdma0 not ready until a recovery
   succeeded, and with a kernel job pending on sdma0 a CPU move of a BO
   waited 15 s in ttm_bo_wait_free_node(), returned -EBUSY and hit the
   WARN_ON(ret) in ttm_bo_move_sync_cleanup().
 - After a failure, TTM delayed-delete workers waited about 15-25 s for
   queued work of a client to drain.
 - Until a later reset succeeds, the displays of the failed device are
   off. A dm_suspend() failure in a recovery whose display was already
   suspended fails that recovery in phase 3, even if the ASIC reset
   worked. The mode2 reset handlers (sienna_cichlid, smu_v13_0_10) do
   not resume the display: after a failed full reset, a later mode2
   recovery leaves it off. Display commits are not rejected in
   atomic_check: rejecting them would also fail the commits that turn
   displays off, including the one at unload. Commits that update a
   stream can trigger WARN_ON(!status) in amdgpu_dm_atomic_commit_tail()
   and DC asserts. Page flips and commits time out, so closing a
   page-flipping KMS client took 25-35 s in testing (3 s with a static
   mode). DMCUB logs diagnostic errors while the display is not resumed.
 - The PCI error recovery releases dc_lock on failure but does not
   restart the schedulers or clear asic_reset_res. The device is
   reported as disconnected.
 - Syncobj waits do not report fence errors. Jobs already queued when the
   recovery failed complete with -ENODEV and look completed to such
   waiters. New submissions fail in amdgpu_cs_ioctl().
 - User queues are not covered. Their hang detection still starts full
   recoveries against a failed device, so with user queues enabled
   (GFX12) the reset loop that patch 4 stops for job timeouts remains.
 - A failed health check stores reset_res before the reset lock is
   taken. Recoveries from the reset workqueue are serialized; the hang
   detection of user queues is not, and could overwrite the result of a
   recovery that succeeded in the meantime.
 - Not covered: KFD (amdgpu_amdkfd_post_reset() does not run after a
   failed reset; kfd_locked is a global count, so KFD opens fail with
   -EBUSY on every GPU in the system, also after a later successful
   recovery), HDMI audio (suspended
   before the reset and not resumed), RAS error queries against the
   failed device, and mp1_state, which keeps the value set for the
   reset. amdgpu_device_gpu_resume() handles these and does not run
   after a failed reset; it accesses the hardware, so it is not called
   on the failure path.
 - After a failed recovery, the next recovery prints a WARNING from
   amdgpu_irq_put() for each interrupt reference taken in late_init. This
   is existing behavior that was not reachable before patch 2. A possible
   fix is to drop those references in amdgpu_device_halt_activities()
   and take them again only in late_init, so that hw_fini does not put
   references that a failed recovery did not take; this series does not
   do that.
 - XGMI: amdgpu_do_asic_reset() stops waiting at the first node whose
   reset failed, so the reset work of other nodes can still run after
   the failure path. Waiting for every node is not safe: when BACO entry
   fails on one node, amdgpu_device_xgmi_reset_func() skips
   task_barrier_exit() and the other nodes block in the barrier. This
   series does not change the XGMI path.
 - Rings that a per-ring or engine reset leaves stopped and not ready,
   outside a full recovery, stay stopped after a failed recovery.

This RFC asks for review of the approach in patches 4 and 5, in
particular of the job timeout check and of leaving kernel jobs pending
on a failed engine.

Aaron Dyck (5):
  drm/amdgpu: clear asic_reset_res when a GPU reset fails
  drm/amdgpu: release the display lock when a GPU recovery fails
  drm/amdgpu: do not fail a GPU recovery for an error before the ASIC
    reset
  drm/amdgpu: keep user work off a device whose GPU recovery failed
  drm/amdgpu: restart the schedulers of a failed GPU recovery

 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 230 ++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c       |  23 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h       |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h      |   8 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 150 +++++++++++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  11 +
 7 files changed, 393 insertions(+), 36 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.52.1

