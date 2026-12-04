Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041F9606A32D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fo+0NbGW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97A84112EB7;
	Fri,  4 Dec 2026 10:56:20 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010027.outbound.protection.outlook.com [52.101.61.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA5C2112EBC
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:56:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U9jhsC2YBnacbKwoDBm+BziOf4uVbQ1Ll5ZaG9qqlwlZd3cz94Zi1I5GwMNpZIVn1/P2zFF9HU8DTIgxceYJbteoFivmzj2YwxXOP+GG6C4UlPSNyhh3gVMjcrlbydRWOzhZ3AUhjNLIXYJygtkg9T7WNqEDSLLX0vNKct/F76Ayvi16ahIl4GCzedZNwKIHKE9VS2ePfXGUNBZXUv4YBKyqfY2o/p2XG3jQ0Q4QB0OqG+ghjFVWzl/ewq+bmu0UqXZv3MWJ7hnQQN1SxxxdcvnyOuqUOhKoRpmPHCJJhmHl/TeFGKsFYG6uZBeKyCaSV7e065CamrWjL34kqqXmuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qO45cVI/pEKDwJS3PslXR/jji6eKjQrK4f6/jngG6qk=;
 b=REG7zeA2IIdOJ502lkwYXdpjzyr91M3Uu20OGyrRcGZuetknzYLlDXutOX4A5XNAoKI+0wCHsYJYvj1JmVL9kzTMIS6u90OM26ecyUvwFgncolpRAe7hwcdyADT4gEcZXdUFP8rSTqflgxkuAwNM3E4oCQldOqXA006YpnV0TCZJFaHLdSh5OiMHGtHtNgsqf30TDA2zc6q66+s64Y/PWqvj0Vpm0XetYcWc86cLyaiM+kfvjiPArXfiT1xK3tYeZR5W70bIwdmH7YUtdTzReYbeLyfAu+1jesrE5kVbl51I3CaLpxeCntXlVPNXwFbP7Pe/TPJODXR+s3CJgmW+QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qO45cVI/pEKDwJS3PslXR/jji6eKjQrK4f6/jngG6qk=;
 b=fo+0NbGWdbXu5Pv158eydF9LRAw3HTsMSRrX89n8ZRFYxJNcKYnoz6lIjZqXlY8zi84rW38tSKSL40V5j/uKtkxdnQmgqO+kRgvb/Et7LZJ0uGH/fvSjOHHrvnmHQ2vIPrLzxoaPUSWG2XOesKiHU8mv7jheG79Zu22AZ3tryRo=
Received: from PH7PR03CA0011.namprd03.prod.outlook.com (2603:10b6:510:339::12)
 by MW4PR12MB5626.namprd12.prod.outlook.com (2603:10b6:303:169::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 10:56:08 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:510:339:cafe::5b) by PH7PR03CA0011.outlook.office365.com
 (2603:10b6:510:339::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:56:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 4 Dec 2026 10:56:08 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:06 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:56:04 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 24/34] drm/amd/sriov: add NBIF 7.10.0 VF access gate
 headers
Date: Fri, 4 Dec 2026 18:56:03 +0800
Message-ID: <25c598322c148ac40e90172cd170853d1aa5d0d9.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|MW4PR12MB5626:EE_
X-MS-Office365-Filtering-Correlation-Id: 978b4f95-ec59-434c-a69a-08df51f5336a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|10067099003|261022075727099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 7VlNjZbO/S5yR0+2svk658wyzFuy+S8Ms2jXY11ob46SesiUTRdAEMC+kGnliAZX6jALDG5u5oBdb9Qvotqa+CDVl71ykxm8eFlggvD1O18coq409s7wbIeHWzA0ccHM6aDoX3fbMWov6bjyRPPtFWGr1vV6GMilvsKYg6WBwieCM+0oj7+kY0dOd0kxilEOhjz1Fs2xslclIkipe3yCwVkH+WlNE6Kr4sO3sy024kovfBrc2UCHg00vhcQbCWiHgOTwWvcBD64MGr6IZ1P9Qqi9QreuIRJJC3rq1uq6ysiPJyHF+ejC9cKEcwvfwtrDp0Wtq6EL8gxUZftknkp/apfwWj5NbSucM6xAuJHjzf7jvZf24tHCXmo4WA3t/4kSwkSOsXH0+gvsp2Lu6XeK5LPSlUQSc34mPMbBoPiaRYOS96MS7Cn1wb5WUfa7iV5EfHF8YfdV6/VYDDMV3NKx6noZKwN4u11mTqbDIVSyfVna3vItySEI/nKIzsZZGI4EETfvLo8XQAjKYmL/HJ8zjcTzXNvY5HhqMcn85A1eAv9mxWT7Hhegn7ToFcB/wm6IobxO4nx+CA5nTiO5vU7UAAsawG1UfpY9EoxPa6vknfwz6RMTa3d5xNmXCgwA00rU5TZTIw/kdV7+7rbnz0Q9fXja++WjYKN1HlI1N5Q610EeZr+ltekZJajGQdsLrXg55R85U7dts0CCShyaTl+Jfw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(10067099003)(261022075727099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xuY8bozYEsL2icadpmZZiEzmm+4C3XLYTGV2LgjGbCDSR0t6cbLz/Qzs1wrC9ODHBQ8Na8PvbF7jQqkCtBL81L+pEcXcs1gkXDIALiLMaGOrJt2aLa905VLrG9by0w/0WJBEK+96dm9XgbyUN/NIMjILQSswNQrTtGim9w2Fv5jm1SoVk7VTXL6B5u9H+BdNhnsl5+B7kWQ9tseydclLzw/EGxqtcR6GROCUj6SEP/zCn+OCjWNV1oq8t+RpmOtGAylathOsPyAH3YBIVVFyA0UvI170ze0MlBDQL+nZ4OuHUHsnt+B4CC8gUTfmxaCqglWdafTP5hoZWTDohaMNcHftPeYifO36WE1A3QBqA3WcEOzVfMMb9c7w2iGMZ6YTxOLGWwGj1dtO5ki07kGGFblFdmhNRutZISCGM84QC2XxV6jsjsUZzZXpcGXiIy1G
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:08.0240 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 978b4f95-ec59-434c-a69a-08df51f5336a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5626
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add NBIF 7.10.0 offset and sh_mask definitions used by the VF
access gate backend.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
---
 .../amd/include/asic_reg/nbif/nbif_7_10_0_offset.h    |  6 ++++++
 .../amd/include/asic_reg/nbif/nbif_7_10_0_sh_mask.h   | 11 +++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_offset.h b/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_offset.h
index b898e3ebdf6c..760bba31c65a 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_offset.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_offset.h
@@ -5557,6 +5557,8 @@
 #define regGDC_S2A0_S2A_DOORBELL_ENTRY_3_CTRL_BASE_IDX                                                  2
 #define regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL                                                           0x01d3
 #define regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL_BASE_IDX                                                  2
+#define regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1                                                          0x01d4
+#define regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1_BASE_IDX                                                 2
 #define regGDC_S2A0_S2A_DOORBELL_ENTRY_5_CTRL                                                           0x01d5
 #define regGDC_S2A0_S2A_DOORBELL_ENTRY_5_CTRL_BASE_IDX                                                  2
 #define regGDC_S2A0_S2A_DOORBELL_ENTRY_6_CTRL                                                           0x01d7
@@ -10373,6 +10375,10 @@
 #define regBIF_BX_DEV0_EPF0_VF7_0_BIF_VMHV_MAILBOX_BASE_IDX                                             2
 #define regBIF_BX0_VF_REGWR_EN                                                                          0x0124
 #define regBIF_BX0_VF_REGWR_EN_BASE_IDX                                                                 2
+#define regBIF_BX0_VF_DOORBELL_EN                                                                       0x0125
+#define regBIF_BX0_VF_DOORBELL_EN_BASE_IDX                                                              2
+#define regBIF_BX0_VF_FB_EN                                                                             0x0126
+#define regBIF_BX0_VF_FB_EN_BASE_IDX                                                                    2
 #define regDOORBELL_ACCESS_EN_PF                                                                        0x4f3810
 #define regDOORBELL_ACCESS_EN_PF_BASE_IDX                                                               3
 #define regDOORBELL_ACCESS_EN_VF0                                                                       0x4f3811
diff --git a/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_sh_mask.h b/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_sh_mask.h
index 4039d0251431..d51eddf1ab46 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_sh_mask.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/nbif/nbif_7_10_0_sh_mask.h
@@ -20355,6 +20355,17 @@
 #define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL__S2A_DOORBELL_PORT4_NEED_DEDUCT_RANGE_OFFSET_MASK                  0x04000000L
 #define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL__S2A_DOORBELL_PORT4_DROP_EN_MASK                                   0x08000000L
 #define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL__S2A_DOORBELL_PORT4_AWADDR_31_28_VALUE_MASK                        0xF0000000L
+//GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_TARGET_PORT_TYPE__SHIFT                       0x0
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_TARGET_DIEID__SHIFT                           0x2
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_TARGET_PORT_ID__SHIFT                         0x4
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_OVERRIDE_POISON_DATA__SHIFT                   0x6
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_4K_PAGE_DECODE_DISABLE__SHIFT                 0x7
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_TARGET_PORT_TYPE_MASK                         0x00000003L
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_TARGET_DIEID_MASK                             0x0000000CL
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_TARGET_PORT_ID_MASK                           0x00000030L
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_OVERRIDE_POISON_DATA_MASK                     0x00000040L
+#define GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1__S2A_DOORBELL_PORT4_4K_PAGE_DECODE_DISABLE_MASK                   0x00000080L
 //GDC_S2A0_S2A_DOORBELL_ENTRY_5_CTRL
 #define GDC_S2A0_S2A_DOORBELL_ENTRY_5_CTRL__S2A_DOORBELL_PORT5_ENABLE__SHIFT                                  0x0
 #define GDC_S2A0_S2A_DOORBELL_ENTRY_5_CTRL__S2A_DOORBELL_PORT5_AWID__SHIFT                                    0x1
-- 
2.34.1

