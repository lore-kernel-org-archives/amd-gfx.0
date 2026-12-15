Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D185606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 07:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E9k6Ie4b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2DF110F8D2;
	Tue, 15 Dec 2026 07:13:27 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012010.outbound.protection.outlook.com [40.107.209.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B1CF10F8D2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 07:13:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h1ATo9rDv+RaO4LN3JTK2dZsFbxidx8j816Wh3B9Nykw3CwzW7FOF/W3xK7puOS6q8dsXCvKS2JdUIk5YSrPracjAkwakTXYjYVe2pElheRDcev+t2dtTgk6k0hBc7CCpsed2kPOXQ9rAqsjfw+aIyLC0cSdfvv3MGhxF3l0FXjSAH0jSUUxKgpMtZB+lB3uSRxx1iPdYI2fkU/+al1FqZ/66ypp4gktrbAokWySm9qNpmz8A3P2fhX/41zu0rh4fKhn7P1ZetYA2tBJU9pXwuBqHGskhjNfMF+5UY5qziN8lM7ZI+YhAlc/evFqwOZOUAZwCeysg75lDSq3TdThVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vFiKvz9wJ50AkzqwOTKDXB77l8Q2a+R3odMBEgt5o/M=;
 b=sJuoaZELXdvJ6ITIIWFZ/DMd88wYERo2tWdWawRW3HcDUhKVbmt21rsuX89U1+8bAU1SWRkgR1zYCqNdBXAbaZ5uYfDG8ydJs61O8JkTo5shPgEk8vZvXu8UQeZxSxZV1X8NIId1WcfD0eFFJICV4SIKsbG55di+EMsR5Pqevlxw9hKkSa36vwqy8YdONllblnn/kfrspyevsKSVHB6JsGkO79JwU0JAZpWYqpCNsJ7FMX1Q0E+M/Z9Ca343Z03jfxI3Ri6hgBLSpQe3rVug+5IgoCQIKAwwpuARu9/X3I0KoPF6P/NJWQF2z1zy2zLPn5KLCmGwAeYw8smVQaOWmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vFiKvz9wJ50AkzqwOTKDXB77l8Q2a+R3odMBEgt5o/M=;
 b=E9k6Ie4bMJw/wOf6j6H82D0DXpDIZdEbLJlyRYhp+Pl56SIK/p9AHIBwbSE2/KxHwH6d5JohzxRPYAkCwBBEjOqfta3dE4/jCi+nhFVBgFzIXkmkYzccM89U4caXSWFEIFCd6Lak74cq+uBEIweDPVx23ayoKJCIGlfuWZKHeT4=
Received: from SJ0PR13CA0082.namprd13.prod.outlook.com (2603:10b6:a03:2c4::27)
 by CY8PR12MB8313.namprd12.prod.outlook.com (2603:10b6:930:7d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 07:13:18 +0000
Received: from MW1PEPF0001888E.namprd03.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::8d) by SJ0PR13CA0082.outlook.office365.com
 (2603:10b6:a03:2c4::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Tue, 15
 Dec 2026 07:13:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW1PEPF0001888E.mail.protection.outlook.com (10.167.249.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 07:13:11 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 01:13:09 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Christian.Koenig@amd.com>,
 <Jesse.Zhang@amd.com>, <Sunil.Khatri@amd.com>, Prike Liang
 <Prike.Liang@amd.com>
Subject: [PATCH] drm/amdgpu/userq: wait for cross-device fences in the kernel
Date: Tue, 15 Dec 2026 15:12:41 +0800
Message-ID: <20261215071241.1167346-1-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888E:EE_|CY8PR12MB8313:EE_
X-MS-Office365-Filtering-Correlation-Id: 7aa0ed3c-b770-4a37-c941-08df5a7ae110
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|11063799006|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261021121427099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: T4M1BSkz2Un1WkDPcYVbjtCWzAocSVJvep8EISl90dHvp5r6fTCMisoTKkgNFSI08ezxg4e/oLoe6AYpCLMSaGY1CKxzstq6PAxg0hPy1IrjfcKvsiOlFkfGMkocu1onjtLyeM/gTOyLTT6ezgenF+eAUZ9TW+nq593aDzQQ5WeiuWBJve5fBiC/PZ/I2sGUkYmCJ/c2QnW0t9dGbT3chyCo4kAARSqSSmDWshIaYbDsXWVcPQgdpj5693/7gZiIUoWKrhS5ba6dDP/JLMMWMFy7y4gHcWbo8TfyhC97Z6xKcAYEVz6WzkhZ9iESycJRU0NO1iSl3cKmgMOGDGYk0cxnePvIrDfpV92A46HS6/iyEjZjJ3W1Fy784VniZfZjwoSbj8+Y+cuatxJs04VmTQszYEU96+SwKtmBaMLegAXia6QIrataKSHNJQsFnkDHuy4BVbmVZC768DdcNejEHIqX97MQeZB9oU01jha3C7NKDVW3u9RPhAUTwRIE8XF/itHi1pZLZLzfNshD+333ADuXlxNP3W/W2ZoqUKBolyl+aOIi2GiNfs6ffAWrOw0xFfom2jACFOo8EzzBo90GlWjFjMaZTo3RCiKAYZuTDgkHI5ebt+GBcIfBV3EFA8XycE/HmY2wTasg44NWwwXhzmNeNGo/Vy3255fsTOD+DUwGXuxMPqk0/Cr2AGWtguPA0I2VkIrMhrRKcJCBb26j4Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261021121427099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 15ez4SQ5rpXqdmNAhhn8/oPBR+aHtWVWfLwBFWmJK91FNgDyDotcBAuu+iU22PHiadKERqplR5psT61yEVS6parIq6/csL3Te9d6mhAMxOWyeBuZvrugFqy9dRQRObj7rGQz87MFH9dxx4p+msM6u6gGjkpEEDIuZev0MclXQdEV29jOtfwMnfcSRdTgeY6EHV0yMMLQ+lx07C5NK2WfjBG7Gqq1CesMzPEOUwXYbhY3nR2pVPCME4vrfgMHWSR/iNfuul9zaEEPsPAGKgobYW9PJGuHtJxsPV2mB8SIQ+C0v3c+B4kzXGfpGXIPcp2p1XmsLa2UnUzsMh3zrjkDOVb5+N52pCJJ6N182zs1zueNjooqyWFqeeC5IVk0XKpqUUzdcchc/RQPVVv/fYWu08CN5D1wkAdo5NX3rLNqcloa8NX6cjPzHMuSCVfR1FeH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:13:11.7474 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7aa0ed3c-b770-4a37-c941-08df5a7ae110
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW1PEPF0001888E.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8313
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

USERQ_WAIT can pick up a user queue fence from another GPU through a
shared BO or syncobj. The waiting queue's VM maps its own GPU's seq64
BO, so the producer's virtual address can refer to an unrelated slot.
A GPU wait on that slot can complete too early or never finish.

Use dma_fence_wait() for fences from other GPUs. Only return a seq64
address and value to userspace when the fence and the waiting queue
belong to the same device.

Fixes: a292fdecd728 ("drm/amdgpu: Implement userqueue signal/wait IOCTL")
Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index dd976a50e053..0d8bee84f9cf 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -890,11 +890,8 @@ amdgpu_userq_wait_return_fence_info(struct drm_device *dev, struct drm_file *fil
 		u32 index;
 
 		userq_fence = to_amdgpu_userq_fence(fences[i]);
-		if (!userq_fence) {
-			/*
-			 * Just waiting on other driver fences should
-			 * be good for now
-			 */
+		/* The wait queue's VM maps only its own device's seq64 BO. */
+		if (!userq_fence || userq_fence->fence_drv->adev != userq_mgr->adev) {
 			r = dma_fence_wait(fences[i], true);
 			if (r)
 				goto put_waitq;
-- 
2.34.1

