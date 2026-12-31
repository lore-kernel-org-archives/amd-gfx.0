Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D3E606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Sp3ap0hE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FBBC10F2CE;
	Thu, 31 Dec 2026 07:15:15 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010008.outbound.protection.outlook.com
 [40.93.198.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D67C910F2B3
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=COTsJoQk/Z+c0aYAykFO6ELtSS7w3GAnTgVHDkoJQl7ithtA+vYXQmTYUESpE+mjzMtElxknT+dCABMRl2EVQ/lVVTnVmZMPuvwP9Rryxb4Du15CS3aAxX/FqjOTxCsmrh01ZsEVfIGbCbAzK23HFi8UqAqsonJxiedvtuNTe2U/q/6Az/HBHrkPrUPoC0dU+tlPb9pPFbc69V8uRs0EVZXw0OfEXCCLd8E0n5MTV174GJI/R1wR6NRIyHzoKylvrz2HktVKc7P3mdmB8KGEfQlM3I7Zsv9aLi5VYDD3QS9HkTuotvggtaF4NyWFEHfhmy2dYGApAsPMLfAp0wV08g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F62sR0Y5Md3Ix4sEO2AWZc7baVIYQU8mlO2ZnHXb+Ks=;
 b=egoQaZj1ZI460qVysOVShzNUpbQlkq4nf5+z9PN6ON5a5pXOYT0q2fV9ADvEDa6YudtHWok838ZWC5JWsZDz/xZjXiOwuaCgILlpp/CkR/sKh5MUzixqH2VxihK8By+qfwqlvOQtJVnCuKdXVFMX6GI7lq3upN1s9dgmk2WqEntxS9HHg/UGUQb93Rmxs7cWciykdlRUG3njoxjLIydagtwSs5/QSNRJpccd+TUIEeXC5QreLrMVvtSvEwkhjV/ix9fgV30I68d2Jq9buB2e63ZNQkRJjrwhquHuSs4lKgqXAqXoxWZbBgKqkoyAYzOZiH8N2hANmgLQTrqhLx65iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F62sR0Y5Md3Ix4sEO2AWZc7baVIYQU8mlO2ZnHXb+Ks=;
 b=Sp3ap0hEh7XFb4yHT3LOXTbUImI5LEAcmWMamEsSaf0sgSOt1d02Z5kwci7eqXZApVVMqeMDHUxHhjmwTW0OC5ICMBCzRqHYViG8StOe+Lbz1xQd4Y7Kz5k2Hy4F/GnwZkr6jb7B8IReo6yMQ49n01V1o10IypAb0LrCu4zbfCk=
Received: from PH7PR02CA0026.namprd02.prod.outlook.com (2603:10b6:510:33d::35)
 by SA1PR12MB6869.namprd12.prod.outlook.com (2603:10b6:806:25d::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:32 +0000
Received: from SJ1PEPF000037B4.namprd05.prod.outlook.com
 (2603:10b6:510:33d:cafe::9a) by PH7PR02CA0026.outlook.office365.com
 (2603:10b6:510:33d::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:32 +0000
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
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 07:14:32 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:29 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 29/46] drm/amd/ras: print the retired row for PMFW EEPROM
 records
Date: Thu, 31 Dec 2026 15:11:05 +0800
Message-ID: <20261231071122.3105806-29-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B4:EE_|SA1PR12MB6869:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c5b0276-850f-4fe1-604c-08df670db798
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|261223233116899003|1800799024|23010399003|11063799006|56012099006|6133799003|18002099003|22082099003|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6Dqb4uHIgqZp+EIMvh69qu5XBUM7Tas/Rjs2VLjjMhvHJ5Le3Lmm50sIQuL+W/Yf1YRSke1aV9I4fHrcoDw2bZztLqbAzRCgcB+1uCXfDowmwCQiNoHDax4RwIgFqvzv6zBzf9CbEZR3Ug2DBooEbh5wVOW7UKsg8ti54K40Sx9PvZggSw3JEPm4R/veUZMV3yPBHfdQJvE7FbUk7/p0QQqlm/rmLqvmAEh9rGK8YGDnc7LkJx1sejckyBh+viD0xhAGPtdtS1fBRLePIV6DE28dfCD5wmuG/ckICBn8690pmIiawg3iBSFSP6a2oBi6rw6mu9C3rZim+sl9F9qL/oq/OI6Jd6kjQ6NKp5Dzua4M9Tl39VnyWCEjsBe/KCKnoXn9FflGxSCYNQDF4Wo3vkBakSfXiFyhej16xGl1LiN9rBfZu0prj3ejh7ZJiQ4oy1Cs1GQtMSG4B3YI/EipVbaCNPWnta00GZUXLRf1isqUgoOOCyeRkT6uc7xE9sgk5YJktMK1krWjOYp9aeoaTCcZ0UevcP9u/E7GoHBahyBhsU/JWdt3nCkDLyXYKUSseb/1nAV8Ocq3wRtygEpIrv/UY4nTeUYxJi8wfWJP+3k+SP8UQQUfO9lpznda8r72m50aMDoerlsQ0nvA1O8ZhYSigVVJm2oHCK2YeqekLnGjYvGnO0CzWRsBfU/mDCQjAU1FYcu2DbskRX7rhQrj4A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(261223233116899003)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: o7W22rwH4Kzt8rWX0cQmTvAGk2lCpx2Un1+Ptocu8Lr0NPK8mwn24zTyKqPcYUj2uu6XqKkwgWhoz+dUU/cpmYi9oCF1lNeAQbHzMM0revT2ewJ6qirNkHouoqMo94JFg/LZkXxpegBoipDuxNgck+cgFT/NhKTeqZPDwUEVlZp4B5OR4EEEWcVd9iddeaZOTIFakYSR6cfSwfXpBupLKDh+ta5I/0kp8KPBvG+Gz9FCD6s2lKIlLQwE9MIIgSkT8Y3MbbTna8T6kOD9RFZQppYh4EDeu8aNZJEYK8ulf2lpBtYjquXVIvYWhWlup8LCrX3EB1G+yCP0UT4wh/5N6MSk4OhJ6giXyON58RKY7p5eW5daDxTtWLOI7X+eLOzZdznUx2XToL2VTth70hUo48RMkd9jyuQaQTJfqM5qzcmyUkYJ7iucHLbzJCQ3ZcHn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:32.1656 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c5b0276-850f-4fe1-604c-08df670db798
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6869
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

Records read from the PMFW-managed EEPROM do not go through the ACA
bank conversion, so the pages of the retired row are never printed.

Print them after the row is looked up on v15. Skip it during early init
to avoid dumping every saved record at boot.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index 265bbd1a221b..f978e8defe04 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -191,6 +191,10 @@ static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_co
 		record->cur_nps_pa_flip_mask = 0;
 		record->cur_nps_retired_row_pfn =
 			RAS_ADDR_TO_PFN(record->addr_out->pa_out);
+
+		if (ras_eeprom_mgr_fw_record_enabled(ras_core) &&
+		    !ras_core_in_early_init(ras_core))
+			lookup_bad_pages_in_a_row(ras_core, record->addr_out, 0);
 	}
 
 	record->cur_nps = nps;
-- 
2.43.0

