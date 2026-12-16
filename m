Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3741606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOp43TPk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 762D8112996;
	Wed, 16 Dec 2026 14:26:37 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57B52112940
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 13:59:45 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-55f19d45cf4so20819271cf.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 05:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797429584; x=1798034384; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TghU+B0yTi7HnvIbdNfIhE6cGV2vvIR9K9hpwttxNTo=;
 b=DOp43TPkmTIUg7PTA/UA8JE3EGD1NZiZc64hwCvL+qsw7tdF2hqPX0vhZe3b++OyG5
 9h+USxPbuIkCT47kYw4KpYdboQqbVv/IZGLNEW3Ir3daEOjJlL++IxzgE4JFVE6HOc0X
 Icdq0+9REHOejRzOGM0I9EoDeQX6Pj7pGxt6Yyv5JCfQFk1TSzRKSqL9Ayrv5we1BWzp
 xBxPnv5hFuYhyPs8Zo49gxY+y5Vn9vhcCeBq1z0dhD/ljb611u0rzQWeyBs7ixxVzBA5
 x5F7jhISYkaDMo0hBegVvfeYDxnFrsbBOOc39VdGgBD1MioPmWj8MYl1b68ghqQS6PWm
 zD+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429584; x=1798034384;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TghU+B0yTi7HnvIbdNfIhE6cGV2vvIR9K9hpwttxNTo=;
 b=hcQ8SrGIwDtMSfGAeot+L5svcaHJwL4k6JuwOufmE3GbdZwREdy1uMlUzB2vmuinVW
 8kqoMb9/hgKxCKG8cufpLDYqLIc2Hi1iJfiF6LGD6vnGNLY+qjRtjKST0TewPQnwmDTS
 cjP2YRQnlhl6ySCQMQjOAkJjOZpdPwMxNZVLfKu9mjAjNRdOKvk24cfJcKYeY9j8zHbj
 tSYdbaOMbJNb9qR1jBUNvz/E/iHbmquF7oqTuhfX8mgdEu42meV1VKLSBBBez7R3DM5R
 GfGd2WWodVfTDHeifTF1QeokVBHsYFKR6YfUSMbkwk5UHzGKP6wRkph9GpWE8KRSWTN5
 o6uw==
X-Forwarded-Encrypted: i=1;
 AL+hErFd9y7tOKbdJjmX6Rcq/LwkdOLyU+Bo1YUmDJGxH9OTc+k7uhGsrps60q3YmXNJKBWWDGYg9Uxq@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFAck8lSbwqVrAQ9RQ7Nkyap2XXk3SVhjehxBPfQD8hhBziVwyp
 1R27s8k430iSvxIEeRlae8I7FqByCMF4eb7hKaDWdkDwjU7Cf31AyGq/
X-Gm-Gg: AZFdTZe/eOVopV/mWLXG1xQU2DZ7TwolrWFYPJ/crYknTTaQe6ZEjLtSyN1OFKQkK3c
 hcK1glAU7Erw+M9EQZik9GuMiy7S/4E2sQ19Z0lGYfRnuZSoAot5kGOCOTsoeRfeYf3ifmsSjsH
 Bd8SO+M1NETSyA46BZrSWQJrmVtntNrAKzlghIyo0uISd5MAWMz+w/gxhUSYGlXypjWtBd+oiCq
 bcY4M7XyBT/zg3BnUSntTuy2LSKnVVblgfarag4yt5r+eGwfYI+/ftFsMIAUII3HAXzyA9ifimK
 fyjyOZYKxRdgM36Kd7MtMxOv5ULpex8Ql3OQOYj3oC1zgowUNTdvULxhULnQowiJdEYqhtuHxUo
 hGirs++Cpmv/WxsbBfjUy6TjNHONJ9XCblqgUiqRlmtV1M8SnznZEvHBXMzpsQMpEv8sZN8NWEf
 iibLke4NOSBcODnglOgPdE5cY6ebRJzAkW1QksgtjBEOSDXX23Rl5WR55B1Jsdt9dz+on52KkWF
 vAWlJC0c4kbeUbRlwbTTXzQQ0yoyz7gBoGKY23GAnWlhYKCgnE6KGjSwgr3iMgwmmuLHPtDDL+z
 xNuLO4cZ1aRrFQo1z4RVmDqQhjQfLV3ACU33JFAZnl85iJ+5WM8Yu7z0OpdJkBD0er72wVFUBfU
 fttkjjxn47a7QmO5fG/welWd3fkDASzoJvHxKp0rJKP80iRbJL+T/G6CCWlxegN+Kj3igog==
X-Received: by 2002:a05:622a:d0a:b0:560:36bf:2189 with SMTP id
 d75a77b69052e-5603dd3aa60mr36076051cf.55.1797429584112; 
 Wed, 16 Dec 2026 05:59:44 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e08703asm19696581cf.5.2026.12.16.05.59.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:59:43 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH 0/3] drm/amdgpu: fix the state left behind by a failed GPU
 recovery
Date: Wed, 16 Dec 2026 09:59:38 -0400
Message-ID: <20261216135941.1116114-1-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series changes what amdgpu does after a GPU recovery fails. A failed
recovery leaves the following state in place:

 - dc_lock, taken by dm_suspend(), stays held when dm_resume() does not
   run. The next recovery and display commits on the device block on it.
 - asic_reset_res keeps the error of the failed reset, and a later
   recovery reports it.
 - The schedulers stay stopped, and the jobs that drm_sched_stop()
   detached never complete. Processes waiting on their fences do not
   return.

