Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC43606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqEVnIm3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C537B1120D5;
	Wed,  2 Dec 2026 10:49:02 +0000 (UTC)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA5EC10F66E
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 09:02:16 +0000 (UTC)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8b5e5e64494so6078817b3a.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 01:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796115736; x=1796720536; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4pbVA/hK3NhfNS9use2Ika9av4s0r0A/OeHu1uiUIO4=;
 b=QqEVnIm3/dnW3Y3xYOPgNabT3q1mw9LN6cREy0ZVgry3ZShAu6oL2rrNrLzCrzF4Mx
 G+/8l5E8O++ibvdvDloQucD1ybfS2mmlKKHatOhBOqhMMwaLvWUmNDJWPwsDA9Y+H6P0
 UmrnRd2AVzJwFC6ZBqYqQTE/oZ8pTXWEtEKnwmspmWWdA9dpTtasSEeMXsnFk9SDbDxh
 8yjSU4tmizgiSPcN8A0Axc0oWtg0qSdyeuExg+9PHm37t3FbpfcIi881Zs8Mf9CPiYy/
 FdWdhFQVa6nZSV1YycY5Rwjuj2ARlI2QlTYxhEYZeevCt6pAlpML3Q/+nuTJHYl8RUVR
 MKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796115736; x=1796720536;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4pbVA/hK3NhfNS9use2Ika9av4s0r0A/OeHu1uiUIO4=;
 b=krA9pzBfWLglrLqArWBvAeFfC8Pqoq+enKRtHtCImuK9+d8N/k1KAh83LWUljZUvuG
 xTuqqQXRlUO1YzssAI9I81qgq6UZNp3QFvEH63YDgxHG2NyrD9DHPp3rxfXyZMyaljAp
 afHpUjRUZg/kT5nfAIJdhO6KbwU27ML3AtsQekfiSmNYI7R/gagt6rEil9abxQjNB3Xf
 81guNXCoWTC3gY8YqJ309aahu/CmPb9A4zGGu/YnqCibZ7grS7w5lTlhY5kEIWKWGCNf
 HQhYCwfcxP6HAqeLpiGJrMtmuVyZmw+ZNCuLqrF6shxrBla2FKqewWdJL81FcEEAhJ6I
 GUUw==
X-Gm-Message-State: APuU4Z8SylsCdmAN0EkY9PhwAvrg9NYiWbxEAHRJhWRpuuvz5OrcjnKx
 /fl9VwZuzpdGrNljovuRSx0NiNFE17XJXXrSi3j9f3MA0dpAgJdvTqwjCzl+dGBuv8W2ug==
X-Gm-Gg: AZFdTZd57kCfxXjofk2kwkKbgN7/rrpBLWyi59KoiVYtMPMOtZWwSEaIEoal0zBJIeW
 4B3QJlZtJIJw/muFdF0M0kQs299out/C7onDHSWDHssa6Fn6+GyO7xuDbACYT5CikbLOMPnGFyN
 et07wBmRPwwE+8HlVSVAY66x0ULPch4IiNFfkcXfMU7H8n6mbVDS5pEgSF9SZiTJUNq0QyLIeox
 nVUlD+K9tMpeMXtE9JxWSR7rjesqRWEGmlgHT/F6BwMQMJkl5fyse04ZGrzwdX+go415AOIlDeu
 KqXIPJO5NNQ47Ah3KjRvxvznECkgevcYqrIV3haTMmoISSK9VNcI40qmVmRtZpTIzmPFHAACIgs
 cFv/OgH0u6S8/12ex/V6Al7DvnLz+yQhlNwJJYfMew30Mbeas1TToKnyFRAiQeQ6BNsEfRYEroM
 wD4l2HUjbAha7kkDXRdRWMsz5JijqdROojBDAOt+61incXc5uffsHXsiCwI5IcC3gPYccbnPH3F
 2X6J0H7DWYKuYZw/zjoj28lPaAdsEWv/kFJqU+4QKsRqtJse+EzK5j9lEYyr6ZIVbQVzQFoieUf
 p7p8L6FCrl8dP7p3KqZ7EjL7PU3msXnW1Lr3Wov2r6O0utBWHf09hsKYkFAC5yPXnFTcBJYx
X-Received: by 2002:a05:6a00:2196:b0:878:3538:8f77 with SMTP id
 d2e1a72fcca58-8c87c6701c8mr35881739b3a.37.1796115736048; 
 Tue, 01 Dec 2026 01:02:16 -0800 (PST)
