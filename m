Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0EC606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y3ya0Jkt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBC9310F128;
	Sun, 13 Dec 2026 13:10:59 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013016.outbound.protection.outlook.com
 [40.93.196.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7785A10F13D
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:10:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QS1BA+iN024jwYMzEXAZ9yl1PNzxkZnI78yEGicj1QnIEQjJYBn/vrO1k34MMHFcrZO+/eJ4XnFxu5bE20JqUeHjMdkUGgEbdewqg83YqCAc1ssdBojeIRO5yjKPXEur9KodRLqixAKefyAZjU8xbj81AYxsWqnzF23tW95t0SOkRcXm9lSCKgGBm2mObYAFjZgnVvzjMpzScpUVyyQNfKzvFMr9b69EM0dGhKaxUtiN9nfNsQzAqGcANnWOCVMooYnxt6uYoQWZaFCoHgVymEGoqXUmfvArPw0o4KAZYsTej2PrfQZcv7OxFZfenvNnJDK5Nm4kMTcm+ehWR0tsNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tTo3v+FduH5DsNzUBS/BzzE/PGFrYy3SRcSsDLQvvjM=;
 b=ptNB0TXZ58Xj4RWl8fsdjd8IPnla/aIUalWQNS9YMQwa8pJL4BxYDZ2557iWfeqC3LdEZsKhQXb0WsNJ35CX0B67wZMDFm4FzXE1E5dMMpqqGO+d0O4xkaCZgDr4tPKbUgnZMtCNyVSXAYk3dT7VS3jtEd5D1S3isRRVLPneJJvDHh8kPamaPbsJmb2gLfoAKh0+vlwmXUo4ilXSwvZACtMSzX+5AgDk5lCcIzp25TJ9CDj/ZYswBaqZqxOBxCx9GhLxTI7khfLxfiiq5WocsZSVLgK6Wbga6AegJNCE1KavEL/EynaaNsZWv+9HpF6JvkH7qBRoIIm03d1oCuA3eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tTo3v+FduH5DsNzUBS/BzzE/PGFrYy3SRcSsDLQvvjM=;
 b=Y3ya0Jktwjks7Tq/De7WEqS0ValItful8aHew7YHzNF79kLcosa/qGOwkCvrfAcLiZNUZP4SUA+MYZOlfO5rbA+MQKNYL7xGTzlUDvNsYdE6ggi59/wp6az2wo/JRleluiwa9TM1SDt/jKEZJluy/VMi+6MgfgV3d14a+Z47zac=
Received: from CH0PR03CA0085.namprd03.prod.outlook.com (2603:10b6:610:cc::30)
 by DS0PR12MB8576.namprd12.prod.outlook.com (2603:10b6:8:165::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Sun, 13 Dec
 2026 13:10:49 +0000
Received: from CH2PEPF00016D49.namprd02.prod.outlook.com
 (2603:10b6:610:cc:cafe::11) by CH0PR03CA0085.outlook.office365.com
 (2603:10b6:610:cc::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:10:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D49.mail.protection.outlook.com (10.167.244.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:48 +0000
Received: from amir-devpc.tail3064dc.ts.net (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:48:24 -0600
From: Amir Shetaia <amir.shetaia@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Felix Kuehling <felix.kuehling@amd.com>, Harish Kasiviswanathan
 <harish.kasiviswanathan@amd.com>, =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH] drm/amdkfd: clear freed mappings before restarting KFD queues
Date: Fri, 11 Dec 2026 16:48:11 -0500
Message-ID: <20261211214811.3219956-1-amir.shetaia@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D49:EE_|DS0PR12MB8576:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bed9686-a512-49bc-1206-08df591a81a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: PgwibsuRAA2E87QHPG7LRgW79tTrJ87R3hJ9jGQcD17FkTEHPyvIrsIhJJjEwfuCmKsot2k/hyzIyyzdeKx98WUfZ18O7BiiMAlM91bODPAFzxkvxgvDkoeYnYhRTdH+FWtVfKIfoWrK50FkA5fpLAvshjNp8qGqRH9fzWtFbfpVa9y7p2xndXWShXcsoE1QLvUHIhUXmXllAnd+XZLd/X4POkaAiBVsbAiUTD2GcPvYk6ba4FpiuHriUnCfgELh/ZfCiPruj9AzXdsjBDS4xhMBUHbpR2vDV8T5UA5t19ypq014iiqKnXqyls59/2hCgZxQEQkOUJg56i32Zr4mqwFb2iZjvQBvTYI7CTuWHagV7dwrhWnqd6N8uLY1/4v9BedMjfPGbFeZg7krL0lTXDOquNhvvZbEfMQZp5jiYZ/k6QfTrq3nQA/7j5Q/SnbC2hzl46Q0QQkEi0c84C3kiTeqiEg8zM40U5wb2Z34pZJp+uWPWNmIroFjICP56P3sP2zPKCKamex1gCfhvW2iehj5k3Oiyv3G8bJQDz381BxH/XADedyTDtafcwMcfIbd5oR2PBqW0EV81yVm+FE7k/Ca+z0S8bkhoTgy1ZnhPymT6ikjJV+hVUBmAlQ2H6sWPiH2t8fymBFlKo3KiazMRa2KeVskIFaWV20eSBg0o4Qqv9Y0+e6VziwdPzwrPRVpWlSQGEuzGOk4QlYWbG/Sgg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lQiKtl0EqkfWVzT2fIIwLmYY9wvumvs7uDVx8iOC44dcwEkqJwGcmjFEs4r4Cz0bqO4TOKj3EYVygQ0hs3DV1k8ky6nXviHazG3xbSlOhtSG28QH/0L4QGzZzFzbvNeWmguhEcGj8PJ4cjhDiBvfWR+wrrTSEl8tdEUgxpx5aHdPYWvuHx8kTe6YVua0UfmK4vGc5mVRy9x24JSeF0Nk+yJGo2+XBoqwK/pJM5GMkhudCdUCpBEaqrbfbGb17Ihovg0EGwf2cl/18vcNDAwsAy5J4m3N1R4M3lX1FwBsev4wd3GEt5v3e10P4OjUwd/0RbcrUF3YxhV+ofA2kSl6qDwRbHD6v5qQk++LP/ng93xLVemak2QGLwJHll8dIBrbjMyHm3u5vx8f4GOEoA3P1W3L38dxWRi1DXrcbe5PDh2RQheQGBc/eDnNjvcdHMui
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:48.8450 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bed9686-a512-49bc-1206-08df591a81a5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D49.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8576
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

Mappings removed with AMDGPU_VM_DELAY_UPDATE stay on vm->freed with
valid PTEs until amdgpu_vm_clear_freed() runs. Command submission does
that before every job, but KFD user queues don't go through CS and
neither KFD restore path flushes vm->freed, so after an eviction the
queues can come back with PTEs for ranges that are no longer mapped.

Clear freed mappings in validate_invalid_user_pages() and
amdgpu_amdkfd_gpuvm_restore_process_bos() after the VMs are validated
and before PTEs are updated, and in amdgpu_amdkfd_gpuvm_map_memory_to_gpu()
before a new mapping is written, so a later clear can't wipe it.

Also keep a mapping on vm->freed when amdgpu_vm_clear_freed() fails to
update its PTEs instead of freeing it, so a retry still clears them.

Fixes: a46a2cd103a8 ("drm/amdgpu: Add GPUVM memory management functions for KFD")
Fixes: 5ae0283e831a ("drm/amdgpu: Add userptr support for KFD")
Signed-off-by: Amir Shetaia <amir.shetaia@amd.com>

---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 34 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c        |  4 ++-
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index a5d1d83ee5d3..6519251cbcd1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1364,6 +1364,25 @@ static int process_validate_vms(struct amdkfd_process_info *process_info,
 	return 0;
 }
 
+/* Mappings removed with AMDGPU_VM_DELAY_UPDATE keep valid PTEs until cleared.
+ * CS clears them, KFD queues have no CS, so do it before they restart.
+ */
+static int process_clear_freed(struct amdkfd_process_info *process_info)
+{
+	struct amdgpu_vm *peer_vm;
+	int ret;
+
+	list_for_each_entry(peer_vm, &process_info->vm_list_head,
+			    vm_list_node) {
+		ret = amdgpu_vm_clear_freed(amdgpu_ttm_adev(peer_vm->root.bo->tbo.bdev),
+					    peer_vm, &peer_vm->last_update);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int process_sync_pds_resv(struct amdkfd_process_info *process_info,
 				 struct amdgpu_sync *sync)
 {
@@ -2090,6 +2109,11 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
 	if (unlikely(ret))
 		goto out_unreserve;
 
+	/* Clear freed mappings first, or a later clear wipes new PTEs at the same VA */
+	ret = amdgpu_vm_clear_freed(adev, avm, &avm->last_update);
+	if (unlikely(ret))
+		goto out_unreserve;
+
 	list_for_each_entry(entry, &mem->attachments, list) {
 		if (entry->bo_va->base.vm != avm || entry->is_mapped)
 			continue;
@@ -2718,6 +2742,10 @@ static int validate_invalid_user_pages(struct amdkfd_process_info *process_info)
 	if (ret)
 		goto unreserve_out;
 
+	ret = process_clear_freed(process_info);
+	if (ret)
+		goto unreserve_out;
+
 	/* Validate BOs and update GPUVM page tables */
 	list_for_each_entry_safe(mem, tmp_mem,
 				 &process_info->userptr_inval_list,
@@ -3022,6 +3050,12 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 		goto validate_map_fail;
 	}
 
+	ret = process_clear_freed(process_info);
+	if (ret) {
+		pr_debug("Memory eviction: clear freed failed. Try again\n");
+		goto validate_map_fail;
+	}
+
 	/* Update mappings managed by KFD. */
 	list_for_each_entry(mem, &process_info->kfd_bo_list,
 			    validate_list) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 47cde5459469..dc8476408e9a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1606,11 +1606,13 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
 		r = amdgpu_vm_update_range(adev, vm, false, false, true, false,
 					   &sync, mapping->start, mapping->last,
 					   0, 0, 0, NULL, NULL, &f);
-		amdgpu_vm_free_mapping(adev, vm, mapping, f);
 		if (r) {
+			/* PTEs may still be valid, keep the mapping for a retry */
+			list_add(&mapping->list, &vm->freed);
 			dma_fence_put(f);
 			goto error_free;
 		}
+		amdgpu_vm_free_mapping(adev, vm, mapping, f);
 	}
 
 	if (fence && f) {
-- 
2.43.0

