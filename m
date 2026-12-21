Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B78F606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wMvDCOzA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A079310E3F7;
	Mon, 21 Dec 2026 06:49:13 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013032.outbound.protection.outlook.com
 [40.107.201.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94D2C10E3F7
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:49:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BZQIl9N3W69EJBKOOAdOZtgD57QBR5F4goxo590+V15FXDZXtCKb/pNDL3ITHcWubLMqpCaWIhtY8Ez4RB+RJHTh6BoPJTuI+NEKHYZ6fVUcAS+1R9fSza3K2swKYI67An9TBJeUXwmzszylR9f99jerbkRXawzl98ZlvSjY93MN6Y9JuUlbIvTYn6QApvUieAM6tGl+Mtm5s+4omHdFem6Ffxo22sSah85Y56dQ3ZGDzzbire3wxi0njFnzJB0F2CZWE58rOsvDCQw1o3nwHvC40ONVeZS6yeZkh9MbndHKzx/IilLsSFdPvZuEqNMqAhsmhR32gtLUN2w6e2tIhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GsdHRDzRJ8a0hFH5sq6LH5z7byx2sqdZFULPtLlcZjY=;
 b=llH7r88a4O12C52UeRv6o7Z9DINfGMr71Guup7h/vjoDkUz1+PjBPw5i2HNSjfvol6sbi/4ef0r9ipvaYjrUV7O4lVFQRNnmTVru/+zfeGHN6qsamLMUnPGeuiq2TSQPG0hI3SSguLqejAE0C/O/DzkSXbRq4UZIfbfQ+odxM/DOyteCkAo5MbFgbOc0GllaihZ/VBzsQdsPRRKsYH/KCbzVW358Wm0AamClWk7B2z4naRbGsbgVnpbrc+IWqO/NcYcEGaRONRle+KTLhrzJwZzT7m0PN3H33njvugJcZQvYmqcElbo82xzDBE4m2xYcwaxJ5OOn85p0cpsfD+RkcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GsdHRDzRJ8a0hFH5sq6LH5z7byx2sqdZFULPtLlcZjY=;
 b=wMvDCOzAyfVozB/uX4qjuiE0/wI4Qzm32JDa2LPSCkaXt70abJ9c5BGKGRTCr9SkXZsNIxgHw226/AheFOTBIuzqlxfBUzwfIbzwsXt/ghbWMLfOgDWWB8CeeOa5m9VMLOvPcTc3aW/EyoqSCi1OcZsgSZHXw7e7/GE0o3gSHRA=
Received: from DM6PR10CA0018.namprd10.prod.outlook.com (2603:10b6:5:60::47) by
 DM4PR12MB6207.namprd12.prod.outlook.com (2603:10b6:8:a6::10) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 21 Dec 2026 06:48:59 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:60:cafe::61) by DM6PR10CA0018.outlook.office365.com
 (2603:10b6:5:60::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:48:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:48:58 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:48:56 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>, Tao Zhou <tao.zhou1@amd.com>
Subject: [PATCH 06/30] drm/amd/ras: skip log dump for records replayed from
 eeprom
Date: Mon, 21 Dec 2026 14:47:38 +0800
Message-ID: <20261221064803.1501415-6-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|DM4PR12MB6207:EE_
X-MS-Office365-Filtering-Correlation-Id: b2bbfb29-9160-4daf-1cdf-08df5f2e7d86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261022075727099003|261009223027099003|261021121427099003|261022105027099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: +eDLNDosPTUXVtd6j/Fp5w0x1fQsQXa7M8UMkwwyCW02lxNxGxThz7Av+EfkXVfWA4nSbYFsATT/NHNeQYujujZvaELoboWEMtny8KssX2trsZZjpbZhHA/v3fTJrlcOH7Po8mbdRaLt+2RzUkU+2Jk1IY3b4O1GA35OiCVLMQl8XD8p56MZyafOrRBgkE2GrCNU7DgWamjoTO1uZXERYu4DJmKlANhAShOJyuBl/8UG3lNAYXsw8D+04U1+3308o3AG4Kuf6BE1QXTgp/igO/6Aj19eVvui+P0k914zDWwgWR6rFdDnjFie/XjOaY8xkkB8RMFhir988axQm4L4azyOvsriKvOgNqgH5uLk+Z88ietdwwpAZDRekLFqYd5MBvuI9AF6kyf8vROaWvpXAiCqD+UGTcZB96uyaMzb3KmksBRqyyTeAfE04JZppPdJk10Zy+PJ21zzQpeteY2w5uiav+qVmmtS7cRh+bb1MAqFSngrM87P4D8J9NL79srWDrzOj/jCFb7OhiUJOFoZZ+5lAEMFwwYf3sf2Pb9BeDZ9l+W8P2wK0HQoG1lSR7PyFPdunh7j+Dp6UFAgurtgHrN1Ijk7NmihHP1znwrM3e307PFINRyjBD3sNoSLAY2+mof2M9scpmzK3e5IOJBUjqA3xhg+Bhmhnhj0CJCXONBtksX2VwawocRs4vfaVJ+y32E11QBGj1bRuejHDLLBgQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261022075727099003)(261009223027099003)(261021121427099003)(261022105027099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: v+eKvk3RaXa5OB642T1cE/Xk3Bm3LmrIWYGgyz/HHUBfasfA7MwamZwZ2oC88ayV1BJ0S62AVpXiPrOod+Yl50uLIXRlFWGnFNOQfjOzSvZsoI6/FecbkpaLv1413n4GDis4l58paC4cIi7m/s147gme+fXtDlxJf/6BR/+T4fY0y+RnfP0y7fDmfNjr19zeG6oapPnNzPgPpKbwGUmInUng0zaouiBm3kCX86obUhXsUc2BZSQKRLygueciTkw/rgonlG08owoe2f00IHpUP25opjqzVcaQrnhFZCJkq2OUv6EAtpBOQ+ua9cZla32cSlAQGZOs8Yrrf2en3CT8kuuxf43wXCyW23JuAlGlTYBgazSbsE5io+HyES2IKl9Qe19MyBUOEW12v8LZW3X98z6k2ejOPfLjB4tz2CBwpSGiTVz6+uQxnmtoH0pJCe0x
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:48:58.8176 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b2bbfb29-9160-4daf-1cdf-08df5f2e7d86
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6207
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Skip log dump for records replayed from eeprom.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/eeprom_v5.c     | 1 +
 drivers/gpu/drm/amd/ras/core/ras.h           | 1 +
 drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c | 2 +-
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/ras/core/eeprom_v5.c b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
index 026c4f0d6675..ede39d7ff324 100644
--- a/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
+++ b/drivers/gpu/drm/amd/ras/core/eeprom_v5.c
@@ -379,6 +379,7 @@ static int ras_eeprom_v5_read_records(struct ras_core_context *ras_core,
 		bank.ipid = ep_rec.ipid;
 		bank.addr = ep_rec.addr;
 		bank.nps = ras_core_get_curr_nps_mode(ras_core);
+		bank.is_replay = true;
 		ret = ras_umc_bank_to_umc_record(ras_core, &bank, &records[count]);
 		if (ret)
 			return ret;
diff --git a/drivers/gpu/drm/amd/ras/core/ras.h b/drivers/gpu/drm/amd/ras/core/ras.h
index c2977d2c9ba7..988db9a2507d 100644
--- a/drivers/gpu/drm/amd/ras/core/ras.h
+++ b/drivers/gpu/drm/amd/ras/core/ras.h
@@ -311,6 +311,7 @@ struct ras_bank_ecc {
 	uint64_t ipid;
 	uint64_t addr;
 	uint64_t ts;
+	bool is_replay;
 };
 
 struct ras_bank_ecc_node {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
index cae7326c1aa0..256782daa1b1 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v12_0.c
@@ -434,7 +434,7 @@ static int umc_v12_0_bank_to_eeprom_record(struct ras_core_context *ras_core,
 		record->ts = bank->timestamp;
 
 	lookup_bad_pages_in_a_row(ras_core, record,
-		bank->nps, NULL, 0, bank->seq_no, true);
+		bank->nps, NULL, 0, bank->seq_no, !bank->is_replay);
 
 	return 0;
 }
-- 
2.43.0

