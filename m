Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEF3606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ijEu9vep
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5EAC10E5A3;
	Wed, 23 Dec 2026 08:07:59 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011005.outbound.protection.outlook.com
 [40.93.194.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1F2B10E5A3
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:07:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zE9AAdfhlUvJtLUnd2itlYjmJF0k465ieW8fWCgYocawNarjmEt+e67spNmVtL09rwhhfkWlSp0KGRf+nurVCHBQoalgEZ+Wts/1emXuq7LCYwyf3FYi3fCGQQlAPfPXMOvZeDktaXZ4DzL/tcTdqQWCIdWGYTt8rKwG0UT33Y+G/HODGRecHCNDHLCCRM1gLlmXmaHqoJSoAbBV5Ag5zYNdtFHQjOIKDDv3qhAQ8TCwQszw6paIwajV0KurMayYMx80qRetJnZZkGkh5rDszdDgG/+zZrp4eekq+bLvsMh+rsSkKZhFgXdHhWmtNOEoSZ160aQxNRtY16tjC2DRiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FyzBTbqn4uX8x+/nx6QUqrgvardWNnpPV0P9L8JFKVU=;
 b=Vqk9iTssHwHq06c7tqCQxhWd/4wHIxjc1/5/htY9iXiiapc2v4Y93fw/Wi/PpjEfG0XGLY+DVKOhNfdkkEX4qK5NuxA/LMOu5yirDS5DakNWjarGucisksk2SmyOUC5BP1VIIr7Yznfe4PdFz448tByvUCb0q97WrMEfEBzZpHRO7wj0Nk3bGxV4rodc0rY6os+GE3aA7xkjdQCXc4rPwsy2FjrhFSVmmkApKvfgp88teZxHsQ15bbJ7LDJ0hfnq2LKMrKYbLsKKg6DFn37BrMJ5qDCowWqJB2hPCsFDsbrrzL4AZAkmrpuNj47fRYxnTlWhFVuE3w2DX1jV6autjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FyzBTbqn4uX8x+/nx6QUqrgvardWNnpPV0P9L8JFKVU=;
 b=ijEu9vepDP8oUJZtH7ZTyvoUJMiMlW54ghGmGnKnu6/yRd8tMeHM+fi53xON8T24Y5dq+MmrnkmotBu8m74wuFBXRnY3PDqvLg4letsyTxoLvY+w14d+wJA9RoMHe89qeXxkPliZ9cmoSm49Xc3Ai/yOYzlOXLyHRhYOqGYlSVA=
Received: from BN8PR04CA0042.namprd04.prod.outlook.com (2603:10b6:408:d4::16)
 by SA0PR12MB4493.namprd12.prod.outlook.com (2603:10b6:806:72::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 08:07:49 +0000
Received: from BN1PEPF00018549.namprd05.prod.outlook.com
 (2603:10b6:408:d4:cafe::29) by BN8PR04CA0042.outlook.office365.com
 (2603:10b6:408:d4::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 08:07:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN1PEPF00018549.mail.protection.outlook.com (10.167.248.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:07:49 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 02:07:48 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 00:07:48 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 02:07:47 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH 1/2] drm/amdgpu/userq: avoid deadlock with GPU reset on queue
 unmap
Date: Wed, 23 Dec 2026 16:07:25 +0800
Message-ID: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018549:EE_|SA0PR12MB4493:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a11d493-1c13-47a9-1a2c-08df60cbd5c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|82310400026|1800799024|36860700016|56012099006|261009223327099003|261021121427099003|261009220027099003|261009223027099003|261009221227099003|10067099003|261009221727099003|261021123027099003|11063799006|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|261026121527099003|18002099003;
X-Microsoft-Antispam-Message-Info: jHNu0adkG1ac+UnPMFxdyvqBcSTDtr++ztpEo7yu+iL8GzAosyd394dItq+RkJAI2aHusS1pR8X5N839tBp/KD5luMDeEtJFKTl0rNrUGeEt25Q6i0sO8CpfFAE3A5EEo+nclzy/f+hfyRetLSMgFDiNExGP47ctUB8s+w6bD+Ywiuehv3m4lJVQv8wFWAAdajh+lA/XyAC6YSxcL0Cvbxg8sESxHZOlSjTpzZ//B7rSkElsnuBo2Qc6VVBbIpa+dsv0W4/0UqgJ9J36Jxx/nAecZeJ2cHBEIhzCOMlIZ/EVbZZ7g6ynOGVjGthYV+io7TKzswO/EN4dXrtLYkXRyDsF53AUrsf2TlHw40czC8e5BhmZTgbzv7Tip3Pjdg85b8U4BfZ7bz3fcP/PWrj6pvbaFEp4LKdwZdSeWk2RmVDjnmE5mwyzYvj1W4xckOy2fdt5qiKYfDKgyhl7+ves6yCVrxP+drtRq3aeYssnz6vz0yN2VNAXDf7AXXj/z7844kfWnqW7T18/qF8a44PcX/dxccv3elmRRfnnBFaG1RgFfFtABPR23K7/le3laqAd5PC4aIh0igdU2Ue6qkRrS0MeWN+vZZTIcof5DmqOemdp1kQAriebcwO+x/IHWvb6mlC+nhfn/KKAYMcCeIAlemRAKnLGvLSzPejW7Hi3PT/UH8r+badflOoZBcOH+0X/uCQSnGnqCw0PrjjoC4G5Rg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(56012099006)(261009223327099003)(261021121427099003)(261009220027099003)(261009223027099003)(261009221227099003)(10067099003)(261009221727099003)(261021123027099003)(11063799006)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FAlJH6Iu9tdTnQ0r3lzKMqB7g8IOUPbiWpWPbBmM0evfJxBzmYnx1JXZjRmH5/dVd22EzZYhslQbZqOAPUk3iObrEDO3IqywMyr0Xla8S1TECq+Xftn06rpx106w867LFLEzfmQNf2bcxlns/AbBz5tTaSddUgNvX824gQuxpG71yO9Y71rRxMcuPmhLIwUTWQKWKHqx0wxNseyhsd/cx5ziIDxc4YWrb8P2QwyyYNL5ZtV8JqouR7IFYn2k7dRm3gy3oM8a1u+XYfYt68dGPr4ERzeBXCDAq7CZHmBRrroDY4BIFaB8lTbu8WIPqX8JFnzOgfmiEGFAkv/6ffuelwERlXbK8+hsq/CaA2f4qJndRe4y9Up6Goiy2kypstJXfII3u+JAb3dsFKMYqpOuF0VEHK54vSwqPrnyoMCRMaZTR1x1wpxeQ8AlqAohjxqZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:07:49.0524 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a11d493-1c13-47a9-1a2c-08df60cbd5c4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018549.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4493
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Queue unmap can deadlock with GPU recovery through userq_mutex and
the reset-domain semaphore when isolation is enabled.

Use down_read_trylock() and wait outside userq_mutex before retrying.
Keep the eviction fence unsignaled until eviction completes.

CC:Prike Liang <Prike.Liang@amd.com>
CC:Vitaly Prosyak <vitaly.prosyak@amd.com>
CC:Alex Deucher <alexander.deucher@amd.com>
CC:Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 .../drm/amd/amdgpu/amdgpu_eviction_fence.c    | 15 ++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 59 +++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h     |  2 +-
 3 files changed, 50 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
index fd298fc22876..c4cbf141929a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eviction_fence.c
@@ -24,6 +24,7 @@
 #include <linux/sched.h>
 #include <drm/drm_exec.h>
 #include "amdgpu.h"
+#include "amdgpu_reset.h"
 
 static const char *
 amdgpu_eviction_fence_get_driver_name(struct dma_fence *fence)
@@ -65,7 +66,9 @@ amdgpu_eviction_fence_suspend_worker(struct work_struct *work)
 	struct amdgpu_userq_mgr *uq_mgr = &fpriv->userq_mgr;
 	struct dma_fence *ev_fence;
 	bool cookie;
+	int r;
 
+retry:
 	mutex_lock(&uq_mgr->userq_mutex);
 
 	/* Fence waits are not allowed in a fence signalling critical section. */
@@ -79,17 +82,25 @@ amdgpu_eviction_fence_suspend_worker(struct work_struct *work)
 	cookie = dma_fence_begin_signalling();
 
 	ev_fence = amdgpu_evf_mgr_get_fence(evf_mgr);
-	amdgpu_userq_evict(uq_mgr);
+	r = amdgpu_userq_evict(uq_mgr);
 
 	/*
 	 * Signaling the eviction fence must be done while holding the
 	 * userq_mutex. Otherwise we won't resume the queues before issuing the
 	 * next fence.
 	 */
-	dma_fence_signal(ev_fence);
+	if (!r)
+		dma_fence_signal(ev_fence);
 	dma_fence_end_signalling(cookie);
 	dma_fence_put(ev_fence);
 
+	if (r) {
+		mutex_unlock(&uq_mgr->userq_mutex);
+		down_read(&uq_mgr->adev->reset_domain->sem);
+		up_read(&uq_mgr->adev->reset_domain->sem);
+		goto retry;
+	}
+
 	if (!evf_mgr->shutdown)
 		schedule_delayed_work(&uq_mgr->resume_work, 0);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c841..927c0ba74826 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -383,8 +383,7 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 		adev->userq_funcs[queue->queue_type];
 	int r;
 
-	/* The reset changes the queue state and the MES is unusable meanwhile */
-	guard(rwsem_read)(&adev->reset_domain->sem);
+	lockdep_assert_held_read(&adev->reset_domain->sem);
 	if ((queue->state == AMDGPU_USERQ_STATE_MAPPED) ||
 	    (queue->state == AMDGPU_USERQ_STATE_PREEMPTED)) {
 		trace_amdgpu_userq_state_start(queue);
@@ -440,15 +439,6 @@ static void amdgpu_userq_wait_for_last_fence(struct amdgpu_usermode_queue *queue
 	dma_fence_wait(f, false);
 }
 
-static void amdgpu_userq_detach_doorbell(struct amdgpu_usermode_queue *queue)
-{
-	struct amdgpu_device *adev = queue->userq_mgr->adev;
-
-	down_read(&adev->reset_domain->sem);
-	xa_erase_irq(&adev->userq_doorbell_xa, queue->doorbell_index);
-	up_read(&adev->reset_domain->sem);
-}
-
 /**
  * amdgpu_userq_ensure_ev_fence - ensure a valid, unsignaled eviction fence exists
  * @uq_mgr: the usermode queue manager for this process
@@ -574,20 +564,27 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr, struct amdgpu_usermode_que
 	trace_amdgpu_userq_destroy_start(queue);
 
 	cancel_delayed_work_sync(&uq_mgr->resume_work);
+	amdgpu_userq_wait_for_last_fence(queue);
+#if defined(CONFIG_DEBUG_FS)
+	debugfs_remove_recursive(queue->debugfs_queue);
+#endif
+retry:
 	/* Cancel before taking userq_mutex: cancel_delayed_work_sync() waits
 	 * for any running instance, which itself takes userq_mutex.
 	 */
 	cancel_delayed_work_sync(&queue->hang_detect_work);
 
 	mutex_lock(&uq_mgr->userq_mutex);
-	amdgpu_userq_wait_for_last_fence(queue);
-
-	amdgpu_userq_detach_doorbell(queue);
-
-#if defined(CONFIG_DEBUG_FS)
-	debugfs_remove_recursive(queue->debugfs_queue);
-#endif
+	if (!down_read_trylock(&adev->reset_domain->sem)) {
+		mutex_unlock(&uq_mgr->userq_mutex);
+		/* The final put must finish teardown. Wait outside userq_mutex. */
+		down_read(&adev->reset_domain->sem);
+		up_read(&adev->reset_domain->sem);
+		goto retry;
+	}
+	xa_erase_irq(&adev->userq_doorbell_xa, queue->doorbell_index);
 	r = amdgpu_userq_unmap_helper(queue);
+	up_read(&adev->reset_domain->sem);
 	atomic_dec(&uq_mgr->userq_count[queue->queue_type]);
 	amdgpu_userq_fence_driver_free(queue);
 	queue->fence_drv = NULL;
@@ -1357,6 +1354,9 @@ amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
 	unsigned long queue_id;
 	int ret = 0, r;
 
+	if (!down_read_trylock(&uq_mgr->adev->reset_domain->sem))
+		return -EAGAIN;
+
 	/* Try to unmap all the queues in this process ctx */
 	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
 		r = amdgpu_userq_unmap_helper(queue);
@@ -1364,6 +1364,8 @@ amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
 			ret = r;
 	}
 
+	up_read(&uq_mgr->adev->reset_domain->sem);
+
 	if (ret) {
 		drm_file_err(uq_mgr->file,
 			     "Couldn't unmap all the queues, eviction failed ret=%d\n", ret);
@@ -1371,7 +1373,7 @@ amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
 					     &uq_mgr->reset_work);
 		flush_work(&uq_mgr->reset_work);
 	}
-	return ret;
+	return 0;
 }
 
 void
@@ -1390,10 +1392,10 @@ amdgpu_userq_wait_for_signal(struct amdgpu_userq_mgr *uq_mgr)
 	}
 }
 
