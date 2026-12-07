Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B083606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DtEeoMu8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A010510EA74;
	Mon,  7 Dec 2026 16:08:43 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010011.outbound.protection.outlook.com [52.101.56.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 966B810EA74
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:08:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w7+eg1FwezNMxnrew2d0FLzhy+CqXFC16Yy6A3ZQ2KAjHALqrIHmehrNoiVoXO+9vgZgAEBLIEMUz5ZC4y4e9gFv4TlPvvHzLI5uO1nKrjKZxaZjYAQoL/fwiCs/p5S3POE1z7WeFgfdTXX6WziKXr0styo9zpxQHTlpErqZNWdXxwOT4uxvlyL9K9diI+h4STAeFLUVVnmW8Aoxu5n3GNdEE9UJEe5YO3VVja29EkT2Fk1QvP0H0SsSqEppI69Y9fkkwwM4Flgv6QjF0sDN+WmcDOj9V5X9+I6W2Q/6nJVEFZ5VJGVNlgM5xg6J8wP78WgJgparNCsQ12wR/PloDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4rryljl2hExwMC/7sBCPpYQXpa3mzyX0zNKTA99gwKY=;
 b=EQHXWK1KKVpWygAksIOvzxgV9CjHnV7MJ6ax/VQqhJKgrtIADe0P5djXMcq3v8Lln0lHy3TI8hKLLe4l7TcGSM2KxWWurgH1kCOcU1cnCWDBgYnmc+Gv3yg1YGXhmZqQdzV1eHuudENAD/sG5VMubQ7Wlg3Y+fnWQrchLy2VwX0HZBD/cJfjk9JCNpqiPAdGp9ZcNswgvCm5MNj0pisuus4aQ5aldEloJ+xzSok9if2YZeIfImihNnx3TvOMCnVHAHf3v3mHBLE6Asbo7Pd2QsagvURTqDFMgx0HK6AQFRP22ziQkPnDy8cvrcMaik5jPqkvpVeaEpL5JZgypnkoGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4rryljl2hExwMC/7sBCPpYQXpa3mzyX0zNKTA99gwKY=;
 b=DtEeoMu8zaBWkTGdSOxZRzU1Jbpxr1Q2FStTvPwbCgRFichZlFnbfcz+DaunpjfYTaKrMHHVsSWONKbu5rNOylk7dTbF9FK8IwGNcdIhJEQgFIY/44nWak12/EyHYsRogCCBjh8KRLRPIK3EwJ9m3XaCHJeH8zYnI9hrY8xtgyE=
Received: from DM2PR04CA0022.namprd04.prod.outlook.com (2603:10b6:5:387::15)
 by SN7PR12MB7024.namprd12.prod.outlook.com (2603:10b6:806:26e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 16:08:29 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:5:387:cafe::39) by DM2PR04CA0022.outlook.office365.com
 (2603:10b6:5:387::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 16:08:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Mon, 7 Dec 2026 16:08:29 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:28 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>
Subject: [PATCH] drm/amdgpu: Fix stale page-table entries when VM is not ready
Date: Mon, 7 Dec 2026 11:08:13 -0500
Message-ID: <20261207160813.26170-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|SN7PR12MB7024:EE_
X-MS-Office365-Filtering-Correlation-Id: 34049df0-e56a-421b-46a4-08df547c552c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|261009223027099003|18002099003|10067099003|56012099006|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: RlpTrARsJ3oMyvE49fBZaBB5pSCEssFw7hsqUFMlgZaRFlrXowLLKBwS+rhRZxjxjOAwH3O0KeRKdC83KH5yy9f/QDvnCBTpve91Q46QCnYu/pW//RY4dFme6OD7PI6o9Lr2Fq8y5LjjafirN8g7vUFkF1R0LDd/iV4ooXy49F1slrvb2sBq7uVtbkSmqg7511zceLWYEAlGfLUotWEX8SuTz93ZO8ooTAsXbvE2XC467ZkmgJLg/iF0fRJwEvvnlbFGwCPn4pF1uIbuD1sSPVyM8W/dVFyES8QvyrkGypUoyjdKgaG4hWsKSNkO4i/k9obBuEQJoWuD5so1J6ZWrchASX7jDW2eAbLPNQuHGAhvc66gRVRtFcWLR7w7h2SLOBozyFqpzWosrdvaZ36aUqlKvW32BBH185hHb1pCOsFpfa/bAW6GFqFR7ar4etUe3RKU5WsEriGt/VU2g4pEuK3EDUOFfs7SGJtCxtB3lnx7Vv9k1AwqV5TZTQwIUrizmlyfcafGwYLgUnuRXW67VHIQkcsaQCZyjfUfcqc6sDS+zBmJmQkq5PlKd3AROUGdF1VFrjmlxDPR2RY7NhxoJx/2RPWlExEwgkqR1QhKJXQBV94HHzt+7culuprp60if4gYvgLH+0kwyF8VICrbh9RJXV1HvG5c5vHo6Wi2oOt01Zv69+UZIq53XlYWFQuS5RI05p8aCJwuyyC+y5OPRgA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ai0NSLT5hzwMgXqZcBZxwUnJ3M1c1kYlfjRIJcD/nzyTbem/hQTUc4Pl7eA+lrLcHYChdqWqtp/eQ9Gu8YGrKb8rfPYwMoEVQlN1BS7tLRojkmQD5RIme38jeKsAus8iymi0BE1yGqDyb1d1EO1eJinPItEC82QQcpjV4WrZRcOk5Yv+UxKOq1dHCTqkX8ocp12juzptg6ckO7ejtwicynm1AfmZ7Rn2MyWuuraPDOOhqyHUWwm1TJrKQEnm+bLUc0udK8D5oNqKmzYwv4GZ6RL7tU22IMx8ZpYqmTlJEhY3JgaB0Nt7rwGgdZ+nCx93yV8EkAdpaHOln+j3HTFY9CYRgODsqQDOaEJBKR23tjis+4C7P6+ZR4Hi3dwM3TQyA8bMNHkXsk7PeoyxWOAM25nQZ9RTQhBW8iJ91SWlMYpzfFA4QsoFc+PfTVswKFhz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:08:29.0973 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34049df0-e56a-421b-46a4-08df547c552c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7024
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

When amdgpu_vm_ready() returns false, unmap and free operations skip
clearing page-table entries. This allows queues to access freed memory
through stale PTEs if a process is killed while another process shares
the VM and keeps compute queues running.

Fix by:
- Returning -EBUSY in unmap_bo_from_gpuvm() when VM not ready instead
  of silently succeeding without clearing PTEs
- Adding amdgpu_vm_clear_freed() before amdgpu_vm_handle_moved() in
  restore paths to clear stale mappings before queues resume
- Moving eviction fence detach after amdgpu_vm_ready() check to keep
  queues stopped until PTEs are cleared

Assisted-by: Claude:Sonnet-4-5
Signed-off-by: Gang Ba <gang.ba@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 16 ++++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c          | 10 ++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c        |  5 +++++
 3 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index a6616447abc8..b39e7fd7bc32 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1294,9 +1294,12 @@ static int unmap_bo_from_gpuvm(struct kgd_mem *mem,
 
 	(void)amdgpu_vm_bo_unmap(adev, bo_va, entry->va);
 
-	/* VM entity stopped if process killed, don't clear freed pt bo */
+	/*
+	 * Fail if VM is not ready - queues may still be running and could
+	 * access the freed memory through stale page-table entries.
+	 */
 	if (!amdgpu_vm_ready(vm))
-		return 0;
+		return -EBUSY;
 
 	(void)amdgpu_vm_clear_freed(adev, vm, &bo_va->last_pt_update);
 
@@ -3100,6 +3103,15 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 			goto validate_map_fail;
 		}
 
+		/* Clear any pending freed mappings before restoring */
+		ret = amdgpu_vm_clear_freed(adev, peer_vm, NULL);
+		if (ret) {
+			dev_dbg(adev->dev,
+				"Memory eviction: clear freed failed, pid %8d. Try again.\n",
+				pid_nr(process_info->pid));
+			goto validate_map_fail;
+		}
+
 		ret = amdgpu_vm_handle_moved(adev, peer_vm, drm_exec_ticket(&exec));
 		if (ret) {
 			dev_dbg(adev->dev,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index 67b2bba3d9e0..f0815ae8c994 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -356,8 +356,6 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 	if (bo_va && --bo_va->ref_count)
 		goto out_unlock;
 
-	if (!amdgpu_vm_is_bo_always_valid(vm, bo))
-		amdgpu_evf_mgr_detach_fence(&fpriv->evf_mgr, bo);
 	if (!bo_va)
 		goto out_unlock;
 
@@ -366,6 +364,14 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 	if (!amdgpu_vm_ready(vm))
 		goto out_unlock;
 
+	/*
+	 * Only detach the eviction fence after we know the VM is ready
+	 * and we can clear the page-table entries. Otherwise queues may
+	 * still access the freed memory through stale entries.
+	 */
+	if (!amdgpu_vm_is_bo_always_valid(vm, bo))
+		amdgpu_evf_mgr_detach_fence(&fpriv->evf_mgr, bo);
+
 	r = amdgpu_vm_clear_freed(adev, vm, &fence);
 	if (unlikely(r < 0) && !drm_dev_is_unplugged(adev_to_drm(adev)))
 		dev_err(adev->dev, "failed to clear page "
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 902be400d2b7..840f3035385f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1154,6 +1154,11 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 		invalidated = false;
 	}
 
+	/* Clear any pending freed mappings before restoring queues */
+	ret = amdgpu_vm_clear_freed(adev, vm, &vm->last_update);
+	if (ret)
+		goto unlock_all;
+
 	ret = amdgpu_vm_handle_moved(adev, vm, NULL);
 	if (ret)
 		goto unlock_all;
-- 
2.43.0

