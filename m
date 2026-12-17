Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB000606A320
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 03:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uNkP/pZP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 538A810E440;
	Thu, 17 Dec 2026 03:52:20 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012018.outbound.protection.outlook.com
 [40.93.195.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB9EE10E6C8
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 03:52:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hQxPGXi4BSPxCSVrSNzXCtmiasSFkf4K0/yfT+5RJ2+SVIbTLo0a6F7pp8KKDvS8DsYdvBfVjJfdXkhOJwP83V6kC2DQ1z8OFuRUEHgX1ZJlCl4Mo5PnILC4jTAPVRphjJibidUzwK7iuyXdz7vOvguZc4EPAqjVd2JFR32Y+DiTKLVQ/FgFZHN1wv41wbg5ZQ4qCGOiSp1yiO3eHdoIqFQcjZwPiGrEFu74kDAyXwRbyNhDl7B0bqPqeuM8PheKf77DFEFIa0BjEpW1q4dsK4EXDX4IGlbPkgSSPe8Z3T/RD1hilBiMBj9aIeUuIyl/FB3xp4QBAj52Swy3ux7FLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EQAn6tr/9piSFn77RHDkA8u7g+qp/5eEUqtbRt3ajiw=;
 b=DvYCJhvtdrrHSk/aK3XjXIDBNq2YZeUVtZmReLc0EMTr5X45W0QQbnQWFzjj9UvQg86CCAJq93a1WeNlVKism5GCy/BdRNKMJteq67gc5PjZFZikjeQqZcnUQz36+QkuHyH/sW+WZABhzAmv75mKcahcxHeno9rnw5PeYcuWkUeclo5xh6tY5uH7eA460sJ6zYqNpZiE6i0HtPf1DyA/Ls/OJYocKqaRhqvQWDZjb4J/mZIRZigf7orQLD4pRtlXIFA6oUVVRSbtq8cGR83RrUEgmjxqK5UBFi7YvY8ei5s+ju6gxLBXgW+T6rf+gKtOFCzqWv3/SfxBGoI9mhLCDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EQAn6tr/9piSFn77RHDkA8u7g+qp/5eEUqtbRt3ajiw=;
 b=uNkP/pZPPBjdTRvJK+ob6ydtK+UDg1nJtWrnCIbWAq9sIFIUYPyx/j4KRs+sQ+uW9hdKMGVfJzr+vK21DsF/DeZS5sepug+Bj3WnwCU92QUBXqCN4WUdmlfMGMslnOlbrZ7clQkw+y4Ard2Scd/Bd/HSOZUxWZzn0JC2ccLGR8k=
Received: from CH0PR03CA0220.namprd03.prod.outlook.com (2603:10b6:610:e7::15)
 by SAAPR12MB115869.namprd12.prod.outlook.com (2603:10b6:802:302::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:52:09 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:610:e7:cafe::b) by CH0PR03CA0220.outlook.office365.com
 (2603:10b6:610:e7::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 17 Dec 2026 03:52:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 03:52:09 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 21:52:02 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v13 10/10] drm/amdgpu: expose NVE firmware version and
 hardware info
Date: Wed, 16 Dec 2026 22:51:38 -0500
Message-ID: <20261217035138.1031171-11-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261217035138.1031171-1-ruijing.dong@amd.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|SAAPR12MB115869:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d08cefa-c55d-4607-7bb4-08df5bf11ff4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|261026121527099003|261009223027099003|10067099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 9QDrEINs0cVy/LVf6p5OjUz9gdVRgNaA2wy2Sngon+bECAA0X8QoeZn3Ys+TMo02D2fKOtGnPszRh2gEGuy1mRtTP257vGP37ijvNH+OvFqRm9Hm2TVtIN+D61F10oC4SJO+Hl9VUWjULi6/mwoUc+UTwV+goBVS59NSfmD9aKlWKFyiZLjKSRQTYzU4RTaljwJbNosCCKsSchj0MCDDs64flr2JA17rp+sdrWv6Z9ftj/RjiuE+eQicDzk1Kiw+zorOZFzlENWUFKFt0RbmrF00ir9Ym8Q7rasHEWxQ4fOzRc+OCTcXl3qZeNn5boyRs0EtrMyeylZKPgVmotmQF7K5AULS+iobV1YL/HNhgIEQFnCPwogGcnDby9Gj0r0M2lZ5ocdcy9Wb+rZg7MiP1W44rU9fhJuzTe6gji79qTfDF6vjgptUWle4hPz6PFHOH43YDHLZIw7rQgMSv9twvlYs7Yb2zR/lcQkkdqVO+KFz1VwHpwa7L5qxSikSshiKvNpzzCFWZT+6cKl1dv4y62ZxLWqICrS3yPs0+jdYLgXKzGiNrAYfRjAE9cPAMW2T7QKeOhC7rUfDJF8VdpZxErL5/96YjTUtcgL+lMukRjd22UDNnWuxpku5hO7mI97K8vaJzF1h1qo0k00WqiO7HAQkmF44v//bmunBlIXa89Zs9CCNgXDIaGnZQZ02ou5A
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(10067099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kbZuB0RoM89/RhmINy0nhr6EEcpDIsXGcuyWW0Lbmo2v6RS6hKXbr5pf1yGHRgyybcndeqCSvbl5uO3oAQWTyXIMMMpXN217rNhcxC6DRBHj7GXmEP0tjFyE5VJNfMY8rKX35Db25Gb46LOw/n2I5V+bUyaCTiosdhDJkaBEeszNoy2sNLmPehHkuFfG1qP7b/NylpBHvYR8HbTKPOYVqMJDE+IynRTt0KHqMbj0yJcp4iXY+BcDI+w9l6YOiXriQGrOceunchM3A1rlmY9umQln7E62poypJrL76RryLAw2lwRWOSm5yvryZVgCrXCoCbPD6VguCtTyFSy8enne9Jb2a8k6oMxjAXdzYAsliTH2nHs3L3Vhj/pzn1vY5biuM1Su+uO6a9K8VPzMHl7vjGBp82MwDrJYodLMJgYL51+pSXRTRQEHwtOKPqJl6hoT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:52:09.0830 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d08cefa-c55d-4607-7bb4-08df5bf11ff4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR12MB115869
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Reviewed-by: Benjamin Cheng <benjamin.cheng@amd.com>
Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v8:
- add Reviewed-by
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

