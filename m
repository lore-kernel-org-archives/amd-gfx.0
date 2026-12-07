Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53708606A684
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 18:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wo/xGTi2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E37BE10F58C;
	Mon,  7 Dec 2026 18:13:37 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013064.outbound.protection.outlook.com
 [40.107.201.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDC7B10F58A
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 18:13:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kXO3QjR3LEls+h1V5bRZqrrmnCHFcQSNrcoIWVEntPv49l2HN8P3EFHL87s/WsYp8JEiGlvcfnXhkvTCQXw2gsPJJDtavA8NdIxBLLNbv/ZBVZ91KgMwBArGktt19wWgp56MhLNF730FibUyOHHdGbR/8I677qS0ctG6XQXMSLCp1mqDbRVUUjAX8W38pfMk20JMWkI0D9S4zD4jR3GcucEOtnND59DzRI9evDHTWz99pXbzX0Ci8oDxCSiweSd2dI9kYs3h/lB/jj8TyIHv6ZAf7F/VO/OH95z1jYxLYsKq/C6pCZaroLGI2Ec0TZN6EjNtW13tKL4nxULpYXuaPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xgnBG0j214SsoBYbkYXtKgufFlDy/IGLddLp3dG/M0A=;
 b=R1ovauz1huJh/otDBQPQQtJLqdHvA9N+sMJWINK/euXVR9xFf7n6uDNPVoEaiYEyA8fSrP0NZBzR0Xduxn2w2BsvYSwJ0JLPOCOzSsQxQoRelMIol2gzwTeH+0VfaGihq/wMc3ccKXY/ZFn6mkiSgW4lwxS/cxUoE+40BfaxwReuwqgAHQiF8ObDW7t5lF1J7ZG9ze+vqdaWhcAvzD3cBEhX136KL6uI2Ym4u6Q98iE8w6xEH0X0zi7nc+7R0lgUD56mm3rPjndq8O4V6eTcTwZZkWVy7EvUHzIJxlXEQLQNCfK6h1qCWJsg2EOXMKjr4sOnTm1qJ5Xhgmggf9nAbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xgnBG0j214SsoBYbkYXtKgufFlDy/IGLddLp3dG/M0A=;
 b=Wo/xGTi2DkyVmPlLRcMQTm3ewaOVt+rf0EsCvwQ4+JV9nbfSUnbE993/rV+3z3Gamu3z2EbgULpRIa2LKlhQRZtXCv5g6hDHJ+RnDbcvu3QwK0GHKeXZSDlq5GK27EZgunoc0b6H7QMqoVeHwjY+B7oEgjkeY7osviGnwIylzqs=
Received: from CY5PR15CA0037.namprd15.prod.outlook.com (2603:10b6:930:1b::34)
 by DS0PR12MB999266.namprd12.prod.outlook.com (2603:10b6:8:426::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:13:27 +0000
Received: from CY8PEPF0000005D.namprd21.prod.outlook.com
 (2603:10b6:930:1b:cafe::15) by CY5PR15CA0037.outlook.office365.com
 (2603:10b6:930:1b::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:13:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY8PEPF0000005D.mail.protection.outlook.com (10.167.247.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Mon, 7 Dec 2026 18:13:27 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:26 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:26 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:13:26 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v3 3/4] drm/amdkfd: allocate the CWSR buffer in CPU visible
 VRAM
Date: Mon, 7 Dec 2026 13:13:18 -0500
Message-ID: <20261207181319.4089368-4-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207181319.4089368-1-James.Zhu@amd.com>
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005D:EE_|DS0PR12MB999266:EE_
X-MS-Office365-Filtering-Correlation-Id: ad3bee69-e11e-4cc2-7f99-08df548dcaa9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Q8kgqDtH+mIj/0R/CUtogibp8ZpCOJALI60PXsXOtl2FLcrpnBen5KHFFCKEFcNv6sXWkdnyLW9Qh/bxqaRwWYfRrQgDw06CKTOmB3PwB45oAVTUrDeNbz2YoIeLHw1BFeSCDJxbykgndHyYjNiqcY/Os7j30f8kNkPH90s/+O36IqP1ECBnqBykpQBms5iF1OhGr/RTfqpIZKpzQCBwB9acoxQ3g1HIX96G0fQdlduwYxExfY0OFgorIfDHXu9kflJ85s0NMLHZNohAmK/ixcsnhOlgNqAjvHZbYUWb6BSzaWuL/LCL0TGAta3VrsSEFKkLCJIW9Hprm9lidER1h/k7rSZ74ssYOD1RcXDZ9E/ntdt9p8p8AlrXP+l9m4RAjh0x+d99FQUIKdWpLjDVpAlHIjjUsSf3OB/Gwvo7kSl2Tr2bA3GivzCieLzMhG9MfXxKCvprX9pLi7fVfYfLckkHl7/5DROCYU06cCqBxSpNYbgX00c5eSwng+XmfBhenYVOsNFn0uDcLXETc9kcPmB/7RWoZj1pRxWVCvEcRw8/C9/bKFHOHHj8JYo/Ae1M32kwQjdvlWL5gAWH2tzx8C33Ms1qDoSd/rjjmNEldbh8Ssa3Q4y0QXfGHGPkJ/x+aRfCxegXws1nEff4p6CO/jcyHPKlL/Yk+Lj/KjkTQRHgVOZrVlRWTo9de9BbV+tC1uuwQkq6iIdGObZZXWWd8A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: N8d8LOOhDC++t+oOcZLRblF9maE30/3zPLR52TMmPR0IcZbcvzAdN40BVK9tLZJr2PwdNOHPCDz29HroMa05j6s0yphKUxvEH/8IrhAuPhyaBEVDv0C+rT9IyHUYcMBXwQse2gNBMxd/2Oab/CCWEXkyq9S82mNJs2skEWSqN86fJ1IF7pj6ZywROXIdQ4nmgv+zmtIOYhgKYg0LYNDJqDSnRbP51EE/E77y8a656ql6YSR6EJwYUjqT4Z7l/oa5UXOvuR79bOspRwhQslZLYIP0EpQsf3pW5DZ9jA+lTDqDWuQIJlNO57/C5Z4NBfLRYT651aOktWjY7iH5J1X2V6qj+769hurhhs5ZY+JlLhx0PtR5sRVVDG9YNpnMRtJ7qwUwifGR8h6zpMUo/4NwXY/43yeqF5mtxzKd+gR+iwsaQJckYl+aibduEzalzYb8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:13:27.6239 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ad3bee69-e11e-4cc2-7f99-08df548dcaa9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999266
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

kfd_process_device_init_cwsr_dgpu() allocates the CWSR TBA/TMA buffer in
VRAM without KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC. When not all of VRAM is CPU
visible the buffer is placed outside of the visible part and the GPU
mapping is set up for that location. amdgpu_bo_pin(), called to map the
buffer into the kernel, then moves it into visible VRAM, and the process
has to be evicted and restored to fix up the GPU mapping.

The kernel always writes this buffer, so ask for CPU visible VRAM from
the start.

v2: new patch (sashiko-bot)

Fixes: fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 0f1a132ade3b..b9a94237d3c9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1686,6 +1686,13 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 		ret = kfd_process_device_runtime_get(pdd);
 		if (ret)
 			return ret;
+
+		/*
+		 * The kernel writes this buffer. Ask for CPU visible VRAM, or
+		 * pinning it for the kernel mapping moves it after the GPU
+		 * mapping was set up.
+		 */
+		flags |= KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC;
 	}
 
 	/* Allocate CWSR TBA/TMA buffers */
-- 
2.56.1

