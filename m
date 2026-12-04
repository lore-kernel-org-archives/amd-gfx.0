Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74238606A33B
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tJqiGfw3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1949A112E3F;
	Fri,  4 Dec 2026 10:54:00 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010062.outbound.protection.outlook.com [52.101.56.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7881B112E3F
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:53:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTZ9uRsJi9HrstLUuxd76H9hwIgudub679VORyrxhDjwJzu5uErXhdxrcVEnIeONVIH9UwKtANIDSHPG0C5MK4HEB84Vl5UdAjxidOKVrZ3RDThXrF/c3d2WwsMqf4x+LXnlkqlz0RNSn/8gWMJRn67O3qmfHGdDdWRaRBaqN3QuxzBeMVEefbnHpv22K+T5KME/rgqZvGXu6KY7OqyiXlRs3+voKQHob8rWEX2JU4VipCzjD+HdpH1yH2+TnH8OQZX+i9pqGM2eWYk/vcJqu9tGKosssvwJTOOLLYOvnu56Q2BgWw4tqPT8Ty2pCoDQyA1RHGVO7HSle7RRR4tD7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JWJ2VVHyzIR1umD9HRa3gPsAEdy7SzDqPfqRcrnlCrE=;
 b=Z9Kh3aFxmnDQ2o8YbB5Fvu+Ez+YgRdHmsTIidHPvW/vQo75AXl6a+3Peu0susu8BahvDWUq4FncRM3RkD0yCH1Zfq/nT0AkvwYRESidviHYZYM5bmwByojbBa0liDs335zJN8iSuUBx8Y9RxVMpgT4pO1QFGS8CobFOJLzx0IRboeIuG5UiCQgoLRHcXLjJJiItX+P92WDu7Eebc+rcNWbyC7SbdhQURXHl6ZRnmY64Vfsz68W3W15ErZ0LANMlyOxmS7m+BiIvl6gaPznFxx2nGYkQwNJamP20Cj7rnUeo92fcX96/piHA8c85TKGsvgB0FOb9LA2aXMNfwcUcBVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JWJ2VVHyzIR1umD9HRa3gPsAEdy7SzDqPfqRcrnlCrE=;
 b=tJqiGfw34UjaV5P7fZKzFFYYWXfEJhvtYI4mwbGYby6WVa+95GhCR5N/Ynenvu1bRvlcCD2NnU+srLMbxyPe4IiSpisEOFdJW8aO483faNptMk4vS8ZmX5XuHOPUENkoVtNGtI+L99xti8mamryonyQdG9QtdbYGIJhr8QLK2h8=
Received: from PH5P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::8)
 by CH2PR12MB4150.namprd12.prod.outlook.com (2603:10b6:610:a6::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:53:48 +0000
Received: from PH4PEPF0000B60E.namprd21.prod.outlook.com
 (2603:10b6:510:34a:cafe::72) by PH5P220CA0001.outlook.office365.com
 (2603:10b6:510:34a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:53:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60E.mail.protection.outlook.com (10.167.243.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 10:53:48 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:47 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:47 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:53:46 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 10/34] drm/amd/sriov: extend PSP GFX interface for IOVM
Date: Fri, 4 Dec 2026 18:53:40 +0800
Message-ID: <f2e69dd1a881ff778741df197f7cfdb33f3212a6.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60E:EE_|CH2PR12MB4150:EE_
X-MS-Office365-Filtering-Correlation-Id: 162ee887-f81c-45f8-3381-08df51f4e000
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261028144727099003|10067099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: xCEW9A4PmOlnjIQrOb0+F9TumV6UBmFfM/i0LgOlJBNADOz0IpR6P10Kcd9QsBT9+jwvg4LsYLVs80WZiT7WaMjwxDN4zPmSiVmBXMjHCB/6NSSUPZKGttLK9qiA49D/5hioTyJX88xQtfUxwa/ruzvO0JLLzEyeLVuBz9HMfWjtPGbBswcqByHTq3mtHDb1CO0GjTW3H3uTz2P7M6TWggLFW5i8myyhSpcpM2TORSXGrIGqEuV/0Rws3Spocw6CvIc9fzf9DHmxdcMp2ZruLsEJPhbXt/4huiLZRziyKYmV/pzJOfKYHdkNkFMTq+MkEX4VdA5r6uU1V2g1l4KIIAA/DZwCp376tcxkUxOAEmVeSFTYSWpJxHQgvuD1Mu4Zh95Adc/OYQBRz3anA2B8upBBAD8qgg6QLE/efbkO/1qmKiiMBohDvb78pBgANVznZhEc0cheU6WyNjOTN6GzPwpj08NlbFdpwcwrXMNvWjVKnXqe5lQ4cWkQJ/XjlRJbp3P1wr2+uHvAZftr1arvCvDJvSTapqhHieeyn/ZA8gqPM5AnXs2UhWUGBpMxiGC/ANsBR2YYp5ApWMgrFMQc4Qk0hNweTktTynOgTxW5s8mqKjwTXxPkk4OXcWHalo0/ced4Br7n44L9RdpXs+yISXz9uIMMh8PCIHWs9LqXKKSnueZxHoukyZ1psqmGxlrFI12iUOW3efdy6irK+n3Y5g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V3bPv+P4Pk5Befof5vzKsMTykktH5jye4maEeOCy1olzU2MDaPndumYNv5h8TS5MzcAbpdOrVAXKU0FpXETYkXuNeLXNQkCf9xdl9F35OJOSYkhGtXxpGHAE7Ek7uG1MGxsaAUmbDhuAKCVWa/Jn8Ap8NKl0MHYCvIxeXaoPhmNiQ6lG95FSzCEs0YXetnuaieP9DRiN01mtmYCWDr6R6rGpa1p4Jng/VRqzwwBMzzfaiO/M+we9iCji4+IHO6IisLnRizirtle0jZ0OLfjymUlzcoqbw9GkarDsQIGAOfioa5R/A7Z64CXY9V4X9zHxwQcFGmDprWMXD3Rp2L90/y0eMnEkSLJXqOPIt2952OMW19FF0FFvzO02V3DLMB/sEl8/CdCTeZme8HJLVe4KsWkM/PoWwgQA5UIqZTs2O9F9rgGCHVUGqtSdeyQr82ZR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:48.0751 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 162ee887-f81c-45f8-3381-08df51f4e000
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4150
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

Extend PSP GFX command definitions, firmware types and debug helpers
for SR-IOV IOVM driver support.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c   |  4 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c |  6 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h |  1 +
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h   | 55 ++++++++++++++++++++++-
 4 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index 2e97a69bb00e..28c6f3a20e78 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -871,6 +871,8 @@ static const char *psp_gfx_cmd_name(enum psp_gfx_cmd_id cmd_id)
 		return "DESTROY_VMR";
 	case GFX_CMD_ID_PROG_REG:
 		return "PROG_REG";
+	case GFX_CMD_ID_NUM_ENABLED_VFS:
+		return "NUM_ENABLED_VFS";
 	case GFX_CMD_ID_GET_FW_ATTESTATION:
 		return "GET_FW_ATTESTATION";
 	case GFX_CMD_ID_LOAD_TOC:
@@ -889,6 +891,8 @@ static const char *psp_gfx_cmd_name(enum psp_gfx_cmd_id cmd_id)
 		return "SPATIAL_PARTITION";
 	case GFX_CMD_ID_FB_NPS_MODE:
 		return "NPS_MODE_CHANGE";
+	case GFX_CMD_ID_IOVM_DRV:
+		return "IOVM_DRV";
 	case GFX_CMD_ID_PERF_HW:
 		return "PERF MONITORING HW";
 	case GFX_CMD_ID_UAL_GET_INTERFACE_VER:
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
index 1632eda91acd..3989360de882 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
@@ -506,6 +506,12 @@ void amdgpu_ucode_print_psp_hdr(const struct common_firmware_header *hdr)
 				DRM_DEBUG("psp_ipkeymgr_drv_size_bytes: %u\n",
 					  le32_to_cpu(desc->size_bytes));
 				break;
+			case PSP_FW_TYPE_PSP_IOVM_DRV:
+				DRM_DEBUG("psp_iovm_drv_version: %u\n",
+					  le32_to_cpu(desc->fw_version));
+				DRM_DEBUG("psp_iovm_drv_size_bytes: %u\n",
+					  le32_to_cpu(desc->size_bytes));
+				break;
 			default:
 				DRM_DEBUG("Unsupported PSP fw type: %d\n", desc->fw_type);
 				break;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
index 15e789718ded..d0ded2c784b8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
@@ -129,6 +129,7 @@ enum psp_fw_type {
 	PSP_FW_TYPE_PSP_RAS_DRV,
 	PSP_FW_TYPE_PSP_IPKEYMGR_DRV,
 	PSP_FW_TYPE_PSP_SPDM_DRV,
+	PSP_FW_TYPE_PSP_IOVM_DRV,
 	PSP_FW_TYPE_MAX_INDEX,
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h b/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
index f42dd8ab5350..7b8fc65423fc 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
+++ b/drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h
@@ -108,6 +108,9 @@ enum psp_gfx_cmd_id
     GFX_CMD_ID_SETUP_VMR          = 0x00000009,   /* setup VMR region */
     GFX_CMD_ID_DESTROY_VMR        = 0x0000000A,   /* destroy VMR region */
     GFX_CMD_ID_PROG_REG           = 0x0000000B,   /* program regs */
+	GFX_CMD_ID_VFGATE             = 0x0000000C,   /* enable/disable SR-IOV VF gate */
+	GFX_CMD_ID_CLEAR_VF_FW        = 0x0000000D,   /* clear VF FW state */
+	GFX_CMD_ID_NUM_ENABLED_VFS    = 0x0000000E,   /* set num_available_vfs */
     GFX_CMD_ID_GET_FW_ATTESTATION = 0x0000000F,   /* Query GPUVA of the Fw Attestation DB */
     /* IDs upto 0x1F are reserved for older programs (Raven, Vega 10/12/20) */
     GFX_CMD_ID_LOAD_TOC           = 0x00000020,   /* Load TOC and obtain TMR size */
@@ -118,6 +121,7 @@ enum psp_gfx_cmd_id
     GFX_CMD_ID_CONFIG_SQ_PERFMON  = 0x00000046,   /* Config CGTT_SQ_CLK_CTRL */
     /* Dynamic memory partitioninig (NPS mode change)*/
     GFX_CMD_ID_FB_NPS_MODE        = 0x00000048,  /* Configure memory partitioning mode */
+	GFX_CMD_ID_IOVM_DRV           = 0x0000004A,   /* IOVM driver command */
     GFX_CMD_ID_PERF_HW            = 0x0000004C,   /* performance monitor */
     GFX_CMD_ID_FB_FW_RESERV_ADDR  = 0x00000050,  /* Query FW reservation addr */
     GFX_CMD_ID_FB_FW_RESERV_EXT_ADDR = 0x00000051,  /* Query FW reservation extended addr */
@@ -358,6 +362,24 @@ struct psp_gfx_cmd_save_restore_ip_fw
 struct psp_gfx_cmd_reg_prog {
 	uint32_t	reg_value;
 	uint32_t	reg_id;
+	uint32_t	reg_value_hi;
+	uint32_t	target_vfid;
+};
+
+enum psp_gfx_vfgate_action {
+	GFX_SCMD_VFGATE_STATUS	    = 0x00000000,
+	GFX_SCMD_VFGATE_ENABLE	    = 0x00000001,
+	GFX_SCMD_VFGATE_DISABLE	    = 0x00000002,
+	GFX_SCMD_VFGATE_AUTODISABLE = 0x00000003,
+};
+
+struct psp_gfx_cmd_vfgate {
+	enum psp_gfx_vfgate_action action;
+	uint32_t target_vfid;
+};
+
+struct psp_gfx_cmd_clear_vf_fw {
+	uint32_t target_vf;
 };
 
 /* Command to load TOC */
@@ -535,6 +557,20 @@ struct psp_gfx_cmd_set_npa_config_ual_v1 {
     uint32_t enable_npa_translation;
 };
 
+struct psp_iovm_drv_command_buf {
+	uint32_t reserved[64];
+};
+
+struct psp_gfx_cmd_iovm_drv {
+	uint32_t iovm_drv_int_ver;
+	uint32_t command_id;
+	struct psp_iovm_drv_command_buf command_buf;
+};
+
+struct psp_gfx_cmd_num_vfs {
+	uint32_t number_of_vfs;
+};
+
 /* All GFX ring buffer commands. */
 union psp_gfx_commands
 {
@@ -545,6 +581,8 @@ union psp_gfx_commands
     struct psp_gfx_cmd_load_ip_fw       cmd_load_ip_fw;
     struct psp_gfx_cmd_save_restore_ip_fw cmd_save_restore_ip_fw;
     struct psp_gfx_cmd_reg_prog       cmd_setup_reg_prog;
+	struct psp_gfx_cmd_vfgate         cmd_vfgate;
+	struct psp_gfx_cmd_clear_vf_fw    cmd_clear_vf_fw;
     struct psp_gfx_cmd_setup_tmr        cmd_setup_vmr;
     struct psp_gfx_cmd_load_toc         cmd_load_toc;
     struct psp_gfx_cmd_boot_cfg         boot_cfg;
@@ -558,6 +596,8 @@ union psp_gfx_commands
     struct psp_gfx_cmd_station_config_ual_v1  cmd_set_station_config_ual;
     struct psp_gfx_cmd_send_completion_ual_v1 cmd_send_completion_ual;
     struct psp_gfx_cmd_set_npa_config_ual_v1  cmd_set_npa_config_ual;
+	struct psp_gfx_cmd_iovm_drv        cmd_iovm_drv;
+	struct psp_gfx_cmd_num_vfs         cmd_num_vfs;
 };
 
 struct psp_gfx_uresp_reserved
@@ -601,7 +641,15 @@ struct psp_gfx_uresp_get_config_ual_v1
     uint32_t resp_size;
 };
 
+struct psp_gfx_uresp_vfgate {
+	uint32_t drv_version;
+};
+
 /* Union of command-specific responses for GPCOM ring. */
+#define SRIOV_MBSTATUS_ISENABLED_MASK	0x80000000u
+#define SRIOV_MBSTATUS_ERR_FWTYPE_MASK	0x0000FF00u
+#define SRIOV_MBSTATUS_ERRSTATUS_MASK	0x000000FFu
+
 union psp_gfx_uresp {
 	struct psp_gfx_uresp_reserved		reserved;
 	struct psp_gfx_uresp_bootcfg		boot_cfg;
@@ -610,6 +658,7 @@ union psp_gfx_uresp {
 	struct psp_gfx_uresp_perf_hw		perf_hw_info;
 	struct psp_gfx_uresp_get_config_ual_v1  get_config_ual;
 	struct psp_gfx_uresp_get_intf_ver_ual   get_intf_ver_ual;
+	struct psp_gfx_uresp_vfgate		vfgate;
 };
 
 /* Structure of GFX Response buffer.
@@ -623,8 +672,10 @@ struct psp_gfx_resp
     uint32_t	fw_addr_lo;	/* +8  bits [31:0] of FW address within TMR (in response to cmd_load_ip_fw command) */
     uint32_t	fw_addr_hi;	/* +12 bits [63:32] of FW address within TMR (in response to cmd_load_ip_fw command) */
     uint32_t	tmr_size;	/* +16 size of the TMR to be reserved including MM fw and Gfx fw in response to cmd_load_toc command */
-
-    uint32_t	reserved[11];
+	uint32_t	timestamp;	/* +20 */
+	uint8_t	sys_id[32];	/* +24 */
+	uint32_t	sriov_mbstatus;	/* +56 status returned by VFGATE command */
+	uint32_t	info;		/* +60 */
 
     union psp_gfx_uresp uresp;      /* +64 response union containing command-specific responses */
 
-- 
2.34.1

