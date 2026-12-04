Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7A9606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dTqQ7Hz7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 789F3112E9F;
	Fri,  4 Dec 2026 10:54:13 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010034.outbound.protection.outlook.com
 [52.101.193.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BCB3112E9F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:54:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qYXmo7kFciyhx8KOJCtwM/bWBL/tcuaiK0x5pI5IopdNvPPan3+3XJye9L8Z40eGC4XeLvfIQoXAxusQDLx84NcVTjsd4TXxOiV2pZS3a1AQq7Aicc/1LAH7gOftXnp6V6XGxkMiknzL6Ff6iz4dIziYu8Y6xre6urtw7NZJFeqrZRRN8/qsaFrG+PxFJISTWFcQwehFT0cRnl6Wri89m6COaIC6nIQDpDqY1t1tS9glOdxp0NkMnaFNsPqBcLK6QQOBZ9a7F3bcmB7ycDr8iQT+Qhu1qskyok3kLCtISUZz8vgA1cXdfnrPsAt2bviqtkuYAO9m7Fh+r4zFR2TVxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=srlz3QIinzauPcHvfs42bjpxg7JUU3rLdI4xeN5LouY=;
 b=bC7xBwhJMbxcyMpVQgGJJkBOcxlqHit6bsASadQWMm/xwXg/dwY8BvAbcKaXdL8f+nLjZwonoh7LgSVZ+C2eutswj+LpQnXIGDk23wVZiaUaXMK3DfkQ4PN2r+i3xyuTBZ5x3XhyGL9AhmvQSfZqgUOoWSYFefuAivTUQhLf5Z6GO4k54izu+8UJxk5fMy73Oyex86HClkFmRDFnI9rjrEC2DdSCOEVLB9B8vFsV8t3nRR796DCEa1fsFHatmRJrCoK04QBIok+3qOh8Z53AJ8qui4kuSKHCa0Gt0dcnyERfGNGsoTTHHtRdnZbGbK2NPmX4VKMjM1BSZgSwnY6yMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=srlz3QIinzauPcHvfs42bjpxg7JUU3rLdI4xeN5LouY=;
 b=dTqQ7Hz7xSWkU0jANlzFERhUSCRiDPtCvVsv+6RYXVHTw38MRD30yDzBJBfxYyakm1IyT7HUPnIwtOBGMycQh8eM2O1TXbBUJUGoCzojqM5Xh3+EvHoahiBMiXWxRcnItvs9ukzCEWQKVYcraVRDvTxQKWUGU2WDjMb6VeYtvG4=
Received: from BY5PR17CA0054.namprd17.prod.outlook.com (2603:10b6:a03:1b8::29)
 by DS7PR12MB6096.namprd12.prod.outlook.com (2603:10b6:8:9b::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.11; Fri, 4 Dec 2026 10:54:03 +0000
Received: from PH4PEPF0000B60F.namprd21.prod.outlook.com
 (2603:10b6:a03:1b8:cafe::3d) by BY5PR17CA0054.outlook.office365.com
 (2603:10b6:a03:1b8::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:54:02 +0000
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
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 10:54:02 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:54:01 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:54:00 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 12/34] drm/amd/sriov: update PF PSP init for IOVM
 firmware
Date: Fri, 4 Dec 2026 18:54:00 +0800
Message-ID: <03c895349c3ea2ce12e726c4a978463fdcf42174.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60F:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: 7eabe088-8cf4-4f78-fb6f-08df51f4e8b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261026140227099003|261102123227099003|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 1eLaNV8Yq1c/Au+IgmvR7OTVj3EfzPgeRaLPMCGewq6kpTLGlqqyOMXAHF/PmrLXWdRMKWGkwJ6Ye7F5KuXlorc5AUY7NxcZ81akke+Rw/NHHqMKDnNZxJ0pm2NII3cH2As/LRHahWk+pb4OMN95/xUAtl75Ex/MYfoA08YYl375t9PKFE1Q7deh333L2Ceugv3kH/VVGU4aDCCDnm57MG3tkPSC74VdY20MDj1ntMe+83F0D5YS4/p/Vjk5RnVas3Zm41gM3gsUKJrqJkRMAV8Pr0zwzFQpm8F9D13Fja2pu947waJh77BI2uDPvVKL86gMwijiZIjNRDEZswVHqJMk476AU+I3FfNVM8jpIzm9Uf5nmCgsUsMnM44dsI0RjSSJvyhpehkXtVA1E5E3LAIou75j5rwpKtOKD9C0NuAmv+h2Bchy7qKGH5Dn1cHyA2ZnXcd4QMUEn2BOBwRdEDw/llelmSnzrg/wbJWOCFvPg6Yk2RWGPH0Oe8Y+nlg3IpG82+wgoymsFFaAPlIMo4ag1zpCBxae3StJzRpaQ8lN/mP2RcpzwY4MXRvmUn+1+RhtdwIsZ11ORmsGvesQd9C6Loz5kQboqGfNXiX9KtuIM79EVYoceDsLSmJ6kY+bKp5fTK/u+ReYmPbK+WasSluMAgaE6466jKH8/VXhDh6USMv71Qk7bF4lFIumGSayegImQiyNmeVGlA6PMt+Q9w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0hB7ddQzGqGQh+vn1FyqQ58letY13vV/tL03RHeTH0SMZvzr9Rg/1aChJp928np/C1lrXy7uv8NHvv5ClosiZnXveHkSctukoFtrAF5ekp9GzWqkBpEXKnQpJVpwB3i0FOA3zV4ckL6GAg+ada6QZA24tTGL6YWB2iVTWajp4T9DPPLzjAUsSuNq7zwIy8QfCb0seM0wQtv79GjqwFSCZfQJUu7rg3x8Bu6KyJkGhRwMTITw+5UwwyKN8gJuPhwYOCoPWZkSYHdrG9lY+mOh260JnbBlv118km8dULXFd5tAUDqQ+8rQKCJt2K8Kz++B+osAg33DNwNaR1nTSbu+fmbHCtcLi/5nsRJvc0lF4UBV6OPSL2JYf26wrhju67u/CmI1OsoMpV38U8D9N4P7KUcxHvuBEvgBRvYsD19aM12UuOodmbItNjV5HSqN7Z/G
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:54:02.6633 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7eabe088-8cf4-4f78-fb6f-08df51f4e8b1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096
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

Stage SR-IOV PSP firmware in PF-visible VRAM, load the IOVM driver
during PSP hardware start, and configure the enabled VF count.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c | 87 ++++++++++++++++++++++---
 1 file changed, 77 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 28c6f3a20e78..93f6452d6154 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -711,8 +711,12 @@ static int psp_sw_init(struct amdgpu_ip_block *ip_block)
 		}
 	}
 
