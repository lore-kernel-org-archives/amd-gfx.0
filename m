Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D888606A684
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OwZHAqGR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D468A10F2B4;
	Thu, 31 Dec 2026 07:14:43 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012042.outbound.protection.outlook.com
 [40.107.200.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B85FE10F277
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n4xHuRL/UOxWxKU1WBFvJwRqDYGxD3sn1R+p288wDQU7GiSo63mdbqPw9nd0/W44T8xLRWFpcF9CA2whk/HB8WDk/jNzGQa7dBBZdA/Y7gOmDZh1+t3Hay07TBpefEnvScU6LdF6q7PqMpDrNhBvM638x7JxPgh0I0ZdhOKfgsOpVGtX8pwC2ibZgHmZ+LHAmnQg5zaqsXX4Ntv50IpQeuMmsUDA/AWI5uf7E5wDdolyEQNXB+L1ZxUfxOC2yhaaof9L5cEYAhKbZcww2gL1VP0dMUTT2HUFY6qzu5j/VVWtSffpF9arXEQO8dPmICEBeLF9LGRGxe1o+xcj3SErEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p7zxdfgzBPb8G+L0khLPA38JadgGq7gU1O15SzXJMAw=;
 b=fsfl9gBYwRCFx5LnsFIR+osgpK5WG+e0ZvYItzg3CPe2bM7CWiosEhJh6nKs40m2ghbq8l5sZyR7NzFZNMtfhBK30WZ+Z4vdzi2H+93/lPNeb3BAyAKxmAws7o2ywJI0vo2XjaNP8hBeQ0oD/Ruf5FnbwV6SDR17+nDx7LQp9HcaMhi+u1kOEvhGRh8lCPT64Nc5wGiV3mTdlf56hK46U5wd0an65LVEoEJDZPG0PsSXS5zZOKuBQ6IqvsLhPfb3nUWv6FUs8T3iCixpAa6TN0aJcxV489jxyzzIwj21/Ma7nILJZFCjo2esGm7TdMdHeS9mQTJFuev2ENNRK8944Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p7zxdfgzBPb8G+L0khLPA38JadgGq7gU1O15SzXJMAw=;
 b=OwZHAqGRB4UB/Jx5ZyJg0gO9f9epvUlMifaMhqRCuGKyEjZ7hQiaVxqSacNeQr3hdxqlfHsdPld9E4gZ7ObpSBsmIjUR7gcZQyVdhQb5eJgLMj7DlCOzLG3qLv2Xay7soO+4v1WEfkOL85GOQn7kTFmJxQgBSROvuiSkGvO/2Oc=
Received: from PH8PR02CA0041.namprd02.prod.outlook.com (2603:10b6:510:2da::23)
 by CH2PR12MB4165.namprd12.prod.outlook.com (2603:10b6:610:a4::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:17 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::38) by PH8PR02CA0041.outlook.office365.com
 (2603:10b6:510:2da::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Thu,
 31 Dec 2026 07:14:17 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:17 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:14 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 22/46] drm/amd/ras: log the bad page record count
Date: Thu, 31 Dec 2026 15:10:58 +0800
Message-ID: <20261231071122.3105806-22-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|CH2PR12MB4165:EE_
X-MS-Office365-Filtering-Correlation-Id: 41ede4d0-bb70-47d1-ae54-08df670daeec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261102123227099003|261022075727099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Yu7TRnKAicCUD4pQn38Rc923apVXIAVzMu99PgWK/m9O1YSNCo1jtXljAFwWAMCB3LxfL+g8Ev7tlUTA8+u2cUfgb3KEPefyO1FonhRAuAt0ZQ+wYbfrSL48kHdTWnDRqR+tNK8v1znisBO7CV9x2j2lf7+5FMP+5P2CMYoEGHTWfxXibXrPBKSAAwqXjQIVhgQ/jOidQHNXEQM5yH0jXrbN4Rsr4ledNHOXENDRY/5JEfcAQJMoQwxMyXPczC/Xa+LF/UfnFYTuiYGv7h4dNgqQDb2D0+8HDViiy4xp3ya1BDeitgOl/6vD04cjB9H+VL4sIz18SqSGwIRhovC77ELe35+75gM76R9oU/a/nmfd+YbjdA8e8ujBm3TUB9K0QXDfoA9PrvzRA1jnwaCGK+TYLpJwKdA7b4KlsPx4bJL0uR9Js2kric3R/TWr0KanSW5YySoOG49yWGCuREpvQhw81TNrAnKCO9b9Lzn84NSI/WQbTzI0lqdMW3ICpTjIGDoH5KL02ZcK/AYG9RbBWh3tcUkwgphrDbnDzQN1Q/IjEsMRH7i6MVlqx+n4Ezw2Q9IFe88XSSxJZoqdl5H+Yn/9YQwt6brGjnz1HzRNfwUPB6i9phPbldzKeNz5B21w3iQ0ElA1maLwRywYRj2njxqRsFKTfWvPgjwTu4Eb22I9NE7EUO26eH/NcBTFtWEUfW32mUVInH5yyJLovebwuQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: R0zLmkRmydPqVe6u/+s/dqh38sNbdtMuuwtAx+/ih+eEcWkU0bGA95tYkWwglGbwgmJGC1TapzwxYu15QLNvDY7BFCIH8Ow/vFpdfqVjqXy+50FxjV8GYFXiMkst83/ltLPQvETMl1k0rX+zP0V+uLNR/uKJKCJHFGPZRh5jtcbvlAyQSQmLGa1mOS33o/bQCG9TudMLhIArvil5yiae9pdA9YE9mLYcZ3UeTSZV7KTzxK7aHkUw6qfRxx6Jeuq0LOzVLJR+nAPnJRfJHKH82LGnpUxmqnT7s1YUlSVaCP8ebuhUD20hRrFs6svOu64bHPH/eU1g6qIb3cfZI76sN1mi2Zg3m1O/CUnxl5HSoiqur/9q51/73DzihYEOrbe7ATEcwwcEFY/jYRdVQu/1uuz9DtkKZ4dd32eYST5+yXkxxba39/q4VL+HqQdnsz/B
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:17.6200 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 41ede4d0-bb70-47d1-ae54-08df670daeec
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4165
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

Print the total number of bad page records and retired pages after
new records are added, so the current state is visible in the log
right after the per-page address dump.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 1dd93d956600..5f89cd595128 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1070,6 +1070,9 @@ int ras_umc_add_bad_pages(struct ras_core_context *ras_core,
 	*valid_sz = c;
 
 	if (c) {
+		RAS_DEV_INFO(ras_core->dev, "RAS records:%d, bad pages:%d\n",
+			     ras_umc->umc_err_data.rom_data.count,
+			     ras_umc->umc_err_data.ram_data.count);
 		ras_eeprom_mgr_check_and_report_status(ras_core, true);
 		if (!ras_core_in_early_init(ras_core))
 			ras_umc_report_badpage_info(ras_core);
-- 
2.43.0

