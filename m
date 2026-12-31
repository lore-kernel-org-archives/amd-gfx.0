Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7809606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HM3vdTLr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 740AC10F2CF;
	Thu, 31 Dec 2026 07:15:15 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010065.outbound.protection.outlook.com
 [40.93.198.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FD0710F2B0
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S6eGspixLlVVO990cTm4Q/rwadQbYLzC4rM7Gy4wl/f2uxJh5/0AK+6o7djx0wzAHWC1env2PLyhzo2KkjLHu6qbK7aBFmaIL84mtB5tTkNqIGafjVaqOIweWw4ZTv61Mhy8XSNmRaQ6zP9yGIEpnh7Gd6IiOXbNEapj/2ogBDkI/4vKThBA429p3S00+G22HUL2ZMbMedFKlXg/skTfkB187pr59l3iC9gktHYt+5gy0WtQgyg0JjCPC4tg373ANHOisu1ws7/UwSgeWzLzQrqxRB2SEg6FZCVsTRhr3Opq2JRPE2n1Y0AkkybgEo7kymKVYrQzPRMpwOXX3pC8Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VCmSgXSNRPV4iVNTCQ53ofb2sItq447dbAA8/Gc/9DA=;
 b=By6tpXgofotLGqaAOpr6ZY4iyYcNFayxPAYbRptaTItWrSr0CGUBLsUsn2RYiosVD0I2IwNVrC+XsjDRRvhyZ+r4jJi8wJsw9yHnTWTIPbiALTjWZSDUJgbKYX7ylliNGJ31DpbSHIEQcj+vdT3mq/7bQ5lRDo+jmWnpjY198coB3oj28+6e+BTmfUha/wUBPlMIUL3YKhOPJCvWRHJWMFoLGlLGkZxuv3+SQP/jWrhqjnxoEUzcXtYDpzHsK6PLDQxcKEFztQz0am+rszMg97mSeXviDdasmG4qDPRClWN2Fga1mDZioxgVPE3yf4RQx3jXfO3wkjAlmS8frqkKbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VCmSgXSNRPV4iVNTCQ53ofb2sItq447dbAA8/Gc/9DA=;
 b=HM3vdTLrPOnGZQM3AhW2cSCSxb2t8HzDQ7JcGU7ZAS9vB9kruXUHaMJUxFQ/GoBOFECmm4ln69JhCNP9BP+utEPaJBACxG0v6ogzhfogdefAUdcwIINiXB5PqaElsu2gtDVLStL68Av+m22LTCP3aH7Uo/zK/BBLt/bjxEcxt/A=
Received: from MW4PR04CA0267.namprd04.prod.outlook.com (2603:10b6:303:88::32)
 by LY0PR12MB727857.namprd12.prod.outlook.com (2603:10b6:408:3ba::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 07:14:47 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::64) by MW4PR04CA0267.outlook.office365.com
 (2603:10b6:303:88::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:46 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:46 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:44 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, YiPeng Chai <YiPeng.Chai@amd.com>, Tao Zhou
 <tao.zhou1@amd.com>
Subject: [PATCH 36/46] drm/amd/ras: Fix re-saving EEPROM records already stored
Date: Thu, 31 Dec 2026 15:11:12 +0800
Message-ID: <20261231071122.3105806-36-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|LY0PR12MB727857:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b6e4d12-60a3-4cb0-33d7-08df670dc064
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 6vj/f3tXYN5eCDymBO2af5KDV6puO6kUZ49WCFtKilTszc2b9PTLlX2g1qjStwL7wfw8kNPPdmUaiCFKwL7QO9X63Py11JFVfkKNvS1jkz3+H2XcF/WxZ3/NlCbfYDkoqrpthi7fSQsSVV2yUCbYOWTCWN0Be8DRMLQi3LzVBBcs7JQu5IFz2//WN1tJ/oEplTNvOikCinzyx6duj2vNy21fAgIjfzQ5Xv6nupMLR8ojvLLb9ghz3jo3FENo3LE2NxNtFgPTgXM2rYgJMjZCNwUV4pkL+QGZDvJZd9LNCz2udP8EC3PngSO15eVSTNFrmOzlI7NOhEYv10IhGoaeyYongL+4PdUEgV9xg9OrH4O0vuz6ONTA76QLTwH21GYzA/gPQqez0S2dBUmpz6wC6kp3azOY0T9xCAPZpngFTNOQ3e1daywE1g17xtbs1VlZvl3uN8AWx0nTZQLJq4zp2lJQbu+CjcT7/4GT8+SIA4OGTl9RrttddRtKAQiC9x63eu31qGDRKEkioI7OV+K+BTzWPL3jpN6cOpP8400RZOGaF1VgocUzWoTQ7CWdgixDH01eXUZW7veRCH0BwIisfsfp5i/oLK9Ez3IgVHIB6KdcUj7yGvrswDOYHmUhElT47IXCUgO2bL9YqWibrKeaGJtbG2du+V/yHc+eOJTB1lbZmCfH7nOkrco/l8KWT5X1tH3+6+zI04voWjd5IHdZbQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6Ea4DH6MnDE0Ahr043lSVk25UxDDgaSEDGwe1HRxjOPh6ZFMlbFh8DUp0KMqttDMh5EwfGcjZoOTlitJ2f4b68OhS4IqKORMfXr794ryqh+9dvr3hvvPNkgAjuX+4Mbn5Z+0M99bmPQnBpPMS7PP6nA3oyWbYT9sGtMtn4qdslZdorh9MlsFbFM+Uf1+Ekrk42bUtPPat0BpK77AfC3FpZuMKHZDwCZ9YEUZUtn5/9VA4AfPAt1u7SA08Hw0Q7TQGQtJbeEWQ5OlAuNcs0LuMs39B4qWuX+5QMJ+ekP8MUqTOHDQH/Ic3ZQcWXgNxQktIw2JOwOTOSjKJBx/FejoW8FscWR03B3rINokv8jTvDqajrFkWtNyab0b9rYmRSv02VaKAh0doG847SYq11GLHXHZQ8HgxTTECCD/w3062B9FxuN9gRazxzq/H/FoW+HS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:46.8637 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b6e4d12-60a3-4cb0-33d7-08df670dc064
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB727857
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

ras_umc_load_bad_pages() adds the records read from the EEPROM to
rom_data, but does not advance rom_data.saved_count. The next call to
ras_umc_save_bad_pages() then treats these records as new entries and
appends them to the EEPROM again, so records that are already stored
get duplicated in the EEPROM table.

Mark the loaded records as saved after they are added successfully.
Use rom_data.count instead of the EEPROM record count, because records
already retired are skipped and rom_data may hold fewer entries than
the EEPROM.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 700949a664cf..e449eef8a2ac 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1150,8 +1150,11 @@ int ras_umc_load_bad_pages(struct ras_core_context *ras_core)
 	} else {
 		ras_core->ras_umc.umc_err_data.fw_record_count = ras_num_recs;
 		ret = ras_umc_add_bad_pages(ras_core, bps, ras_num_recs, &c);
-		if (!ret)
+		if (!ret) {
+			ras_core->ras_umc.umc_err_data.rom_data.saved_count =
+				ras_core->ras_umc.umc_err_data.rom_data.count;
 			ras_umc_check_fw_record_count(ras_core);
+		}
 	}
 
 	kfree(bps);
-- 
2.43.0

