Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB993606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 04:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP4RbBmv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ECF410E0E9;
	Sun, 27 Dec 2026 04:07:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35DD010E04C
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 04:07:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7DAC943317;
 Sun, 27 Dec 2026 04:07:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798344445;
 b=BXzl9N9mqKkwufqXEnpPwfVvRHYCZJGoD4NCnV+ESoFRZxT12kIAItBwmTF08u3jyQzD
 ChUxj2xdOOawpsfu/Zyt9JMRG+LWn8SmYGklxMOaSPRlsjRlhQ8EznjtlPJe8AT5pTh6F
 c/jltFVqpq2SQlnUiC0gfQJbO/RPVF8ksSEvu2dVaJc45Xlfjambe4UOlIyIzsyZlcyAk
 wyvX3GtyZOMVFWJxnrRyQW+8I1gRcFBx4rM5WQrQAC9eidPgO9+pJiQ6qjRO9o6C/bv0o
 hHvpKHFJ05zmkN7XEaAtwb2tDB0IP3UnmCncKNCSeOhpPXYC8ShPAyesVh3P+wTUyJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798344445;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=EYcDpXu7bFmmPJH1o0d2nUBRGTa09NgocoAYXzt44u4=;
 b=cNenmEj6L4Xld6KL3PfVnhajuJGKEjzh6SpV344PhcPxq/X4tHX+BtVqNK5HE/7UteeL
 h63r72pR+pnLAPLcJX40SSya+t90CAnKVhtB+kew8PpBHe+BOsaOq7FoYisHSHPp6R14M
 ikMEYsbn9on9BwaR8e0KYSfovhVpG0xtRHfCj932VIm6LPYAbvpCo8/bRIXsrTPS6whxF
 W25G6ehlN8C3KPSub3/CyCWWLyjCDUJpKsjZFC2uFcpVOBffqK4IFI8ItyXolRlDEZycR
 CVKb3QQOX4eoyOKFvkrMBRpOoVN9gdISS/vNXXo13Uz+T1Cd1IE8EiustFUG56so4hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9B9B91F000DB;
 Sun, 27 Dec 2026 04:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798344445;
 bh=EYcDpXu7bFmmPJH1o0d2nUBRGTa09NgocoAYXzt44u4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=NP4RbBmvDVzQt8fb36VsF6jzxzyKi7JwUfsSeuqfnOzIDprhe9oERJVKUGpeNgQYJ
 Vd/+xETVpAIbe8c7fFZ4Z9uLhMNEq61Isbfp7WypS+lSN7WidU6bH7AdXOwTbQsq9Y
 iON+QcyV4WDIVJh888IYL2a5nCbY4R2fAf4gm8Nzk6JzWyqjc3VUXJpa3SLHTTA/Bo
 nDi33Ei5332b3VZVbZOQebacV0iwJgXMKkx2K/9M/oSGWVL/slOqQC3812xutRErB5
 Gg3lS/z3+zvtyB7/1YC5VIS+HZjSRZDjYDW81HH3RNSdriWujbt3MM/3kYIzkkquxB
 i9kjOGpkhKtuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EB9A257F31;
 Sun, 27 Dec 2026 04:07:23 +0000 (UTC)
From: Dominic Jackson Young via B4 Relay
 <devnull+dominicy77.proton.me@kernel.org>
Date: Sun, 27 Dec 2026 04:06:27 +0000
Subject: [PATCH v3] drm/amdgpu: escalate if shader stays busy after a
 compute pipe reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-fix3-staging-v3-1-239931545192@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ7CIBAGX6XhLKYsLRRPvofx0J9ti4nQABJN0
 3cX6sWLHif7zexKPDqNnpyKlTiM2mtrEvBDQfq5NRNSPSQmUIJgAJKO+smpD+2kzURRKFHWFe8
 kMJKUxWG677nL9cP+0d2wD7mRF7P2wbrX/i+yvPuRjowyqhocleTVAIDnxdlgzfGOJKcj/JMhy
 T2TrGyE4nXTfsvbtr0BFlCCAvcAAAA=
