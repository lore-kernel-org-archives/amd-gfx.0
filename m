Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9217606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 06:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cB5wm2Yr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 540D31123A3;
	Fri, 11 Dec 2026 06:57:37 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011001.outbound.protection.outlook.com
 [40.93.194.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B59E11123A3
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 06:57:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DT5ubFNBR3eG5mFc1WVakOMCjRAhuY7Cv9exavWO5fKa72PFITcbsONlTWO9fcR7P8A8EbSsI4jyBVTeUPxp7CNtzn/+TBFwZp6gfbYfjKHJVCWoYKMJgmr2JSYH4NeGc1E1feyoWAvZfOauJYu4Vfb2ivPq3rA9sA/OT+ZxfTLj8i5NI3QIDcVe4B6mrms/r1PFZ/xhp/GsNxJ1HzRJiXfggB35Ca8/IA6DpRPVQL6xxizARfxC4Y41c3Tv6WPbmCwVGhSasiag9czfwFfK9Kmvox2h3jerfcWFJliPqqZbhNZYvo0O/oiwqUtVxYcBYFGk3Ts29W+1eQHLgPgDKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2+JAVKgqVGKCwLB6bfWj38F6JWlbGMQFc/ss8hAiXM8=;
 b=U6SXM5DP/kC4jmMKfvFAILQx2TIk8rW6uj0HL0990FjTPZjz5TglqAZe2lsR3fRw+Uex7NZE0+s3xB2onrQ5kS/blVz3oRMllQdJfwKiKqiG/DxEiR7vsgWWcRLz+sF6nnOVjOfL4L7fyDwA9nJlrK19qeve7cQumTH/kzuz9nPUgqbR/RZKsBymP8gKo+Lc1bwQ1CLxrxcbUBL43a8ksl7bKY4UCXB2bvvs5l451pby9mQyxAkFX9V1kASyaq0CXXqyqT69FOEoBpsJni7CdJsasI2B6vgTNZhgCjgRcPSBoJY2j510wjNeiouG2KocJcI2vLWadUJ0BnORoGoJ+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2+JAVKgqVGKCwLB6bfWj38F6JWlbGMQFc/ss8hAiXM8=;
 b=cB5wm2Yriq+A+nu11ZesJRgz7qI1yedlQ7mtQ17GVbtuBgZoOhjjiXKdpshfWGO2l6pR880x/8foY3ZPbUJSQ/hquyY5iIAaCsCWFe73a7WD1y0uf6DUhPfpv3EXD9CWmW2rtcqlTVE4cZwa5gWVnpgF8PFg8fE8HwGzK3yXlhs=
Received: from BN0PR03CA0020.namprd03.prod.outlook.com (2603:10b6:408:e6::25)
 by SJ2PR12MB9164.namprd12.prod.outlook.com (2603:10b6:a03:556::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:57:27 +0000
Received: from BN7PEPF000000A2.namprd04.prod.outlook.com
 (2603:10b6:408:e6:cafe::5c) by BN0PR03CA0020.outlook.office365.com
 (2603:10b6:408:e6::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 06:57:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A2.mail.protection.outlook.com (10.167.248.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 06:57:26 +0000
Received: from flora.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 00:57:24 -0600
From: Flora Cui <flora.cui@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Flora Cui <flora.cui@amd.com>
Subject: [PATCH] drm/amdgpu: propagate VM PTE update errors from CPU updates
Date: Fri, 11 Dec 2026 14:57:06 +0800
Message-ID: <20261211065706.2883683-1-flora.cui@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb08.amd.com
 (10.181.42.217)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A2:EE_|SJ2PR12MB9164:EE_
X-MS-Office365-Filtering-Correlation-Id: 1cb35961-ab39-4924-977e-08df575403fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|11063799006|10067099003|18002099003|261021121427099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261021123027099003|261009223027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: TQbVLyigFViVHNdHAhRgTqNDambEscFvU6sOCKliiQWq2NXkx1kSBZSaeZkVY/MdLqJsTjcj0LqLXZWAoxLvNyvSwww+cbCfnOHqOnUkHXEGH7UlqKu8EYw60Z7WekmtbOAhQoXi6Taqfv0id6MDZ1GaXEtN4x5sOMpCE11rOjBU6kbbcBp226Jy5/zpkYxAwi0ghNNo3dJuDL8Bk7pyzWpoTl47NxelK9ZRzAVdcCR3sedRlYROIaGkA6bvraybzhAS7pi2PICZ0tMoeMPUtZGtX0HT7fDeOyqh003MkoF0kLuThnlna++GucoKYqLfpgQDw2SHVlXfZHBZGrs7a5cBw/4jUc5VTk8ejIeoj9hRQYVi/zZIMUeV/6iWJTSXj5A1loD7i+3HHLIBQbLoSI97wBJ/uN12q+OLTR5IAJ5g13sG7Z0W+wm+S8c79Ri6XKkv4g83WhMLz/+3VmrdOqABEGh9Q0LJfxVzSDBP1aaWANgj5RxtPk5ZM7BQBmK59Q+FDBu5eJtzrg95J8uThd7hVt3NaBpJKfOorLsNAtBX8Tsv1DgJi72S3AWv51DsVuSoAuHceEL2zYmsmkcEJpCm7oTE3fECwfuQB2T/RXwV0XvQ1Hubc66OoLHGu+PTo/O5b+7kIBiS0qjPrM4rl/NZDIzPaQ5df0ZTtzH8XMqQqztYwMSpjXBFsF97V/8SkLQl3HP3xUwIfSUWqCIa3g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(11063799006)(10067099003)(18002099003)(261021121427099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261021123027099003)(261009223027099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DmUFqGi5Ou/GNziQ9UNCe4u8a6tdkiyae98ZEQSELu4cTY1XdAkeiW06pkMZTD8E2v2LglN8cNkuUQuw60qxoiysTKj6EfoB/5SmAwuk8TcsBUfay0EsaNr//vGf3IgZbjRSoMGpzBSj75lx2Wzuqv49/BLEqa0xkHkMb/0WRJEtNHvN1E7YAu+EDGAksMF64yqG7nEuJTHJbQu0KYwRMUpgte0icyc5cnjwaInlxwJzMKhY5+GAlkhmiqpf1Uy1TnqPfuRoL27cYrUkMfI7C0P0Y5ebgwkOsfMny3XmLTiqz4Pl2RZUQT4Q0ZJtNH0yJorEbAwktwZh52CkPJXL5Nb5eC0FsgBrmSIt6PZP1wCxuu7mu1gJDpEFaNFiU/xubGSy5jl2QbepEpq9mt6YPrO52yLu7GQaz+oh7BRtRoTL7dE1TU24QlEnBP8KobK/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:57:26.5236 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cb35961-ab39-4924-977e-08df575403fc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9164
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

amdgpu_vm_pte_update_flags() discarded the return value of
update_funcs->update(). With CPU page-table updates that wait is
interruptible, so a signal can make amdgpu_vm_cpu_update() return
before any PTE is written. Callers such as the KFD SVM MMU notifier
(unlocked unmap, no sync object) then treated the update as success
while GPU PTEs could still be valid, allowing the CPU side to free
pages the GPU could still access.

Return the update error from amdgpu_vm_pte_update_flags() and
amdgpu_vm_ptes_update(). For unlocked updates use a non-interruptible
reservation wait. In svm_range_unmap_from_gpus(), clear bitmap_mapped
only after a successful unmap so a failed GPU is retried later.

Signed-off-by: Flora Cui <flora.cui@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c  | 24 ++++++++++++----------
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c       | 13 ++++++------
 3 files changed, 21 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
index e5c2b76b3a45..24918a1508c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
@@ -79,7 +79,7 @@ static int amdgpu_vm_cpu_update(struct amdgpu_vm_update_params *p,
 	long r;
 
 	r = dma_resv_wait_timeout(vmbo->bo.tbo.base.resv, DMA_RESV_USAGE_KERNEL,
-				  true, MAX_SCHEDULE_TIMEOUT);
+				  !p->unlocked, MAX_SCHEDULE_TIMEOUT);
 	if (r < 0)
 		return r;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
index 3e6f6d7f6434..7f6920b47436 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
@@ -705,12 +705,12 @@ static void amdgpu_vm_pte_update_noretry_flags(struct amdgpu_device *adev,
  *
  * Make sure to set the right flags for the PTEs at the desired level.
  */
-static void amdgpu_vm_pte_update_flags(struct amdgpu_vm_update_params *params,
-				       struct amdgpu_bo_vm *pt,
-				       unsigned int level,
-				       uint64_t pe, uint64_t addr,
-				       unsigned int count, uint32_t incr,
-				       uint64_t flags)
+static int amdgpu_vm_pte_update_flags(struct amdgpu_vm_update_params *params,
+				      struct amdgpu_bo_vm *pt,
+				      unsigned int level,
+				      uint64_t pe, uint64_t addr,
+				      unsigned int count, uint32_t incr,
+				      uint64_t flags)
 {
 	struct amdgpu_device *adev = params->adev;
 
@@ -733,8 +733,8 @@ static void amdgpu_vm_pte_update_flags(struct amdgpu_vm_update_params *params,
 	if (level == AMDGPU_VM_PTB)
 		amdgpu_vm_pte_update_noretry_flags(adev, &flags);
 
-	params->vm->update_funcs->update(params, pt, pe, addr, count, incr,
-					 flags);
+	return params->vm->update_funcs->update(params, pt, pe, addr, count,
+						incr, flags);
 }
 
 /**
@@ -919,9 +919,11 @@ int amdgpu_vm_ptes_update(struct amdgpu_vm_update_params *params,
 			trace_amdgpu_vm_update_ptes(params, frag_start, upd_end,
 						    min(nptes, 32u), dst, incr,
 						    upd_flags);
-			amdgpu_vm_pte_update_flags(params, to_amdgpu_bo_vm(pt),
-						   cursor.level, pe_start, dst,
-						   nptes, incr, upd_flags);
+			r = amdgpu_vm_pte_update_flags(params, to_amdgpu_bo_vm(pt),
+						       cursor.level, pe_start, dst,
+						       nptes, incr, upd_flags);
+			if (r)
+				return r;
 
 			pe_start += nptes * 8;
 			dst += nptes * incr;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index fe4e33e06a6a..57ac8983573e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1508,12 +1508,6 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
 	p = container_of(prange->svms, struct kfd_process, svms);
 
 	for_each_set_bit(gpuidx, bitmap_unmap, MAX_GPU_INSTANCE) {
-		if (prange->start == start && prange->last == last) {
-			pr_debug("unmap svms 0x%p prange 0x%p from gpu_idx 0x%x\n",
-				 prange->svms, prange, gpuidx);
-			clear_bit(gpuidx, prange->bitmap_mapped);
-		}
-
 		pdd = kfd_process_device_from_gpuidx(p, gpuidx);
 		if (!pdd) {
 			pr_debug("failed to find device idx %d\n", gpuidx);
@@ -1536,6 +1530,13 @@ svm_range_unmap_from_gpus(struct svm_range *prange, unsigned long start,
 			if (r)
 				break;
 		}
+
+		/* Keep the bit on failure so a later unmap still visits this GPU. */
+		if (prange->start == start && prange->last == last) {
+			pr_debug("unmap svms 0x%p prange 0x%p from gpu_idx 0x%x\n",
+				 prange->svms, prange, gpuidx);
+			clear_bit(gpuidx, prange->bitmap_mapped);
+		}
 		kfd_flush_tlb(pdd);
 	}
 
-- 
2.43.0

