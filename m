Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02E1606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 06:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zqptxpkN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A35E10FBD7;
	Wed,  2 Dec 2026 06:44:39 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012010.outbound.protection.outlook.com [40.107.209.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0622E10FBD7
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 06:44:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RO5IRDNnNKQizZB4o5OcKsnrsNBcMvyUgZWX9hgE4AUbDmmkBWCWYR9ZEza0QtlolIRP3Ie4R5l0qLMJAGQMFHh0skRLAJyL8qUAeIpGFSULVMugMYXEnPXa4l/1ueutAdhrEAIFJlu1n9e7apJc5Iq64USUsO/O5CVW4EcqZcBUaV4kU4nMcIBYXD8aNBpk5zWgpOh/a2KqHbExe4P23d+/xO7HrP09rxOvawiMO+LkiPs9EHY60wFzjodjUo/08MFckDyXkkjGSq2uWAPkmCXJhiuBbfRTf0C5IaQGlwb1rLVEcIJEGfV6ZMa7ujaizQOA/toh8y2Zos1jkpWtjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nts4JCyhr82MYvXfOFxy2b68pX0lUcZerB/cV5fCiQk=;
 b=QrA8Ed5sTjfz2PhAmqtnEJjKSCEmih6w7Na3FchuAGVExjkNhjMoSqG80FAW/Y5QCtUh7IZBcLf4jFm6eksxeYuIv100GHj/U6iLYSzpZnvynDi5cek/x7SrOVZwZRsXqOrjtrHhjPCjPlEDiSvpBRQBhtehzJDV5oVf5Nk+DdBUM3RDPhtjRy1G/NFsZcQq61qhm2XlmGTakCALy7sUavMjYQIfuvtFeW5cOXwPXsK/4WycHbAaHgMD/TEe6WzZTgYuWq21jW+ugWtvo6vLAxPN3RgjYVuv5acNm57EY6/MM8xVgqgoy/jSwmjPkuuP/Xe+tIvSPCnoQUiHYaWjgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nts4JCyhr82MYvXfOFxy2b68pX0lUcZerB/cV5fCiQk=;
 b=zqptxpkNedMSokXgfvtKh+1B/dbgO4UGQ+vLDNlyOt7Vrsh1OldFNf7UT18zdNRK48qDOPaSx6zCaMf8QldNZ7DrgT+eQY2sWn9mtKVCIABhR+/+lUhjTHO34yIpZ/9Ni0lRwEoUw6jLt0rhd34lE1fJXUGV3CKsSDRHKbjE+Z4=
Received: from MW4P221CA0006.NAMP221.PROD.OUTLOOK.COM (2603:10b6:303:8b::11)
 by BL3PR12MB6449.namprd12.prod.outlook.com (2603:10b6:208:3b8::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 06:44:28 +0000
Received: from MWH0EPF000C618E.namprd02.prod.outlook.com
 (2603:10b6:303:8b:cafe::6b) by MW4P221CA0006.outlook.office365.com
 (2603:10b6:303:8b::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 06:44:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C618E.mail.protection.outlook.com (10.167.249.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 06:44:27 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:44:24 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>, Sunil Khatri <sunil.khatri@amd.com>
Subject: [PATCH] drm/amdgpu: Unbind SPM VMID before freeing VM page tables
Date: Wed, 2 Dec 2026 12:14:11 +0530
Message-ID: <20261202064411.1777814-1-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618E:EE_|BL3PR12MB6449:EE_
X-MS-Office365-Filtering-Correlation-Id: a8cc3167-2ef0-41f5-5e42-08df503fb5e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: yO4uPJBQ3oGpf/oHooNTCznGElaQTGIZHpBrNC1Vi2aXb/oQ+D0VHEywZXkKrRbT4Q5z1g/6wLSdmq7mR09wHhONRXjGjftvTggQMaJY6nsWYQ4twXJL9dp1lResVAy6Wi/euq6Fg7V2++H+Pr/dFdU3wHnTZ2iyeJZX5IVTweqdDwkU+/JflOzHmpiqvLZhUSZfxJvOwnk9ef3zBA0DrPTQva4yR0SiIPb8hluyjHEtqcqVDZmwtEmBirBrE5OmsMjAommEiLLxTA7yuJiQaWtsQXwxoeXJcaZo1jrbnjrPgt3XmtUwW7jZoE3KWrWq3h/FPgIxnJKucT38K+abtVrYo1BNWblFZYpDfrWSIrPIwYca0sLDt85aVTYJehyvykDUUD3NDny1BqrCY5F8/Do5SBH0jaw/t+OLsy9/h2PSMji2miqOI453tdZ4YEx9BbwdjlH4GJ77OhSpS1ZsrhTK/7DdTi5C4W5DrEmY0nbLKnFuz0AYbj5aV8kRBsBkSVUxoVJOeeqMzFHbUjMGOL9a/D1QJB0h66eD7i2kIysR2FnBILStHAmA7nYHTnGKL6+nDm40/Uk9WMewtxs78XoPYFT4Nd4ryiuquUHVhBlzDu+7DS3uHkpgqU2/7+vznjGevX3g/kk+jhf6fvyUeh2NSGH0Plsebgk1nWGSqiJk06QFapq0uinrPCBdPjUgftGV6DYWcVcl0Hjmtv7A8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QQn8Hmo0Lu1SRSRTgtChGkMw6dLXJPfvZnYlNSFxV1yZ1x65EhFntJxCpAkQ5gD0po6gHTtbeNqnA7bnfb3UPrximRjVum9431cihTXnGGKSit/s8EGS8HXeavkAsRF09v4n9bQY6Id8hUKlVoary2Db1wXviOiD17Of2YFpfdZmvHWwXpbfV3UABmSJnXVMDCvflWeG4jWqP53I8Hu2ywQ0/LT74vZ7MKD6tGFH4NNIezjUiAcXH3qmZnOWf2QjANa1/bAL5KvHYg2Uk+rRKI6ShQKZzl1y6iTmEbpQxi02MF7czQnV9H7myVXoFBeHoIF0t/obgrNayxFE4HwMc6IyE4z+JKXeeflAlmUMQy14//Jltq9c8zNQ3gGMFxNeZc3Pz5eUzpkROhL7zFtr4AUdVYabmLgPFZ64/QpfS7aGZIbLQLx0aspI6XT0hMTj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:44:27.3163 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8cc3167-2ef0-41f5-5e42-08df503fb5e1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000C618E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6449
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

If a VM is closed while its SPM VMID is still reserved, amdgpu_vm_fini()
frees the root page table before releasing that VMID. The SPM VMID can
therefore remain bound to a page table that is being torn down.

Move the fallback VMID release after the existing waits and before
page-table cleanup. Releasing it points the VMID at a faulting address
and flushes its TLB.

Fixes: 7241de50e0cb ("drm/amdgpu: bind the SPM VMID's page table to the reserving VM")
Cc: Sunil Khatri <sunil.khatri@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 2f47a9c29c5f..19177ff37ac8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2913,6 +2913,13 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
 	dma_fence_put(vm->last_seq_flush);
 	dma_fence_put(vm->last_tlb_inv);
 
+	/*
+	 * Unbind the fixed SPM VMID before freeing the root page table.
+	 * This also invalidates translations cached for that VMID.
+	 */
+	for (i = 0; i < AMDGPU_MAX_VMHUBS; i++)
+		amdgpu_vmid_free_spm(adev, vm, i);
+
 	list_for_each_entry_safe(mapping, tmp, &vm->freed, list) {
 		if (mapping->flags & AMDGPU_VM_PAGE_PRT && prt_fini_needed) {
 			amdgpu_vm_prt_fini(adev, vm);
@@ -2944,10 +2951,6 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
 
 	dma_fence_put(vm->last_update);
 
-	for (i = 0; i < AMDGPU_MAX_VMHUBS; i++) {
-		amdgpu_vmid_free_spm(adev, vm, i);
-	}
-
 	ttm_lru_bulk_move_fini(&adev->mman.bdev, &vm->lru_bulk_move);
 
 	if (!amdgpu_vm_stats_is_zero(vm)) {
-- 
2.34.1

