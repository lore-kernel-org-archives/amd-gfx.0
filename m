Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A9A606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gss/7AUW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D985113978;
	Fri, 18 Dec 2026 18:26:37 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B11D113977
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:26:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yb9U5C/EvZ4rG0DrUY2StR58mjiDAuUXSLTENEO4KKOqbTaP5hoNryMCe6Jv0WmOWF14SdA48wgYB4ytEhkNSSM2U3PWpq33gLgikQSVkF7ruM2N9KS3JgzpwamsQjzgX710/8/cSddev2qbSLVT2T1qJ741zN75n36T9d+sVbH6Rtp8SDCRDNRv/SBz11SVZyoRFVE59QvgsyNuIyByS4u75+5hyfgWP0ln/q4xHmEgYRNmfFrrOfnQL0gn/ki6y0YWv6yLSsoKmdyO7R1uvNqkCJqmwp2RJzSePmiyIsyDFPu029Vv1GBFMDdG2Uu0tffTnufGi7xuAJ5C/vHmEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=86MiY3tnfGUrUNM0xKXdB8ahHxLojloifUFTFdhnNOU=;
 b=BEp5oq/td4d1NEsOEQ6ZY9qRLsayme/ZdBkxYF3UQRMyyVsQJ59GKZYDUOqUOsWy3E7dLko/Mw6vT6zBG6QnzhxwOdPU6e0m6LpiOwnkwCjxAtTAxpUu4xnZMShXzD+X2kDBTVNUyXi0682tHO4QB+HCT13oME6UwzU+gPwXFMaXYKkTi6B0VG1xrxdIPRsSyA1b88HrXoyeg2JmWjllyZqPXut5vhCeMLa+3NXDhaRRp37NiuBtNFH7W+mP9ldie5vp/z5WbyO3z4EkEnSvqQSk81ZhsBujGkswybwHlpT3Nz3HavBaG2pads3+lSxjzR5y4bX3nPJhwW1PahbSPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=86MiY3tnfGUrUNM0xKXdB8ahHxLojloifUFTFdhnNOU=;
 b=gss/7AUW2mVi/nTzB4Vn3UFzeGYStvBT4EblbON6pp9+3JJIGorno62yndimVIr2IPVN44164hKAIksaawvd0i7wBOAK302ZaCvbPdM1zyN0KcRwqAkNRfpSDTjQSGrO51bmILcrrqyyHdLvGefMd4Lq+FhLRBfDvDdUHEofdj8=
Received: from BYAPR06CA0072.namprd06.prod.outlook.com (2603:10b6:a03:d4::22)
 by DS7PR12MB5934.namprd12.prod.outlook.com (2603:10b6:8:7d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:26:26 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:a03:d4:cafe::a3) by BYAPR06CA0072.outlook.office365.com
 (2603:10b6:a03:d4::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:26:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037BB.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:26:26 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:26:23 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:26:22 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Candice Li <candice.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/4] drm/amdgpu: add RAS capability callback for psp v15_0_3
Date: Fri, 18 Dec 2026 13:26:13 -0500
Message-ID: <20261218182615.1351840-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182615.1351840-1-alexander.deucher@amd.com>
References: <20261218182615.1351840-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|DS7PR12MB5934:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a4dfd52-ccb9-4391-5ece-08df5d346d77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|11063799006|56012099006|261009221227099003|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0lSEUCPnwgYdxtBpM1RgdHEPV/y0FFxZl4j2IQwFX4wyarrxr6WymbyitaMt2y/1D2fmr9VCd1noNW+Xtc+t/qElJPm306uUM0Wzwmmce/7MEzTxR8pvRwsq6vzkXFmFxTiiNRtZwPetW4XHnVTSPF9GL4jnxmFPDItdpL33VsUCg0jooY4AYh4Hda4nMaqnizq68VJpfJ4wIrZzBse7B7ObGNPCz5ssGQ/47XNJjqhY5QXvtuTSyJQiansegDqXW1CllzB9qc2ZLglEwKa3opPyA8j/r4bA+xIJqRJbFKNmKJ02atQb9uVWB+vU5SK+Cte6mhqCamq7aFItw65mheIdxKRsMgyvhSxz0ry/HvDvcUpGsJ6+OsKPC3lPHuO5i3B9AqZi6KQwV8Zjhcvt+naNhYeigbWl1wi2d/DEgD7oZY7qGDmoOQG8Mex9cmSPSDv1B+lnlx/Y7z09Q/uvHaDG57XZz6WszJX2bVmz7pCAw9oSHKnNkVUEI4ZRoHNjYs3lKgEe8QJPED1p3K8lPZ8R5GVwQ3tgUjEilKT4NHvYq3QB8RZ8PuNPT601/dillOmOItJBUj5O0oiMLDbwF771MY8gQXsfyG76y8Y0MBfQSsvzcazWDWdufyK673R03V7+V4O08FeR2NkkfEWYK+X9CHzusVmrDCKIx+lVdCyC1ldDRCYgmMuXwBQp2imJCq4HpS7ea5cSKqa2Zrcg3A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yI8XIE6r/mAJoJKDkalCb3LYTnXkaZ8CVl3owMtZi8wjSgJzd4LIVmqbNLAtR9LKXmU9vmzR7d4rsZ+ESbDJA8gnBs5+J1grwtQjNzWsVkqpDlBOg9MEM1pW1m7RdXv2uGyUIrdT4FClrJKzue6yVPLDyzcN0A1Pvr35t2MKLiX/Fk7Em06Kf25UeTmnmmxon5P4bVmyY+JgITdCYp5/+1nkXxjKhPGeiEgL2Udva4Yx9Ve0j6hqxR01kLnYcALf+gljkDaiW4T3W/U/ajnB4xb50eL4BHwXtfruc/PKNg2KAUvZLdeLbLOUJbIIajbKZQKFWgQRwD+6aEGzNYTykj21XO0To7nX4Q1ugysaVBgxPqTVLRTTCL8NmOFumS/jvJmyx0ky3yCdcoXKAvf24u97E+wxDtk2il4QdBHmhwKznrHBwCOcVoEq0UR1m17m
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:26:26.4848 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a4dfd52-ccb9-4391-5ece-08df5d346d77
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5934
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

