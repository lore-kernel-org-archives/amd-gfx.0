Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0B5606A333
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 21:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0iaGavqk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EB4710EF06;
	Wed, 16 Dec 2026 21:50:53 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011031.outbound.protection.outlook.com [40.107.208.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6108610E9DE
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:50:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cRmB8K9ZgRko/ZDUKQA/zR9yRmrY6EQe8lyMPm/JLzGsNoPPOyzLZf6NRmQD+YKe5FbnyF0cNdOchxkAXj1jDws5ren2g9COdWeN5TxxRCNuNPJRXXtj5UMqfwPECSYxW2d9VYeAJDR00nH8WT/vLaprM+Yr1/szltdbedpE9cbJuIKVVdmuUpQ5XdTGnF6dSBQTiwBGoFdMMPLvpAmpda3wa1oHRbHNHlK0ABVHKfCNFuMW0LiEefzhPt7/dLcfdfJgUrKEMB7x9ACv2wYz++dEF8qSiYjBgyUWFPhQjUHmoegvWO9j/7om+WDiggfc/rOQAiiV5bYODAtjv1vK6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fC875lk3de/uT1MHqanMl2hginh87X9YbqpGzjPMYGI=;
 b=IoNOGjBHTDnNQ0zr9hQBN8wcWOLBYhtW1crvUkgY8atTHQVUw0nn7vI7kYtxIGr7f85kzV43jdt27ZFhTiN91DawcnasjW7LgYqq4fslSIROOJvwN5qVFlSUgmwhbMuKXf9hr/i3yUAGHnz4pIevCXP14UdhBxnfc22n6PAJZtv7B8614E3FeIlgrM94n8PWqQ4GrKmiGcn+Xu7HsKeUW5Mo9r3wkF0pM2cmBPBGxAk51/w2gGTEHsKSAGz4wBrwhStAHZ8SFyo5PbCtgFEDt1znrKKR9W+7LC8Oqb9afxwcFy2pCcK767uIt4iyEiFnc1y1ebqcrYsyRIeRIL3dMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fC875lk3de/uT1MHqanMl2hginh87X9YbqpGzjPMYGI=;
 b=0iaGavqkIcijbISTXXeilzA7UQB7VIS5PZAtsyXr40R0BTJe+9W2T+BzvYjh0SqZQjvcBhRz/2IH+iaZa4461QlHHLY51iQ8Eu/khMGzXQBRQwrKS67BH3fBBfYkpdBd+/SKy4xIerCoeVX2pBRESx3RijdaeoLxC1fRfochve4=
Received: from DS7P220CA0077.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:259::8) by
 PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 21:50:41 +0000
