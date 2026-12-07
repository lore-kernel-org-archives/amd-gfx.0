Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487A1606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tRoTquTT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D849C10F190;
	Mon,  7 Dec 2026 10:22:54 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010003.outbound.protection.outlook.com [52.101.46.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3F5110F18D
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:22:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gwhRG6lb95B4yojHR/sOYCf13ew9RpqL+p+yZFnD6I4tX6yYUmREHHx/2Ymvov+OZbIp9LsOTFijIBg8leaFJkJc72gRfhFiV4LvDygaKg8r2+O2u+IYRK5J6QBWZCCoH3RtMAiAjbCvr5vteQw7Y2PJ3Eehi4hPeEc2cHqv6yPNjPsIiRBsD/nsOUy8gMsbtn3MtLtLHoT9wpMeKuVE4gcqxdDC/SgDN+n3KIdkCA8J2/ZKyCNPVBKGvMY3qb1EyWbWE9uqgvFGJSNf7BFXsRufkaD+AnRO0KfyVxCLWwYIKtHai5cDXx8CI8stkVxU6FqsdYIO2ZHET6g/aizPjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gD9jnxd9APzbLFLfQswZ64zHG1wsaNWLib+xcq6e4JU=;
 b=R5BmbP+wtjrSbk64iZ+48uEopikqkdbQ7CDkiGKBTLsujd4Lmx4kBZ3N6dvB6OQ6CkHtqBEefD25D5Wt64rcRH9oH6eOqqSfD4ebxbTxf4AldJU0asm0r43zn5NCSa2fPD7/lYCbSOGfohdFCZmC/73ITy+MOXWheUXYLc21KEwfMj4FkX2LOv/vUHYcfFvOhYsfyhtsDm8N9K8wU8jx8fcMRGKv4jQq/+ew/sSo1kXBUVb3wvNi5bFhjnHTm3rfgxCXKcIviSSIJVTlAtICn2GL8zv5SWguv0e0FqBIR7VyqCeYQhh6wxixxBGzCFc3qxNQ8gA+kEOPPsFix10Z+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gD9jnxd9APzbLFLfQswZ64zHG1wsaNWLib+xcq6e4JU=;
 b=tRoTquTT9hJwp727uiMKBUfqRF1j/vhPHQ118yjnphPbSgz0sZYzrm+FIsafxlnP01x3kD8fpALZBfDnanHXNBv+RqPIM6klYM5Uu1TbciRAAK9yHzhn8tHSlH9rFMIme5C/uIf9bTN9O4UEe+JBWmtYVJ4oKDsvqCNL7RaapVs=
Received: from DS1PR04CA0003.namprd04.prod.outlook.com (2603:10b6:8:44f::17)
 by PH7PR12MB6585.namprd12.prod.outlook.com (2603:10b6:510:213::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:22:40 +0000
Received: from DS1PEPF00053452.namprd04.prod.outlook.com
 (2603:10b6:8:44f:cafe::a4) by DS1PR04CA0003.outlook.office365.com
 (2603:10b6:8:44f::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:22:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS1PEPF00053452.mail.protection.outlook.com (10.167.23.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:22:40 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:39 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:22:39 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:22:38 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 41/69] drm/amd/sriov: add LSDMA 8.0 IP block
Date: Mon, 7 Dec 2026 18:22:32 +0800
Message-ID: <32668bbc340d9632ed3dd8ad792cab9801b84556.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053452:EE_|PH7PR12MB6585:EE_
X-MS-Office365-Filtering-Correlation-Id: 039322da-12c3-4faf-5de1-08df544c05cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: gLT2w0Qu056THTjZzjIkHfnvnbkQN5Wj3XZ5gTRxlQj2NU3BjMGlhlC01AFX0QPEnmRQzaFYd9jt6eGqK7h8BDa1dynMGRSaKDz98Az5PXaGo6JERgCbECal0qiVT921SkAfnUExNibKgAM26J2aBwboFuvtHyEt6wERL1uTXsnYofYKmjBgL253OTpx4C+NXLuTr3s2SefHN3dkdOdckEUciMAbtHw8M9GnAwi+qC3iUkAicRZNvV1qDKBVTWwtIriUKtdRYiau6RBkJSr6YHW1PaSVYFTOSCdWmAyjRqdQ/ez0fAOBeYyREWEnnUTpmKzK6HdNUvM2SYbk1zVxdkEy4Bv4sVy2cr/1mIBqekFikWX6gICIljrTh2hLOUvAMDLcUVWq+5MgbwiJ7ukWhhDNyKDoGad4NxrWPMzIx8SQfrlXL4+hCRJdwPYgO/ruLTddwQn7NIbaiohybTE5iWQfbzy3w2+Dtl/r/yTrmUBW2SWdcG9w87Sv41dPU/n4DhwkZFc6R6Ooxl4/UnHu4WdRk8Qo+OseGR57TBmsqwVYgTRpUdPij12U6K9iFRoxje4irGHW4qRRu5bu9OC1WyXVTI2jhSdeOZQXkLtAhCt2xUvNWdV2xDlmBUBDVgUxPhZfAfOY5T5bNr8SnZPxl9VBH6Wa9mP0nlETXgvkXGvlP733kFevUFbeXLVJGVG3Ohz14xflSIp3z2w47cY6bQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RSa+ewEN1kylsBk6z093OmHtRkOjY/Nmxgq61UJC2OnNn99gmrw4YXOCAXQUerTIcNU9qzCmKxejgTScmgG8ausMEuh9gKri8Gr0EeO6V0YaRlE/mwibTJAixWR0yHc1aEcHOiUO07EbFZ44qy9wq8vrOaHUWKJ1GpcCbv8BUbvNeCJaKeGZCI8uuRmPf52zaKgZHHb/QBwreAKM3ZqEqiqXdIXFwNsN+B6ROZ+TlwgAFJ9XavOYn4LDZ+zO4HZkWFzBwFyBY5n0wnq84p25khNioXJjFjbSRPCaWLXR1OZYqOt5Fe4p1YJQsYZW7rZ2t44oyv76XosycACzwKNm9E2bqEMWr2VyGGOzEINFOlgAdoXe2IwetMATKbo5GfZA01QtGJtyrhnWLEvpSpOHQli2IKLvrgJjKaOnhV/aC0d14zfDMk38Y/XAU61wfc2G
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:22:40.1050 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 039322da-12c3-4faf-5de1-08df544c05cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF00053452.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6585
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

Register an LSDMA IP block before the host block. sw_init loads the
firmware through amdgpu_lsdma_init_microcode() and allocates the ring,
and hw_init programs it. Bare metal uses the same block. The SDMA
driver no longer loads this firmware.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |  17 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c        |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c     |  52 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h     |  24 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |  12 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |  10 +
 drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c       | 205 +++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.h       |   4 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c      |   3 +
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c        |   7 +
 drivers/gpu/drm/amd/include/amd_shared.h      |   2 +
 .../asic_reg/lsdma/lsdma_8_0_1_sh_mask.h      |   2 +
 13 files changed, 335 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 5499178fedfa..76beb32b7f56 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -3314,6 +3314,19 @@ static int amdgpu_discovery_set_sdma_ip_blocks(struct amdgpu_device *adev)
 	return 0;
 }
 
+static int amdgpu_discovery_set_lsdma_ip_blocks(struct amdgpu_device *adev)
+{
+	switch (amdgpu_ip_version(adev, LSDMA_HWIP, 0)) {
+	case IP_VERSION(8, 0, 1):
+		amdgpu_device_ip_block_add(adev, &lsdma_v8_0_ip_block);
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 static int amdgpu_discovery_set_ras_ip_blocks(struct amdgpu_device *adev)
 {
 	switch (amdgpu_ip_version(adev, MP0_HWIP, 0)) {
@@ -4226,6 +4239,10 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
 			return r;
 	}
 
+	r = amdgpu_discovery_set_lsdma_ip_blocks(adev);
+	if (r)
+		return r;
+
 	r = amdgpu_discovery_set_sriov_host_ip_blocks(adev);
 	if (r)
 		return r;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
index c6731a118342..51f8d3874536 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
@@ -157,6 +157,7 @@ static const char *const ip_block_names[] = {
 	[AMD_IP_BLOCK_TYPE_RAS] = "ras",
 	[AMD_IP_BLOCK_TYPE_UALINK] = "ualink",
 	[AMD_IP_BLOCK_TYPE_SRIOV_HOST] = "sriov_host",
+	[AMD_IP_BLOCK_TYPE_LSDMA] = "lsdma",
 };
 
 static const char *ip_block_name(struct amdgpu_device *adev,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c
index 1f83d9b69135..6b027ddb771e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c
@@ -21,6 +21,7 @@
  *
  */
 
+#include <linux/firmware.h>
 #include "amdgpu.h"
 #include "amdgpu_lsdma.h"
 
@@ -146,3 +147,54 @@ int amdgpu_lsdma_selftest(struct amdgpu_device *adev)
 
 	return r;
 }
+
+void amdgpu_lsdma_fini_microcode(struct amdgpu_device *adev)
+{
+	amdgpu_ucode_release(&adev->lsdma.fw);
+	adev->lsdma.fw_version = 0;
+	adev->lsdma.feature_version = 0;
+}
+
+int amdgpu_lsdma_init_microcode(struct amdgpu_device *adev)
+{
+	const struct lsdma_firmware_header_v1_0 *hdr;
+	struct amdgpu_firmware_info *info;
+	char ucode_prefix[30];
+	int err;
+
+	/* LSDMA before v8 has no firmware */
+	if (amdgpu_ip_version(adev, LSDMA_HWIP, 0) < IP_VERSION(8, 0, 0))
+		return 0;
+
+	amdgpu_ucode_ip_version_decode(adev, LSDMA_HWIP, ucode_prefix,
+				       sizeof(ucode_prefix));
+	err = amdgpu_ucode_request(adev, &adev->lsdma.fw, AMDGPU_UCODE_REQUIRED,
+				   "amdgpu/%s.bin", ucode_prefix);
+	if (err)
+		goto out;
+
+	hdr = (const struct lsdma_firmware_header_v1_0 *)adev->lsdma.fw->data;
+	switch (le16_to_cpu(hdr->header.header_version_major)) {
+	case 1:
+		break;
+	default:
+		err = -EINVAL;
+		goto out;
+	}
+
+	adev->lsdma.fw_version = le32_to_cpu(hdr->header.ucode_version);
+	adev->lsdma.feature_version = le32_to_cpu(hdr->ucode_feature_version);
+
+	if (adev->firmware.load_type == AMDGPU_FW_LOAD_PSP) {
+		info = &adev->firmware.ucode[AMDGPU_UCODE_ID_LSDMA];
+		info->ucode_id = AMDGPU_UCODE_ID_LSDMA;
+		info->fw = adev->lsdma.fw;
+		adev->firmware.fw_size +=
+			ALIGN(le32_to_cpu(hdr->ucode_size_bytes), PAGE_SIZE);
+	}
+
+out:
+	if (err)
+		amdgpu_lsdma_fini_microcode(adev);
+	return err;
+}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h
index f0a5eeb3529f..e47ce6690a32 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h
@@ -26,10 +26,32 @@
 
 #define AMDGPU_MAX_LSDMA_INSTANCES 2
 
+struct amdgpu_bo;
+
 struct amdgpu_lsdma {
 	struct mutex lock;
 	const struct amdgpu_lsdma_funcs      *funcs;
 	uint32_t inst_mask;
+	const struct firmware *fw;
+	uint32_t fw_version;
+	uint32_t feature_version;
+
+	struct amdgpu_bo *ring_bo;
+	uint64_t ring_gpu_addr;
+	uint32_t *ring_cpu;
+	uint32_t wptr;
+
+	struct amdgpu_bo *fence_bo;
+	uint64_t fence_gpu_addr;
+	uint32_t *fence_cpu;
+	uint32_t fence_seq;
+
+	struct amdgpu_bo *bitmap_bo;
+	uint64_t bitmap_gpu_addr;
+	uint8_t *bitmap_cpu;
+	uint32_t bitmap_size;
+
+	bool ring_ready;
 };
 
 struct amdgpu_lsdma_funcs {
@@ -47,5 +69,7 @@ int amdgpu_lsdma_fill_mem(struct amdgpu_device *adev, uint64_t dst_addr,
 int amdgpu_lsdma_wait_for(struct amdgpu_device *adev, uint32_t reg_index,
 			  uint32_t reg_val, uint32_t mask);
 int amdgpu_lsdma_selftest(struct amdgpu_device *adev);
+int amdgpu_lsdma_init_microcode(struct amdgpu_device *adev);
+void amdgpu_lsdma_fini_microcode(struct amdgpu_device *adev);
 
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index c73bf1950007..48a7d3fa9204 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -3843,6 +3843,9 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmware_info *ucode,
 	case AMDGPU_UCODE_ID_SDMA_UCODE_TH1:
 		*type = GFX_FW_TYPE_SDMA_UCODE_TH1;
 		break;
+	case AMDGPU_UCODE_ID_LSDMA:
+		*type = GFX_FW_TYPE_LSDMA;
+		break;
 	case AMDGPU_UCODE_ID_IMU_I:
 		*type = GFX_FW_TYPE_IMU_I;
 		break;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
index 714ef1b69eda..81d1195835b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
@@ -737,6 +737,8 @@ const char *amdgpu_ucode_name(enum AMDGPU_UCODE_ID ucode_id)
 		return "JPEG";
 	case AMDGPU_UCODE_ID_SDMA_RS64:
 		return "RS64_SDMA";
+	case AMDGPU_UCODE_ID_LSDMA:
+		return "LSDMA";
 	case AMDGPU_UCODE_ID_CP_RS64_PFP:
 		return "RS64_PFP";
 	case AMDGPU_UCODE_ID_CP_RS64_ME:
@@ -888,6 +890,7 @@ static int amdgpu_ucode_init_single_fw(struct amdgpu_device *adev,
 	const struct mes_firmware_header_v1_0 *mes_hdr = NULL;
 	const struct sdma_firmware_header_v2_0 *sdma_hdr = NULL;
 	const struct sdma_firmware_header_v3_0 *sdmav3_hdr = NULL;
+	const struct lsdma_firmware_header_v1_0 *lsdma_hdr = NULL;
 	const struct imu_firmware_header_v1_0 *imu_hdr = NULL;
 	const struct vpe_firmware_header_v1_0 *vpe_hdr = NULL;
 	const struct umsch_mm_firmware_header_v1_0 *umsch_mm_hdr = NULL;
@@ -910,6 +913,7 @@ static int amdgpu_ucode_init_single_fw(struct amdgpu_device *adev,
 	mes_hdr = (const struct mes_firmware_header_v1_0 *)ucode->fw->data;
 	sdma_hdr = (const struct sdma_firmware_header_v2_0 *)ucode->fw->data;
 	sdmav3_hdr = (const struct sdma_firmware_header_v3_0 *)ucode->fw->data;
+	lsdma_hdr = (const struct lsdma_firmware_header_v1_0 *)ucode->fw->data;
 	imu_hdr = (const struct imu_firmware_header_v1_0 *)ucode->fw->data;
 	vpe_hdr = (const struct vpe_firmware_header_v1_0 *)ucode->fw->data;
 	umsch_mm_hdr = (const struct umsch_mm_firmware_header_v1_0 *)ucode->fw->data;
@@ -931,6 +935,11 @@ static int amdgpu_ucode_init_single_fw(struct amdgpu_device *adev,
 			ucode_addr = (u8 *)ucode->fw->data +
 				le32_to_cpu(sdmav3_hdr->header.ucode_array_offset_bytes);
 			break;
+		case AMDGPU_UCODE_ID_LSDMA:
+			ucode->ucode_size = le32_to_cpu(lsdma_hdr->ucode_size_bytes);
+			ucode_addr = (u8 *)ucode->fw->data +
+				le32_to_cpu(lsdma_hdr->header.ucode_array_offset_bytes);
+			break;
 		case AMDGPU_UCODE_ID_CP_MEC1:
 		case AMDGPU_UCODE_ID_CP_MEC2:
 			ucode->ucode_size = le32_to_cpu(header->ucode_size_bytes) -
@@ -1515,6 +1524,9 @@ void amdgpu_ucode_ip_version_decode(struct amdgpu_device *adev, int block_type,
 	case SDMA0_HWIP:
 		ip_name = "sdma";
 		break;
+	case LSDMA_HWIP:
+		ip_name = "lsdma";
+		break;
 	case MP0_HWIP:
 		ip_name = "psp";
 		break;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
index c750b5ade567..9ca38f34bdd4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
@@ -376,6 +376,14 @@ struct sdma_firmware_header_v3_0 {
     uint32_t ucode_size_bytes;
 };
 
+/* version_major=1, version_minor=0 */
+struct lsdma_firmware_header_v1_0 {
+	struct common_firmware_header header;
+	uint32_t ucode_feature_version;
+	uint32_t ucode_offset_bytes;
+	uint32_t ucode_size_bytes;
+};
+
 /* gpu info payload */
 struct gpu_info_firmware_v1_0 {
 	uint32_t gc_num_se;
@@ -464,6 +472,7 @@ union amdgpu_firmware_header {
 	struct sdma_firmware_header_v1_1 sdma_v1_1;
 	struct sdma_firmware_header_v2_0 sdma_v2_0;
 	struct sdma_firmware_header_v3_0 sdma_v3_0;
+	struct lsdma_firmware_header_v1_0 lsdma;
 	struct gpu_info_firmware_header_v1_0 gpu_info;
 	struct dmcu_firmware_header_v1_0 dmcu;
 	struct dmcub_firmware_header_v1_0 dmcub;
@@ -490,6 +499,7 @@ enum AMDGPU_UCODE_ID {
 	AMDGPU_UCODE_ID_SDMA_UCODE_TH0,
 	AMDGPU_UCODE_ID_SDMA_UCODE_TH1,
 	AMDGPU_UCODE_ID_SDMA_RS64,
+	AMDGPU_UCODE_ID_LSDMA,
 	AMDGPU_UCODE_ID_CP_CE,
 	AMDGPU_UCODE_ID_CP_PFP,
 	AMDGPU_UCODE_ID_CP_ME,
diff --git a/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c
index d19d7f8add50..5162510da084 100644
--- a/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c
@@ -29,9 +29,29 @@
 #include "lsdma/lsdma_8_0_1_offset.h"
 #include "lsdma/lsdma_8_0_1_sh_mask.h"
 
+MODULE_FIRMWARE("amdgpu/lsdma_8_0_1.bin");
+
+static u32 lsdma_v8_0_pio_error_mask(void)
+{
+	return LSDMA_PIO_STATUS__ERROR_WRRET_NACK_GEN_ERR_MASK |
+	       LSDMA_PIO_STATUS__ERROR_RDRET_NACK_GEN_ERR_MASK |
+	       LSDMA_PIO_STATUS__ERROR_INVALID_ADDR_MASK |
+	       LSDMA_PIO_STATUS__ERROR_ZERO_COUNT_MASK |
+	       LSDMA_PIO_STATUS__ERROR_DRAM_ECC_MASK;
+}
+
+static void lsdma_v8_0_clear_pio_errors(struct amdgpu_device *adev)
+{
+	u32 reg = RREG32_SOC15(LSDMA, 0, regLSDMA_PIO_STATUS);
+
+	reg &= lsdma_v8_0_pio_error_mask();
+	if (reg)
+		WREG32_SOC15(LSDMA, 0, regLSDMA_PIO_STATUS, reg);
+}
+
 static int lsdma_v8_0_wait_pio_status(struct amdgpu_device *adev)
 {
-	u32 error_mask;
+	u32 error_mask = lsdma_v8_0_pio_error_mask();
 	u32 reg;
 	int r;
 
@@ -41,12 +61,6 @@ static int lsdma_v8_0_wait_pio_status(struct amdgpu_device *adev)
 	if (r)
 		return r;
 
-	error_mask = LSDMA_PIO_STATUS__ERROR_WRRET_NACK_GEN_ERR_MASK |
-		     LSDMA_PIO_STATUS__ERROR_RDRET_NACK_GEN_ERR_MASK |
-		     LSDMA_PIO_STATUS__ERROR_INVALID_ADDR_MASK |
-		     LSDMA_PIO_STATUS__ERROR_ZERO_COUNT_MASK |
-		     LSDMA_PIO_STATUS__ERROR_DRAM_ECC_MASK;
-
 	reg = RREG32_SOC15(LSDMA, 0, regLSDMA_PIO_STATUS);
 	if (reg & error_mask) {
 		dev_warn(adev->dev, "LSDMA PIO error status bits 0x%x\n", reg & error_mask);
@@ -69,6 +83,8 @@ static int lsdma_v8_0_copy_mem(struct amdgpu_device *adev,
 	int ret;
 	uint32_t tmp;
 
+	lsdma_v8_0_clear_pio_errors(adev);
+
 	WREG32_SOC15(LSDMA, 0, regLSDMA_PIO_SRC_ADDR_LO, lower_32_bits(src_addr));
 	WREG32_SOC15(LSDMA, 0, regLSDMA_PIO_SRC_ADDR_HI, upper_32_bits(src_addr));
 
@@ -105,6 +121,8 @@ static int lsdma_v8_0_fill_mem(struct amdgpu_device *adev,
 	int ret;
 	uint32_t tmp;
 
+	lsdma_v8_0_clear_pio_errors(adev);
+
 	WREG32_SOC15(LSDMA, 0, regLSDMA_PIO_CONSTFILL_DATA, data);
 
 	WREG32_SOC15(LSDMA, 0, regLSDMA_PIO_DST_ADDR_LO, lower_32_bits(dst_addr));
@@ -132,7 +150,180 @@ static int lsdma_v8_0_fill_mem(struct amdgpu_device *adev,
 	return ret;
 }
 
+static int lsdma_v8_0_ring_create(struct amdgpu_device *adev)
+{
+	struct amdgpu_lsdma *lsdma = &adev->lsdma;
+	int r;
+
+	if (lsdma->ring_bo)
+		return 0;
+
+	r = amdgpu_bo_create_kernel(adev, LSDMA_V8_0_RING_SIZE_DW * 4,
+				    PAGE_SIZE, AMDGPU_GEM_DOMAIN_GTT,
+				    &lsdma->ring_bo, &lsdma->ring_gpu_addr,
+				    (void **)&lsdma->ring_cpu);
+	if (r)
+		return r;
+
+	r = amdgpu_bo_create_kernel(adev, PAGE_SIZE, PAGE_SIZE,
+				    AMDGPU_GEM_DOMAIN_GTT,
+				    &lsdma->fence_bo, &lsdma->fence_gpu_addr,
+				    (void **)&lsdma->fence_cpu);
+	if (r) {
+		amdgpu_bo_free_kernel(&lsdma->ring_bo, &lsdma->ring_gpu_addr,
+				      (void **)&lsdma->ring_cpu);
+		lsdma->ring_bo = NULL;
+		lsdma->ring_cpu = NULL;
+		return r;
+	}
+
+	return 0;
+}
+
+static void lsdma_v8_0_ring_free(struct amdgpu_device *adev)
+{
+	struct amdgpu_lsdma *lsdma = &adev->lsdma;
+
+	if (lsdma->bitmap_bo)
+		amdgpu_bo_free_kernel(&lsdma->bitmap_bo, &lsdma->bitmap_gpu_addr,
+				      (void **)&lsdma->bitmap_cpu);
+	lsdma->bitmap_size = 0;
+
+	if (lsdma->fence_bo)
+		amdgpu_bo_free_kernel(&lsdma->fence_bo, &lsdma->fence_gpu_addr,
+				      (void **)&lsdma->fence_cpu);
+	if (lsdma->ring_bo)
+		amdgpu_bo_free_kernel(&lsdma->ring_bo, &lsdma->ring_gpu_addr,
+				      (void **)&lsdma->ring_cpu);
+
+	lsdma->ring_ready = false;
+}
+
+static int lsdma_v8_0_ring_program(struct amdgpu_device *adev)
+{
+	struct amdgpu_lsdma *lsdma = &adev->lsdma;
+	uint32_t data;
+	uint64_t base;
+
+	data = RREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_IB_CNTL);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_IB_CNTL, IB_ENABLE, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_IB_CNTL, data);
+
+	data = RREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_RB_CNTL, RB_ENABLE, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL, data);
+
+	base = lsdma->ring_gpu_addr >> 8;
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_BASE, lower_32_bits(base));
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_BASE_HI, upper_32_bits(base));
+
+	data = RREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_RB_CNTL, RB_SIZE,
+			     LSDMA_V8_0_LOG2_RING_SIZE);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL, data);
+
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_RPTR, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_RPTR_HI, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_WPTR, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_WPTR_HI, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_RPTR_ADDR_HI, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_RPTR_ADDR_LO, 0);
+
+	data = RREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_IB_CNTL);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_IB_CNTL, IB_ENABLE, 1);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_IB_CNTL, data);
+
+	data = RREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_RB_CNTL, RB_ENABLE, 1);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_RB_CNTL, RB_PRIV, 1);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL, data);
+
+	lsdma->wptr = 0;
+	lsdma->fence_seq = 0;
+	*lsdma->fence_cpu = 0;
+	lsdma->ring_ready = true;
+	return 0;
+}
+
+static int lsdma_v8_0_sw_init(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	int r;
+
+	r = amdgpu_lsdma_init_microcode(adev);
+	if (r)
+		return r;
+
+	r = lsdma_v8_0_ring_create(adev);
+	if (r) {
+		amdgpu_lsdma_fini_microcode(adev);
+		return r;
+	}
+
+	return 0;
+}
+
+static int lsdma_v8_0_sw_fini(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+
+	lsdma_v8_0_ring_free(adev);
+	amdgpu_lsdma_fini_microcode(adev);
+	return 0;
+}
+
+static int lsdma_v8_0_hw_init(struct amdgpu_ip_block *ip_block)
+{
+	return lsdma_v8_0_ring_program(ip_block->adev);
+}
+
+static int lsdma_v8_0_hw_fini(struct amdgpu_ip_block *ip_block)
+{
+	struct amdgpu_device *adev = ip_block->adev;
+	struct amdgpu_lsdma *lsdma = &adev->lsdma;
+	uint32_t data;
+
+	data = RREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_IB_CNTL);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_IB_CNTL, IB_ENABLE, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_IB_CNTL, data);
+
+	data = RREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL);
+	data = REG_SET_FIELD(data, LSDMA_QUEUE0_RB_CNTL, RB_ENABLE, 0);
+	WREG32_SOC15(LSDMA, 0, regLSDMA_QUEUE0_RB_CNTL, data);
+
+	lsdma->ring_ready = false;
+	return 0;
+}
+
+static int lsdma_v8_0_suspend(struct amdgpu_ip_block *ip_block)
+{
+	return lsdma_v8_0_hw_fini(ip_block);
+}
+
+static int lsdma_v8_0_resume(struct amdgpu_ip_block *ip_block)
+{
+	return lsdma_v8_0_hw_init(ip_block);
+}
+
 const struct amdgpu_lsdma_funcs lsdma_v8_0_funcs = {
 	.copy_mem = lsdma_v8_0_copy_mem,
 	.fill_mem = lsdma_v8_0_fill_mem,
 };
+
+static const struct amd_ip_funcs lsdma_v8_0_ip_funcs = {
+	.name = "lsdma_v8_0",
+	.sw_init = lsdma_v8_0_sw_init,
+	.sw_fini = lsdma_v8_0_sw_fini,
+	.hw_init = lsdma_v8_0_hw_init,
+	.hw_fini = lsdma_v8_0_hw_fini,
+	.suspend = lsdma_v8_0_suspend,
+	.resume = lsdma_v8_0_resume,
+};
+
+const struct amdgpu_ip_block_version lsdma_v8_0_ip_block = {
+	.type = AMD_IP_BLOCK_TYPE_LSDMA,
+	.major = 8,
+	.minor = 0,
+	.rev = 1,
+	.funcs = &lsdma_v8_0_ip_funcs,
+};
diff --git a/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.h b/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.h
index 648d5cc85c48..a5b4424f90a7 100644
--- a/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.h
+++ b/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.h
@@ -26,6 +26,10 @@
 
 #include "soc15_common.h"
 
+#define LSDMA_V8_0_RING_SIZE_DW		256
+#define LSDMA_V8_0_LOG2_RING_SIZE	8
+
 extern const struct amdgpu_lsdma_funcs lsdma_v8_0_funcs;
+extern const struct amdgpu_ip_block_version lsdma_v8_0_ip_block;
 
 #endif /* __LSDMA_V8_0_H__ */
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index b685e6ef21d8..eae3c062ab2a 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -728,6 +728,9 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firmware_info *ucode,
 	case AMDGPU_UCODE_ID_SDMA_RS64:
 		*type = GFX_FW_TYPE_SDMA0;
 		break;
+	case AMDGPU_UCODE_ID_LSDMA:
+		*type = GFX_FW_TYPE_LSDMA;
+		break;
 	case AMDGPU_UCODE_ID_CP_MES:
 		*type = GFX_FW_TYPE_CP_MES;
 		break;
diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
index 8794c36fc858..43ed76b92280 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
@@ -1298,6 +1298,12 @@ static int sdma_v8_0_early_init(struct amdgpu_ip_block *ip_block)
 		return r;
 	}
 
