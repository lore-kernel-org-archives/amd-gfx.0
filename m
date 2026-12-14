Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6225606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KTXsKyvn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7777B10F83E;
	Mon, 14 Dec 2026 17:05:44 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010027.outbound.protection.outlook.com [52.101.56.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F5BE10F83E
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p84dKioOSurcpwcqKfD8AQmnHnxXHiZ8Mnf8LtsKyK1ubHYOQA+cvgZXpndbIZCHUY2NrZMnbVu8ogRECGi80JV/7Zfjj2CB9wP+ytvSt3jtwavah8Ykfb1F6eQ6oyiW4sggc7OW1lveGVM162cGHJ/c4NkZSSfYsaeDh7kg1Owki2IiDP1eCslsbso8pwUXKTTAOCFS14q0GgVe0R/onEegGVRP+E05vUzll9sVTQOPNqgM1jlfS4yLCQCdE7EKLYP6TWB7xbSn8Bp3VZqkSmYjRmb2a5GBtwZD4xbzfXOq4bCy5azjFMv7cKMMpNxYjDcxM2TwtWCAYW+rcCWoVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gvp/uq0zFFhWjYae38cRxSReVKj2LlcVJcOE4ld3WRg=;
 b=GLtlWCiRDzEjolF0J9rH1aiEtcz4qLjm1Cy9x2ghQXBc5NFhy52U4gpkaetYB+3j2jnw/xjO2c9PkpbEcpAlKxbULXdwG0taedY/Cak5PJE42wJAQew3zTj6PyrGymAwuWXvRCfZWmdnLsZD3o+QTmB3nX3hUc1pX4dgjTznMJvQ9vxQSDyxItUxtB6mAYh6AcD2AJSf+HE3JkEc7z7lU1HzSJew4eb1JoiJFZFOwt3Lm7ROF/IsxKAbVDs+k09n6O1HjRN8wuBNnB3b1C6NtRqS9NylSaKdsribFY2ox0YYYSizRk3AVAqMnOH8V7uj/hi5S2ZVDAC9j+Cipbl7TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gvp/uq0zFFhWjYae38cRxSReVKj2LlcVJcOE4ld3WRg=;
 b=KTXsKyvngZZKZBI+dp6FdUh5kySn+vnmWG1+1yWIyzC59e4EXskc6lfpJ44Z2tKo8/TPgME2BNnlypmxsGVZBt35SHwxC6EPJEOWZTLNd/LiJLr1+VrvpUt9auNdBoegXt2RAjkZsTRs3CQaBlsFWfV5z5BL7DUOWHckMq40rZw=
Received: from DS2PEPF00004551.namprd21.prod.outlook.com
 (2603:10b6:f:fc00::517) by CY8PR12MB9034.namprd12.prod.outlook.com
 (2603:10b6:930:76::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 17:05:25 +0000
Received: from CH01EPF000BE944.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::3a8) by DS2PEPF00004551.outlook.office365.com
 (2603:10b6:f:fc00::517) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Mon, 14
 Dec 2026 17:05:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE944.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:05:23 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:05:22 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 11:05:22 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v4 3/4] drm/amdkfd: fall back to system memory if the CWSR
 buffer is fragmented