X-Change-ID: 20261227-fix3-staging-e6960543b721
To: amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Jesse Zhang <jesse.zhang@amd.com>, Armas Spann <zappel@simple-co.de>, 
 Felix Kuehling <Felix.Kuehling@amd.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798344443; l=10350;
 i=dominicy77@proton.me; s=default; h=from:subject:message-id;
 bh=Nw/b80PcJ3nlU9DUam0yCdzFxwnWfuoBuF/idY7fswc=;
 b=kqMZeIo85x0eWmqYXEtLYB4ad+j7/rCFuiYSKFb6RiTf5MxXuUZ7/SPoF6WOKvr7T8cYVgzGR
 r2o66Z+Fxk9BBI+AkzDO9zfodbt53UWd6m0m9uZ9ULcmvuKoMphQ4rU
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
SPI to go idle, with GFXOFF disallowed and the RLC in safe mode, reading
GRBM_STATUS without KIQ and sleeping between reads. If the shader stays
busy, the reset fails and the existing path escalates to a full GPU reset
(KFD: reset_queues_mes() fails, remove_queue_mes_on_reset_option() calls
kfd_hws_hang()). Other work on the GPU can keep TA or SPI busy as well;
the cost is then a full reset where a queue is already stuck.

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
- 7.3.11 with this version: one forced hang in seven 10-minute runs,
  followed by "shader still busy after compute pipe reset, GRBM_STATUS
  0xa840782c", "MES might be in unrecoverable state, issue a GPU reset",
  a MODE1 reset and "GPU reset(1) succeeded!". The five runs after it
  (about 35 million GEMMs) went normally.
- 7.3.11 with the v1/v2 check (the same test, run per queue): five forced
  hangs out of five recovered the same way, and GEMMs afterwards matched
  the CPU.

The same wedge is reported with Linux 7.4.0 on RX 9070 XT cards [2]. On
amd-staging-drm-next this version is compile-tested only (W=1, no
warnings). mes_v11_0_reset_hw_queue() has the same fallback after a
failed MMIO queue reset; it is not changed here because I could not test
it. After the MODE1 reset, the PyTorch profiler on this machine records
no kernel dispatches until a reboot; I have not looked into that.

[1] https://github.com/Techlm77/gfx1201-hipblaslt-workaround/blob/main/tools/hang_ab.py
[2] https://github.com/ROCm/TheRock/issues/10783
---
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 15 ++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h |  4 +++
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c  | 51 +++++++++++++++++++++++++++++----
 3 files changed, 64 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 225815e98..da5411741 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2588,6 +2588,7 @@ int amdgpu_gfx_reset_mes_compute(struct amdgpu_device *adev,
 	}
 
 	guard(mutex)(&adev->gfx.mec.reset_mutex);
+	adev->mes.pipe_reset_needs_check = false;
 	/* stop the drm schedulers for all compute queues */
 	amdgpu_gfx_reset_stop_compute_scheds(adev, ring);
 	/* suspend all will determine which queues are hung.
@@ -2665,6 +2666,20 @@ int amdgpu_gfx_reset_mes_compute(struct amdgpu_device *adev,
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
+			if (r)
+				goto out;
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
index 988e05823..34cbbe716 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -23,6 +23,7 @@
 
 #include <linux/firmware.h>
 #include <linux/module.h>
+#include <linux/iopoll.h>
 #include "amdgpu.h"
 #include "gfx_v12_0.h"
 #include "soc15_common.h"
@@ -1200,6 +1201,35 @@ static void mes_v12_0_enable_unmapped_doorbell_handling(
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
+	/* keep GC powered and its clocks ungated while it is read */
+	amdgpu_gfx_off_ctrl(adev, false);
+	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
+	r = read_poll_timeout(RREG32_NO_KIQ, status, !(status & busy),
+			      100, adev->usec_timeout, false, reg);
+	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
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
@@ -1211,12 +1241,20 @@ static int mes_v12_0_reset_hw_queue(struct amdgpu_mes *mes,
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
@@ -1364,6 +1402,7 @@ static const struct amdgpu_mes_funcs mes_v12_0_funcs = {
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


