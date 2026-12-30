Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9C6606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 03:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AXWCNlmH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24B7910E085;
	Wed, 30 Dec 2026 03:38:32 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010014.outbound.protection.outlook.com [52.101.201.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C9B810E085
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 03:38:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WejdeK+UzTEMry7pAghIALY0ZI8M9zjV2MNesmTDAFxcZMcTe2qB6FM9+qwyD6ABRihJP34RtZd0XfFoTQVQj0lMj/aHya68L6myYV8KBBFF9oXU9C4laGou2yK3H2cmB6FM3mzSRad5rq86rmRQhzv9p/XgtXXsIK713vJo5SQdHE2mNJ3fBg6g3HzDl2TDJM0br56O6VppjFE2f+8hfTARu6ihoxu9IZSrHsgAS/szj6g9BaLrQtyMWoQ0ypfmlsJjQE1H0QRwxozAeoaKBP6DyZjNsRQbNE61pa4Lk0lHHlt+u0jkQoiIIy+R0EgTOZzpSBpVsrUdxGkJdPe88Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LxBSDxjdyS/45XFr+tNRGKTkvklFK2GXsYGPgkvJ+Tw=;
 b=WQEhQIkm3XtIvMknycs4P3vnPrXz6PuLBATvFw26niiEvF5jK/h+sMJ1oLpDwVJ/JB4PCka8URKwi5iAIYsPjY6Yx82MpVf7GZs0G/9bXqSNsiEum+FkGcC6IES2LJjScfjxd/sxHRODyB7O5I8QwSCSEXQhniRzdatQwA+HnJPFeZjeAaqNwkhNoVd8PcmSRI8yZ4FsvnFp6185U3gKGW06URu8CPa3PibcOvULjVh9hIkBipewaOMptBmnxZNp6J/YbIEX2ym0JgMnFiS5VyX12bZgWBVWyp1jiZ/KavrMI4XyiOVZ6qCvx/quxYBPkX0h+4ggS6YcU5WZp9RxgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LxBSDxjdyS/45XFr+tNRGKTkvklFK2GXsYGPgkvJ+Tw=;
 b=AXWCNlmH09K85aPaamlNAr4cqDOgOREqrnVj9jk0hQ9SiEPgTKx7O1b0Ny+Lsrvn4fzeuFK8xUsG92vhnvVSzjIMCIwPQ6fnCZQhAzDaSUQ4Wn4REDFM4LbBqBfo56tZg0KYbGo7fgVXm/YSnZeQg4K23z74ouqFqTyjoUH2/fo=
Received: from PH2PEPF00003848.namprd17.prod.outlook.com (2603:10b6:518:1::65)
 by PH7PR12MB9073.namprd12.prod.outlook.com (2603:10b6:510:2eb::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 03:38:21 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2a01:111:f403:c95d::b) by PH2PEPF00003848.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 03:38:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 03:38:20 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 21:31:07 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Lijo.Lazar@amd.com>
CC: <Sunil.Khatri@amd.com>, <jie1zhan@amd.com>, <Vitaly.Prosyak@amd.com>,
 Prike Liang <Prike.Liang@amd.com>
Subject: [PATCH 4/5] drm/amdgpu: Keep evicted user queues unmapped across GPU
 reset
Date: Wed, 30 Dec 2026 11:30:37 +0800
Message-ID: <20261230033038.1916165-4-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230033038.1916165-1-Prike.Liang@amd.com>
References: <20261230033038.1916165-1-Prike.Liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|PH7PR12MB9073:EE_
X-MS-Office365-Filtering-Correlation-Id: b4e8cf27-d677-4899-2e2f-08df662659ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|261223233116899003|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: flLqTGlmUNAoXp+LYS0v96dnnaWtAVMMhhp4wx+IWM9i6aSIsHFfj82icbPuZxnh8MMpaPlI3D5f6eLorZb4+30V6g8LuRou5EopAIb7t/OxiN1RdAHEHmp94HRWpakft94L17bfnCjoje2N9KV8Ssq/+VbTtnc9zH3HzQoEQARE81sdF39da7f1qGBdEw5Yu+Qf1Fj+ex7tKBk1HMiQVfjxqCEMhKiFBaECseoAnNkBrwytfwoLiPAhHHqPNXjL/XZnrbwI5ntiG1KAuGEUkSd8E+RrTs0X9vW8zLBuP1HnmnhJ501FUBO2s8Nnm+XugCQtoF49/pFoanPF8CmOdxLn2H+fJnSv62bfs9ayCdKdDVpiwaxB/z0lw40BExRj5kQsDl35DSLtsEBxhrnN60QOSqApCeZIvacN1+VlzkFc7ko7pyVrp7wZnlr0XJfzibXfxxkI77tbrnrK4W90tB9lakK9+4/Wkvz9b4QUa318kANaKr8XLiKo9+pEHLC5fpelUW9gg4t5QqdBmCLerACE61MP8RqSuGBC9rSI+YDLhWfhQWoRyzOP2fJczhP2ZSSFiip8pRZ9w9WHdTxsLBK+wkeYQcUJ14FN9J5RW5aDnIu+x89hYHdQhuexa5oPBIah3zCUNnhTOgzU/wvZvADKV2Dwsk6cwaP/nJw5u83zdT9tYzfy8BI4M8zbvq+IB5hv19WZQIEr80dFo0rIMA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(261223233116899003)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cnYUYvsrFR0C7cjtk9RbkdinYsHVHJwNpFUJ9zIeNQeufe0G+Dj3e4un0+2x1Wf6vsGQgWL4seCaGdzrYozwdTSZtCBPsUPffCLNUxhhOmynpnX3NCW9ePgQf2cxLaZElQExoa97zttuK9DK0xeh30a4nuMLQmy/OAy61pFhDoPNOeqWzDRkzeXQ6V3hH9nahRaE34u97rAFOHir6D8kzYBBiJ3vHXuoC5uEZqVvg0LSLJW+8Qp+ulhmxtDjonSYZJ10Z4Zxk3C3MxEt6bYYJpv2cd2XN3LjtPQFksR1YddL1usD9J77yh/9GtsmTEeCcXKacB9ScL8c9aDLT1dL5b+bFTvIG4sY/H+aBVIxJgphYYyrbqDidFHPWKRql/uT11/b4QLB4ktcW6E07oWiPaPACdhKyOCthMv1GuinasXKRd/Z6elzyXy08BcZjT8r
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:38:20.8068 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4e8cf27-d677-4899-2e2f-08df662659ad
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9073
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

Recovery marks user queues hung before attempting to unmap them.
The hung state alone therefore cannot tell eviction whether the
hardware has stopped accessing the queue.

Record successful reset unmaps and let eviction claim them under
a per-device mutex. Take the same mutex during reset unmap and
restore so recovery cannot remap a queue claimed by eviction.

Skip restore for claimed queues. Mark them unmapped if VRAM
survived the reset and leave them hung if VRAM was lost.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c  | 33 ++++++++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h  |  2 ++
 4 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 7f0dbcb454d7..25cdfba85a38 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -848,6 +848,7 @@ struct amdgpu_device {
 	 * Value: struct amdgpu_usermode_queue
 	 */
 	struct xarray userq_doorbell_xa;
+	struct mutex userq_reset_mutex;
 
 	/* df */
 	struct amdgpu_df                df;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 8aa001a8f716..5dfbd0c95e3a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -3953,6 +3953,7 @@ int amdgpu_device_init(struct amdgpu_device *adev,
 
 	INIT_LIST_HEAD(&adev->pm.od_kobj_list);
 
+	mutex_init(&adev->userq_reset_mutex);
 	xa_init_flags(&adev->userq_doorbell_xa, XA_FLAGS_LOCK_IRQ);
 
 	INIT_DELAYED_WORK(&adev->delayed_init_work,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 264fb5dca649..bc3308a91786 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1350,6 +1350,20 @@ void amdgpu_userq_process_reset_irq(struct amdgpu_device *adev,
 	xa_unlock_irqrestore(xa, flags);
 }
 
+/* Claim a successful reset unmap before post-reset can remap the queue. */
+static bool amdgpu_userq_claim_reset_unmap(struct amdgpu_usermode_queue *queue)
+{
+	struct amdgpu_device *adev = queue->userq_mgr->adev;
+
+	guard(mutex)(&adev->userq_reset_mutex);
+	if (!queue->reset_quiesced || queue->state != AMDGPU_USERQ_STATE_HUNG)
+		return false;
+
+	/* Keep the queue hung until recovery determines whether VRAM survived. */
+	queue->reset_evicted = true;
+	return true;
+}
+
 static int
 amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
 {
@@ -1359,6 +1373,8 @@ amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
 
 	/* Try to unmap all the queues in this process ctx */
 	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
+		if (amdgpu_userq_claim_reset_unmap(queue))
+			continue;
 		r = amdgpu_userq_unmap_helper(queue);
 		if (r)
 			ret = r;
@@ -1628,12 +1644,14 @@ void amdgpu_userq_pre_reset(struct amdgpu_device *adev)
 	struct amdgpu_usermode_queue *queue;
 	unsigned long queue_id;
 
-	/* TODO: We probably need a new lock for the queue state */
 	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
+		guard(mutex)(&adev->userq_reset_mutex);
+
+		queue->reset_quiesced = false;
 		if (queue->state == AMDGPU_USERQ_STATE_MAPPED) {
 			trace_amdgpu_userq_state_start(queue);
 			userq_funcs = adev->userq_funcs[queue->queue_type];
-			userq_funcs->unmap(queue);
+			queue->reset_quiesced = !userq_funcs->unmap(queue);
 			/* just mark all queues as hung at this point.
 			 * if unmap succeeds, we could map again
 			 * in amdgpu_userq_post_reset() if vram is not lost
@@ -1661,6 +1679,17 @@ int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost)
 	int ret = 0, r;
 
 	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
+		guard(mutex)(&adev->userq_reset_mutex);
+
+		queue->reset_quiesced = false;
+		if (queue->reset_evicted) {
+			queue->reset_evicted = false;
+			if (!vram_lost && queue->state == AMDGPU_USERQ_STATE_HUNG) {
+				trace_amdgpu_userq_state_changed(queue, AMDGPU_USERQ_STATE_UNMAPPED);
+				WRITE_ONCE(queue->state, AMDGPU_USERQ_STATE_UNMAPPED);
+			}
+			continue;
+		}
 		if (queue->state == AMDGPU_USERQ_STATE_HUNG && !vram_lost) {
 			trace_amdgpu_userq_state_start(queue);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 0b351db11a66..31ba87542117 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -52,6 +52,8 @@ struct amdgpu_userq_obj {
 struct amdgpu_usermode_queue {
 	int			queue_type;
 	enum amdgpu_userq_state state;
+	bool reset_quiesced;
+	bool reset_evicted;
 	uint64_t		doorbell_handle;
 	uint64_t		doorbell_index;
 	u32			doorbell_offset;
-- 
2.34.1

