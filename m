Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5448C606A31C
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 21:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yNUlX7UA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEAC410F62F;
	Mon,  7 Dec 2026 21:12:47 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012013.outbound.protection.outlook.com
 [40.93.195.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0E8010F62F
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 21:12:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VS1q+7IymaM9zMq2q28/yi84kJrJC5p11hMep3Da0dke77p78Nl3DsIF/1TpGG9rEq1db32o7yVg63/17ZcT44t3i7xOSzEistNhpfmJ2iOL4Bh/lE/HTslIRZf0FJYN0w5gSdqEp0JGi63xr4xpop38DeOlQsTdDIOu/GXa56m1BIDV1gnTQVFJwr+ucbQ/yf7PaB5KqCSCR+RHA38tDLkxbhLQ8yaFZwuE8YGeK0szd72capg56PqfqULIpfpx00KUytLwYdZFIrucqIfKICQ7CupVlhbBFxB6zKDxxrpOpguHoxVr2mPpQH+sqW/GLkIONC77+ziu/nvnDRz8JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D8yLuAmeOiNV7GLsACr5rvpZNLgfkC57f73IXYlUXpc=;
 b=yYnrbrY1wQgLP5Vdwr5BdEWcgI+e6xa1ZhB1mKg8qn0NVwQmWdS4sqn8c0jthjHMXwgNzIrvKKiwilDz6GCNpLfRY64H1dw6oMes5n9Y8P3e7N0qeh13beuESYAmVk5wk+k1SBYZWnb/+v7AmbmeP+d1yTGrKJ/MX/cA80ooV3sE06aL5fukTF5Igcznc/IFT2oSsNgZULyy+s7QOHUfy6nksR/1oGJN2K00XvEJXj36mC9mx7m2oc9nl4SBzCsZTZgQhIP2WzaLcAq1Kix+Afv8noSNx6YuiYsH+EbR+1JpieGGxFcrvCFnB23bKrTz0FzlmlKHX9Hv+dItL6lFBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D8yLuAmeOiNV7GLsACr5rvpZNLgfkC57f73IXYlUXpc=;
 b=yNUlX7UAs+GGVARAycCfn2jGS4C/h1166/U7bIHapjiq6apQnbwfAgU6Paj3/Uh6j85ca58PI6UYPWdQ4KVf7Wxr0ofr4Uv5JquN3nKpTWPUL4F7ZHDge8/CL5YEtG1xZorGgBsIUUzuFMOjj3ESSlBruP6KL9q/3j2MCOWWIAo=
Received: from CY5PR15CA0088.namprd15.prod.outlook.com (2603:10b6:930:18::29)
 by IA0PR12MB8280.namprd12.prod.outlook.com (2603:10b6:208:3df::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:12:31 +0000
Received: from CY8PEPF0000004F.namprd05.prod.outlook.com
 (2603:10b6:930:18:cafe::3b) by CY5PR15CA0088.outlook.office365.com
 (2603:10b6:930:18::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 21:12:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY8PEPF0000004F.mail.protection.outlook.com (10.167.247.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 21:12:28 +0000
Received: from harish-base-compute.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:12:27 -0600
From: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Subject: [PATCH v2] drm/amdkfd: ratelimit doorbell_bo errors
Date: Mon, 7 Dec 2026 16:12:16 -0500
Message-ID: <20261207211216.3030677-1-Harish.Kasiviswanathan@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000004F:EE_|IA0PR12MB8280:EE_
X-MS-Office365-Filtering-Correlation-Id: aecd9269-7d48-46e1-276a-08df54a6cc72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|261021123027099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022113327099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: uAeEPMnYdzOj3tiHhvP30ixv0gDkRZ+8zgxc7iebKMlyVLATMUWHLtBgcscTUF131IuRlFQQvxZihHWARUD0VFGpfmm4xNe846+41lCogZjWJRSUAgUGs3z8vXVNhUDhNCCYGD3zR2ySELgn2FO8Dqm+vxaPYrXSNj2UKKcbc1LJOKAK0Gndey5bK2iXl+kKzMm3Vi8q7716GSZQL1fh76HAtS9wp/GKO3f175y6VSoJROCVX/6/13qyFk0wIoJOR3AYLOmVL7mZrxr69gliXIuVvOPR8fLk9I6HVEZLeXrFSxnzYbizkfACUAxJ2Kc6jCNJ017m7O5D4WTJ442DQWH2tu02+Vb3M4wXnvVMDwrCKn7XcPgbJZBKnF00dXXizHejy3Qt8PMOxw/XrHwITX0f1v5X+RfoiWfvo8gpWQ/fAPXqt5UhWZS9DwHcUdviqUD272c/eAcAMiWQOQq+E8INXEdcidwxUpTWRh8gy07HFppJIQMuVPdrZ/8kU+J/oGiu34SrLHMtUL+EPwZMcFZ27Cqbj3MfHZyq+0ERH59i7vx3bncdURYN61zPscUOcM1tJA+HfwNdXKZr2v0chIXp750n43BHCVnpHvuDR+t8A9IvmqqpEQwAYUWY2nOWqQ44T8gCTzLYLbzB7+HYjc7tMehLn1XDLLu8+JoPd0RlitWIH4dnQy+H1JnLaTRdjPAk1kNmZoC/4qEMB7HDuA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: W/yKnpouIFOcQ87yXAcKFvN9w1PyqtWgNARxUoeCoh7oGBL9uY3PPgYFMX/uEphbA+zYgy6+9sE1Z6oDWO5wIroiBAcagA77U2Hnw3Vbqpvbhh4gvoFWsqqoxq9xAfrwGxXzj0XiZ9SEaSF0prhHN6A5C5kH1Y+h6J20CCozAJYoYaTW4xPdfCaWbzP+zgAz+qF0f5JJ9uTrazTnapuY3EMz8MSb8O13g+2WR33nIuHaBofEd+TW4+PAPjt5lUdsl85CL81xaNmSmS1JfglzjnPFAVzmIzm89lccsWoK4JwJDkL7cjBlHwiLUQbyHcYyFtuuCc4Qmx0SKH4e/hvIeEYd4021A9Gw50kXvpbboGWYlCgG05j9CKIE7LmcpnUpzt0rFkK4FD1vh/zrOYX5zqw2gzUnOtmAXvchPz9dQ7Ac44rtGvQWlV9yI4cycgV+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:12:28.0353 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aecd9269-7d48-46e1-276a-08df54a6cc72
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000004F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8280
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

User space can launch way more processes than doorbell range can
support. Don't flood the kernel log because of this.

v2: Make amdgpu_bo_create failure also ratelimited

Signed-off-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c | 4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c  | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
index c1b5a4019077..16267d1b83c5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_object.c
@@ -294,8 +294,8 @@ int amdgpu_bo_create_reserved(struct amdgpu_device *adev,
 	if (!*bo_ptr) {
 		r = amdgpu_bo_create(adev, &bp, bo_ptr);
 		if (r) {
-			dev_err(adev->dev, "(%d) failed to allocate kernel bo\n",
-				r);
+			dev_err_ratelimited(adev->dev,
+				"(%d) failed to allocate kernel bo\n", r);
 			return r;
 		}
 		free = true;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c b/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
index 6af268a031f2..d0c5c741d77a 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c
@@ -288,7 +288,9 @@ int kfd_alloc_process_doorbells(struct kfd_dev *kfd, struct kfd_process_device *
 				    NULL,
 				    NULL);
 	if (r) {
-		DRM_ERROR("Failed to allocate process doorbells\n");
+		dev_err_ratelimited(kfd->adev->dev,
+				    "Failed to allocate process doorbells for pid %d (%d)\n",
+				    pdd->process->lead_thread->pid, r);
 		goto err;
 	}
 
-- 
2.43.0

