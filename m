Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 623DE606A334
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U+Q+6Ms2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0299E112EB8;
	Fri,  4 Dec 2026 10:57:01 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010013.outbound.protection.outlook.com [52.101.201.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 222FB112EB8
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:56:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zPG8dgAlELxu2FIWr01eb0/huh3E0OWNp7h0waF8oGvaV8vuVyCty1sxdagedlTufKS0LM8bHm+AMOL0y+xkirvWcUIDqdidERMBPO1CJSZU0TqZDV8egZVAgXB3fLUvi3s+Np7S99+9TZVCPf/fezn2ta/J+7pKSSngaRgFHe3CjnvPZyG3+0jvz2vktLc2tGta0ViGVvSJGttt32HPi3aGjIG2A95E0KaUNAlSZAB3h9wK2p49OBGIqR8y6laLL+CADdrHrUwe+vI2dLHq0XzjJCn0aNR8SGiAVPpYc8XeNev0aaQTQupbI1FBCss3/IQbEPUbMljs3F+sZOcyqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fv/ufIYkgDvwpyopokP+XvSecqjHpMxKRK2rRysX0AU=;
 b=Qzlfre3ZEXGKhnIzYG8kuSWS/QaiQx22DC4s+wuA1HnvOeO6jF6zvpXPZNiZXbt3r6VZOXP6ObL9lMtWsXqR02gja2DTKplI31M2EMjxh8HBDuC6pZL05O64Gg7tL/XwrDPeSTRN6UGO5ohyt9gdRxgZuSeZwO6smYCkzTH0QIn+YPgLWkvd3WQZ8MWg3bfzxB6CxEGSBlbBSXg3fmuIVQDddNcDoBxnufpMh20ET7VF4pXWXaBToIwt33qI5zdvr5924/FnPPGyLF8FhaowvqINhD639RnxCDc4B0JZNjknatIFjme6guCexWfq3FwJvZCyStAjUOM7hN1ixorgiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fv/ufIYkgDvwpyopokP+XvSecqjHpMxKRK2rRysX0AU=;
 b=U+Q+6Ms2c0I64yBydaV5S+FPEKesYgbFExfZeEh+HyFUzWtC3A9T0DXx5Ng1+3X6KvYkBRGJuHLis7iULH/u0/dzbLgv882zqKgJjUvnV2aOtuO+/LjwLEnnCf6nazpBX2+/j4tfeALUAQfG+OFNYMHlCYdfMJdY7ZTpLS0NiVs=
Received: from BY3PR03CA0003.namprd03.prod.outlook.com (2603:10b6:a03:39a::8)
 by LVUPR12MB999186.namprd12.prod.outlook.com (2603:10b6:408:3a3::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 10:56:49 +0000
Received: from SJ5PEPF000001E8.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::93) by BY3PR03CA0003.outlook.office365.com
 (2603:10b6:a03:39a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Fri, 4
 Dec 2026 10:56:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001E8.mail.protection.outlook.com (10.167.242.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:56:48 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:56:47 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:56:47 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 28/34] drm/amd/sriov: add guest VBIOS image builder
Date: Fri, 4 Dec 2026 18:56:41 +0800
Message-ID: <41d5f9db35eec7c44271d97b35292b1616a29ef2.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796380206.git.Emily.Deng@amd.com>
References: <cover.1796380206.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E8:EE_|LVUPR12MB999186:EE_
X-MS-Office365-Filtering-Correlation-Id: 194cb3a6-9dd0-4b87-e976-08df51f54bb7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|18002099003|22082099003|261021130227099003|11063799006|10067099003|261026121527099003|56012099006|261021133027099003|261022115727099003|261028144727099003|261022113327099003|261026135527099003|261026130827099003|261026140227099003|261102130727099003|261021121427099003|261021135927099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Odxc6nrlO7IsnwSxGdauyo3bNh/S5sxKTXIeGxagxbL7xIslRciAgohBs4VbuBp60FVbPJOhApLugFAjjawdMfKylKrzfcUEhGQGR4E3tEVpQ95und0OKzPI7aLDfminLC/eCWj5BEQLwQVeYSszbdDf0Dq3l4GwwPIIKcNAjzKTeUyOcmvgkJKDJ8y8GJKtqfe7WiHjZHMZJJV7OoXAt3wd8OO0bM0cJRNyCmq8rxzOyfGM5nVL+n5LbrlQei/6PVnuBjzcrsqwmOk+49edzkWsj9SzmUaz9mNrXFf/aSV05iQFv77VKnC7awWm4hPsiNPagEqdRLAdhgkXHeYoGfYdsOquSwuUPIUE7kx6C2QOd/tyF7Ud+jMZbpIrzQES0uRfocj6Yz+Zbyc5Byt+n6y6oC5XrM5962j0GsXZpYhaD0nIcbWO5P5oVn506UaKDlZCbnf+IFT1rInynIdMDTSDpqPXYE8x7YmWj6tZiJldagBZsJD5NSPflxz+bPmm0bee7/PIrBJz2eyVsQC+QKa1Zf1SbPmbL89dBz4WvzLLe+5GHFdGVsC86FPBfWxwXtNP0tLFgpFg87mmmWNo9L95VygrQ7Q5gKvQFhSdU63nWBaAbJ0ZwQ9KZknpny3dMElLfBnVZNMj8tpJtO1yF2s5G7JDKHdnbddPQGtpZB78sy8HAwZHhKElwg5R1nXNRz8hDLadmxF+mRm623kL0A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(18002099003)(22082099003)(261021130227099003)(11063799006)(10067099003)(261026121527099003)(56012099006)(261021133027099003)(261022115727099003)(261028144727099003)(261022113327099003)(261026135527099003)(261026130827099003)(261026140227099003)(261102130727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zocfu+5XKHNZ3XCmTEm8hZVNhyVbRlqLzBNR1ixnBfWIp1bzphSRHPs9NG+EgYM/zmsMNflrVJrd6lhcfcjIQ3lcQw3Z+etTh3tYDqwz0zsTCO+LwYUCjtB7kUIQviACRcl2xl8mMeA34Gr21Y39grZITVlvms6GfSSKZUuWkmBT8h0X5roX/+hrY4/7FSNZQTAwP+UjG3ThjkFEM43U4SdtVi58tr+L6jphEYaTXz5xspI616LnF0TIXogHWCzic4Dd4EBqUDLSmMx9W8P6WKb6EC9UycDOyDjFWIF5mdJO9gNYGcCWy3X6omh4ATeklyP1as49AHGBIQPKylMEACtMGpHF3Je2DWd/IIJleZ6KnNzSVKBVDc5407pW1Bmijg3dPafaS6dguiU3O/hFfXMvwPDoftsnWD370NLb1X7j5LyhHfKOlpdaiJbr4Oky
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:56:48.7826 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 194cb3a6-9dd0-4b87-e976-08df51f54bb7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001E8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999186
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

Build per-VF guest VBIOS images from the PF ROM with SR-IOV specific
checksum and table updates used during VF boot data export.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c | 95 ++++++++++++++++++++++++-
 1 file changed, 93 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
index 6c6b0d259ed3..a3083b383f7b 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
@@ -28,6 +28,7 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 
+#include "atomfirmware.h"
 #include "amdgpu.h"
 #include "sriov_iovm.h"
 #include "sriov.h"
@@ -254,6 +255,17 @@ static void sriov_vfmgr_disable_vf_flr(struct amdgpu_device *adev)
 		sriov->nbio_funcs->disable_vf_flr(adev);
 }
 
+static u32 sriov_vfmgr_vbios_slot_kb(struct amdgpu_device *adev)
+{
+	u32 need_kb;
+
+	if (!adev->bios_size)
+		return AMD_SRIOV_MSG_VBIOS_SIZE_KB_V1;
+
+	need_kb = DIV_ROUND_UP(adev->bios_size, 1024);
+	return max(AMD_SRIOV_MSG_VBIOS_SIZE_KB_V1, need_kb);
+}
+
 static int sriov_vfmgr_init_message_layout(struct amdgpu_device *adev,
 					   unsigned int vf_idx)
 {
@@ -264,7 +276,7 @@ static int sriov_vfmgr_init_message_layout(struct amdgpu_device *adev,
 	vf = &adev->sriov->vfs[vf_idx];
 	vf->vbios_offset = (u64)AMD_SRIOV_MSG_VBIOS_OFFSET_V1 << 10;
 	vf->vbios_size = adev->bios_size ?
-		((u64)AMD_SRIOV_MSG_VBIOS_SIZE_KB_V1 << 10) : 0;
+		((u64)sriov_vfmgr_vbios_slot_kb(adev) << 10) : 0;
 	vf->dataexchange_offset =
 		(u64)AMD_SRIOV_MSG_DATAEXCHANGE_OFFSET_KB_V1 << 10;
 	vf->dataexchange_size = SRIOV_VFMGR_DATAEXCHANGE_SIZE;
@@ -284,7 +296,7 @@ static int sriov_vfmgr_init_message_layout(struct amdgpu_device *adev,
 	vf->vf_table_offsets[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID] =
 		vf->vbios_offset;
 	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_VBIOS_IMG_TABLE_ID] =
-		vf->vbios_size >> 10;
+		AMD_SRIOV_MSG_VBIOS_SIZE_KB_V1;
 	vf->vf_table_offsets[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID] =
 		vf->dataexchange_offset;
 	vf->vf_table_sizes_kb[AMD_SRIOV_MSG_DATAEXCHANGE_TABLE_ID] =
@@ -391,6 +403,85 @@ static int sriov_vfmgr_build_fb_layout(struct amdgpu_device *adev)
 	return 0;
 }
 
+static void sriov_vfmgr_update_vbios_checksum(u8 *image, size_t image_size)
+{
+	u8 checksum = 0;
+	size_t i;
+
+	if (image_size <= SRIOV_VFMGR_VBIOS_CHECKSUM_OFFSET)
+		return;
+
+	image[SRIOV_VFMGR_VBIOS_CHECKSUM_OFFSET] = 0;
+	for (i = 0; i < image_size; i++)
+		checksum += image[i];
+
+	image[SRIOV_VFMGR_VBIOS_CHECKSUM_OFFSET] = (u8)(0 - checksum);
+}
+
+static int sriov_vfmgr_prepare_guest_vbios(struct amdgpu_device *adev,
+					   u8 *image,
+					   size_t image_size)
+{
+	struct atom_context *ctx = adev->mode_info.atom_context;
+	struct vram_usagebyfirmware_v2_2 *fw_usage_v2_2;
+	u16 data_offset = 0;
+	u16 size = 0;
+	u8 frev = 0;
+	u8 crev = 0;
+	int index;
+
+	if (!ctx || !adev->bios || !adev->bios_size)
+		return -EINVAL;
+	if (image_size < adev->bios_size)
+		return -EINVAL;
+
+	memcpy(image, adev->bios, adev->bios_size);
+
+	index = SRIOV_VFMGR_VRAM_USAGE_TABLE_INDEX;
+	if (!amdgpu_atom_parse_data_header(ctx, index, &size, &frev, &crev,
+					   &data_offset))
+		return -EINVAL;
+
+	if (frev == 2 && crev == 1) {
+		struct vram_usagebyfirmware_v2_1 *fw_usage_v2_1;
+
+		fw_usage_v2_1 = (void *)(image + data_offset);
+		fw_usage_v2_1->start_address_in_kb =
+			cpu_to_le32(AMD_SRIOV_MSG_VBIOS_OFFSET_V1 |
+				    (ATOM_VRAM_BLOCK_SRIOV_MSG_SHARE_RESERVATION <<
+				     ATOM_VRAM_OPERATION_FLAGS_SHIFT));
+		fw_usage_v2_1->used_by_firmware_in_kb =
+			cpu_to_le16(AMD_SRIOV_MSG_INIT_DATA_TOT_SIZE_KB_V1);
+		sriov_vfmgr_update_vbios_checksum(image, adev->bios_size);
+		return 0;
+	}
+	if (frev < 2 || crev < 2) {
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: guest vbios VRAM_USAGE rev %u.%u unsupported\n",
+			frev, crev);
+		return -EINVAL;
+	}
+	if (data_offset + sizeof(*fw_usage_v2_2) > adev->bios_size ||
+	    size < sizeof(*fw_usage_v2_2)) {
+		dev_err(adev->dev,
+			"SR-IOV vfmgr: guest vbios VRAM_USAGE v2.2 out of range (off=%u size=%u bios=%u)\n",
+			data_offset, size, adev->bios_size);
+		return -ERANGE;
+	}
+
+	fw_usage_v2_2 = (void *)(image + data_offset);
+	fw_usage_v2_2->fw_region_start_address_in_kb =
+		cpu_to_le32(ATOM_VRAM_BLOCK_NEEDS_NO_RESERVATION <<
+			    ATOM_VRAM_OPERATION_FLAGS_SHIFT);
+	fw_usage_v2_2->used_by_firmware_in_kb = cpu_to_le16(0);
+	fw_usage_v2_2->driver_region0_start_address_in_kb = cpu_to_le32(0);
+	fw_usage_v2_2->used_by_driver_region0_in_kb =
+		cpu_to_le32(AMD_SRIOV_MSG_INIT_DATA_TOT_SIZE_KB_V1);
+	sriov_vfmgr_update_vbios_checksum(image, adev->bios_size);
+
+	return 0;
+}
+
 static int sriov_vfmgr_program_fb_layout(struct amdgpu_device *adev)
 {
 	struct sriov_vfmgr *vfmgr = &adev->sriov->vfmgr;
-- 
2.34.1

