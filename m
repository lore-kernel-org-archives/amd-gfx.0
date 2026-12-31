Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B46A606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VFdiIRwR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08FCF10F26F;
	Thu, 31 Dec 2026 07:13:49 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012031.outbound.protection.outlook.com [52.101.48.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1B8F10F26D
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:13:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U7h/6ALxi9O07LQblkD290ip4YUppl8EW41kZc51XZXw3/XIjvGIGOpyxYHvRSHVE/AnJ+G0V++exXGFJa/icy7CQ8zeb3oa0S6oYgxkenGSX2IPFSUTOU6O0NTJGt1lDeTQxyNNrtdUApQzNuD2LZUpwsR6SX1KoFJT+zp7tdReoPmr1Z9q94REYH8gM5PxjyOdG248y+zcUW88cUvY1A6dHy5L/5qDGJv8vszun4PVoxY5FnLWwlLub3lMkmUAHccTHFXSZZfgX0JzBtYGR71XVghcgb5LdNYNOd9qT9/ZHfuuaHAvGz1O/3kxu0A2ri7DHDW21Xn2cZO7EEXKEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FR5E9GlJf8c/0a+9VcAULi7TM5hwsIMRSMrVzN//Xic=;
 b=UXUFTyM4x362Oc5e0N998rbkfoqO05pAYr1bfS6qa1UcyPRcDNx2BACndGHFvA9apwhNbJsuudNk/qe/6wyg2sKsUM6w7Q66pRjuIMcwpv0ArNGikYUiBBKBLEZDrdqj48mknJ2BrUjNheV2UXlb2W+5ooTj1MEK+Dj4zzaloLCU+ywggaDckrI1ZJM9Q+3kY9hYvZCiaYo6c+wHV3MrefjJeUACOWuOEcVJz9hUPtKOlEcpD0C1znJzpMN5n7GRoz0JeQy98lywpElS3titNhtY2APgXWT4yXsbo3uCaUMlix5XLPmlesRo29M76pLUfNJAw8XIgWyu2q98y/O//Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FR5E9GlJf8c/0a+9VcAULi7TM5hwsIMRSMrVzN//Xic=;
 b=VFdiIRwRz+2FMUaO8P894iAuqkZSsRCCsYe+q4jTPlxaCQdhM2zlPMxbvw+/szBuoKmpfyA3w0xa4AJAnvXWX3q5y8E+YdYSrmLypS4PCCOVQEt261YL/aDm3MAwKyXdiUSR5hVW2t42aUDzaDcLjKwxSLkaEzy+rXUiIu/nm2k=
Received: from BY3PR03CA0025.namprd03.prod.outlook.com (2603:10b6:a03:39a::30)
 by MN2PR12MB4143.namprd12.prod.outlook.com (2603:10b6:208:1d0::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:13:37 +0000
Received: from SJ1PEPF000037BA.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::37) by BY3PR03CA0025.outlook.office365.com
 (2603:10b6:a03:39a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 31 Dec 2026 07:13:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037BA.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 07:13:36 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:34 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 03/46] drm/amd/ras: change max_pages_per_row from 128 to 64
 for umc v15_0
Date: Thu, 31 Dec 2026 15:10:39 +0800
Message-ID: <20261231071122.3105806-3-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BA:EE_|MN2PR12MB4143:EE_
X-MS-Office365-Filtering-Correlation-Id: 66dcd6ed-0cef-4fc8-d65b-08df670d9688
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|36860700016|376014|23010399003|1800799024|11063799006|56012099006|18002099003|22082099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: uvtmWcdL/HPdOOtepPASTBKw1Xiq58Nuw22k216/5eStNtfnEozAl2vl2v3KtUr44AVVid+w+Ge3rZv1p7L5Rb7am8mMc3r7IVSBCqK+0t25UQL/ryDOml+KgeXgRFF/yU3D4W1qx2cjofbaMaTW4CXTl+SK30ACipTEl1Msx1BvthYhYzacBeexlZom5B4XXNMeMpZYa7Q785PAezs9lsHOXt0/K91yT2KoL1SRh9NreGaXsI4MKcmN6bXdSqEnZWvluRfEiZzedOSGaB80i25ZDjUDCG+Dls3iZCKraot6uxkPO4DUM5x+HTofnG1E5xMF7V2QweLiAT+sBwWnLJd4Gd4U+Ea06al/aE6W9cMWIdfQsSjLHZ2zVLW6h9H498ULr9kPOs+1Pe2+RcM2JJGIGb7N39PmIp1aaHkvnTsbSgQPzOu4j2BAfTWdjyzqMvAnVumGX7pq+FEEWJGEhVdAmOcGXnvMZ5bWPwivV2jLoakjYnToYM/YUWLBpfNYWKFjZmPRwvSN/Qe4IyQznNPumr6Ul4fX2gDTnbssA9kFxeMDOWBNASZrFMa8ua/v13aTczewPywxQpOy3i6Cjcaj+kBGVPjOD7O2B5Y5yLIvz5ntNFQGcy0s1hP6pmED7zN1vhpPQT91BnmUCS0gqNOvX+lYwtBFhv7LApFlGbdZlp40YR7ETQXKaeKNesLPFM1dffceS+3dOg1oYkPxOg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: daDzzXluPcq9mPGUEbXEsI672XXyQ4OSSRIz0YRJcAFv1ssXKf02b2p4J9jxQMj1eFjwhhNRGubsQxO4TqRfJ4glUchiu3enz5Wx0IBzMG8u1Gph6LOJftjx9ODwe0tDdSC8wmdkjPwBGkEuJDpoUwZjOsQO6WWI6iq/XtPYMPX6SgogcU/RWnIN+aTMVLH3JJZbl/FDTnynVl0c5/BkMWgoS95iD4/NGb3uTc1DMOnzwctaDMNgBKAfr68gMiMnX6/fQib0zmQLkZ63hX6JC6Xdi4zYpQohJqN3ks5gPbQQYE4Lht9RBPeLBtqoTkWY8BaTkCa5OOEb6mrXO1R00FQjLDYRfIUi9+SODPAq8gO54XdVumUXXimMAghgwyT0hggvgqxLlxctC20B8D0BXSMVxq1xr3HordonEs8q4l6E7X6o4xR4CDfhm32ONTv9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:36.6425 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 66dcd6ed-0cef-4fc8-d65b-08df670d9688
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4143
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

QUERY_ADDRESS2 drops duplicate pages in one physical row, so the
retire unit is 64 pages instead of 128.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 568995fdab1e..4667db2b46cd 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -79,7 +79,10 @@ static const struct ras_umc_ip_func *ras_umc_get_ip_func(
 		ras_umc->max_pages_per_row = 16;
 		return &ras_umc_func_v12_0;
 	case IP_VERSION(15, 0, 0):
-		ras_umc->max_pages_per_row = 128;
+		/* QUERY_ADDRESS2 drops duplicate pages in one physical
+		 * row, so the retire unit is 64 pages instead of 128.
+		 */
+		ras_umc->max_pages_per_row = 64;
 		return &ras_umc_func_v15_0;
 	case IP_VERSION(13, 1, 0):
 		ras_umc->max_pages_per_row = 128;
-- 
2.43.0

