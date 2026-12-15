Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7334606A324
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BHoLkMpU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB20310FC0E;
	Tue, 15 Dec 2026 08:05:19 +0000 (UTC)
X-Greylist: delayed 49268 seconds by postgrey-1.36 at gabe;
 Tue, 15 Dec 2026 03:08:11 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF6D610E198;
 Tue, 15 Dec 2026 03:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0N
 kBLfocsEDBJ5NgoFMclBzkraE+vLHb1sq1T6twwGI=; b=BHoLkMpUKcLSBAMNuF
 eW+SpotRHaIGgsAfna3wqRKMOAEAKAKUdAE8MynzmeCbroijh8+jU+0LE+DVxfa5
 VpgqshB2/L11qoolgD9Pd6hU6bqby6WNX7W9wihifBl69GgMhPFHv4jHwm/BGutp
 sNbXbx0VV4QkaRRTQNdTKhbM4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3X9gMryBr2kW5Pw--.26894S2; 
 Tue, 15 Dec 2026 11:07:57 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll on
 disconnect
Date: Tue, 15 Dec 2026 11:07:54 +0800
Message-ID: <20261215030755.276310-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X9gMryBr2kW5Pw--.26894S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtFW3KryxCryrWr4fXrWfuFg_yoW7XryUpF
 WxGa98trWDZF17X3WFv3WUZFnIkw4xXa4xG3WYv34Dua45Xr98Ar97Aw4jvF97GrZ7CF4I
 yrWDW3yDua12qaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKWlkUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g7RImsgrw661QAA3W
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both xgpu_ai_mailbox_trans_msg() and xgpu_nv_mailbox_trans_msg() clear
TRN_MSG_VALID and spin in an unbounded while (trn) loop until
TRN_MSG_ACK deasserts. When the PCIe device is hot-unplugged, register
reads return 0xff so trn stays asserted, hanging teardown callers such
as amdgpu_virt_request_full_gpu(adev, false) and any bad-page work
synchronously canceled during device removal. xgpu_ai_mailbox_trans_msg()
has no early exit on disconnect or timeout at all, and
xgpu_nv_mailbox_trans_msg() only exits on 0xFFFFFFFF in RCV_DW0 or
IDH_RAS_ERROR_DETECTED, which fails if the PF leaves TRN_MSG_ACK
asserted while the device is still responsive or if RCV_DW0 differs.

Exit immediately with -ENODEV when pci_dev_is_disconnected(adev->pdev)
is true, bound the ACK-clear wait with the existing
AI/NV_MAILBOX_POLL_ACK_TIMEDOUT deadline returning -ETIMEDOUT, and abort
xgpu_{ai,nv}_send_access_requests*() early on -ENODEV or -ETIMEDOUT
without altering the normal poll_ack() -ETIME fallback or adev->shutdown
teardown handshakes.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 48527e5296ed ("drm/amdgpu: refactoring mailbox to fix TDR handshake bugs(v2)")
Fixes: 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Split out bounding of xgpu_{ai,nv}_mailbox_trans_msg() ACK-clear polling
  on PCI disconnect / timeout as patch 1/2, per Sashiko review of v1.
- Rebased onto amd-staging-drm-next.

v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c | 16 ++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 12 ++++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
index e9e3bf792..77c911965 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
@@ -129,6 +129,7 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
 	      enum idh_request req, u32 data1, u32 data2, u32 data3)
 {
+	unsigned long end = jiffies + msecs_to_jiffies(AI_MAILBOX_POLL_ACK_TIMEDOUT);
 	u32 reg;
 	int r;
 	uint8_t trn;
@@ -140,13 +141,22 @@ static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
 	 * will return immediatly
 	 */
 	do {
+		if (pci_dev_is_disconnected(adev->pdev))
+			return -ENODEV;
+
 		xgpu_ai_mailbox_set_valid(adev, false);
 		trn = xgpu_ai_peek_ack(adev);
 		if (trn) {
+			if (time_after(jiffies, end)) {
+				dev_err(adev->dev,
+					"TRN_MSG_ACK did not clear in %d msec\n",
+					AI_MAILBOX_POLL_ACK_TIMEDOUT);
+				return -ETIMEDOUT;
+			}
 			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
 			msleep(1);
 		}
-	} while(trn);
+	} while (trn);
 
 	reg = RREG32_NO_KIQ(SOC15_REG_OFFSET(NBIO, 0,
 					     mmBIF_BX_PF0_MAILBOX_MSGBUF_TRN_DW0));
@@ -178,7 +188,9 @@ static int xgpu_ai_send_access_requests(struct amdgpu_device *adev,
 {
 	int r;
 
-	xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
+	r = xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
+	if (r == -ENODEV || r == -ETIMEDOUT)
+		return r;
 
 	/* start to check msg if request is idh_req_gpu_init_access */
 	if (req == IDH_REQ_GPU_INIT_ACCESS ||
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f6e99b07c..f1db943db 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -154,6 +154,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
 	      enum idh_request req, u32 data1, u32 data2, u32 data3)
 {
+	unsigned long end = jiffies + msecs_to_jiffies(NV_MAILBOX_POLL_ACK_TIMEDOUT);
 	int r;
 	uint8_t trn;
 
@@ -164,12 +165,21 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
 	 * will return immediatly
 	 */
 	do {
+		if (pci_dev_is_disconnected(adev->pdev))
+			return -ENODEV;
+
 		if (xgpu_nv_rcvd_ras_intr(adev))
 			return -EBUSY;
 
 		xgpu_nv_mailbox_set_valid(adev, false);
 		trn = xgpu_nv_peek_ack(adev);
 		if (trn) {
+			if (time_after(jiffies, end)) {
+				dev_err(adev->dev,
+					"TRN_MSG_ACK did not clear in %d msec\n",
+					NV_MAILBOX_POLL_ACK_TIMEDOUT);
+				return -ETIMEDOUT;
+			}
 			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
 			msleep(1);
 		}
@@ -212,6 +222,8 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 		dev_warn(adev->dev, "Ras interrupt detected, dropping request 0x%x\n", req);
 		goto out;
 	}
+	if (r == -ENODEV || r == -ETIMEDOUT)
+		goto out;
 
 	switch (req) {
 	case IDH_REQ_GPU_INIT_ACCESS:

base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.43.0

