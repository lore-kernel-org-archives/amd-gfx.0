Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E84606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UG3/RZF0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A182C112EB5;
	Fri,  4 Dec 2026 10:56:25 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012064.outbound.protection.outlook.com [52.101.43.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05A2B112EBE
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:56:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jt/tUeyst+9xHRPPXzsfkWArspEBkIQ6hJQz2WMcpRq1PvHe652CjC5RdtJp8BCVmfOOnaeKQwP21/LTe52gSYYj2ns7mC0ow4BEph73Q6vxzOFOr2cHFRkWrWsh7MTkLj1xkSh+WS99U8VHG5EO90kvyLppZhXPBF5TCtmK6XKIlqyNnzU8qY9gI7maKIrvQrW78a4HuUoLgUM57dSZ/F4pj8/fPu+I8g5Z1YBD/Czj9QeX4SSH+k52PqqdzSwr4JuVEazeI3JZhsnFMGcpWN+Rb/DorAA2xG3i/Tv+yzy7DHpMYWa5WZXeVyVHL1bq1TXURcq4Y1GgwJhlC1C/nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hN8R27pYYTrXaEdtGmw6htMFv51HEYkT7aEOM+XrFpA=;
 b=e0jjIpFz2U1iF3peqyxAdMtwGsX3yvy56YeZwgHKkV6MeRv0fUPIUJASxYBz8ixz5/ZAji+J7v+h3PxZwWB8zjs+qRLO58pl5xls9Dr9mV4fyU8d5H9hMExrcYzCTGY1O9Knjjz+PHU7Evpy9jMhqDyzbZRuYmyAdNKU237wy0E3pPzYmZx3ceiuw4mvUneUC4u1mM0mbAJg7nrT1So+Iwg1MdPX1qmimWDEJVick4dxblfZOo0TLecA7QIADOeKiE0POR7aQe36NmGclss8jb9mImCjbpNs8C7y021oAK0V7MpQVkFtisnooxKjaOMVVvzbwf7zwM3ZSO/N444I9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hN8R27pYYTrXaEdtGmw6htMFv51HEYkT7aEOM+XrFpA=;
 b=UG3/RZF0xJQ4LXGUd1zCFVUcwG9p2n2JhPoFY6xwblupdzXColA/G9EZsMX8qYidBxNyvZjUzqqmjV9BSAHwZUUO0A9B2fO3em/9LPt4VXo9na+AVI0Ds9ppyTI52xqj+mBKl3ReEQwxERBE8YXjiQ93vm1O+oE8ldgstZgaLsg=
Received: from SJ0PR03CA0196.namprd03.prod.outlook.com (2603:10b6:a03:2ef::21)
 by LV1PR12MB173649.namprd12.prod.outlook.com (2603:10b6:408:516::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:56:15 +0000
Received: from PH4PEPF0000B60F.namprd21.prod.outlook.com
 (2603:10b6:a03:2ef:cafe::13) by SJ0PR03CA0196.outlook.office365.com
 (2603:10b6:a03:2ef::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Fri, 4
 Dec 2026 10:56:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60F.mail.protection.outlook.com (10.167.243.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 10:56:14 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:14 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:13 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:56:12 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 25/34] drm/amd/sriov: add NBIF 7.10.0 VF access gate
 backend
Date: Fri, 4 Dec 2026 18:56:11 +0800
Message-ID: <369fd1fd0ea81c74afa9393c2eda3841198ec83d.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60F:EE_|LV1PR12MB173649:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d0f302a-eb67-4d91-f9af-08df51f53759
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: QAZ0056wP7/zqG2eCGhCGp363KM/xPWS8hnhuXGmihTw2UUeAPgoox4FhhMYHJyYtOCqJd6RLtOAZKeQ7ylp3On+B8XFRstdCMCzJ777/Sro0xO6FFugRYVbs4/iY+P26+GWZeQWUXzoFfty9gf2Vdhrt64y6ANw28mCTM2hgrDqErSPYt4qs/hW0XMUtfqpTrVh49ZGU26W0kpMkCVnSUuDgV+Sl5HLUSPQQoFbwNcv/nyDdhwOiiXwU0fshiQcc8UaMxww+6LOLF6GuqNYEf1LmwN9PISAx1tecHYbobXsdkr2LQjjAudlFJ/Q1Cy5Ci0iYnygOVlpSsjIn/I0LhAgyYSTYLJMErZ8tK4pul2TW6+p/EsMPU50lDlM2zsJCuCJVP3BgrdMmX4wuyjCNS4QdBTzU6w5zGwYOfsg37shV4jLUolAREtTVAbyCpjXViLJJAJDQXbZCrFqrge+G2m2z06ikSLBnVSAh1Pbk6v0HoTQkkvXk3faddmsPBR1glxVNhroarX4gU1xkYdK1Izdf8mZSN8E33pnBCJ2wTe8/DCVfbDsulNK6m6EZLA+RI5kgezgEWUi0feL0/0s4tWq/eZ/UIQWiPtQmkQkaOD7Y/XmxCUUEXXCJev4WrBvTF13OpDxKUkd4weWZJLiv/3Kfm4GjzuaIKgUbG3EYQY0sSgv2XXjmpGIAObnBpQQ30Ounc7XaoJCVEpMI/azVg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TRJe1MSuRVZ5L1XDmdvyOOtoVQrTTviHc+OfKxOb7cub1xoP7jYwWGwe/pq7Y3sj/jsM8TDyX2FN7qaJT7IlPJDwS1nObgXCnIxt5Jx1zS3b4BJAwaKL0t0ovYVju2K+WQzX7mApqSFncJf84LLmQFurL2SKKGF1k7XYDGiZ7hWKXLgqgL4jXhWRW55lrsw6+iM8MXhNMrLgqrf56FF1pCya1V+PMqCRETUqoZ4bY07+fgluikVIGw2rVCpT0ljCDBFLlYc9CT7FXPLqHuZ9rzmEr+6xZ8rPAZwjhevRr32QBRoKPA2DIhw7LbS9c3mdjbxWgBfn8rGgPXsRWdLT/8VA2W9NP8mdMo4NaZimvdKje8V47RCO8TOwWk5GXj8wAWTKE2avXdI/8IEE9eIdzrLxSRXbTOTQooq1XKi5aITK+jVxPAen+6WvMWfgPdqe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:14.6254 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d0f302a-eb67-4d91-f9af-08df51f53759
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB173649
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

Add the NBIF VF access gate backend for VF framebuffer, doorbell, MMIO
write and GPUIOV gates.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov.h            |  12 ++
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c | 180 +++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c      |  66 +++++++
 3 files changed, 258 insertions(+)

diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index f5387c25ac27..e17a88416215 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -34,6 +34,7 @@
 #include "sriov_vfmgr.h"
 
 struct amdgpu_device;
+struct pci_dev;
 
 struct sriov_init_func {
 	const char *name;
@@ -75,6 +76,14 @@ struct sriov_gmc_funcs {
 };
 
 struct sriov_nbio_funcs {
+	void (*enable_func_doorbell_access)(struct amdgpu_device *adev,
+					    bool enable);
+	void (*assign_multi_media_doorbell)(struct amdgpu_device *adev);
+	void (*enable_vf_access_mmio_over_512k)(struct amdgpu_device *adev);
+	void (*enable_vf_reg_write_access)(struct amdgpu_device *adev,
+					   unsigned int vf_idx);
+	void (*enable_pci_atomic_request)(struct amdgpu_device *adev);
+	void (*disable_vf_flr)(struct amdgpu_device *adev);
 	int (*mailbox_irq_enable)(struct amdgpu_device *adev,
 				  bool valid_enable, bool ack_enable);
 	int (*mailbox_get_index)(struct amdgpu_device *adev,
@@ -89,6 +98,9 @@ struct sriov_nbio_funcs {
 				     unsigned int vf_idx, bool valid);
 	int (*mailbox_ack_msg)(struct amdgpu_device *adev, unsigned int vf_idx);
 	int (*mailbox_reset)(struct amdgpu_device *adev);
+	int (*gpuiov_set_vf_access)(struct amdgpu_device *adev,
+				    struct pci_dev *pdev, unsigned int vf_idx,
+				    u32 access_mask);
 };
 
 struct sriov_psp_funcs {
diff --git a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
index 94dd37110c7a..d0e8b2a34163 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
@@ -30,6 +30,8 @@
 #include "nbif/nbif_7_10_0_sh_mask.h"
 
 #define NBIF_V7_10_0_MAILBOX_DATA_LEN	4
+#define SRIOV_VPE_DOORBELL_INDEX	0x320
+#define SRIOV_VPE_DOORBELL_SIZE		4
 
 #define SOC15_REG_OFFSET_NBIO_BLOCK(ip, inst, idx_vf, blk, reg_name) \
 	((idx_vf) == 0 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF0_0_##reg_name) : \
@@ -42,6 +44,128 @@
 	((idx_vf) == 7 ? SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF7_0_##reg_name) : \
 	SOC15_REG_OFFSET(ip, inst, reg##blk##_DEV0_EPF0_VF0_0_##reg_name)))))))))
 
+static void
+sriov_nbif_v7_10_enable_func_doorbell_access(struct amdgpu_device *adev,
+					     bool enable)
+{
+	u32 value = enable ? DOORBELL_ACCESS_EN_PF__DOORBELL_ACCESS_EN_PF_MASK : 0;
+	unsigned int num_vfs = min_t(unsigned int, adev->num_vfs, 8);
+
+	WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_PF, value);
+	if (num_vfs > 0)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF0, value);
+	if (num_vfs > 1)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF1, value);
+	if (num_vfs > 2)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF2, value);
+	if (num_vfs > 3)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF3, value);
+	if (num_vfs > 4)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF4, value);
+	if (num_vfs > 5)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF5, value);
+	if (num_vfs > 6)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF6, value);
+	if (num_vfs > 7)
+		WREG32_SOC15(NBIO, 0, regDOORBELL_ACCESS_EN_VF7, value);
+}
+
+static void sriov_nbif_v7_10_vpe_doorbell_init(struct amdgpu_device *adev)
+{
+	u32 doorbell_ctrl;
+	u32 doorbell_ctrl1;
+
+	doorbell_ctrl = RREG32_SOC15(NBIO, 0, regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL);
+	doorbell_ctrl = REG_SET_FIELD(doorbell_ctrl,
+				      GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL,
+				      S2A_DOORBELL_PORT4_ENABLE, 1);
+	doorbell_ctrl = REG_SET_FIELD(doorbell_ctrl,
+				      GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL,
+				      S2A_DOORBELL_PORT4_AWID, 0xf);
+	doorbell_ctrl = REG_SET_FIELD(doorbell_ctrl,
+				      GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL,
+				      S2A_DOORBELL_PORT4_RANGE_OFFSET,
+				      SRIOV_VPE_DOORBELL_INDEX);
+	doorbell_ctrl = REG_SET_FIELD(doorbell_ctrl,
+				      GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL,
+				      S2A_DOORBELL_PORT4_RANGE_SIZE,
+				      SRIOV_VPE_DOORBELL_SIZE);
+	doorbell_ctrl = REG_SET_FIELD(doorbell_ctrl,
+				      GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL,
+				      S2A_DOORBELL_PORT4_AWADDR_31_28_VALUE, 0xf);
+	WREG32_SOC15(NBIO, 0, regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL, doorbell_ctrl);
+
+	doorbell_ctrl1 = RREG32_SOC15(NBIO, 0, regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1);
+	doorbell_ctrl1 = REG_SET_FIELD(doorbell_ctrl1,
+				       GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1,
+				       S2A_DOORBELL_PORT4_TARGET_PORT_TYPE, 0);
+	doorbell_ctrl1 = REG_SET_FIELD(doorbell_ctrl1,
+				       GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1,
+				       S2A_DOORBELL_PORT4_TARGET_DIEID, 0);
+	doorbell_ctrl1 = REG_SET_FIELD(doorbell_ctrl1,
+				       GDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1,
+				       S2A_DOORBELL_PORT4_TARGET_PORT_ID, 0);
+	WREG32_SOC15(NBIO, 0, regGDC_S2A0_S2A_DOORBELL_ENTRY_4_CTRL1,
+		     doorbell_ctrl1);
+}
+
+static void
+sriov_nbif_v7_10_assign_multi_media_doorbell(struct amdgpu_device *adev)
+{
+	sriov_nbif_v7_10_vpe_doorbell_init(adev);
+}
+
+static void
+sriov_nbif_v7_10_enable_vf_access_mmio_over_512k(struct amdgpu_device *adev)
+{
+	u32 val;
+
+	val = RREG32(SOC15_REG_OFFSET(NBIO, 0,
+				      regRCC_STRAP0_RCC_DEV0_EPF0_STRAP9));
+	val |= RCC_STRAP0_RCC_DEV0_EPF0_STRAP9__STRAP_NBIF_ROM_BAR_DIS_CHICKEN_DEV0_F0_MASK;
+	WREG32(SOC15_REG_OFFSET(NBIO, 0,
+				regRCC_STRAP0_RCC_DEV0_EPF0_STRAP9), val);
+}
+
+static void
+sriov_nbif_v7_10_enable_vf_reg_write_access(struct amdgpu_device *adev,
+					    unsigned int vf_idx)
+{
+	u32 val;
+
+	val = RREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_VF_REGWR_EN));
+	WREG32(SOC15_REG_OFFSET(NBIO, 0, regBIF_BX0_VF_REGWR_EN),
+	       val | BIT(vf_idx));
+}
+
+static void
+sriov_nbif_v7_10_enable_pci_atomic_request(struct amdgpu_device *adev)
+{
+	u16 val;
+	int pos;
+
+	pos = pci_find_capability(adev->pdev, PCI_CAP_ID_EXP);
+	if (!pos) {
+		dev_err(adev->dev, "SR-IOV: PCIE capability not found\n");
+		return;
+	}
+
+	pci_read_config_word(adev->pdev, pos + PCI_EXP_DEVCTL2, &val);
+	val |= PCI_EXP_DEVCTL2_ATOMIC_REQ;
+	pci_write_config_word(adev->pdev, pos + PCI_EXP_DEVCTL2, val);
+}
+
+static void sriov_nbif_v7_10_disable_vf_flr(struct amdgpu_device *adev)
+{
+	u32 val;
+
+	val = RREG32(SOC15_REG_OFFSET(NBIO, 0,
+				      regRCC_STRAP0_RCC_DEV0_EPF0_STRAP4));
+	val &= ~RCC_STRAP0_RCC_DEV0_EPF0_STRAP4__STRAP_FLR_EN_DEV0_F0_MASK;
+	WREG32(SOC15_REG_OFFSET(NBIO, 0,
+				regRCC_STRAP0_RCC_DEV0_EPF0_STRAP4), val);
+}
+
 static int sriov_nbif_v7_10_mailbox_irq_enable(struct amdgpu_device *adev,
 					       bool valid_enable,
 					       bool ack_enable)
