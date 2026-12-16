Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C44606A32F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FEl+K8ZE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B39B6112658;
	Wed, 16 Dec 2026 09:39:09 +0000 (UTC)
X-Greylist: delayed 104649 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 08:12:24 UTC
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D3A81124E8;
 Wed, 16 Dec 2026 08:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dE
 dU6nIRLVbGx8g9wSir9oc5EIeQBNMQI7EDNibLCng=; b=FEl+K8ZEhORFNc8G62
 OSHSVYJ5ISCFWQLYHNyBse/r0jgCw8uc5eh40a57x6MF1pLav95hNEBA4MEIjddW
 QsZFwfLwzP/gw7sw66lhOjX4x6rid84WLT3iGVAT//vF4UHXh7VgDDYYZ37pHt8F
 RuAlG7GuXplpihhwrXu9V4C44=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD33x3RRyJriTJhPA--.61231S2; 
 Wed, 16 Dec 2026 16:12:02 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Emily Deng <Emily.Deng@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v3 1/2] drm/amdgpu: bound SR-IOV mailbox ACK clear poll on
 disconnect
Date: Wed, 16 Dec 2026 16:11:58 +0800
Message-ID: <20261216081159.412983-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD33x3RRyJriTJhPA--.61231S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtFWxXw1UGFy7GFyDWF4xtFb_yoW3ZrW7pF
 W8Wa98tFWDZF17W3WFq3WDZr1ay3yxX3yxtw1akryDWa45Zr9Ivr95Jw10vF97WrZ7CF4x
 AFZrWa95ua1qvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbtxhUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hRqumsiR9TdUQAA38
X-Mailman-Approved-At: Wed, 16 Dec 2026 09:39:08 +0000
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

Split the pre-send ACK-clear wait into
xgpu_{ai,nv}_mailbox_wait_ack_clear() and the transmit/poll_ack() step
into xgpu_{ai,nv}_mailbox_send_msg() while keeping
xgpu_{ai,nv}_mailbox_trans_msg() invoking both for .trans_msg and
ready_to_reset(). In wait_ack_clear(), exit immediately with -ENODEV when
pci_dev_is_disconnected(adev->pdev) is true and bound the ACK-clear wait
with AI/NV_MAILBOX_POLL_ACK_TIMEDOUT returning -ETIME (matching other
mailbox timeouts and avoiding AMDGPU_RETRY_SRIOV_RESET() retries). Abort
xgpu_{ai,nv}_send_access_requests*() early on -ENODEV or -ETIME from
wait_ack_clear() while preserving the existing post-send poll_ack()
"continue" fallback.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 48527e5296ed ("drm/amdgpu: refactoring mailbox to fix TDR handshake bugs(v2)")
Fixes: 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Return -ETIME instead of -ETIMEDOUT on TRN_MSG_ACK clear timeout,
  matching all other mailbox timeouts and avoiding
  AMDGPU_RETRY_SRIOV_RESET() retries (Emily Deng).
- Split xgpu_{ai,nv}_mailbox_wait_ack_clear() and
  xgpu_{ai,nv}_mailbox_send_msg() so xgpu_{ai,nv}_send_access_requests*()
  aborts early on pre-send -ENODEV or -ETIME without altering the
  existing post-send poll_ack() "continue" fallback (Emily Deng).

v2: https://lore.kernel.org/r/20261215030755.276310-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c | 47 +++++++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 43 +++++++++++++++++++++---
 2 files changed, 78 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
index e9e3bf792..fe36e1f52 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
@@ -126,27 +126,44 @@ static int xgpu_ai_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 	return -ETIME;
 }
 
