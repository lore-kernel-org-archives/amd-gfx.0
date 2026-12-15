Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3261606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O4567aNm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4511710ED35;
	Tue, 15 Dec 2026 15:49:11 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012019.outbound.protection.outlook.com [52.101.53.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBE3410ED2A
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:48:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JdfwLxqlxCTFVmrisLrZHHDBQ4SBPDKbdN1Glo4Drv9JrMOTAK1rYOkR+vHa4Q9XeKaR7S1NP2F93z9h40FqytAEYrOytS1YKre9wy9mOT1qrfxfWC5pffFq6GUl5F7JnzkxWE+FbTWeh4GCAKs2lCUapr74FDn0vSV91ONsn6o6R6wuOroqe7ZJhJ1yA32y1renjI/ed7sePtajD5SHLisg/KczP6kNFrlClTLEtxpWfxo4I9hmDTGGYIGfuI3W/PiyNXZZdTTlaEZdy96taA0UtCwba8WOaTvK9UNATK/XjBfWxJvMoe/bGaWOLezSoNoB76yhZbwIn209PZq9AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zBQrlDoC+Y2+IbqqbsOii75JpefReDrUKpLJ6yv6oL8=;
 b=hA7tDFXa/JUTO1UsBhgZn1yI+ot37hkfzKBpcc/PsxxYgNTvVFyPaXLa7OLS1JOGM00vKetXf+gheYNvyaL4jnibeMOXvR47T/98pROlGKJKzqciuepUqMmYb6XFAln+Lq90I5Dh2OLQnxd7AR7i4kV95wNy8XUWOoYk/oMRuE+5YyArYICyzK0sNMKS87ude3Tq+cqvRfHzFQo5v8RU5SLJURcT1QsldjekKiFZ8pIHUCBVx7t8ge1CrmgQMP94wE3dpeuMazzcyYLBre/0yN9OK/aDggL+UrwxIgxIhk5MpwiI5hTKxmHCzBUSm2SnJzDQ8foK57cZUGH6iM4/1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zBQrlDoC+Y2+IbqqbsOii75JpefReDrUKpLJ6yv6oL8=;
 b=O4567aNmJrUVJ6wzwldLoAlSiR2qTXDpkonbhkYZ1S+ej4oleaeDVKumtj2anEPWqEHCvR6449wfzLpWT5AcMhBNd96cjvED6o38lBM2V5vlXTryWjSVKPHEBb/ttN/0sRM5MB10LMkGaRehg6g73lhEI3GrtmdVyRySHUAfQNM=
Received: from PH7P221CA0048.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:33c::8)
 by CHAPR12MB999250.namprd12.prod.outlook.com (2603:10b6:610:300::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 15:48:19 +0000
Received: from PH7PEPF00000009.namprd04.prod.outlook.com
 (2603:10b6:510:33c:cafe::a0) by PH7P221CA0048.outlook.office365.com
 (2603:10b6:510:33c::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:48:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF00000009.mail.protection.outlook.com (10.167.243.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:48:18 +0000
Received: from amir-devpc.tail3064dc.ts.net (10.180.168.240) by
 satlexmb10.amd.com (10.181.42.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 15 Dec 2026 09:48:17 -0600
From: Amir Shetaia <amir.shetaia@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Felix Kuehling <felix.kuehling@amd.com>, Harish Kasiviswanathan
 <harish.kasiviswanathan@amd.com>, =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH v3] drm/amdkfd: clear freed mappings before restarting KFD
 queues
Date: Tue, 15 Dec 2026 10:47:41 -0500
Message-ID: <20261215154741.1597626-1-amir.shetaia@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213223446.684391-1-amir.shetaia@amd.com>
References: <20261213223446.684391-1-amir.shetaia@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000009:EE_|CHAPR12MB999250:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fe839e8-f485-4a8c-4456-08df5ac2d728
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|261009223027099003|6133799003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: a3VmRQiJuFvYe0m+hBq9TPBwsZnYGf/fb36CGkZz1TT6Rus4IXaZg3pyH8IIDKiXnjSTT8k0PayllWfb9L8zyjb5wzjjx0/8/7FirMsAfJkEltjBoRDUVz8v40xL9jh+isLe1d19TZVeA0JRv4Y+gTSB67REPaJExgk/gZC3CdIK4AR/MDTHNo6hwfZy9/TdrRW8KkfLdihENnirlKnqGz7Jhwxh0zrrQqWo5GQ/nJ0rAZ+rr/E8H+338sWvBZ/Ohw/WLksZ6AHx13WEGycW0bVZ7xp5yTCqQQQ6IR+GWlOhDUCECpcKLmFzj+sXJ/lBs4n9qA53J/bo3237jDDJ9m0eULL9z6H3NHrWZLIQj9WRyq+SzK7h3JIk3iB3IBUJNEv0UhtdZxUuNfEkqrZH/IjiWcEMw37SFqhVmLzW8srMhr5QrFxM8A7IqpC6SvU5vsUZ5+f5c2UmsA/rtYYLAEj8uY6VBha+TNO144Wq7A5a9RBnU/0JsPOgGjKxIzVct0EaWHiSrHaM5JNMjOpXILGpx6/GrLRd+53SMhDYtFA71W0zKoYMvpA5sC61AA/JfUGrXyn8ayuaYRVF9GOZ9QlJayy/rumrMLn88uoeIRLG0WZtEKTTMEujDL3fSke3ItcIdEbXhDCOCwWvGcPZ0WhGq7wSvKOTqyz0ZrLilgV7W6OWUC2SyO6VuKJCLnBmZ/DFez7/KqA0tiKxAqLgSg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: A2iVZ7GIRej3sh3dUvQfj3gIx/YaOXHaz7Gbk4Sa9ANHFPPHyfzTfBwttL4G27VWqXmEHSv1C2sTsipEgeyF8MgEqiaCpzIiFCdvIkMORoECMSuvWqSpbl3U9PeQIcE/Sx57fP6d2qqXDAx74hMoTCDzBJKfGhFjUov1ExwD0wPNnviS9+0K5BwfELk/nY0wUmA6cyZj9KzFYOYHWqfxmR2ppq6OSEVjJiZampgmhptRO58HIztRBlMMxSxjZfDZfvhQdNDvb9eXIz6/12SRu5k/OP+PW+mEjK3dSH8GUa/mwX3lD/yoizkpJOkjxJnupXsSEd+lLh/CudKGtzYOupQ9Cs3Nv8PGj8xhF91BvANRHIGMRH08PshyoM6ChL7CO/elEddNqsUwG4Jex7/8naH4khHdC4+SCNG41+5ycU5UOF3X3aIt/pCCTE3dmg/C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:48:18.8715 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fe839e8-f485-4a8c-4456-08df5ac2d728
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000009.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999250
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Clear freed mappings in process_validate_vms(), right after each VM is
validated and before any PTE is updated, and wait for the PTE update and
TLB invalidation before the queues restart. If the VM can't be updated,
fail the restore so the queues stay stopped. The userptr worker now
validates even when every evicted userptr BO was freed, so the clear
still runs. amdgpu_amdkfd_gpuvm_map_memory_to_gpu() clears them too
before writing a new mapping, so a later clear can't wipe it.

v2: skip VMs that aren't ready, wait for last_tlb_inv before restarting
    queues, and sync the clear in map_memory_to_gpu() even when every
    attachment is already mapped (Sashiko review)
v3: fold the clear into process_validate_vms() and drop the
    amdgpu_vm_clear_freed() change (Christian); fail instead of skipping
    when the VM isn't ready, only wait for last_tlb_inv when something
    was cleared, and clear even when the userptr invalid list is empty
    (Sashiko review)

Fixes: a46a2cd103a8 ("drm/amdgpu: Add GPUVM memory management functions for KFD")
Fixes: 5ae0283e831a ("drm/amdgpu: Add userptr support for KFD")
Signed-off-by: Amir Shetaia <amir.shetaia@amd.com>

---
Not changed from the review:
- unmap_bo_from_gpuvm() also skips the clear when the VM isn't ready.
  Felix, should that fail the unmap instead? It also runs during teardown,
  so I left it alone here.
- amdgpu_tlb_fence_work() only flushes XCC 0. That affects every compute
  VM PTE update, so it needs its own fix.

 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 52 ++++++++++++++-----
 1 file changed, 40 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index a6616447abc8..30281a57d158 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1361,8 +1361,30 @@ static int map_bo_to_gpuvm(struct kgd_mem *mem,
 	return ret;
 }
 
+/* DELAY_UPDATE unmaps leave valid PTEs on vm->freed and KFD has no CS to clear
+ * them. If the VM can't be updated, fail so the queues stay stopped.
+ */
+static int vm_clear_freed(struct amdgpu_vm *vm, struct amdgpu_sync *sync)
+{
+	int ret;
+
+	if (list_empty(&vm->freed))
+		return 0;
+	if (!amdgpu_vm_ready(vm))
+		return -EBUSY;
+
+	ret = amdgpu_vm_clear_freed(amdgpu_ttm_adev(vm->root.bo->tbo.bdev),
+				    vm, &vm->last_update);
+	if (ret)
+		return ret;
+
+	/* Compute VMs invalidate the TLB asynchronously, wait for that too */
+	return amdgpu_sync_fence(sync, vm->last_tlb_inv, GFP_KERNEL);
+}
+
 static int process_validate_vms(struct amdkfd_process_info *process_info,
-				struct ww_acquire_ctx *ticket)
+				struct ww_acquire_ctx *ticket,
+				struct amdgpu_sync *sync)
 {
 	struct amdgpu_vm *peer_vm;
 	int ret;
@@ -1372,6 +1394,10 @@ static int process_validate_vms(struct amdkfd_process_info *process_info,
 		ret = vm_validate_pt_pd_bos(peer_vm, ticket);
 		if (ret)
 			return ret;
+
+		ret = vm_clear_freed(peer_vm, sync);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -2119,6 +2145,13 @@ int amdgpu_amdkfd_gpuvm_map_memory_to_gpu(
 	if (unlikely(ret))
 		goto out_unreserve;
 
+	/* Clear first so a later clear can't wipe new PTEs, and always sync it */
+	ret = vm_clear_freed(avm, ctx.sync);
+	if (!ret)
+		ret = vm_update_pds(avm, ctx.sync);
+	if (unlikely(ret))
+		goto out_unreserve;
+
 	list_for_each_entry(entry, &mem->attachments, list) {
 		if (entry->bo_va->base.vm != avm || entry->is_mapped)
 			continue;
@@ -2748,7 +2781,7 @@ static int validate_invalid_user_pages(struct amdkfd_process_info *process_info)
 		}
 	}
 
-	ret = process_validate_vms(process_info, NULL);
+	ret = process_validate_vms(process_info, NULL, &sync);
 	if (ret)
 		goto unreserve_out;
 
@@ -2884,15 +2917,10 @@ static void amdgpu_amdkfd_restore_userptr_worker(struct work_struct *work)
 	ret = update_invalid_user_pages(process_info, mm);
 	if (ret)
 		goto unlock_out;
-	/* userptr_inval_list can be empty if all evicted userptr BOs
-	 * have been freed. In that case there is nothing to validate
-	 * and we can just restart the queues.
-	 */
-	if (!list_empty(&process_info->userptr_inval_list)) {
-		ret = validate_invalid_user_pages(process_info);
-		if (ret)
-			goto unlock_out;
-	}
+	/* Run even if all evicted userptr BOs were freed, to clear vm->freed */
+	ret = validate_invalid_user_pages(process_info);
+	if (ret)
+		goto unlock_out;
 	/* Final check for concurrent evicton and atomic update. If
 	 * another eviction happens after successful update, it will
 	 * be a first eviction that calls quiesce_mm. The eviction
@@ -3059,7 +3087,7 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 	/* Validate PDs, PTs and evicted DMABuf imports last. Otherwise BO
 	 * validations above would invalidate DMABuf imports again.
 	 */
-	ret = process_validate_vms(process_info, drm_exec_ticket(&exec));
+	ret = process_validate_vms(process_info, drm_exec_ticket(&exec), &sync_obj);
 	if (ret) {
 		pr_debug("Validating VMs failed, ret: %d\n", ret);
 		goto validate_map_fail;
-- 
2.43.0

