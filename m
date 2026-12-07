Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7EB606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BHIcrMTL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8CDD10F19E;
	Mon,  7 Dec 2026 10:23:04 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010063.outbound.protection.outlook.com [52.101.46.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D86B710F18E
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:22:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EwAB6A7iN1+B0rC4Qt58UJnwe8DpjQR+srdo/FqqFklVI6Oe2ZrOPOqGy5gC4CJk6wRLK9Uld2wojTywygdddrGe/ujZsSsqrtQCuPyG2CEJoExRuXJmXi8QysioboJ4A7zk8QtdiwXqmYP9XoUJinnoM0ZvLWjwqKv7+4Agtk0g/G2tTUM06utfGqP9Lwhu0j3/ZRF3c/KQaZxEzFy29yoy1EA+U5FqN++dBMkCW8SsPNJRXNTWxDxuCzO9jOkNKlq9Dc4W8R2/FWEYw8DfrrMzKtXxQOY682FijyPZJrDo7FT8Bi3N2ov75/v/HnmuopsDQmf7/6eiUyrDOD9Q9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2X/CVsnmpOg8vYGck4wWq5oSfCBHjzUgaGnz54CKQHM=;
 b=OmQF3pQrYGGYGqriZYDwv6F6rjljx7xbt4/uYUf+yQTE6ocZy9vUflMVu4G+OxihN0nyg7o4SwrWdjdu5vyP29My8KYY/ETo6aV4dLTSjANLl4KzhFKNmLNMYx+chvNxQ1i24ROQ98tmq+e2vUsRWf6zlhckIfyK4Wf8QmAEK5ByKu9oAub9bhUGSopPJ4vE+j/lQInVFMr3S48yYUlxID28sg4zf/NKckMJ7B5Too+DGQHq2PdHfSRe/kN9RRSYFGAOFlhTVvdu191zctV+rMoLcAUtPPANlmz6Fh7u/WRI2H67td+2BWgI6EIohgod4zMg6csQau1NUfTbotG9fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2X/CVsnmpOg8vYGck4wWq5oSfCBHjzUgaGnz54CKQHM=;
 b=BHIcrMTLYZHt3pPX8k3BeSCaHlXP7KIcO49s8wCWR0g3DXKF6agwiZQOlguHZCyPA9TwoKTP/eszcq5Z+2SX9+2ZA2wLuRPBhCI8DLvc0DYUY1SFU0VOzyAPBZFJ4ig86PQ6YilL98xPRDu184LOlew9+mW0FnxIgvikK4OF2QQ=
Received: from DM6PR17CA0014.namprd17.prod.outlook.com (2603:10b6:5:1b3::34)
 by LV5PR12MB9754.namprd12.prod.outlook.com (2603:10b6:408:305::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:22:55 +0000
Received: from CH7PEPF00000016.namprd21.prod.outlook.com
 (2603:10b6:5:1b3:cafe::7f) by DM6PR17CA0014.outlook.office365.com
 (2603:10b6:5:1b3::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:22:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF00000016.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 10:22:54 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:54 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:54 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:22:53 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 43/69] drm/amd/sriov: copy PF HDP_DCC_CNTL into
 the VF guest copy
Date: Mon, 7 Dec 2026 18:22:52 +0800
Message-ID: <e40896becd790b6fcce02a82a9b397ffc1084ac3.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000016:EE_|LV5PR12MB9754:EE_
X-MS-Office365-Filtering-Correlation-Id: be6ad4d2-030b-44b1-4b71-08df544c0e8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: jygmGmAOs8NYn4GVpSbuO5JdO7FHERCEszOkz2OHbZQhuSF2JK73URqpiQwUawchHxhg3ym+eJ6qZZpFOMcQRL0aG5yJXj1f/9Q7TX9xtXnIpzJIsRTFyCzKCy9039L/33f8eM2v7OHccJfVtK1plzoZbnWFpbueunOeuCpqa/BnLdNEFhr3ha1QudN/sPN4hu62K/lwVwNazbAiurInwq3Rf4bcXnpHK/AEK7cRlKlAFtkfG4oFBNRgiYPkeRBm9yjUVnE/kJAWBGsGZM7d/T2O/uIShQagDYy4XztKzxlP8bTPnrWYHa8fHY39wcbZ0ezNlGS6uxKyuAUMGJ72akof8elxbnDdjOzTk7bTxkz3fylwT3bpYs98JMrTHT7eKwau3z5ThczKjo8GbWZBfsAhkTTUTmsjSzVudrYBHOdXlJ1cZLV+q0sL9baZbM+Um+R9KRIwBvkreM6jCLe1Y+cLsxIDs9PaW+YdVil6BKOIuSuvLV3cWaqRI9cMruo9xxu+QXIiGPfp1WdTjQzR9n+ID9CGuS0IasQD3oLrajXAsnXMgfZYXqI131LX1+BXLzHv0yH+3kVhWiMlcZjvUwtUGS4gntMK6f0jENQ5/MqI5DWCWVSwD1FHvDK/9rPwnN5mOKGnLDWKA+zalQvWSEEhhlIhy3SAxNRCw5o69ThRSrwsHEFBYTjJnpO/4Bw8F9jyKzo3ciSw/mlY0kkxCw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8p/EmpzFV9ihGD3eqx7MZzPrSZgRNeKixiJvwyoGCvAitnfsqf5tQ21ym7hvgwEPlXZYxuuqEBd6NkJgjnyk4QMB5KKgwxQelFvG9IemYzaD6qYbEDr0QS2vOtxTElafGZNDDDnKXv+bDeNpBB5SIOMAgbSoNkiqQ/Nz4YxHottjFt6+uJ01+5TFGpAb2/acLsaPyi+HJT1zm2WihPEySKxDvAZDIvxRp/xOT9xIa/Cc6IXaNBK4PfTy6bCpq5lDd9kYJ2pVF2YvKTE9GZB4UFRyOiPHJTRBSOJMz/A1oRkhss4JlyG/9HkhcpTte/P+e15hAD9kSyNn3kMzRH3csxAJv94tN1wh66wQnH4HmXmOS6CHZrNMJXOK+lJLX6pGGtX560A3gEmQ3FAEQlPW3Aec9e/4qapg3Rz235nW/ByGWaib/eWrpeC1tTKw6XdP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:22:54.7793 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be6ad4d2-030b-44b1-4b71-08df544c0e8e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000016.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9754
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

HDP_DCC_CNTL has a per-function guest copy. Only the PF copy is
programmed, so a VF keeps host-path DCC compression enabled. CPU
writes through the VF BAR then corrupt the surrounding 256 bytes of
VRAM.

Copy the PF value when programming guest memory settings. VF init and
VF FLR both use that path.

Drop the RCC_HW_DEBUG VF MMIO workaround in the same path; VF FB size
is programmed through IOVM instead.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 .../amd/include/asic_reg/hdp/hdp_8_0_1_offset.h   |  2 ++
 drivers/gpu/drm/amd/sriov/sriov.h                 |  1 +
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c      | 15 ++++++++-------
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c           |  8 ++++++++
 4 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/include/asic_reg/hdp/hdp_8_0_1_offset.h b/drivers/gpu/drm/amd/include/asic_reg/hdp/hdp_8_0_1_offset.h
index 53b9b79718dc..db51f816c9e1 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/hdp/hdp_8_0_1_offset.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/hdp/hdp_8_0_1_offset.h
@@ -30,6 +30,8 @@
 #define regHDP_MMHUB_TLVL_BASE_IDX                                                                      0
 #define regHDP_MMHUB_UNITID                                                                             0x0009
 #define regHDP_MMHUB_UNITID_BASE_IDX                                                                    0
+#define regHDP_DCC_CNTL                                                                                 0x000c
+#define regHDP_DCC_CNTL_BASE_IDX                                                                        0
 #define regHDP_NONSURFACE_BASE                                                                          0x0040
 #define regHDP_NONSURFACE_BASE_BASE_IDX                                                                 0
 #define regHDP_NONSURFACE_INFO                                                                          0x0041
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index 78250b580d68..d06a19b445d0 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -180,5 +180,6 @@ void sriov_init_func_add(struct amdgpu_device *adev,
 			 const struct sriov_init_func *func);
 int sriov_host_enable_vfs(struct amdgpu_device *adev);
 void sriov_host_disable_vfs(struct amdgpu_device *adev);
+void sriov_vf_wreg(struct sriov_vf_resource *res, u32 reg, u32 v);
 
 #endif
diff --git a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
index a84bb86a7f72..215ef7ae5859 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
@@ -29,8 +29,8 @@
 #include "sriov.h"
 #include "sriov_psp_15_0_3.h"
 #include "gc/gc_13_0_1_offset.h"
+#include "hdp/hdp_8_0_1_offset.h"
 #include "mmhub/mmhub_5_0_1_offset.h"
-#include "nbif/nbif_7_10_0_offset.h"
 
 enum sriov_psp_ih_reg {
 	SRIOV_PSP_GC_MC_SYSTEM_APERTURE_HI = 0x5,
@@ -188,7 +188,7 @@ static int sriov_psp_15_0_3_program_guest_mc_settings(struct amdgpu_device *adev
 	u32 sys_aper_hi;
 	u32 nonsurface_mc_lo;
 	u32 nonsurface_mc_hi;
-	u32 vf_fb_size_mb;
+	u32 hdp_dcc_cntl;
 
 	if (!vf_fb_size)
 		return -EINVAL;
@@ -202,7 +202,6 @@ static int sriov_psp_15_0_3_program_guest_mc_settings(struct amdgpu_device *adev
 	sys_aper_hi = lower_32_bits(fb_top >> 18);
 	nonsurface_mc_lo = lower_32_bits(fb_base >> 8);
 	nonsurface_mc_hi = upper_32_bits(fb_base >> 8);
-	vf_fb_size_mb = lower_32_bits(vf_fb_size >> 20);
 
 	if (sriov_psp_15_0_3_program_register(adev, vf_idx,
 					      lower_32_bits(fb_location_base),
@@ -252,14 +251,16 @@ static int sriov_psp_15_0_3_program_guest_mc_settings(struct amdgpu_device *adev
 	res = &adev->sriov->vfmgr.resources[vf_idx];
 	if (!res->res_mapped || !res->vf_mmio) {
 		dev_err(adev->dev,
-			"SR-IOV PSP: VF%u RCC_HW_DEBUG skipped, VF MMIO not mapped\n",
+			"SR-IOV PSP: VF%u guest MMIO registers skipped, VF MMIO not mapped\n",
 			vf_idx);
 		return -EIO;
 	}
 
-	writel(vf_fb_size_mb,
-	       res->vf_mmio + 4 * SOC15_REG_OFFSET(NBIO, 0,
-						   regRCC_DEV0_EPF0_RCC_HW_DEBUG));
+	/* HDP_DCC_CNTL is per-function; copy the PF value into the VF guest. */
+	hdp_dcc_cntl = RREG32_SOC15(HDP, 0, regHDP_DCC_CNTL);
+	sriov_vf_wreg(res,
+		      SOC15_REG_OFFSET(HDP, 0, regHDP_DCC_CNTL),
+		      hdp_dcc_cntl);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index ec04ea8d064f..fd0442aace75 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -93,6 +93,14 @@ static struct pci_dev *sriov_vfmgr_get_vf_pdev(struct amdgpu_device *adev,
 	return NULL;
 }
 
+void sriov_vf_wreg(struct sriov_vf_resource *res, u32 reg, u32 v)
+{
+	if ((u64)reg * 4 >= res->vf_mmio_size)
+		return;
+
+	writel(v, res->vf_mmio + reg * 4);
+}
+
 static int sriov_vfmgr_map_vf_dev_res(struct amdgpu_device *adev,
 				      unsigned int vf_idx)
 {
-- 
2.34.1

