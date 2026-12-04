Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB96606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wJNaEqfX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1349A112FCB;
	Fri,  4 Dec 2026 14:24:32 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011045.outbound.protection.outlook.com [52.101.52.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF5CD112FCC
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 14:24:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fGsz6OtDxPptZrMowzKvLTSYLbx0q7RtvUmhqnGlcoNAEIbv1RKpkCakz6c2PSBdMRFs5TiTtHeU8lSU9ajWt4GE9VNrdrRU77enX5ZhDv48PMCmwgbwBt9YSsDlPc8Rfc2FTEUS6g/6Y2iWhMTsm8yBdaYgGt5ALX6TK6icW1GPCWUl8DPKEtpRhq16JZlIxl3wXUeuMFF+84TZuBWzGa/C9xeTE9o8NvyZ0tMnEJTS+pmgQy9eH3EUHuJf+8896xghYm4u7uDgCU1weDrk9tyFz4j782vX7TbgaaAih4PhnqHSuDI/qR2XIRDzxRBu2OJ7PvHVaZ5lx9nVlTuNCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zS88uyCWcJkQqmdwPkJ1RMy15s7QGsf6Lhdz6kaWG9E=;
 b=Rb2TR/TvtYPrV7m8cZZRWeMyz5tLpallWPuJvawW/Q26uPI+/a4DrWwlEiXdLyuaVJ9VCwR2z75ejsr7vTkFJ0+cGA9VfySwYEuK7IMclg5nSONcRZP8Xx8rO9dh/0ooZNYDW5uCzTfTtX/3T2BB6DdSW43357t3WBKse97VU7dmbXCTxJ1Ww4W04BWn04+ur17jl39XSK2197VaElXjfL0fP3OBSLpuqmZRt1wd84ZSKEk4fL5UmkabNG6A6fEUxpxdUewncV+a29vTuJn9vPC5cg7+YUyBl5H+ovApzwWc5tsTaYdp67/vwsIvmWzVkLcvgZ+S9yBV3GFc1lPp7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zS88uyCWcJkQqmdwPkJ1RMy15s7QGsf6Lhdz6kaWG9E=;
 b=wJNaEqfXb0kARoLLhH3D2U9hBh/vDWWOOZnVX0knb+RA4u3fwaGBPzKReiuh12R4x87+YxZxtK6mZiPBOVP/bE6EWFN77LkxrkX+B9gaEzYEqCi8epoUNVnykrfEO9OwnYW2IzYLz2QkxhQzavsZj8WReASXEfZv2c2dYdNlzFE=
Received: from BL1PR13CA0277.namprd13.prod.outlook.com (2603:10b6:208:2bc::12)
 by IA0PPF73BED5E32.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bd2) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 4 Dec
 2026 14:24:15 +0000
