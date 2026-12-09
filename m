Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85AA606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w5zQVTJt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5052D1126B7;
	Wed,  9 Dec 2026 21:00:48 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010016.outbound.protection.outlook.com [52.101.61.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F37311126AE
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 21:00:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GZV1cDg+bFCaPatQPEWVV2i4gGId7dQxRKzZc4DoeHOt5HXf3CutISCnOY7J5/xzP4KfZASir4Kban25zpxDzZle2relhzL1GGSnbnMI3B3VdDi6QW3JWhGcWVFYQFQ2c4hWzNlUw2+fKBNJT2hXUHAA9Gdaex4JM6uahI6f55aLgpZD6HihCHFTPCkfFkHpPylB9BMgGFJlHhOdoOJpbkz2rp5HZRIZj++QkDv+4XZ1keCriPLVl3H9RLZVkvwiaR4W9zpj5uoIbCOtDQvgTSRu83Nzbrp42DozTrPD2bD05tGxkIGrVLx8qJuj0GrWj9TO/zBSr0cqVK0YnaweMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wdpSE84+gT8/gJMH2p0xoX7I/zgyLfQRmTmU31Q1XY8=;
 b=ouZQZv3MNKksE6s/BzZ0eqv5yF24QswG/YoEIQFde/JEOyRYgTCFwY9+OVlha1ebW3cyAhoallHm7/srO1+rSa62iTuDzPXAeDpMwzwaiY2RIPe0vZxJeLRUtLxLQu/Fex1s1Dp/X8R9b/3BDkfk1RcMSYVWdXtvUxERlh+pjfJMTOFGSIzsBxhksg5Cg1JvhB6tt5w5g1O8C/AOayOHCmo113ZCghQ7WCaumBti2jAcpq4+pp3xf+tnQUWyUnjzzaE3ryab4UUS0rTeQOKjuYrzG4oYlQTweXOmz5k4uV2mPAAxFmkC4oOtjLqYaToZFZizjb/Fo3zVRgFxPGalvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wdpSE84+gT8/gJMH2p0xoX7I/zgyLfQRmTmU31Q1XY8=;
 b=w5zQVTJtDtjF8p0geOC1WF5YUaQ+I++ju8tfpMObE5DVNyCmr2tH8FyzYu2/69IgdH8s2dvqY0BxchVMpu++lVL7tmX0N4rFoU0QHDoz+4y0Ac93FNl7vhMk6l+hFTp1lHOaR/EhW8TWdNZktTrEhvDQqO49DVBaB4A6sDa8s0w=
Received: from CH0PR03CA0083.namprd03.prod.outlook.com (2603:10b6:610:cc::28)
 by MW4PR12MB7031.namprd12.prod.outlook.com (2603:10b6:303:1ef::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 21:00:30 +0000
Received: from CH3PEPF00024580.namprd04.prod.outlook.com
 (2603:10b6:610:cc:cafe::96) by CH0PR03CA0083.outlook.office365.com
 (2603:10b6:610:cc::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 21:00:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF00024580.mail.protection.outlook.com (10.167.252.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 21:00:30 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 15:00:28 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH 9/9] drm/amdgpu: expose NVE firmware version and hardware info
Date: Wed, 9 Dec 2026 16:00:04 -0500
Message-ID: <20261209210007.564033-10-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261209210007.564033-1-ruijing.dong@amd.com>
References: <20261209210007.564033-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF00024580:EE_|MW4PR12MB7031:EE_
X-MS-Office365-Filtering-Correlation-Id: 61b841f4-6878-414f-7234-08df56377558
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: kXq1fbE/rqgXCgbZpoiCMbto5rGdisDIevvNXHkGf+h8VULgFRzDcMl5Is8/f0wLnWmUCXuTkICcDAeDDu9CNW+2BlI/ZqhLoBayw85s5gupQAVyMY94tg40KoMGDmQmzmrsy7ln5sy+2b2yiKL21l2MYk2H3bwJ9vckawFzhcZ0cd/zynYQ5ZGdGY3wbJJ8flJz1DR30F//CRaUW2srSVmMYPEZiRfR3EK2pQwUcme/pPeEFHIkB02wJAbZ6uMKBVtkOlgwUFj7PcFinroyg/Ly74qYmxAQudM8Fb66hjUVgInEXIp8hYSOMdRhQ0zIRLR2i3R0X0xm/a9W/bH9rBXeA3EO67zmi6r9hsVfnn+fKjwaEhc5LJnfY1akavE1yjT6mpadMqbl+9yjh+bichXEBt8HStWLEHqDVYGiTU31yqDKD3F9A+kfJ5RVUOVnA01TeNRX5VP3muhA2cl2nXFja8/OOzSZXcdUlmPasaNkF0pEYxAfDTPZoYv9qSAC7jYfLJ0LPN4UXcP7YHKHIxy/I1Kh/3DcJPCQp7BJxwOwmpk9tthBFoTqTfIfZn65xc2twRdhfZC0lXzk6+wk++cdpz11T9VsXmZUtaacdb4QHXE63HHeBjNvIywgZWHW1I9uJBR7o8C88LX5C9mVs6y+e2YjlqYglzSOJ+xvQX8G2KUCbmkUuC676x1iOynD
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ywKY3MePgLZ/c5jEIKfEE3iLj+k7Vef0Yo76ByRFTg8vlOu49hbqwqhN9yOKWPkDcKlAONYYv7CeBFHXpNJVU8UNx/70FiNpKJ2iUrDYlU4LOhKXBa3wn9Gek468qSyrl2lXCIXCFQn9MlckP9LGXKrQUEzqGfrMFhQtQS5s4XAs0OagTjQ3QSguxCg1OiiplhZVCN8WrbgldY8TMlINH7/BKqbh/8KANKmjL736QtXIdSN2hUifIwuqpMot50c/SHRF9INTH/Z6lAkNLZttTj6q5/xYxd1cJzqMnt91Fg6zdFabpSf8KKCT3vsavHZizwIqLbAbDBX2Ix6CoWBPNy/IY+4k1JL1n08dX+64P1UxPVDijVwdZOHq5/na4iO59KooA8i0VH7hFWlA+E/ZLrG7DHa3OeSRymhplEa5s+Es7sKwfoEg+vbWCxAxPN6b
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:00:30.1260 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 61b841f4-6878-414f-7234-08df56377558
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF00024580.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7031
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

Report NVE through the INFO ioctl: map the NVE hardware ip types to
the NVE IP block, count NVE rings and instances, expose the NVE IP
discovery version, and add the AMDGPU_INFO_FW_NVE subquery for the
firmware bundle and per-subsystem versions. Also report the NVE decode
and encode codec limits through the video caps query.

Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 75 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h |  1 +
 drivers/gpu/drm/amd/amdgpu/soc21.c      | 36 ++++++++++++
 include/uapi/drm/amdgpu_drm.h           |  2 +
 4 files changed, 114 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 75cbe0d90bd1..8622cc65d577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -209,6 +209,15 @@ static enum amd_ip_block_type
 	case AMDGPU_HW_IP_VPE:
 		type = AMD_IP_BLOCK_TYPE_VPE;
 		break;
+	case AMDGPU_HW_IP_NVE_DEC:
+	case AMDGPU_HW_IP_NVE_ENC:
+	case AMDGPU_HW_IP_NVE_JPEG:
+	case AMDGPU_HW_IP_NVE_VPP:
+	case AMDGPU_HW_IP_NVE_AES_0:
+	case AMDGPU_HW_IP_NVE_AES_1:
+	case AMDGPU_HW_IP_NVE_VPP_ML:
+		type = AMD_IP_BLOCK_TYPE_NVE;
+		break;
 	default:
 		type = AMD_IP_BLOCK_TYPE_NUM;
 		break;
@@ -234,6 +243,17 @@ static int amdgpu_firmware_info(struct drm_amdgpu_info_firmware *fw_info,
 		fw_info->ver = adev->vcn.fw_version;
 		fw_info->feature = 0;
 		break;
+	case AMDGPU_INFO_FW_NVE:
+		if (!adev->nve.num_inst)
+			return -EINVAL;
+		if (query_fw->index == 0)
+			fw_info->ver = adev->nve.fw_version;
+		else if (query_fw->index <= NVE_SUB_SYSTEM__MAX)
+			fw_info->ver = adev->nve.subsys[query_fw->index - 1].fw_version;
+		else
+			return -EINVAL;
+		fw_info->feature = 0;
+		break;
 	case AMDGPU_INFO_FW_GMC:
 		fw_info->ver = adev->gmc.fw_version;
 		fw_info->feature = 0;
@@ -586,6 +606,28 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
 		ib_start_alignment = 256;
 		ib_size_alignment = 4;
 		break;
+	case AMDGPU_HW_IP_NVE_DEC:
+	case AMDGPU_HW_IP_NVE_ENC:
+	case AMDGPU_HW_IP_NVE_JPEG:
+	case AMDGPU_HW_IP_NVE_VPP:
+	case AMDGPU_HW_IP_NVE_AES_0:
+	case AMDGPU_HW_IP_NVE_AES_1:
+	case AMDGPU_HW_IP_NVE_VPP_ML: {
+		enum nve_queue_type qtype =
+			amdgpu_nve_get_queue_type(info->query_hw_ip.type);
+
+		type = AMD_IP_BLOCK_TYPE_NVE;
+		for (i = 0; i < adev->nve.num_inst; i++) {
+			for (j = 0; j < adev->nve.inst[i].num_rings; j++)
+				if (qtype == j &&
+				    adev->nve.inst[i].ring[j].sched.ready &&
+				    !adev->nve.inst[i].ring[j].no_user_submission)
+					++num_rings;
+		}
+		ib_start_alignment = 256;
+		ib_size_alignment = 64;
+		break;
+	}
 	default:
 		return -EINVAL;
 	}
@@ -628,6 +670,10 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
 			result->ip_discovery_version =
 				IP_VERSION_MAJ_MIN_REV(amdgpu_ip_version(adev, VPE_HWIP, 0));
 			break;
+		case AMD_IP_BLOCK_TYPE_NVE:
+			result->ip_discovery_version =
+				IP_VERSION_MAJ_MIN_REV(amdgpu_ip_version(adev, NVE_HWIP, 0));
+			break;
 		default:
 			result->ip_discovery_version = 0;
 			break;
@@ -745,6 +791,12 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 					return ret;
 				count = hweight32(inst_mask);
 				break;
+			case AMD_IP_BLOCK_TYPE_NVE:
+				ret = amdgpu_xcp_get_inst_details(xcp, AMDGPU_XCP_NVE, &inst_mask);
+				if (ret)
+					return ret;
+				count = hweight32(inst_mask);
+				break;
 			default:
 				return -EINVAL;
 			}
@@ -772,6 +824,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		case AMD_IP_BLOCK_TYPE_VPE:
 			count = adev->vpe.num_instances;
 			break;
+		case AMD_IP_BLOCK_TYPE_NVE:
+			count = adev->nve.num_inst;
+			break;
 		/* For all other IP block types not listed in the switch statement
 		 * the ip status is valid here and the instance count is one.
 		 */
@@ -2024,6 +2079,26 @@ static int amdgpu_debugfs_firmware_info_show(struct seq_file *m, void *unused)
 	seq_printf(m, "VCN feature version: %u, firmware version: 0x%08x\n",
 		   fw_info.feature, fw_info.ver);
 
+	/* NVE */
+	if (adev->nve.num_inst) {
+		query_fw.fw_type = AMDGPU_INFO_FW_NVE;
+		query_fw.index = 0;
+		ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
+		if (ret)
+			return ret;
+		seq_printf(m, "NVE feature version: %u, firmware version: 0x%08x\n",
+			   fw_info.feature, fw_info.ver);
+		for (i = 0; i < NVE_SUB_SYSTEM__MAX; i++) {
+			query_fw.index = i + 1;
+			ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
+			if (ret)
+				return ret;
+			seq_printf(m, "NVE %s feature version: %u, firmware version: 0x%08x\n",
+				   amdgpu_nve_get_subsys_name(i),
+				   fw_info.feature, fw_info.ver);
+		}
+	}
+
 	/* DMCU */
 	query_fw.fw_type = AMDGPU_INFO_FW_DMCU;
 	ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
index 2f595c221cf4..b40303e86108 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
@@ -52,6 +52,7 @@ enum AMDGPU_XCP_IP_BLOCK {
 	AMDGPU_XCP_GFX,
 	AMDGPU_XCP_SDMA,
 	AMDGPU_XCP_VCN,
+	AMDGPU_XCP_NVE,
 	AMDGPU_XCP_MAX_BLOCKS
 };
 
diff --git a/drivers/gpu/drm/amd/amdgpu/soc21.c b/drivers/gpu/drm/amd/amdgpu/soc21.c
index 8b8847c30d51..afa4ccb08d64 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc21.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc21.c
@@ -166,10 +166,46 @@ static const struct amdgpu_video_codecs vcn_5_3_0_video_codecs_decode_vcn0 = {
         .codec_array = vcn_5_3_0_video_codecs_decode_array_vcn0,
 };
 
+static const struct amdgpu_video_codec_info nve_v0_5_video_codecs_decode_array[] = {
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_MPEG4_AVC, 4096, 2160, 52)},
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_HEVC, 7680, 4320, 186)},
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_JPEG, 8192, 8192, 0)},
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_VP9, 7680, 4352, 0)},
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_AV1, 7680, 4352, 0)},
+};
+
+static const struct amdgpu_video_codecs nve_v0_5_video_codecs_decode = {
+	.codec_count = ARRAY_SIZE(nve_v0_5_video_codecs_decode_array),
+	.codec_array = nve_v0_5_video_codecs_decode_array,
+};
+
+/* NVE encode: AVC/HEVC/AV1 up to 4096x4096 */
+static const struct amdgpu_video_codec_info nve_v0_5_video_codecs_encode_array[] = {
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_MPEG4_AVC, 4096, 4096, 0)},
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_HEVC, 4096, 4096, 0)},
+	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_AV1, 4096, 4096, 0)},
+};
+
+static const struct amdgpu_video_codecs nve_v0_5_video_codecs_encode = {
+	.codec_count = ARRAY_SIZE(nve_v0_5_video_codecs_encode_array),
+	.codec_array = nve_v0_5_video_codecs_encode_array,
+};
 
 static int soc21_query_video_codecs(struct amdgpu_device *adev, bool encode,
 				 const struct amdgpu_video_codecs **codecs)
 {
+	if (adev->nve.num_inst) {
+		switch (amdgpu_ip_version(adev, NVE_HWIP, 0)) {
+		case IP_VERSION(0, 5, 0):
+		case IP_VERSION(0, 5, 1):
+			*codecs = encode ? &nve_v0_5_video_codecs_encode
+					 : &nve_v0_5_video_codecs_decode;
+			return 0;
+		default:
+			break;
+		}
+	}
+
 	if (adev->vcn.num_vcn_inst == hweight8(adev->vcn.harvest_config))
 		return -EINVAL;
 
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 002d85db0258..f5310224c1db 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -1193,6 +1193,8 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
 	#define AMDGPU_INFO_FW_VPE		0x1c
 	/* Subquery id: Query MP5 firmware version */
 	#define AMDGPU_INFO_FW_MP5		0x1d
+	/* Subquery id: Query NVE firmware version */
+	#define AMDGPU_INFO_FW_NVE		0x1e
 
 /* number of bytes moved for TTM migration */
 #define AMDGPU_INFO_NUM_BYTES_MOVED		0x0f
-- 
2.55.0.193.g27ea71069a