@@ -209,7 +333,62 @@ static int sriov_nbif_v7_10_mailbox_reset(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int sriov_nbif_v7_10_gpuiov_set_vf_access(struct amdgpu_device *adev,
+						 struct pci_dev *pdev,
+						 unsigned int vf_idx,
+						 u32 access_mask)
+{
+	u32 bit;
+	u32 tmp;
+	u32 origin;
+
+	if (!pdev || vf_idx >= adev->num_vfs || vf_idx >= 31)
+		return -EINVAL;
+
+	bit = BIT(vf_idx);
+
+	tmp = RREG32_SOC15(NBIO, 0, regBIF_BX0_VF_FB_EN);
+	origin = tmp;
+	if (access_mask & SRIOV_VF_ACCESS_FB)
+		tmp |= bit;
+	else
+		tmp &= ~bit;
+	if (tmp != origin)
+		WREG32_SOC15(NBIO, 0, regBIF_BX0_VF_FB_EN, tmp);
+
+	tmp = RREG32_SOC15(NBIO, 0, regBIF_BX0_VF_DOORBELL_EN);
+	origin = tmp;
+	if (access_mask & SRIOV_VF_ACCESS_DOORBELL)
+		tmp |= bit;
+	else
+		tmp &= ~bit;
+	if (tmp != origin)
+		WREG32_SOC15(NBIO, 0, regBIF_BX0_VF_DOORBELL_EN, tmp);
+
+	tmp = RREG32_SOC15(NBIO, 0, regBIF_BX0_VF_REGWR_EN);
+	origin = tmp;
+	if (access_mask & SRIOV_VF_ACCESS_MMIO_REG_WRITE)
+		tmp |= bit;
+	else
+		tmp &= ~bit;
+	if (tmp != origin)
+		WREG32_SOC15(NBIO, 0, regBIF_BX0_VF_REGWR_EN, tmp);
+
+	return 0;
+}
+
 const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs = {
+	.enable_func_doorbell_access =
+		sriov_nbif_v7_10_enable_func_doorbell_access,
+	.assign_multi_media_doorbell =
+		sriov_nbif_v7_10_assign_multi_media_doorbell,
+	.enable_vf_access_mmio_over_512k =
+		sriov_nbif_v7_10_enable_vf_access_mmio_over_512k,
+	.enable_vf_reg_write_access =
+		sriov_nbif_v7_10_enable_vf_reg_write_access,
+	.enable_pci_atomic_request =
+		sriov_nbif_v7_10_enable_pci_atomic_request,
+	.disable_vf_flr = sriov_nbif_v7_10_disable_vf_flr,
 	.mailbox_irq_enable = sriov_nbif_v7_10_mailbox_irq_enable,
 	.mailbox_get_index = sriov_nbif_v7_10_mailbox_get_index,
 	.mailbox_update_index = sriov_nbif_v7_10_mailbox_update_index,
@@ -218,4 +397,5 @@ const struct sriov_nbio_funcs sriov_nbif_v7_10_nbio_funcs = {
 	.mailbox_trn_msg_valid = sriov_nbif_v7_10_mailbox_trn_msg_valid,
 	.mailbox_ack_msg = sriov_nbif_v7_10_mailbox_ack_msg,
 	.mailbox_reset = sriov_nbif_v7_10_mailbox_reset,
+	.gpuiov_set_vf_access = sriov_nbif_v7_10_gpuiov_set_vf_access,
 };
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index e3d5c9c196ef..21afb2e698f6 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -128,6 +128,59 @@ static int sriov_vfmgr_map_vf_dev_res(struct amdgpu_device *adev,
 	return -ENODEV;
 }
 
+static void
+sriov_vfmgr_enable_func_doorbell_access(struct amdgpu_device *adev, bool enable)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (sriov->nbio_funcs->enable_func_doorbell_access)
+		sriov->nbio_funcs->enable_func_doorbell_access(adev, enable);
+}
+
+static void sriov_vfmgr_assign_multi_media_doorbell(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (sriov->nbio_funcs->assign_multi_media_doorbell)
+		sriov->nbio_funcs->assign_multi_media_doorbell(adev);
+}
+
+static void
+sriov_vfmgr_enable_vf_access_mmio_over_512k(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (sriov->nbio_funcs->enable_vf_access_mmio_over_512k)
+		sriov->nbio_funcs->enable_vf_access_mmio_over_512k(adev);
+}
+
+static void
+sriov_vfmgr_enable_vf_reg_write_access(struct amdgpu_device *adev,
+				       unsigned int vf_idx)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (sriov->nbio_funcs->enable_vf_reg_write_access)
+		sriov->nbio_funcs->enable_vf_reg_write_access(adev, vf_idx);
+}
+
+static void
+sriov_vfmgr_enable_pci_atomic_request(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (sriov->nbio_funcs->enable_pci_atomic_request)
+		sriov->nbio_funcs->enable_pci_atomic_request(adev);
+}
+
+static void sriov_vfmgr_disable_vf_flr(struct amdgpu_device *adev)
+{
+	struct amdgpu_sriov *sriov = adev->sriov;
+
+	if (sriov->nbio_funcs->disable_vf_flr)
+		sriov->nbio_funcs->disable_vf_flr(adev);
+}
+
 static int sriov_vfmgr_build_fb_layout(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
@@ -269,6 +322,10 @@ int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
 	}
 
 	r = sriov_gpuiov_set_vf_access(adev, vf_idx, access_mode);
