Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F8B8606A33A
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nwqCZoTB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C23B113998;
	Fri, 18 Dec 2026 18:29:19 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011001.outbound.protection.outlook.com [40.107.208.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71DE31139B2
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:29:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pX1F9Lyo5OBLseh9SS2bsrgQaD5BeV0M+wvtxElxmXDkPIU27ORpzKhh4GruUC1t6fovuhODkUEjssb6AVnImWVhYVv1ZcizK4FgmtBeUdnkOvfhBhoViiRpzFSK2cUjE3S5TyZlETZ2YfPvLbx3rZp6XD7yxHkfZBw1sTSKsPTzlah3FWnEHYXFZ+oJ+ezBMaP4+gujbNEDzvyAAIuEceAZ4in8SmHOZRGI8wDfw9TRHbrOtklGE5k/4ytzEYEmwNACloKBE6/sfxe7Rqu61ZHAjP5kAzJhmfAsU85Ejk8Cz/JK+1MXsx5vA7Pq6Vl6eR2HtZ85CLtH/TzBomrETQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=onjSYAlHgidn4ZF9r7o5MgUpftnIRaIwb5zoVAoDjKM=;
 b=MGTLY+SPAEwn2TOuvviDveD52inWMFG/Z/pB8MUJJNC13rODmb/6NGtg2TIH07rkc3cJ0+bWYaF+Mgdydj2L/ItxN3XGLttWfbKg0VYxcPw2w26LM3yvOibQaZYzCOLllim3KY8B8RKkyWp9XM1Lh2ehFzICYq2+WIely+WTkoWPjnWo8+qDndtAe6GJXZrWgoVS5XlWZcRj03KNMk6NP0VbH1aJyLR6If5j573HQvMkDgvXjaWEx522z2AAY43W/4fwJHWHlfG7eY4PPp8fhgdM6u2wq0zwxdiS7Uku4K6tdbEYJLQ9lWiEF3clH+oF13DcgYLcZP3KdD6+FjZF+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=onjSYAlHgidn4ZF9r7o5MgUpftnIRaIwb5zoVAoDjKM=;
 b=nwqCZoTBkfWHEDZ1Gm3H9RB2nK9JAEX+tJ0TYbeah0UU8V6aAKWLIavztyOCtr96f3zxb2zP1lU8dSs2GzOvJ8eV43KVNIRMFFYPZlyjEdAoZu365jTgDJFlrt49ScPCDOZlRookLuiIlWrcXuuU6k4pqp4W9V/OeuEEV56GVvY=
Received: from DS7P220CA0019.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:223::14) by
 DS0PR12MB7702.namprd12.prod.outlook.com (2603:10b6:8:130::13) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Fri, 18 Dec 2026 18:29:00 +0000
