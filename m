Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B7606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dJj08mHK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F25610EC2C;
	Tue,  1 Dec 2026 05:32:42 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010057.outbound.protection.outlook.com
 [52.101.193.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F87B10E1FA
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LM21/ytuUjMBQd2MBWh0fDy92cEDvjt5OxTHhs3nUlYyjyU8DCiFDmX0MrEzVpJYWo1yY+61B2JR29ZYXTwfI4rsylPHB5J7G/8x4mQI5ubjJAgm4n/6TB1HIVbkeUBvEOICmO5FgVKHhwAgqaIkH0iEqr2I1c19q/iILYU3EKgkM8wp7cQCw/exnaMPwYiRHXZEZHEC2duLj0+aCVqoyT8QKOY7koyOxVsOmaZXQPd6ezFVk8ZsL1K9AoE1ZOFWgluySSFHqqwVmLvBmk9/5lV1SniOuHELH8HxpydTaRi9IPDvXa2DMhjNxixGrh1P4KsDalfekBuBScn8CR78Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yVYnhzov6WRAKFcNyXH6N9TxdhpRHGULuLAwMRS12ss=;
 b=c6u8+synlVQ6Ab8Eoval3U+9PM/dTdrzcg4YooT6hfncVtNGvWBwu6hUYvRf0/L8y43lmiXhaSavZcXnrDZT9DASh/aFPUTVNhvFu/NiAdqv2H1kkgvTcM0hOAfesjNHra3AETNzAusaw/jYwwfWfJKACRr8u23Hzi/aWwat9XX/mrGESJHTHe9aMDlerPtX5xSrIhu7rmYOn72RPMGjuaf17GfOQkwJC5kSa45iGld6uSBgasE0GxIk06MTVvDeXdXDgrwZ0dgAIut59vgeC2UR+7Je3y9+u6BWAlH7niz1BsMD8+/EKYpFQAJhoCJNmRk/Ni2jovqPz0idhLsotA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yVYnhzov6WRAKFcNyXH6N9TxdhpRHGULuLAwMRS12ss=;
 b=dJj08mHKOCaY1jvozwW+cs43euxzqbBBEjY82vwBgfRGNuv2OiHYLc4yOY3Nj/+RWGdPUtkivHzucmt8ZL4dVsCu0Qt6Zw6gkJz0f0lZlnxn8wUUrpIW7nnDM+6lb89WhXLBUfxBvNkQr/O8dotoGnaL+VCzgiREib30YX2G+pQ=
Received: from PH8PR05CA0020.namprd05.prod.outlook.com (2603:10b6:510:2cc::27)
 by BN5PR12MB9485.namprd12.prod.outlook.com (2603:10b6:408:2a8::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 05:32:31 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:2cc:cafe::2a) by PH8PR05CA0020.outlook.office365.com
 (2603:10b6:510:2cc::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:32:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:32:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:26 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:25 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:32:24 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v2 09/11] drm/amdgpu: Wake WAIT_EVENT callers on device unplug
Date: Tue, 1 Dec 2026 13:30:52 +0800
Message-ID: <20261201053159.2550315-10-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
References: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|BN5PR12MB9485:EE_
X-MS-Office365-Filtering-Correlation-Id: b6c5907f-1cbb-483b-acf6-08df4f6c7e72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261026121527099003|261026140227099003|261021135927099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: plWY34AuA/mlmp8wmZEfcWm+6rrOAkK3YgCoedZJAIw4fTBKDHC5OUDvyDKots67TDUiwiVfO9LLOpMyFSHK/smwBsWoM5QVdxGkr5F1hT+F7r1NYEtpVoHS6kKFTUA0vum82gm7WGeXb/uWoIADEysU+Cw+ZVOukb07ttthcctUQI1mRFu8aekCRjoBfpdBd2wTth12x00Svsczx3zY/VPffT2rAS7Ubyml9UoY9ma7y4eQYHiqtwycGxWwLUyBCh2aSxO0C+QvAN8CaMrtfG8NLkmpAMxeT2nH3fLpVujfKqAvAiltmZNg9uU/axBSjC65YoSA/bQ5ML0uGfYiKWMm5icuftAtYoLvug7jsDmU+hlSi9IZx5f5QwyMtT6H0veZYMOG+TlaK/iTq/tio/wUe5I7jeebc+zzBTl6vdvrNdbHp6RBkUm3BcTKgnSKvneK0+PAM9gP6G1Xc6vwYoSfq5uUasebkl0gg+44LnCIv9P63uuDIKjTGknFagIKKJouGMbJDY1oprBrcFH6CPKSsKrKE4Zi0AG4N0CnTvkjo1bhWrUG11HaNZ3BOI2VleebTA63guKUD9JWjdZmEHzru9sWb1xm1oO3dNuvp5cr9t5vbvQriMQ592adeEGFNn2STfA8hMH6PumeZihXX9CvYOQQ0LV8XV1HziSCo9q74rg2Mg26tC3/qEQHgdHpbFSOKePLi8wSRoIsaisLTg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021135927099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8R8dAVz59aGMdxqiCoioNHhr/mCNOb20nup0Q8wkPkr9p1bLf/rgVzhiROOazD4INw5ekYlMDtg0QQOX33eeZtaDLtCMXM0PwNCDnxIJH+YzjgZaAqQexMiBDUJ/3iFhiYgWVrHVgKL8iidYQadcgnrR99mVkcTx1bJ9jCPfTEXbF4HjiwapBZmZSSuUDP1evwslFANH+bGmc4qtISe2dKI9Dm3gWCy88zAr4Q/t5MBsQwfr4cyIwWVKbTMX2+VuP6gSjyFsXJydq/VcKFNx4JGNIJJEFTjWcdS0FtPUMwhnE7uAeGljWZFxj4hvcAI85x9y+7rRhJcXqy2L8/JA8BajO+PD/WMz955F69F5nDwp5Jlq8rqcgSGIKf3NmP/nO9hyIvoUSztsFMsv1RiLFl9GHjL6H0pFRXygbwHu0B6JXFmNO+52jo3ehmHmtXbK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:30.5381 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b6c5907f-1cbb-483b-acf6-08df4f6c7e72
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9485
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

A thread already waiting in WAIT_EVENT can remain asleep when the DRM
device is unplugged. Wake each per-file waitqueue after unplug and
return -ENODEV from the ioctl wait loop.

Document queue removal and device unplug cancellation semantics.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |  2 ++
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.c    | 28 +++++++++++++++++++
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.h    |  1 +
 include/uapi/drm/amdgpu_drm.h                 |  7 +++++
 5 files changed, 39 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 8ec3db980812..b3509a6b834c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -6742,6 +6742,7 @@ void amdgpu_device_halt(struct amdgpu_device *adev)
 
 	amdgpu_xcp_dev_unplug(adev);
 	drm_dev_unplug(ddev);
+	amdgpu_wait_event_wake_all(ddev);
 
 	amdgpu_device_set_pg_state(adev, AMD_PG_STATE_UNGATE);
 	amdgpu_device_set_cg_state(adev, AMD_CG_STATE_UNGATE);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index a6ee6bf1c225..c31b20008cad 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -54,6 +54,7 @@
 #include "amdgpu_userq.h"
 #include "amdgpu_trap.h"
 #include "amdgpu_userq_fence.h"
+#include "amdgpu_wait_event.h"
 #include "../amdxcp/amdgpu_xcp_drv.h"
 #include "amdgpu_ualink.h"
 #include "amdgpu_profiler.h"
@@ -2574,6 +2575,7 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	amdgpu_xcp_dev_unplug(adev);
 	amdgpu_gmc_prepare_nps_mode_change(adev);
 	drm_dev_unplug(dev);
+	amdgpu_wait_event_wake_all(dev);
 
 	if (adev->pm.rpm_mode != AMDGPU_RUNPM_NONE) {
 		pm_runtime_get_sync(dev->dev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
index 3ae131ce6b8c..5135bdd90880 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -27,6 +27,7 @@
 #include <linux/slab.h>
 #include <linux/timekeeping.h>
 #include <linux/uaccess.h>
+#include <drm/drm_drv.h>
 
 #include "amdgpu.h"
 #include "amdgpu_userq_internal.h"
@@ -435,6 +436,27 @@ void amdgpu_wait_event_remove_queue(struct amdgpu_wait_event_mgr *mgr,
 	wake_up_interruptible_all(&mgr->wq);
 }
 
+/**
+ * amdgpu_wait_event_wake_all - wake WAIT_EVENT callers after device unplug
+ * @dev: unplugged DRM device
+ *
+ * Call after drm_dev_unplug() publishes the terminal state checked by waiters.
+ * The file-list mutex keeps each fpriv alive while its waitqueue is accessed.
+ */
+void amdgpu_wait_event_wake_all(struct drm_device *dev)
+{
+	struct drm_file *file;
+
+	mutex_lock(&dev->filelist_mutex);
+	list_for_each_entry(file, &dev->filelist, lhead) {
+		struct amdgpu_fpriv *fpriv = file->driver_priv;
+
+		if (fpriv)
+			wake_up_interruptible_all(&fpriv->wait_event_mgr.wq);
+	}
+	mutex_unlock(&dev->filelist_mutex);
+}
+
 /**
  * amdgpu_wait_event_drm_ioctl - wait for an AMDGPU render-node event
  * @dev: DRM device
@@ -484,6 +506,11 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 	mgr = &fpriv->wait_event_mgr;
 
 	for (;;) {
+		if (drm_dev_is_unplugged(dev)) {
+			ret = -ENODEV;
+			goto out_put_queue;
+		}
+
 		rec = amdgpu_wait_event_pop_match(mgr, args, queue);
 		if (rec)
 			break;
@@ -511,6 +538,7 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 
 		remaining = wait_event_interruptible_timeout(
 			mgr->wq,
+			drm_dev_is_unplugged(dev) ||
 			READ_ONCE(mgr->dead) ||
 			(queue && READ_ONCE(queue->events_closed)) ||
 			amdgpu_wait_event_has_match(mgr, args, queue),
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
index 75cf1c616a06..de0fc583d51f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
@@ -68,6 +68,7 @@ struct amdgpu_wait_event_mgr {
 
 void amdgpu_wait_event_mgr_init(struct amdgpu_wait_event_mgr *mgr);
 void amdgpu_wait_event_mgr_fini(struct amdgpu_wait_event_mgr *mgr);
+void amdgpu_wait_event_wake_all(struct drm_device *dev);
 
 void amdgpu_wait_event_remove_queue(struct amdgpu_wait_event_mgr *mgr,
 				    struct amdgpu_usermode_queue *queue);
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 543f698b83cf..6bb2a75bf7fa 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -346,6 +346,13 @@ struct drm_amdgpu_wait_event_data {
  * event record to userspace. Matching records are consumed by a single
  * waiter.
  *
+ * Removing the selected queue cancels a queue-scoped wait with -ENOENT
+ * when no matching record is available. A wait that obtains a record
+ * concurrently with removal may still succeed.
+ *
+ * Device unplug wakes pending waits, which return -ENODEV. A wait
+ * already completing with a record may still succeed.
+ *
  * @deadline_ns uses the same time base as CLOCK_MONOTONIC and ktime_get().
  * If the deadline has already passed, or if it is 0, the ioctl returns
  * immediately when no matching record is pending.
-- 
2.50.1

