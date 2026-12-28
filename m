Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CB9606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 04:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Asy/uviW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D447010E2B7;
	Mon, 28 Dec 2026 04:09:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA7EE10E2B7
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 04:09:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 76E7A600BD;
 Mon, 28 Dec 2026 04:09:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798430990;
 b=suCQa3h5nGLyIer+DRA8ZdCrGKGph/VS5W2M/Ky2pS8hv9CF7w9vMlLSqBoTS9eKLby9
 EZ/4PY6NGHrigxFROB3DSZA3jrU4jFcXv3rlBfIdb9xLFJQDFpCQkLz5xHENBQwyak9UP
 CR19UEI4Y33uyn3MnJd/U2N15UjdHFpJVag3CVLiNiRF5uDMQiTPa3852Xc/BlcBdRKbl
 RERYKDFP+v/v8EPf5Q3nT6LO7M9T+KEkcQhoNKvXP8j4JBYfvlvmQoKFgeTcvTFLygVL8
 nFTa6GSpDbWb3Ckso4EO3Sg0YRp8Aaks/F7rgO81sN7rkOBYmQq2jojh9trG7+PQ57w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798430990;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=48GpWoSxPsM/CLct2hjleNifNeyWb9WyOmFUp0y1mzk=;
 b=qW3HzAQg5LeigEKy2gyoFwdmxvSLIhWdXcCdpu6mdq6R3v1wsVhky3TMa3Hj1hH+MKwN
 aUzGmZ6n/e4/ykSTqqAnHa6XZsFtFgLmdVZ8Q3sFfIhBZX6OYdC9HSsHMg+OhcA6ui1k0
 zRviy5gyAkVWBl/AiXuVegaBhA5+IiE6+/BUUeHtyg6qB1F+W3ORG0//M4M1UM2JWJkx6
 OHGAaXrI25vaaC7BtmfHT7X7yelWdUDpXXJznq5gV+ydqzbS+hhCle1Hn6dF+NoA76efW
 mkhNG5GI1pAsxlXtZolJ6MSZ6r1FyOvEIIIpVetoOBF8uwSlSXj33r5Ds9ZgGBwog1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 429031F000D9;
 Mon, 28 Dec 2026 04:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798430990;
 bh=48GpWoSxPsM/CLct2hjleNifNeyWb9WyOmFUp0y1mzk=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Asy/uviW/1N6bFCEEcUtWOpwW17k7U9bvzqbqnXPm2XWJBRBB83Rf7B1fsTB7pdii
 2lwhUnLc0QV1KyAgr3exALj8JfgP0W8v52s8B/I3adBFDz/i39Cu2zYPFQlYFXcMLb
 bHOc2fhYtYcIjrCvst7ImSGUQkbSUdaMgOS24HapGhcLuviGGWQEjcquXhsv39zYD+
 QXCq2hHD/8zSEsbtJp57HvzC9A/Gh0viby3l/TMxxt6zqVAFgUxrdk1I4xZedujfPN
 Aw8yMJ+gAoPHiFoSCSk+r7m7BVnQFkEPT03Eo2Ya2UnTyZNeMzUK5NebHuujYzydXB
 pdHiJpominU+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9074758271;
 Mon, 28 Dec 2026 04:09:48 +0000 (UTC)
From: Dominic Jackson Young via B4 Relay
 <devnull+dominicy77.proton.me@kernel.org>
Date: Mon, 28 Dec 2026 04:09:26 +0000
Subject: [PATCH v4] drm/amdgpu: escalate if shader stays busy after a
 compute pipe reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-fix3-staging-v4-1-ae207a570009@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBAGX4X0bA27hZZ68j2MB34WqImUtEg0h
 He3xYsxkeNkv5ldmCdnyLNTsjBHs/HGDgGyQ8Lqvhw64qYJzDBFCYiKt+YpuJ/KzgwdJ6llmme
 iUggsKKOjcN9yl+uH/aO6UT3FRlz0xk/WvbZ/M8Tdn/QMHLguqNVKZA0inUdnJzsc78RiesY9G
 YNcg4K0kFrkRfkriz1ZBBmF1gLyLAeN3/K6rm9SM7sZNAEAAA==