Date: Mon, 14 Dec 2026 12:05:14 -0500
Message-ID: <20261214170515.383611-4-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214170515.383611-1-James.Zhu@amd.com>
References: <20261207181319.4089368-1-James.Zhu@amd.com>
 <20261214170515.383611-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE944:EE_|CY8PR12MB9034:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a4ce11c-26a1-4cf1-f382-08df5a047130
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: pZYxYEJhVCrVwbIQiws1+UQ9XIJv6R6WghNR9qGXJhSwW5ZuYtZUvqPpwMCPpqbNfEOLKGFdOyqR0kmZHzjICrOsdyBNpz6AfvkPbq8sFFjDwA1E247tn5zveCFsfWkliBm131Gxe9HQ97ezj+VHWDdCdIfQLZbEIEhEDl6tMHNiTZOLmp0tsvkrEetoaheqSy96wIOo5FPEu5Q8HDVPpAsltVMporymywisz8XnzDkP661SqRdb1m4WTXXRH9KwAhqI36JdP0OMblnNEAbv7K6mStNmUAHJEvv0BqmvHeKBGNWBlD9SI/11NyMX2pHGCZ1IEMVRO9w0WAwjzbiGeJgSeK2mfS09g81EA2Uof8YYYJZ/sc26WQDCN8JVbM1U9i6akKD2CkfN1KgnN9MDnVIKlG8T6ZerQ3cvO8XbRCuzbOOmZAO7AekVcjdmyWghkRKEdgAxDu0dYZHnWOFWfzkF2dfrIkXUAh3IvBK2S69rpWRbJVJPWjGvnvwMX1TY72ID5f48+hERNsaRnxjSKFvxK42KHe+aey9Pn3UdRlNSoE9kfr12LweA0UNPi2xHk3xghHZ+GBMppm3hSegDLBGXodmeR02AxEtGHC1x1PFYsRuL6SgwnfP67VvjaSx5gifUF1wZAXCJEJcVPG5J6yeZHQ4Nk71TSlf+ZLMQeKSrfhiw/VzQb+ri1nN30bNY3eIxZicoRfE0/OyzrP5YSg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aOuUNOj1Laict6KqocCEMk7oGQRpmNYe9GgXNW/8isZgtNPoIw3zLUFtO8ssgHTL1IHpS/rvV2oGInvZWyqoqd27EnVgV9lJuR/iQzj7UM8bcqDuOi9e1brOQ6YtLNaz92gxur+LGK02QVqHYbrbR/jlXk3QOt7fOU9JPJezqAxBq04ye/BbFkDYTSLlGgpy26cJe9GwIvzdBruOiMJxe7tnb+wMUdDnRnhP1bWnBVzpA7pQNeIoUz/fedR9rvbjSAjMrY//Gh3qim+aiNKko/D0+p73qlwHFvcsbsl13tkk2nqJ1Em5krcZjOeyRXDDADF0225xyJcSJLhf+3HC2Jq66KqdEQJe+P8DEeSEhNP91HN6WbTOgs/NGNYOqi9Vo3hPNuM9/nxBz6U7nYqXWuuDrkVk+OFChi/Hd8UBWLUMxOWDP9ySm82GBEQbGkc9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:05:23.4748 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a4ce11c-26a1-4cf1-f382-08df5a047130
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE944.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB9034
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

The kernel maps the CWSR TBA/TMA buffer in VRAM linearly from its first
block through the BAR. When VRAM is too fragmented for one 8 KB block the
VRAM manager splits the buffer into two separate pages, and the mapping
then covers an unrelated page: the trap handler can be written over
other VRAM, and one page of the buffer is never initialized.

Asking for a contiguous buffer does not help. For a device BO the VRAM
manager still falls back to separate pages when no contiguous range is
free, and amdgpu_bo_pin() then moves the buffer to make it contiguous,
after its GPU mapping was set up.

Check after the buffer is pinned, when it can no longer move, and use
system memory if it is not one contiguous block.

v4: new patch (sashiko-bot)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 25 ++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index c7296a0b284a..5577f1658084 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1701,6 +1701,31 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	if (ret)
 		return ret;
 
+	/*
+	 * The kernel maps a VRAM buffer linearly from its first block, so it
+	 * must be one contiguous block. When VRAM is too fragmented the buffer
+	 * is split into separate pages, and the mapping would cover other VRAM.
+	 * The buffer is pinned now and cannot move, so check here and use
+	 * system memory instead. Do not ask for a contiguous buffer instead:
+	 * when none is free the pin would move it after its GPU mapping was
+	 * set up.
+	 */
+	if ((flags & KFD_IOC_ALLOC_MEM_FLAGS_VRAM) &&
+	    !(mem->bo->tbo.resource->placement & TTM_PL_FLAG_CONTIGUOUS)) {
+		struct iosys_map map;
+
+		iosys_map_set_vaddr_iomem(&map, kaddr);
+		kfd_process_free_gpuvm_map(mem, pdd, &map);
+
+		flags &= ~KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
+		ret = kfd_process_alloc_gpuvm(pdd, qpd->cwsr_base,
+					      KFD_CWSR_TBA_TMA_SIZE, flags,
+					      &mem, &kaddr);
+		if (ret)
+			return ret;
+	}
+
 	qpd->cwsr_mem = mem;
 
 	/* Set up iosys_map based on whether memory is MMIO or system memory */
-- 
2.56.1

