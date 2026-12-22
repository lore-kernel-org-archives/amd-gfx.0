Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF5F606A333
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YP1azkqz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CA1A10E0A0;
	Tue, 22 Dec 2026 09:07:00 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011059.outbound.protection.outlook.com [52.101.52.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C35B910E24A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:06:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SrNSXzc3Y4U3hHNLtjS9jO/bkGiiumTxywIrJ+Jb4QLxi1YTQ2iMpoLYKPOF+slQl2RtpVqrCqHdZZvyLxAJCrjfchqRuecBYg/rcjKK/0fp4zyCkH2X8kufW/LW//RM1NySjfxlfnYdiRaTx2/M2TrpVYw2wZELmZB5Hgz4aOU6Ad+/9LDwywCmqQCH/7G943rJBwVZN15oDs9mnYjahI1LuybcwBob/QEx2DlcumViUkv3A6Y2Bil4vrXhaBhXiuX3lJT5HtjeM6nwIHE/pzQ1nusHnMVgg21hgHotAQtnBugVqR+smZg5CfK65wl+bgvnSE1LvPvD0/UvbLqo1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kvu9sf1/xP3YUowxfSGJ7bn7xRSlRL1Zbi3xxzlz6zU=;
 b=KcvunqM02T3BcN5sdQk7l6355BSJM5zJK/XLceRZYp/eAdnf2Sz06DFcqRX5VdFZZyS546b1VQYnFfnZ7rvZCkza0C3sHHSB9C2RBQ5YuRUF20aJdcJKdWgQ+47iAyhlaTQlMf+wqrmfVDFHvxDkAlYSyXiefpB8Vv480mcqZUkx0A/tCSb/+4qFUfxcaQUPaS/61BvHUaoS0Rmd3AULQghEVsy6PH2f6abOMZ0JaMhCavzRoC5bFzngs/wzbYk+J80ooV6zIeJ0DJRLsSwvHjO9Ktma/IeCErkkiMwikImDG8G0etQpRMDm2ZXgNUh9ROf0MfXoSnkl7Wdm2UjPVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kvu9sf1/xP3YUowxfSGJ7bn7xRSlRL1Zbi3xxzlz6zU=;
 b=YP1azkqz+NxJHuDgcR3ExguFZCpsXcJo2onPHs2j+ildjB93dwR3a80rfj6V0dPHJRITNXIeblkUoP5ikr8XgB/zvBmE8Ldz88p+RX8zP9QhrUCs9oosevqXQn+ix2f6fZrgMdNGT6HGTPH9MGS6rI12dbmwc9EetbTTV8hFTS4=
Received: from CH0PR04CA0045.namprd04.prod.outlook.com (2603:10b6:610:77::20)
 by PHXPR12MB999233.namprd12.prod.outlook.com (2603:10b6:510:3cd::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 09:06:45 +0000
Received: from CH2PEPF000166C1.namprd04.prod.outlook.com
 (2603:10b6:610:77:cafe::4b) by CH0PR04CA0045.outlook.office365.com
 (2603:10b6:610:77::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:06:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166C1.mail.protection.outlook.com (10.167.252.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:06:45 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:44 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 01:06:44 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:43 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 05/11] drm/amdgpu/userq: add helpers to keep the user queues
 of one engine across a reset
Date: Tue, 22 Dec 2026 17:05:33 +0800
Message-ID: <20261222090629.653594-5-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C1:EE_|PHXPR12MB999233:EE_
X-MS-Office365-Filtering-Correlation-Id: af81389a-20b8-44d3-a3b7-08df600ae705
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Vmn7972nyF7q4T7HcELAOqgH7q5UaVnay7dCb4o4qh9bSbhcszwgCpjcPhbs0ff81Z9f4438TGTs0K7Yk2D1RdIC+SK9ate73lJSv83uDPwSTC2IAHCNWqyDyr9Vf86TWDikVRBwkIU/jdJG8scvCuj+dBxnghgGfVYkswBc0c9Q6gjOcXdmUrJH5K/VgRbSrgqO2Orm4mWKGTepIeVvJ27Oo6kJuHlDxe7iCe5DhwDo1q3ZGOxrhtXMpFKnLsfHwktB/Nb0twvxb7hiZSehT7iX8PJ7ZU3YXJDg6xIRLIpqdOJQbeiimdVc2uS2vvAD6pEhBFZJZymyrhE1yD8nH292Y+q/pofp1K7kzxkaBF2Kj3r3+Lr616GYZsXie9pkXIWgU5VD0saD0go+DfUlbZy5mXDO2PXHIsGb0EFScAxOUdHGKQ5yij5ZIWFpZgsllE//7LF+iV4gvHmuKaCyJCYoCWjoIfXzBLb7e4CE0Q/gsbKxVyg5LB+CgevQeFnAekfshvRURBrQzPi/DAiQ94iuOS8hQnsyP8Y+wLd3Yb/TRyGHeLw7Ee2Rz+Pbpt+Z3qxNZ7DcfW/P0j+fXBWn9h2SPf0Gl1dabEFuV64RziNZJ3Tl1JQ/qRsYS6hCBgJiiBk7UgfkRtLU4vvkmIIJ/g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XjgIoRyJmOPU0k3HN3P0+ayhb6p9gyShThCO3L/fWAH2cPd+mKYu2Xi6g7GWtrsU+4+EyTgd9U6HAwS7jNAjisXP63NUqZXu6usrKoaBeHYXvK9MezvnDE0Wpb4FGvzw1Bnj6iBl7apLfLw8yZ/p4FKKaJQ7x3GYTE7STG5+NoTPQSCt0nBp1WAGN5U2qpiHwQG10Vhl0aVE2dtbsPWC5NMmsv24WfUtvL8PPk9C3gSIRL78BJ69P0V0lTpY/9DLwwYS9Bxfts8GcxTOpsF/bcMpI+jgskB5N+kdIxQEldveMpv3ACTG8R2beBxirsyZGmNrLkEc2HS/7dobDKtvRUq4hlKFqJxDdifkPa2wUfnW3urRll1eg1V1z2nQnosi9NgbcNvhl/edrL07HFBm4RZclSwBV+0Ew32tTr9Gzb18fg80tpXvbbDX4RMYd89U
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:45.1471 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af81389a-20b8-44d3-a3b7-08df600ae705
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR12MB999233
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A GFX engine reset clears its resident HQDs. After suspending MES,
save the ring pointers and record which queues are still connected to
a pipe. A suspended gang can still have a queue on an HQD.

Before resuming MES, unmap each saved queue. Restore the MQD pointers
and remap a switched-out queue. A connected queue lost its PFP state,
so leave it unmapped, force fence completion and mark it hung. Discard
the saved HQDs if engine recovery fails.

Keep the saved HQDs in saved_gfx_hqds[]. Check the hardware MQD address
when taking the snapshot. At restore, look up the saved doorbell and
check the fence context in case a new queue has reused the doorbell.

v2: Drop the user queue reset lock and the walk over the queues of one
    type (Christian).
v4: Rename the helpers and the saved HQD array (Timur).
v6: Save queue identity under the XArray lock. Match the fence context
    and trylock userq_mutex on restore. Erase the doorbell before
    unlocking on initial map failure.
v7: If the reset cancels pending work on a user queue, leave it unmapped,
    signal its outstanding fences and mark it hung (Christian).
v8: Mark the queue hung and complete its fences if unmap fails during
    HQD restore, so GPU recovery skips a second unmap (Sashiko).

Link: https://sashiko.dev/#/patchset/20261126093417.192538-1-Jesse.Zhang@amd.com?part=8
Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h   |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 128 +++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |   3 +
 3 files changed, 132 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index f7377a66bb07..778e2401d061 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -342,6 +342,7 @@ struct amdgpu_gfx_shadow_info {
 
 /* State of a gfx HQD that a gfx engine reset clears. */
 struct amdgpu_gfx_saved_hqd {
+	u64	fence_context;
 	u32	doorbell_index;
 	u64	mqd_addr;	/* the MQD loaded in the HQD */
 	bool	on_hqd;
@@ -508,6 +509,9 @@ struct amdgpu_gfx {
 
 	/* reset mask */
 	uint32_t 			gfx_supported_reset;
+	/* HQDs of the gfx user queues, saved by an engine reset */
+	struct amdgpu_gfx_saved_hqd	saved_gfx_hqds[AMDGPU_MAX_GFX_QUEUES];
+	u32				num_saved_gfx_hqds;
 	uint32_t 			compute_supported_reset;
 
 	/* gfx off */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c841..a45ef4ddabd7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -797,8 +797,9 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 		if (r) {
 			drm_file_err(uq_mgr->file, "Failed to map Queue\n");
 			trace_amdgpu_userq_create_end(queue, r);
+			xa_erase_irq(&adev->userq_doorbell_xa, index);
 			mutex_unlock(&uq_mgr->userq_mutex);
-			goto erase_doorbell;
+			goto clean_mqd;
 		}
 	}
 
@@ -823,8 +824,6 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	args->out.queue_id = qid;
 	return 0;
 
-erase_doorbell:
-	xa_erase_irq(&adev->userq_doorbell_xa, index);
 clean_mqd:
 	uq_funcs->mqd_destroy(queue);
 clean_doorbell_bo:
@@ -1657,3 +1656,126 @@ int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost)
 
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
+ * it from MES and remap it if its preemption state survived in the MQD.
+ * A queue that fails to remap is marked hung and processing continues.
+ *
+ * Return: 0 after processing all saved HQDs, -EBUSY if the queue manager
+ * mutex is busy, or the error from unmapping a queue. On error, the caller
+ * must discard the saved HQDs with amdgpu_userq_clear_hqds().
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
+		unsigned long flags;
+		int r;
+
+		xa_lock_irqsave(xa, flags);
+		queue = xa_load(xa, hqd->doorbell_index);
+		if (!queue || queue->fence_drv->context != hqd->fence_context) {
+			xa_unlock_irqrestore(xa, flags);
+			continue;
+		}
+
+		mgr = queue->userq_mgr;
+		/* userq_mutex nests outside the reset-domain semaphore. */
+		if (!mutex_trylock(&mgr->userq_mutex)) {
+			xa_unlock_irqrestore(xa, flags);
+			return -EBUSY;
+		}
+		xa_unlock_irqrestore(xa, flags);
+
+		if (queue->state != AMDGPU_USERQ_STATE_MAPPED) {
+			mutex_unlock(&mgr->userq_mutex);
+			continue;
+		}
+
+		r = userq_funcs->unmap(queue);
+		if (r) {
+			trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_HUNG);
+			queue->state = AMDGPU_USERQ_STATE_HUNG;
+			amdgpu_userq_fence_driver_force_completion(queue);
+			mutex_unlock(&mgr->userq_mutex);
+			return r;
+		}
+
+		/* A connected queue lost its PFP state in the reset. */
+		if (!hqd->connected) {
+			adev->gfx.funcs->restore_hqd(adev, queue->mqd.cpu_ptr, hqd);
+			r = userq_funcs->map(queue);
+			if (r)
+				dev_err(adev->dev, "Failed to remap user queue %llu: %d\n",
+					queue->doorbell_index, r);
+		}
+		if (hqd->connected || r) {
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
index bc763da006bd..2d689d8c7274 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -186,6 +186,9 @@ int amdgpu_userq_start_sched_for_enforce_isolation(struct amdgpu_device *adev,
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