X-Change-ID: 20261227-fix3-staging-e6960543b721
To: amd-gfx@lists.freedesktop.org
Cc: Jesse Zhang <jesse.zhang@amd.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Armas Spann <zappel@simple-co.de>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Alex Deucher <alexander.deucher@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798430987; l=11839;
 i=dominicy77@proton.me; s=default; h=from:subject:message-id;
 bh=PEAq2ugBdQ3+hfG0SKBjmc2QtkgrGT+KtkHi/K/lFZo=;
 b=Sj1Q2ERwiNkaqhlCBZSbeBl2IAkDgtKGJYo0ynfsAbDsdkBOUTH1rZXqsrI7lwnCka8+G+sx9
 gVkhnfYzq8gB/78SeAPsx2pTd1CvHG/yeqmCr4XLeYy8lGGfsdbgIby
X-Developer-Key: i=dominicy77@proton.me; a=ed25519;
 pk=TDKWI0drdgJ2w4yBLlUTwfBc3lPfM/U+S/+PV9Kwhbk=
X-Endpoint-Received: by B4 Relay for dominicy77@proton.me/default with
 auth_id=2004
X-Original-From: Dominic Jackson Young <dominicy77@proton.me>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: dominicy77@proton.me
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-24.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dominic Jackson Young <dominicy77@proton.me>

Since commit 913c0d83be57 ("drm/amdgpu/mes12: enable compute MMIO pipe
reset"), a compute queue whose HQD cannot be dequeued during the MMIO
queue reset ("failed to wait on hqd deactivate") falls back to a reset of
its MEC pipe, and mes_v12_0_reset_hw_queue() reports success when that
pipe reset returns 0. Before that commit the fallback returned
-EOPNOTSUPP and KFD escalated to a full GPU reset.

On a Radeon AI PRO R9700 (gfx 12.0.1) with a hung GEMM queue, the pipe
reset does not recover the device. After it, with no process left,
GRBM_STATUS stays at 0xa840782c (TA_BUSY, SPI_BUSY and CP_BUSY set), no
wave is active, and every new compute queue hangs. Because the queue
reset "succeeded", KFD marks the queue as reset and the device stays
wedged until a reboot:

  MES(0) failed to respond to msg=REMOVE_QUEUE
  MES(0) failed to respond to msg=SUSPEND
  failed to suspend all gangs
  reset compute queue (1:1:2)
  failed to wait on hqd deactivate
  queue id 0x1 at pasid 4834 is reset
  [drm] device wedged, but no recovery needed

Have mes_v12_0_reset_hw_queue() record when a compute queue needed the
pipe reset fallback, and add an optional check_pipe_reset callback that
amdgpu_gfx_reset_mes_compute() calls once, after every hung queue has
been reset. The gfx12 implementation waits up to usec_timeout for TA and
SPI to go idle, with GFXOFF disallowed, reading GRBM_STATUS without KIQ
and sleeping between reads. If the shader stays busy, the reset fails,
the reset rings are left to the full reset instead of being tested and
replayed, and the existing paths escalate to a full GPU reset (KFD:
reset_queues_mes() fails, remove_queue_mes_on_reset_option() calls
kfd_hws_hang(); a kernel compute ring: the ring reset fails and the job
timeout handler resets the GPU). Other work on the GPU can keep TA or
SPI busy as well; the cost is then a full reset where a queue is
already stuck.

Fixes: 913c0d83be57 ("drm/amdgpu/mes12: enable compute MMIO pipe reset")
Closes: https://github.com/ROCm/TheRock/issues/10783
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5 umr
Signed-off-by: Dominic Jackson Young <dominicy77@proton.me>
---
Tested on one Radeon AI PRO R9700 (gfx 12.0.1, MES firmware 0x97) with
Arch Linux's 7.3.11 kernel plus this change (the same code without the
is_kq argument, which 7.3.11 does not have yet). The hang comes from a
small public reproducer: a tight loop of bf16 GEMMs on one compute queue
while a second thread copies pageable host memory to the GPU [1].

- 7.3.11 as it is: the hang leaves the card wedged until a reboot, or
  until a full reset is forced through amdgpu_gpu_recover in debugfs.
- 7.3.11 with this version: ten forced hangs, ten recoveries, each with
  "shader still busy after compute pipe reset, GRBM_STATUS 0xa840782c",
  a MODE1 reset and "GPU reset(N) succeeded!"; GEMMs ran normally
  afterwards. Three of the hangs were with no display on the card, two
  with a monitor on it while the desktop was rendered on the iGPU,
  three with the whole desktop rendered on the card, and two in a
  QEMU/KVM guest with the card passed through by vfio-pci.
- In one of the runs with a monitor on the card, the hang was caught by
  a job timeout on kernel ring comp_1.1.0 instead of by KFD: the check
  made the ring reset fail and the job timeout handler reset the GPU. A
  second later MES did not answer REMOVE_QUEUE for the test process's
  queues and KFD started a second MODE1 reset; both resets succeeded.