Patches 1 to 3 fix the failure path. The patches are meant to be
applied in order.

 1. Clear asic_reset_res when the ASIC reset fails.
 2. Release dc_lock when a GPU recovery fails.
 3. Complete the jobs of a failed recovery with -ENODEV, and clear
    reset_res before a successful recovery restarts the schedulers.

Test evidence:

Hardware: Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) on a B650M board, with
an RX 5700 XT dGPU in the same machine. Kernel: a RHEL 9 backport of
this series (5.14.0-741.29.1.el9_9), not mainline.

Failure trigger: a test-only patch, not part of this series, skips the
per-ring reset, so a full MODE2 reset runs. That reset then fails on the
hardware ("ring vcn_dec_0 test failed (-110)", "GPU Recovery Failed:
-110"). The failure is real; the trigger is forced. The natural failure
in drm/amd issue 6292 logs the same sequence for the first failed
recovery. There, the second recovery blocked in drm_sched_stop() on an
encode ring. Under the test trigger it blocks in dm_suspend() instead.

Results (hung_task_panic=1 in all runs):

 - Patches 1 to 3 (4 runs) and patches 2 and 3 only (4 runs): the
   display lock was released, 67 jobs were completed with -ENODEV, no
   second ring reset ran, a manual recovery through debugfs returned
   -110 at once, and a reboot from the failed state completed cleanly.
 - Without patch 2 (patch 3 alone and patches 1 and 3, 4 runs each):
   the next recovery blocked in dm_suspend() on the leaked dc_lock in
   8 of 8 runs, and the hung-task detector panicked.
 - Without patch 3 (patch 1, patch 2, patches 1 and 2, 4 runs each): the
   timeout re-armed and a second ring reset ran against the dead VCN.
   8 of 12 runs panicked after a soft lockup in the reset worker; the
   other 4 left kworkers in D state, with no job skipped.
 - Patch 1: after a real failed recovery, the machine was suspended to
   RAM and resumed, which power-cycles the VCN, and a recovery was then
   started through debugfs. Without patch 1, that reset worked but the
   recovery logged "GPU reset(2) failed with error -110" and returned
   -110 (3 of 3 runs). With patch 1 it returned 0 (3 of 3). S3 is only
   the means of making the later reset succeed.
 - The reset_res clearing in amdgpu_device_sched_resume() (patch 3) was
   tested only with an injected failure status on healthy hardware and
   a test window widened to 3000 ms: with it, no job was skipped;
   without it, 47 jobs were skipped.

The builds without patch 1 or patch 2 used patches 2 and 3 with their
context adjusted so that they apply. On v7.0, the touched objects
compile without warnings with DRM_AMD_DC on and off (x86_64, gcc
11.5.0), in a build that also held a since-dropped fourth patch. The
kernel was not linked or run.

Not tested:

 - The reset_res = -ENODEV assignment before the restart (patch 3).
 - The branch that skips the clear when another device in the hive failed
   (patch 3).
 - The flag clear in dm_resume() (patch 2).
 - The DC-disabled and NULL cached_dc_state paths (patch 2).
 - PCI error recovery.

Known limits:

 - All runs used the RHEL 9 5.14 backport on one machine. There was no
   mainline run.
 - The failure trigger is forced (see Test evidence). The natural block
   in drm_sched_stop() was not reproduced on hardware. That patch 3
   prevents it is based on reading the code: it restarts the stopped
   schedulers on the failure path.
 - Jobs completed with -ENODEV by patch 3 look successful to userspace
   that waits through syncobjs, because syncobj waits do not report
   fence errors. Only DRM_AMDGPU_WAIT_CS returns the error. Only one
   ffmpeg client was tested. Rejecting new submissions on a failed reset
   domain is not in this series. Sending drm_dev_wedged_event() on the
   failure path is not in this series.
 - The PCI error recovery path (amdgpu_pci_slot_reset()) can leave dc_lock
   held when it fails. Patch 2 does not change that path.
 - amdgpu_device_gpu_resume() is still skipped on a failed recovery, as
   before this series.
 - The emergency restart path (amdgpu_device_gpu_recover() with r == 0) is
   not changed.
 - drm_sched_is_stopped() also reports a scheduler that is paused only by
   drm_sched_wqueue_stop(). Patch 3 would restart such a scheduler with
   drm_sched_start(). A ring that is disabled through debugfs can reach
   this case. A per-ring flag would avoid it. Not changed here.
 - Patch 3: jobs skipped after a failed reset, including kernel jobs
   (buffer moves, page-table updates), complete with -ENODEV without
   running.
 - After a failed recovery, the next recovery prints a WARNING from
   amdgpu_irq_put() for each interrupt reference taken in late_init
   (four on GFX 10.3 with GMC 10). late_init does not run after a
   failed recovery, so hw_fini puts references that are not held.
   The put returns -EINVAL and the count is unchanged. This is
   existing behavior that was not reachable before patch 2 because
   the recovery blocked in dm_suspend(). Not changed here.

The Link: tags point to drm/amd issue 6292, which describes the observed
failure.

This RFC asks for review of the approach before a v2.

Aaron Dyck (3):
  drm/amdgpu: clear asic_reset_res when a GPU reset fails
  drm/amdgpu: release the display lock when a GPU recovery fails
  drm/amdgpu: signal the jobs of a failed GPU recovery

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 90 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c       |  8 ++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 45 ++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  8 ++
 4 files changed, 151 insertions(+)


base-commit: 028ef9c96e96197026887c0f092424679298aae8
-- 
2.52.0

