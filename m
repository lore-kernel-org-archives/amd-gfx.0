Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112A1606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uMO5cX23
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A26ED113970;
	Fri, 18 Dec 2026 18:25:43 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012052.outbound.protection.outlook.com [52.101.43.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D64B611396F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:25:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IzS3uLy2z6o6LvTIEQrf/jmIxYBFo12I0wnL8fVQeN4HHh/7kI0kyZoHZTGLoe30vuqb9oLegiyC0T0fQKNpxf9pTtIWtAttecNdhzd7foh4tqmvVqG1fnS/+sfOsJz9tmtE99cXHsEMHFLNfbnsE76s2LdyAMv22RLOHxa0IRY4M22FsHzctaHpkILAhVYtrRl/2ym0Mdfx/iuXL39CDkiz2EkABd7QRbBhfZC04MWzDqu2fCWUf3RZ4HGyeUiwAJHqzghtORGQ/W0iSCRwzpWdGxXy0tPRZPBfgdtZGEvx4F8iWgL0hvd+L0AiV8Dk0GEj9ZxXqZ/YWTqdti0tEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cNw5Ub5xf60mkR7U6MaB6nMx24EdZrPyBhZ9ER2mCLM=;
 b=iVKkrqNvu6EScWAyEswWDWm6u8GfTKOpCimP2vPHlzoSPQZoUJZhUOX3kHakFNgg2ccT11iWDAmfbgZO3HB4eO/cNYZIhdc3/k7IsLOdAee6+OpU4M8gNzUiUKiMRw8IHTlPWZaDCXkXCyixOSFcz2Nld84S1GBUJLAYvpxldFRzYf4y8yaQYGj3IOBN/UHeoJMNR/P28JzxTe1ZvMQjQwZ9PXR82O9Wzuwxl3ii72/zNwJ8q5jMjcMDhm8C+5JeEzerRpHHw5Q5L6RWP7JrJ0Ecx6wWJ+m92HOM0l+7ZoIpZy63LvqTxrW+Xqvk4ejyCDW7w96QqufRHHkJPX4Bag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cNw5Ub5xf60mkR7U6MaB6nMx24EdZrPyBhZ9ER2mCLM=;
 b=uMO5cX23pY3r5X7InS7BKe714uNNrJhEi+Otbv7w4eGE18en9TSBhlIp55Xzm7Z5HPeNzSY8pMWVvsm1z1W29LPwXiqS7DOvWofKSC6aWwPvzMUu3b9RlsjJYZCT4Z9oWrcP8H8lzPGEMRRgZ2Pr7tyFZTtcIIjDUkeJk+hLsOQ=
Received: from PH7P221CA0058.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:33c::28)
 by DS0PR12MB8341.namprd12.prod.outlook.com (2603:10b6:8:f8::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:25:29 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:33c:cafe::4d) by PH7P221CA0058.outlook.office365.com
 (2603:10b6:510:33c::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:25:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:25:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:25:25 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:25:24 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Tong Liu01 <Tong.Liu01@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/4] drm/amdgpu: skip DF NCS config write on VF
Date: Fri, 18 Dec 2026 13:25:15 -0500
Message-ID: <20261218182518.1351640-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|DS0PR12MB8341:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c5ed2dd-4ae6-4d3e-35bf-08df5d344964
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|10067099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: HxxTvWpLT4tTW08z35H1IucZ3C9unHFjPQVRQDDB1bEiL65lIQMVb7dOyLZjMPHVYKJUItR47PfKY2MT5MVvfC+XMeFVYRuJ8gcvFMLdZIcm6hODiwBrUsapefUHNmd5uB8cB4alyYXDApeJWHwGrodzSHAcrqyXPcHmU68LHW5RvMmYGKBfSYyTYPQ1Exkaru8krTVpXR6CA7Mv/2mW/cfWplMSHtmqVGV+znRW5aoXnEbc0wTKaQokBikKHxcV4pNgVVfzYu1EO8HQUdZjS127x2Mws1Mts7XRn4CWZtrUx9oOvGJMRy1VHlMP+dYe6NJFn6Sk7cR9gNUAxRjh2szZrC65+dSS/eCkjcl9GwQmHat6upiXYNdrsjvSHYngKNhPX6CgFWWZGonG/Efr64YdQnWMS6D1fw2kbAFdyLMR87itCJRTwROv04oXXoLrXoOj4MEMKBIg29fSwdjMUDbREaQXBXtqF3AZQIUKOH5Zgs2ml9y6bt/yrw0qm3V/PbQt3SgTuDQ4Qs/tZi1pofxbSpSMb7g0SULNSyqQt0MCgV920Ibj7DvNBHx7gFxDRlJU0OkodWhsxRDQ9KVeUSUZDjTAamIC7n/Itt48A5QlTyN6/vjSuyM2IhN/oqzUHswLzAWuPVIs9EObeBz5mFLISyEnflItb9hozwq5+rbubWUD3/HuIY4HfZGJHPI8/Vp41MLBScrl0Ranpkzi9A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qgVUGZ9zws302ywQCK7bUhkXQ7zgd1wDxicvbhSvNdZl/QmbhGcn01A8xmJISQkICaCE/11rNz8OsTLuIUHq8jhAiZDmlNtVWDIqHvtOPJm2vphDyLHM9cxow6xhL9TIIeEYlVsEDel24MLpN/zKam3esQWkqnEq0kQBLIEyxSHOUVvUYQMbiFV7O46Qj5Az3cg3jXStph0WJALu1zcGq3/0Ram4ePIcX1pMmc8Eu+UDqRvUc0syKbwe9nCvyUCPZqiYJ2oUuEWioV015MFRKSdPDuIU5h2NPRF6bNjzgyhn/1OrrtOaBmWzgQpaKx2JqtQRr9hXDbJzUF1DEIw3Gl1SUP5NCTaL+6jMohQaUawIfb/iu/TraXUQ7OdEaa62GKHgpmOmTsYuXBkwB935C3wtq2fiF+KyMQ+rjp2FLp9F3DWBImsLjGqTpZARB9su
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:25:25.8132 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c5ed2dd-4ae6-4d3e-35bf-08df5d344964
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8341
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

From: Tong Liu01 <Tong.Liu01@amd.com>

The VF cannot write NCSConfigurationRegister1, which is blocked by the
policy. Under SR-IOV the PF programs it instead, so skip it here.

Signed-off-by: Tong Liu01 <Tong.Liu01@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/df_v4_15.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/df_v4_15.c b/drivers/gpu/drm/amd/amdgpu/df_v4_15.c
index 2a573e33908b8..4ccea52de9d16 100644
--- a/drivers/gpu/drm/amd/amdgpu/df_v4_15.c
+++ b/drivers/gpu/drm/amd/amdgpu/df_v4_15.c
@@ -28,7 +28,7 @@
 
 static void df_v4_15_hw_init(struct amdgpu_device *adev)
 {
-	if (adev->have_atomics_support) {
+	if (adev->have_atomics_support && !amdgpu_sriov_vf(adev)) {
 		uint32_t tmp;
 		uint32_t dis_lcl_proc = (1 <<  1 |
 					1 <<  2 |
-- 
2.56.1

