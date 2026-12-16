Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9326F606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bdvNDdDF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 217E9112504;
	Wed, 16 Dec 2026 08:14:42 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011009.outbound.protection.outlook.com [40.107.208.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFC331124FE
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQvkiJR/AQP0HAu8FRjrCTvfxugmr3mKI2zbAHJiDPgeFgqv4kFj8eF8RmzCBZq/Kxvhuc1sf049olJNwenhyVPJMdpv5jwEajjI+8rgVR3B9Gp0opDWtAYloeMc0H4xsDiM69a5T2vlBKnEsN1/RRg0Bg9/zCcD16OkmeyWzbozaYEIETyNeiFDUH9Mc41DhHE7UgKr08wpGBPj14ccWE6/yuyCO0IFS4XzuWpM3yPJSbgljfWaoHE4Xajou7laEhp7b5rUqpyYJMdm2Vu1AkyyF6olttqjJd3nvaR4LZngA3X7p+54J4cJZWTQLrzX/1ExavF0cPG6OfOOkbl/cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qtMj2QyQ/2VVOzbLeC1pn52Hfpczp8T7Wm+6Q0OcOZc=;
 b=ZTuTIiPHbBjmI9SViZ95SaSoAPJASp3txbvw8S93P3/5G+suv8ITUVO+j7bL7ph3CchTwTY4mylsfFYl91z3LD+f6CL8M9HAh9gp/zKKE9XtsFTNMvQxUkXyZYkhyDCXJwBn/C0NAzeanlEhHtZ/0jeL6YgHztoMXBoSjfxABv0Ofchz8I33r3CwZfsmWml8boNUhrOK0rHxUAinC3dYm9d7Q3Dhbn62/K4tbICo6rHaDpDsWpPH7pqoe4htmoqdgwjgKfNmgIaqVnTQSXFCL/ifbfk9exuuW/Y5dgfNKaZRrF+9iUfV7jz3me7HFFCrjrg61LSTnnpvZ8+e+YhGGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qtMj2QyQ/2VVOzbLeC1pn52Hfpczp8T7Wm+6Q0OcOZc=;
 b=bdvNDdDFBz4rN808P1lZMOaA+i8Tzz2YpYY3NgqudV+/MCIXBMHXBhou8485NoIzed9kAgZBm3YQomkS4Nn7QDQlqK7t2k82Ne5mfgnZHh6oYCHTlGIfYF2SPK9hp/JfU8dk4M6ujlSPB7w0SNELKZ6Cwgp0hLhMc1kICFQxJ18=
Received: from BN0PR04CA0136.namprd04.prod.outlook.com (2603:10b6:408:ed::21)
 by SA0PR12MB4448.namprd12.prod.outlook.com (2603:10b6:806:94::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 08:14:31 +0000
Received: from BN3PEPF00022BCA.namprd03.prod.outlook.com
 (2603:10b6:408:ed:cafe::8d) by BN0PR04CA0136.outlook.office365.com
 (2603:10b6:408:ed::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:14:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BCA.mail.protection.outlook.com (10.167.248.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:14:31 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:14:27 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:14:26 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v6 08/14] drm/amdgpu/userq: add helpers to keep the user
 queues of one engine across a reset
Date: Wed, 16 Dec 2026 16:13:20 +0800
Message-ID: <20261216081405.1981029-8-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCA:EE_|SA0PR12MB4448:EE_
X-MS-Office365-Filtering-Correlation-Id: c7f444b2-4ee3-40ad-b19d-08df5b4c9cee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|11063799006|56012099006|6133799003|13003099007|22082099003|18002099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: kJhWSk6Jp3ZgC3qk0Bp6axdSiLQvK2A+TvoqvrDV5hR0Mq3Nx9YOn7G+RVaJ+rIBRLlXvP4G2O9VyF2Z1mzFE6OshVobLwkqKVMkX34uUH15IwPk0ONAwOnSVuIFrSvK2MYGF5b2k5tC3apha1mkjPuWBQRJb5Pm+Q0+UmGfyPeOBftVKcx2N4hg/qPDgQI9tZpjnjEIOc9IQsivpuUkj9IRcQkIihvKIg6M+V9O0BlXMdX59p9mFoRXIG352j1cpkyPgY+1UZYiyrtu/0Lc01I6ThlP03B5WsQuUaXXruxAiWxATkopHTtWPrRhHGksySdW6zoEsuVOvEAyfDLOgvZBx2bQu+qXOHU+kTll5I3f+n7eGq86I9HeM0jbabcjlXTT2KVfCp/hHpC4uBt+ijpYBxkPdDi/FeUHrxsclu5/C+1aLxxlu7YSfc+RkzUh6kj1yzKyH0EW1h13/XzcADfeLg2TPa2vLa1wHR7ZmKqtsqNHkfVh3IMjLf3GmsqZJWq0kLWyoW/tw5Cb82d4m9f2iwUdRohsQTb4IrVB7aZGL94bViikAQ+0B68iT8IbCqP7UxnT3r8poG8opQQyPJYPkQmbNL+v83I2cvvfG8w3ACEyZgzD9iGHMTClM3wPBMM0svl9bd7HXyERUKCtHQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(13003099007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: szsgY5+8w1Mfd7jiUuKvu8L0yXAxjz+B56qklb2q3GqFAETEsYbTDxpei7IQMHfgCZ3JQdTaqFtnxoA5ZsqOW/KqVZN2Fd13MNU2S1NU5Hi7d6DhfNOt1iR4MxNl+pKFAaZDyAO06QlWOYlXD7k/a9C46at8lpNKCbRsYJ5yrgf5AS3k3m+7kSJ3yU/TJH9MuS4lID7i7bxGCEZ4ft+OqiNXlEq1uQbUb+vJLZ1vHeJWxbtp+00pj1M6xC8wpY4XUStZ3SDeJJT1SJ73DsDLi8Mi+HAUsed27RAA3mzFF1vq6WKVQIZnsaRyO79kOpvFY1xqQ87PeLlpyOpdT26WQ1RKPpAvZRzuRUN2s8Nfb9+rjO3nsDzuqD0eZVtXjHxxLZL+Z7kseQ71ourf7CCha/cHkHh/JixgpmJYG05d2nmsO9/3nHg75XZ1IvllyeZL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:14:31.8003 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7f444b2-4ee3-40ad-b19d-08df5b4c9cee
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4448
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An engine reset, eg. of the gfx engine, only resets the queues of one
engine of the GFX IP; the queues of the other engines aren't reset.
amdgpu_userq_pre_reset() and amdgpu_userq_post_reset() handle all the
user queues for a full reset. Add separate helpers for the queues of one
engine, which keep them in the state they had:

- amdgpu_userq_save_hqds(), called after the MES suspend, saves the HQD
  of the mapped queues still on a HQD: the reset clears their HQD, and
  MES couldn't preempt them into their MQD. The queues MES preempted
  have their state in their MQD already.
- amdgpu_userq_restore_hqds(), called after the reset but before MES
  resumes, unmaps those queues, writes the saved HQD into their MQD and
  maps them again: MES doesn't map a queue whose HQD the reset cleared
  again on its own. The queues keep their state and their work, except
  the one the pipe executed: its work in flight depends on pipe state
  the reset cleared, it is dropped and its fences signaled.
- amdgpu_userq_clear_hqds() drops the saved HQDs for the full reset that
  follows a failed engine reset.

Keep the saved HQDs in saved_gfx_hqds[]. Check the hardware MQD address
when taking the snapshot. At restore, look up the saved doorbell and
check the fence context in case a new queue has reused the doorbell.

v2: Drop the user queue reset lock and the walk over the queues of one
    type (Christian).
v4: Rename the helpers and the saved HQD array (Timur).
v6: Save queue identity under the XArray lock. Match the fence context
    and trylock userq_mutex on restore. Erase the doorbell before
    unlocking on initial map failure.

Link: https://sashiko.dev/#/patchset/20261126093417.192538-1-Jesse.Zhang@amd.com?part=8
Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h   |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 117 +++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |   3 +
 3 files changed, 121 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index ec77f24db0e2..2942b3ab87d7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -342,6 +342,7 @@ struct amdgpu_gfx_shadow_info {
 
 /* State of a gfx HQD that a gfx engine reset clears. */
 struct amdgpu_gfx_saved_hqd {
+	u64	fence_context;
 	u32	doorbell_index;
 	u64	mqd_addr;	/* the MQD loaded in the HQD */
 	bool	on_hqd;
@@ -513,6 +514,9 @@ struct amdgpu_gfx {
 
 	/* reset mask */
 	uint32_t 			gfx_supported_reset;
+	/* HQDs of the gfx user queues, saved by an engine reset */
+	struct amdgpu_gfx_saved_hqd	saved_gfx_hqds[AMDGPU_MAX_GFX_QUEUES];
+	u32				num_saved_gfx_hqds;
 	uint32_t 			compute_supported_reset;
 
 	/* gfx off */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 902be400d2b7..272d4980d6a4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -796,8 +796,9 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 		if (r) {
 			drm_file_err(uq_mgr->file, "Failed to map Queue\n");
 			trace_amdgpu_userq_create_end(queue, r);
+			xa_erase_irq(&adev->userq_doorbell_xa, index);
 			mutex_unlock(&uq_mgr->userq_mutex);
-			goto erase_doorbell;
+			goto clean_mqd;
 		}
 	}
 
@@ -822,8 +823,6 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	args->out.queue_id = qid;
 	return 0;
 
-erase_doorbell:
-	xa_erase_irq(&adev->userq_doorbell_xa, index);
 clean_mqd:
 	uq_funcs->mqd_destroy(queue);
 clean_doorbell_bo:
@@ -1618,3 +1617,115 @@ int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost)
 
 	return ret;
 }
+
+/**
+ * amdgpu_userq_save_hqds - save the HQDs of the user queues before an engine reset
+ * @adev: amdgpu device
+ * @queue_type: AMDGPU_HW_IP_* type of the queues on the reset engine
+ */
+void amdgpu_userq_save_hqds(struct amdgpu_device *adev, u32 queue_type)
+{
+	struct xarray *xa = &adev->userq_doorbell_xa;
+	struct amdgpu_gfx_saved_hqd hqd;
+	struct amdgpu_usermode_queue *queue;
+	unsigned long doorbell, flags;
+
+	lockdep_assert_held(&adev->gfx.mec.reset_mutex);
+	adev->gfx.num_saved_gfx_hqds = 0;
+	if (!adev->gfx.funcs->save_hqd)
+		return;
+
+	xa_lock_irqsave(xa, flags);
+	xa_for_each(xa, doorbell, queue) {
+		u64 context, mqd_addr;
+
+		if (adev->gfx.num_saved_gfx_hqds >= AMDGPU_MAX_GFX_QUEUES)
+			break;
+		if (queue->queue_type != queue_type)
+			continue;
+		context = queue->fence_drv->context;
+		mqd_addr = queue->mqd.gpu_addr;
+		xa_unlock_irqrestore(xa, flags);
+
+		if (adev->gfx.funcs->save_hqd(adev, doorbell, &hqd) &&
+		    hqd.on_hqd && hqd.mqd_addr == mqd_addr) {
+			hqd.fence_context = context;
+			adev->gfx.saved_gfx_hqds[adev->gfx.num_saved_gfx_hqds++] = hqd;
+		}
+		xa_lock_irqsave(xa, flags);
+	}
+	xa_unlock_irqrestore(xa, flags);
+}
+
+/**
+ * amdgpu_userq_restore_hqds - restore the user queues after an engine reset
+ * @adev: amdgpu device
+ * @queue_type: AMDGPU_HW_IP_* type of the queues on the reset engine
+ *
+ * MES doesn't map a queue whose HQD the reset cleared again on its own: unmap
+ * it from MES, restore its MQD, and map it again.
+ */
+int amdgpu_userq_restore_hqds(struct amdgpu_device *adev, u32 queue_type)
+{
+	const struct amdgpu_userq_funcs *userq_funcs = adev->userq_funcs[queue_type];
+	struct xarray *xa = &adev->userq_doorbell_xa;
+	u32 i;
+
+	for (i = 0; i < adev->gfx.num_saved_gfx_hqds; i++) {
+		const struct amdgpu_gfx_saved_hqd *hqd = &adev->gfx.saved_gfx_hqds[i];
+		struct amdgpu_usermode_queue *queue;
+		struct amdgpu_userq_mgr *mgr;
+		int r;
+
+		{
+			guard(spinlock_irqsave)(&xa->xa_lock);
+
+			queue = xa_load(xa, hqd->doorbell_index);
+			if (!queue || queue->fence_drv->context != hqd->fence_context)
+				continue;
+
+			mgr = queue->userq_mgr;
+			/* userq_mutex nests outside the reset-domain semaphore. */
+			if (!mutex_trylock(&mgr->userq_mutex))
+				return -EBUSY;
+		}
+
+		if (queue->state != AMDGPU_USERQ_STATE_MAPPED) {
+			mutex_unlock(&mgr->userq_mutex);
+			continue;
+		}
+
+		r = userq_funcs->unmap(queue);
+		if (r) {
+			mutex_unlock(&mgr->userq_mutex);
+			return r;
+		}
+
+		if (adev->gfx.funcs->restore_hqd(adev, queue->mqd.cpu_ptr,
+						 queue->userq_prop->queue_size,
+						 hqd))
+			amdgpu_userq_fence_driver_force_completion_with_seqno(queue,
+									      hqd->wptr);
+		r = userq_funcs->map(queue);
+		if (r) {
+			dev_err(adev->dev, "Failed to remap user queue %llu: %d\n",
+				queue->doorbell_index, r);
+			amdgpu_userq_fence_driver_force_completion(queue);
+			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
+			queue->state = AMDGPU_USERQ_STATE_HUNG;
+		}
+		mutex_unlock(&mgr->userq_mutex);
+	}
+	adev->gfx.num_saved_gfx_hqds = 0;
+	return 0;
+}
+
+/**
+ * amdgpu_userq_clear_hqds - drop the saved HQDs after a failed engine reset
+ * @adev: amdgpu device
+ * @queue_type: AMDGPU_HW_IP_* type of the queues on the reset engine
+ */
+void amdgpu_userq_clear_hqds(struct amdgpu_device *adev, u32 queue_type)
+{
+	adev->gfx.num_saved_gfx_hqds = 0;
+}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 9878ee038500..a4ee8422cfc4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -185,6 +185,9 @@ int amdgpu_userq_start_sched_for_enforce_isolation(struct amdgpu_device *adev,
 void amdgpu_userq_reset_work(struct work_struct *work);
 void amdgpu_userq_pre_reset(struct amdgpu_device *adev);
 int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost);
+void amdgpu_userq_save_hqds(struct amdgpu_device *adev, u32 queue_type);
+int amdgpu_userq_restore_hqds(struct amdgpu_device *adev, u32 queue_type);
+void amdgpu_userq_clear_hqds(struct amdgpu_device *adev, u32 queue_type);
 void amdgpu_userq_start_hang_detect_work(struct amdgpu_usermode_queue *queue);
 void amdgpu_userq_process_fence_irq(struct amdgpu_device *adev, u32 doorbell);
 
-- 
2.50.1

