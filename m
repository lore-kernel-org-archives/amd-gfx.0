Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE93606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 05:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AYdRCtnL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 988B010E02C;
	Mon,  7 Dec 2026 05:48:20 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012023.outbound.protection.outlook.com [40.107.209.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FC9710E02C;
 Mon,  7 Dec 2026 05:48:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s9zGEQpTrQPVlEBNe4zuypYrdHRuUh8JJE7wr8TsUfSOjyT1xiPftSnhRZQ7auQMnPxZf9HavgSiEkYHBCoYzq0mLBLOs+Weh8O3zy4KAax6mHGUVmjvjFbBuHTbQwshsT8oN8vQEM4c1T8UvIhcHkuiqOIGcPqNT8ad1WLryYXsZnLliFlEpSh4irNyUqnnYyaf8LmlVI02ZxeCMobz4HW9IzwcU4VYe6uJXKd5LJp/2O1VbzjjC+TK27afr9AeFkEOsnO9qVR2NnvZSs9qJyaWpXaz1MRCT2nzpSQvX0or8iQWiHU2BCTaXRFPnN2rIWim7lqdt+N2t1p5rRmkcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5EfRi0bsZFaOdBw8dD9N5F8jxI6HXl7pVsqs92s7blo=;
 b=tTpuaYO5w0n/fqpAsUwHwimCKx/kAPgBxvZQ6kzB8+ciOXrf+rrcgKJFSiNLzDQ5Fe0y01cqMqhFutq3+KfV3V6+eQJ7KpDEZmGxhH9N0UOA4LmxT3MQOtbz79AbLcfQqlx0LLYq2XfJs6KcqObbGuNJz1B7ZaQVFgzVU1BUFm0oezgWGSUNDT8ksYR9pvqBlbGQSnuXKD5r3emtIBNQ5H0lcDmgEtHfJn8rwWxc5jDNrEtwnqpNAMoHmMR28QeUtXv8kphU0/P0zKvMXgZglhuX63sKHbleomibIhatZ9ZEayhVoT3vIKfYsh3X7K37J0uk9GHyZpdIZwnPZfG2Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmx.de smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5EfRi0bsZFaOdBw8dD9N5F8jxI6HXl7pVsqs92s7blo=;
 b=AYdRCtnLXX+NZKdJs04NQJ6wE8XO5UMfA5Uq44Jsfv/vI6Fyne2KXPXcmU7cIUb/wHs/91etdSzXJeqCK2ZRydYcIW12WAm4PQ1C+AO3aPi+8iWCDhWXh0a+v9/5WqdAef69jZY/oFHXM6/V/P+kZS7v+4li8U+QNgpfwctHsRw=
Received: from BN9P222CA0025.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::30)
 by MN2PR12MB4078.namprd12.prod.outlook.com (2603:10b6:208:1de::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:48:10 +0000
Received: from BN3PEPF00022BBF.namprd04.prod.outlook.com
 (2603:10b6:408:10c:cafe::35) by BN9P222CA0025.outlook.office365.com
 (2603:10b6:408:10c::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:48:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BBF.mail.protection.outlook.com (10.167.248.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:48:10 +0000
Received: from pyuan-Chachani-VN.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 23:48:08 -0600
From: Perry Yuan <perry.yuan@amd.com>
To: <Christian.Koenig@amd.com>, <natalie.vock@gmx.de>,
 <dri-devel@lists.freedesktop.org>, <Alexander.Deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, <Yifan1.Zhang@amd.com>,
 <perry.yuan@amd.com>
Subject: [PATCH v2] drm/ttm: Narrow the eviction lock scope when adding move
 fences
Date: Mon, 7 Dec 2026 13:47:54 +0800
Message-ID: <20261207054754.3372883-1-perry.yuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBF:EE_|MN2PR12MB4078:EE_
X-MS-Office365-Filtering-Correlation-Id: 82574a52-ad22-43ae-a8c8-08df5425ad35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|11063799006|261009223027099003|261009221227099003|18002099003|10067099003|56012099006|261102123227099003|261102130727099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: ySk2Fchw2cSuGnXJj2b2FV9t/2MGSyDLP/R46DJJjkJ0Kgk98bgbulLowwbgSDSvUV8vBh56P3zvT4fLKfE7lqtClz987gPcL0ebkS36MkMEpbhMELRnjotE9lxmhMom4k2Yf47MVCzR6wonCgk79d0Ks7uTctKoYWwd3MinHe/ZtJI/blYUSNTs1ZrDyXMQUGfpdBaeBzw2+EwfgvKkNIWiq2n2r8smvDOp1QfWCgyDSGEkzJV71APmEkH+f03z2uCI146LmtJiUeqxVsdlqBR1qH95se5DQUqEQ/0MvUBukFm42KFF3LtVk3+3siwHORlVgdCK4Q9Q87AeyRZnrRFhOPltCsZBPpJQ68Tm4mnrgmrGBvqnsSN9bpwlrrVVwPhhM2Xymoul5/nB+k9ORj9gFLq6gy6gfiNHg00tvISP2KWAlHx4QXLJ7Bz1qgc2s4bwGMBGv3v5kFmntt28O4K+ui1vwYBoUInMEWQYojlDMbEjDVItchKxUFyoUF/4IkhggTGKkkXJp6tuSff0x9LFMl0M4aURIzbwHMJ2qO0anHo3jOeSgXO1XmvSZp3Vyt8Sd8DoFcq36Z/PSy1hotHj/r57I/IDhy2qBVpdj/2nU88BRhTy7phQ4otA5qqcWABSOdrmQwEecS/C7Xveo8rgyk9sP8hryeaC02QGZXBB5fGMTU2MbtcKrz6d21jiu1ExIDcu0U+IfY48f/MxZw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pHguM53034oPw4MmLdFjUUL4Q8OY5E/MvZPvtfS8Kj6z5C8FeniDShCyneS9JtxxBEc+LBmZGGaxUNWrUO+djetBIoQUA4Qm9EIIvSs9DCwWRaQ/owfTo90fSSqds5PvYRkiwfPEMo3znz0xF7XenNoHFbk/7WvoT1ZLgO3sNEF5/Ba0REue4ljIspbZWERNlzfHmUvHeNrjTdoOXNivTC/SD/kh8xbK6OMIg8EggGkhkiZlF+MmxxWe1ziU66V4iSR3/SnqIEEHSAT5nDxXql2dF372RW1zZq5jCSZEYnbLH9Qwx9bIdMd96Dp62XTv1L1z72Mio4kPLUL359URCK/wR4fJZXQaR52L+Ld6bmlpF8fuXvO7Tz4Q6Axl6KQwrzQGFgvOzl01zFfn92PtcdauEE+ElF2Tn3rLM7SPSyypfU3FYPXj0AwDUaapm/VC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:48:10.5969 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82574a52-ad22-43ae-a8c8-08df5425ad35
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4078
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

The resource manager's eviction_lock protects its eviction_fences array.
Since commit ddf055b80a54 ("drm/ttm: rework pipelined eviction fence
handling"), ttm_bo_add_pipelined_eviction_fences() also holds
eviction_lock while dma_resv_add_fence() scans the BO's reservation list
for an entry to replace. That list is protected by the reservation lock,
not by the manager lock.

v2:
- drop the dma_fence_is_signaled() skip to avoid hiding bugs (Christian)

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 drivers/gpu/drm/ttm/ttm_bo.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
index ef56c18ded1b..a4607bd7ee8c 100644
--- a/drivers/gpu/drm/ttm/ttm_bo.c
+++ b/drivers/gpu/drm/ttm/ttm_bo.c
@@ -909,15 +909,16 @@ void ttm_bo_unpin(struct ttm_buffer_object *bo)
 EXPORT_SYMBOL(ttm_bo_unpin);
 
 /*
- * Add the pipelined eviction fencesto the BO as kernel dependency and reserve new
- * fence slots.
+ * Add the pipelined eviction fences to the BO as kernel dependencies and
+ * reserve new fence slots.
  */
 static int ttm_bo_add_pipelined_eviction_fences(struct ttm_buffer_object *bo,
 						struct ttm_resource_manager *man,
 						bool no_wait_gpu)
 {
+	struct dma_fence *fences[TTM_NUM_MOVE_FENCES];
 	struct dma_fence *fence;
-	int i;
+	int i, count = 0;
 
 	spin_lock(&man->eviction_lock);
 	for (i = 0; i < TTM_NUM_MOVE_FENCES; i++) {
@@ -931,11 +932,17 @@ static int ttm_bo_add_pipelined_eviction_fences(struct ttm_buffer_object *bo,
 				return -EBUSY;
 			}
 		} else {
-			dma_resv_add_fence(bo->base.resv, fence, DMA_RESV_USAGE_KERNEL);
+			/* The manager may replace this fence once we drop the lock. */
+			fences[count++] = dma_fence_get(fence);
 		}
 	}
 	spin_unlock(&man->eviction_lock);
 
+	for (i = 0; i < count; i++) {
+		dma_resv_add_fence(bo->base.resv, fences[i], DMA_RESV_USAGE_KERNEL);
+		dma_fence_put(fences[i]);
+	}
+
 	/* TODO: this call should be removed. */
 	return dma_resv_reserve_fences(bo->base.resv, 1);
 }
-- 
2.34.1

