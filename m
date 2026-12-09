Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED162606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZjD/IbCk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A05211230D;
	Wed,  9 Dec 2026 19:08:15 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010007.outbound.protection.outlook.com
 [40.93.198.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F60D112576
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+7bGpbjlvsj0tF+Vu90vI0tUghBcy8BBtd74F0rb+IrqKSr2G6JPfB2JAizwqVVKBDjCtlsXJNU2g3HBZik5F1eKopbWjhc7hsQN2Z9uOLcm3EdNqpByI7aowUqzUJx3NqxHiyH8mP93LdaMekwbZRP1Me+oBgUeX5YPyJ1svpdBbjCHRUAOBTleFp88RWTlgKr7lJ5QfA3bnwDHzybCZqpia2HzHk9wHFhrbyFj3wBvqooM8JcpyFP8r6AEOB2BSPB3xpdq6e3ZGWmseB4/hBi+oCNrfIJYGFOBSCHCxuoGM4lIjoWIrdWO4GnflBNp7lR4tcyXsQvW6He3oXL4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3jqzC2Yz2NzUdwA8wm7bxZ8jbkKN4KAG2EMvplu+Hik=;
 b=IxHOKU/9hP+ZpiKNSMzK0SQg9LON3hWcoL/xQndaWKK2Ryhec4plj3nEHPt2oKGVrY7GWev4oxkic18Y78qFA9KluYtUouVs89UkL6yrJKuzSJErBcCNk/y0kDQba9amrARIm8TpTIuAP0KruYwBKgP8es18DAiQkcQ5zEGgbtyKcIazwB+mXe7F0dxg0s9JUGwZmj1wjMAZng0duxkdvJDfzBtNfjCY/bqHMXwz57sqxBQ8OaCg8tSF+/VzZLl1hsFemzzHM72g3ry3tjzPqtim7XRE452JvJSQusDnZ7GpIsgPE94jCeHdD+2ZkiL9OYfVMioK7dzLL8oR6M5Zfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3jqzC2Yz2NzUdwA8wm7bxZ8jbkKN4KAG2EMvplu+Hik=;
 b=ZjD/IbCkN8P801n39+iVw2J3cneUeAAlZHNmkVs7PgxV9WkNEFe7WJxfEBjxD/GC8PSj5VC3oUEarlu16oZL1E7eMF1oG9awE3SAbx4p64AAjZtEO1Gx80gFtjrFsSqFzcoBsuPpMp4Z+ap3XFMLA/Xy1aV61VY3jv3UP5tH190=
Received: from MW4PR04CA0166.namprd04.prod.outlook.com (2603:10b6:303:85::21)
 by DS0PR12MB9273.namprd12.prod.outlook.com (2603:10b6:8:193::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:08:02 +0000
Received: from SJ5PEPF000001E8.namprd05.prod.outlook.com
 (2603:10b6:303:85:cafe::3c) by MW4PR04CA0166.outlook.office365.com
 (2603:10b6:303:85::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:08:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001E8.mail.protection.outlook.com (10.167.242.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:01 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:07:57 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:07:57 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:07:51 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 03/52] drm/amd/display: Validate link rate set index in
 edp_ilr_write
Date: Wed, 9 Dec 2026 14:03:51 -0500
Message-ID: <20261209190716.1867917-4-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E8:EE_|DS0PR12MB9273:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b7b0c70-4146-4758-d596-08df5627bec9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|18002099003|22082099003|260925022911599003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|261021123027099003|261021121427099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: zjEakwLzdnY/tIzgwgSYRM0K1O68B8E1sDSwQMp3y8DLnLUqvNdjwxf7CiEmB65ybJ6BNNzwTe4U4uEChiaoeVkqNdDpNQngZlUExLJk/uMzRMQfcTruRsOjMkcBh8vfxM0aTaOZSoEPnOIT+5zGNB62pz+Nc3fhb7iF0270lybR0/l+5f5RSQZ1oxjl0j1bksy71iTLKwUkvTZju/8Z4+SG8Dat0vGrl0B+XeDmFev5op93qwzjyTOcZ8riiwiLFAALDR+UxlYF56w1QXbPz18zL/pQuCUCAjkKM++uqSFDL9Jzzzxx3rKWXwBBF3cdfYxpHecEFNXF7TNv9P47Ey9IDQ3rzMgj7m4mjoKAIW+uCJge0lasEbJOXPadxWSAtqov8WK0Yi0AH8+oSqXeIAWEDdjmEqxWkAi3gZFy8sDZKtkAQxRAtyaVXM+Ga6UwOaFt7xSsxobXIbb1MZhGjA792Dm0X0ywPnv/2LqJoSk2Q2gekl2xfY3OBaB/AnxGzoFxA+Lm9X+3cQY0qoxgknlceSsFDRM05VkPQ2b8t+URx19Qy5xQzOqW861dKCSdlyGu+FEdnZWrlphRFb+zk3DPOTxcs3LZcHD8yfHLCTlJ5uuNL4MJxO64d2jo1YGYPDL2cFZvRsfi3nMF/u1xsKi7Nz6ub7wrvNrFHA0o/Vcchz89swqkgC3K4bzJf/NuuJeGP8M+zUnYogk/2nywiA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(18002099003)(22082099003)(260925022911599003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(261021123027099003)(261021121427099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VTkJZR/A+zdQLjebIRjW3hxaAVHciIGRq6Z05JbdRyrQ3OeZnbg8iV7gsqpLqheNgQYyH6wbgZxAJ8CIJDTeON6vIrERoVXKKEdhRa0S9WVIPnopkvS5RHtBuc9+t4bJ7VQr14gLBygYy0Yj62wjMDPsTYC9XD12BxUCZOKB1nssf9SIegpGerunCrL53mBXX4EWfDtOuo2dtLHGiqmTQ0ZRGB/T/wCFX8tOzWyYg/jG25VQKD35yFhALtvTFHhmfFddWO2UfOIN2KUWt73kLbUfvuWB/nzX7zQohJVk13aICk5RZTSUDUvs0f7P6w3eTMi/nwo2rrZ8b22vlZsvWJ9BUZmo9vlG8M51FcOxmACka9v1QMPWaQBkUJCq29AKbV7X76//QtpgsOu1Iuzvs4Gf3tzvcoyB3AV2FB4CrORKOhzzWkbqlWT3lLRDvl5+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:01.3754 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b7b0c70-4146-4758-d596-08df5627bec9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9273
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
edp_ilr_write() bounds the user-supplied link rate set index only from
above, and kstrtol() accepts a leading minus sign. "echo 4 -1 >
ilr_setting" makes entry wrap to 4294967294, so the reads of
supported_link_rates[entry] and [entry + 1] land about 4 GiB past the
16-byte stack array. A single-argument write leaves param[1]
uninitialized and reaches the same read.

[how]
Initialize param, require two arguments and reject negative indices,
so entry stays within [0, 14]. Invalid input takes the existing
rejection path.

Found by CodeQL (CERT-C INT31-C, INT32-C and INT30-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index dc7d5c19eb6c..0cbcffad0a2d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -3837,7 +3837,8 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 	/* 0: lane_count; 1: link_rate */
 	int max_param_num = 2;
 	uint8_t param_nums = 0;
-	long param[2];
+	long param[2] = {0};
+	long rate_idx;
 	bool valid_input = true;
 	uint8_t supported_link_rates[16] = {0};
 	uint32_t entry = 0;
@@ -3874,10 +3875,9 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 		break;
 	}
 
-	if (param[1] >= link->dpcd_caps.edp_supported_link_rates_count)
-		valid_input = false;
-
-	if (!valid_input) {
+	rate_idx = param[1];
+	if (!valid_input || param_nums < 2 || rate_idx < 0 ||
+	    rate_idx >= link->dpcd_caps.edp_supported_link_rates_count) {
 		kfree(wr_buf);
 		DRM_DEBUG_DRIVER("Invalid Input value. No HW will be programmed\n");
 		prefer_link_settings.use_link_rate_set = false;
@@ -3897,7 +3897,7 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 		return size;
 	}
 
-	entry = param[1] * 2;
+	entry = rate_idx * 2;
 	link_rate_in_khz = (supported_link_rates[entry + 1] * 0x100 +
 						supported_link_rates[entry]) * 200;
 
@@ -3907,7 +3907,7 @@ static ssize_t edp_ilr_write(struct file *f, const char __user *buf,
 	prefer_link_settings.link_spread = link->cur_link_settings.link_spread;
 	prefer_link_settings.lane_count = param[0];
 	prefer_link_settings.use_link_rate_set = true;
-	prefer_link_settings.link_rate_set = param[1];
+	prefer_link_settings.link_rate_set = rate_idx;
 	prefer_link_settings.link_rate = link_rate_in_khz / MULTIPLIER_TO_LR;
 
 	mutex_lock(&adev->dm.dc_lock);
-- 
2.43.0