Received: from DM3PEPF000265BC.namprd04.prod.outlook.com
 (2603:10b6:8:223:cafe::ac) by DS7P220CA0019.outlook.office365.com
 (2603:10b6:8:223::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:29:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BC.mail.protection.outlook.com (10.167.23.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:29:00 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:28:59 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:28:59 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:28:59 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Kevin Wang <kevin.wang@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/3] drm/amdgpu: update aspm register definitions for pcie
 6.1.3
Date: Fri, 18 Dec 2026 13:28:47 -0500
Message-ID: <20261218182849.1352355-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BC:EE_|DS0PR12MB7702:EE_
X-MS-Office365-Filtering-Correlation-Id: 03bd5b2e-5f85-48da-9ed5-08df5d34c90c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|18002099003|261021121427099003|261009223027099003|261026121527099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: B+uYCjSZTsiXzsVc2PNJqqYlxpCDNW/IjF4xBYu5n9TnHOuwvp3RTpvp9+fkgoDvbKNzuCKmdkq2LNfiHaXOXNBXGz3DIZ+rt7eqKIRcGw3aYpHWnaRFF6KYHGrm7NHLTv8oXo9BTtWjeiiKSbGPznUxIQYhosrEvUhDjhNQOVK7nGl54C0BAv4LbNZq6kovdWx/w3LnmL53KK1N5nCrkcre/QHMMVXlT5HOrN8KIvMlSS98UZBRmvKaRa6jbWBT7M+yHBIgC6d5FE5vsN6WkkIa9ib6mKnQh/lF7g2FouMTm2y8ZscQBI8xc1sMSx24QfwfNRU6xYfrTUhFwvTQBKxfrvP5omX55ygfh/p4/J83pMCT6grqafFRTnT6P5GRFoxFD4uW5+s+fm9oEFkyTNTJzntP9gaOrsvM6RnQ04EobeJPlCG/15xRyWESVTKLETq+p+tLQGHar63UQY0trqb2edTVOBzyyZckRywtqYlwUmm4zXPE7+STqnfyG5jRf068MpX8dbhcmzbnRg9hCO1dWtMCdgtSZ9IQTbV9i1onyCt3fKWpn0+JJJ1E1vMF+E4B/EikpKmtxBJ5xUTx6FvlR0hwzSzHs04e3bE5Z97XMbl8U4IgvdpLkvOrhup4ieX/b+g3LnltaMFEBCweOX1+ZUcupk3+SzaCxhMuNbS/hag5FVI+RjPPWz56GBgHKSXvegSfWgrQvspUjiWbhA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(18002099003)(261021121427099003)(261009223027099003)(261026121527099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fDI2SmVYRX+nJ4JKMQGZd9ypJ9WGg4RAEA/xw2qBOIhVoY9CTIpLsDQnOmlR0qZhla0UIkQNq5bGAE9gvB0U37c7LtaaTH9qwoCsEW17zenVqM/hdeYlix3rkOjy4GkkynF2kZorQVSjsiGhMWY6qrPiHRd4QukAps3T7XEyNVK2ReMMwy/1WJszYosK676mZQo0+mW9dmfj/Z2poh9Ma/iZBIjDnMuG5IbdF56HsAAlP97GhVyFsUW9tu4fRg7MjMkqTf5bZfLZzfaJL1g1jwqn+a87vsXdFNGijuse+Rfl9ykB38f9ZYaAVXIyDczmU6SwJxfr1XmjBRiqULS/jykPqgj2WSyHF8EoJW8J8vV9H/RgWhd+sWj6jXvZiy4pv0SvwTu1lcJdnCnZklhskLNPtgD6wTRHXKeEaUu/3bf9qliQuvoexh8Ds2OTljeS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:29:00.2198 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03bd5b2e-5f85-48da-9ed5-08df5d34c90c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7702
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kevin Wang <kevin.wang@amd.com>

update aspm register definitions for pcie 6.1.3

Signed-off-by: Kevin Wang <kevin.wang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 .../gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_offset.h    | 2 ++
 .../gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_sh_mask.h   | 5 +++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_offset.h b/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_offset.h
index 3eeedbb5d8ab3..64758d51bea7a 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_offset.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_offset.h
@@ -154,6 +154,8 @@
 #define regBIFP0_PCIE_LC_SAVE_RESTORE_2_BASE_IDX                                                        5
 #define regBIFP0_PCIE_LC_SAVE_RESTORE_3                                                                 0x4100e8
 #define regBIFP0_PCIE_LC_SAVE_RESTORE_3_BASE_IDX                                                        5
+#define regBIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL                                                       0x410102
+#define regBIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL_BASE_IDX                                              5
 #define regBIFP0_PCIE_LC_CNTL11                                                                         0x410103
 #define regBIFP0_PCIE_LC_CNTL11_BASE_IDX                                                                5
 #define regBIFP0_PCIE_LC_CNTL12                                                                         0x410104
diff --git a/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_sh_mask.h b/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_sh_mask.h
index 9a5aeee46454b..be6027ee39542 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_sh_mask.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/pcie/pcie_6_1_3_sh_mask.h
@@ -646,6 +646,7 @@
 #define BIFP0_PCIE_LC_CNTL4__LC_TX_ENABLE_BEHAVIOUR__SHIFT                                                    0x0
 #define BIFP0_PCIE_LC_CNTL4__LC_DIS_CONTIG_END_SET_CHECK__SHIFT                                               0x2
 #define BIFP0_PCIE_LC_CNTL4__LC_DIS_ASPM_L1_IN_SPEED_CHANGE__SHIFT                                            0x3
+#define BIFP0_PCIE_LC_CNTL4__LC_L1_POWERDOWN__SHIFT                                                           0x4
 #define BIFP0_PCIE_LC_CNTL4__LC_EXTEND_EIEOS__SHIFT                                                           0x6
 #define BIFP0_PCIE_LC_CNTL4__LC_IGNORE_PARITY__SHIFT                                                          0x8
 #define BIFP0_PCIE_LC_CNTL4__LC_DSC_CHECK_COEFFS_IN_RLOCK__SHIFT                                              0xa
@@ -659,6 +660,7 @@
 #define BIFP0_PCIE_LC_CNTL4__LC_TX_ENABLE_BEHAVIOUR_MASK                                                      0x00000003L
 #define BIFP0_PCIE_LC_CNTL4__LC_DIS_CONTIG_END_SET_CHECK_MASK                                                 0x00000004L
 #define BIFP0_PCIE_LC_CNTL4__LC_DIS_ASPM_L1_IN_SPEED_CHANGE_MASK                                              0x00000008L
+#define BIFP0_PCIE_LC_CNTL4__LC_L1_POWERDOWN_MASK                                                             0x00000010L
 #define BIFP0_PCIE_LC_CNTL4__LC_EXTEND_EIEOS_MASK                                                             0x00000040L
 #define BIFP0_PCIE_LC_CNTL4__LC_IGNORE_PARITY_MASK                                                            0x00000100L
 #define BIFP0_PCIE_LC_CNTL4__LC_DSC_CHECK_COEFFS_IN_RLOCK_MASK                                                0x00000400L
@@ -999,6 +1001,9 @@
 //BIFP0_PCIE_LC_SAVE_RESTORE_3
 #define BIFP0_PCIE_LC_SAVE_RESTORE_3__LC_SAVE_RESTORE_FORCE_NEAR_END_EN__SHIFT                                0x0
 #define BIFP0_PCIE_LC_SAVE_RESTORE_3__LC_SAVE_RESTORE_FORCE_NEAR_END_EN_MASK                                  0x00000001L
+//BIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL
+#define BIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL__LC_RX_L0S_STANDBY_EN__SHIFT                                   0x10
+#define BIFP0_PCIE_LC_RXRECOVER_RXSTANDBY_CNTL__LC_RX_L0S_STANDBY_EN_MASK                                     0x00010000L
 //BIFP0_PCIE_LC_CNTL11
 //BIFP0_PCIE_LC_CNTL12
 #define BIFP0_PCIE_LC_CNTL12__LC_DELAY_CLEAR_LANE_OFF_AFTER_LINKDIS_SPD_CHG__SHIFT                            0x1
-- 
2.56.1

