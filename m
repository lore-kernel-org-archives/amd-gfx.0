Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF04606A324
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ciPlaFG4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C031A10F451;
	Mon,  7 Dec 2026 16:09:19 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012065.outbound.protection.outlook.com
 [40.93.195.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6DDA10F451
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:09:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZCJhUmF3S+36eWv8ahor8avFrDbdkT+twSYSCl5km6h/bcUBoZm+JjfXLGoZVg7wWpmZUa33ORFK5tOxwGCrqTcAfIOrod6uO37SfdcmEYV4+PqC5BgM+bjwTiPeOIRQRDhoSuUgVyJs2vqNzr+2479SSq5X10EspoRiEzL81ckm4Hh/kwys+WW6UobJCFVL9nuT2NWuRyJIU7CFDEEq2AOEHybFs+Fc51U1GRv7nVjLHffjVcXpErzET1TDoEewvXbOuVTkmq5G+dh9e6+ggATOsKZsm7Iisw2Pvqg4tH1Xt49hDDjv9KNEWDUxvODkdeW5fkhnVVfUlZO0SGNzeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x7mwu6pruvoqCpyWp6CnA0RuD+DiZXHC7oGwbFenQxk=;
 b=BuPlMAn6MpNwKrTAi4Ro7FSGLMFY8ynYgnb3EE5RVhu6tPulXabsmurIgx70ArbFq/TdZTFhm94Pu5ae0kD23l2UK/CneGn/b4DfsH7GWAUh5Q8grEHQfriNbnvA9LeCnDj8+6OnJowa3g554snA/Z2RJxSS/bY3qZSweNKeDoyHtaQRXB1Vthoh75Bu9xd6GJjJZbvLLL4DIzqUfH3d2hdQISkU8n/dBWFuLs5+18K+7xUgcjnALcwqcyDvEKyBwgsfIcdaIWSlWHFChCAzWdLMxIOPs3CRp3FfgbM0onCT7o+OyNJhFrmXwWn4MQ3WJTte16JE1UA/ElflDR/SQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x7mwu6pruvoqCpyWp6CnA0RuD+DiZXHC7oGwbFenQxk=;
 b=ciPlaFG4TRM4m1RcWbIe0IRfurBwNxVDVJ2dyZHB4HSrhX64g20e6SVguzgge4gbuE8CAy1o2yZNXWQKymsw5CZqtFPqCwF6rwuHtJVEMnEoq511PwOdLrEGZE9CAH3bxAcRAY2F5rmIKXiwMgymIm395qdhFuG9Vl0m7J+6yzs=
Received: from DS1PR07CA0025.namprd07.prod.outlook.com (2603:10b6:8:44d::9) by
 MN2PR12MB4390.namprd12.prod.outlook.com (2603:10b6:208:26e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:09:07 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:8:44d:cafe::a1) by DS1PR07CA0025.outlook.office365.com
 (2603:10b6:8:44d::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 16:09:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 16:09:06 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:59 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 10:08:59 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 10:08:59 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH v2 4/4] Revert "drm/amdkfd: move TBA/TMA back to system memory"
Date: Mon, 7 Dec 2026 11:08:52 -0500
Message-ID: <20261207160852.4074298-5-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207160852.4074298-1-James.Zhu@amd.com>
References: <20261201141500.3346608-1-James.Zhu@amd.com>
 <20261207160852.4074298-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|MN2PR12MB4390:EE_
X-MS-Office365-Filtering-Correlation-Id: fa8c8f2f-c82e-47d7-486c-08df547c6bae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|4143699003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: 5NfDynIR2igKzabWvSJIPyDrZfpvJ16yJM1oT0xfqX+Hew+AwHPUhyGIrBNddi6W/HpT8MSqejSGddbBvSdQdE+Pa69ggSqmkJ5t8HgEX/2WxmvW2TDzHABsSEDq3XPphf6u9iZLrhcHOInXsQv48Sw8nzql3f/rbBk8CxJ1bzwzm6XzjSU69VCHJpPKeqhuT+wRKjQbQ8NXK3+K36o9xekYrZhdl8bht0+woXm174deDv/yDoRdNSGaKSvxv0FYscOS6IzPN8muUnnKf7aEx9GjZ4fmfb5/oZneRjA7/9lmAVjgOfuoAJ/AJR4AS/0H8n0h3u54Cc5nr8CdJNmlclPNyZnwEv9xEy41JkQrxOiilDcw8jxcxcUhz4c0oLiayFTTZ/bGtkDMgdTuv7PpOHVZNKe2bo2aqyq4iGrQMGEMij8FGnOgugEJTrZ6LUhClwEI0xOI5B7fC3Gcnv9wWI95F6TBJWXmPAydAyAHeuaN3UCMnl4lJ9n9qxjSRHxfC7Ji21gB5xXN2QRbMoDspa+4wlVDTwcoWaKyMllFwNZTcJ3PL8jg7LrqpRMRgT09n05/eBbb5y98VX+8bThVTy7ILFqDFT2vaBqQU6iPCbvhK6OGzhZvXfGKlGkrySlpnWSQLqAuyD9Q+2FUeko6fw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: k+eqlfOnUxUx6w2IqA+AF0q2veY+Z5EDySOrRpb6JUD6VwGmnmBuONZFZb2rRkJ00jaYhlso6qbyVWDMqDP87Mh5YayJxjuDNJTbff4RcIHdQnaRmA25xvoOB8PrpHOhmrRZ94jFbZjSZIEFb/KvHltXrse4e+bgC6NE10MQOZNCBYJ+VXPKyKeiZDEMMGgbgi/i/uXgqPG6+RNZdOI0uebkuwoRwmJSvR2ADUjQaXborx1OJWkfHrNWglrfvb42vmQU2gJtF5aQyTnE+WFYVDvW7FxYp240EC0sdwgRdw98aYWMsxi9fSobhcMYbEBWOvFOoHA9GcOZQEJRfK4L8hI2pZ6EADUnhK6s3y1n6AFW7SJCHgblrZ/qZ7gkpO5hhj14o0QqdEa6xfjdbOEv7w5sbC6VrlHyeTnj1g224+azXTHISI9LdVW3GrHkwqJi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:09:06.8410 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa8c8f2f-c82e-47d7-486c-08df547c6bae
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4390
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

This reverts commit e5e12a10e817.

That commit moved TBA/TMA back to system memory on most parts to work
around GPU hangs after suspend, at a performance cost. The buffer is now
rebuilt on system resume, so keep it in VRAM again for GFX 9.4.2 and
above, unless apu_prefer_gtt is set.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 2c04b54df4c9..9f470b552ce3 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1656,12 +1656,7 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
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