- In the same guest with the stock 7.3.11 driver the card stayed
  wedged; rebooting the guest recovered it (vfio-pci resets it by FLR).
- Another user applied v3 to a 7.4.0 kernel and reports two hangs on an
  RX 9070 XT (gfx1201, MES 0x97) recovered the same way, one from the
  reproducer and one from a real workload (a long LLM prompt prefill) [3].
- Earlier versions of the check: v3 one hang of one, v1/v2 five of five.

The same wedge is reported with Linux 7.4.0 on RX 9070 XT cards [2]. On
amd-staging-drm-next this version is compile-tested only (W=1, no
warnings). mes_v11_0_reset_hw_queue() has the same fallback after a
failed MMIO queue reset; it is not changed here because I could not test
it. After the MODE1 reset, the PyTorch profiler on this machine records
no kernel dispatches until a reboot; I have not looked into that.

[1] https://github.com/Techlm77/gfx1201-hipblaslt-workaround/blob/main/tools/hang_ab.py
[2] https://github.com/ROCm/TheRock/issues/10783
[3] https://github.com/ROCm/TheRock/issues/10783#issuecomment-8117913371
---
Changes in v4:
- Answer the sashiko review of v3: no RLC safe mode around the poll
  (its in_safe_mode flag is not refcounted and can race with the
  clock gating code; GFXOFF stays disallowed), and leave the reset
  rings to the full GPU reset when the check fails instead of testing
  and replaying them.
- Commit message: also name the kernel ring path to the full reset.
- Test notes for this version.
- Link to v3: https://patch.msgid.link/20261227-fix3-staging-v3-1-239931545192@proton.me

Changes in v3:
- Address the sashiko review of v1/v2: read GRBM_STATUS with
  RREG32_NO_KIQ (no MES lock recursion on SR-IOV), poll with
  read_poll_timeout() and sleeps instead of a udelay(1) spin, and keep
  GFXOFF disallowed and the RLC in safe mode while polling.
- Check once, after every hung queue has been reset, through a new
  check_pipe_reset callback called from amdgpu_gfx_reset_mes_compute(),
  instead of inside each queue reset.
- Subject prefix drm/amdgpu, as amdgpu_gfx.c and amdgpu_mes.h change too.
- Test notes for this version.
- Link to v2: https://patch.msgid.link/20261227-fix3-staging-v2-1-c1710869358a@proton.me

Changes in v2:
- Use my full name in From: and Signed-off-by:; no code change.
- Test notes: four forced hangs instead of three.
- Link to v1: https://patch.msgid.link/20261227-fix3-staging-v1-1-98ef9734d22e@proton.me
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 18 ++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h |  4 +++
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c  | 49 +++++++++++++++++++++++++++++----
 3 files changed, 65 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98..49ccab6c2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2588,6 +2588,7 @@ int amdgpu_gfx_reset_mes_compute(struct amdgpu_device *adev,
 	}
 
 	guard(mutex)(&adev->gfx.mec.reset_mutex);
+	adev->mes.pipe_reset_needs_check = false;
 	/* stop the drm schedulers for all compute queues */
 	amdgpu_gfx_reset_stop_compute_scheds(adev, ring);
 	/* suspend all will determine which queues are hung.
@@ -2665,6 +2666,23 @@ int amdgpu_gfx_reset_mes_compute(struct amdgpu_device *adev,
 			goto out;
 	}
 
+	/*
+	 * A queue reset that had to fall back to a pipe reset may have left the
+	 * hung work in the shader pipeline. Check once all hung queues have been
+	 * reset, and fail so that the caller does a full GPU reset.
+	 */
+	if (adev->mes.pipe_reset_needs_check) {
+		adev->mes.pipe_reset_needs_check = false;
+		if (adev->mes.funcs->check_pipe_reset) {
+			r = adev->mes.funcs->check_pipe_reset(&adev->mes);
+			if (r) {
+				/* leave the reset rings to the full GPU reset */
+				n_deferred = 0;
+				goto out;
+			}
+		}
+	}
+
 remove_bad_queue:
 	/* MES doesn't detect any hung queue but we have a known bad queue
 	 * and it is not KCQ
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
index b29633ede..3b849c567 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h
@@ -87,6 +87,8 @@ struct amdgpu_mes {
 	uint32_t			kiq_version;
 	uint32_t			fw_version[AMDGPU_MAX_MES_PIPES];
 	bool                            enable_legacy_queue_map;
+	/* a compute queue reset fell back to a pipe reset; see check_pipe_reset */
+	bool				pipe_reset_needs_check;
 
 	uint32_t                        total_max_queue;
 	uint32_t                        max_doorbell_slices;
