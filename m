Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5481606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TcQYH/9R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34AB510F6DF;
	Mon, 21 Dec 2026 14:41:14 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010010.outbound.protection.outlook.com [52.101.201.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC53810F6DE
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:40:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Np5plwA5ZuUH/U4l+iKjA3GPqN9WjSvlVs6uCwxVmuH5G80ZIsvjSMEE1SivlM5pqAkt+B3PuXBh/ntVzHoLt3NNBVDNm8xDGqeemZ5hbW+Phd3OBguiilwC0YfqFc/GDd8uIJw9j/6SrVw2ubI9MPb3seDBrR5jqJZLs7/EHWktMsBmHNEcRBshXinTt2nbtL43GyQSClhHp5BByTjN+NC/uYoFgsGZHHWlViMnrFzCh8FzyMNADUN8g5sQgoZxlKxlbhzW+N1pvkLBV9fN1NM1ltHMwiF9Bh6BTpXe92E7cPBvLy79xpfDDIEAJCWB6ZvImfC/J5+GDvL8vCxnzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uC9qtEXLh4G39yBxH/Ep9YUFKYwj2RUfe5O7KTM/c9w=;
 b=QHR0qYquJQcNyL88YZS1Zrde07Sh0AeIeLIxg7ihcSbBkt7JYyVTMx3QpC98YyoRxQglIYM1IgLKbmgXcOwStHyO8yhepUElsG/UgeKcRMOexK0seC0rmazZ98QW+HXvChka17wSKaXKQ78fbqi54tX+Gpi217iK8WDiGxSLHWZrTjvzoyUL79xw+jFDoJatitjSdRLGFiThd7LDdl2mYXYXGgh71DeozyeTGUjSpLO+7qn05Q3uMBtCFxnMNfX+rcweKTuQYx0ErqMUmBh+WURnlbJgj4F3RbvUQHoBHfK/GJaYDrpbnxaFE5jaeVficB3bhCHFfvsSofDHyy/WbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uC9qtEXLh4G39yBxH/Ep9YUFKYwj2RUfe5O7KTM/c9w=;
 b=TcQYH/9Rvs77eISqzvQ7C1L+LCFe4iCa3TgGBZyua840XqGFxU6edq03b6FU2PltqEJprwv2H4wuC5drNHKWcB9ySE86gJ26Oy6gn9/C2QsLVrJWm1EL9oNqnQ8gjSp83jNjdG6IDldCTuqlfusxp6ojDWFo3cww85M5ftSlBW0=
Received: from DM6PR02CA0117.namprd02.prod.outlook.com (2603:10b6:5:1b4::19)
 by BL1PR12MB5969.namprd12.prod.outlook.com (2603:10b6:208:398::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 14:40:25 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:5:1b4:cafe::49) by DM6PR02CA0117.outlook.office365.com
 (2603:10b6:5:1b4::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 14:40:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 14:40:22 +0000
Received: from mkmvskvorts01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 08:40:18 -0600
From: Victor Skvortsov <victor.skvortsov@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <lijo.lazar@amd.com>, <Yifan.Zha@amd.com>
CC: Victor Skvortsov <victor.skvortsov@amd.com>
Subject: [PATCH 4/5] drm/amd/pm: Use SMU_MSG_SetDriverDramAddrLow/Hi for
 smu_v15 VFs
Date: Mon, 21 Dec 2026 09:39:44 -0500
Message-ID: <20261221143945.8453-4-victor.skvortsov@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221143945.8453-1-victor.skvortsov@amd.com>
References: <20261221143945.8453-1-victor.skvortsov@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|BL1PR12MB5969:EE_
X-MS-Office365-Filtering-Correlation-Id: 02fbf315-378b-41ba-9365-08df5f705813
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: dguBy1tUabwB4Oll3cKWfXZTp4LCB+HfuggJeJoLGG/ithpRRazHaXMLXj+arlYJHk0E4gFpaIr4krzMx4cLtuTIhInn4ZL6gQEH4KScZ/gLOckq5sVWZzcbIo+QeOa8lvTRDPs3+uS8NlWxJKxyaTN7blCGte1JaLSxpZZwQEpXCw4WXm3yQudfRjMxO5/mRQuwiLAHZNKDxa4XrKXARspB3X4RM0pN7TYH2uPuBvOEXe/0NmJrGoDpWoskIJG04suFWYiL47mjAmBMeFQO73ER9P4+nFob6iOOJ0Xoy4qGJY+TunX5OM9bkElC/pv0FlkgjWeWNuskJVVFjUreKvxiFyLcqOW6guwG33jr5RcURAQundnfhz+skik013FzQP7fFX+U039i+Dihh/y2/pAx9MXtDGZjPIwUFLV5VwgzueDOId8rd9hbpJ9Os3670/dcBoPXH+IBS8DFrOkdvLH2McrbVO8GY5sdx8WNbm90F6rFf1Nwex1MWkObgTcZlNaj/Y0kw82ZPHWXWrl9stUysH1w8UNu+fWLyGAceyJtjDCzy/QSKSO5qC1F8Zc6ownOmSPjVyZZL9bzVxXNGVzvWQF0Zo5vqZRzktwVKv9hi0bZX83ZL4hwzpIAYAbSb9DwLTS0ByvWgMs0cptaa7bIQmSzcBU8SN30b5zdukfY9NyzuYBVD3Hi63hBLuW9gFIX6SLer9RccQtT/w6VZQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GOzg64qM0S6sosj8ISfcl8NOo7XfPXES83a6k08sGuoQbsTfJFmlATTUVr2Nv37jQHQna1oo1j7jbk0pGuwC0eGHm24za5h/4M2iv0cHRTHi0oAqLVBL5aPCQzbZ63NKUG/QH9rqY307f+7FWlgielWKAtHtjCJ3rXpYIQ7Br75RWb9nN4CslrIn/eIiqTk+Gwl8QJbCmkp+mi/ANLSsnZclpHJEYHwAVgOl82rq0MBVcHDfiJftrjqqMMhBLMesH94f72hnvRkk7RB2CcHBybzkoDxfNjRmpFAKdIWWZVAV4/0I7E/w3dsYSJ0+2whYUlej3hJA1VGf3VeLftXmvIRFqeleUHzdJGQasi7fg7NJ0oQQ1wg/xdR9jToTQBNp03zv/z1RRRc/K/8sz5KWvxBURCDgqgs2NyKQKOqoXCxVbDHqhhWhQXPNphI/0Fo4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:40:22.7185 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02fbf315-378b-41ba-9365-08df5f705813
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5969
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

Use alternative messages as VF only has 1 arg mailbox register.

Signed-off-by: Victor Skvortsov <victor.skvortsov@amd.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
index e7a74b732639..d880ee693276 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0.c
@@ -493,6 +493,21 @@ int smu_v15_0_set_driver_table_location(struct smu_context *smu)
 		lower_32_bits(driver_table->mc_address),
 		upper_32_bits(driver_table->mc_address),
 	};
+	int ret;
+
+	if (amdgpu_sriov_vf(smu->adev)) {
+		ret = smu_cmn_send_smc_msg_with_param(smu,
+						      SMU_MSG_SetDriverDramAddrLow,
+						      params[0],
+						      NULL);
+		if (ret)
+			return ret;
+
+		return smu_cmn_send_smc_msg_with_param(smu,
+						       SMU_MSG_SetDriverDramAddrHigh,
+						       params[1],
+						       NULL);
+	}
 
 	return smu_cmn_send_smc_msg_with_params(smu, SMU_MSG_SetDriverDramAddr,
 						params, ARRAY_SIZE(params),
-- 
2.34.1

