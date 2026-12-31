Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C88606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LQL9TNfV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6F7110F2A4;
	Thu, 31 Dec 2026 07:14:38 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012039.outbound.protection.outlook.com [52.101.43.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66E4A10F2A4
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RQT9w5VfbhIDaH8Vt6P8pAiLXojJPyRVzaDViazn2K4coJGVhHVTPqG4uxvzZIrc1YeZPxw6D8GFkesnRRWjm46cP5IV03BvCyPvtH3YxxCaqKY3cX/P/VAgqwAJIovRG4XO3w1+s11Z70vAYFgVPMdc/lSugWgBo2g0GT1LreFqpQekBr3EA0SNyWhOQHew+AXD7unj5P7RwZVibanXjAQzSBGuX2xA6tY6UN4hOp9b8F7aTCTufJdstwI6erVQAwAAN1Xw5glyPFpFiZYlpkDJE01Yu9D9jVmCuYyh1JlbAtt6fnG8rxppSIFMGJ1s/prnbzgue1up+aBAmcibjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b0QYmwb9coQVMh8olHOyTVlSQs6JwUs5Z/Opz8aipRI=;
 b=lbp1E8ZzqRYrmzg7xI0W+DrsQvlRQlf18R3JFlp+hpBuZvnYG9w3Ppu/ZsyotboNQrtECjdmnXvDJQy7sZzyMuPCEbRosL1ucR8ytLy3ATklzcFmLBpIbBKuLE7D5xGQ3b52CmLRcum87WFnTReOepG7bFU0y18riy5jWvF6vXKrQjovkqmFBvTjtDnlvjmepzdMX4+/XZVXMveGm7HgSRfDexdAJlcw3jaBrCf7u+mCaL6EDmZpuCDOqareaT6OdLF9HYjmHZ3SQznjGUbaHaapUKsjwr62eHs9XkltaSXQBpltVO+0v6FatQCoHMSKqKUL52eUOURkAXPcfqGaSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b0QYmwb9coQVMh8olHOyTVlSQs6JwUs5Z/Opz8aipRI=;
 b=LQL9TNfVOfbY4IvQi6vewd2YbIIoubIYLouUHG87f2ufnRto76QegbCK/1Nv++qYaRkRcHsjtb6iw2CIKdkZlJKdQ/3CNnDqEGsNW3DUcwwSnfc7q9MoiLm4US6HDrJ8dGWsnsV9iyDormDuvnjIyUvndLPEMMEePpH8oI/bu8c=
Received: from PH8PR02CA0038.namprd02.prod.outlook.com (2603:10b6:510:2da::10)
 by CY8PR12MB7586.namprd12.prod.outlook.com (2603:10b6:930:99::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 07:14:20 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::17) by PH8PR02CA0038.outlook.office365.com
 (2603:10b6:510:2da::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:19 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:17 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 23/46] drm/amd/ras: wake the RAS process thread periodically
Date: Thu, 31 Dec 2026 15:10:59 +0800
Message-ID: <20261231071122.3105806-23-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|CY8PR12MB7586:EE_
X-MS-Office365-Filtering-Correlation-Id: 89a44c4d-14b9-48fa-9413-08df670db033
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|36860700016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|56012099006|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: 6Krr89eqP2waRjdXAD7eMzJCh27P1Giij8VRGio3cx+Q9irvcKtxwfjaOgnCsVv8Up+x4jtodnwkIyqIzUR1ucvHCWMv7jHh6I+WXHgtnhCr8eIpIaXfaGyVhQbxXSvdBOETOmTqi6/832291wUZb7iMDfns5BL8L+p6FcH2ZxWeTKMPMMbehmJXxUKwWIP585t+R7QffziZr79B4vWr4u/b9p66Jy/AZHCMJ5XivSxmvkifeupwjJoPa4UAq+6WiZk9XVorMfpgUnxBAW63Fvn6fMl0K3YRt8WdCFW4p6lo/yhAVuy6fPgLCPHBc/zfPRYPqPLyH+ETR69tu4zu0tXk90J8ZqUSRns191NWH4qCDs+RSCnPLPkz9Q/3HdQRNErAx0clae3dMgiMgEhrnS4vBmFTQjwlarbyDhYqqsijwQoMWugF6UrQozFwS4vSP+HD15htEkDxjiOIjnUsXpBaRIwuYcXZ1IvNFAsjmdk5e9Xc+LQsCViJZ7wgfzyeNlroeHxoIdg3mwkPXaCYWJHrcF3jwXQoTVRwLlAjbdpVz2ZrfxD/HotcJYR7S+crn4oX0iVgfnFt8Oz2x91jeHOylOefmo3HJmkeRvIic8h+RMHlf7MUL6Zl+mziif9vorGDQ358fL6BKLRI7UAr0PpunyKNWel4C1et6jxCfnCk7ZvFf5N+7sTyvu5+RQjHTVCcFlOQdP+VF2Pw/TsJsQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AGyCb95wAMEI8gjcWdMbw083yQ+hafXMKwslEViz9h6xclYxYBx8kcvwmjIIseE+BYq3fyIjhsm5Gjh+OVfYsuGJpmkeZB7+HZjn9mj2KWynhWkV383ucuTsy/b1u7HapSlkgzo092368h3yzn3byT7TJP/JGSfKizSwXnlIv4uQi6+zBmgB3bBrQFT3xnBV3JGhewamqYe9KmX2G8v+zTXoovP2/rTcMBCNCQF3zpO41CLnoYdWhmeVqFkAOXpsu+AY/alPkLl1jjtgBLWP78ZW+5IFd1hcxm0V69aPEanMQIvFw+fh8fbEVgcUVriuS6mqReCbqU80x1ZUoB/LRQy6SL0hLGxFY1dp5UwcRtGRUTuHem0WC9AaUcpiVTgSlG4OVlEyWF9YkeiuptFMd5A8KnPHXPY1L0AAmstkrlzcjYjJaGGN5iTcuOTiBn8Y
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:19.7644 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 89a44c4d-14b9-48fa-9413-08df670db033
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7586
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

With a PMFW-managed EEPROM, new bad page records are only picked up
when the RAS process thread runs. Wake the thread every 300ms on all
parts instead of only on RAS events, so records added by PMFW are
reserved without relying on the bad page interrupt.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_process.c | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_process.c b/drivers/gpu/drm/amd/ras/core/ras_process.c
index bb98ab80112d..430f3bbd8ea6 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_process.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_process.c
@@ -242,22 +242,11 @@ static int thread_wait_condition(void *param)
 		atomic_read(&ras_proc->ras_interrupt_req));
 }
 
-static long ras_process_wait_timeout(struct ras_core_context *ras_core)
-{
-	u32 mp1_ip_version = 0;
-
-	if (!ras_core_get_ip_version(ras_core, RAS_UNIT_ID_MP1, &mp1_ip_version) &&
-	    mp1_ip_version == IP_VERSION(15, 0, 8))
-		return MAX_SCHEDULE_TIMEOUT;
-
-	return msecs_to_jiffies(RAS_POLLING_ECC_TIMEOUT);
-}
-
 static int ras_process_thread(void *context)
 {
 	struct ras_core_context *ras_core = (struct ras_core_context *)context;
 	struct ras_process *ras_proc = &ras_core->ras_proc;
-	long timeout = ras_process_wait_timeout(ras_core);
+	long timeout = msecs_to_jiffies(RAS_POLLING_ECC_TIMEOUT);
 	bool rma = false;
 	int ret;
 
-- 
2.43.0