Read C2PMSG_127 and map TA block bits into ras_hw_enabled so
ras_ctrl can inject UMC errors on MP0 15.0.3.

Signed-off-by: Candice Li <candice.li@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c  |  1 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c | 38 ++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index cf608eea6ffe7..249f9b83e2a32 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -3331,6 +3331,7 @@ static bool amdgpu_ras_asic_supported(struct amdgpu_device *adev)
 		case IP_VERSION(13, 0, 14):
 		case IP_VERSION(13, 0, 15):
 		case IP_VERSION(14, 0, 3):
+		case IP_VERSION(15, 0, 3):
 		case IP_VERSION(15, 0, 8):
 			return true;
 		default:
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index f70699d914ac4..6c48958f2172c 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -838,6 +838,43 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firmware_info *ucode,
 	return 0;
 }
 
+/* ta_bit matches RAS_TA_MPASP_BLOCK in ras_psp_v15_0_3. */
+static const struct {
+	unsigned int block;
+	unsigned int ta_bit;
+} psp_v15_0_3_ras_map[] = {
+	{ AMDGPU_RAS_BLOCK__UMC, 0 },
+	{ AMDGPU_RAS_BLOCK__GFX, 1 },
+	{ AMDGPU_RAS_BLOCK__SDMA, 2 },
+	{ AMDGPU_RAS_BLOCK__MMHUB, 3 },
+	{ AMDGPU_RAS_BLOCK__ATHUB, 4 },
+	{ AMDGPU_RAS_BLOCK__PCIE_BIF, 5 },
+	{ AMDGPU_RAS_BLOCK__SMN, 6 },
+};
+
+static bool psp_v15_0_3_get_ras_capability(struct psp_context *psp)
+{
+	struct amdgpu_device *adev = psp->adev;
+	struct amdgpu_ras *con = amdgpu_ras_get_context(adev);
+	u32 reg_data;
+	unsigned int i;
+
+	if (amdgpu_sriov_vf(adev) || !con)
+		return false;
+
+	reg_data = RREG32_SOC15(MP0, 0, regMPASP_PCRU0_MPASP_C2PMSG_127);
+
+	adev->ras_hw_enabled = 0;
+	for (i = 0; i < ARRAY_SIZE(psp_v15_0_3_ras_map); i++) {
+		if (reg_data & BIT(psp_v15_0_3_ras_map[i].ta_bit))
+			adev->ras_hw_enabled |= BIT(psp_v15_0_3_ras_map[i].block);
+	}
+
+	con->poison_supported = !!(reg_data & BIT(31));
+
+	return true;
+}
+
 static const struct psp_funcs psp_v15_0_3_funcs = {
 	.init_microcode = psp_v15_0_3_init_microcode,
 	.is_sos_alive = psp_v15_0_3_is_sos_alive,
@@ -863,6 +900,7 @@ static const struct psp_funcs psp_v15_0_3_funcs = {
 	.dump_spirom = psp_v15_0_3_dump_spirom,
 	.vbflash_stat = psp_v15_0_3_vbflash_status,
 	.get_fw_type = psp_v15_0_3_get_fw_type,
+	.get_ras_capability = psp_v15_0_3_get_ras_capability,
 };
 
 void psp_v15_0_3_set_psp_funcs(struct psp_context *psp)
-- 
2.56.1

