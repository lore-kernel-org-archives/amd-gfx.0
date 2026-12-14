Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD15606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zaNnZbd8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 103F810F624;
	Mon, 14 Dec 2026 14:14:36 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010006.outbound.protection.outlook.com
 [40.93.198.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AC7310F624
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:14:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oaNMNlP4Qw7yo2lMBhXQ/2YnIa6S4jKjJb0+qLIj9H2hfG7NJTmi5qTJbfWZIBoZvuFK/raBAAHCBsqGiQtgXZqasyy/G/nH9H/wOh5Q9RUKoY7lInvLXlvdMswBIrXFzMVOi2p5/wMG9gtZZBDhGSokymAHIJ8nABWhihjM4w6Yf2zR/TZi60r30gLvsTY8U+B9PIYgtwaziCzZk02VrasgXo1P/yQHrv7JSpfQ8bfh4t5goUnoqk+Bxc5Uvfm+GzYHI7JeeGs/CogfyaT9lm4Dvbsrk/+RTsdMVg7VFbMnx9Hwor8oV7xrh+/0inRxCPvKsAf5wgQ0ARuQ7jvufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RBXHGT25I4/b2wCZGfRNJ+yfJMpaKStPX16ejcGyJF8=;
 b=wo4KGHVaG4o0In+4P1q/nlwTpxPvIjHS0ToTD+nEB3eZGF4sBHp/4ep6EbQYvnaUwrmeqcWy1ITONnJoWuFZAL64HpaYUGicifePbwnSkhC6WNx6xRvaUvMmpmcoNhr73wQnA2+0ea1NiTePgV4eET9ETEKC+dCxwLuHdXMQFe5eVDsXVyVvSJ/l1MmvdVmKnQF0Mvd9mi1sHEHl/WN9oSxsZVvDhedxdHzrhexe7rbecXeWe/gyRUn2jt95vuRkwZGxX9lO6EJz83ruMw3HOU3EDXaYZkVtP5rmYRWvJyvZJmAkt3esA7JPTLvIle10JlxQXV/pi4ZxsbMMQEVQYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RBXHGT25I4/b2wCZGfRNJ+yfJMpaKStPX16ejcGyJF8=;
 b=zaNnZbd8+43gC+UNCrdUTxun2cP72PkUrPKfylGEZP1KYU3bfKKnYaHdqgX5F0YZJU0PKM3XGuKJqqW0HK+tyClU/Zk0TQ0gVM3Nbd2vP365Qm4LCYMhbJmnhueGRFwfe9cEj1FKyuqSe10eS2CCP6tT/1e/Epv1vHanOXD9Tf0=
Received: from DM6PR02CA0145.namprd02.prod.outlook.com (2603:10b6:5:332::12)
 by IA1PR12MB7640.namprd12.prod.outlook.com (2603:10b6:208:424::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 14:14:13 +0000
Received: from CY8PEPF0000005B.namprd21.prod.outlook.com
 (2603:10b6:5:332:cafe::68) by DM6PR02CA0145.outlook.office365.com
 (2603:10b6:5:332::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 14:14:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY8PEPF0000005B.mail.protection.outlook.com (10.167.247.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 14 Dec 2026 14:14:11 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 08:14:09 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>, <acitewhite@gmail.com>
Subject: [PATCH v2] drm/amdkfd: Add eviction fence on TTM move to prevent
 cross-process VRAM aliasing
Date: Mon, 14 Dec 2026 09:13:39 -0500
Message-ID: <20261214141339.43426-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005B:EE_|IA1PR12MB7640:EE_
X-MS-Office365-Filtering-Correlation-Id: acecb907-7737-4820-82ed-08df59ec86e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|13003099007|11063799006|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ss+Gt5Zu47kyEn7fSZz2WyfJj4STolDOQ9n6xbRpwnv9zoIGhcHAPONOk2lMkDcwaHt3gWqJ9tqesdP/aXf1in2ceWIwBpowLYxTxWe0RKiUzBia4qaQONsTcX/NErCKfujTz8A7qiBqTf+Wu2dY1eEYmCIXIUrUG+BOuVJt1EhXrfGW+YF6ejXEKGEmMA06yCJ/I42Lz8+MyCzdl59JavYYjPE0s9Q9vn2sUqbFmcMBPUhJeTB0rJJIdq932VG6AIzpbx5w8UJ9aNMrzCj6xwsGg9UCOQUjEqYubOFcxjFGPMtT+L3NvN3vjhNlG3ItJlCDJMN1WdSJgik6kF5FsT7rTCDVlF0PfUNPSa+sp/GTd+u4BHUnjSVrfuPUiG9i49VPeTFhjx7zc2D022hygOWxBv6c2R+dnhA4KsLQE967il7elDV2Bc3D1dMwxIN3mZGqNcN/8hj94xsONkmMfd06wQ7XABwwvf3hZtavzw3sB9d0ImFmbeOSEWLIH/1hyAEcOcqau9LaAEwJEP6/sXZ7RESXGZiH3fK+Z9gQ40+tZsIenRASPnAKGBjlwJrHnhjk18tOWI3xz1KFVFqC9F4m+N4uAENlPGH1Y+uyddIYYuLRn8o34t030g2JbhoLi1aKCt4U+eZq4EeDy5aNCeXEpau0KvBKfbzB2+3/7SU=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(13003099007)(11063799006)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ABr0rQhxoOytXprW9QGxeZ3XTr2jmt22NqLZfu8R8Ig38MVC1dJw+uQ2/24ESjDYgtmmNE+vhX+rqYkq1O8mzI1pxqjbO5dtQ61U+0IHXKYqZtlU9sk8uoEUWPKDra2w0lgU6SdqXiUhOFO6g0+ABeNqHIMfr14YDAHRoydaXAt/suUlJZ8pW6H+0QdnGubaNlFBlf5A4W+YoXy+Zcd/mN0z/2tUsLU1uADyX/3y68KjTPbat+xER5CDqh7nGuwFffrb/S1fTWFlmvGWJcvMx/lwdkk7kGBEf1srgsxuXvdYVS8acUduui8UTKt/Ngy759UPnW9ylcHQ0pJVDxwYJC8in4qWvWB8xfWfNDtdYGlGwtmK0L799ZcCtYfImI9jh4PiTE8IwFCadIIt4Y35R4mozBQMwMDKufyBV+P59wibuDlCbCHZd/G01Hn7I+27
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:14:11.9610 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: acecb907-7737-4820-82ed-08df59ec86e9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7640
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

From: Shiyuan Li <acitewhite@gmail.com>

When a buffer allocated via VMM API (hipMemCreate) is evicted by TTM,
the KFD process's eviction fence is not in the buffer's reservation
object. This allows TTM to hand the physical frames to another process
before the original process's page tables are updated, causing two
processes to access the same physical memory.

Add amdgpu_amdkfd_bo_fence_on_evict() which attaches the KFD process's
eviction fence to the buffer's reservation object at eviction time.
This ensures TTM waits for the process's queues to be evicted and page
tables repainted before reusing the frames.

The fix uses the same fence mechanism as the existing KFD allocation
path (amdgpu_amdkfd_bo_validate_and_fence), with mutex_trylock to avoid
ABBA deadlock with the restore path.

Reported-by: Shiyuan Li <acitewhite@gmail.com>
Closes: https://amd.atlassian.net/browse/AILIKFD-906
Signed-off-by: Shiyuan Li <acitewhite@gmail.com>
Co-developed-by: Gang Ba <gang.ba@amd.com>
Signed-off-by: Gang Ba <gang.ba@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |  5 +++
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 40 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c    |  8 ++++
 3 files changed, 53 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 74dc307e5140..166009c0c255 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -215,6 +215,7 @@ int amdgpu_amdkfd_bo_validate_and_fence(struct amdgpu_bo *bo,
 					uint32_t domain,
 					struct dma_fence *fence);
 int amdgpu_amdkfd_set_sigbus_delay(struct task_struct *task, u32 ms);
+void amdgpu_amdkfd_bo_fence_on_evict(struct amdgpu_bo *bo);
 #else
 static inline
 bool amdkfd_fence_check_mm(struct dma_fence *f, struct mm_struct *mm)
@@ -251,6 +252,10 @@ int amdgpu_amdkfd_set_sigbus_delay(struct task_struct *task, u32 ms)
 {
 	return -EOPNOTSUPP;
 }
+static inline
+void amdgpu_amdkfd_bo_fence_on_evict(struct amdgpu_bo *bo)
+{
+}
 #endif
 /* Shared API */
 int amdgpu_amdkfd_alloc_kernel_mem(struct amdgpu_device *adev, size_t size,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index b39e7fd7bc32..72bc6cea0725 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -477,6 +477,46 @@ int amdgpu_amdkfd_bo_validate_and_fence(struct amdgpu_bo *bo,
 	return ret;
 }
 
+/**
+ * amdgpu_amdkfd_bo_fence_on_evict - Add eviction fence when buffer is evicted
+ *
+ * @bo: The buffer object being evicted
+ *
+ * When TTM evicts a buffer that is mapped by a KFD process, add the process's
+ * eviction fence to the buffer's reservation object. This ensures TTM waits
+ * for the KFD process's queues to be evicted before handing the physical
+ * frames to another process, preventing cross-process VRAM aliasing.
+ */
+void amdgpu_amdkfd_bo_fence_on_evict(struct amdgpu_bo *bo)
+{
+	struct amdkfd_process_info *process_info = NULL;
+	struct amdgpu_vm_bo_base *base;
+	struct amdgpu_amdkfd_fence *ef;
+
+	for (base = bo->vm_bo; base; base = base->next) {
+		if (base->vm && base->vm->process_info) {
+			process_info = base->vm->process_info;
+			break;
+		}
+	}
+	if (!process_info)
+		return;
+
+	if (amdgpu_vm_is_bo_always_valid(bo->vm_bo->vm, bo))
+		return;
+
+	if (!mutex_trylock(&process_info->lock))
+		return;
+
+	ef = process_info->eviction_fence;
+	if (ef && !dma_fence_is_signaled(&ef->base) &&
+	    !dma_resv_reserve_fences(bo->tbo.base.resv, 1))
+		dma_resv_add_fence(bo->tbo.base.resv, &ef->base,
+				   DMA_RESV_USAGE_BOOKKEEP);
+
+	mutex_unlock(&process_info->lock);
+}
+
 static int amdgpu_amdkfd_validate_vm_bo(void *_unused, struct amdgpu_bo *bo)
 {
 	return amdgpu_amdkfd_bo_validate(bo, bo->allowed_domains, false);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
index c1b5a4019077..e777ecaef84f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
@@ -1357,6 +1357,14 @@ void amdgpu_bo_move_notify(struct ttm_buffer_object *bo,
 	abo = ttm_to_amdgpu_bo(bo);
 	amdgpu_vm_bo_move(abo, new_mem, evict);
 
+	/*
+	 * An eviction hands this buffer's frames to whoever comes next; a KFD
+	 * process's queues read and write it through its own page tables, so
+	 * make TTM wait for them.
+	 */
+	if (evict)
+		amdgpu_amdkfd_bo_fence_on_evict(abo);
+
 	amdgpu_bo_kunmap(abo);
 
 	if (abo->tbo.base.dma_buf && !drm_gem_is_imported(&abo->tbo.base) &&
-- 
2.56.1