+	/* SR-IOV PSP firmware staging must be in PF-visible VRAM. */
 	ret = amdgpu_bo_create_kernel(adev, PSP_1_MEG, PSP_1_MEG,
-				      (amdgpu_sriov_vf(adev) || adev->debug_use_vram_fw_buf || adev->gmc.xgmi.connected_to_cpu) ?
+				      (amdgpu_sriov_vf(adev) ||
+				       amdgpu_sriov_pf(adev) ||
+				       adev->gmc.xgmi.connected_to_cpu ||
+				       adev->debug_use_vram_fw_buf) ?
 				      AMDGPU_GEM_DOMAIN_VRAM : AMDGPU_GEM_DOMAIN_GTT,
 				      &psp->fw_pri_bo,
 				      &psp->fw_pri_mc_addr,
@@ -766,6 +770,9 @@ static int psp_sw_fini(struct amdgpu_ip_block *ip_block)
 	amdgpu_ucode_release(&psp->ta_fw);
 	amdgpu_ucode_release(&psp->cap_fw);
 	amdgpu_ucode_release(&psp->toc_fw);
+	amdgpu_ucode_release(&psp->iovm_drv_fw);
+	memset(&psp->iovm_drv, 0, sizeof(psp->iovm_drv));
+	psp->iovm_enabled = false;
 
 	kfree(psp->cmd);
 	psp->cmd = NULL;
@@ -2181,6 +2188,28 @@ static int psp_asd_initialize(struct psp_context *psp)
 	return ret;
 }
 
+static int psp_set_num_vfs(struct psp_context *psp, uint32_t num_vfs)
+{
+	struct psp_gfx_cmd_resp *cmd;
+	int ret;
+
+	cmd = acquire_psp_cmd_buf(psp);
+	cmd->cmd_id = GFX_CMD_ID_NUM_ENABLED_VFS;
+	cmd->cmd.cmd_num_vfs.number_of_vfs = num_vfs;
+
+	ret = psp_cmd_submit_buf(psp, NULL, cmd, psp->fence_buf_mc_addr);
+	if (!ret && cmd->resp.status) {
+		dev_err(psp->adev->dev,
+			"PSP failed to set SR-IOV num_vfs=%u, status=0x%x\n",
+			num_vfs, cmd->resp.status);
+		ret = -EIO;
+	}
+
+	release_psp_cmd_buf(psp);
+
+	return ret;
+}
+
 static void psp_prep_ta_unload_cmd_buf(struct psp_gfx_cmd_resp *cmd,
 				       uint32_t session_id)
 {
@@ -3538,15 +3567,6 @@ static int psp_hw_start(struct psp_context *psp)
 			}
 		}
 
-		if ((is_psp_fw_valid(psp->intf_drv)) &&
-		    (psp->funcs->bootloader_load_intf_drv != NULL)) {
-			ret = psp_bootloader_load_intf_drv(psp);
-			if (ret) {
-				dev_err(adev->dev, "PSP load intf drv failed!\n");
-				return ret;
-			}
-		}
-
 		if ((is_psp_fw_valid(psp->dbg_drv)) &&
 		    (psp->funcs->bootloader_load_dbg_drv != NULL)) {
 			ret = psp_bootloader_load_dbg_drv(psp);
@@ -3583,6 +3603,26 @@ static int psp_hw_start(struct psp_context *psp)
 			}
 		}
 
