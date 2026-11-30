Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FC5606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dkpdpWCy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2E1110ECE4;
	Mon, 30 Nov 2026 08:30:59 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A4BC10E193
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jbuS31JdEQevc4LqBNeC1NBfwIvy5dXTl+E9MOtKrwBi0H89UxjA7xF1Lk8XfjBzmOxipQkBpGd4kFn/tN2O2rb2hMvhDDmdDvlx3wyZBibsJJc0Ysr15tc/KnUzQrbyOHhH+qCMc8MFkVLwSwu2z8gtdC4WtvjrDbAbjZt7MOetbn/urE+hnP7Ym5ClmG4YH3k3/i1ZGUjSqsFjofU1wwUiRzuGbF7/j4+HFklo4g4swcv46CUnUlsa3VFmzgIFIiB7y+6djWJE7TM5+RXAQbhe6yvhxpjDzZN8yHqwgra+gksUPqbuYaV3EbZTKnTJpyQpdednFoQ+hHIt3n/Acw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y7VzQIk2srvg8u5a+afRX0le/lKJ+ZYumpbNKERfMgM=;
 b=VGnRQDwzSv7yfqhpJx3u23+oa35Nnx5rKIY3a+4cjH2YeTG+X6cdDB6mHSz5EMLfg57vw2PcUW667JYwMR6pkpEViOrvUqP5G9D9VsXfKRPH8bYjGZHTF2G3RyznTh9gI1VRHLkJTwbGCs2Fc3WyopWjhTjFlN2SBupK5lp9ofTrKp7BxJvmJ0G+hUTQ2xBnwOJDDeRgciEMImVZEY0z1a088ry9X+o4+FUEl5I1MF8yfIzpzTUcWo4Dh5lAmUr1fwGSSfvuvhakAXc5HEi1tSEHYp5puBY8YiInb3w2+EXadN/3vzlUryYkMXRkKsKZFOjtgfT+xYhjs6fSSKXFCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y7VzQIk2srvg8u5a+afRX0le/lKJ+ZYumpbNKERfMgM=;
 b=dkpdpWCysM4KD/KZeHbfsBOkjAKbEcPvNp9J3DjtdyTDoEIUVUsnfteWebWq9tO409Dg0wbaC+EREp1HL9E0XgTYsHn0fWAjCSFcMk87w7JBcUJTbBSNRUHWzq+tw8LCS/RFc3dew4v7oTWjpzujwgO/LKyxdKNa49hIywN13ms=
Received: from BN0PR04CA0005.namprd04.prod.outlook.com (2603:10b6:408:ee::10)
 by CY5PR12MB6130.namprd12.prod.outlook.com (2603:10b6:930:26::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:30:45 +0000
Received: from BN3PEPF00022BCB.namprd03.prod.outlook.com
 (2603:10b6:408:ee:cafe::9) by BN0PR04CA0005.outlook.office365.com
 (2603:10b6:408:ee::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 08:30:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BCB.mail.protection.outlook.com (10.167.248.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:45 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:43 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 09/11] drm/amdgpu: Wake WAIT_EVENT callers on device unplug
Date: Mon, 30 Nov 2026 14:00:09 +0530
Message-ID: <20261130083011.1744608-10-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCB:EE_|CY5PR12MB6130:EE_
X-MS-Office365-Filtering-Correlation-Id: 29642b7a-98aa-4e53-8545-08df4ebc3ac6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Eqka0mRct0XoCh2ZLmzGVkqsPr8HuvU4ZcAW2xWd9ChN5PCvdEFz8qLJUmtMHKGm092doJRKY0jiYhfaC1vQG/lk3k14q5XFPZ7HT3Y06CfxFefYBtpFnFamT59KKhypFoyRyzIRWsXVBiVnwHRuugD+WWvb1zOUBTqOxu7tuqlrvgq5KhfNGtpp/60A7FtR+6+/KOb4RcX5I452YBvRq8aRIuaHMerB0vBGL0dxPebzTFM3aTyd9DRqenLtOv7jWWlzza65B1T0kai2fs4AlMKG7Z/CjgILjIVG4XlnCFhv9b6MdSB/fXp+a2IOvcmKIL7ZczzGXwmg8o3JmOlSC/VTvqFYvt1n2AKvo9L7hzRzpqbMX8ym6Pp+9FHLtEM4RxwbbZcwBwi9fEVqzetIk//8GFC6p1GYhwwTVhFtU6NJUvjAPpNEwUMGi020FKvPgPvtvJGik+zs2D/7B/hGW92uhVxh2wlF4cjcw4fAwQXb0yUc2la0FjMjpBZhvBKuoW/PJXczbZNN1AEKwhY10to2YUuvJMR5SwAe4Jyw2KqwypV0pU+9KmpDsdnM0KTmpCtFHWP5wx4M2lfncV5OybcP79/15Xgi0Bt/KmAyl7zraLzxntFlVVBHCcuu1wIAe2kw1nEWuWOlQJJFsPSrSsX7urzH1h6tRAtzuz9wQY8tyBDqyHgbsUp51yEFFBCiGHuoCzoOSkC3M4DQnnuMTQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CJPP5XHyuavnGZUwxXbRnfR/z4hCfUjdcygy3w7WvMnoBoeNOKg2MTw+pYfT29PNsd0PpeoF88LEfAoTi0+h19GM8e18pABEuuM+tGDNl0o5xgGeeuIrE+4OBkLuFCa6owHawpjObYZX+3NQPjqSpMdMbthi1hymRG7Nu0U8XZf5U0wmC8qCfzq0YPfdxAyyThrvrPXaebUB7EMKMm/h6NNtIYctbwJmFesv+RFw4S+I2FD4wsA9Ln+lZ58bfNYT+N8fKBDEAEOrvCVXDYi4OEAG9/kdzWQlONy8eazeT98g+imM7GP7zywKPCMtaiLEXCN95thrcBTEJcz7AilcNYOujX772tQMeiaOwGuK0mw0/crNFOkgOHpqskNPodOwrdu1dXJkiiS/lsXJP4dk8kCaqFdmLVf/78ePqddcvnuOeSglSoOv1/OlModrHHvG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:45.6371 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 29642b7a-98aa-4e53-8545-08df4ebc3ac6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6130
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
index ca9ae06e1d3c..99d1b3006c6c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -27,6 +27,7 @@
 #include <linux/slab.h>
 #include <linux/timekeeping.h>
 #include <linux/uaccess.h>
+#include <drm/drm_drv.h>
 
 #include "amdgpu.h"
 #include "amdgpu_userq_internal.h"
@@ -393,6 +394,27 @@ void amdgpu_wait_event_remove_queue(struct amdgpu_wait_event_mgr *mgr,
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
@@ -442,6 +464,11 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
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
@@ -469,6 +496,7 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 
 		remaining = wait_event_interruptible_timeout(
 			mgr->wq,
+			drm_dev_is_unplugged(dev) ||
 			READ_ONCE(mgr->dead) ||
 			(queue && READ_ONCE(queue->events_closed)) ||
 			amdgpu_wait_event_has_match(mgr, args, queue),
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
index 83d9a59a4a45..ad7ee19f3947 100644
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
2.34.1

