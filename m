Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE05606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 19:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gpAKR2pu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2DBF10FC19;
	Tue,  1 Dec 2026 19:03:35 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011059.outbound.protection.outlook.com [52.101.57.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2954910FC0C
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 19:03:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a6rcHgS7YSsKK921MLCBTeesTEXG/JPaCeuqR7a0kyBq4nTG/2RX0ggk+l/i5/IFyz1DyTHvFRzuuUzGEpaeA6DLHgyR6Y9jboMt7KpdutV6TLqFfzCPdnFOa+1zYrGXVock2V7pX+nw2gFilzqp/PlNBXFvEaiTDvlz3EDCBDA9YStHHBpNgl+W4mXXInhBrt6Je0CzXrPOL+piNDnOkbfvzCDULqYhtUXwoRngp1isom6Sb2WGkj2JDGSacgcVJ4+RFGyHnYlexBJId3jDU097bIYxpUFA57dNCziKrmy49kg+wy8Is+Wrnpn6/kbwBMLfjDATNMf/GQV2FJHx8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O73DzoH0MkdXFTCis1Pj0X1sDGApeUN+Do9Phb0l25Y=;
 b=Bx6tahIU0/jPgdFY8e0bLRK5Ed/agGf1ttj7RlQQx87hc5d75Y3cNenQuga1xoa5GmiuB9Ibd6/Qslc/kfilvBWnHImkAy3hd5QhsrDxsWJDSJENKQParKodl8pjE/jTz5LO2CDjTVNBd1Xgai6FScTp0Y/1Y+mrDT9DX6FRs6gz43OOoN7kdeslTrPpKiwsHcgkFFl8Ugmc4VMJvQvIzGsqQM68vbhVt8ME4a8HBJtm1sOgaSEkFjd3V3rPi9L9VkjZeG2jdWVqRZ0TSsht+zL7GaOS6qgAlhPltTIA46gG22VVIP9xX0poNTfsWjYmwBIoEVLKcMsXYqUWjv4vgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O73DzoH0MkdXFTCis1Pj0X1sDGApeUN+Do9Phb0l25Y=;
 b=gpAKR2puvTKP48ZA/zRsfbiIPGPT5kNrLcjpi/uV5bY2DxFC5R8ErzmDyNzn0/PA9htKSafC7RyMDZyXT37LQ0oOm0z2CE02MuWkyCszOAKymqKNHVL2MEtIBIkooF8TFCSkDkequs/WbChPoYldyucPv4TcYWsPAr2/nnQK4gA=
Received: from DS1PR02CA0002.namprd02.prod.outlook.com (2603:10b6:8:452::16)
 by SA3PR12MB7901.namprd12.prod.outlook.com (2603:10b6:806:306::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 19:03:13 +0000
Received: from DM3PEPF000265B0.namprd02.prod.outlook.com
 (2603:10b6:8:452:cafe::15) by DS1PR02CA0002.outlook.office365.com
 (2603:10b6:8:452::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 19:03:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B0.mail.protection.outlook.com (10.167.23.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 19:03:12 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 13:03:03 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, James Lin <pinglei.lin@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH 01/30] drm/amd/display: cast clamped rate conversion
Date: Tue, 1 Dec 2026 13:57:37 -0500
Message-ID: <20261201190245.360906-2-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201190245.360906-1-george.zhang@amd.com>
References: <20261201190245.360906-1-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B0:EE_|SA3PR12MB7901:EE_
X-MS-Office365-Filtering-Correlation-Id: 86a6da3f-223f-4e59-5069-08df4fddbf62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261009223027099003|6133799003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 1fGxAkFdJEKZA6W5cWy9pJZfkbVUNSzem/gFjxqRrfjmB17ShaKjIKaizLtXyA8UpyELHdcFkftTgyl3HYL+hx9/nNXNE7jXs5J5dgNJPJa/SHEukUKcQeIW37TuFwvjK/L+AjyXo8a7m7ihjsssCW8LiM6aLnhMf56u9xq11Bl18RtiaKZL4RxukK5PPfHbv5tkWYvD2JQ9Y8eAFUnybwQV5svrggjXkMDHJ4p8Q/yrduflRojnmkmmmV862/YfxbFQrq9f1/p5iFHCcfKW20DqJA/NwftQO8/gygx6aFkvAuAVY6e1EBfakLV7iiC2X5XEz58zrDDL3UcEa5Tq/778LA/23MR9g1j1tPJAC6GqVexNYYtuTU02T+MAcinf/uJNzY61uLCd35JZYPOjabhjDS2fCxCMpD/n5ydfD8d69wfWOI/b6jqY40xy6LeDOIISFNa9wdWR3YA7UkB/QQiXoB/UTpLz4yILImE6kfIN0pyKSV9KBij3zV5QLsB4eVd9Xma4+Q6mk5oPYBVY2XVmJpaiRs4JNjj1Fyy0nGw6wNRfSEne+lRniUt4xw+KlDDOD5EMpGL0iRtSMUhWdqz/c8LlH4zFDV+tJUGcdhxKYvNdjQ7jQdAWay1Q2FwLUw+TKHqTHLnBeoZbLx7iEdpmSUyCLm3vJojg4SiobUZP3VTzu0jpoia/4aJLMdKQgjDXXTNKxBTtSTj+j39L5Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261009223027099003)(6133799003)(22082099003)(18002099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: F/WMgen5URXK6htsUAJCqELiZ1at+lVa/c33LXSXRq/1IywAPCsjxoTc2DPu3GLL9tR/m9ZJfsrqnB7hp4fZECjhoGNBfwOO7DuICqRlbL6pdBF3YG2BB40sDdATBKA0bIFliOhS7Bm2JfU4Zh8oH/Bk/ut1fCGMM2qlOH4ZtpQE0sfA2WtCuSJ2JXRLjKqwP4ZnV0HHSxS8dMAZuOxUJcy6XrqLHGp9I9yb/hXWF9nRN6p665NwFeYgpv+PuBV/oTagjcrA9D4GvWfrz7H734ikvx/c8uNjHSvWV2XcDIVkJwM241cOySxaz7OB6xChgkDcgKq1FHvraJiyZEHfpNZ286W8hyHoWj/3pBhXdl1ltystQC4dAuTZ917lUOmu2fw4Uh7lbzxi2Howb66RkQxkncp4f5pK3PIvJ/GZmb6qyyPTkmeDFt6qcOKQJanN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:03:12.2028 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86a6da3f-223f-4e59-5069-08df4fddbf62
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7901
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: James Lin <pinglei.lin@amd.com>

[Why]
vrr_refresh_hz_u8() returns an unsigned char, but the clamped
refresh rate is calculated as an unsigned int. The implicit
narrowing conversion can trigger compiler warnings.

[How]
Cast the result to unsigned char after clamping it to 255.
The cast makes the conversion explicit without changing the
value encoded in the FreeSync infopacket.

Cc: Wayne Lin <wayne.lin@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/modules/freesync/freesync.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
index 21165855cb92..e918a186cf67 100644
--- a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
+++ b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
@@ -574,7 +574,7 @@ static bool vrr_settings_require_update(struct core_freesync *core_freesync,
 /* v1/v2 packets hold each rate in one byte; saturate instead of wrapping. */
 static unsigned char vrr_refresh_hz_u8(unsigned int refresh_in_uhz)
 {
-	return min((refresh_in_uhz + 500000) / 1000000, 255U);
+	return (unsigned char)min((refresh_in_uhz + 500000) / 1000000, 255U);
 }
 
 static void build_vrr_infopacket_data_v1(const struct mod_vrr_params *vrr,
-- 
2.56.1