-static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
-	      enum idh_request req, u32 data1, u32 data2, u32 data3)
+static int xgpu_ai_mailbox_wait_ack_clear(struct amdgpu_device *adev)
 {
-	u32 reg;
-	int r;
+	unsigned long end = jiffies + msecs_to_jiffies(AI_MAILBOX_POLL_ACK_TIMEDOUT);
 	uint8_t trn;
 
 	/* IMPORTANT:
 	 * clear TRN_MSG_VALID valid to clear host's RCV_MSG_ACK
 	 * and with host's RCV_MSG_ACK cleared hw automatically clear host's RCV_MSG_ACK
 	 * which lead to VF's TRN_MSG_ACK cleared, otherwise below xgpu_ai_poll_ack()
-	 * will return immediatly
+	 * will return immediately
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
+				return -ETIME;
+			}
 			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
 			msleep(1);
 		}
-	} while(trn);
+	} while (trn);
+
+	return 0;
+}
+
+static int xgpu_ai_mailbox_send_msg(struct amdgpu_device *adev,
+				    enum idh_request req, u32 data1,
+				    u32 data2, u32 data3)
+{
+	u32 reg;
+	int r;
 
 	reg = RREG32_NO_KIQ(SOC15_REG_OFFSET(NBIO, 0,
 					     mmBIF_BX_PF0_MAILBOX_MSGBUF_TRN_DW0));
@@ -173,12 +190,28 @@ static int xgpu_ai_mailbox_trans_msg (struct amdgpu_device *adev,
 	return r;
 }
 
+static int xgpu_ai_mailbox_trans_msg(struct amdgpu_device *adev,
+				     enum idh_request req, u32 data1,
+				     u32 data2, u32 data3)
+{
+	int r = xgpu_ai_mailbox_wait_ack_clear(adev);
+
+	if (r)
+		return r;
+
+	return xgpu_ai_mailbox_send_msg(adev, req, data1, data2, data3);
+}
+
 static int xgpu_ai_send_access_requests(struct amdgpu_device *adev,
 					enum idh_request req)
 {
 	int r;
 
-	xgpu_ai_mailbox_trans_msg(adev, req, 0, 0, 0);
+	r = xgpu_ai_mailbox_wait_ack_clear(adev);
+	if (r == -ENODEV || r == -ETIME)
+		return r;
+
+	xgpu_ai_mailbox_send_msg(adev, req, 0, 0, 0);
 
 	/* start to check msg if request is idh_req_gpu_init_access */
 	if (req == IDH_REQ_GPU_INIT_ACCESS ||
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f6e99b07c..cd0d71737 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -151,30 +151,47 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event event)
 	return -ETIME;
 }
 
-static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
-	      enum idh_request req, u32 data1, u32 data2, u32 data3)
+static int xgpu_nv_mailbox_wait_ack_clear(struct amdgpu_device *adev)
 {
-	int r;
+	unsigned long end = jiffies + msecs_to_jiffies(NV_MAILBOX_POLL_ACK_TIMEDOUT);
 	uint8_t trn;
 
 	/* IMPORTANT:
 	 * clear TRN_MSG_VALID valid to clear host's RCV_MSG_ACK
 	 * and with host's RCV_MSG_ACK cleared hw automatically clear host's RCV_MSG_ACK
 	 * which lead to VF's TRN_MSG_ACK cleared, otherwise below xgpu_nv_poll_ack()
-	 * will return immediatly
+	 * will return immediately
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
+				return -ETIME;
+			}
 			dev_err_ratelimited(adev->dev, "trn=%x ACK should not assert! wait again !\n", trn);
 			msleep(1);
 		}
 	} while (trn);
 
+	return 0;
+}
+
+static int xgpu_nv_mailbox_send_msg(struct amdgpu_device *adev,
+				    enum idh_request req, u32 data1,
+				    u32 data2, u32 data3)
+{
+	int r;
+
 	dev_dbg(adev->dev, "trans_msg req = 0x%x, data1 = 0x%x\n", req, data1);
 	WREG32_NO_KIQ(mmMAILBOX_MSGBUF_TRN_DW0, req);
 	WREG32_NO_KIQ(mmMAILBOX_MSGBUF_TRN_DW1, data1);
@@ -192,6 +209,18 @@ static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
 	return r;
 }
 
+static int xgpu_nv_mailbox_trans_msg(struct amdgpu_device *adev,
+				     enum idh_request req, u32 data1,
+				     u32 data2, u32 data3)
+{
+	int r = xgpu_nv_mailbox_wait_ack_clear(adev);
+
+	if (r)
+		return r;
+
+	return xgpu_nv_mailbox_send_msg(adev, req, data1, data2, data3);
+}
+
 static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 			enum idh_request req, u32 data1, u32 data2, u32 data3)
 {
@@ -207,7 +236,11 @@ static int xgpu_nv_send_access_requests_with_param(struct amdgpu_device *adev,
 		goto out;
 	}
 
-	r = xgpu_nv_mailbox_trans_msg(adev, req, data1, data2, data3);
+	r = xgpu_nv_mailbox_wait_ack_clear(adev);
+	if (r == -ENODEV || r == -ETIME)
+		goto out;
+	if (!r)
+		r = xgpu_nv_mailbox_send_msg(adev, req, data1, data2, data3);
 	if (r == -EBUSY) {
 		dev_warn(adev->dev, "Ras interrupt detected, dropping request 0x%x\n", req);
 		goto out;

base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.43.0

