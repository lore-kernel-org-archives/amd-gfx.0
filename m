Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CE4606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3XFBZBJP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D3D910F2BD;
	Thu, 31 Dec 2026 07:15:21 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012000.outbound.protection.outlook.com [40.107.209.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D31F10F2C4
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:15:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PqrJWyntgE9edQ30wFxL1qguIhgLwQuTO3EN3q9zizt5cBpksUgGDmQW5R18KXq9suF+05VgzmfMwUE1qn0AhkSQi6IxiX9VeaKuy8GHSm4Ul+S/RdhbhbPftdS0iHOvrWvk1Hh3V/Snw3yTYFV0DU21RMmdzizVmtstAwXt80XxELZYysqWZsLfIXC2dqnKXy+2fHLFw6krv20qoqIneCk4RCD3pbvVUcn/Np0JquZ8maFBui6H+QwUxA81pK2SEMbXoXWvFOyJcL2d7glIqmZv2SRCxIHlkT05VriD+1c2j60Y52rgEF2XIOvwf994od4bdChTTD4zVviXw0j9Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AgxYFLQ1059DlGST9D7e9gHTgc3mLk9DBd0ji5qM1k0=;
 b=Kaj/UhopaxJ+ulsXt98yXpmMLAHwjBH+ieHsHC7HzVALBjKd90/46OiDOj6mwyLY0kD2vfqpzeqOu0MLalVay8EvrS0aJNafPwwsPst6b2lAGXzwQk1aczJE9MhzNFJAjIKabT8OEFdYrFAE147GTqu5ZK78q9WTPiTkU19zwEpe0LSBfVybXaz5AniHyPn+lrY/DVIBoejNHlHWAYy+ORjid0M37sZQ48CSzA6s1bbQMcLO+lzQAnGMyAY1KgRLrm7W+kMqcFL199m1R9EWeFah1icSChnGb/9o3XvdlWcNdGUHHkDSI4C9UnO4/wBwT81g1qoUF/TqtaBV7YilDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AgxYFLQ1059DlGST9D7e9gHTgc3mLk9DBd0ji5qM1k0=;
 b=3XFBZBJPGMwTVLmFqyvcwybTMGJR40yAKF7uqvbkO0ZQDrRJrm5SCI1FU7UMRSOKI/WQHSq/bcg3qijxC90jWSalBo0M0qM2t+bjmUsMy4mwvjrJewhFhE6OxiR1q/1qQgZY9z7zcBA5KfGpIlgO5eWw+lprGyv5V3VAqGJPRKk=
Received: from MW4PR04CA0241.namprd04.prod.outlook.com (2603:10b6:303:88::6)
 by DS0PR12MB8455.namprd12.prod.outlook.com (2603:10b6:8:158::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:14:53 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:303:88:cafe::51) by MW4PR04CA0241.outlook.office365.com
 (2603:10b6:303:88::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:14:53 +0000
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
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:14:53 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:14:50 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, Xiang Liu <xiang.liu@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 39/46] drm/amd/ras: tag the SOC PA lookup record with the
 current NPS
Date: Thu, 31 Dec 2026 15:11:15 +0800
Message-ID: <20261231071122.3105806-39-YiPeng.Chai@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|DS0PR12MB8455:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a309861-1e6f-4ce0-8461-08df670dc440
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|36860700016|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261021123027099003|261028144727099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: hRYZu/PmgKb0ns0RGwcR7E7Sg/9N5h2fP8WQ1morIoiqc4fT5XonSKHxJbmN/5us0csMwwpiX34pGnL4l7UbWe+SUWmTAe+BA1lhVB5PrQd1W0vyFx2ZvTuP4L6gfPzj77pgVdmBAmuoIw3LImVbx/K3ofHpYAtdZxZjSXkKEi8pkHqDBtbpMmkhtdlIEQ+gDmcReI1TXzM06L9MwmlkFUSWtJoKeZitIGTZkLyyCmMX3OZyuZRFew09xId6VH5FRTtBheQquUriYpqBJ+H8jLbPNI3bQDF7iCpPWg+frdIQskrW+L3ZkpGaqqN40Zu6vNFfxWEPcHQQWm8JA7o+2uBRL0WXVzguOibMiNH/6IDDXXVweAhixudXCxo/nyvOIA4m47Z0oXAk7GE19NN/OWuePntlh+wdAG0fQUNb8GSFToBbgjDq/eBtaqgVv/vi5IDREZma9IBOS5ooYF9YhfLLsDUJpXCDeGZDLkg+aaPg+ZMc8vc+Tu9mCp3ian00Jt5KDkqvQ/vCa7G5uLFzKJnE/xCvcd7+IVSA9/HqtPndgiKjvXA368QkEHiUvG2HiG0IL8zOnWL1cNvbmvRVUIG2c8tBXyQ2URVhE6yG7YacWZlDZ6sr7bgQVa6cdIyVRxVnEdMP8YT+G6268mOMN8RnTTMAe3mX/LEVD7VLNkUnuwfgAefid5H3y+dTSRpJN65TxbCtJ7kfQGADYKVMXA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AtKGQwgBgw7khvz/Xjgj6cdHE5756vt0aD0VhtU6nnqz6D0F49SsFV+XnPhs5sESv18tcz8YeajGJ5Ogm2atiWBM59MxrHGR7uZWtY3wMUxcho7AiZj3EsMKzUD4rqSum7UFfZDQNHx2fRsYh1XY021QzdEmTOEPc5IWT6x8um8JIVOFjognckgJ2S81QyR2yKjlfQJkPdLqqVlmzMS4gVzG4/XZDQwf6GOKGYc12pL9wU3LT2QFUTPdhY0hdndN/ON3q03rn3ELlGQx9N525oVWnYilJ+wSqcrVOT4hV2giFcMyEdL1MvajWhUA1rKIdbUP7VshscfZETvOBhdkOzsYxrqUloF8stF3sdo5H+pTHBH+ZuOcOgH7fPG/bvzvw3qGITwIQeVdjqNtbSRGOUpZRWlU7SZgaJhWbTyro2qIdWzuyW57DI4tkqMTxX9k
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:14:53.3408 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a309861-1e6f-4ce0-8461-08df670dc440
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8455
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

The address check wraps a bare SOC PA in an EEPROM record. Without an
NPS in retired_row_pfn the record looks like an EEPROM entry with no MCA
address, so the TA is asked to translate PA 0 and the check fails.

Store the PA and current NPS in retired_row_pfn so the UMC block expands
the row from the PA itself: UMC v12 uses the NPS flip mask, and UMC v15
reads the PA from retired_row_pfn to query the row cluster.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
index f978e8defe04..ef9ae0a3c668 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_umc_v15_0.c
@@ -164,9 +164,9 @@ static int umc_v15_0_eeprom_record_to_nps_record(struct ras_core_context *ras_co
 
 	/* A record holding only a SOC PA has no MA or channel yet. */
 	if (!record->cur_nps && !record->address && !record->ipid &&
-	    record->cur_nps_retired_row_pfn)
+	    EEPROM_RECORD_UMC_ADDR_PFN(record))
 		return umc_v15_0_soc_pa_to_record(ras_core,
-				RAS_PFN_TO_ADDR(record->cur_nps_retired_row_pfn),
+				RAS_PFN_TO_ADDR(EEPROM_RECORD_UMC_ADDR_PFN(record)),
 				record, nps);
 
 	memset(&addr_in, 0, sizeof(addr_in));
-- 
2.43.0

