Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3169F606A332
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IZllm16l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C297B112EBD;
	Fri,  4 Dec 2026 10:56:35 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010045.outbound.protection.outlook.com [52.101.46.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 281B8112EB8
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:56:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t99OSAe9m1RqdHX6mZmEYJ3Q9lE+BPlniPCyMNZYl1TqeRgMW0tUf0lPS1pO88OAym/RLbBHt5jKXNhg2PjmbzVl3sT9FwA0e0yL2EyZuNrYeM2HZZOBE4yCo933uDp0cbC7wt3x0zNrTOVliNMquqU96g0tDA2puLwYd2npuHlMEpwBBqPC9R10ZAvrfbpiRZcupQHItU8bZ9UojlwyTUIwLO9qoBvizQZoAcfCE+06DSBP0PPwjYqGjaVkNoDxaJz+MJBy4+aTG4MoXOjqyLExMi9oBIXR+YL5PNaeGHG+b6LywQmf5RE9UrC28du4lNQvLv7TiXay3/UzRlWTYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vZUbTy03s4hjiMcGgJzm98E/WRxTMh7fvluFS1iwvR4=;
 b=uHHREBe9BOjWJs5aUa4ddzuj/5Gl65RHro2mq6sEtx61jJ/01QJhOPsAzcTvqtmrLdA8hnL8V7xfRVg2Xv7QX5WFKSpxC637wgf4phkmWAU+z1aMT2jsH3xntB83QrxllbFkXrMMVT+N45VAO7sFJ6Wvun/1O9kHGB/jnrDEKIw4Pnz3auHPWkStlQ9dSu0snEfoNSqxEK/wCNqtrUod9RZwy5fzFDSsbp+6e66BYRn3dW7jlfkCyaXjUtWaCRS1bqcoDTfLQHMnCncRdIh+TdL7KmkyOIsPD9OYHtWKyC8IbBzXRvPaCnZKn+OLy7rrDf8Z+voBwCVBosoGBA8rZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vZUbTy03s4hjiMcGgJzm98E/WRxTMh7fvluFS1iwvR4=;
 b=IZllm16lUTkAdq6vwARy9MhCfinSHD3I7rDBJJpXvaL3daHfCQ++/C7UaJFUxenlNcd3iW0t6GU0jk3/WCmB59loryCVSyn6iLMUWzW6htibj0XKfXdgf3tbZdP6UD+ZrlfmNBweQ88107LWLGz73H6EMMKRaBLje1NmNpdrBLA=
Received: from PH7PR03CA0015.namprd03.prod.outlook.com (2603:10b6:510:339::19)
 by DM4PR12MB6398.namprd12.prod.outlook.com (2603:10b6:8:b5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:56:23 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:510:339:cafe::2a) by PH7PR03CA0015.outlook.office365.com
 (2603:10b6:510:339::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:56:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Fri, 4 Dec 2026 10:56:22 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:22 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:56:20 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 26/34] drm/amd/sriov: add VF mailbox boot layout
Date: Fri, 4 Dec 2026 18:56:19 +0800
Message-ID: <a79911263b1d3b762ee26acf491ab79c961a90d2.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|DM4PR12MB6398:EE_
X-MS-Office365-Filtering-Correlation-Id: 40d6d3ad-0664-4b80-a8e7-08df51f53c4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: pumOgwspMm5f+vybt2gq7fffaxr4yKcB6+F2KGe45Lekb8yk6gm/nBSgRuFIXlJNxrR/NBSFom55r2LOwcoEWTXT6ROzN2Mhh68Jgn7SkOi42PF1Y8cDVJipFlle9LTVGgB7e6RejlqX2jkE9A/hoB1WtuKsl0RiiS2MBGLIehhK/RbDXZNZj4yRgknLsLMM4SSD4XSh6xEviRgMb3Fr/Z5E9j9lP9J/Kbya9jwl1vQeoM/9DS66NwjAcvvRYAp1vIewXt9AR1526RldmCdSgJtRenGqqavy4XHwhW3BzYefCISy1JM47WqcE4NIp6LYioMhrxFyfwNP9GLm7z3mEOjsADTjXRl7u5UOPiSgmpLPpXNhgV51t2QoQToZSNmYWtSc8DJj0rkOm1NI30dnvXx0QMqGAcXYGbt8JJJvOMiF4uRIxGhDLdwcZHVWVvhZcqpuYmgO4S5kUcuKnbt3DPr3FDxokWeYp7Fxnb8SSRZztp+cg3cl5vADwUExGI5hRFjscWp0BreXLDuJp6fpnbD7K4EZvmQb7lOzNax9MOnPOKZc+S8XPIoJD5Fd5k7i42CMzApErkCUvteBIVtUtgLfAbuLcXq/kqWYVzs58wbBAy3zq3sb8Dpwnv7Ct1RKaLHAfygZ9fg4jVp5lb92XahCVndtHLwnRO5lxRu1ePqTJotGPBRShCAuyG00d+9fji9UaPMFDkViisM+sJLKJQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SlytLFlbeF/VzC7GVFpGAJisb2gUX8/UZOzFTfLZIfifKCuG/6s9yqBD4wf9TiNBF8TnC+Jzoc7tZ52AJ00os6hO33vtIZnFcxYPeD4HLI8pXDWWT+nwyfI25YAbbVcZ2VBiyCULulp7tD+VjcmkhII2CA5ssvSIYaHgrqvX1kcpuYNPtixRl5MH4OpXrZolxlGMsP047JhLWr4JXGjuhGGf/Xb/QOmTkyVAC8WF1QCXcPBCWwM0tDJ/O1mD+lHzrLUJJfss+aYMpL7OxeEQtq23a4Buy4Ev8dg3vvQrUsTUeyz4FJ/NlU2Va/j224VNHXDnCkv9s52gvCslws9ak29x7bTrhJ8aHvYXqJdWZROMpZlh2rm1tqNcJ0jYocO7Wof6DphiF3YlPmBeCk1VshlQ1K7F9CbjuN8hOBOcv0bYz8Njej28J/4f0TWaosVA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:22.9467 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40d6d3ad-0664-4b80-a8e7-08df51f53c4f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6398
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

Define PF/VF mailbox offsets, PF2VF/VF2PF message layout, critical
region negotiation fields and mailbox message helpers.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h |  13 +-
 drivers/gpu/drm/amd/sriov/sriov.h           |   6 +
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c     | 244 ++++++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h     |  13 ++
 4 files changed, 275 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h b/drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h
index 5fb6acb279d7..abcf234b60ce 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h
@@ -281,7 +281,7 @@ struct amd_sriov_msg_pf2vf_info_header {
 	uint32_t reserved[2];
 };
 
-#define AMD_SRIOV_MSG_PF2VF_INFO_FILLED_SIZE (59)
+#define AMD_SRIOV_MSG_PF2VF_INFO_FILLED_SIZE (69)
 struct amd_sriov_msg_pf2vf_info {
 	/* header contains size and version */
 	struct amd_sriov_msg_pf2vf_info_header header;
@@ -345,6 +345,17 @@ struct amd_sriov_msg_pf2vf_info {
 	/* unit ID assigned by host; vf_idx [0..254] maps to unitid [1..255] (0 = pf) */
 	uint8_t unitid;
 	uint8_t padding[3];  //use the 3 bytes to align
+	/* critical region/init-data negotiation */
+	uint32_t guest_gpu_init_flags;
+	uint32_t host_crit_region_caps;
+	uint32_t guest_crit_region_caps;
+	uint32_t vf_crit_region;
+	uint32_t init_data_header_offset;
+	uint32_t init_data_header_size;
+	uint32_t dataexchange_offset;
+	uint32_t dataexchange_size;
+	uint32_t bad_page_block_offset;
+	uint32_t bad_page_block_size;
 
 	/* reserved */
 	uint32_t reserved[256 - AMD_SRIOV_MSG_PF2VF_INFO_FILLED_SIZE];
diff --git a/drivers/gpu/drm/amd/sriov/sriov.h b/drivers/gpu/drm/amd/sriov/sriov.h
index e17a88416215..69c3d7b8789d 100644
--- a/drivers/gpu/drm/amd/sriov/sriov.h
+++ b/drivers/gpu/drm/amd/sriov/sriov.h
@@ -25,6 +25,7 @@
 #ifndef __SRIOV_H__
 #define __SRIOV_H__
 
+#include <linux/bits.h>
 #include <linux/sizes.h>
 #include <linux/types.h>
 
@@ -118,7 +119,12 @@ struct sriov_psp_funcs {
 
 #define SRIOV_VF_FB_ALIGNMENT	SZ_16M
 
+#define SRIOV_FLAG_DISABLE_SELF_SWITCH		BIT_ULL(5)
+#define SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF	BIT_ULL(12)
+#define SRIOV_FLAG_IH_REG_PSP_EN		BIT_ULL(19)
 #define SRIOV_FLAG_GC_REG_RLC_EN		BIT_ULL(20)
+#define SRIOV_FLAG_MMHUB_REG_RLC_EN		BIT_ULL(21)
+#define SRIOV_FLAG_L1_TLB_CNTL_REG_PSP_EN	BIT_ULL(47)
 
 struct amdgpu_sriov {
 	struct amdgpu_device *adev;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 21afb2e698f6..6c6b0d259ed3 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -24,12 +24,26 @@
 
 #include <linux/io.h>
 #include <linux/math64.h>
+#include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
 
 #include "amdgpu.h"
 #include "sriov_iovm.h"
 #include "sriov.h"
+#include "atom.h"
+
+#define SRIOV_VFMGR_DATAEXCHANGE_SIZE	\
+	(AMD_SRIOV_MSG_DATAEXCHANGE_SIZE_KB_V1 << 10)
+#define SRIOV_VFMGR_IP_DISCOVERY_SIZE		SZ_64K
+#define SRIOV_VFMGR_CLEAR_CHUNK_SIZE		SZ_64K
+#define SRIOV_VFMGR_VBIOS_CHECKSUM_OFFSET	0x21
+#define SRIOV_VFMGR_VRAM_USAGE_TABLE_INDEX	11
+
+enum sriov_vf_fb_clear_type {
+	SRIOV_VF_FB_INIT = 0,
+	SRIOV_VF_FB_CLEAR_FORCE,
+};
 
 static void sriov_vfmgr_unmap_vf_dev_res(struct amdgpu_device *adev,
 					 unsigned int vf_idx)
@@ -128,6 +142,65 @@ static int sriov_vfmgr_map_vf_dev_res(struct amdgpu_device *adev,
 	return -ENODEV;
 }
 
+static bool
+sriov_vfmgr_is_uuid_info_empty(struct amd_sriov_msg_uuid_info *uuid_info)
+{
+	return uuid_info->time_low == 0 &&
+	       uuid_info->time_mid == 0 &&
+	       uuid_info->time_high == 0 &&
+	       uuid_info->version == 0 &&
+	       uuid_info->variant == 0 &&
+	       uuid_info->asic_0 == 0 &&
+	       uuid_info->asic_4 == 0;
+}
+
+static void
+sriov_vfmgr_gen_uuid_info(struct amd_sriov_msg_uuid_info *uuid_info,
+			  u64 serial, u16 did, u8 vf_idx)
+{
+	if (!sriov_vfmgr_is_uuid_info_empty(uuid_info))
+		return;
+
+	uuid_info->did = did;
+	uuid_info->fcn = vf_idx;
+	uuid_info->asic_0 = (u32)serial;
+	uuid_info->asic_4 = (u16)(serial >> 32);
+	uuid_info->asic_6 = (u8)(serial >> 48);
+	uuid_info->asic_7 = (u8)(serial >> 56);
+	uuid_info->version = 1;
+	uuid_info->variant = 2;
+}
+
+static u64 sriov_vfmgr_get_uuid(struct amdgpu_device *adev, unsigned int vf_idx)
+{
+	if (adev->unique_id)
+		return adev->unique_id + vf_idx;
+
+	return ((u64)pci_domain_nr(adev->pdev->bus) << 32) |
+	       ((u64)adev->pdev->bus->number << 24) |
+	       ((u64)adev->pdev->devfn << 16) |
+	       (adev->pdev->device + vf_idx);
+}
+
+static u32 sriov_vfmgr_get_bdf(struct amdgpu_device *adev)
+{
+	return (adev->pdev->bus->number << 8) | adev->pdev->devfn;
+}
+
+static u32 sriov_vfmgr_get_pcie_atomic_ops(struct amdgpu_device *adev)
+{
+	u32 flags = 0;
+	u32 val = 0;
+
+	pcie_capability_read_dword(adev->pdev, PCI_EXP_DEVCAP2, &val);
+	if (val & PCI_EXP_DEVCAP2_ATOMIC_COMP32)
+		flags |= PCI_EXP_DEVCAP2_ATOMIC_COMP32;
+	if (val & PCI_EXP_DEVCAP2_ATOMIC_COMP64)
+		flags |= PCI_EXP_DEVCAP2_ATOMIC_COMP64;
+
+	return flags;
+}
+
 static void
 sriov_vfmgr_enable_func_doorbell_access(struct amdgpu_device *adev, bool enable)
 {
@@ -181,6 +254,90 @@ static void sriov_vfmgr_disable_vf_flr(struct amdgpu_device *adev)
 		sriov->nbio_funcs->disable_vf_flr(adev);
 }
 
+static int sriov_vfmgr_init_message_layout(struct amdgpu_device *adev,
+					   unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf;
+	u64 ip_discovery_size;
+	u64 init_data_size;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	vf->vbios_offset = (u64)AMD_SRIOV_MSG_VBIOS_OFFSET_V1 << 10;
+	vf->vbios_size = adev->bios_size ?
+		((u64)AMD_SRIOV_MSG_VBIOS_SIZE_KB_V1 << 10) : 0;
+	vf->dataexchange_offset =
+		(u64)AMD_SRIOV_MSG_DATAEXCHANGE_OFFSET_KB_V1 << 10;
+	vf->dataexchange_size = SRIOV_VFMGR_DATAEXCHANGE_SIZE;
+	vf->pf2vf_offset = (u64)AMD_SRIOV_MSG_PF2VF_OFFSET_KB_V1 << 10;
+	vf->vf2pf_offset = (u64)AMD_SRIOV_MSG_VF2PF_OFFSET_KB_V1 << 10;
+	init_data_size = (u64)AMD_SRIOV_MSG_INIT_DATA_TOT_SIZE_KB_V1 << 10;
+	ip_discovery_size = SRIOV_VFMGR_IP_DISCOVERY_SIZE;
+	vf->ip_discovery_offset = ip_discovery_size < vf->fb_size ?
+		vf->fb_size - ip_discovery_size : init_data_size;
+	vf->ip_discovery_size = ip_discovery_size;
+	vf->init_data_size = init_data_size;
+	vf->vf2pf_valid = false;
+	vf->vf_table_offsets[AMD_SRIOV_MSG_IPD_TABLE_ID] =
+		vf->ip_discovery_offset;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_IPD_TABLE_ID] =
+		vf->ip_discovery_size >> 10;
+	vf->vf_table_offsets[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID] =
+		vf->vbios_offset;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID] =
+		vf->vbios_size >> 10;
+	vf->vf_table_offsets[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID] =
+		vf->dataexchange_offset;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID] =
+		vf->dataexchange_size >> 10;
+	vf->vf_table_offsets[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID] =
+		(u64)AMD_SRIOV_MSG_BAD_PAGE_OFFSET_KB_V1 << 10;
+	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID] =
+		AMD_SRIOV_MSG_BAD_PAGE_SIZE_KB_V1;
+	vf->host_crit_region_caps = BIT(GPU_CRIT_REGION_V1 - 1);
+	vf->guest_crit_region_caps = 0;
+	vf->vf_crit_region = 0;
+	vf->guest_gpu_init_flags = 0;
+
+	if (!vf->vbios_size || !vf->ip_discovery_size)
+		return -ENOENT;
+	if (vf->init_data_size > vf->fb_size)
+		return -ERANGE;
+
+	return 0;
+}
+
+int sriov_vfmgr_init_crit_region_caps(struct amdgpu_device *adev,
+				      unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs || vf_idx >= adev->num_vfs)
+		return -EINVAL;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	vf->vf_crit_region = 0;
+
+	vf->host_crit_region_caps =
+		SRIOV_CRIT_CAP_BIT(GPU_CRIT_REGION_V1);
+
+	return 0;
+}
+
+int sriov_vfmgr_init_crit_region(struct amdgpu_device *adev,
+				 unsigned int vf_idx)
+{
+	struct sriov_vf_state *vf;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+
+	vf = &adev->sriov->vfs[vf_idx];
+	if (vf->vf_crit_region > GPU_CRIT_REGION_V1)
+		return -EOPNOTSUPP;
+
+	return 0;
+}
+
 static int sriov_vfmgr_build_fb_layout(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
@@ -216,6 +373,10 @@ static int sriov_vfmgr_build_fb_layout(struct amdgpu_device *adev)
 		vf->doorbell_offset = adev->doorbell.base + doorbell_size * i;
 		vf->doorbell_size = doorbell_size;
 		vf->valid = true;
+		if (sriov_vfmgr_init_message_layout(adev, i))
+			return -EINVAL;
+		if (sriov_vfmgr_init_crit_region_caps(adev, i))
+			return -EINVAL;
 	}
 
 	vfmgr->total_fb_size = adev->gmc.real_vram_size;
