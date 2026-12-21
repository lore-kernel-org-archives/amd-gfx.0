Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB9D606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 14:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LbwCUaJo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5AC710F6D9;
	Mon, 21 Dec 2026 14:40:32 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9058B10F6D9
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 14:40:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jhohSuKPJEtHsdsKdecJCPZ+0da8P5Z7w3DJyVcHlwPf1Ir+E2Xo2d/DbQUiieHnVsJX14HhHXcYxz7qkrG8IK6Ee3Pckbw2mNo+meEyeXLVuY2e14Xkig2FFs39z9Z7p/DrWfj23E9hLPo5ycc3UWWkUGG5NM5E81JJxoyUFhSM+faKYb7EQkjl7xCHx7JOo4UhBFJvYKtQWt+NUzpDDMKcZFZVVs8Ran/bA717Qh9+8hFVCyLOVMhVLLysWHPY1o78BkMgrCTNNtrb7MOco16RoHeo78xZ7jv1wJLCYG6b33Nba4ItfxclB4zFt3fG5EnmUln97TJXYYvALYJN1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=adZ6OXmkmrFJ7wtUmLf+syWovvnTihth9ZnuQOMDFx4=;
 b=k72btG3458nBmUlYDORh5IMOQH5WoWfKtBZ/Q/HsLHC6nRDPNh2xFlPzqS4EDl+eeUEZJuv2kkaqYI5OR03TafV8K1bSX5V0N/hxNKMMaWp80z7iQm4IKs7bW7Py00WgosBPnLrWXJB3/Dn+Qltx9AyAkDIsKVGrO/k1kmJkR/Pz6/E7c1kCPiiMgke6TLXzUdMg7xVPPs2HLvYcvIF0OC/v06+HCmMOs6FiFqwg4qdSJeFXQvQjQgaotRQPawj4zEgHVA8KceJO8C10vNK6KlCJHg7CZfPfQNmp6yUtSSInjwTeQc3yRpZtGGJIbrBkbBtj3RU/3kfS0RifISBllQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=adZ6OXmkmrFJ7wtUmLf+syWovvnTihth9ZnuQOMDFx4=;
 b=LbwCUaJoVSBRBBfriQsEn1UrcABH7SBeOg2BYFUfd44a6p6VP5t43wKvnbH2s2HYy99Wi68JgMAAxEN684CBNixKVeHghActZPVwIib8la3rd+cWZWs8F0x5Ex+noG+mRxcYPdSUObHrliBSqFjS9E92QGnVysEs47Tqyq18RxA=