Received: from DSM2EPF0000000B.namprd02.prod.outlook.com
 (2603:10b6:8:259:cafe::11) by DS7P220CA0077.outlook.office365.com
 (2603:10b6:8:259::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 21:50:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000B.mail.protection.outlook.com (10.167.23.5) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 21:50:40 +0000
Received: from eric-hp-elitebook-845-g7.amd.com (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 16 Dec 2026 15:50:38 -0600
From: Eric Huang <jinhuieric.huang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Eric Huang <jinhuieric.huang@amd.com>
Subject: [PATCH 1/4] drm/amdkfd: clear stale page-table entries on shared
 bo_va teardown
Date: Wed, 16 Dec 2026 16:50:21 -0500
Message-ID: <20261216215024.63356-1-jinhuieric.huang@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000B:EE_|PH7PR12MB6812:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c9ff12e-bc4e-4d94-e4c7-08df5bbea07d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|5023799004|11063799006|261009223027099003|18002099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261102130727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: YEud0eYwSQv1nezasWJhI3/08dOhEENgUVO45W79Sf+aep3nTdH1vwTrWuzRzn1HIYq1h1rQt61FzUYzug+5nJjCXIgPma4vxbvVfp2K8UW9QdT6MezPyCrcjsKbm5+oGvAFrVIepRN/GfxVW3UWO5TZZADI3j65LiiX017GLN8KPSIeP724JJJZyaIcy150EjhUUf9B52FtKO6KFzVxXn+tr2IKOZULhCDGUJnhXrTLBA3XCaReBBOfm3JOd6U1mejMTVj97Zk+oc0wfUVxPSg3Jebudyp0Jx740d46fa47Jdz/cKHjXwi8LxiRGsRTFUg1q87m5qWpSaaUphEs3EvqciYM+vmVZZ17z4/sM4iuqioyoaB1PwNHemr5vz88JZDx90Q5H6lF6TAakc+DpaN6zUhO5v6XW9g77UpTzME/TC163jo0MSov7bIw3NS9Wpfib8qlIVbm2YMZ5qjLmtoWWJqAV43+XT/EnH0wMmiGg3G8bQuEIU8lbfFlK/yWOXuVfWGRJLUrD56oNq6AyZy765+knpIZoewqD+sC+r/IWbHHYSwgwkoBza5zAjE7hrkkAcYKvHZS0wlkXEU0GGgbHFD3yQSEUmzRvBDmFzX/b6YLug11JfRflFlQOHmkF+Z0XBh+NbnqV2hQ2iXqNU5VGSrQqvsBA84H+KxKbFMD+2CixH8giO31KFbg/OdFTIBmiaFI+TN9IWDy4Q3TSg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(11063799006)(261009223027099003)(18002099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261102130727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SCbMcos1SmkavCdWNxJ2Evn3f4CIqNWAF7EsJ4R7Q7rTiNYwVEJa4UZTjfTHDLnoqACsAQy2KlCE8DXufANjrF58vQWMmFoShT/jOlzk5bmo4WaVSUsq5Xkno7o/EWoZCI111rqvh0flWwxRHGSj9n6W4PBzkWSW6E6oHc3/5AW5HVcjZhqzIfOSgus6H+zYDB43TgNyFa5sVwbk/zzMPhLC3VRqJfEsfQ5gm6gIkvmqsNuZluunJmmAYKZayOor+XOeQLunf1ZabziGIPzskeobcytcrNWby5KKDvLWWHzsUIxm7eqXXtqdmkSRIKXJSFfxBsD1tC0+kAF13aQYYJ3hId4veVdQAlobUXftF+16X8VT1xjq/GArSVvFV5TbebgpSQ5toKoAs104Xr/0ofKFUWRk/f6fP9K+Xjlq1OZOtvrX+Fg//dJNXVhG9mUa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:50:40.3614 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c9ff12e-bc4e-4d94-e4c7-08df5bbea07d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6812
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a buffer is mapped in a VM through both amdkfd and GEM_VA (via
dmabuf export/re-import on the same render node), they share one
amdgpu_bo_va with a ref_count. If the GEM handle is closed first,
amdgpu_gem_object_close only decrements ref_count and returns early,
leaving the GEM-side mapping in bo_va->valids. When amdkfd later frees
the buffer, kfd_mem_detach drops the last ref, and amdgpu_vm_bo_del
sweeps that orphaned mapping onto vm->freed -- but nothing called
amdgpu_vm_clear_freed to actually invalidate the PTEs. The backing
memory returns to the allocator with live page-table entries still
pointing at it.

Fix this by calling amdgpu_vm_clear_freed in kfd_mem_detach when the
last bo_va reference is dropped, mirroring the cleanup already done by
amdgpu_gem_object_close. The resulting fence is added to the BO's
reservation so TTM will not reclaim the backing pages until the PTE
clear completes.

Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index d99b446aa6e59..bb201e20fd646 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1040,8 +1040,19 @@ static void kfd_mem_detach(struct kfd_mem_attachment *attachment)
 
 	pr_debug("\t remove VA 0x%llx in entry %p\n",
 			attachment->va, attachment);
-	if (--attachment->bo_va->ref_count == 0)
-		amdgpu_vm_bo_del(attachment->adev, attachment->bo_va);
+	if (--attachment->bo_va->ref_count == 0) {
+		struct amdgpu_device *adev = attachment->adev;
+		struct amdgpu_vm *vm = attachment->bo_va->base.vm;
+		struct dma_fence *fence = NULL;
+
+		amdgpu_vm_bo_del(adev, attachment->bo_va);
+		if (amdgpu_vm_ready(vm) &&
+		    !amdgpu_vm_clear_freed(adev, vm, &fence) && fence) {
+			dma_resv_add_fence(bo->tbo.base.resv, fence,
+					   DMA_RESV_USAGE_BOOKKEEP);
+			dma_fence_put(fence);
+		}
+	}
 	drm_gem_object_put(&bo->tbo.base);
 	list_del(&attachment->list);
 	kfree(attachment);
-- 
2.43.0