Received: from BN2PEPF0000A893.namprd04.prod.outlook.com
 (2603:10b6:208:2bc:cafe::37) by BL1PR13CA0277.outlook.office365.com
 (2603:10b6:208:2bc::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Fri, 4
 Dec 2026 14:24:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A893.mail.protection.outlook.com (10.167.248.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:24:15 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:14 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:14 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 08:24:13 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Kevin Wang <kevin.wang@amd.com>
Subject: [PATCH 4/9] drm/amdgpu: add lsdma v8 fw query interface
Date: Fri, 4 Dec 2026 22:24:03 +0800
Message-ID: <20261204142408.988734-4-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142408.988734-1-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A893:EE_|IA0PPF73BED5E32:EE_
X-MS-Office365-Filtering-Correlation-Id: f42987be-82d8-4fbf-e770-08df52124641
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|23010399003|36860700016|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: gaWgUE6ZMunGOMN5Mpx2YjaG7L73GpHRu7Q+ZpBO0k+ixru70Us5SME+3JSK+31NR+KV6N5biiOMd5No4etaMMB8VUnj+nW6yBP9pbTYeepAT5gTeGQgDHFAofPKk7SNeBs+p4Qf7uoPd6PMK6rYCjZekwCLJ5zfrirEM65MzFHLRbCCBSMVq8QCVFxXageGiwbMOwfU8T25z0xngQcvYIpnDYgshB5pP69tEO1SVxVjttVoedDcljkgRrOvNn3PXYSt18+kQkP+oP2s71SzenvIBJh5HDnbSWp6ADocPScIrpQcwfqdc9/pocyoiOHMNz+XHGmhrhWZHUD1Bwh94IpWLwnd/fHHJuPXIAsyxxamtr+rNq7BHVl0zNZ5LQD9WosDhnxkqOFpgObDIOe3LHI4v2TeNVw+Mqar2zcw6JdEmpDc1LZmlgwnSb79rozWWD9vZbSYrQ1gD6pjF54cMyZ5IXzkjgWYlEtBky6I6Vs9ahlTcfqL1RXi9EC0Zu5+xNmA3yfU4nJ9b/HUhIoFgxFNU5ODZDSQIj1DFdUgR5XOADkVZQSxHLQjU7QK8Y43XRV69wcJRXEmsTOL9sfWSpBdKvlmalmhRQlOrbKGePVPqnTIAVkOyF5yPeuyJ8Om5+mIIfMIX/SzBdaDhaNcTBhdEPMP/ysCx7J4jw63EvyQqDFbKC1AuFtoE7RnQ7V9e7JSP0e3O/BUn86DQCYCOQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(23010399003)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: s0WCYKkEd3VueEofPgg3uCE4ELXY4tJTWaaAFX4fe1KJADCOvm6dzb/1c0HJG02zAzoQfCDJKtISgBGcG88FRK/ryRUHAI8ONFsfizKBZzfG2GjIKaI6f/CvCLt6kkkGVVksPNonz+KdS0QM2wBiL0ejtxAiEFsWaRQDY0qjbxO83o4+pbcucQEVx2H5a6NuNkxPAWNtaG1JSShGhtiuiX6GeAWcjNJw2X7HDTm2in1gQb+qelF3nwmCEDgQVCafl9KQkj+hqtfA+Pr+nuAGX5uCZsmqqbvDGranT6WszpYSZnK5LiqtH2f/DJ8UjGb2M8c97+XrU/JKJFe4Q4NKC1vTM7URB20HCSSeZwUM5ji0VYKSctKrRiEOrekzv3qTEGQ5E+SbYpDjOaeQx44EXxo4i2ngKJ411ycI+LhQkRRJ7gSnivZef9Ak5aJoszDU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:24:15.1078 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f42987be-82d8-4fbf-e770-08df52124641
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A893.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF73BED5E32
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

Add lsdma v8 fw query interface.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Kevin Wang <kevin.wang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 14 ++++++++++++++
 include/uapi/drm/amdgpu_drm.h           |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 75fc49fb4b319..e6872352e0035 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -332,6 +332,10 @@ static int amdgpu_firmware_info(struct drm_amdgpu_info_firmware *fw_info,
 		fw_info->ver = adev->sdma.instance[query_fw->index].fw_version;
 		fw_info->feature = adev->sdma.instance[query_fw->index].feature_version;
 		break;
+	case AMDGPU_INFO_FW_LSDMA:
+		fw_info->ver = adev->lsdma.fw_version;
+		fw_info->feature = adev->lsdma.feature_version;
+		break;
 	case AMDGPU_INFO_FW_SOS:
 		fw_info->ver = adev->psp.sos.fw_version;
 		fw_info->feature = adev->psp.sos.feature_version;
@@ -2028,6 +2032,16 @@ static int amdgpu_debugfs_firmware_info_show(struct seq_file *m, void *unused)
 			   i, fw_info.feature, fw_info.ver);
 	}
 
+	/* LSDMA */
+	if (adev->lsdma.fw) {
+		query_fw.fw_type = AMDGPU_INFO_FW_LSDMA;
+		ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
+		if (ret)
+			return ret;
+		seq_printf(m, "LSDMA feature version: %u, firmware version: 0x%08x\n",
+			   fw_info.feature, fw_info.ver);
+	}
+
 	/* VCN */
 	query_fw.fw_type = AMDGPU_INFO_FW_VCN;
 	ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index a9aa08c8d3095..37eeef7f43145 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -1228,6 +1228,8 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
 	#define AMDGPU_INFO_FW_VPE		0x1c
 	/* Subquery id: Query MP5 firmware version */
 	#define AMDGPU_INFO_FW_MP5		0x1d
+	/* Subquery id: Query LSDMA firmware version */
+	#define AMDGPU_INFO_FW_LSDMA		0x1e
 
 /* number of bytes moved for TTM migration */
 #define AMDGPU_INFO_NUM_BYTES_MOVED		0x0f
-- 
2.43.0

