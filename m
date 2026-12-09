Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46547606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A9pbNPuD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2FC01125CF;
	Wed,  9 Dec 2026 19:11:20 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011017.outbound.protection.outlook.com [40.107.208.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B99A71125C8
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:11:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IfNlhYhZRGtzkYGDjueML1OQELYidPAMeMvyjnroimZChi6Mt3yTRMsH6XEHqeopfktFD61dmx/oyvqvt4XVRz/rC00DkVHCMaQmwS+/bKQpvZMg7BmHWGYpAZwEouefAQqx3dq5m9P8rSAjNZRrB/srnML9+TxS2eg6fVugumvMba9GDSSaVC5vSiSDiU1V9bX8HgSPTIcGPWvhwTk1b7HBxObyCvAqah7EfnOrTKU+VPyFfexZrLZJ++++HrjAaG4lrclcwzliavV15y5JYSed+osEQC/F1ODPV/wEI8FPzeoVVO1y0naZrGAnpSRdvN6HjVbT6D0ay6JzMFJe8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iXKXSuRw+FzXOV6NWqDdIrYlpyCSolB/WBiBe2Bx/EU=;
 b=hXQiM89+GZ1CvIVWkDfOPRymVESHLB4a0dpFH6cdKRZeHyOSwsuNZ9dZovOFOaA4OAsifwr9CFeHxtHsmeBZs04GVVNZWOzAeuwQhnEhlRRJP6ubvsokvjjFk3pjVqfY0uFCwoHGJ2+bxAt0Uu4EJmH0xSXFwL0DVN55qtyHCDJ3J4Kn3AIB5hCii+aYBoGWZqRo77KiZh9jJLkXP+ICg5D0ulrpkVu4Hk9w5tgu0RMF/B24m/o9nFNkdvcrxxdhlGamGk50Lu0si43aeHJrmE2C5UKiWDM/7c63GIHz6orvRORo4n5Uq8PW425h5X5z3bOc8fc6INI4Dv311EK7HA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iXKXSuRw+FzXOV6NWqDdIrYlpyCSolB/WBiBe2Bx/EU=;
 b=A9pbNPuDHQUarYPcVZ+MypnEHh/El6k7H1CxORwvMlVTfXMxzpXAwrb5h7FjcpeIc7pNn9WoKDTGogzH7CO0HUTcZGFvvLbzEZAueqDV62a5z0y9z3+D1QQgPJd5Hdb7IHr9UPFzW/RwU8yA7V/abur8fmWy1PgBf1WJNjLS/Nc=
Received: from SJ0PR03CA0166.namprd03.prod.outlook.com (2603:10b6:a03:338::21)
 by SA0PR12MB4397.namprd12.prod.outlook.com (2603:10b6:806:93::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:11:09 +0000
Received: from SJ5PEPF000001EC.namprd05.prod.outlook.com
 (2603:10b6:a03:338:cafe::a2) by SJ0PR03CA0166.outlook.office365.com
 (2603:10b6:a03:338::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Wed, 9
 Dec 2026 19:11:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EC.mail.protection.outlook.com (10.167.242.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:11:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:11:03 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:11:03 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:11:03 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Taimur Hassan <Syed.Hassan@amd.com>
Subject: [PATCH 51/52] drm/amd/display: [FW Promotion] Release 0.1.88.0
Date: Wed, 9 Dec 2026 14:04:39 -0500
Message-ID: <20261209190716.1867917-52-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EC:EE_|SA0PR12MB4397:EE_
X-MS-Office365-Filtering-Correlation-Id: dfb55860-1209-49f6-805e-08df56282f11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: abIT8lmvWc0iuPngpOJ4efYa8JmVmjzHlnpBMi5Xx2YLBelovApQg7AG/uLBVKwbBAdM5+Fem2fUJdr2CRySwK4WoloN5SdpnrNEEFL2NVl/2gjrGtI09G1rF9agcUNnnGM1Xjawe6lapbblqeB4O0Ec3lv/+NHJHHdJoDV6iONqLeiOq7oC6DnrA1+9PZekyOrHkyBDQeyoJaR8edb6YIHot5dWB4Z4DqONe671uTCwfueVDbLvCIpICtNqWEYmC4Y49hEF68JS9FRzxaSoNNl/YMixMgIk9xMCiAdFQg65EJUAKeBW6oVm9s//k6IiS4IgA6EBQ37Tm7n6D6p3WrNbt8xufGof5DImJMq13RAqefmLyFtAfFRVsCh9HUFhciUdQWBMTWLdw9Ak6gVgjpBgS1mKYnhMtlQsnJW4yEX0w0W9EWRZoJqbQDWrLv1Mmd6sRtWGcv8jalbGGynTi6FNrgvvYYbk//6teDrsV8oWCQ5Rk5Kk2cMYVP9EZr+qNd4wmSp2qzCkq/arKvOYv0wbNArk+WBNCed/wNHk29PrQksGRG242RdANg4MY4oUDc56JoMLdbmwqeK5rRi+PRrF6zuNySkaA5ohjDBYPyC4Eib2x27DTmRPDjfZbcqLpEyfxK8ncLg3Y5GL29inwTGupnjUJk3kZvfQw6AXBBn3QvPi06wX9t7P6gC+BGIFvkjZqQrM9W/qnORqgAHw8w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: htL8T/TVIQrKp5o6C//jxIyjcW0J45J2y5U31kFueO2rnhDobGzoVzMxDyLutZsfEaiTaVSp5HcSGzns/N5IAN9457wZZ8dHSD3wn5aFHRdjZYd42KwKb/D0B6ap5AzHZtrz7v+07U2wKf1j3K5UEVtV+FQgHzfS0a9pRvwShAtMV4TwGIJUhmfwiBcFoqqXrgNSHJqa8EaACn63ZJ+OKvQGf9saWrdbuxLHYxvX85xxycSaPXHuZ0a+tvGC4uozjWc0NlFvjevNlc5XpeHROkUZJeZlOWUQshvMTsZksmXH/xaBVD3gF8Hxd4tqN1FDORqbLuaCU+YJGA56C3HSBK6d8BgsPqmmjsJIX2E9sKn2ApEFISku5LwnrYlPpG1TZ9lrONLNP8qvGEUKb4QqDeWNl3Di668IYFGh0ijXkHne12bB5sGhXKqrRtV+i5MC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:11:09.7553 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dfb55860-1209-49f6-805e-08df56282f11
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4397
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

From: Taimur Hassan <Syed.Hassan@amd.com>

- Add Smart Power OLED pause command

Signed-off-by: Taimur Hassan <Syed.Hassan@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 .../gpu/drm/amd/display/dmub/inc/dmub_cmd.h   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dmub/inc/dmub_cmd.h b/drivers/gpu/drm/amd/display/dmub/inc/dmub_cmd.h
index 36c75c6a0764..501d4ceb3158 100644
--- a/drivers/gpu/drm/amd/display/dmub/inc/dmub_cmd.h
+++ b/drivers/gpu/drm/amd/display/dmub/inc/dmub_cmd.h
@@ -5408,6 +5408,10 @@ enum dmub_cmd_smart_power_oled_type {
 	 * Get current MaxCLL value if SMART POWER OLED is enabled.
 	 */
 	DMUB_CMD__SMART_POWER_OLED_GETMAXCLL = 2,
+	/**
+	 * Pause/resume SMART_POWER_OLED HDR SDP updates while driver programs VPG.
+	 */
+	DMUB_CMD__SMART_POWER_OLED_PAUSE = 3,
 };
 
 /**
@@ -5422,6 +5426,23 @@ struct dmub_rb_cmd_smart_power_oled_enable {
 	struct dmub_rb_cmd_smart_power_oled_enable_data data;
 };
 
+/**
+ * Data passed from driver to FW in a DMUB_CMD__SMART_POWER_OLED_PAUSE command.
+ */
+struct dmub_rb_cmd_smart_power_oled_pause_data {
+	uint8_t panel_inst; /**< Panel instance */
+	uint8_t pause; /**< 1: pause, 0: resume */
+	uint8_t pad[2];
+};
+
+/**
+ * Definition of a DMUB_CMD__SMART_POWER_OLED_PAUSE command.
+ */
+struct dmub_rb_cmd_smart_power_oled_pause {
+	struct dmub_cmd_header header; /**< Command header */
+	struct dmub_rb_cmd_smart_power_oled_pause_data data;
+};
+
 struct dmub_cmd_smart_power_oled_getmaxcll_input {
 	uint8_t panel_inst;
 	uint8_t pad[3];
@@ -8300,6 +8321,10 @@ union dmub_rb_cmd {
 	 * Definition of a DMUB_CMD__DMUB_CMD__SMART_POWER_OLED_GETMAXCLL command.
 	 */
 	struct dmub_rb_cmd_smart_power_oled_getmaxcll smart_power_oled_getmaxcll;
+	/**
+	 * Definition of a DMUB_CMD__SMART_POWER_OLED_PAUSE command.
+	 */
+	struct dmub_rb_cmd_smart_power_oled_pause smart_power_oled_pause;
 	/*
 	 * Definition of a DMUB_CMD__REPLAY_COPY_SETTINGS command.
 	 */
-- 
2.43.0