@@ -286,6 +447,13 @@ static int sriov_vfmgr_program_fb_layout(struct amdgpu_device *adev)
 	return r;
 }
 
+int sriov_vfmgr_retrieve_vf2pf_message(struct amdgpu_device *adev,
+				       unsigned int vf_idx,
+				       struct amd_sriov_msg_vf2pf_info *output)
+{
+	return -EOPNOTSUPP;
+}
+
 int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
 			      unsigned int vf_idx, u32 access_select,
 			      bool enable)
@@ -334,6 +502,82 @@ int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
 	return 0;
 }
 
+int sriov_vfmgr_update_pf2vf_message(struct amdgpu_device *adev,
+				     unsigned int vf_idx)
+{
+	struct amd_sriov_msg_pf2vf_info *pf2vf;
+	struct sriov_vf_resource *res;
+	struct sriov_vf_state *vf;
+	u64 flags;
+	u64 uuid;
+	int r;
+
+	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
+		return -EINVAL;
+	res = &adev->sriov->vfmgr.resources[vf_idx];
+	vf = &adev->sriov->vfs[vf_idx];
+	if (!vf->valid)
+		return -EINVAL;
+
+	pf2vf = &res->pf2vf_msg;
+	memset(pf2vf, 0, sizeof(*pf2vf));
+	pf2vf->header.size = sizeof(*pf2vf);
+	pf2vf->header.version = AMD_SRIOV_MSG_FW_VRAM_PF2VF_VER;
+	flags = adev->sriov->flags;
+	pf2vf->feature_flags.all = 0;
+	pf2vf->feature_flags.flags.error_log_collect = 1;
+	if (adev->num_vfs == 1 &&
+	    (flags & SRIOV_FLAG_DISABLE_SELF_SWITCH) &&
+	    !(flags & SRIOV_FLAG_SMU_NO_SUPPORT_PP_ONE_VF))
+		pf2vf->feature_flags.flags.pp_one_vf_mode = 1;
+	if (flags & (SRIOV_FLAG_GC_REG_RLC_EN |
+		     SRIOV_FLAG_MMHUB_REG_RLC_EN |
+		     SRIOV_FLAG_IH_REG_PSP_EN))
+		pf2vf->feature_flags.flags.reg_indirect_acc = 1;
+	if (flags & SRIOV_FLAG_GC_REG_RLC_EN)
+		pf2vf->reg_access_flags.flags.vf_reg_access_gc = 1;
+	if (flags & SRIOV_FLAG_MMHUB_REG_RLC_EN)
+		pf2vf->reg_access_flags.flags.vf_reg_access_mmhub = 1;
+	if (flags & SRIOV_FLAG_IH_REG_PSP_EN)
+		pf2vf->reg_access_flags.flags.vf_reg_access_ih = 1;
+	if (flags & SRIOV_FLAG_L1_TLB_CNTL_REG_PSP_EN)
+		pf2vf->reg_access_flags.flags.vf_reg_access_l1_tlb_cntl = 1;
+	pf2vf->vf2pf_update_interval_ms = 2000;
+	pf2vf->pcie_atomic_ops_support_flags =
+		sriov_vfmgr_get_pcie_atomic_ops(adev);
+	pf2vf->gpu_capacity = adev->num_vfs == 1 || !adev->sriov->vfmgr.vf_reserved_size ?
+		U16_MAX : (vf->fb_size * U16_MAX) /
+		adev->sriov->vfmgr.vf_reserved_size;
+	uuid = sriov_vfmgr_get_uuid(adev, vf_idx);
+	pf2vf->uuid = uuid;
+	sriov_vfmgr_gen_uuid_info(&pf2vf->uuid_info, uuid,
+				  adev->pdev->device, vf_idx);
+	pf2vf->bdf_on_host = sriov_vfmgr_get_bdf(adev);
+	pf2vf->bp_block_offset_low = lower_32_bits(
+		vf->vf_table_offsets[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID]);
+	pf2vf->bp_block_offset_high = upper_32_bits(
+		vf->vf_table_offsets[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID]);
+	pf2vf->bp_block_size =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID] << 10;
+	pf2vf->guest_gpu_init_flags = vf->guest_gpu_init_flags;
+	pf2vf->host_crit_region_caps = vf->host_crit_region_caps;
+	pf2vf->guest_crit_region_caps = vf->guest_crit_region_caps;
+	pf2vf->vf_crit_region = vf->vf_crit_region;
+	pf2vf->init_data_header_offset = 0;
+	pf2vf->init_data_header_size = 0;
+	pf2vf->dataexchange_offset =
+		(u32)vf->vf_table_offsets[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID];
+	pf2vf->dataexchange_size =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID];
+	pf2vf->bad_page_block_offset =
+		(u32)vf->vf_table_offsets[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID];
+	pf2vf->bad_page_block_size =
+		vf->vf_table_sizes_kb[AMD_SRIOV_MSG_BAD_PAGE_INFO_TABLE_ID];
+	pf2vf->checksum = amd_sriov_msg_checksum(pf2vf, sizeof(*pf2vf), 0, 0);
+
+	return 0;
+}
+
 static int sriov_vfmgr_sw_init(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
index 2085f37e08f2..c18820cd7a76 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.h
@@ -30,6 +30,10 @@
 
 #include "amdgv_sriovmsg.h"
 
+#ifndef SRIOV_CRIT_CAP_BIT
+#define SRIOV_CRIT_CAP_BIT(_version)	BIT((_version) - 1)
+#endif
+
 struct sriov_init_func;
 struct amdgpu_device;
 struct pci_dev;
@@ -106,5 +110,14 @@ int sriov_vfmgr_set_vf_access(struct amdgpu_device *adev,
 			      bool enable);
 
 extern const struct sriov_init_func sriov_vfmgr_func;
+int sriov_vfmgr_update_pf2vf_message(struct amdgpu_device *adev,
+				     unsigned int vf_idx);
+int sriov_vfmgr_retrieve_vf2pf_message(struct amdgpu_device *adev,
+				       unsigned int vf_idx,
+				       struct amd_sriov_msg_vf2pf_info *output);
+int sriov_vfmgr_init_crit_region_caps(struct amdgpu_device *adev,
+				      unsigned int vf_idx);
+int sriov_vfmgr_init_crit_region(struct amdgpu_device *adev,
+				 unsigned int vf_idx);
 
 #endif
-- 
2.34.1