@@ -517,6 +519,8 @@ struct amdgpu_mes_funcs {
 	int (*reset_hw_queue)(struct amdgpu_mes *mes,
 			      struct mes_reset_queue_input *input);
 
+	int (*check_pipe_reset)(struct amdgpu_mes *mes);
+
 	int (*detect_and_reset_hung_queues)(struct amdgpu_mes *mes,
 			      struct mes_detect_and_reset_queue_input *input);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 988e05823..f2f15f6d6 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -23,6 +23,7 @@
 
 #include <linux/firmware.h>
 #include <linux/module.h>
+#include <linux/iopoll.h>
 #include "amdgpu.h"
 #include "gfx_v12_0.h"
 #include "soc15_common.h"
@@ -1200,6 +1201,33 @@ static void mes_v12_0_enable_unmapped_doorbell_handling(
 	WREG32_SOC15(GC, 0, regCP_UNMAPPED_DOORBELL, data);
 }
 
+/*
+ * After a compute queue could not be dequeued, its MEC pipe is reset. That
+ * restarts the MEC but does not clear work the queue left in the shader
+ * pipeline: a memory request of the hung queue can keep TA and SPI busy with
+ * no wave left, and every later queue hangs behind it. Called once all hung
+ * queues have been reset: wait up to usec_timeout for TA and SPI to go idle.
+ */
+static int mes_v12_0_check_pipe_reset(struct amdgpu_mes *mes)
+{
+	struct amdgpu_device *adev = mes->adev;
+	const u32 busy = GRBM_STATUS__TA_BUSY_MASK | GRBM_STATUS__SPI_BUSY_MASK;
+	u32 reg = SOC15_REG_OFFSET(GC, 0, regGRBM_STATUS);
+	u32 status;
+	int r;
+
+	/* keep GC powered while it is read */
+	amdgpu_gfx_off_ctrl(adev, false);
+	r = read_poll_timeout(RREG32_NO_KIQ, status, !(status & busy),
+			      100, adev->usec_timeout, false, reg);
+	amdgpu_gfx_off_ctrl(adev, true);
+	if (r)
+		dev_err(adev->dev,
+			"shader still busy after compute pipe reset, GRBM_STATUS 0x%08x\n",
+			status);
+	return r;
+}
+
 static int mes_v12_0_reset_hw_queue(struct amdgpu_mes *mes,
 				    struct mes_reset_queue_input *input)
 {
@@ -1211,12 +1239,20 @@ static int mes_v12_0_reset_hw_queue(struct amdgpu_mes *mes,
 						   input->me_id, input->pipe_id,
 						   input->queue_id, input->vmid,
 						   input->is_kq);
-		if (r)
-			return mes_v12_0_reset_pipe_mmio(mes, input->queue_type,
-							 input->me_id, input->pipe_id,
-							 input->queue_id, input->vmid,
-							 input->is_kq);
-		return 0;
+		if (!r)
+			return 0;
+		r = mes_v12_0_reset_pipe_mmio(mes, input->queue_type,
+					      input->me_id, input->pipe_id,
+					      input->queue_id, input->vmid,
+					      input->is_kq);
+		/*
+		 * The queue could not be dequeued. The pipe reset restarts
+		 * the MEC but may leave the queue's work stuck in the shader:
+		 * have it checked once all hung queues have been reset.
+		 */
+		if (!r && input->queue_type == AMDGPU_RING_TYPE_COMPUTE)
+			mes->pipe_reset_needs_check = true;
+		return r;
 	}
 
 	memset(&mes_reset_queue_pkt, 0, sizeof(mes_reset_queue_pkt));
@@ -1364,6 +1400,7 @@ static const struct amdgpu_mes_funcs mes_v12_0_funcs = {
 	.resume_gang = mes_v12_0_resume_gang,
 	.misc_op = mes_v12_0_misc_op,
 	.reset_hw_queue = mes_v12_0_reset_hw_queue,
+	.check_pipe_reset = mes_v12_0_check_pipe_reset,
 	.invalidate_tlbs_pasid = mes_v12_0_inv_tlbs_pasid,
 	.detect_and_reset_hung_queues = mes_v12_0_detect_and_reset_hung_queues,
 	.enable_dbgext_irq = mes_v12_0_enable_dbgext_irq,

---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261227-fix3-staging-e6960543b721

Best regards,
--  
Dominic Jackson Young <dominicy77@proton.me>


