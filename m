Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC6D606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1SGvjwnO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C13D10E967;
	Tue,  1 Dec 2026 05:32:41 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011025.outbound.protection.outlook.com
 [40.93.194.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A158C10E8F3
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=al7VId/OGSkkLWfOG1WdJg4L6DjPEMMGwNvx8q828SAPkADyvFx9wx33ES60woyrvHQTHSdT2r5xh957M4p0OnDp4DKvTUIwx4ndEqvU8+yUebdjjz9yW0z/4DKEitBJDN0f1m92Ht09/nHaESfgsVcTo7/mSFvL1FFsh/AoVLGLf3eFXIvC/you0WT84swXwiulwe8q7i4AxJ5Q95yj3sDiMG0MCAHAN2Ya7kUl5Axx5SSQbxlR7jMwRlT/s3LVZViVAxwStWEzmATVpDAcl5k2vtGlAA5/01eZ7ejT7IWwPrnnm9ESrpelmvrGtcn5dYpUGHdzozBfrTmwKaijvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7Igl2pAEhaDJbMRr/n24I+E7MY4nB2qaWsoDm3QdGQ=;
 b=hNcHFQ9A7AN6ujbAIi5cX5gq0vKR+vJ8mocyFRZ7cQjoNbDwhGSQhQeylspr6nJyp3ag6BtXiaMrRWpCwQ1ABWDV2nD52wy739cHVh6LaCBmkv9uWE51nGwLCXgeD9jYZb5KSRKKbOlQPckmm6isQkcCLufv8DOK1LS/ZP9ttATUCHoLQZclzHPN42cBfl7pEXgxtT6MsmRbJDx5DvWcKzdw1sgeZ+Rm4+3arM9p4gdRqisccNkTPtz6Zut5rLjepGohLvB9dgQIMM6duQSMyYv32ddJuZopn900DGn72MKfuuc9sAGPcE016fkc6i8jrm8Z7yq2OiGDkNQUR/+WHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7Igl2pAEhaDJbMRr/n24I+E7MY4nB2qaWsoDm3QdGQ=;
 b=1SGvjwnOjJqFf2Z7F+UnHuIr8GXeS92lQhxwfX/Ar3votnIQcsFXQo9hAs6KVJuLmMNi/GC/R+IQZutIVImfSKwbYHMGSaaBUK8JiAhI8HzSlsk8j+aLKbO2qsvmVxOKzgRnzhROWzhOfJihGFf0LGl8i5532O9rCOpO8x6OdG0=
Received: from PH8PR05CA0009.namprd05.prod.outlook.com (2603:10b6:510:2cc::26)
 by CH3PR12MB8912.namprd12.prod.outlook.com (2603:10b6:610:169::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 05:32:28 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:2cc:cafe::31) by PH8PR05CA0009.outlook.office365.com
 (2603:10b6:510:2cc::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:32:27 +0000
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
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:32:27 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:22 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:22 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:32:21 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH v2 07/11] drm/amdgpu: Record MEMORY_EXCEPTION WAIT_EVENT
 notifications
Date: Tue, 1 Dec 2026 13:30:50 +0800
Message-ID: <20261201053159.2550315-8-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
References: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|CH3PR12MB8912:EE_
X-MS-Office365-Filtering-Correlation-Id: a29c4a45-99ba-4cfe-6257-08df4f6c7cac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|10067099003|56012099006|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: JadahCAJlp1jmW3UvqKYt2O3Kkld3xWCjLu3/tvbSZEKckbprP97ebeTYJkit3ZJ6lKVJAAoO2/eoBEfqkf6n070YsY9TzwfhiA1tgSh50tS320stfCgoe5uYT1JnkQmY3MkkrOlOyL7MOHYAhHTKsECsSxPwbMFyMiPgL8YTPrygPsJbhsiM1MGWtxHOsZJFN4E/MFzKbOI+RRbzgKLEY+0Y9xJT4jwMst7C502y9udg5TUnq/pmOb5yRW2RMd4uAIFLPBUd0HKA9jN17QTzBvUEKpb6gaJRWRftDNkp4XYNwa1mIy0SV5J2BlbXn7o5gM3n7uXXeEQdmf3eI9cQVf8H4VnZeoEokwjoQf0GKt7RJizxBqSBa7JP5Dc8BQS8d/GlGIBk6/r18BHu/9p9zggC7jmJwKDVoqP5rcfw33DO9YLCV9VmG9Qx/fZhCAIFDgL6tD16CGDVQ8eOd+k7wrAYYinSWx+M0B8NbW07/bwa3Cx9b6ZqfsjgT1oLuyL4u1xApg04u3Wewcu6ARGKlgUzIPqPqFvYh+msIS7Nk79C4t62zEIB+DAOwfQTjITmnJXPMbsy6H87bDQWLvreIrxL4WblpBtVU9+yM28nNG2QX4ms4LunFhiiuyE5Jg7nAT+Fu7Rg2fVLYHW1KFJ8e7EHyufeEwE/a0Mwuhr0vv0WhOLe+zy94pHKQpz+BQnCl8/pBpya2ZWV2pQ9LyiqQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /qRVU7nR3Wlj4uYpQEyQZK03UByqq7Dch44OvcVuGrHh1kcguP2kD/0cIkZXM29mMQeBs/LUgsG3cGDeESRmOgEACjy7aQu2zCZ5xxd2Y+tNmsio+ja/4GebwuwDS1YArEN6KwWgsjznyenPFBcdlK9TBObPl5Ko9STqSOlO6sPWYlz9jSpIPzrV90A8PoUDmqTl3SpkeHz+c0ZBfHWm8J4vlkDCg2fGAzADIA2g+F/nfxi7XZm4MGjVH8uL29ueg0Ekta8GlNPfxcQKM+djYOhg1pGurYXB2SLKK8cpG5me3lI1uQaNR6Qv6w1yjzHSrrusA0GaQHcgFrWK+oNR3TsM2Hxk4Y79M9eWbM1zdpeyBH4K7ckmUkn7A7Jf/SCHeEedTfcWu+/aZRWrifrH9L5RIV5bGnJRfNSSVT5tkmV8eMm0vul9aK5kwcM9m5K7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:27.5616 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a29c4a45-99ba-4cfe-6257-08df4f6c7cac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8912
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

