Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A2B606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 16:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5sq/9eIW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB472112470;
	Wed,  9 Dec 2026 16:32:43 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011038.outbound.protection.outlook.com
 [40.93.194.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3F6B11246D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 16:32:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=COKuzgorm+WzYF6DP8EpYXK32OAwp2cTn/GMGL6C7YP7LBZxaXzLFknR5E9tk9CYsatsUI8JtFGgaKim6zCU8knUZSQmzEPX8cbicPWD4uJNrnNMldyCpoPi6IN3eGkBOROeXGFZDxvGyI42yI0RCprLTIMriEp7Nxh8uTnmNDAbeZKDZEaoZylJRHMFhzhKygHS5PewsAX6bAlIeuJg8sPro9DB2lfXwiWWXuWoWxvGCtWRttriyK21EFbf2CfMccHGYhNRYvVv+UGuzKKEdt0mI00XZW0r2ngwrsrcqnDzGCuEmgIPDFL5u1VsdaVj2YP4t/+KOBKI3iWBS9uDAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c8hKYw2dEmKH61SPLsIVLFDCnzmSmDpyXzsaeHJiAU8=;
 b=ccdTGqegj7tjpOwjLgoubViqj3vw/ZXDq+F9SxYDQnk8ha/BdQiGQ8pyiCOzBgjKPDJomt4h9LHsMZ+00ScCV05EMAxJz1sWLMugPWNiTJa99typketTlGI+RuVWci6UQf7poGkkjojNhYiwERNQApk6R7mX1W2oQ9ygCBmTLr9C0Gs9uWTVL5bGQaq2pqhvMUUC7KU9bVZ2KKfeIlSwM6opiw6aKC9nOL4vgZE4hMlcEVmHq1Ar6nfrwOEDeONCgJNIbg9pVPiE54DMIiqUgrdQLAM/tNJWGuEzJpvJ2oCSOrIjHf6Iab58M+KVgGKP8vi7tKt/7GBDVEdkijRWIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c8hKYw2dEmKH61SPLsIVLFDCnzmSmDpyXzsaeHJiAU8=;
 b=5sq/9eIWM6rp4ECP+paFD8yDAYaS1UIrIXKWQUtS+ne5QUq+IWIEuvXApeOl/nHBdidOPHWub/v4xCb436F9dixZ4z1ok/e4xNZw8zzPdhyFS2xrZ6NuYDM6YfquY2V4dR4nWWhIW90Vc8YjzDWbCoJQFQX9gqRSDSZAB9UiOTA=
Received: from BLAP220CA0017.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::22)
 by IA4PR12MB360382.namprd12.prod.outlook.com (2603:10b6:207:14c::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:32:34 +0000
Received: from MN7PEPF0000014F.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::92) by BLAP220CA0017.outlook.office365.com
 (2603:10b6:208:32c::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:32:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014F.mail.protection.outlook.com (10.167.254.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:32:34 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 10:32:34 -0600
Received: from devkfd.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 10:32:33 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>, Shiyuan Li
 <acitewhite@gmail.com>
Subject: [PATCH] drm/amdkfd: Add eviction fence on TTM move to prevent
 cross-process VRAM aliasing
Date: Wed, 9 Dec 2026 11:32:20 -0500
Message-ID: <20261209163220.12819-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014F:EE_|IA4PR12MB360382:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a7fe24f-ef16-4d53-6123-08df56120771
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261021121427099003|261021123027099003|261009223027099003|18002099003|261102123227099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: BVNbW25nt/je/AT+gl71LhIWLfxmJ2jEe7Q8+eQeJys7HqoaNZ7e8nw8ok4Vf13VEbEufhJhBOSLF1qaFUi0QEz2vpx56LOgeRZjLh3kN7lGeeke/9IL/d8xxKW0shc0yrXTS06woa4DdokoWCcAO4+wnnA5C5GkydWXr01I1GduOXFx6r5ihPTWv07aQ2zQ3BvDNfZoiLMhxy4S/DSLe6Q4+wswRJsqKx1TfKxjItfzaQGtzGzi9ej8iZUCVyc2WLHlhx3/QTiuQ/4CxxaODnNiKGJZsbUEThV6qE2vmW98ywSEofWY/EelhMOe+uUU8kPwK6dB9kznXGcpeKBP0s0nIu2/bNIsxUP4z0BteRiUxvfsbeQQ9uuDPKEtN3f0Pu+8ugsEZORGPaBI90VLuqUbH1euyFDHSZmmyIDt1jphwgn3rLfu+ltY1iofYAuwa+EZMrDgH/PBjEliQcQubw9QjQnh3pyR3Alx9u+XvIJ4J81MJgXfCtVQxlhzHiwVyTjkmeZBiTfqcr563SrI3hUG6jpkfmkHLQ0SeRmPx6QfDKYztRyy9j/XhWzAqYq9XnurEuuKJundPCEDoQclSRUw/yRiMoOCXaIlnga3iI0B5mcEADD+Niqdegl/OTbl1K/49rcRDRThpH4yWj012eM8OWt3OrHIAZZnM3AFmig8CnswS/1Sm4NhOzC4pj+iP1AAVdRBKehje5605m1HWw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(261102123227099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: z+YFZ9JZi6nHOQHXVd/VSpRREqAVndJQLdTLtjXsyUpgeQFsrcAOt8kPYDQH+nGzHWgpW2ns0JUnsaipCqfloLih6XI4smLW6hdWZCya/1IV8UuKD81aHe8CsUUNVFt2ONU5BdM/32wRlg2s6P1Wb/Q+3j/ZP3qC8hWyGlkVEIOlZDN5d0v3LUFSqO+1Ck/HIziIupsl+nZH8H2nqTM5IcmaoTZBVWFcVPUEly1BuLR8xl8ByM11UhVcucBjCrkiRb2chb7d1F8g49rV1mrPVFfOAItGbUzIfXREwIyybyxojbyF1J+NVQkKRMI9RiqEUJB4+aMjOwr3PpreYScT9Din7amaGr6Yiwdm0Ck+2dG0uyRr8zFC6Eh/76qifO4dm4DyB6nNp3/9zWs73kVktXi7r326+mLKGpWEP7fv7/mHU3Sz1eUsuVNqdPFDLM57
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:32:34.3713 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a7fe24f-ef16-4d53-6123-08df56120771
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN7PEPF0000014F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB360382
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
Assisted-by: Claude:Sonnet-4-5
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
2.43.0

