Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BA0606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1OejHaf9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B995112040;
	Wed,  2 Dec 2026 09:50:55 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011022.outbound.protection.outlook.com [52.101.57.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC652112035
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cq8g2s3pco5ZJU6v7Dr3xqScrMBNr+LsWLQaMLfYnLm6gZc91PQG2DN3X8Wr7hZkIoIK7ZspBqA9RlfJbAndujDTq8FFSVa6/MjxXkTbJzYHRFPOWFoUCWAD4CARQB5nAILYFowqmM3zhEorDM6Seq0CAe3DyZF4RFxAlpW/5PlSuZyxu1WpsNIuvqDmvoj9Jgto0ij8tba6xKiTOD0fibKUq7zTnFqGwozXkhpG5wbjX75E0tdeHrpfrlvaVPPpW/d6mcCnwFmzoNftenBBD8G+PeEIj/kXicSR1EA8gtfn9U6nMW4hp5zPcavTLQeEQuay5TodVvhwBdpV9STwBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7Igl2pAEhaDJbMRr/n24I+E7MY4nB2qaWsoDm3QdGQ=;
 b=lRVq0EDcNrFVtIuF3aMQYt/qbzzH9Ic9u+SWw6zt/gly0JhucgIeLibsuXNmqELVcWuSWtA0JtlOG6vJouSZ4nixuFT4mTCUYVxVXYIxp8yk0PnWytcgIMiHWLNBROIC3I10LEFFazat+0lKfX5PcttEWZYu+zJAJafaJpNiY8Jgce8SFLlpcXgvvhRpeeQmbQlYhLsthfcnbk4kV0t7H12TFnYhbREvULS1oaP8wUZPazr99mL4owyUqCO7eggkt2EOp80PgTZtrxlmdZAXXmssf+qvVGzn7c1eQxQEh21ps+7DwMav/U6Q/IgN7icEVJ3qoXWGqiVBojEAbniSsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7Igl2pAEhaDJbMRr/n24I+E7MY4nB2qaWsoDm3QdGQ=;
 b=1OejHaf97UV0i2yuHh2vesgVqCGV5wNhVwBZKKGS66zQJFdETLhsZY8PxSK0mKsIWiUfQBjExAT5yDWyKG2c+fFYEzH6kfNZrWuprjuMPf5UoNr6wyV2hOrusfVn9C0fLzwKsGVofl978KKwgdFfSDffyOP/KHq9PVSpV8Yjc3s=
Received: from CH5PR02CA0019.namprd02.prod.outlook.com (2603:10b6:610:1ed::12)
 by DS2PR12MB9711.namprd12.prod.outlook.com (2603:10b6:8:275::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:43 +0000
Received: from BN1PEPF0001854C.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::12) by CH5PR02CA0019.outlook.office365.com
 (2603:10b6:610:1ed::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF0001854C.mail.protection.outlook.com (10.167.248.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:43 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:41 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:40 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH v3 07/14] drm/amdgpu: Record MEMORY_EXCEPTION WAIT_EVENT
 notifications
Date: Wed, 2 Dec 2026 17:48:55 +0800
Message-ID: <20261202095013.4175988-8-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854C:EE_|DS2PR12MB9711:EE_
X-MS-Office365-Filtering-Correlation-Id: 81e3bb98-a6d2-4aff-6e29-08df5059bb5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|22082099003|18002099003|56012099006|261021123027099003|11063799006|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: m4IpSY8GRVTzVTJ6hTtbrQR8PIe+Nl0q2OEs2XscOd0JlVitnjs2LGVfHH1DWW8gdtWoLr/ApiwJNJYNTrAv84Md3BtbpoGTRvH1dDV/pRbOsY9bVtpVnEalMeD+eI/OqvgkN+W0Di/MCuN22KJi1UO5/dI1Udeu1F97UOz1hfeitEdG1TcvZYDHQY+IOfzTTssBJKsC2xF4x0Z6KP0p9ojJ7/aJRj5qxrGCTf14prtMfYA5+0St0T4cw7E+8/QcZ2pw9P892fj8mBHddJTa54Q0DIZgAkuX/Efu1BledB7QIRwC1ZmeaIhfBsXNRquca5QEf52AUx/PEpjsU2cDtCR9xNUJ4PvzYdWdCfWi1MHizbYzpP7XYgsBO9pjVXBktx2G8KLLiX+2RW3UWvenFHfw16oIiw9BYdG+RTlrqZQC7a35HqHfdEWxtLtYvOqCMlredWY+1qHC3SNU4kXfeEGOaBmjIYEQic/kcmRDh0moVQUK/83sAxR/kPvy3v8EGK8iEtEwrKujigUO4C49u5TocZ3Kt8jvDvdyy/YlnuMnEQjX5tgnjwDrFMnXtFJCEFqJy7kcxgBjbbAKt2q5obN6AK4YIfsiyhRQJhrMPevOaru6895T1DMG0SsJtSy+FgcANgLuUfMuXqA3yicO0oUmZxDXOwQAmFjM/dW79betjWaQrUd791LOEpBMviYVRdK9HCvf5uWOJsPvcXWgIg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(22082099003)(18002099003)(56012099006)(261021123027099003)(11063799006)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cLCibMewPaLk1p9lK1K9oM9d3NqsYH74orY9pg7FQRiNgYIxzyJGaOLQiuZvz3xH/7r5ePP55HnUz8i8jnJiU/5mHNuQ8UKYvjT/YwOu94d4fYM6h1iklcYOe7Cy6HC0j1iwswPX0s8enZA0wKeYEebJKQ48gm0pkCy+St0umTaCy1aENOthK6aiN18iq38yKO9CWzyRMXaCy6WQ/k5stmUB2TeEro+7rlR7f4CVCrdt6dbMR1t+DY/DLJ7L9CF2PmiT0ff+TfaDgaZAQB/ikAL/+WgzknRspfDF67Prqn0p8FHy5+z0uQf8K3uzIl03LLr8PUslhuKMZGJR63LpqpcYeC+0F6bih1jfLN1TIXTzTOjn+eJYPYpJoZ0x9KX1sWkrwhXQIEFNapwpbcDLuYMNl1UfRdgge4vou+P/IgM48Ab4qZ1TLCMmWZ9v/rDh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:43.5301 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81e3bb98-a6d2-4aff-6e29-08df5059bb5e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001854C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9711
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

Record a MEMORY_EXCEPTION WAIT_EVENT notification when a valid GPUVM
fault is cached for a DRM PASID.

The PASID ownership mapping resolves the amdgpu_fpriv associated with
the faulting address space. Use its per-file WAIT_EVENT manager so that
the notification is delivered only to the process which owns the
faulting PASID.

Keep the notification in amdgpu_vm_update_fault_cache(), alongside the
fault-cache update and MEMORY_EXCEPTION EVENTFD notification.

MEMORY_EXCEPTION is process-scoped, so no userspace queue is associated
with the record. The record carries the faulting address and the
protection fault status of the VM hub in struct
drm_amdgpu_wait_event_memory.

v2: Report the faulting address and the fault status in the record,
    they were always returned as 0. (Jesse)

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |  3 ++
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.c    | 50 +++++++++++++++++--
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.h    |  3 ++
 3 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 27a6a2c3540f..34b72f08cd06 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -40,6 +40,7 @@
 #include "amdgpu_vm.h"
 #include "amdgpu_vm_internal.h"
 #include "amdgpu_trace.h"
+#include "amdgpu_wait_event.h"
 #include "amdgpu_amdkfd.h"
 #include "amdgpu_gmc.h"
 #include "amdgpu_xgmi.h"
@@ -3421,6 +3422,8 @@ void amdgpu_vm_update_fault_cache(struct amdgpu_device *adev,
 			WARN_ONCE(1, "Invalid vmhub %u\n", vmhub);
 		}
 
+		amdgpu_wait_event_add_memory_exception(&fpriv->wait_event_mgr,
+						       addr, status);
 		amdgpu_eventfd_signal(&fpriv->eventfd_mgr,
 				      DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION, NULL);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
index ca9ae06e1d3c..3ae131ce6b8c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -280,10 +280,11 @@ void amdgpu_wait_event_mgr_init(struct amdgpu_wait_event_mgr *mgr)
 }
 
 /**
- * amdgpu_wait_event_add - append a WAIT_EVENT record
+ * amdgpu_wait_event_add_record - append a WAIT_EVENT record
  * @mgr: per-file WAIT_EVENT manager
  * @event_type: kernel-defined AMDGPU event type
  * @queue: queue which generated a queue-scoped event, or NULL
+ * @meta: event-specific metadata of the record, or NULL
  *
  * This helper can be called from interrupt context. Allocate the record
  * with GFP_ATOMIC and take a queue reference for queue-scoped events before
@@ -292,9 +293,10 @@ void amdgpu_wait_event_mgr_init(struct amdgpu_wait_event_mgr *mgr)
  * Queue-scoped records retain the queue pointer as the internal routing
  * key. Process-scoped records store a NULL queue.
  */
-void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
-			   u32 event_type,
-			   struct amdgpu_usermode_queue *queue)
+static void amdgpu_wait_event_add_record(struct amdgpu_wait_event_mgr *mgr,
+					 u32 event_type,
+					 struct amdgpu_usermode_queue *queue,
+					 const struct drm_amdgpu_wait_event_data *meta)
 {
 	struct amdgpu_wait_event_record *rec;
 	unsigned long flags;
@@ -308,6 +310,8 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 	rec->queue = queue;
 	rec->data.event_type = event_type;
 	rec->data.seqno = atomic64_inc_return(&mgr->seqno);
+	if (meta)
+		rec->data.u = meta->u;
 
 	spin_lock_irqsave(&mgr->lock, flags);
 	if (mgr->dead) {
@@ -322,6 +326,44 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 	wake_up_interruptible(&mgr->wq);
 }
 
+/**
+ * amdgpu_wait_event_add - append a WAIT_EVENT record without metadata
+ * @mgr: per-file WAIT_EVENT manager
+ * @event_type: kernel-defined AMDGPU event type
+ * @queue: queue which generated a queue-scoped event, or NULL
+ *
+ * See amdgpu_wait_event_add_record(). Can be called from interrupt context.
+ */
+void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
+			   u32 event_type,
+			   struct amdgpu_usermode_queue *queue)
+{
+	amdgpu_wait_event_add_record(mgr, event_type, queue, NULL);
+}
+
+/**
+ * amdgpu_wait_event_add_memory_exception - record a GPU page fault
+ * @mgr: WAIT_EVENT manager of the DRM file which owns the faulting VM
+ * @va: faulting GPU virtual address
+ * @fault_status: protection fault status of the VM hub
+ *
+ * Can be called from interrupt context.
+ */
+void amdgpu_wait_event_add_memory_exception(struct amdgpu_wait_event_mgr *mgr,
+					    u64 va, u32 fault_status)
+{
+	struct drm_amdgpu_wait_event_data meta = {
+		.u.memory = {
+			.va = va,
+			.fault_status = fault_status,
+		},
+	};
+
+	amdgpu_wait_event_add_record(mgr,
+				     DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION,
+				     NULL, &meta);
+}
+
 /**
  * amdgpu_wait_event_mgr_fini - finalize a per-file WAIT_EVENT manager
  * @mgr: manager to finalize
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
index 83d9a59a4a45..75cf1c616a06 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
@@ -76,6 +76,9 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 			   u32 event_type,
 			   struct amdgpu_usermode_queue *queue);
 
+void amdgpu_wait_event_add_memory_exception(struct amdgpu_wait_event_mgr *mgr,
+					    u64 va, u32 fault_status);
+
 int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 				struct drm_file *file_priv);
 
-- 
2.50.1

