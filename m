Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF905606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GqhWiKxn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A411F10F29C;
	Thu, 31 Dec 2026 07:14:13 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013028.outbound.protection.outlook.com
 [40.93.196.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A7C210F289
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q/esyedw9XT39cuiapPuyViKl832VWUzfq28SRxEus7R6GDXwDtwDN2eMe8i2mYF8QTg1kxlI4lasvJ1a0nghf7DloG0XriEMzTMkgAyDHhDpDbMH9hXAz7J0rYOZSNbx1Wcj7kV1VAsC8U378Y58Lx2XGYPmNHMez08PfFLoHWAlerfRDfeP8pGadeyGoXbstsaTwVPGjs6p9NQNVLlamm6orlmWw3yYVyjUf7MoVlI54/DY5zcqzOWA/opwRENGMxDmdg+DkcWVZPniuE6VzCKCOQgtmhojb7q2WMK9XznJLZ8tMj8hBoV+g0k+naO9YAIz9ufCcbvtdyXN98meQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0a3yyn8cpu0fVxjMqTQmTr08twjAcxm766d4pncvy78=;
 b=LryozkIE70NgifbhCOBeaAoxZryq2X9FrR5HM0FLCYHB94hy2kdNsUWKxgTLi+mm09DacuJct9y+qlkAUQsEnKkhmkeo2eTr3z2wUuj4HIJ2qVdbGUemsL5idpeA2MTOSoj7w+lubPfjFcmTQXVIkh5H9AQKZs6wQNxBs78ZSRpHZ1zoDr4FfZHsbRKWq/TNAzmm174CCGgDENBd0ZTVpcMW6bxon8Aqa/mqtBzr44xTfVFJsXipN9EzA5d7ttGmhfXI2rTRgCxmremXpxf2dVdwHK/S/xqoszRS8PP4cvf2VqrX4NRyAl72MCm8mRMhQI9OXp+U9RQUEKwn76rqaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0a3yyn8cpu0fVxjMqTQmTr08twjAcxm766d4pncvy78=;
 b=GqhWiKxna2FR1i+glKgsIBPhstUMrV3WDumdRjm/SqbRB5cT1kYbW+LvTyFXq3u298PFxWOYgY7BI1pl1lD0cFCD5JrDhZB0Utmm47bbQuX9bIW1Xs4p++ZScS+XKNO+xE5EBn+ogi19zhZkwhfz3LqpY4S9cg3GTl2jnqgmiA4=
Received: from PH8P223CA0016.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::35)
 by DM4PR12MB6279.namprd12.prod.outlook.com (2603:10b6:8:a3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:00 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::50) by PH8P223CA0016.outlook.office365.com
 (2603:10b6:510:2db::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY4PEPF000392DD.mail.protection.outlook.com (10.167.247.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:00 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:51 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 11/46] drm/amd/ras: let PMFW own EEPROM append and bad-page
 reports
Date: Thu, 31 Dec 2026 15:10:47 +0800
Message-ID: <20261231071122.3105806-11-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|DM4PR12MB6279:EE_
X-MS-Office365-Filtering-Correlation-Id: 59ef08c4-aad9-4da9-a961-08df670da47f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: naAmnPqPFbBQkr9Xbf60mBEZ31RV1Z0gdpUMfM0ZzNPHVV5TfVvAq5iWqlx6lvRlo28IsbZgS3iwfXJWQjf/Sbm5VXlScq4yLaxSNi8quY1VLNqGJzk7+N6pyKwoVPdCq9QjcxobMlDrDnwnMNkmAUx9uOVbEZyGqG/SGjdBjTexL1FCR+M4JEhvrE9TuEMZV38xXvYXAVYWPk81ZVA1OCjpelntK7Ntp9j8nH5rxAK18hrm8JUA+drUTf+qO++tcAmy69a4WOewLSxbjzBhps1XJUP7V+GbVPpjGrGCO1UqF621nwwLf02TrtlCe1rTIZQlNEGge2z/WhLedqKwJ1BB7xwvAvwLueSxFjA2GZKr18R5Ie6EJS6dmWTlpidl8uLazZBcM8QG3EEZWkX8w5P77N23Z2vFdo/ayTLhqltMSnQFuJBiV4PF2jhIXjM0fPl+DxYvDoCo3FAruayr8CQtjLUwyKtySSom5CS4VGJwTR9WRDTqVpZbhiM3W3EkNBLGjtZGZTVBLbJLBV9CzH/RM9B8rKkruZwMPDX+GN8lxluqFsZQSGivSzAx6AvlsMsD+Grgio58SMTp2LRPYLU4HirmhVxzLk53h6lNchA3yxZGlc42VZClmaIsOoDzb5eJ6LjJ2vNxcQxQEHLtbs7mOZ+xObXvR523hxDn/Mjl94Vys9aB1UworHKGKaMHFDa73omeMTN4YGpTdyQb/Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wxpcpK+SUV5fqZtpDFu8+rGiahCHdbp53QpBXZvhcHASBV+nLwA1iyf7oVnQdUfyYu89q8zWYbc3c0p6MELJyxabx3deYteq/YIbmaJUBfNzmbxWJUgm1gjxKDnjevk+2TzM0C/2K9joysHYhAIOEZPh48C1oVSRFCIlCR1OiGsaD0XIbjABSekDLwbSrEgDj9lSx0g4ulH/do43fl7NnsEGFHdJsCo+oVXvu2BhCJ0d79jxuMe2H2Puxt9AvglL9yLh1S7DQ5zxwTO8y/TzQLQH+ucbf8ClwlR7dOIM4fMjoNKeaF63oQZWW+9R0somfXYFcSstPivxMJJPkBBZtInu8cxR2VHwUTTvXDYwwDqKb0zy9RAIz/Hmx0YNanald2qk6eT7devyDIDWDv49cDCZcq4P1xP2X9KmED8f5fIJptwbBGMCWJLu7+/od+jK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:00.1071 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59ef08c4-aad9-4da9-a961-08df670da47f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6279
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

PMFW writes its own EEPROM, so the host append path is a no-op and
bad-page events are not reported again. Threshold status is still
saved on the host.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/eeprom_fw.c |  8 ++++++++
 drivers/gpu/drm/amd/ras/core/ras_umc.c   | 14 ++++++++++----
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_fw.c b/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
index 0388cfa7a402..7f29421121de 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
@@ -200,6 +200,13 @@ static int fw_eeprom_get_record(struct ras_core_context *ras_core,
 	return ras_umc_bank_to_umc_record(ras_core, &bank, rec);
 }
 
+static int fw_eeprom_append(struct ras_core_context *ras_core,
+		struct eeprom_umc_record *record, const u32 num)
+{
+	/* PMFW is responsible for appending records to the EEPROM. */
+	return 0;
+}
+
 static int fw_eeprom_sw_init(struct ras_core_context *ras_core,
 			struct ras_eeprom_param *param)
 {
@@ -335,5 +342,6 @@ struct ras_eeprom_ops ras_fw_eeprom_ops = {
 	.reset_table = fw_eeprom_reset_ras_table,
 	.get_records = fw_eeprom_get_records,
 	.get_record_count = fw_eeprom_get_record_count,
+	.append_records = fw_eeprom_append,
 	.get_eeprom_info = fw_eeprom_get_eeprom_info,
 };
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 07b028301216..d55af47e970c 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -908,6 +908,12 @@ void ras_umc_report_badpage_info(struct ras_core_context *ras_core)
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
 	struct eeprom_store_record *data = &ras_umc->umc_err_data.ram_data;
 
+	/*
+	 * PMFW already has the bad page info when it owns the EEPROM.
+	 */
+	if (ras_eeprom_mgr_fw_record_enabled(ras_core))
+		return;
+
 	if (ras_umc->last_record_count != data->count) {
 		ras_umc->last_record_count = data->count;
 		ras_core_event_notify(ras_core, RAS_EVENT_ID__UPDATE_BAD_PAGE_NUM,
@@ -1108,13 +1114,13 @@ static int ras_umc_save_bad_pages(struct ras_core_context *ras_core)
 	int save_count;
 	int ret = -ENODATA;
 
-	/* Not need to save bad pages when FW management EEPROM is enabled. */
-	if (ras_eeprom_mgr_fw_record_enabled(ras_core))
-		return 0;
-
 	if (!data->bps)
 		return -EINVAL;
 
+	/*
+	 * FW-owned EEPROM still comes through here. Its append op is a
+	 * no-op; the status check below still updates the threshold.
+	 */
 	eeprom_record_num = ras_eeprom_mgr_get_record_count(ras_core);
 	if (eeprom_record_num < 0)
 		return eeprom_record_num;
-- 
2.43.0

