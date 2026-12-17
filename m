Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7C8606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y94MZs9x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0855112C74;
	Thu, 17 Dec 2026 06:34:41 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012011.outbound.protection.outlook.com [52.101.53.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 124441129DC
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=quEUtpiN4BRxrTggPNu3oU9X1DKh0ewC5nCqMGWWlW7ugb9jk1Y7qdHILIJQnM0QRk+NA1mMDUa0h1v8jPV3UK2CyFAkRoV37pxcuTgUZV2dGSvejMonzPO3ikjx+Uva/zf382td05VnxGFgN/0ngDIEZ6ymDlsthjV8ehiq4bxT32dpc4bi4gs9ZXLQpR5Bq+F4kZ6scbWxJULt+DNGtXMHwbymlw3pH9Wk5l50EclP7u0s4jtoxqua15S4aVxWPstoUkx7QTdUaDFrjOb8Zf1KXx62ljP+M+q8OtNY/hzM0J4HFpe78N4JbUFUhb6gVcjIDRIHRCskyjUX5L/W5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lir8oo61yJw563AWujDE4IJaPANY7rHQHgpWeiTCLec=;
 b=amOVkfhBeirZO6gWfTXHVCwNjwmp0mp2zl4YM8tpfrs233qYhT/gUQ8nPOvs/URqboh7ce0zXAQIipw5RMZhEDi2EbGZ8Ma1BcYCht4SrbLsFAuF4TbJSW87pa0SJ1UlSdAtcDHUHtlskpXokoHSER2kkNY6qd7TgRqUNX7yXnLIU7DuZDwxUPS4pokB54EHmXSamlZHSCZ9cjeJFXpkKAxrz3ae4wRLhSjaDMrp3LkaQBFTYfackXfInyGhMghi7CF9On51+SOVMkjfo4tHaZSwlgsOJtzzL/lXcaeO3is64hw1U1UHGVNRbenoZqPL5568zvGDERm9y++ca6xdoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lir8oo61yJw563AWujDE4IJaPANY7rHQHgpWeiTCLec=;
 b=Y94MZs9xKS/IKIN7OXH9kEl7G+zp9Xl4NK/k+nzjxCXYPQqhjqM9ptnZkRreCrJ+jkjSK+8SN6O15Qm0sCMU13rbpJwM0drOdUpv69kpSc79L4TiMSFscld2M6uUd4bvZGHiYJIYcHqrntDV+xnWJCE6rcaa/ZqP+xF0bSlb2oc=
Received: from DM6PR08CA0042.namprd08.prod.outlook.com (2603:10b6:5:1e0::16)
 by SN7PR12MB8171.namprd12.prod.outlook.com (2603:10b6:806:322::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 06:34:27 +0000
Received: from DS2PEPF00006E22.namprd05.prod.outlook.com
 (2603:10b6:5:1e0:cafe::48) by DM6PR08CA0042.outlook.office365.com
 (2603:10b6:5:1e0::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS2PEPF00006E22.mail.protection.outlook.com (10.167.23.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:26 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:22 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 22:34:22 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:20 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 07/14] drm/amdgpu/userq: add helpers to keep the user
 queues of one engine across a reset
Date: Thu, 17 Dec 2026 14:32:57 +0800
Message-ID: <20261217063402.2388301-7-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E22:EE_|SN7PR12MB8171:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ae9e463-72d2-45d6-029b-08df5c07cbd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: W/E3Bzltev8c8gD7tHU/5JiltIFSg0yvxOQerJw2n1kOBuR3VzhPfdsTmfKytP/pslBg0SAZXmsH4ujy6w9aDJeJ3qaz1DRCxKOxMSZNHsOnpDVXxq/BwbO6VyUnw29G1nzj0arolKth41C7RcfDDyLmc5LHfG5GFI1Ukw1jAdt9+i0HCWg9f8Ax2rdU23sRNZ2Ayy825YHWfhKV31GyBsbDoJ8GL9/3Bo1DjGuOWKT00lzDaLhG3e0xwvYE+OoB/xPOuFxWKd2d7CK41xoQdx+hLmDpNmDP6uBZBnWy+yyMNNQXr7+z4ua+BBK4Avm0fpx/fl1/z9/1JV5w51SZ9hrL1cJlEm3BdXqNqftWeHHciIwVIXbEL+urrEZYZCTsNNdstfy3VgDQ8KZJYqyJ91vSMxYYZnUAnuXoahFj8pcjitopVECfV5uFPRYpsogErEjijdyq4RyarKDhtf9aryECaYCoZzI7i5psROPPgVl9Pxs36RKpSprWyuQWDXK4evYv087ui315QaLAjBBIR+1JadW3y1JVIOymj+wcNFyD4z3sMgP27fjsEpvKBFKKDR80S7qUBfdJFwE4tIwHX4ZqD5Gto+ZRwP1lCSFVBtMpeZ411IJcD/SQsCKBlppytVnl98TQQ5NlzPCrAgritQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: F92Ilo95XNPdUOXZVHWL05FIWPbELsPGiGYFi8ycUzvXb3/pCXP31ds6cz4lyujlumf6Gl3GYOkXE6bNRy70snE6IqkcFqG5KbI99cStfHdv2hejVW7u+XVrPi5UQ9lfhLkFCQ1ILa62+IDIB898LvfGItsP6JCJY1gn7uZNvAzELV64JAl6Lkv8lq64Lj0AAiOR/DOwq5cjK72nVcsBxyhdtmMUVIpbEOM9OEszZjaQ1+wBNNwAy0wh/W0BRh2NFwaUh2x3j+xvXxQ3nNXFfctrtD3+IuDXt2PGEQKT47dfKpycgYC8qyzoolBz7YW84ZvkYUPjL7pRVbzwtR44O+kCSoLBooZBCqiNN94cb0gtCXs73yiNA2M0Ew1YltlcYa0eDN9vQKSJRGfZHtcfoZX1wu1Hkx7jz0ApFcbcPz48hjKxQUcyOGbg+UwCia5x
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:26.3661 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ae9e463-72d2-45d6-029b-08df5c07cbd9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E22.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8171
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Link: https://sashiko.dev/#/patchset/20261126093417.192538-1-Jesse.Zhang@amd.com?part=8
Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h   |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 117 +++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |   3 +
 3 files changed, 121 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index c54dfde66704..354f64f93332 100644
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
index 902be400d2b7..34cffc0b7694 100644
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
+ * it from MES and remap it if its preemption state survived in the MQD.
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

