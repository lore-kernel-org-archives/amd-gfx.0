Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8D5606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 04:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=epZbUVc6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B4E910FB9F;
	Thu, 10 Dec 2026 04:28:32 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013053.outbound.protection.outlook.com
 [40.93.201.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D7FE10FA13
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:28:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VLlyA+zBDC3uCpdmvXrBBybI18UKLJMckbaA9zGwCY+ZeXuZ/y+pAp0iMhfHHyh5ZpE+W3Tg2ULvViei2CX5u47X0PCSKU0zOuJCyfuyKmmzjE7hnsRhw8mRSfCjazY3vVrkSj/3N03cd7R6W941NpDBVObMghrThZwW9Uclsr0BvwWQCTCP4/RLjqOQWyFbdk4w0RkVxvGsFmCkJNov6cWofVjcj9ynbCb6utZFHyo5ndzqpvv50ZWBlSbhFJ0f3FP39JzApKv9BoCXfXNrlb0VK1wkF/hGBpsQg3zNoDi4sAyGHx6AubNlZMUImS/EGk4CUQ2JEqVTbt9D6hEegg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I8GG3cSRbqorzmg2Y8AoAkCsvIHko8BHIw1HgD/CnUY=;
 b=XatgemYRNwD4j5rqWlgO9SxbhWI4URDtAR/G0pQp9IO9M+WfPrFJid9ZCaw48pSA7C4ba1RPKaObJxq4a7fNp4DvZbtr6w4h6/hBigtIi6Mw+am9/cmJgPGfXHvzYeC3+lkBGeFITRnkH3aOvX7JJLJDDa8DXAIDbVMcQ9wVwTHM3N2fXnfajL7OFuni0yt+qMP9Z89mgaFIi+8nP0Hl+/0SLEQ6LngBp+rANcohq+hzZj+PLEBf0OYOHZxR66ma22sNMUwU0WEywGF2mrYPM6SdyCw3wzJvlrqs5awsCNpjEnElJkdY+rbAKMdI/Y9+OoJlNlIWTV1X84pszPd16A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I8GG3cSRbqorzmg2Y8AoAkCsvIHko8BHIw1HgD/CnUY=;
 b=epZbUVc6FBD983chyzlz64dtjBCkXhHZfaBjH6ggU55prDXwfYSSjldklnaV9KfaiM7mVz8Rlo4YbiGWFwReD86H12MlzENOVeYNsvtdHZx+G+ES5lEKFuQocX5TL3/XNWb0UnqLf8asEafC550cV/mpVn8ySw2UM93mhi1mCeA=
Received: from LV3P221CA0033.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c9::9)
 by CYXPR12MB9279.namprd12.prod.outlook.com (2603:10b6:930:d5::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 04:28:17 +0000
Received: from BN2PEPF0000A895.namprd04.prod.outlook.com
 (2603:10b6:408:2c9:cafe::91) by LV3P221CA0033.outlook.office365.com
 (2603:10b6:408:2c9::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 04:28:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A895.mail.protection.outlook.com (10.167.248.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 04:28:16 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 22:28:12 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v2 9/9] drm/amdgpu: expose NVE firmware version and hardware
 info
Date: Wed, 9 Dec 2026 23:27:41 -0500
Message-ID: <20261210042743.1253273-10-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261210042743.1253273-1-ruijing.dong@amd.com>
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A895:EE_|CYXPR12MB9279:EE_
X-MS-Office365-Filtering-Correlation-Id: 5172dc35-7829-4bdb-ec51-08df567602ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: jvrphib15CnMgb9PigSUjvasiDBmSSYt7L0RTBC+tuZFB9+7FmegfPpIgKNxOwun4W1zaTv0ZlbXd3beEEHn6j7G1sybQVoflwni7c94jkkitPnbVZT9pr9VHqAnirCguvhn+FrJmGkf7Ijn5TrSD5jnEWZIKbUDOVST39pCvKtpmL03er+MzU2lBKeH1y5txiXHgXBjs5FejhQsTA5SAlXryz0a9u/TQSraUQwWbqtU8FPBjEXg7D7BGiSt+cVArOKSbHr0783Xbx+ujdFWXRhkOa161kAYxibhxtcALRGd9y02ME8vKwWimT9wRdCFJwKj+fJDb1ETM3/LrrDgTgqF7PGMxMxeq7Z6RpS7NlPPybl6cdl4w5lYR3ZkV00Y9YcZ+ro7DGmNdSmrMLVtvJG90aP9mpQ0Rv65o0WodsoRO1L5fqg90+aageLq/SVmFQpGqrG+C6mQeru6M11rZ0IqNkFrbQolKPUkrmY7qP6VqTDOQ+RqeQvU39rqkUEr5LZ4Lk2TrWpeYc/GOEWhGDftWSSAylkmhVxsjci5y2efpVgNJKnXKeD9uM4SMAH+P8qP6aIu4OZe4kTvYsGTzaEIew7IIPx47M2fl7FgwN/L4An+g1ZMh72gGHA2h4Ufe88U8+ofzOs5mZ61qHfMcFkpvRo8lk5mC1KRBXeF2HiXhjUiGoiQISqUzi3qB0K+s1ivNe8rqKFHO6fKn+CN+g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: J/O4W622lTDIaMK4quKbm6WPRyzkS0n7eqnvCF8f9obXDT6LGN0gWj9t9sM3E1ztagOXZHFtgGLeKpUwlI6uYRGtMKDbnMJImANuRaEv3fZM088Kp2MINE8yV5WpCABI5xVRdCVlNMj9jDsIk/O5YLrf4w6Sv3ly4x+lFA97uuStefwXwR0owyFVjuk4tN2wkUCjsNLxjYx56WX4EJZ3vK2y9JVhaTOd1QEP6BX+LYX4NecEtWU8ztwmVgTtDRfE0ehIsKvTVTu74oRW69HN6pcyQj19RhfK19OhrP6wQcnxi9zWBq70c33b1hEGJQp/QqMIPDyhn7vKUVjXAoLHT7TI6quJcfyjqAnB4zM1zk/ZHk8nVVzj+nwx6D3PKh62FQn0pUde5zE6+qKlrj3QAh3HYFOZsK1znnnsDtZcnOIngAZO67JkJ1EtXQ4JsTMj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:28:16.5933 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5172dc35-7829-4bdb-ec51-08df567602ff
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A895.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9279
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
v2:
- document the AMDGPU_INFO_FW_NVE indexes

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
index 002d85db0258..072f2bc15ccc 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -1193,6 +1193,8 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
 	#define AMDGPU_INFO_FW_VPE		0x1c
 	/* Subquery id: Query MP5 firmware version */
 	#define AMDGPU_INFO_FW_MP5		0x1d
+	/* Subquery id: Query NVE firmware version. Index 0: bundle; 1-4: DSS, ESS, VPP, SSS */
+	#define AMDGPU_INFO_FW_NVE		0x1e
 
 /* number of bytes moved for TTM migration */
 #define AMDGPU_INFO_NUM_BYTES_MOVED		0x0f
-- 
2.55.0.193.g27ea71069a