Received: from lenovo.localdomain (211-23-53-87.hinet-ip.hinet.net.
 [211.23.53.87]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873442863sm19690892b3a.43.2026.12.01.01.02.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:02:15 -0800 (PST)
From: Yu-Hsiang Tseng <asas1asas200@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Caden Chien <chih-wei.chien@amd.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>, Lin Cao <lincao12@amd.com>,
 Alan Liu <haoping.liu@amd.com>, Shahyan Soltani <shahyan.soltani@amd.com>,
 Lang Yu <lang.yu@amd.com>, Peyton Lee <peytolee@amd.com>,
 dri-devel@lists.freedesktop.org, Frank Min <Frank.Min@amd.com>,
 stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu/vpe: don't let the idle work gate VPE during
 suspend
Date: Tue,  1 Dec 2026 17:01:46 +0800
Message-ID: <20261201090146.24296-1-asas1asas200@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:49:01 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_ip_suspend_phase1() ungates the IP blocks so that their
suspend callbacks can access them in phase 2, but the VPE idle work is
only cancelled in vpe_hw_fini(). If the idle work runs in between, it
gates VPE through the SMU, and the queue reset in vpe_ring_stop() then
times out on the gated block:

  amdgpu 0000:04:00.0: Register(0) [regVPEC_QUEUE_RESET_REQ] failed to reach value 0x00000000 != 0x00000001n
  amdgpu 0000:04:00.0: VPE queue reset failed

The idle work runs VPE_IDLE_TIMEOUT (1 s) after the last VPE job, and
phase 1 goes on to suspend the displays after the ungate, so this is hit
when VPE was in use about a second before the suspend, for example for
VA-API color conversion. A kprobe trace of such an s2idle suspend on a
Ryzen AI 7 H 350 (VPE 6.1.0) with 7.2.15 shows the order (time in
seconds):

  907.649 amdgpu_device_ip_suspend_phase1()
            vpe_set_powergating_state(UNGATE): already ungated, no SMU msg
  907.783 vpe_idle_work_handler()
            vpe_set_powergating_state(GATE): PowerDownVpe
  908.150 amdgpu_device_ip_suspend_phase2() -> vpe_suspend()
            vpe_v_6_1_ring_stop() = -ETIMEDOUT
            vpe_set_powergating_state(GATE): already gated, no SMU msg

This is the failure that commit 3925683515e9 ("Revert "drm/amd: Skip
power ungate during suspend for VPE"") describes, reached through the
idle work instead.

On this machine, one suspend on 7.0.12 that logged the queue reset
failure did not reach the deepest state, and after resume the SMU no
longer responded ("SMU: No response", "Failed to power gate VPE!"), so
the system had to be power cycled.

Keep VPE powered up from phase 1 until vpe_hw_fini() has stopped the
ring:

- Cancel the idle work when VPE is ungated. In phase 1 this drops the
  pending work and waits for one that is already running; if that one
  gated VPE, it is powered up again right after.
- Do not gate VPE from the idle work while the device is suspending, in
  case a job finishes after phase 1 and queues the work again. The work
  is rescheduled rather than dropped because in_suspend is still set
  during resume, where the ring tests queue it.

The idle work only ever gates VPE, and vpe_ring_begin_use() already
cancels it before ungating, so the additional cancel cannot deadlock.

The race was found and analyzed with an AI coding assistant, which also
drafted the fix and this changelog.

Fixes: 5f82a0c90cca ("drm/amdgpu/vpe: enable vpe dpm")
Cc: stable@vger.kernel.org
Signed-off-by: Yu-Hsiang Tseng <asas1asas200@gmail.com>
---
Notes (not for the changelog):

Reproducer, on a Ryzen AI 7 H 350 laptop (Krackan, VPE 6.1.0, SMU 14.0.0,
PMFW 101.17.0, mesa 26.2.6): run a short VA-API job that radeonsi
offloads to VPE (NV12 -> BGRA), then suspend up to about 0.25 s after it
finishes, so that the idle work expires while the displays are suspended:

  ffmpeg -vaapi_device /dev/dri/renderD128 -re -f lavfi \
    -i testsrc2=size=1920x1080:rate=30 -t 2 \
    -vf 'format=nv12,hwupload,scale_vaapi=format=bgra' -f null -
  sleep 0.2; rtcwake -m no -s 12; systemctl suspend

The timing below is from kprobes on the VPE, SMU and suspend functions.
Phase 1 to vpe_suspend() takes 0.5-0.6 s on this machine.

Without the fix, on linux-zen 7.2.15, the idle work powered VPE down in
that window in all three cycles that were run with the job ending just
before the suspend, 0.13 s, 0.25 s and 0.34 s after phase 1. The first is
the trace in the changelog. The other two ran with the earlier attempt
described below, which does not change that part.

With the fix, on v7.4-rc5 with CONFIG_PROVE_LOCKING and
CONFIG_DEBUG_ATOMIC_SLEEP: 27 cycles without a queue reset failure, an
SMU error or a lockdep report. 15 used /sys/power/pm_test = devices and
12 s2idle with a 12 s RTC alarm, which all reached S0i3. Each set has one
idle cycle, one with the job still running and the rest with the job
ending 0-0.45 s before the suspend. In the 11 cycles where the idle work
was still pending at phase 1, it was cancelled there, VPE stayed powered
up, the ring stop returned 0 and vpe_hw_fini() sent the only
PowerDownVpe. With a longer delay the idle work had already gated VPE
before phase 1, and phase 1 powered it up again, as it does without the
fix. The same 27 cycles on linux-zen 7.2.15 with only amdgpu rebuilt gave
the same result, and that module has since been through two suspends in
normal use, of 17 minutes and 18 hours.

Two cases needed debug code on top of the patch to be hit:

- The idle work already running when phase 1 ungates VPE. With a sleep
  added to the idle work right before it gates, on v7.4-rc5 in 6 cycles
  with pm_test and 4 with s2idle, the cancel waited 0.34-0.58 s for the
  work, the work then sent PowerDownVpe, phase 1 sent PowerUpVpe 0.5-2.3
  ms later, and the ring stop 0.54-0.59 s after that returned 0.
  cancel_delayed_work_sync() tells lockdep about the wait only when it
  happens, so this build also acquired the lockdep map of the idle work
  on every ungate (in suspend, resume and job submission): no report.

- The in_suspend check, which needs a job that finishes after phase 1,
  for example one flushed by the pending "drm/amdgpu: drain queued
  scheduler jobs before suspend". With a hook that queued the idle work
  100 ms after the phase 1 ungate, on 7.2.15 in 5 cycles with pm_test and
  2 with s2idle, the work ran 0.10-0.14 s after phase 1, did not gate VPE
  and rescheduled itself, and the ring stop returned 0.

amdgpu_vpe.c builds without warnings with W=1 on v7.4-rc5 and is the same
in drm-amdgpu-next and drm-amdgpu-fixes as of 2026-12-01.

An earlier, unposted attempt left the idle work alone and powered VPE up
again in vpe_hw_fini() before the ring stop. The error went away, but the
third suspend with it hung the machine with nothing in the log. In the
two that worked, PowerUpVpe, the queue reset and PowerDownVpe were all
sent within 0.25 ms. I did not find out whether that is what hung it.

Not tested:
- v7.4 without the fix. The one time a v7.4-rc2 build was booted on this
  machine to run the reproducer (with the earlier attempt compiled in but
  switched off), it hung in the first cycle before anything was saved. I
  did not look into that.
- Other VPE versions, S3 and hibernation.
- GPU reset, vpe_ring_reset() and driver unload, which also ungate VPE
  and so run the new cancel.

On this machine the failure never showed up in about 360 suspends on
6.19.11 and appeared with 7.0, although the VPE code and the amdgpu
suspend sequence look the same in both. I did not look into what changed.

The same message shows up in
https://gitlab.freedesktop.org/drm/amd/-/issues/5556 (s2idle on Strix
Halo). I have not checked whether that is this race.

The AI coding assistant mentioned in the changelog is Claude Code (Claude
Opus 5.5 and Claude Fable 5.2). It also wrote the test scripts and drafted
these notes. I ran the tests.

 drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
index f6adbc1906..235ceb62d5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c
@@ -362,6 +362,10 @@ static void vpe_idle_work_handler(struct work_struct *work)
 	if (fences)
 		goto reschedule;
 
+	/* Suspend needs VPE to stay ungated until vpe_hw_fini() */
+	if (adev->in_suspend)
+		goto reschedule;
+
 	if (vpe_need_dpm0_at_power_down(adev) && vpe_get_dpm_level(adev) != 0)
 		goto reschedule;
 
@@ -710,6 +714,7 @@ static int vpe_set_powergating_state(struct amdgpu_ip_block *ip_block,
 		amdgpu_dpm_enable_vpe(adev, false);
 		vpe->context_started = false;
 	} else {
+		cancel_delayed_work_sync(&adev->vpe.idle_work);
 		amdgpu_dpm_enable_vpe(adev, true);
 	}
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.0

