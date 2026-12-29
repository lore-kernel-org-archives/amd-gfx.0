Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E515606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 20:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QpzLiEQ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99E9E10E4B1;
	Tue, 29 Dec 2026 20:23:12 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013070.outbound.protection.outlook.com
 [40.93.196.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1070510F8A7
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 20:23:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KaZ1kLkoDK4nVLKzYPKgQmmXAY0IIZlbFPau7oH1+s9UmWWHZgN/9FPp/7RCLxHKEqgKSIPsoKrI0kTuBz1ymN/z8jNbEbn4Rl/CVQJpYL0QctQ2yZmqhV5JTvmzO5zP886t3lKTjdYoTHfhZp0GKqaSYQEBaBEtEqrLCRkSogpMWIl4VA8LIOQCJKBjTJMvXCwHYD01cmRyHtz1elzTnEQn6c/aycqGZIeeT1rwew47HPQpfyHVKKJ/yBHUAR2ds1DOtQ5bz1T9trVdJXxMk1bvXJwVzc5z4JIeqeJ+cAR8s2JlGWCyhvN3ku3kBFRuU4oBj/FE9YGPwf3wYF1Mhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e2UajVetKwenJGIlpMWBfP0HrjubvjgSV7GU2I8tB5o=;
 b=Xy3fsE58xNhUAMP8cgIC4+1z1m2sexD9jN0HMXEq/bTIMk8H7IgbzyBiDdOrP/j6+DKCN02P+lJets89KjxESxEf3gkXUNqBjDYYAYUHW3+sOZ+Cerv4RGU1fHQQTnR92pJJdcR0wvw7uW49IIPi0hF648sOMIVsiG31xK0gIeIN1vKa89GgyAA/EVlKVZZlw6/cPKIN1ccwPtNaRQNJdOniLlDsUO6L01IRcQs+apJZ4Mofci7D4dZekI/uo8UpluXXHAU64xZHTvoJnIYxm9YcvJ94nMJLGtqLPAWkFUng7pTZZSbizzYR2VPohxBHh75NyHj5Ur88BB2U+C0GUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e2UajVetKwenJGIlpMWBfP0HrjubvjgSV7GU2I8tB5o=;
 b=QpzLiEQ9lXAgSB5AuBqxoiyHLJkhRftvHgBfdn7gTHDGAO2WZ5+FcjtgWJhsSfKqHRO371bQaeGzAlqqx66HbjMaIRyOKKInkVAvQCd+e6KiCAfHyR8BKJJz50xWFoURGCIPPkK8CRSBCSDVS+BCkgu884DHdvl9yraemgzN0yE=
Received: from DSSP222CA0005.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:3d4::15) by
 DS2PR12MB101350.namprd12.prod.outlook.com (2603:10b6:8:70c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 20:23:00 +0000
Received: from CY4PEPF000392D6.namprd03.prod.outlook.com
 (2603:10b6:8:3d4:cafe::9f) by DSSP222CA0005.outlook.office365.com
 (2603:10b6:8:3d4::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 20:23:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY4PEPF000392D6.mail.protection.outlook.com (10.167.247.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 20:23:00 +0000
Received: from devkfd.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 14:22:59 -0600
From: Gang Ba <gang.ba@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Kent.Russell@amd.com>
Subject: [PATCH] drm/amdgpu: clear freed PTEs before updating mappings in
 restore paths
Date: Tue, 29 Dec 2026 15:22:53 -0500
Message-ID: <20261229202253.79181-1-gang.ba@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D6:EE_|DS2PR12MB101350:EE_
X-MS-Office365-Filtering-Correlation-Id: df25957e-2bca-441a-0e9c-08df65e9889a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|18002099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Hli8nEfXWU0CvADalHke8L0+0nNkkXYCGK1fuXGbp0BcC2oElt3Lc+NGQtfaXX9RbFABw6x/FX7GYGdTPHlaGrpApi+j0ysUBLf3xAWGqFWnWeJnJHD67b8vNlqe/Mmr+xrmt5HwdIUDV5Odm4goe863OUv+iego2+POXtlFpgago0cBkVeEVerjF+oRpHwCrpatw2RdN3B7IduMguwyHv45JiFLYfr3g2QlcJc+Z6026ilB5b1AI7rMBtxnQe6sO6D7rP+foijZeL5SE9FO7rSsJEawcRMnGGP1tYfzb9PrZEimzoqVkBkBwH5YA+prTQ2OJ1py+XS3b1LJS0qEIb/sJRPQAfsQtq5q1yxv3oLanKqiKBkE7JJ6wq/Lq7JVKMrEYZplgSw0peG1Hqu+DhHqcjf3fZcb1YlMhCAHb9soPo4klejjoFQApMcbPF4vjcnXqspzCKEbiHssKswtSIoOAovk/JnPhj+/r4UPT0APy3R36PW5g9qVyZxml9BH9XJtqPQDHWvl6bjhgaPtEnqpBKYgUAxBRCUe2kFs/7Sb76pGVGohGPWxblox9shicASGZIUuAGLlJjKOR/5hdBZS+n4CkwE6azLwLlopmd9ZUewfRtCzLr2gJ8NeLs+J7ZAgJwOvMx4G3AigMvEnMCA2du2KKgI8GkPx4fWtNSj14hcuocuJGwOSldihvpXlR5YLIBKNn3/UZIr45XqPlA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GbPMQ9Ea2PAj6i4rkuHITG7LIYSB04xfj7hRQtr4Gz13cmSbIl8XXj+MDwjOnSThMIw42LJ6ZD8BEl1Z43MDy4XZY4g8eo/PbVOlnbbcUHb5F8afAhs51O3W1dh7k7R9kfWEa9wR8jtJFQNI5lnxteqEQkyrMsE4rkwEmbJ5DLG6DJTcjFaxZpeF7WHabkmJbAHgKipkbHZeTFPhKyVfvgJc+ZhTGfKXKlPacFxyd8kuqc4097EpdbwyhsljX9MY3H6YLndy6GQLYchS/kScCo7gOsAEzYNZMcyR7Ehjw5cp0M3gKgom0RUDvbTe+u0WwjXsfYK66B+SOpMqzEbu1JUSenjrnhc6CFg9U08Fjz33NIikfbVh7x8R6EEUF+kA0kB56+BLkOboDaahIYbbZYFKfc9w5y2asi3Y40tUpQrVZ3xDyZA3/y2eT/JNvC0b
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:23:00.2592 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: df25957e-2bca-441a-0e9c-08df65e9889a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392D6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB101350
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When amdgpu_vm_ready() returns false, unmap operations skip clearing
page-table entries, adding mappings to vm->freed instead. Without
clearing these before writing new PTEs, a VA reuse could leave the
new mapping clobbered when clear_freed eventually runs.

Add amdgpu_vm_clear_freed() call BEFORE PTE updates to ensure stale
entries are cleared before new mappings are written:

- In amdgpu_amdkfd_gpuvm_restore_process_bos(): clear before
  update_gpuvm_pte()

- In amdgpu_userq_vm_validate_and_restore_queue(): clear before
  amdgpu_vm_handle_moved()

This addresses the race where:
1. BO1 is unmapped while !amdgpu_vm_ready(), mapping goes to vm->freed
2. BO2 is mapped at same VA, PTEs written
3. Without this fix, later clear_freed could zero BO2's valid PTEs

Signed-off-by: Gang Ba <gang.ba@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 19 +++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     |  8 ++++++++
 2 files changed, 27 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 1f39942ec5b7..a1ccd93b1ce2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -3090,6 +3090,25 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 		goto validate_map_fail;
 	}
 
+	/*
+	 * Clear any pending freed mappings BEFORE updating PTEs.
+	 * This prevents clobbering newly written PTEs if a VA is reused,
+	 * and ensures stale entries are cleared before queues resume.
+	 */
+	list_for_each_entry(peer_vm, &process_info->vm_list_head,
+			vm_list_node) {
+		struct amdgpu_device *adev = amdgpu_ttm_adev(
+			peer_vm->root.bo->tbo.bdev);
+
+		ret = amdgpu_vm_clear_freed(adev, peer_vm, NULL);
+		if (ret) {
+			dev_dbg(adev->dev,
+				"Memory eviction: clear freed failed, pid %8d. Try again.\n",
+				pid_nr(process_info->pid));
+			goto validate_map_fail;
+		}
+	}
+
 	/* Update mappings managed by KFD. */
 	list_for_each_entry(mem, &process_info->kfd_bo_list,
 			    validate_list) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 783459f1c841..42c93681d681 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1193,6 +1193,14 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 		invalidated = false;
 	}
 
+	/*
+	 * Clear any pending freed mappings BEFORE updating PTEs.
+	 * This prevents clobbering newly written PTEs if a VA is reused.
+	 */
+	ret = amdgpu_vm_clear_freed(adev, vm, NULL);
+	if (ret)
+		goto unlock_all;
+
 	ret = amdgpu_vm_handle_moved(adev, vm, NULL);
 	if (ret)
 		goto unlock_all;
-- 
2.56.1

