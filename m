Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76663606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=emLhC44t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 064A910F985;
	Mon, 14 Dec 2026 18:50:43 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012031.outbound.protection.outlook.com [52.101.48.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89EA110F96D
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 18:50:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQupaRswXoAmx3OYh9tVSqs+yMIWtI15/lvUDYurxap65JUUYU1IvyGo0Nx62IOyTkDl/I/I8d8CrR9GdsnxHNQ0u8zG7UjkWemHKXr+vJPoEeTIF/HYLN0Hj4P5SrMWsxv1IotWxBqXFS/nURYJ8VdiUxPoRRC9x9eIWE5QpgL8qbFsIO6/lMTTT2yKJNB2wfG30Qk+Q/3yBT+sXqq4TbEmf/eQlrMAko4i7m3XenAyq7Zt//FRN4AXXgAjBrVUpV0ZU5kWQJJ7jzXXfB3iev2mNZYcFQhOh5vgLdJRoE9nvPjqyMvq3jk0scJ2hnHZPUe2oWv00qri8s+sqyFztw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=acLuSX9j1fqknJY43nDWFHgf5ufW7PYxSLkWZiyK2ug=;
 b=ZxaBAHEsDS6IpAM5IlevdFEOrL/JPWq/FUiq5tCkGEBfQOBJRIWz7p+o4oVnMSBjh3O5ZYDiKENNR6OIX8Sg/racTUohR0y8oU225Ep/FHf+gHQhoOZzfWx50Aw3ALpIlxTyMAaWbnC1tZ8bPWtcNMltS/+b5QBlMPFIRo45ZFAK5qe8wI2H9oqzdZ3rmnUZJfaXzM0KKarfouLgNlwvAu2yF+KLMdQPC6Wxowj3T3iPeBiJeMQkdLNNUCqFVw+2nYiJpA8ohB9IvluZvF8/N63ru0fjxCO9TVM3ZZD1yHVsBCJ9mA+IQA3zyaKzTGp4EhRL9CjQ72aAx04MO6loDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=acLuSX9j1fqknJY43nDWFHgf5ufW7PYxSLkWZiyK2ug=;
 b=emLhC44t0KUAfwEjy2jgyo4VxpCH8X8dVwMPjGm0t4p5tXqJK1gp2Hu/HEFrJJeUEpvLZVqVqamosrWO8gWJRFiN718GsZR6tQqO/V2P5kxSmtKUdjIiaDofRxqC5egvCj6J2jgcCMEr27bl4A0PcqiUyqrbxQQefrkWmgSzWzc=
Received: from DS7PR03CA0023.namprd03.prod.outlook.com (2603:10b6:5:3b8::28)
 by IA3PR12MB482642.namprd12.prod.outlook.com (2603:10b6:208:712::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 18:50:33 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:5:3b8:cafe::a1) by DS7PR03CA0023.outlook.office365.com
 (2603:10b6:5:3b8::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 18:50:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:50:32 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 12:50:29 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 12:50:29 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v5 4/4] Revert "drm/amdkfd: move TBA/TMA back to system memory"
Date: Mon, 14 Dec 2026 13:50:27 -0500
Message-ID: <20261214185027.390012-5-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214185027.390012-1-James.Zhu@amd.com>
References: <20261214185027.390012-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|IA3PR12MB482642:EE_
X-MS-Office365-Filtering-Correlation-Id: 95836c17-1967-4aa8-ec5d-08df5a13219a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|22082099003|18002099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8aMcye44OFJwn611g+2fPatiz0AQQnL0Bo7WAZnHYQbS4G5EdEqa/5g/A+L/gt35/iXLJc8aw0kvf57zofVf0WASIeyJY6VGDZrnzzQF/CCz7eCKkTVROSOWkpblCDs7MR1uUqPjjTW7v1SFSeVX0HWEsoR9VPlmQy6133X78+b2x5dSmKsujKqtw83wXEdbMr9NG7nUTSjj4BJVq/jn+wGIlj8u54tRmW4wDt2JR8e///VaJsMF6eIF5FnzC1gVQpeH5FLOLgIbVZDEOl2KTLZ+uvY7z1g0ZPJivNH0HL2wMVJLOjLUuxofLfcfMmxKOFdXib3r9pstV2HOAtgkF0LeylJ6aiBOXj5ZVMDVLkJ5w4D59Z+4BqDXm5TbqlCqu9dGlr5mFSHDmhDAI12CzxMjrnJDauz7OZvEYuty8pOXb3B1HOlLSU+c5j1oIy6NMe6CyKlLVAyUczJWQR0aDvWX3Dz5PBVyqCF9mx9LW7Sq4CNOaFtdGYi1QHnFlG5hH8dEBQxF3pNsv8SD4n/R3MyDEj5B2ss2nD4mekobJtkTbJXiFM57FLXP3hNaLFNiELfn4mfPPK20wbgOXd78gRJUxRCsvGrJgBwn/8BYjDtz+7/0hhX1SvM0G5mz1ZbTRn1BcSXv93WA0DAep3Cb9Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Nh3uNSTQiRvWUWEBAqcQc+ACGMY0c0m79CngbSNYIwjRUgGJDKEb1xTRxAdYyD2IwV1X2HueM4SeeVa+Qono5oZCsxCWc546iez8Ig4RtQItSAOdJbFabPc5pFwILnuWki+3jj2Hm1tjT+wnPImD4QVvi22NY+hsbW1IsFGTo7HAXz2g1VhQJLc1+7861YcWVHy+Pfx5ifbNATFFwb/fDExEx9Jv4U6+j+SlUlLzTnYUrDAZ58VuCN+Mrm6h57i/Iuce7BimH5agXkki39oo3Pcfs4TOavK7a+dOx8fj3xTkZKfyfmp5FkvQ76TvR4i/LTZ2HYdICHdIenxce9JzzzaLaHAvU+bO+OEffXrVHAafKUjgBlssnGVtL2q9lxa3lE0PZbM6l38/WX8aSDhkoxaQZGqaVQJW1IQI8aREDlAfqKpqFvk5RirA2tdiNusa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:50:32.4133 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 95836c17-1967-4aa8-ec5d-08df5a13219a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB482642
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

This reverts commit c62502667469 ("drm/amdkfd: move TBA/TMA back to
system memory").

That commit moved TBA/TMA back to system memory on most parts to work
around GPU hangs after suspend, at a performance cost. The buffer is now
rebuilt on system resume, so keep it in VRAM again for GFX 9.4.2 and
above, unless apu_prefer_gtt is set.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 13aa33d5a0a5..df2c140fe99c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1667,12 +1667,7 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	if (!dev->kfd->cwsr_enabled || !iosys_map_is_null(&qpd->cwsr_map) || !qpd->cwsr_base)
 		return 0;
 
-	if ((KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 2) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 3) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 4) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(12, 1, 0)) &&
-	    !dev->adev->apu_prefer_gtt)
+	if (KFD_GC_VERSION(dev) >= IP_VERSION(9, 4, 2) && !dev->adev->apu_prefer_gtt)
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
-- 
2.56.1

