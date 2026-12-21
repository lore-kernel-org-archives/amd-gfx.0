Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4081F606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lxViEQiI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8BDB10F6DA;
	Mon, 21 Dec 2026 14:40:34 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010052.outbound.protection.outlook.com [52.101.46.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C4D610F6DA
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:40:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NMqQXzDdZ6ueyrWrAh+EKlc5xG630SDSOT4+hxr1JdQgFI+99RVbntyYuiPkb7WxNZKbcdCWPjhKFSt4QRBhOsL7DvRQtd1y1TAPn59VmLGvnXfwFHOgxQFsfOH7IpAbUzDKZqvPjy+mOYQeZ5pz8DAdjEM7wXjhDIwEWyr7udg3jiWDGJCQuxEoH0QeZvepy+7eONEcXmuY98dPazJOoYDgLS7e5pevT8UXsMKtgFjqIVtIps0IaQ12xGadygdNS6B1cK2fCWod8K3R18IeUvsD5H3f/0QyJvk3u5arSYzHOsWwLxwrOJaB3iZ3oQWZWYMSrFUrSypdcZCrQfVHsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TtlmLGiKStWWFeFylzS5agpPIyxG+8DPDfYdrt78L9U=;
 b=ha+2CUfpB5CjqmO5mfGsAMAdEiRMH78wv9xFDphRexU9UMgqYU+5WOe2pDdHqrmXfq/6ludqJ0siFcIlXAkmsvyPjZ6gE1nW6ilHEubSx/3TL/G++0H7ciftasphy+Ie+u3kOA8wTFPLucclQKSYH42UMw/wShrgrFn+iMMiAG4SjqsAIFPM7K9AHuqCv7K2c9XJjTrhWPFN6uXk72kiOwAcRKQbopO9vdJXVPwHLFXvBsjwodGx+4Ltl4/d9Gk8xFbxhHr4zAP4P4c8V7pVapGmN14PgID30rWc55KdVns3xAC12BFnWTvOZ3Whd2ACbAhFQO8cZ/d3Oz5O4O7W5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TtlmLGiKStWWFeFylzS5agpPIyxG+8DPDfYdrt78L9U=;
 b=lxViEQiIA2S+Leoa0pRxxJm3ELZtS0bEKJjamp6iOr3XNky0HWKxrymoV9jqssuekOJTDfUN+T8/+0fqbq8ksmFWe6MBsUFaE0dZI/CxD9GHIQQbrHD9CAtEjsEfZCw6JPzRnIEbHGPMOM5b9GgnN8SX1gAPMc1MX0yRFRLpizE=
Received: from DM6PR02CA0135.namprd02.prod.outlook.com (2603:10b6:5:1b4::37)
 by MW6PR12MB8758.namprd12.prod.outlook.com (2603:10b6:303:23d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 21 Dec
 2026 14:40:21 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:5:1b4:cafe::6e) by DM6PR02CA0135.outlook.office365.com
 (2603:10b6:5:1b4::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 14:40:19 +0000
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
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 14:40:19 +0000
Received: from mkmvskvorts01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 08:40:17 -0600
From: Victor Skvortsov <victor.skvortsov@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <lijo.lazar@amd.com>, <Yifan.Zha@amd.com>
CC: Victor Skvortsov <victor.skvortsov@amd.com>
Subject: [PATCH 2/5] drm/amd/pm: Move SMU_MSG_VF_FLAG check before
 num_arg_regs bound check.
Date: Mon, 21 Dec 2026 09:39:42 -0500
Message-ID: <20261221143945.8453-2-victor.skvortsov@amd.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|MW6PR12MB8758:EE_
X-MS-Office365-Filtering-Correlation-Id: 884b7f35-c939-40d0-2a1e-08df5f70563a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|36860700016|1800799024|82310400026|10067099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: gadA7//cVBWgIsY0OJ44y8ffi4/Clgij+iXU8TgvgRh7YdMou/JajovvGlsEX7TqazuaT+lEVW66YUaB222fs92m7RIJuLw+e7reNAImN1yo652/Th1Lfd3ipKyGVq3gPWs15iIU0MJ2pGB1f/nxyDuEr1nJV2SnuflB1lg20rV3MW+sYTXwzkcYqNE9ArsnyHSe5216axeZj60G7/t3H3lU760cG/uN/spRr7oC2nzokY1cL11mCKneGM6vXuXrXXoUJ/Kp/GkqD4pUZ8pq2HTuSIRScA4LuLjMbgaVaDj7+SyIFc0TxDH8M9eAcLpx+bBymtA2Yzm/CRzpLbJAdFK+XmrPpFHlYxg5ELaAleLl262Q1QBRK7pTtuz4OT3ZNIbe4Qyu3ixW9nS64Im3x+Oof0v6sHHwARmnw70lwjUx3fRH+6lazH15DhtGoCc2YSK6v1mCXBF7kcep7x5RQOOBK4BNIkf9cEphHn7Vd723ne3ri/YygAlK76rKrTIXRIcLpYI/Qn+7rbJ8rFlw+JgRECydIEFrlIoJZod8noEgxSeIAWMRSPraF5lOd1kRfL8OH+WdTNYaaTtYZKVHhFj/rjLanVs7nAep5lQqIKdne8Kzw+hYZiuDEhiWuBvdO9Cu0F3zBcHqgvWH3gKOs8dhqdzWWbNZZN964hKuPie8q5f7RWjgT8mYnlr3OEj0pYBQLaqC1LxGsvKCNYXStw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(36860700016)(1800799024)(82310400026)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T56jvp/6kXte0KZ1zgHd0gDqF+bhwNUY0Ewhy1K17/hWsJUEx1MMtiGDmgFt7mntYW9R3sKhbzP0uCJXLRfhnGTmKDqtP+hvrApN0PM5LldYTlRKUfJH1tRTR+kk+wnRU8jdKwc7aVXuf2D3JUVvzvZdVZNPigGxXGRH34UG3U+Aiz1idXQm3ozRdVLUbWI+hjUBjin4/qVuaOrkWlWV9xNhjOd+cjBtVwsLOmjmUuVr3MDUNn/1V3UOQToyStz0zihXvs0ou+nUngXKYqcBuT3oIf3ko8XxPEk3TrE6w5kygh469VBPa0z+0wmJp/9c4yu6XZ+swU8mQ0KgqYxwSDzBkA+oyunkzoJ49cGYalPePOK1uzhKbyDRbe5UFL/Ikcae5dKlJSgIgaph53ECmlVnlet1qSYJWY3J2XSAvM2qo+wzOZBDrP1sCCVS9lPW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:40:19.6181 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 884b7f35-c939-40d0-2a1e-08df5f70563a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8758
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

The max number of args can be different between VF and Baremetal mode.
Messages that are not meant for VFs should be checking the arg limits
after the VF check first.

Signed-off-by: Victor Skvortsov <victor.skvortsov@amd.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
index db235ef62789..326562d7597f 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
@@ -501,10 +501,6 @@ static int smu_msg_v1_send_msg(struct smu_msg_ctl *ctl,
 	if (args->msg >= SMU_MSG_MAX_COUNT || !ctl->message_map)
 		return -EINVAL;
 
-	if (args->num_args > ctl->config.num_arg_regs ||
-	    args->num_out_args > ctl->config.num_arg_regs)
-		return -EINVAL;
-
 	mapping = &ctl->message_map[args->msg];
 	if (!mapping->valid_mapping)
 		return -EINVAL;
@@ -516,6 +512,15 @@ static int smu_msg_v1_send_msg(struct smu_msg_ctl *ctl,
 	if (amdgpu_sriov_vf(adev) && !(msg_flags & SMU_MSG_VF_FLAG))
 		return 0;
 
+	if (args->num_args > ctl->config.num_arg_regs ||
+	    args->num_out_args > ctl->config.num_arg_regs) {
+		dev_err(adev->dev,
+			"SMU: too many args for %s: in %d out %d, limit %d\n",
+			smu_get_message_name(smu, args->msg), args->num_args,
+			args->num_out_args, ctl->config.num_arg_regs);
+		return -EINVAL;
+	}
+
 	if (!lock_held)
 		mutex_lock(&ctl->lock);
 
-- 
2.34.1

