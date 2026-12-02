Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6001606A325
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WiNUEZD0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 217F311204A;
	Wed,  2 Dec 2026 09:51:06 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012066.outbound.protection.outlook.com
 [40.93.195.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56F45112046
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wwubIrei4sLdI4UCXEfOtkxQqBbbQwQSksACnPBhM3FGy8gbnAJAUW67CB1g7ucQfuV0U1dW0/JQevPj2GziGvXafVUvZ5CseehWvL0pm793ProT5JnYa0Qp+YjFNtuXlfHjExvhCD2z9aXvql6Wf/i2tX5BM/1V5xinAMhNznf1vslMS/f08baURNV45XN5NoIkpaVnuQbp+3tfMqkqc6piu6sod1GbubTYcMbuCi0WUnRDqxZcEyT08xmMcBTmp/MSLSM6HEnR8aX22pE0Efj2yEabE+TIoV2dsfkhAHjceQm9M2/q7bY/Br5G2sB4xnlL5nyqAakWaSMk0umhAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W1npRDdxjH+IGHy8BH04hk1i3cHssnn4MNFNOMZbtCg=;
 b=OLbI6k6V6M4g4rKgZD1DS+zXbBlT7jjRaZ95Nj6ZNf3YCntaj+8U4LGa8kjZOQD8XHutjOY6cbffcqA7c38BjA9NwAwH8dLW10E0ER7Cn4fBEcbCnRND2kO2jSSt7alLTrAeGL7EAkoPlIYc7W/v9LjsAYN4q9z+fhhvLdIEw8QzyaOH+iZGaAjXjuoyx4W2WeSRrxhV6kGLPbFA2DufJG5xKj0/PvGe41eakbTkqLwsSwfOrW6CDmGW2IJgUOpsnFjglVD6a6EeqWV6WYq/f9N7QrRzw0fJvZktsfWUUPVMpHv/lTvTVyRBrwB8Q7MCzEiXOUdwARQ9y7sXa9Y3bA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W1npRDdxjH+IGHy8BH04hk1i3cHssnn4MNFNOMZbtCg=;
 b=WiNUEZD0UY+d+ULyM0xnPasLl69I+gofRimoy+/whumRaH9uIQERz4OSENZOoM2mn/SNfsFarQ6NR9GMaCNkIhFzJNOOZ5zLiz+ItDT7T/f5nuO9Ug/FCBS1vTKTJ0X+9XcxqUgwQ8RB741ggfg0gS5Wjz7gNWgO1f8SdhEhotQ=
Received: from BN9PR03CA0789.namprd03.prod.outlook.com (2603:10b6:408:13f::14)
 by CH3PR12MB8849.namprd12.prod.outlook.com (2603:10b6:610:178::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 09:50:51 +0000
Received: from BN1PEPF00018546.namprd05.prod.outlook.com
 (2603:10b6:408:13f:cafe::9a) by BN9PR03CA0789.outlook.office365.com
 (2603:10b6:408:13f::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:50:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF00018546.mail.protection.outlook.com (10.167.248.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:50 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:50 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:49 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:48 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v3 12/14] drm/amdgpu: Wake WAIT_EVENT callers on device unplug
Date: Wed, 2 Dec 2026 17:49:00 +0800
Message-ID: <20261202095013.4175988-13-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018546:EE_|CH3PR12MB8849:EE_
X-MS-Office365-Filtering-Correlation-Id: 37ef07f5-c86e-424b-f721-08df5059bf8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|261102123227099003|10067099003|56012099006|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261028144727099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: dvuAE8UflJfiZkvW77a9j3TfPD5XiB3TvrRuwwHnlod9bT9Aa7r8wM53/jFGv122aelgTvBJQxAY9cClkLd+xKVoRHn/opsmh8zkqBcwFXFy1iDfCG+NbH4QkE0RS1gP7qbjTI0t8XpaYj59LCPVLvJJLV1Wr0ewaHWMI8n4SQUxiVeLfdrKFH4Pv+2I9GQODLquLM8M8IkrdqEVMU/VHeMlx2tCMEdBi3T0tX2SChsEY0hu8jBjqvZpjUni1pEUgEso/sLM2fHw1NjK1FL8NKm0MbSVfigkg4WbsiE+WA4o02ourMNOycjKbm5YVxITWj9rj/cA6BJKidzQDTKuHnkFwNlqKZX7/1WJ78M0RSyWQ/RyPBu0MF/KVEq5oKXwkXoJZ0V1OYzefR93wPQ9vpYkmxUFeIwLmq5v+X1fZkcnSKrsfWOftzZ+tYi8058qBFT7rH2ohvlRIwWwUOW0XVaevR7s+XxwQZ6jQVimnw7Kgzi9CiPRnB6xjmG80soKV+d9mSBbEod9ZXRCgx4/3D+RryhB8UnibU4dllrxiW6xKFc8eb2/eMRC7DzPpvPbAshmNRZTvNhkZVbA2hBD829dmnwh6z13O/B0F6TUF2ldeHgSKDJvI8NHugS0Ng/QTs1S+12mp2SOKEOolMoW+fnE73aUs/uaiGc6ZMwSmt8GWg/0PWAWXi3YKJ8RRlconZa0lXm5oF+0y5PEarfnXw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: relfsjhQDeXDOPRQgS69U7WBLl/ycEwsO73KOtCAiePRKYmGacLn7wmrkaW+2pGmRfg6KpYDelGNXweaar2AH+KevF+WU7QK8xsfjBfiQYKRD7VIkhyUlKxY+3cdzw5RHx7179YUALhHvv+5tVd6IgaUQWHkQ+deJG6LV/uvvPKm9Ge+QerxsVIZ5GT4K6WkZLiHGO1n/opOKMK1uw8brPoZ9rKq87mfVhhw066wIovC0EWX9VUEs83xILjFhIgWtm+NCvZdhpc/AjXKyWKvWprf/vZRdQuHQIfi+v1k7T5zBKBuckBtLVPENERT2HIJbDJYw1o4XMGKTENY4iRx/KSsflVrhBaEvMYtKgB/6//ZGQeGa83FnCzSBlpxYLR7dHV4DjgR4OinMSJKWO7477Lxe/TkeN2y/FzRCKBQ4hY8n/sU835pJPcrK7Jh7O6/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:50.5601 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37ef07f5-c86e-424b-f721-08df5059bf8e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018546.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8849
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
index 8f86b58684dc..d26b460dc7df 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -27,6 +27,7 @@
 #include <linux/slab.h>
 #include <linux/timekeeping.h>
 #include <linux/uaccess.h>
+#include <drm/drm_drv.h>
 
 #include "amdgpu.h"
 #include "amdgpu_userq_internal.h"
@@ -459,6 +460,27 @@ void amdgpu_wait_event_remove_queue(struct amdgpu_wait_event_mgr *mgr,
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
@@ -508,6 +530,11 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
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
@@ -535,6 +562,7 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 
 		remaining = wait_event_interruptible_timeout(
 			mgr->wq,
+			drm_dev_is_unplugged(dev) ||
 			READ_ONCE(mgr->dead) ||
 			(queue && READ_ONCE(queue->events_closed)) ||
 			amdgpu_wait_event_has_match(mgr, args, queue),
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
index 89f5dfa479ce..0c44bf24f62a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
@@ -68,6 +68,7 @@ struct amdgpu_wait_event_mgr {
 
 void amdgpu_wait_event_mgr_init(struct amdgpu_wait_event_mgr *mgr);
 void amdgpu_wait_event_mgr_fini(struct amdgpu_wait_event_mgr *mgr);
+void amdgpu_wait_event_wake_all(struct drm_device *dev);
 
 void amdgpu_wait_event_remove_queue(struct amdgpu_wait_event_mgr *mgr,
 				    struct amdgpu_usermode_queue *queue);
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 658683212b39..4f8107249d1e 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -352,6 +352,13 @@ struct drm_amdgpu_wait_event_data {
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

