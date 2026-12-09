Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3F3606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qJ0ntGrp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AAB51125F7;
	Wed,  9 Dec 2026 22:39:06 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010014.outbound.protection.outlook.com [52.101.201.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36B3C11216B
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:38:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AYF1ouT/Mmw0ZiZI1cN+gCbeZmKmubp3nbdvnnDXWZxke1Dvy4O4CRUCwd7CmhcYTG7N7VUL8OZfXww/m5FeCzRy1LBBqoCzMDwGLT1TKoA2icPl9fFURBmeMGk6dIvVzLpGwtUZaEOqwpHDZPG+9stddqSfZwu5DErzr9+eOKIbjAQhjMVVp/ZobN037YmpDneN+jOc6dJCTJ2UDlFw5ZBybQRhNHjk54yAGkXYY5r3gcow6ANokqOf3r5helFWhFmpXl0CSgljCEwnQUcJ0FMLuQx6xGhdQbu+ZIXhxOgGjDSV2nismGfiNbAsfM0ZbXJUzMFHejlfYV/Avfj84Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q535J6U9T52G3P6EcCvQseCTF3W6mz2YqRPY8xf4TAA=;
 b=rZWZg4YR8ffHyEW/ojCYElwWhCvyaf03B2bxlNhgrxnC7Esb1dx2/Mu6NNT0c33eSHEgBoPp2Fau/0IQonYYQ/JhPn5G5kmK0y4vruPO01BIXaL6k2qBjZyRPVRBNU9JjJpdwkAgMyxK+U2YX1OtAULabmDOIqKTbOpbcHHPDoN8sJ3B7+lziBCXp/P8L4gN0+2J7zarhCsKdGGxVBzkgTcJDHF9YZoKNyoUmWlLR/b7kxUjExWeM/nrdCFLyT0kbz2pOsnnjoFEIn8BBqcqEGcuP9d2gEDhgytLYGP4CpmhjefShsqi1hc4+98Y3mJold9//0JVAJEEM9e8Bl8X3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q535J6U9T52G3P6EcCvQseCTF3W6mz2YqRPY8xf4TAA=;
 b=qJ0ntGrpTjLBgPqkerZXQ38Nr/zQtJo0M2qhcakNxQQYWKH+cd/Jnkz+jGAYu2SDUHhPVWYbPg6fSzTz+qv7Hwdwbwgu21UWei1JZMOjlruwJs9SI9wp4ymr7h+JVXhLfb5XNjsUPf2OpZLtQ6R9L1PoC+T1WitFid3xRGOTT9k=
Received: from CH8P221CA0016.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::17)
 by DM4PR12MB7767.namprd12.prod.outlook.com (2603:10b6:8:100::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 22:38:49 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:25c:cafe::5b) by CH8P221CA0016.outlook.office365.com
 (2603:10b6:610:25c::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 22:38:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 9 Dec 2026 22:38:49 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 16:38:40 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v5 3/4] drm/amdgpu: defer amdgpu_vm_pt_clear() to validation
Date: Wed, 9 Dec 2026 17:38:25 -0500
Message-ID: <20261209223826.279139-4-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209223826.279139-1-shahyan.soltani@amd.com>
References: <20261209223826.279139-1-shahyan.soltani@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|DM4PR12MB7767:EE_
X-MS-Office365-Filtering-Correlation-Id: c79e8f3f-b19c-4b4e-f948-08df5645318f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|261026121527099003|261022075727099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: cZK/mN1FrCmjWxkcjrXO+4EiTSaFsa0qZ2nB6BhP0CUFDo1xWRoPLDphdz10ZDI4DhqeehEmIlErrL0PfkY++GjioaKzNoye9VymPFlKfZiTEJqmhtYoxOej7TjINy8gtJEzGEhUt7zSZARqfAGYZi9q4sAlaNlJjyd3A0HhKxLf7aSFaakjWovGXQbrQhaztIxWXf9A4xH5EvL6wfL1yyMVhoaDsFw3uXwCn6ykugNxY4LEjZkRF0wLNTYUs4F/vkOfmPerkgh7kIX79Fzk5dQaRiu/TrUyCBnaXweuwo1xUHWEGgt6lCqYv85PWVCEfgEow4BvnzwdUQayEQfJF5O7X9BVz9HEb2GiRxtUfk6EGKdYZiZ8lKWvTpp/tc7kKv9r5BhM+/f9NwK+YcTjdDXX1In8CIL0rcD9lETIuoSRzgBVfV+HY1jTPbTfBKbwN7MzSv4d1L1v6Mf5yNeu3+bMjiS6f0sNhxBb0fe5n/1Ru3tUAWqkh8cl0B1KrKTEPGTXVIIcT/rjbkhNA3o08y0keEnqQlQhjB20oxKix5nPaPWIUw8AyndwrqrHT1F12yrGHy2cIWntYvX+K04+zxB6lC8+WqIjb5pc62zGBwBd2J3RI4yikXVIH3zLHdhSHCIl8bJ21TAMZBV32vjIPlGFACIsKH2o04f40NT+e/YiSX+2wfAB54x0nOhPhKE6lqC1BVEcnkOsw7+6jt2/iw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022075727099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ak/ollOSqJ7sgsk3DzC+zv9IKhhAHJcm2Wu1Kjz0rc34BhMGSSGCp/S1IOpaWQlzQ+Qbp9pfFJov+utPr+U2RSQsqdQd3RqeNvv4ghFPecLHDf7FUX1ZcBhJNC8ngRo9999IzJ9KzEyGFQ2Tpj8APLaxmkXZXmjLOE8Ycwj1SiBT+1z3Bc+/hVmhj2kMxMSHxeHnT6dhXbOA46SNDLFS/1fUFTMfumv4EHEG6XRIEBx2OK44do2t2rQKdwRjmRvRRMM+3XzOHsXjpewULRRman51fbyeRLMC5eoYTbag87niRqiFUF45jajmi6nr8zyDRlrE7srLEPyE/vR5LuUiCtInsMw/fJ5E2lp/xq2CX4fgIQLOr3mOPd9rO7Hr6OaWXNuEoferZxu4FIayjLNxZ5FBl/1DgOrDTc6rIj8nINPh03rZ9EzITsDfSRx2XZvQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:38:49.3588 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c79e8f3f-b19c-4b4e-f948-08df5645318f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7767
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