Received: from DM6PR02CA0116.namprd02.prod.outlook.com (2603:10b6:5:1b4::18)
 by DS0PR12MB8317.namprd12.prod.outlook.com (2603:10b6:8:f4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 14:40:19 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:5:1b4:cafe::a0) by DM6PR02CA0116.outlook.office365.com
 (2603:10b6:5:1b4::18) with Microsoft SMTP Server (version=TLS1_3,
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
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 14:40:18 +0000
Received: from mkmvskvorts01.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 08:40:17 -0600
From: Victor Skvortsov <victor.skvortsov@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <lijo.lazar@amd.com>, <Yifan.Zha@amd.com>
CC: Victor Skvortsov <victor.skvortsov@amd.com>
Subject: [PATCH 1/5] drm/amd/pm: Add smu_v15_0_8 VF exclusive message
 definitions
Date: Mon, 21 Dec 2026 09:39:41 -0500
Message-ID: <20261221143945.8453-1-victor.skvortsov@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|DS0PR12MB8317:EE_
X-MS-Office365-Filtering-Correlation-Id: 11d72e9c-28a2-4cb1-a6eb-08df5f7055b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|6133799003|18002099003|261028144727099003|261022113327099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: HfOg3dDzqkm+80Wsw1lPxHGfLURB5bh+jRGQG4tcZPuy6Y7dE4wd9+9Xy7/wNXJCp5Ok1BHxch9DJTXW1//+GlPTPvLoTExNfvoELzTUYHkh9Y++6hXjgH3pyReSX88zi5QzCetTTD7dDqOercRJ/kAOE73/vjF7PM6GcCFEJ4oo+mno/rKtWj/hYMvMiz382p5BDi4jwRIqSSvaaEREtBgIH7KbgG3rNSR40/lsfaZTQuK2l/DOFsVFjTYh9nGvtwpuWHHv1w0TCrnFmdLtXQYn03LE4atWMqR15Ss00q3+XwH4SXqKqFG4wQ1I6+Q1S6MKJ3b2TXMcOXoH9BdgUPa1l4jYYzqrT2TpAs0LkvW0Bs9OH4J+wncVXdQevlIRCgbXnpR4lY/TfTKRIsdzn69kWWti5giPAndHZoPAqh2+TFcb8R+fTeXrsBt+KLkSxL3CIWpX7n3BdELQwZBtu9f2Pr5ayqqkEPXx14V24edmfcVQglZgPHAr4mHU03nGwH/xhhkuv8OhHehfLECdF6y9eU1w7jlL31YbFsIMAcJQRV+ALUafgAcgD+ezp0CPyYDi2yr1a14/vQUdnlCIOg0bNu4M3qSABbwvG1uNZyJpQ8uzhapIzNUnR9K8Dq5tg1XXVTwm+f48wK48qaAnWS5UuI8n+U4H2acbYHEuIF4bBjejatIQSmoJBDoyKMWBg7svPVKFlo+J6YzaQWa9Ew==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(261028144727099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: g9ZZcZbmHdt/uFKfPZVrHyahReiI+FqVz4HWC/KAMJsmahpXT/RawYkyoV3TbPcrBl0q0paH/5P8kEkxOu5NbrXQwnq5qkSWDcklNyVzvuQCGSnQxoONAXL08PX1sraLdFBkOs38O8ZY+hNq4A7aaocmDn7NXiJVRjDgiGosA9wlWgP3tbRyknpr2sPz27q783VAXJ0xYqbsBjqjtKpoiraoEhi/7TN5FQlRVVE6hX+TffvsVjF9yyr9eLRl7tKfJx/bCdlDliFSjZAeoQSsx1Js6RcP7G8GgYucDbnGLNE7relfUcq9U3e6xEJrVTTVcKoKBuTkqxbHp7IlF1J6qmn5RM+9+cR6sgxzZsQQu3ewte66SEoU+j/6fYr7LccehG6zw63knWCKF/EaN8K4hPfxFw43fe4wVh7uUP6S0DzawE4MJk97qX6BIRSrYbq1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:40:18.7284 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 11d72e9c-28a2-4cb1-a6eb-08df5f7055b2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8317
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

VFs are limited to 1 arg mailbox register, and cannot use the
regular SMU_MSG_SetDriverDramAddr & PPSMC_MSG_GetEnabledSmuFeatures
messages. Add alternative message definitions for VF mode only.

Signed-off-by: Victor Skvortsov <victor.skvortsov@amd.com>
---
 .../gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h   | 3 +++
 drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h               | 1 +
 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c       | 7 +++++--
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h
index 888261c26409..3c62f4d656d7 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/pmfw_if/smu_v15_0_8_ppsmc.h
@@ -83,6 +83,9 @@
 #define PPSMC_MSG_SetSoftMaxGl2clk	                0x32
 #define PPSMC_MSG_SetSoftMinFclk	                0x33
 #define PPSMC_MSG_SetSoftMaxFclk	                0x34
+#define PPSMC_MSG_SetDriverDramAddrHigh             0x3D
+#define PPSMC_MSG_SetDriverDramAddrLow              0x3E
+#define PPSMC_MSG_GetEnabledSmuFeaturesSelect       0x3F
 /* NPM limit setter; NPM reads are served from the SystemMetricsTable. */
 #define PPSMC_MSG_SetNpmLimit                       0x40
 #define PPSMC_MSG_PrepareNodeForUnload              0x41
diff --git a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
index 31b4ef025351..0ed9b4039186 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
+++ b/drivers/gpu/drm/amd/pm/swsmu/inc/smu_types.h
@@ -38,6 +38,7 @@
        __SMU_DUMMY_MAP(GetEnabledSmuFeatures),	      \
        __SMU_DUMMY_MAP(GetEnabledSmuFeaturesLow),     \
        __SMU_DUMMY_MAP(GetEnabledSmuFeaturesHigh),    \
+       __SMU_DUMMY_MAP(GetEnabledSmuFeaturesSelect),  \
        __SMU_DUMMY_MAP(SetWorkloadMask),              \
        __SMU_DUMMY_MAP(SetPptLimit),                  \
        __SMU_DUMMY_MAP(SetDriverDramAddrHigh),        \
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index 089227c00b95..af86c882a0c7 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -101,8 +101,11 @@ static const struct cmn2asic_msg_mapping smu_v15_0_8_message_map[SMU_MSG_MAX_COU
 	MSG_MAP(EnableAllSmuFeatures,		     PPSMC_MSG_EnableAllSmuFeatures,		0),
 	MSG_MAP(GetMetricsVersion,		     PPSMC_MSG_GetMetricsVersion,		1),
 	MSG_MAP(GetMetricsTable,		     PPSMC_MSG_GetMetricsTable,			1),
-	MSG_MAP(GetEnabledSmuFeatures,	     	     PPSMC_MSG_GetEnabledSmuFeatures,		1),
-	MSG_MAP(SetDriverDramAddr,		     PPSMC_MSG_SetDriverDramAddr,		1),
+	MSG_MAP(GetEnabledSmuFeatures,	     	     PPSMC_MSG_GetEnabledSmuFeatures,		0),
+	MSG_MAP(GetEnabledSmuFeaturesSelect,	     PPSMC_MSG_GetEnabledSmuFeaturesSelect,	1),
+	MSG_MAP(SetDriverDramAddr,		     PPSMC_MSG_SetDriverDramAddr,		0),
+	MSG_MAP(SetDriverDramAddrHigh,		     PPSMC_MSG_SetDriverDramAddrHigh,		1),
+	MSG_MAP(SetDriverDramAddrLow,		     PPSMC_MSG_SetDriverDramAddrLow,		1),
 	MSG_MAP(SetToolsDramAddr,		     PPSMC_MSG_SetToolsDramAddr,		0),
 	MSG_MAP(SetSoftMaxByFreq,		     PPSMC_MSG_SetSoftMaxByFreq,		1),
 	MSG_MAP(SetPptLimit,			     PPSMC_MSG_SetPptLimit,			0),
-- 
2.34.1

