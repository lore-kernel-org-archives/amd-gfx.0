Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F4A606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2JPAX9Dv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E69310F2A7;
	Thu, 31 Dec 2026 07:14:26 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011002.outbound.protection.outlook.com [40.107.208.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC26310F277
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DcuEFk96jkt2C/wYm5rBzjek2oleYCUwimBZ8vCjxyaNsuui4yxwZs30fFzRmRWWuZ3OPZtKS+mXS+iG9EpLMGLBgPFChsdPwoMZx61+7TIW4Nua3yE1Ayg/SmhyDSx6C4wa3nMsz5YDMdeNIg7nEr4i3v1aecL90jIrKZL2WSuWoGqgfE+WXKffvfRyCostzZvDK1tPmLZirn1h/PsZkRhN8QP01XJOSZeW+7UOIx4TPLZzZgyOqwLFE64keppaFsXZfiwnaysTMWZ6TEVy74bi6KhYlzkO1N/DRZRqTFH6DDFiB2gRmoTTBg8sM7V6eNnQPIXbpyDGXneYm1J+TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P7TJJJXf+QX/nbE1oRAG+JxxQ5MXr8+heKIbpt0Mz1I=;
 b=Z4XQkAbfdBeCOtSZZZ0wSRzrH6qpBd21KUKS7NyayiZ2HBNdm9+lfLKChvNdRTDVwPpa/8lFI8ZAtUIGX38caX4xw2RonDrJbiHq8YueTizOzG0nvZV5Aa1Yrao+hHTMjHbnwWUCctA0BGlZwgDbWZHoVs8AhSBekVSufV144Xr6C9N0RQyPWQf0dLJS9KbZxc5Ww1fEe30APMhdpibIzZN5zqYdqQbLvgiiPrDX9rWsGwrSD9lQFSaaVLRzRbJYPaMhPSL6FjO4gSWXplYwZB/csx6IipnB0zJyxYHSlk7+2bxTvyKuZriVmUVzKFEPjL0wxHdPTHIsSp2pp+bs+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P7TJJJXf+QX/nbE1oRAG+JxxQ5MXr8+heKIbpt0Mz1I=;
 b=2JPAX9DvubQ4K+ZnDpbcYfVHJZLfYl/YxVFJGDvzIf2X+bGZ4ufC4s4qBYMpvRXgifw542LkdNhNj99WCf2kUyZKesJMYUKXQUOLG4t5uIYV4DwlPMgUsOvOhMW5RroeUVNlhDYhNxuS5KfHljiSJaabClTk/ZZopGzYyIABkfQ=
Received: from PH8P223CA0011.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::23)
 by PH7PR12MB7869.namprd12.prod.outlook.com (2603:10b6:510:27e::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Thu, 31 Dec
 2026 07:14:07 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::5b) by PH8P223CA0011.outlook.office365.com
 (2603:10b6:510:2db::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392DD.mail.protection.outlook.com (10.167.247.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:07 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:02 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 16/46] drm/amdgpu: add EARLY_RESERVED for retired page
Date: Thu, 31 Dec 2026 15:10:52 +0800
Message-ID: <20261231071122.3105806-16-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
References: <20261231071122.3105806-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|PH7PR12MB7869:EE_
X-MS-Office365-Filtering-Correlation-Id: dde3b526-8346-4c3a-0d83-08df670da8cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|3023799007|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: S/skSYd6LQyiMtlaymF1rUMzcHG1l9zV+ZTaN5UeKrkx0zIxp39hb8BerN1V5+QkMDzW09EJj2mJgYsNRVtuiI9sqKBKUUqND+sFZUvBkka2dLD20BqYfcfrn/ok1A2jwgCbGd0dehpxnH77DV2MDhqS4xIXq1IeagdKgTBYJTTM0Vo8HcBU4gpmIm9axksjh7D6bPBYaULVr8spS7Zs6BhefGOeL5wDhEqK+BR5PThIPWLz1az8aBgNmQCSvls6SP8Yy8DRe4kYT2O9m4yeO3m9tzt4oG+5+jHO3SLnjJcS9EmdDLo1SKJL97rDLyJ5nq9nxftWIacdUQgCpLmObQ9P1o7DzCSVJ3TPbwToH0Znasr9jpC1r0e69KHqUxc+cqdNQN+Q7dGtRckY256S3H5q28yYUb6YC+w1poDRfR+OMjtlK7m8cQUAesGQ8O93C0ODH33WnijvC7OASs0VHe33llffoDSu4Udpsr/aPidqi/PVtmmPvNk/CJf2tHyLeyMwGh3lc34yO3VDH3HFvV80iH8clHCnOL4hYnhi9U3fIXVPolorX1BkwRd6jhMWbb6U15aSbaehg+3rKOuFsD1mAK2kQVOCWoZc3LXVzS2iAbLFOcqD8x9mIPrTCLQIqJRXXfhUmY990yazrRf9cxhIfHr0MrEeX0JHDg1HU/IH6L/U3jp5jpxgSRT+ph+PlyUy/8wjEtdW38b3mWeCbA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CyTMxPC0FsHq4rxHkbmhbhOsdZpbHbDLeeX1lchapQP/GYAy+7hVkSxZp4PFdmfoVep5bsveTpA7L1BEperfISjnKePRYt7R4VpRC/HAs8A3gGvBJgOXe/v/iIWkm42q0hHdmJIV6C/qT+QZJZhHRHr8ylyZ/pKGhjb/K4+7b0z8GwR5QldS8pMpr9t7srEZktOFmeHW19D7KoWcYvrWQbb3Yj5s2vQdtvZtbnEufRkpBklr7s+EfjQ4ZhKZArUY7jbR6RNye4gHtHDfsr/WZTlxKZEZVhSoYigZ+99dhDEnydJGwQcXO35P8TKQxwx511i0hUdwyKvaGXAcFJDbJgeIeYPMZwCdu5rtAPLJp5jHYIQu6NS0VMOdDtHamk3rnJ2TGRpuPHTaamU51Ua56V8AnBTRA1shonspdN7NbZYvJe/COLfY5F+bGS9LYczE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:07.3372 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dde3b526-8346-4c3a-0d83-08df670da8cb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7869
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Zhou <tao.zhou1@amd.com>

EARLY_RESERVED page is allocated in early init stage, add a new flag for
it.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c | 30 ++++++++++++++++---------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index b6c42af2ed3b..a5849d5e10eb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -135,6 +135,7 @@ enum amdgpu_ras_retire_page_reservation {
 	AMDGPU_RAS_RETIRE_PAGE_RESERVED,
 	AMDGPU_RAS_RETIRE_PAGE_PENDING,
 	AMDGPU_RAS_RETIRE_PAGE_FAULT,
+	AMDGPU_RAS_RETIRE_PAGE_EARLY_RESERVED,
 };
 
 atomic_t amdgpu_ras_in_intr = ATOMIC_INIT(0);
@@ -1734,6 +1735,7 @@ static char *amdgpu_ras_badpage_flags_str(unsigned int flags)
 {
 	switch (flags) {
 	case AMDGPU_RAS_RETIRE_PAGE_RESERVED:
+	case AMDGPU_RAS_RETIRE_PAGE_EARLY_RESERVED:
 		return "R";
 	case AMDGPU_RAS_RETIRE_PAGE_PENDING:
 		return "P";
@@ -1813,18 +1815,23 @@ static ssize_t amdgpu_ras_sysfs_badpages_read(struct file *f,
 
 		bps[i].size = AMDGPU_GPU_PAGE_SIZE;
 
-		status = amdgpu_vram_mgr_query_page_status(&adev->mman.vram_mgr,
-					address);
-		if (status == -EBUSY)
-			bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_PENDING;
-		else if (status == -ENOENT)
-			bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_FAULT;
-		else
-			bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_RESERVED;
+		/* for AMDGPU_RAS_RETIRE_PAGE_EARLY_RESERVED,  badpages_read will
+		 * set the flags directly, no need to query the page status
+		 */
+		if (!bps[i].flags) {
+			status = amdgpu_vram_mgr_query_page_status(&adev->mman.vram_mgr,
+						address);
+			if (status == -EBUSY)
+				bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_PENDING;
+			else if (status == -ENOENT)
+				bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_FAULT;
+			else
+				bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_RESERVED;
 
-		if ((bps[i].flags != AMDGPU_RAS_RETIRE_PAGE_RESERVED) &&
-		    amdgpu_ras_check_critical_address(adev, address))
-			bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_RESERVED;
+			if ((bps[i].flags != AMDGPU_RAS_RETIRE_PAGE_RESERVED) &&
+				amdgpu_ras_check_critical_address(adev, address))
+				bps[i].flags = AMDGPU_RAS_RETIRE_PAGE_RESERVED;
+		}
 
 		s += scnprintf(&buf[s], element_size + 1,
 				"0x%08x : 0x%08x : %1s\n",
@@ -2692,6 +2699,7 @@ static int amdgpu_uniras_badpages_read(struct amdgpu_device *adev,
 				continue;
 
 			bps[r].bp = output->records[i].retired_page;
+			bps[r].flags = output->records[i].flags;
 			r++;
 			if (r >= count)
 				goto out;
-- 
2.43.0

