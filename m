Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A7E606A683
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bhjNw6R0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80CD010F288;
	Thu, 31 Dec 2026 07:14:26 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012037.outbound.protection.outlook.com [52.101.48.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01CCA10F288
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:14:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VWSceK0Hpd5mQZXN8BVy+ofElJ6iKrtcLRIIBnWYBXPyoU8QctJ9EySH2ssZNjpms9Ck7Ej+hHTZRd3mplK3tDXiawgDFhwjbUqSrvKtkN6k3Kb/OYzo12DUUnvnzhDwY+A1AwdtLXb+sfRWx8MesnpPCK9H+TVnhO2LL1obXGD5ef9czimIxaR+15hwuJi4wUAaU7t/H+/ktUEG2YDggMx95n+Fio06can3B7Ri9LoV7y/RnyhhDczaRIA0RHUsrvik53aSzBT5atgJTf+qlr/0PBBluRpcxZalR+kthUXl/fl/3kcYfBelreGCQ/inZ0MBaCOGwWDVWNHbwGtVBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jbAL2VTTv3A994qwZV1TfuyCXCqbpYSQPFSZPUQb4Pk=;
 b=eC8dtGkj741/dqGL0oSZfn8mm1Pj3/dxSMauqt5U5auYZaUOGOIqGuE/vgha7xy7KB/PW5O5erEcsMNtr5CFE+L97fvuS+Agv+dZXVtdC/4jHI+M9AP+CcLQMHAvtkP8KDge3zLCjL21Nj9YaMNLZO9qbLyIuG1KsgmVbTQy10gNv5MD7T1NH0xzDhxN99U6SVmkL1Zs83V1KGE40PrDDFscMSgmwGdKLvZ+D4xTjij93ZV5/4qiDHzhJsPom2skeO85EYeAkbWwSrwE8pgEMCwYetgiP2WBTRumPi+PI95Wq2EinHFwldTy0ac2YqBHZpiYogZvwg/POm395Tv2qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jbAL2VTTv3A994qwZV1TfuyCXCqbpYSQPFSZPUQb4Pk=;
 b=bhjNw6R0fx1kUbsQTjXCR73fvVkxbVu9+gZwn0CcsDZcFgZxwEwAXs5v1tJVI6NzmLHxmVGcYHzGqzTr+aZYRYER9XFTldMmgjRZ25/gLx9ojBcgY7LEfUJ4mExenSRBO8f8X5nSirxjS8jfpFXnmGO0N/iNig3RL9iFmtAGwWQ=
Received: from PH8P223CA0007.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::10)
 by DS0PR12MB8294.namprd12.prod.outlook.com (2603:10b6:8:f4::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 31 Dec
 2026 07:14:08 +0000
Received: from CY4PEPF000392DD.namprd03.prod.outlook.com
 (2603:10b6:510:2db:cafe::5f) by PH8P223CA0007.outlook.office365.com
 (2603:10b6:510:2db::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.10 via Frontend Transport; Thu,
 31 Dec 2026 07:14:08 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:07 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:04 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Tao Zhou <tao.zhou1@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 17/46] drm/amd/ras: append EEPROM records from the last saved
 count
Date: Thu, 31 Dec 2026 15:10:53 +0800
Message-ID: <20261231071122.3105806-17-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DD:EE_|DS0PR12MB8294:EE_
X-MS-Office365-Filtering-Correlation-Id: 38a19778-b933-4308-bebd-08df670da922
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|36860700016|82310400026|1800799024|261223233116899003|11063799006|56012099006|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: rzhLPRUlVNTAF6n8dlE1DDzD5KIIfEGe9dCXYiF2SL8lIaSbevKiE1OxFcTnide2iCSWMEMGWnikUAtBffGwbwmf5J1nXkfgpgSEuOWbBNkQKRjxAM3Me8LXCvxVKOQcNH5vAWFpemjcRCPxYlJPZMJagLKkh9qWcs0qjCv+1M3aIGhKSV+JL/EXjGB9Vi+QHCQ6+TUHN0n2QBF5MdySF5+oiCBPiYDJcKTHBHxLmzB8xOE3Do2W6LkzclPkgtr6SWJjIe9QMg0hUFKWVWvnjq7/um9kwLbSNhR7O/jlvT+mAKXfqa1uQtpWwphrPMNzu5OPPNEoy4f+mVs7p/+zcQUIkK6KCwlQJbMNbPWjU5TtwEM8OCH06+QK9D9qdFKVP1Di6XpSW/AmxLXgnie+/rJuFpeqlRZ+oTJjGIdV1+BqnQw8xAumXh70/cxY1Dg7/R/P8AgP2IRpNQqtUL5aA2bfj5xJga0ZuXr0lP39WwziWfJMF5qxftDcnI7uYf9rGHIsf+AnHjEbUEQJU7Ve04Wu7+6+5DFBYNx3G1k9nc2/OVsDQbAP64y51teUWkCHY7TvPuLdp3lNx3LN2fKPRpZ0a+Qwh2Vw4wQjq3Tsq4evzZ1ROeBnh+dd3HJ/VEnWveArQy0P+Tj20hKZBejlKOq/DhYjMLe1V1p7KzjgFAJHG5rPlHKH2rIxqumlPtIyXAZVc3IYwjUPAgPyjhUqvw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(36860700016)(82310400026)(1800799024)(261223233116899003)(11063799006)(56012099006)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +GbmqRYdf1K6gnHjiY1Ee8iEU5es3DjLATdzL8h2TypKcjv1T796NKXsdB6udkt6CJTL57+bIPOOua+2jNdI28P+8Qw2JDXc5RrQaxY5bYmzj6ClSdAX/bEDwHSKeH1A6OM+mvOua/iIR+6j0HTD/HOnjq1UQcinjGRZSUz0E7kDstkbIkHWWHMr/XBq5nFJu6VND3hOtzFXV2VqT62JU8lrli8LNW8o3QgpkL75Yf3c+ls/yozoGO+d5SYAzlXVg1DAj7lRpr1FpMveWCr6QOEpvNiECZKtNZq/BRHTJu/Rt/l1lgpDKuxd1l/nCnGNav/wleuwP7RhnqXniAfulfTrIsGtjz/pnhv92dhANICYEq/XT0pdARWI2S6xHaNSMeY68TjxKh8BR2Jhh4tSm2fFNU7phwol4UUEOSNzHJ7m0z0yr4IEOhgFbIHaunO1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:07.8884 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38a19778-b933-4308-bebd-08df670da922
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY4PEPF000392DD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8294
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

If PMFW owns the bad-page count, the driver cannot tell when that
count changes. ras_umc_save_bad_pages() used the live PMFW count as the
already-saved baseline, so a stale count could skip or repeat records.

Remember the ROM count from before the new records were queued, and
append only the entries added since the last successful save.

Signed-off-by: Tao Zhou <tao.zhou1@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc.c | 13 +++++--------
 drivers/gpu/drm/amd/ras/core/ras_umc.h |  7 +++++++
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.c b/drivers/gpu/drm/amd/ras/core/ras_umc.c
index 2af8db57af78..e68fb0217609 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.c
@@ -1152,7 +1152,6 @@ static int ras_umc_save_bad_pages(struct ras_core_context *ras_core)
 {
 	struct ras_umc *ras_umc = &ras_core->ras_umc;
 	struct eeprom_store_record *data = &ras_umc->umc_err_data.rom_data;
-	int eeprom_record_num;
 	int save_count;
 	int ret = -ENODATA;
 
@@ -1163,16 +1162,12 @@ static int ras_umc_save_bad_pages(struct ras_core_context *ras_core)
 	 * FW-owned EEPROM still comes through here. Its append op is a
 	 * no-op; the status check below still updates the threshold.
 	 */
-	eeprom_record_num = ras_eeprom_mgr_get_record_count(ras_core);
-	if (eeprom_record_num < 0)
-		return eeprom_record_num;
-
 	mutex_lock(&ras_umc->umc_lock);
-	save_count = data->count - eeprom_record_num;
+	save_count = data->count - data->saved_count;
 	/* only new entries are saved */
 	if (save_count > 0) {
 		ret = ras_eeprom_mgr_append_records(ras_core,
-				&data->bps[eeprom_record_num], save_count);
+				&data->bps[data->saved_count], save_count);
 		if (ret) {
 			RAS_DEV_ERR(ras_core->dev,
 				"Failed to save EEPROM table data! ret:%d\n", ret);
@@ -1182,7 +1177,8 @@ static int ras_umc_save_bad_pages(struct ras_core_context *ras_core)
 
 		RAS_DEV_INFO(ras_core->dev, "Saved %d pages to EEPROM table.\n",
 			ras_umc_count_valid_pages(ras_core,
-				&data->bps[eeprom_record_num], save_count));
+				&data->bps[data->saved_count], save_count));
+		data->saved_count += save_count;
 
 		/* The table is only tagged as over threshold while the new
 		 * records are written out, so the status has to be
@@ -1249,6 +1245,7 @@ int ras_umc_sw_fini(struct ras_core_context *ras_core)
 
 	if (umc_err_data->rom_data.bps) {
 		umc_err_data->rom_data.count = 0;
+		umc_err_data->rom_data.saved_count = 0;
 		kfree(umc_err_data->rom_data.bps);
 		umc_err_data->rom_data.bps = NULL;
 		umc_err_data->rom_data.space_left = 0;
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc.h b/drivers/gpu/drm/amd/ras/core/ras_umc.h
index f17da59fbacf..674501cac163 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc.h
@@ -151,6 +151,13 @@ struct eeprom_store_record {
 	struct eeprom_umc_record *bps;
 	/* the count of entries */
 	int count;
+	/* the count of entries after the last update to eeprom, for
+	 * pmfw managed eeprom, the bad record count is managed by pmfw,
+	 * driver does not know the timing of its update, so we need to
+	 * save the count to calculate the number of new entries saved to
+	 * eeprom.
+	 */
+	int saved_count;
 	/* the space can place new entries */
 	int space_left;
 	uint64_t umc_channel_bitmap;
-- 
2.43.0

