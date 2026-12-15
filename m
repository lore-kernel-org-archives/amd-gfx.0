Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB660606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W3U+8r97
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E840112078;
	Tue, 15 Dec 2026 15:49:46 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013021.outbound.protection.outlook.com
 [40.107.201.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEE62112078
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:49:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CWalEcTgJ8MY08r42LLnfK39WigSvfmGADRH2RKgHurRFltptmrbP38PNcUnhmxsdIBkYJCWEg4zEldneLvtfk0VssQ/bxOSqWo6HfmS36+0tGulLaAU/1PmquoqAilVgk2d84/Tico7jLRsywjgHNUQQ+VeEaHrTaLVGqQQHWIEBkkvYBOFQcaiihcRFXW46xMvaW9BbeA+lo6+3d6ZjXPjih1j35qbgAvKWeWPyRMBGJnSoHVUemMYhjImMPi1724zvQ4N1G2tdnXG1L5zIwNZzb1sO3pxg7Wzcpr+Qp0qmJ/bR0BfAOnQQ3xtr2vVA3ofsyVVUaOo5sbotaIN8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JPy/fRHk+cFjrZiVGqE3sjoL0CVZVdYgPNbcx0nYi1s=;
 b=SNUFBK3nSBGq9ViOQkxbebaDDCBi8thB6OKlP8BNe8IYDUQdTcTNofcG9QldlsANLR0ybOs3uZCZ15Drs8dzcDxoro8wnXo7RRknsW4/LBbd6WXNqVUxOqAsC8SfR1LzawYHOEnn6gZHFmLLOaIJY1ZrNQeHblgVSY50s77p3hSUXEBooKYLGxaWimJBOtynH6R9hysrJM0EJ/xLfACuGfE7wFafR+liovx3IYnqctmFVoXvZ21nwciaZtyhaL/KW/7ZsUVqKK2cOsp9o6KEbKQEYC7sjdD1p2tHPnjEZ8aA+quChlFBcndgFuaTEx+oZ0QFuG0KeHpMbBkB/c1qSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JPy/fRHk+cFjrZiVGqE3sjoL0CVZVdYgPNbcx0nYi1s=;
 b=W3U+8r97Z+B2HbotVF2We5ipCKiLb/NGBOFAMw+RGoj09Osu1QNUaRaxYG6a32ujLHlItaMkeVtB+qlqMTMANwLpaVMjSMVqV6uSCxTOzVtLCaG/LGvV0q2mR3n8t5aoul/j5DU/pdZC/G2Uw/YT2LdSHo/3iOtkbvTPexLgYdY=
Received: from CYXPR02CA0088.namprd02.prod.outlook.com (2603:10b6:930:ce::11)
 by MN6PR12MB8489.namprd12.prod.outlook.com (2603:10b6:208:474::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Tue, 15 Dec
 2026 15:49:29 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:930:ce:cafe::96) by CYXPR02CA0088.outlook.office365.com
 (2603:10b6:930:ce::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 15:49:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:49:27 +0000
Received: from amir-devpc.tail3064dc.ts.net (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 15 Dec 2026 09:49:26 -0600
From: Amir Shetaia <amir.shetaia@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
Subject: [PATCH] drm/amdgpu: explain why amdgpu_vm_clear_freed() frees
 mappings on error
Date: Tue, 15 Dec 2026 10:49:14 -0500
Message-ID: <20261215154914.1599833-1-amir.shetaia@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|MN6PR12MB8489:EE_
X-MS-Office365-Filtering-Correlation-Id: 557683e7-c5c0-4a75-8541-08df5ac3005d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|261021121427099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: wTqgf5mt/QBDpEswWuy5v9pCXJg5rWGQ5FpgNqmNy9jf/uXPWtWYfQbuHAs0AD7pl+ZNj49jPt35nZNPJXLkttQ/EcPBYSQQjrbRUgim9y4rezQLWVcOOfX899qO6LX9wUbgSHVMeN+qiZJU+az8EqDfnC4Nlmt/zOHdj4olX6U+6xoe6oTwLG9rlZQ79e1BvBT91PiPFexd22AasIjDloWyEszgzCXTfmi07KUgVWbrEg9OJKrsyrMIRxmlkdqd1lSfxLETZ17+VWBdr+BHBh0/nYmq5hiyuqIj9rWdhOsXLPUf+eMjmrRQ2LO9QchWlbw14GxmoTbTPvfsYhd0O9/9nHsbPysqky/AKSQNGWVOkprH2szsugRHyJB9qgb3PLuBPQz6RwvcTEiY95QLLD/BCtSDbBEq3jZr+n+OMWQ5DTLAeD4Dy9FEC0sKButJLr0ZrqOqX1/NopXHH6dVrsEiMLaiAeFPbaFvJ163AMasKufgiR2wg7OLl0EB1o2rx8bq8Wbag7LwoDrqrVARMDlIBenlg8hzETENUD3SwaCHh5pRknp5l+Pyxu8H4XwemALJ9CaHLPouStqoLJy5ss1XDrtFvXxy0BhVZlzMCjnyl/A7E85igaa+H2TemnfdkhnbB6jHJMuPPFlMjbPgiwfX2XL9ToP0reU9XVWuqVg37hMgkEFciM7gWdoqz11mqjf08MraNRdv91akgVUnNA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(261021121427099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Oc95b+WJOVVI2a3rRYDaFTOcB/40/AL3lN82rQWkpsVL4PODzm474pa43njc7JkRuTHanLm+HLciClbWYTwbJg645AZC6JIt55n2JhpgUiuDR9rqPBzPvRgV8R5BfHUsi+U6EkzS1NvdnLvo1ZCS1SkP2tZl8Jh0udBiGbz/f2G/i6TRZhLXXMr3/LqKh4gsQdps9gRhfBxmn+xRPfra1llczEpZCc/14eTCD8g2PixbN0mgjOmGVWHqaD3IqAu0Lo7pUtMTX8SzNilAnknh58C6nB5W7j66isaZfAnPPUXdY1eFTWbzXNq4zFxpzA5nFeKLqFZKormStyYIorjQKNSqVhscwhB79CO12cynbNOYFHdIKjriI1RaH3H2Y/mvrXVMuKW2R+OwU4Oq2oKHQMSp8Exrk7bIIMi+cSZoEM8lSNep+Z9XSaLBuhN8FDyB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:49:27.9689 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 557683e7-c5c0-4a75-8541-08df5ac3005d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8489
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

Keeping the mapping on vm->freed when clearing its PTEs fails keeps
getting proposed. Clearing a freed range only fails on device removal
or IB allocation failure, and the VM is unusable after either, so say
that in the code.

Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Amir Shetaia <amir.shetaia@amd.com>

---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 592a018598ba..a3da730cc06f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -1659,6 +1659,9 @@ int amdgpu_vm_clear_freed(struct amdgpu_device *adev,
 		r = amdgpu_vm_update_range(adev, vm, false, false, true, false,
 					   &sync, mapping->start, mapping->last,
 					   0, 0, 0, NULL, NULL, &f);
+		/* Clearing only fails on device removal or IB allocation failure,
+		 * both leave the VM unusable, so free the mapping either way.
+		 */
 		amdgpu_vm_free_mapping(adev, vm, mapping, f);
 		if (r) {
 			dma_fence_put(f);
-- 
2.43.0

