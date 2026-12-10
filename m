Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425C5606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 19:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AO33S/Bz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8789112DE8;
	Thu, 10 Dec 2026 19:22:53 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010031.outbound.protection.outlook.com [52.101.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAE34112DE8
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 19:22:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wnCK2ZsLpthO360sZ/aC54sT805/3ARYbMlkgB+5g2RYaCmgD9ymJ5eEJkT8BBlHfljr2uM5lEibDW3qLR8zxvCS2CUIag2pkSzKebAKp4GbuHXFbGlAvCJHX1g0ewHfVGAOmGCSNqj4PNeFUqQx3i8dCBw+S1hbiJHEeYiiWgfoKkluS/mfy+KBK7LC99o0az2vndFFCuurWNmPjF4XHT9y7Twg4IXvkaDK6SEuxuq3D53ar7Xc+dUGCFRPhO4UfjurLDwyzwvx8TYX9fVEeB7Yafi1Gq8ibOoF/b9ZqrJLu/TSdYc0Zre5SDdpFqh7lOGeU6IbuOMC6PE5tWdkBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2hQh2gQBK0oaJcUOtoqPR73eFn3G4e72wshWsXdANPE=;
 b=A8QhLf3rllWyHtJ39lzM/ncxHjgfj+1ey4Y9PokwGdHTgSaZcUhGP0qb7yvRojR2RXKJ4VPEWdY8KNkJQ56z7ltbyJZ/64d5a8sUjBF5kZRsjReZd/oh3WxITUflNi/4CSCKpT8AARQiD0kDf3TPSD5B3nZtGwwHkuGGoZb0b3kYFk5H+2A7VrW+bS0AsgtseZmDoMhkXkQUjrR2uH1G3LJpmncw+aK+gT9A+JqSkP2+/XDqYKUYRDHKuvI6ypR8QM1Zut5q/hDvXbLwENaG16eFJVKrWY9QWfyPwQbr20sGW3jceIjbGdBJmxX2z9/P2A8x2vBv5suAYVL66KD8jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2hQh2gQBK0oaJcUOtoqPR73eFn3G4e72wshWsXdANPE=;
 b=AO33S/BzoPyI4d5B3S+TzOrzShDT5jMctS9CtrqM+3TCVXY3E7VJWPwRuNpHStNjwFztJoHfxRyqGkgOCO4pCRIwm8tbiyl1zqKCn7lOWHOfHSMytor5Vj2kbzJoVIsSoSMI8aWYfdu3SGN6qbebTbcpqSTwiXzfXmDiPFQttTc=
Received: from BN9PR03CA0903.namprd03.prod.outlook.com (2603:10b6:408:107::8)
 by CH0PR12MB8550.namprd12.prod.outlook.com (2603:10b6:610:192::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:22:24 +0000
Received: from BN2PEPF0000A804.namprd02.prod.outlook.com
 (2603:10b6:408:107:cafe::ac) by BN9PR03CA0903.outlook.office365.com
 (2603:10b6:408:107::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 19:22:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A804.mail.protection.outlook.com (10.167.245.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:22:24 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:22:18 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v3 9/9] drm/amdgpu: expose NVE firmware version and hardware
 info
Date: Thu, 10 Dec 2026 14:21:54 -0500
Message-ID: <20261210192156.2354487-10-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261210192156.2354487-1-ruijing.dong@amd.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A804:EE_|CH0PR12MB8550:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c3b1d49-bb8b-4530-70bc-08df56f2eb7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|11063799006|6133799003|22082099003|18002099003|261022105027099003|261028144727099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 0kVt4nA6MM9A1CcK7g6ErxjdMyoZJtSkyStwLTllAJpodCxdtUYosxafyipxV0veJ/YORpRmpkKP9GoXY5RyzN0ZmWRTZ7ZVgWAuv9kgrUC1LklI327YlBa8cru9bfnIUmILHNpqVu6Rg5mmBa41dzEcXi8gu575zVnIaevw/HSCCczGSnSTsYJiRxstGxvbRNUDOTJGIQsUi93zbsfTET9suYzBFJq7WJizhoxkwzQYSltx26FDStOT0K4sjjNw1J7l0M81dMJqmlgZLe7YMJmfrFRukuyXbGf5wTR2M9rzuHYfHaKZaLdtf4wbIy9UmHdWJo60NmYxwtHIafratxEn8QQv/S7yQCIf0kTrfXVnkKy1KnRiC3yCThJv9w/6uMdPFhXFsKA58qiUrtoH8/EHU8i7HXLy4kLc41vfE6Z/0Zv5RuiwBVs60PNGyV2U8mTt4AYOHx7sCUs2gBX7/iAyqSFwxFLBG4YasX+O3SXhK8Bet+a7O9wU8kLO6pc55I0xwMaWXLxHYeguvki+qbuhQKbkBxHUSkWzX8ESHOYR5/J6SjWUB3TnVTzES+1TAcgta/GrmqU7AYQep2NIsqQYRZhbJPPbUKGJelCZ8dpU2M19JRSvkzZl6EJQUHN7YVMqk2BYG6K/qcT69v/COVqv+6gXcrWQaCNQal1oJY3WiSv05xjP49T123js6SuR
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZcLlYX3aAlNGBgnHcR9aBa0I3pIlUMSdrkvWciqmcOSd/Go7k919C5aIBAHhwfrlIyFF+4hiRtdNYETaJviVQmLNblTDwJXrGloogKlGZcG6k/IKB/gdjb0YrTfEIWfLpS2F8PLzuGugUwh+V0w1IO2/TC8x2HTb4XNbs25hQl5r5GEJQYpnfRnBXjuMLBDBqP2xoH1o79y2YVuLeUW//q3SyHI84QnIGH4Zoe3leMyK+IOlYIEjaFrQGf1sXPFXkoWei2SglLH4LHLre+39CzkHL4I3KlO5zKQz6Js1O+QhvCHFyJqqLMSdVGVetcKgXM/wrNfDIiBUxu1Q9f8O+8r1v7phjqyA1vs3frgbOhWq4Q/5TKdfYayKrY6K5HWUEZLYFHYXwLCAapWIJEwC+e4b6nj6uATK1b+1vWwWgbq2wyQafX5bvmh6kUMq1w+X
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:22:24.2278 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c3b1d49-bb8b-4530-70bc-08df56f2eb7b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A804.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8550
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

Report NVE through the INFO ioctl: map the NVE hardware IP types to
the NVE IP block, count the NVE rings and instances, expose the IP
discovery version, and report the codec limits in the video caps query.

Add the AMDGPU_INFO_FW_NVE subquery for the firmware bundle and the
sub-system versions, with explicit AMDGPU_INFO_FW_NVE_INDEX_* values,
and list them in the amdgpu_firmware_info debugfs file.

Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v3:
- define AMDGPU_INFO_FW_NVE_INDEX_{BUNDLE,DSS,ESS,VPP,SSS} in the uapi
- map them to the sub-systems explicitly in the INFO ioctl and in the
  amdgpu_firmware_info debugfs listing
v2:
- document the AMDGPU_INFO_FW_NVE indexes

 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 95 +++++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h |  1 +
 drivers/gpu/drm/amd/amdgpu/soc21.c      | 36 ++++++++++
 include/uapi/drm/amdgpu_drm.h           |  7 ++
 4 files changed, 139 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 75cbe0d90bd1..d558be78a69d 100644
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
@@ -217,6 +226,23 @@ static enum amd_ip_block_type
 	return type;
 }
 
+/* Map an AMDGPU_INFO_FW_NVE_INDEX_* sub-system index to the NVE sub-system. */
+static int amdgpu_nve_fw_index_to_subsys(uint32_t index)
+{
+	switch (index) {
+	case AMDGPU_INFO_FW_NVE_INDEX_DSS:
+		return NVE_SUB_SYSTEM__DSS;
+	case AMDGPU_INFO_FW_NVE_INDEX_ESS:
+		return NVE_SUB_SYSTEM__ESS;
+	case AMDGPU_INFO_FW_NVE_INDEX_VPP:
+		return NVE_SUB_SYSTEM__VPP;
+	case AMDGPU_INFO_FW_NVE_INDEX_SSS:
+		return NVE_SUB_SYSTEM__SSS;
+	default:
+		return -EINVAL;
+	}
+}
+
 static int amdgpu_firmware_info(struct drm_amdgpu_info_firmware *fw_info,
 				struct drm_amdgpu_query_fw *query_fw,
 				struct amdgpu_device *adev)
@@ -234,6 +260,20 @@ static int amdgpu_firmware_info(struct drm_amdgpu_info_firmware *fw_info,
 		fw_info->ver = adev->vcn.fw_version;
 		fw_info->feature = 0;
 		break;
+	case AMDGPU_INFO_FW_NVE:
+		if (!adev->nve.num_inst)
+			return -EINVAL;
+		if (query_fw->index == AMDGPU_INFO_FW_NVE_INDEX_BUNDLE) {
+			fw_info->ver = adev->nve.fw_version;
+		} else {
+			int sub = amdgpu_nve_fw_index_to_subsys(query_fw->index);
+
+			if (sub < 0)
+				return -EINVAL;
+			fw_info->ver = adev->nve.subsys[sub].fw_version;
+		}
+		fw_info->feature = 0;
+		break;
 	case AMDGPU_INFO_FW_GMC:
 		fw_info->ver = adev->gmc.fw_version;
 		fw_info->feature = 0;
@@ -586,6 +626,28 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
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
@@ -628,6 +690,10 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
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
@@ -745,6 +811,12 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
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
@@ -772,6 +844,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
 		case AMD_IP_BLOCK_TYPE_VPE:
 			count = adev->vpe.num_instances;
 			break;
+		case AMD_IP_BLOCK_TYPE_NVE:
+			count = adev->nve.num_inst;
+			break;
 		/* For all other IP block types not listed in the switch statement
 		 * the ip status is valid here and the instance count is one.
 		 */
@@ -2024,6 +2099,26 @@ static int amdgpu_debugfs_firmware_info_show(struct seq_file *m, void *unused)
 	seq_printf(m, "VCN feature version: %u, firmware version: 0x%08x\n",
 		   fw_info.feature, fw_info.ver);
 
+	/* NVE */
+	if (adev->nve.num_inst) {
+		query_fw.fw_type = AMDGPU_INFO_FW_NVE;
+		query_fw.index = AMDGPU_INFO_FW_NVE_INDEX_BUNDLE;
+		ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
+		if (ret)
+			return ret;
+		seq_printf(m, "NVE feature version: %u, firmware version: 0x%08x\n",
+			   fw_info.feature, fw_info.ver);
+		for (i = AMDGPU_INFO_FW_NVE_INDEX_DSS; i <= AMDGPU_INFO_FW_NVE_INDEX_SSS; i++) {
+			query_fw.index = i;
+			ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
+			if (ret)
+				return ret;
+			seq_printf(m, "NVE %s feature version: %u, firmware version: 0x%08x\n",
+				   amdgpu_nve_get_subsys_name(amdgpu_nve_fw_index_to_subsys(i)),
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
index 002d85db0258..24a58219dea0 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -1193,6 +1193,13 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
 	#define AMDGPU_INFO_FW_VPE		0x1c
 	/* Subquery id: Query MP5 firmware version */
 	#define AMDGPU_INFO_FW_MP5		0x1d
+	/* Subquery id: Query NVE firmware version. Index: AMDGPU_INFO_FW_NVE_INDEX_* */
+	#define AMDGPU_INFO_FW_NVE		0x1e
+	#define AMDGPU_INFO_FW_NVE_INDEX_BUNDLE	0
+	#define AMDGPU_INFO_FW_NVE_INDEX_DSS	1
+	#define AMDGPU_INFO_FW_NVE_INDEX_ESS	2
+	#define AMDGPU_INFO_FW_NVE_INDEX_VPP	3
+	#define AMDGPU_INFO_FW_NVE_INDEX_SSS	4
 
 /* number of bytes moved for TTM migration */
 #define AMDGPU_INFO_NUM_BYTES_MOVED		0x0f
-- 
2.55.0.193.g27ea71069a