+		if (amdgpu_sriov_pf(adev) &&
+		    is_psp_fw_valid(psp->iovm_drv) &&
+		    (psp->funcs->bootloader_load_iovm_drv != NULL)) {
+			ret = psp_bootloader_load_iovm_drv(psp);
+			if (ret) {
+				dev_err(adev->dev, "PSP load iovm_drv failed!\n");
+				return ret;
+			}
+			psp->iovm_enabled = true;
+		}
+
+		if ((is_psp_fw_valid(psp->intf_drv)) &&
+		    (psp->funcs->bootloader_load_intf_drv != NULL)) {
+			ret = psp_bootloader_load_intf_drv(psp);
+			if (ret) {
+				dev_err(adev->dev, "PSP load intf drv failed!\n");
+				return ret;
+			}
+		}
+
 		if ((is_psp_fw_valid(psp->sos)) &&
 		    (psp->funcs->bootloader_load_sos != NULL)) {
 			ret = psp_bootloader_load_sos(psp);
@@ -3600,6 +3640,14 @@ static int psp_hw_start(struct psp_context *psp)
 		return ret;
 	}
 
+	if (amdgpu_sriov_pf(adev)) {
+		ret = psp_set_num_vfs(psp, adev->num_vfs);
+		if (ret) {
+			dev_err(adev->dev, "PSP set SR-IOV num_vfs failed!\n");
+			return ret;
+		}
+	}
+
 	if (!amdgpu_in_reset(adev) && !adev->in_suspend) {
 		ret = psp_update_fw_reservation(psp);
 		if (ret) {
@@ -3942,6 +3990,14 @@ static int psp_prep_load_ip_fw_cmd_buf(struct psp_context *psp,
 	int ret;
 	uint64_t fw_mem_mc_addr = ucode->mc_addr;
 
+	if (amdgpu_sriov_pf(psp->adev)) {
+		ret = psp_copy_fw(psp, ucode->kaddr, ucode->ucode_size);
+		if (ret)
+			return ret;
+
+		fw_mem_mc_addr = psp->fw_pri_mc_addr;
+	}
+
 	cmd->cmd_id = GFX_CMD_ID_LOAD_IP_FW;
 	cmd->cmd.cmd_load_ip_fw.fw_phy_addr_lo = lower_32_bits(fw_mem_mc_addr);
 	cmd->cmd.cmd_load_ip_fw.fw_phy_addr_hi = upper_32_bits(fw_mem_mc_addr);
@@ -4708,6 +4764,12 @@ static int parse_psp_v2_bin_descriptor(struct psp_context *psp,
 		psp->spdm_drv.size_bytes	= le32_to_cpu(desc->size_bytes);
 		psp->spdm_drv.start_addr	= ucode_start_addr;
 		break;
+	case PSP_FW_TYPE_PSP_IOVM_DRV:
+		psp->iovm_drv.fw_version	= le32_to_cpu(desc->fw_version);
+		psp->iovm_drv.feature_version	= le32_to_cpu(desc->fw_version);
+		psp->iovm_drv.size_bytes	= le32_to_cpu(desc->size_bytes);
+		psp->iovm_drv.start_addr	= ucode_start_addr;
+		break;
 	default:
 		dev_warn(psp->adev->dev, "Unsupported PSP FW type: %d\n", desc->fw_type);
 		break;
@@ -4778,6 +4840,9 @@ int psp_init_sos_microcode(struct psp_context *psp, const char *chip_name)
 	if (amdgpu_is_kicker_fw(adev))
 		err = amdgpu_ucode_request(adev, &adev->psp.sos_fw, AMDGPU_UCODE_REQUIRED,
 					   "amdgpu/%s_sos_kicker.bin", chip_name);
+	else if (amdgpu_sriov_pf(adev))
+		err = amdgpu_ucode_request(adev, &adev->psp.sos_fw, AMDGPU_UCODE_REQUIRED,
+					   "amdgpu/%s_sos_sriov.bin", chip_name);
 	else
 		err = amdgpu_ucode_request(adev, &adev->psp.sos_fw, AMDGPU_UCODE_REQUIRED,
 					   "amdgpu/%s_sos.bin", chip_name);
@@ -4867,6 +4932,8 @@ int psp_init_sos_microcode(struct psp_context *psp, const char *chip_name)
 
 	return 0;
 out:
+	amdgpu_ucode_release(&adev->psp.iovm_drv_fw);
+	memset(&adev->psp.iovm_drv, 0, sizeof(adev->psp.iovm_drv));
 	amdgpu_ucode_release(&adev->psp.sos_fw);
 
 	return err;
-- 
2.34.1

