Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8841606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=a5Ch/lD2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75A5811397D;
	Fri, 18 Dec 2026 18:26:41 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012005.outbound.protection.outlook.com
 [40.93.195.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 994F011397D
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:26:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WpIXacsKXXn+XHfMTdalXOBUmuI/8KoQw/cXRTLiEWh6R+OEq9rrpszcQ+md+dLh+nPuWU4DPEICVft/ULcsz8QjMeG36QvLC+XIsu2UaOaKOOewKFpRWhH9cPTlY/Wdl31KqFGpNIWcU90UMBcW+a9/vlJ1+L8HeLXdbSMYdDZw8osIVnIGdAhDjjJ34ZFJraJQXQGCzuwYCIt0+icj/bR4bkfI9IbHDqZ55gtSTt8eR64JmbZPyefVl1VbLvZjAb4Bbp4jKEtKFe2MewFHfbYHLETm4g9DiOTNa4FeNtS3vMTU5FvDbeMIKdZ4NQCFrQfPSHGGzT1FDIpPngC9ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=21xchH3XpZtGs5vUqrcqPXav+DmMHMUisJFCTex06s8=;
 b=WPjtFzcK7HRjVORwArLyrjtEXeBcGpSGj8EgqUJzuQE7AIYzWfWcr2pNNW5vthdps7s29l4+SJsUAkiNqwzuLemcfAUU+zGRNeIf7ULWGsn78KGuFNk0b01+LLBbLYMx22pmEiKeafUhEvhXRqxKGoY8ySty8JD6xot4rFtGUugHzciuvpXR+ZaRJOqyTCDg1f5owh4XEB5iduEUwkQo6mWuVZP4sNM3MHNcwLO7V2jCpIei5tF8Aczsl0ZLz6ccT2j75ch851MMFy5VDXxtTC7ltK1C9mIIHsM31Ca9brNLLFVH4nLsxVogyOe7nM5hO2SVYmW9HHJgpGlLYKztig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=21xchH3XpZtGs5vUqrcqPXav+DmMHMUisJFCTex06s8=;
 b=a5Ch/lD2mupNusDrio8qKQ8PflJ70czzZ0NZCdzs9Mp7X9y00CpJW/binn1KH3xByMt/biEAdgLu+WY6Ubj7hIggvnNPbH7E2o0xH9aAHfgECKzkX8XmnZ2g3Cux5GQmfEydNg8Y/b2nF/YPVFzOk6Q9Z2OfL2d4YkcXi8MwNgs=
Received: from CH0PR03CA0292.namprd03.prod.outlook.com (2603:10b6:610:e6::27)
 by PH0PR12MB5648.namprd12.prod.outlook.com (2603:10b6:510:14b::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 18:26:25 +0000
Received: from DM3PEPF000265B7.namprd04.prod.outlook.com
 (2603:10b6:610:e6:cafe::15) by CH0PR03CA0292.outlook.office365.com
 (2603:10b6:610:e6::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:26:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265B7.mail.protection.outlook.com (10.167.23.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:26:24 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:26:24 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:26:23 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:26:23 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Candice Li <candice.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 3/4] drm/amd/ras: handle NBIF v7_10 ATHUB fatal errors
Date: Fri, 18 Dec 2026 13:26:14 -0500
Message-ID: <20261218182615.1351840-3-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182615.1351840-1-alexander.deucher@amd.com>
References: <20261218182615.1351840-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B7:EE_|PH0PR12MB5648:EE_
X-MS-Office365-Filtering-Correlation-Id: 7887eeed-7611-4d05-faee-08df5d346c8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|23010399003|376014|36860700016|261026140227099003|261026121527099003|261028144727099003|261022113327099003|261022115727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003|261022075727099003|261022105027099003|3023799007|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: c3zlWlzsmcS7qgjaUvhPk//HP03X+Egxnvl3nm92CMZgn6GfmA73oRhZh0KFyTMZ/8xJt5PirmVe8X4xUnrqUiy4OgYi807hdhUI48sJH8kPBAz5hWBhwvlwCKAViUDctXJOIrxmtgEpD7riP8Kjgw5IvvA3GHhegJwp6AGh6MyrvPUfuIUiLrQEuyvAJ1tUxVx1/yF4bwju7Q1sBITrmxhfQWCCEn1j0MMDcP2InNWZRExeJly9xiL9zSBV+7q3SbBplM7kVQBdCCMlEnzyF4p+pD+l3VR/jK9w940UdEQuQir7IRhWIQgjMSZXSuv2OXtUTa+j2cj02p68EWPwqI8D2oVSXSAZulU57wk3haRTtAWG618tPH0r2VSeEEzXmc9WyAds+cgelu1CCf8vt3Q7SwyHAcuKkUV0nwjcSLzsI/da1LAuAQ5mvmZyS/xEghx/NxE5l2esrCKvj7i2FoVjQGRRfpBQo98BCtYQTEA4u+NF01O8ZkPUeQ5LdgzyAgOTDwY+Lx1bfHUOs4dLMadwaLeht5yMaqNs5iB93gq8v3ose9e2/ke7xakICLvRRQUhawVHJxNea9IfgQilYiUWdn144bZYKg8gIdubCioWNFNuTq6MoEq/bLxzQNBE+dMV1LoAtZEB+4BLwyu46cSsmieCxWlWwvT+D30OQDw9lCx0KSMyo2ApqldmoUCX0pkeu64JYZTIhjOJ+8dYxw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(23010399003)(376014)(36860700016)(261026140227099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022115727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003)(261022075727099003)(261022105027099003)(3023799007)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wMHOZPNuf+74WRst+vrEkiO9LKOWfkrc6Dx4MpxZYwZ9/VsFgo5Xv05OJQEKu0NoSrM+2VkcXxeyv+vF83ct0XkybJZpKpojmOgrYThBuJUOt5cpbXou4Oo6kaSVPiVBqlttwjSaM1pAGxDpDV8Ej/tsg3B3LBwXclmMITL6PHRLa+oCpWiaFT1WrJX9wB49wIUVCy9BDY1BEN5XdaBqpwvt5cQWF1ifM9rk0nk1207Hkm5iYpeWm0WivjBIP04yn167BdOamn5zplBhJldUIg92vfaGsgvhtT2TuiWgrUGwY1pbXVfTpTnWnHuFDDc4yNK8h1BBDFR7M4xZHS3iOmofTIdB8s77VycDPd9r49hQYrGJHSi1Wj9Np3l12LDiHakmsg+LJvzU8kMfj/hr9xjki4Le+iaeFNI6aaMhU/dtEBQvxe8VEr4dM99Xmszm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:26:24.9884 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7887eeed-7611-4d05-faee-08df5d346c8a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5648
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

From: Candice Li <candice.li@amd.com>

Register the ATHUB error-event IRQ and clear its status so UniRAS
can reset on a fatal error for NBIF v7_10.

Signed-off-by: Candice Li <candice.li@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/ras/core/Makefile         |  1 +
 drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.c | 63 ++++++++++++
 drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.h | 31 ++++++
 drivers/gpu/drm/amd/ras/core/ras_nbio.c       |  4 +-
 drivers/gpu/drm/amd/ras/ras_mgr/Makefile      |  1 +
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c  |  3 +-
 .../amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c   | 99 +++++++++++++++++++
 .../amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.h   | 30 ++++++
 8 files changed, 229 insertions(+), 3 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.c
 create mode 100644 drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.h
 create mode 100644 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c
 create mode 100644 drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.h

diff --git a/drivers/gpu/drm/amd/ras/core/Makefile b/drivers/gpu/drm/amd/ras/core/Makefile
index 49bac67cb09f9..8e8794ba885e6 100644
--- a/drivers/gpu/drm/amd/ras/core/Makefile
+++ b/drivers/gpu/drm/amd/ras/core/Makefile
@@ -38,6 +38,7 @@ RAS_CORE_FILES = core.o \
 			ras_process.o \
 			ras_nbio.o \
 			ras_nbio_v7_9.o \
+			ras_nbif_v7_10.o \
 			log_ring.o \
 			ras_bert.o \
 			ras_cper.o \
diff --git a/drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.c b/drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.c
new file mode 100644
index 0000000000000..68ef3e1056e76
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.c
@@ -0,0 +1,63 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "ras.h"
+#include "ras_nbif_v7_10.h"
+
+#define BIF_BX_PF0_BIF_DOORBELL_INT_CNTL__RAS_ATHUB_ERR_EVENT_INTERRUPT_CLEAR__SHIFT    0x12
+#define BIF_BX_PF0_BIF_DOORBELL_INT_CNTL__RAS_ATHUB_ERR_EVENT_INTERRUPT_CLEAR_MASK      0x00040000L
+#define BIF_BX_PF0_BIF_DOORBELL_INT_CNTL__RAS_ATHUB_ERR_EVENT_INTERRUPT_STATUS__SHIFT   0x2
+#define BIF_BX_PF0_BIF_DOORBELL_INT_CNTL__RAS_ATHUB_ERR_EVENT_INTERRUPT_STATUS_MASK     0x00000004L
+
+#define regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL_BASE_IDX    2
+#define regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL             0x00fe
+
+static int nbif_v7_10_handle_ras_err_event_athub_intr_no_bifring(struct ras_core_context *ras_core)
+{
+	uint32_t bif_doorbell_intr_cntl = 0;
+	int ret = 0;
+
+	bif_doorbell_intr_cntl =
+		RAS_DEV_RREG32_SOC15(ras_core->dev, NBIO, 0, regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL);
+
+	if (REG_GET_FIELD(bif_doorbell_intr_cntl,
+		BIF_BX_PF0_BIF_DOORBELL_INT_CNTL, RAS_ATHUB_ERR_EVENT_INTERRUPT_STATUS)) {
+		/* driver has to clear the interrupt status when bif ring is disabled */
+		bif_doorbell_intr_cntl = REG_SET_FIELD(bif_doorbell_intr_cntl,
+						BIF_BX_PF0_BIF_DOORBELL_INT_CNTL,
+						RAS_ATHUB_ERR_EVENT_INTERRUPT_CLEAR, 1);
+
+		RAS_DEV_WREG32_SOC15(ras_core->dev,
+			NBIO, 0, regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL, bif_doorbell_intr_cntl);
+
+		ret = ras_core_handle_fatal_error(ras_core);
+	}
+
+	return ret;
+}
+
+const struct ras_nbio_ip_func ras_nbif_v7_10 = {
+	.handle_ras_err_event_athub_intr_no_bifring =
+		nbif_v7_10_handle_ras_err_event_athub_intr_no_bifring,
+};
diff --git a/drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.h b/drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.h
new file mode 100644
index 0000000000000..d9cfdcd233a91
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/core/ras_nbif_v7_10.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __RAS_NBIF_V7_10_H__
+#define __RAS_NBIF_V7_10_H__
+#include "ras_nbio.h"
+
+extern const struct ras_nbio_ip_func ras_nbif_v7_10;
+
+#endif
diff --git a/drivers/gpu/drm/amd/ras/core/ras_nbio.c b/drivers/gpu/drm/amd/ras/core/ras_nbio.c
index b69ddb16ed0f9..8e5107e01a49e 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_nbio.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_nbio.c
@@ -25,6 +25,7 @@
 #include "ras.h"
 #include "ras_nbio.h"
 #include "ras_nbio_v7_9.h"
+#include "ras_nbif_v7_10.h"
 
 static const struct ras_nbio_ip_func *ras_nbio_get_ip_funcs(
 				struct ras_core_context *ras_core, uint32_t ip_version)
@@ -37,8 +38,7 @@ static const struct ras_nbio_ip_func *ras_nbio_get_ip_funcs(
 		/* TBD for dGPU */
 		break;
 	case IP_VERSION(7, 10, 0):
-		/* TBD for dGPU */
-		break;
+		return &ras_nbif_v7_10;
 	default:
 		RAS_DEV_ERR(ras_core->dev,
 			"NBIO ip version(0x%x) is not supported!\n", ip_version);
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/Makefile b/drivers/gpu/drm/amd/ras/ras_mgr/Makefile
index c70760f10ffda..94c7e8bce6c54 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/Makefile
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/Makefile
@@ -26,6 +26,7 @@ RAS_MGR_FILES = amdgpu_ras_sys.o  \
 		amdgpu_virt_ras_cmd.o \
 		amdgpu_ras_process.o \
 		amdgpu_ras_nbio_v7_9.o \
+		amdgpu_ras_nbif_v7_10.o \
 		amdgpu_ras_bert.o \
 		amdgpu_ras_mce.o
 
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
index 30f2312e37002..9210c29083430 100644
--- a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_mgr.c
@@ -32,6 +32,7 @@
 #include "amdgpu_ras_eeprom_i2c.h"
 #include "amdgpu_ras_mp1.h"
 #include "amdgpu_ras_nbio_v7_9.h"
+#include "amdgpu_ras_nbif_v7_10.h"
 #include "amdgpu_ras_bert.h"
 #include "amdgpu_ras_mce.h"
 
@@ -196,7 +197,7 @@ static int amdgpu_ras_mgr_init_nbio_config(struct amdgpu_device *adev,
 		//TBD for dGPU
 		break;
 	case IP_VERSION(7, 10, 0):
-		//TBD for dGPU
+		nbio_cfg->nbio_sys_fn = &amdgpu_ras_nbif_sys_func_v7_10;
 		break;
 	default:
 		RAS_DEV_ERR(adev,
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c
new file mode 100644
index 0000000000000..1c55c77cfe3f6
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#include "amdgpu_ras_mgr.h"
+#include "amdgpu_ras_nbif_v7_10.h"
+#include "nbif/nbif_7_10_0_offset.h"
+#include "nbif/nbif_7_10_0_sh_mask.h"
+#include "ivsrcid/nbio/irqsrcs_nbif_7_4.h"
+#include "soc_v2_0_ih_clientid.h"
+
+static int nbif_v7_10_set_ras_err_event_athub_irq_state(struct amdgpu_device *adev,
+							struct amdgpu_irq_src *src,
+							unsigned int type,
+							enum amdgpu_interrupt_state state)
+{
+	uint32_t bif_doorbell_int_cntl;
+
+	bif_doorbell_int_cntl = RREG32_SOC15(NBIO, 0, regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL);
+	bif_doorbell_int_cntl = REG_SET_FIELD(bif_doorbell_int_cntl,
+					      BIF_BX_PF0_BIF_DOORBELL_INT_CNTL,
+					      RAS_ATHUB_ERR_EVENT_INTERRUPT_DISABLE,
+					      (state == AMDGPU_IRQ_STATE_ENABLE) ? 0 : 1);
+	WREG32_SOC15(NBIO, 0, regBIF_BX_PF0_BIF_DOORBELL_INT_CNTL, bif_doorbell_int_cntl);
+
+	return 0;
+}
+
+static int nbif_v7_10_process_err_event_athub_irq(struct amdgpu_device *adev,
+						  struct amdgpu_irq_src *source,
+						  struct amdgpu_iv_entry *entry)
+{
+	/* By design, the ih cookie for err_event_athub_irq should be written
+	 * to bif ring. since bif ring is not enabled, just leave process callback
+	 * as a dummy one.
+	 */
+	return 0;
+}
+
+static const struct amdgpu_irq_src_funcs nbif_v7_10_ras_err_event_athub_irq_funcs = {
+	.set = nbif_v7_10_set_ras_err_event_athub_irq_state,
+	.process = nbif_v7_10_process_err_event_athub_irq,
+};
+
+static int nbif_v7_10_init_ras_err_event_athub_interrupt(struct ras_core_context *ras_core,
+							bool state)
+{
+	struct amdgpu_device *adev = (struct amdgpu_device *)ras_core->dev;
+	int r;
+
+	if (!state) {
+		if (adev->nbio.ras_err_event_athub_irq.funcs)
+			nbif_v7_10_set_ras_err_event_athub_irq_state(adev,
+				&adev->nbio.ras_err_event_athub_irq, 0,
+				AMDGPU_IRQ_STATE_DISABLE);
+		return 0;
+	}
+
+	if (!adev->nbio.ras_err_event_athub_irq.funcs) {
+		adev->nbio.ras_err_event_athub_irq.funcs =
+			&nbif_v7_10_ras_err_event_athub_irq_funcs;
+		adev->nbio.ras_err_event_athub_irq.num_types = 1;
+
+		/* nbif v7_10 uses the same irq source as nbif v7_4 */
+		r = amdgpu_irq_add_id(adev, SOC_V2_0_IH_CLIENTID_BIF,
+				      NBIF_7_4__SRCID__ERREVENT_ATHUB_INTERRUPT,
+				      &adev->nbio.ras_err_event_athub_irq);
+		if (r)
+			return r;
+	}
+
+	return nbif_v7_10_set_ras_err_event_athub_irq_state(adev,
+			&adev->nbio.ras_err_event_athub_irq, 0,
+			AMDGPU_IRQ_STATE_ENABLE);
+}
+
+const struct ras_nbio_sys_func amdgpu_ras_nbif_sys_func_v7_10 = {
+	.set_ras_err_event_athub_irq_state = nbif_v7_10_init_ras_err_event_athub_interrupt,
+};
diff --git a/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.h b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.h
new file mode 100644
index 0000000000000..352e425f01280
--- /dev/null
+++ b/drivers/gpu/drm/amd/ras/ras_mgr/amdgpu_ras_nbif_v7_10.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ *
+ * Permission is hereby granted, free of charge, to any person obtaining a
+ * copy of this software and associated documentation files (the "Software"),
+ * to deal in the Software without restriction, including without limitation
+ * the rights to use, copy, modify, merge, publish, distribute, sublicense,
+ * and/or sell copies of the Software, and to permit persons to whom the
+ * Software is furnished to do so, subject to the following conditions:
+ *
+ * The above copyright notice and this permission notice shall be included in
+ * all copies or substantial portions of the Software.
+ *
+ * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+ * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
+ * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
+ * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
+ * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
+ * OTHER DEALINGS IN THE SOFTWARE.
+ *
+ */
+
+#ifndef __AMDGPU_RAS_NBIF_V7_10_H__
+#define __AMDGPU_RAS_NBIF_V7_10_H__
+
+extern const struct ras_nbio_sys_func amdgpu_ras_nbif_sys_func_v7_10;
+
+#endif
-- 
2.56.1