-void
+int
 amdgpu_userq_evict(struct amdgpu_userq_mgr *uq_mgr)
 {
-	amdgpu_userq_evict_all(uq_mgr);
+	return amdgpu_userq_evict_all(uq_mgr);
 }
 
 int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr, struct drm_file *file_priv,
@@ -1478,18 +1480,29 @@ int amdgpu_userq_suspend(struct amdgpu_device *adev)
 	unsigned long queue_id;
 	int r;
 
+retry:
 	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
 		uqm = queue->userq_mgr;
 		cancel_delayed_work_sync(&uqm->resume_work);
 		guard(mutex)(&uqm->userq_mutex);
-		if (adev->in_s0ix)
+		if (adev->in_s0ix) {
 			r = amdgpu_userq_preempt_helper(queue);
-		else
+		} else {
+			if (!down_read_trylock(&adev->reset_domain->sem))
+				goto wait_for_reset;
 			r = amdgpu_userq_unmap_helper(queue);
+			up_read(&adev->reset_domain->sem);
+		}
 		if (r)
 			return r;
 	}
 	return 0;
+
+wait_for_reset:
+	/* Wait outside userq_mutex, then look up the queues again. */
+	down_read(&adev->reset_domain->sem);
+	up_read(&adev->reset_domain->sem);
+	goto retry;
 }
 
 int amdgpu_userq_resume(struct amdgpu_device *adev)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index bc763da006bd..fc858f0fca5c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -168,7 +168,7 @@ void amdgpu_userq_mgr_cancel_resume(struct amdgpu_userq_mgr *userq_mgr);
 void amdgpu_userq_mgr_fini(struct amdgpu_userq_mgr *userq_mgr);
 
 void amdgpu_userq_wait_for_signal(struct amdgpu_userq_mgr *uq_mgr);
-void amdgpu_userq_evict(struct amdgpu_userq_mgr *uq_mgr);
+int amdgpu_userq_evict(struct amdgpu_userq_mgr *uq_mgr);
 
 void amdgpu_userq_ensure_ev_fence(struct amdgpu_userq_mgr *userq_mgr,
 				  struct amdgpu_eviction_fence_mgr *evf_mgr);
-- 
2.50.1

