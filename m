Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B855606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZzOtFiX5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CBC810F2C6;
	Thu, 31 Dec 2026 07:15:06 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011024.outbound.protection.outlook.com [52.101.62.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9D3910F2BD
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l9kpHt4+KjN9K5oT1D05xXQgX778Bf5mIRjhJlW+NPiIFTqwq2GSjR9bQnoTQ4t0agSOgZCXseLDXe6F7RqEfHFF4ma0HEkE+Dj7R6oEvSgdkqL0JSbTraN5HqBE9oLWPMweDLMgZMPYWY/m6K8hJ5WLf7LdAFHj6zbyxGNysHfayxYHTPTiEjlVey9makqPd+AtE+3vgDcNS3SoN2JNaF5qqCc0gDAaXO5iPYZNBg+G6JWmYpO0xtLt5UdKml5sRR49uCnFo0iZ6drAcKj/y6sc1eTd+/Ip1MCmTGfxz6tN07BuAp4RDuDiLA+Bnmllxu4gMzeetDISDhhqe1a25A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nKfmPUb/SApwrjTizavBJbwaFR1BXDfdhkiZy8hFUsg=;
 b=ZImJf/DoCp59t3SbkryZg5/Vm4buqtwNNqD21qtQR6oCQF6uNwoBD68kt7NSEtHp4bh3YYHebavpp/8svy7RhCKbI62DV9wzOzk0UO9/eILr5rQI3fJvKf0MJZdShCGfCLlby96EgR+HhVzw2VuY6v4IyE8heDn9uPTMTJTcsn1sN6nd8Gdf3RzhbC94y3kv3oSYQYPOBC6eCgDX4M2IqWtgwiZY2tNiJSwQREa4DJb6lN0ttFjO80P49G/dYlr+QNmp3NF/KY++WCNMzsKIgSibtaGinba34ICrjzpSqneYOSdadhUhJ+TyDp0yzXXTBtPOxoW8oigFS/i+v43bfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nKfmPUb/SApwrjTizavBJbwaFR1BXDfdhkiZy8hFUsg=;
 b=ZzOtFiX5xgiPmEmko2Y5+c2JJvSY8jN0lxd4B84BA0J3ek0BR5GC4M0SpYSF8G3qn2j3oWE1o/IOkZVMnVFzS0ipDUkZY37cblvFSWT3U18YA1DqEY3cPG8w8JTtdy/ZJm7S7Kn31fYgSdtcAs/7i/UQQfBi5eOg5jf2HGrY+Ak=
Received: from BY3PR03CA0004.namprd03.prod.outlook.com (2603:10b6:a03:39a::9)
 by IA1PR12MB7495.namprd12.prod.outlook.com (2603:10b6:208:419::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:51 +0000
Received: from SJ1PEPF000037BA.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::4c) by BY3PR03CA0004.outlook.office365.com
 (2603:10b6:a03:39a::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Thu, 31
 Dec 2026 07:14:51 +0000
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
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 07:14:51 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:48 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, YiPeng Chai <YiPeng.Chai@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 38/46] drm/amd/ras: Fix false duplicate warning for new PMFW
 EEPROM records
Date: Thu, 31 Dec 2026 15:11:14 +0800
Message-ID: <20261231071122.3105806-38-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BA:EE_|IA1PR12MB7495:EE_
X-MS-Office365-Filtering-Correlation-Id: b4ff8d59-7453-4538-6a76-08df670dc2f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|260925022911599003|261028144727099003|260925021911599003|260925021311599003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 9laYOAwfYduGVKbx2vnsRR2NmuroGYan+UcE9ERrVeYSPJeoQZQSN4701W7teU4JwtoqAPbRxx6Yg+f5GujUfl57JUDuoVqaNziD79JzNmWVKxHhvPmlpFNinPfRtI5jQLJe43433iRIcpHa3BFcqxGtw9cpG6xjCdg853G+PScP5TDHeG6UbBrQi1YUAkG1QeKLe4O3M9dLPEnHpt3F7kts0KzYzoL3N8+qejq9SK4CeqKn4kjlRLLJn2KXfsyw3LmtMp85Iprsi01Zo6PGCyFBgxXXawpcytNpSQey8DZYVeb6HlVLzQrKnzevDG+4MijywFUmO5VP4r19kgwtzNS7wdzy0gsJg4Z+8tQd/girf5MFtDOOkdYOZn+QmFV8FxOD5wIZ37fQ/Xj2jLw0zU8RZ3CAsn750oBC0WavX04aKAVU6fQqVCv6V3sj+WNaa+MjJggQz3P+9vKkYJ1sBIa1TyGRJH0OtRk8btG4kuSSjSAq8AVgJJZWzgkkRSgezHI58UPYO+8r2aW8SyeLYaDrKhAVM19gtgO+gEORlOL4Y+S154jf+CUeBMQIWEN5eBCbsY207YVuC9N4L1lYMpo50Kc/T1MUX/JPrwrIl76GCGeETHywHEfpZ5Pb2lfA5pCWH0of1An/jA6TXXSUOpbTuccC+mggheNngn2B8eGTzpsAjlD04yV6L4XGUs1VHyRt73Q/ejMv0dPJ+RVjrg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(260925022911599003)(261028144727099003)(260925021911599003)(260925021311599003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: f9/PI8Oc/gg3gu4GVINrAyl/EGvHKVW2czvUhP8LdIRYnGBQRX+URw8LS9fWTdWeBFrwqtiErP6Jxa5nJ9jMy+iW+y/8I9VSiG8nS6OnVn6k/JMHmUQavOPttLG0fkwIhu/KIHEyBPZdA8GevyDlsPeW9+rmaS5dqRZDc0HUkZXMVfMWQzWmJJddT9KNV25ZHiCa2pKU1lKC2Qt5YAavJuY9+gj88GQ+rTrtclJSxMGaCxG3Xd+1d+6S3N9EDc7rEMKcDN9G8eZrp7vvWEhseSet+qXtS6XKrM4lNCWffpTxtNROtU97SxynngCem9Ut5srphUuPjQabB+MqKxW+glsWW8C6lTlRED2gMBbpNlewj66A5ycEUVexXyPcd8XI4/UKfNEJD/CbXWPW6ckWaO/HJgN2L7Q6GGcpqepWvfwi51luipzIGriTcxxsotLs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:51.1550 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4ff8d59-7453-4538-6a76-08df670dc2f2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7495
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

ras_umc_dump_fw_records() reads the new PMFW EEPROM records and adds
them to rom_data, then calls ras_umc_check_fw_record_count(). That
check compares eeprom_loaded_count with rom_data.saved_count, but
saved_count only advances later in ras_umc_save_bad_pages(). The new
records are still unsaved at this point, so the check warns that the
PMFW EEPROM has duplicate records even when every record is unique.

Drop the count check from this path and warn for each new record that
adds no bad page instead. The check after the initial load is kept,
since saved_count is updated before it runs there.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 9726240465f5..7ddf335803b7 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1571,12 +1571,14 @@ int ras_umc_dump_fw_records(struct ras_core_context *ras_core)
 		*fw_count = i + 1;
 		c = 0;
 		ret = ras_umc_add_bad_pages(ras_core, &rec, 1, &c);
-		if (!ret)
+		if (!ret) {
 			new_count += c;
+			if (!c)
+				RAS_DEV_WARN(ras_core->dev,
+					"PMFW EEPROM record %d is a duplicate\n", i);
+		}
 	}
 
-	ras_umc_check_fw_record_count(ras_core);
-
 	if (new_count)
 		ras_core_event_notify(ras_core,
 				      RAS_EVENT_ID__BAD_PAGE_DETECTED, NULL);
-- 
2.43.0