+	r = amdgpu_lsdma_init_microcode(adev);
+	if (r) {
+		DRM_ERROR("Failed to init lsdma firmware!\n");
+		return r;
+	}
+
 	sdma_v8_0_set_ring_funcs(adev);
 	amdgpu_sdma_set_vm_pte_scheds(adev, &sdma_v8_0_vm_pte_funcs);
 	sdma_v8_0_set_irq_funcs(adev);
@@ -1382,6 +1388,7 @@ static int sdma_v8_0_sw_fini(struct amdgpu_ip_block *ip_block)
 
 	amdgpu_sdma_sysfs_reset_mask_fini(adev);
 	amdgpu_sdma_destroy_inst_ctx(adev, true);
+	amdgpu_lsdma_fini_microcode(adev);
 
 	if (adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT)
 		sdma_v8_0_0_free_ucode_buffer(adev);
diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/amd/include/amd_shared.h
index ec3411301aae..631b0346e1e4 100644
--- a/drivers/gpu/drm/amd/include/amd_shared.h
+++ b/drivers/gpu/drm/amd/include/amd_shared.h
@@ -92,6 +92,7 @@ enum amd_apu_flags {
 * @AMD_IP_BLOCK_TYPE_RAS: Reliability, Availability, Serviceability
 * @AMD_IP_BLOCK_TYPE_UALINK: Ultra Accelerator Link
 * @AMD_IP_BLOCK_TYPE_SRIOV_HOST: SR-IOV PF host control plane
+* @AMD_IP_BLOCK_TYPE_LSDMA: Lightweight SDMA
 * @AMD_IP_BLOCK_TYPE_NUM: Total number of IP block types
 */
 enum amd_ip_block_type {
@@ -115,6 +116,7 @@ enum amd_ip_block_type {
 	AMD_IP_BLOCK_TYPE_RAS,
 	AMD_IP_BLOCK_TYPE_UALINK,
 	AMD_IP_BLOCK_TYPE_SRIOV_HOST,
+	AMD_IP_BLOCK_TYPE_LSDMA,
 	AMD_IP_BLOCK_TYPE_NUM,
 };
 
diff --git a/drivers/gpu/drm/amd/include/asic_reg/lsdma/lsdma_8_0_1_sh_mask.h b/drivers/gpu/drm/amd/include/asic_reg/lsdma/lsdma_8_0_1_sh_mask.h
index 89addb7500e2..fcae86ef0be6 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/lsdma/lsdma_8_0_1_sh_mask.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/lsdma/lsdma_8_0_1_sh_mask.h
@@ -983,6 +983,7 @@
 #define LSDMA_QUEUE0_RB_CNTL__RPTR_WRITEBACK_ENABLE__SHIFT                                                    0xc
 #define LSDMA_QUEUE0_RB_CNTL__RPTR_WRITEBACK_SWAP_ENABLE__SHIFT                                               0xd
 #define LSDMA_QUEUE0_RB_CNTL__RPTR_WRITEBACK_TIMER__SHIFT                                                     0x10
+#define LSDMA_QUEUE0_RB_CNTL__RB_PRIV__SHIFT                                                                  0x17
 #define LSDMA_QUEUE0_RB_CNTL__RB_VMID__SHIFT                                                                  0x18
 #define LSDMA_QUEUE0_RB_CNTL__RB_ENABLE_MASK                                                                  0x00000001L
 #define LSDMA_QUEUE0_RB_CNTL__RB_SIZE_MASK                                                                    0x0000003EL
@@ -990,6 +991,7 @@
 #define LSDMA_QUEUE0_RB_CNTL__RPTR_WRITEBACK_ENABLE_MASK                                                      0x00001000L
 #define LSDMA_QUEUE0_RB_CNTL__RPTR_WRITEBACK_SWAP_ENABLE_MASK                                                 0x00002000L
 #define LSDMA_QUEUE0_RB_CNTL__RPTR_WRITEBACK_TIMER_MASK                                                       0x001F0000L
+#define LSDMA_QUEUE0_RB_CNTL__RB_PRIV_MASK                                                                    0x00800000L
 #define LSDMA_QUEUE0_RB_CNTL__RB_VMID_MASK                                                                    0x0F000000L
 //LSDMA_QUEUE0_RB_BASE
 #define LSDMA_QUEUE0_RB_BASE__ADDR__SHIFT                                                                     0x0
-- 
2.34.1

