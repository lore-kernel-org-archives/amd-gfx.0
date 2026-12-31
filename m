Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4097606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yl2i0Q1V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DCE710F285;
	Thu, 31 Dec 2026 07:14:10 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011063.outbound.protection.outlook.com
 [40.93.194.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A161C10F279
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XzeWBwhEoFdf1CQR9qz89pjX5z/tXKrU+vB6S8QrpD6BtvkJCYhZyu2bAJkFyd0JJVO3YjC/0bqzryZkR/+j/wc/gAftL5NiHQaHnw/nE9uW5Au8xICOCdenSzcTF6IhQ6ktBR7ao74jc8qQzwB6aN1TziyV/O7ZuylBayFAKhJu4IWfUuSKLrgUfZQQUVGHBusUk5W06rOtmLqmcaPTYn9YUwMwweLyumuBLQ0zBze29Oaja9tsxVuXhnkt1aCOdrRrg4ow+Ts1MsTY/+bzSlx5QN7eBHr8naslcb0u3Ik0yFQhqDv6eumHlocUO2zgxZlzD2q2J2y1qZ7F0neCYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nFCLo5c3oKKFJdd/mk6+3Cl3Tb/KD2m0aH9CKskRgOI=;
 b=BP+JICa1Evup5/2FjX1w5vuPxS2WcnH86BOM5jCgk5nbhHw2lfHeLpaSHHaLV5bPD/s5oSKrZTiC5bPQEq1eoJd1AAgUSug/fSphyr3wRftaXiVhtFV/zoa7MQoqQyNY5HWZhkcgn1I2+xaGgG4kUcEzWghMyTX42YDrxZYSU8tPQOaCBl6LiSv/EUUcyjQf5jVC6yAWFPJDlMQvcociDG9RdBcH+bm8U+oG44zLQ8bOzlxySydm6wcQhA9npoDcA3g0d6JEIevuIV2btQYcA3g8j+JeK+AzvvSnnvZGh4xatK8JSQ65tbuuxSXFtwniyZLXRdSWVduWyR5bwz9NzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nFCLo5c3oKKFJdd/mk6+3Cl3Tb/KD2m0aH9CKskRgOI=;
 b=yl2i0Q1Vcj91akuworeEFU+eSqtr9AjVhgeGog3TpkKQffMY6g2xnHFiGgfhdtGRMuOO7CyXw9FYSQUFqBZyC0I6NbGjG/5LFySA6gV8cPVvFVWaV/TRKowCkeF+BC74LAO3qsV27yXzwBY2n8oflD5RQpAmN2kR8evolF0zTzg=
Received: from PH8P223CA0030.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::26)
 by MN0PR12MB6078.namprd12.prod.outlook.com (2603:10b6:208:3ca::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:13:59 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::58) by PH8P223CA0030.outlook.office365.com
 (2603:10b6:510:2db::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:13:58 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:13:58 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:13:47 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 09/46] drm/amd/ras: fill UMC records from PMFW EEPROM data
Date: Thu, 31 Dec 2026 15:10:45 +0800
Message-ID: <20261231071122.3105806-9-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|MN0PR12MB6078:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ac334dd-ae86-4f16-644d-08df670da3af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: h3UVfoww+FgzZCK5T5tU5UjDQC+XviCRu6vow3ULtunVwlLLMBEdr6ci/mdMQuIhwkXgwIn/i/gngt6jtuHwUce0TCybc2HfniAXmZB00NDqrAgFAadlnjXcIXnPgzkmbAJPn8vkqwC9/K/MyinDXz+iFb0ZZ+xlOAILe9Hgb2UY+iJ/QoJW5SNSZlCs8jhbwxMKBT5L1MV80MsITUERkLhjJIyEt2gltO4d+XfPhbOMJELf/wQURm7+BCSJZWmiwMn+xwfwjoyoRHGt9l0Kitn/lYEd9Z61QlFYIVX0rJmP7EJNwUPSZJB5xy8XTlS7fP0v2YDUbojbSjrubhzstOeNxMvDJacB/BuQ9myiSAzWDXVQa4uCnhB+0zdNgjSBSkTc2AK3fnmT0b0qMkJTLALzbxnz0HRQ5RVX1Hhf2E8Wp1vvQrp76SXZ1h8WC9NSDTNjKOl9pl3UwgaYsjLw5ps4iUlPKum37LqIa14A46gxM/KNCZsde67HNxnGP0Cy8VDR+Gde3ft1V0AiGReDeEaCJx/hryNPhS9qQtvUcJXRpUko7+GrZV2bxF/hbPtUNvxRklyDaq2xrRiQ3vMnYNC0JD29cJArpKA0lAdw/TCC19yj6b/n7JcqHZi7nlQZYgk60vL+LHvwwO+06aI3w63NZKo+cWN2DvKGHToQS82CA6J5xmLK3Jg2eXzwh5w9vIuCpe8Yst/HLcSCF4NJKw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9Aa+DA2pl6weutpG25taZ3RyThrfApb9JiL+J1W+i63SyJUb7nXD+SvjGYpBsPamzjSsB/Cx/R98E1hKYhU08zwmV8isfaHYAFQT2K5NUsHNatud06wbt9bBYk8HKDKgV/oogIyKpRimeTNhgVd4lLtIjHoEAaS++gCAP2DR026ia8eehy44PZHY+fCcKo2wFLficLrIPg0lTep3KwaN0DoGpSjWr8BgLKIuXzpmKEigNYhrX6Dhwr62Vh0xXU1cFcGAx2G2S1UnKg8n3EML4b6l+O7UvzdVA+ZEiOc08xJi6Eb0PTmu9D9/0T5BsDaC0C6FSoiK9SGn7wF/ybWFNc6rKmBH8LKva5Ez3yteXriGAniZQ+0NgllhohTDG6NPNyXqSIQw9Dxy7cP9agAubiFQf11EdcPsU/Hf94ZS+SlPWgqT+yByh85doegJMDfm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:13:58.7432 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ac334dd-ae86-4f16-644d-08df670da3af
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6078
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

PMFW records already carry the address, IPID and NPS if QUERY_ADDRESS2
cmd is supported. Copy those fields directly instead of converting the
bank again. The host TA output pointer stays NULL; the caller owns that
buffer.
Old way is still kept.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/eeprom_fw.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_fw.c b/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
index c49c0de8335f..0388cfa7a402 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_fw.c
@@ -181,6 +181,16 @@ static int fw_eeprom_get_record(struct ras_core_context *ras_core,
 	if (!rec || idx >= ctl->record_count)
 		return -EINVAL;
 
+	if (ras_psp_check_supported_cmd(ras_core, RAS_TA_CMD_ID__QUERY_ADDRESS2)) {
+		rec->ts = ctl->records[idx].timestamp;
+		rec->address = ctl->records[idx].mca_addr;
+		rec->ipid = ctl->records[idx].ipid;
+		rec->cur_nps = ras_core_get_curr_nps_mode(ras_core);
+		rec->addr_out = NULL;
+
+		return 0;
+	}
+
 	bank.timestamp = ctl->records[idx].timestamp;
 	bank.status = 0;
 	bank.ipid = ctl->records[idx].ipid;
-- 
2.43.0