Currently amdgpu_vm_pt_clear() is called at open time in
amdgpu_vm_init(). It submits an SDMA job, which needs the GPU to be
awake and adds complications when it comes to preventing the GPU from
resuming when direct hardware access isn't required. Instead,
amdgpu_vm_pt_clear() can be moved out of amdgpu_vm_init() to run later
on when it's required, such as when amdgpu_vm_validate() is called.

Introduce delayed virtual memory hardware initialization by changing the
vm->generation assignment on amdgpu_vm_init() to ~0ULL. By setting
vm->generation to this value, it will force a mismatch to occur on init,
processing the amdgpu_vm_validate() logic, and clearing the root PT much
later on in the stack.

Set the initial domain of vm->root.bo to 0, this will allow all contents
of the root PT to exist in system memory without requiring the GPU to be
active. The vm->root.bo is then put on the evicted list, which will then
migrate the PT to its preferred/allowed domain at the best possible
time (usually through amdgpu_vm_validate() on the CS path).

Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c    |  5 +----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c | 18 ++++++++++++++++--
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598ba..6e29ac33220a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2693,6 +2693,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 
 	vm->is_compute_context = false;
 	vm->need_tlb_fence = amdgpu_userq_enabled(&adev->ddev);
+	vm->generation = ~0ULL;
 
 	vm->use_cpu_for_update = !!(adev->vm_manager.vm_update_mode &
 				    AMDGPU_VM_USE_CPU_FOR_GFX);
@@ -2735,10 +2736,6 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	if (r)
 		goto error_free_root;
 
-	r = amdgpu_vm_pt_clear(adev, vm, root, false);
-	if (r)
-		goto error_free_root;
-
 	r = amdgpu_vm_create_task_info(vm);
 	if (r)
 		dev_dbg(adev->dev, "Failed to create task info for VM\n");
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
index 3e6f6d7f6434..7a5e7553fce7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c
@@ -453,6 +453,7 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 {
 	struct amdgpu_bo_param bp;
 	unsigned int num_entries;
+	u32 set_domain;
 	int r;
 
 	memset(&bp, 0, sizeof(bp));
@@ -461,9 +462,14 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	bp.byte_align = AMDGPU_GPU_PAGE_SIZE;
 
 	if (!adev->gmc.is_app_apu)
-		bp.domain = AMDGPU_GEM_DOMAIN_VRAM;
+		set_domain = AMDGPU_GEM_DOMAIN_VRAM;
 	else
-		bp.domain = AMDGPU_GEM_DOMAIN_GTT;
+		set_domain = AMDGPU_GEM_DOMAIN_GTT;
+
+	/* If vm->root.bo is not assigned, set the conditions to initialize the
+	 * root PT within system memory
+	 */
+	bp.domain = (!vm->root.bo) ? 0 : set_domain;
 
 	bp.domain = amdgpu_bo_get_preferred_domain(adev, bp.domain);
 	bp.flags = AMDGPU_GEM_CREATE_VRAM_CONTIGUOUS |
@@ -490,6 +496,14 @@ int amdgpu_vm_pt_create(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	if (r)
 		return r;
 
+	/* Set the root PTs preferred/allowed domains to its intended type,
+	 * preparing it for eviction and validation
+	 */
+	if (!vm->root.bo) {
+		(*vmbo)->bo.preferred_domains = set_domain;
+		(*vmbo)->bo.allowed_domains = set_domain;
+	}
+
 	/* Assumes that reservation is shared with the VM root and that the
 	 * reservation is locked
 	 */
-- 
2.56.0