+	if (r == -EOPNOTSUPP && adev->sriov->nbio_funcs &&
+	    adev->sriov->nbio_funcs->gpuiov_set_vf_access)
+		r = adev->sriov->nbio_funcs->gpuiov_set_vf_access(
+			adev, res->pdev, vf_idx, access_mask);
 	if (r)
 		return r;
 
@@ -352,8 +409,15 @@ static int sriov_vfmgr_hw_init(struct amdgpu_device *adev)
 		r = sriov_vfmgr_map_vf_dev_res(adev, i);
 		if (r)
 			goto err_unmap;
+		sriov_vfmgr_enable_vf_reg_write_access(adev, i);
 	}
 
+	sriov_vfmgr_enable_func_doorbell_access(adev, true);
+	sriov_vfmgr_assign_multi_media_doorbell(adev);
+	sriov_vfmgr_enable_pci_atomic_request(adev);
+	sriov_vfmgr_enable_vf_access_mmio_over_512k(adev);
+	sriov_vfmgr_disable_vf_flr(adev);
+
 	r = sriov_vfmgr_build_fb_layout(adev);
 	if (r)
 		goto err_unmap;
@@ -370,6 +434,7 @@ static int sriov_vfmgr_hw_init(struct amdgpu_device *adev)
 	vfmgr->hw_init = false;
 	while (i--)
 		sriov_vfmgr_unmap_vf_dev_res(adev, i);
+	sriov_vfmgr_enable_func_doorbell_access(adev, false);
 	return r;
 }
 
@@ -380,6 +445,7 @@ static int sriov_vfmgr_hw_fini(struct amdgpu_device *adev)
 
 	for (i = 0; i < vfmgr->num_vfs; i++)
 		sriov_vfmgr_unmap_vf_dev_res(adev, i);
+	sriov_vfmgr_enable_func_doorbell_access(adev, false);
 	vfmgr->resources_ready = false;
 	vfmgr->hw_init = false;
 
-- 
2.34.1

