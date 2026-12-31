Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3A8606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HL9rzn3D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C16CA10F2B1;
	Thu, 31 Dec 2026 07:14:43 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010071.outbound.protection.outlook.com [52.101.56.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F4B410F2C8
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LYjh/45YMXLuyvRsXho+rSLUjejnSF3oPg3iL9S+2QYKls/7vc2ZcJkFed4m9fEQ1HqqLgcDUpzVydyBbINt0yD9RFSQcBV9H4rOtVgBSvf22RIDXmItZ4TfDsq54mzMoo2mzk6V3GaAvMK3z2vSAu8u6oV/qbCl5eCiwaFMkNkX0csweMc3FRysHZY6rB+he31NQd98wZAy/DWXeClFQYKexyV6nV/5OOH22vuJLQTFKC/YxFxCuo+ehfDFCo9EyInLY7Pb8YlwWHZsgafiuQZ6K/iRgolhAWGKy5PkA/r90M9W4OVQmP1FUYDYaHwOrNsbWKq5rDJ173skid/yQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IkW1guZDubLmKXWepPgfehz7hoFyg3ZOY1lHP2Pe/iM=;
 b=aKUJhywunnDe5/7FHcFttyx0AhvhThwsn/ltR3CTCxqTYit50ufezA3lruLJVTSRAjnLO2o+9Cksvr4NjC80xPhKYnAvXYgPGQ4Lj8DVB3C1JaQCYYeTTOMKc2xFPKjI1Oa5/hi7Lt1sUPtrYT8dzu1JIPWfcCQRIjbSr3313iJhaiHGHMKZN8iN5JUcPQSJWItypfZxGs/1WppSLzhkeH1yc1aIoorH6gs7KGFA49vebnFNuVcEekVyFhK6wlbVPVFALP0MNvsjN2Jahe9Uug93GreJHIa2zfM4XIgeuSqyjCpnz62N9hIz85pyEcAf7dEMvg0WnclwfvM30BVmZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IkW1guZDubLmKXWepPgfehz7hoFyg3ZOY1lHP2Pe/iM=;
 b=HL9rzn3Dnq7iIMYfyvvTg9yndA+QxX0lKFOmXuNLzwCs2r391ewH1w3+NF2J03+YSLUgFQUm3lSewZ2PkWSuoqcYiwN3DdJAK4NZblmMWL5K2oWgnt5FaHAPXkOizoGbeOX0NmiY71lqVPttOzmz6k/8JcmFqviYcJYehdjZhqM=
Received: from PH7PR02CA0023.namprd02.prod.outlook.com (2603:10b6:510:33d::30)
 by CY8PR12MB8409.namprd12.prod.outlook.com (2603:10b6:930:7f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:31 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:510:33d:cafe::3d) by PH7PR02CA0023.outlook.office365.com
 (2603:10b6:510:33d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B4.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 07:14:30 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:27 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 28/46] drm/amd/ras: kick page retirement for new PMFW EEPROM
 records
Date: Thu, 31 Dec 2026 15:11:04 +0800
Message-ID: <20261231071122.3105806-28-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|CY8PR12MB8409:EE_
X-MS-Office365-Filtering-Correlation-Id: 323bdaca-dd6e-44aa-5f5b-08df670db686
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|261022075727099003|10067099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: g53STIkRzNfdqpi0FK00E0UR3ULwDiI3/34pT1quOTqX1IEumCUvvQhnD/3pPZrHQ1W66CFBBdmL3uUIdN5ktu9Hom7fyMnh4cMYpxVLw1ZbjXz/x2DbnQRCtsWf8wLA+9qGekGn3ujrr2nfB0tM6JbgAZ7njdBKqs0IJ2wsTpkorhlVWeRApDZ03baaLlr38R2dfl/efxlSWF1dNKZqOiuBYX3ehq9sVehnOpT5Wsq4UfrCnHvnx3zhIqyU5E5Taz2bYZ2Bi8oEh9Dc/Ne88MyN38N4Z33zXeDxWXElrClVKkPJ+O/X/JEa/JooB6zdN0SmhcaLyTGNQNIE8C6alzbaRuX6TTEN9vNptjMa5ZxWAZ80PBb3hae9R2+8G8yCp+OZsuBzwTs+nWVQEPUqQTYWEPJ8i0mkspJEYlmJqDpWksTZ7pHNzhbIfY/swKul4VZCO9fo3R1Jsjc9p1CgSuFpqnNfNxwKYY7Gdkeo7JojlGz4ebwQBZmDzIqM20rCwLxPWAjJob6Ebi0hnugbJxsny+eCiTJ4FuWVOhS1i/sK7LixAM9p+Y3r7SfeB0+9YMAoHESyYD8s4IVznSV5bbJuX4unlTxJWer73UV2PRkyUiIQepRNAOtPk//fIwlYWrUb8YrR7Ad6C5dA+rwWp2yvF5qGw/XzPpj7O3b6/n/LbRoIcRGAr2wFw89Z3zJrBLexkyj9PXNlSlfrBFXN9A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(261022075727099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mRJ0FQyyXr9VW2gKIdXXcdPtQIMt7Ttmb05+DFn+JGeWWPlBBUWgW7tZOlj/J3w1BoVaNV3xPQsBlwuyMNitK4bHgbS5UpFu2guJuowseR1OP1DR6nSUXYYDHtWw+EayvpclcTCKmCwNIpABDhHKDKr9ZOhVTrW1jMBzJ3nEykqeOwczuNFgMOxPM6gZ1EEiFzXoz2h+jkyifMCHTPWNO4628ijAn0HY1yPhObwNHOcCkkmbXZcl9G6enQw2u2Gaxp+fv3s4gPdq9Euxq5aECosXqyHOFQ0VzUn3mlMw6/QBBZzKr5piFnaTMna7UuqnCT1cLEdUsO+vRb7fmac40cQcKukEkrWwb9XVqXXiSXNlGC5mfjxaBIxut9+k8gYrgF3y2rQM1gcrFfPG4fsK3yIkrdv/KczHRZoNbsYrwsz5tIYdqgRFz6P0vbIDOxzY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:30.3090 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 323bdaca-dd6e-44aa-5f5b-08df670db686
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8409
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

From: Xiang Liu <xiang.liu@amd.com>

When new bad page records are read back from the PMFW-managed EEPROM,
notify the bad page event so the retire page work runs for them, the
same as for bad pages found from ACA banks.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 5f89cd595128..f57af921ca93 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1542,5 +1542,9 @@ int ras_umc_dump_fw_records(struct ras_core_context *ras_core)
 
 	ras_umc_check_fw_record_count(ras_core);
 
+	if (new_count)
+		ras_core_event_notify(ras_core,
+				      RAS_EVENT_ID__BAD_PAGE_DETECTED, NULL);
+
 	return new_count;
 }
-- 
2.43.0

