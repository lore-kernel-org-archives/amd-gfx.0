Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81143606A32D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qwKyzTiG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1249D10EBF2;
	Fri,  4 Dec 2026 14:24:34 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012049.outbound.protection.outlook.com [40.107.209.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9117112FCE
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 14:24:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jQwLVrX590tlfC38VP5nGjXE4ZKao8BkZ5XZVpp7+KrbRxtUJWtEbchoKHVGJ5Rq1gL/pk7PX64xutI4+HdRKbpffhNPnfAEMghX6cNz1MDIcAAE3ZPBFg5Pmw3I/NkJEDdSl473NnKTBA3Y72Ld0PfrsK5SxswjZGlj9szxQQwc9qbXcpRgp4SLFWAiPT3Pw7jjndpkHvj8ABiu67z8VMmxiLZjTsKJ3+OXRVVNwITvXRvxvdQa/K5fPv3wGYLzzvjvlSKMryJ4Ct533DsQOay47XxIGFVenCKfK9ZCYqCQkm5x+K1T26s5WzD70jLoMTodH/SXmQPrbxk+pyiinQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=23vT17gtUrxUhoE6VUvzAy5f6akvhwxNIx889Bzsxn4=;
 b=SMsXbabX2gW18bQFHI2I3uYni/xlXPJKn6JIO2qX4iynMLj3tENPIiGiXfyu1WYAPYz0g4cEM7CDcCbOIJgjCqkxhGGBolW36MEeJUpNCgGUtCD8Q/gK3pU36rHkScMs+3LMKDvicnHVKkcPUViWdwovszp+iKnIRCmCha8mQVkUSKd05VqLnl4vzxoICVdgTHKipm8ALKvj6gmGBoozd6E0NgrI/aeTfeZgeWWruHuyIqKQ2KjDGpkbHulBJQhEWjro7UJDd7IXsJ3nW1J4kocR8Rtw0B0c5ZxVv6i2KZkwVfmHdDJ0sV5y6aYlHceKdCatz1zZaU1+ESy3ZtjAgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=23vT17gtUrxUhoE6VUvzAy5f6akvhwxNIx889Bzsxn4=;
 b=qwKyzTiGY+OEojkktXyV8KHZ8PNjYCdg846OSwqcCrzCeRhUrLCGGVDkofZtjEvNPesTINDEEz/truCwVz5MJF12YUFadIGC5tcpaHBYVhZooXsf71sl1y00I7BmlpJKk993wFg9WN7KofLnnZDZ6NPXsv3Mrce6Sh3lSQ0TZgo=
Received: from BL1PR13CA0281.namprd13.prod.outlook.com (2603:10b6:208:2bc::16)
 by CYYPR12MB8749.namprd12.prod.outlook.com (2603:10b6:930:c6::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:24:20 +0000
Received: from BN2PEPF0000A893.namprd04.prod.outlook.com
 (2603:10b6:208:2bc:cafe::ab) by BL1PR13CA0281.outlook.office365.com
 (2603:10b6:208:2bc::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 14:24:19 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:24:19 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:16 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:15 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 08:24:14 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Kevin Wang <kevin.wang@amd.com>
Subject: [PATCH 5/9] drm/amdgpu: add lsdma v8 fw loading support
Date: Fri, 4 Dec 2026 22:24:04 +0800
Message-ID: <20261204142408.988734-5-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142408.988734-1-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A893:EE_|CYYPR12MB8749:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e23cd33-03c6-4c41-3a79-08df521248fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|22082099003|18002099003|10067099003|11063799006|56012099006|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: YPZU4j1P27BHEquGXcXulz2KrylJYwoipAercQN/nhKF5CDxbqivxICz4M1/0VClQ583nQPYTZnp9Qhngi9yWhlzNmbXs2X0HX4PO3qMqXVH47C3JXSI8XpPptt2ajfo81sqTPecSjBVAXpG5BP4UhmtJL6rGTL2maiNox9hqF8X99R7ta6e2NMTnk4Cmcr43UoU2NzqphkyRgJ7eu2UhKkGf528r0U0CMjS7JpnC1TCJKdYkJ5GnmbSt1Jd+1Xfx6qazoQgA6WVTfawWAxQAiVtvOod1pb3m9ndf1doS1SNkfBU+9EQHW73IEXkl7RVLJQzhI5lX7DGxD6xkatCQ1UmxND+ilifWcXfk2TzZWsiD5xRO+bJ04hD77Bbij3pQFRoUFxVF65qT0XXbz4h/RxYTI/bLrUxtnPJJPZnBbvjx+kQWTLou1tBu/FADdPaRH5mlogQdA6tigTO7sI86MD5tdwCWQ/2MPyBdWU57j/SAxBnWCPqR2IvIXbYAbD5HligyxFJF8V3gdqj7Z5h6bAe2Ar+8/Yd/fWEMiZefmM1vGDys4yO7TOK9f5aySKGoYEJ6iyb08p7PMhQERYeQ2qMCg2Pyg8majVE/Gdq3BRAshLaUw3Jh6XUspcM4BYzl+iXfSf7somc3rPXw7JGTjnhNgY3lQsU6tNFnbfn62GCAD3zcpd3glvnRw0K1/I96abZsRqHtHMemwj4kbDikQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8MlZcX+qVOauNp3C6PeN+SCfzBBEiKEu1K5ERSRopOVE3CaUKH1wUy5ZnzboUIXpJz3Vn0BtWtbxPjQza5rqByqSJn/0SgLdfV8QEEgkiOYH6HZF7YkVXcEAFFx8xILC47ZPZGPVNoxpvwmqjkRAEEiGPuwMJOKNj/sliHVbSFtJXss/FcT0y1Cq+njG2G/YqJt+WxlvpOUuK8nQ5PR9bBdmJw8yLnTi1fr+OUxBCtHAWGhMpNg8HPxGdwF1q16J5q8s3GtsG5Jg/JZ0OcP/GiSUUC4r6Kbso/PWTR5DE34MEIse1rhinIv9Vy1EgVHYbv+h6lvXYXEnlFQ2AbvjhzxVdh7C3uZIHqHPQsYl/nU+Pc6ErnGuZqsIkdxbxkKs7CvKg/fcg4QYLqMW+4Ox/D8viip/6hCh+4lBpuYpjZohTbAxNidjBZHRIr+yrHH0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:24:19.7029 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e23cd33-03c6-4c41-3a79-08df521248fe
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A893.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8749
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

Add lsdma v8 fw loading support.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Kevin Wang <kevin.wang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c | 51 +++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h |  5 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c   |  3 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c | 12 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h | 10 +++++
 drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c   |  2 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c  |  3 ++
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c    |  7 ++++
 8 files changed, 93 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c
index 1f83d9b69135b..5d093e25cac6d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c
@@ -21,6 +21,7 @@
  *
  */
 
+#include <linux/firmware.h>
 #include "amdgpu.h"
 #include "amdgpu_lsdma.h"
 
@@ -146,3 +147,53 @@ int amdgpu_lsdma_selftest(struct amdgpu_device *adev)
 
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
+	amdgpu_ucode_ip_version_decode(adev, LSDMA_HWIP, ucode_prefix, sizeof(ucode_prefix));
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
index f0a5eeb3529fb..79ac16e352d71 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h
@@ -30,6 +30,9 @@ struct amdgpu_lsdma {
 	struct mutex lock;
 	const struct amdgpu_lsdma_funcs      *funcs;
 	uint32_t inst_mask;
+	const struct firmware *fw;
+	uint32_t fw_version;
+	uint32_t feature_version;
 };
 
 struct amdgpu_lsdma_funcs {
@@ -47,5 +50,7 @@ int amdgpu_lsdma_fill_mem(struct amdgpu_device *adev, uint64_t dst_addr,
 int amdgpu_lsdma_wait_for(struct amdgpu_device *adev, uint32_t reg_index,
 			  uint32_t reg_val, uint32_t mask);
 int amdgpu_lsdma_selftest(struct amdgpu_device *adev);
+int amdgpu_lsdma_init_microcode(struct amdgpu_device *adev);
+void amdgpu_lsdma_fini_microcode(struct amdgpu_device *adev);
 
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
index da4672707755c..9624b3dc95bfe 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
@@ -3759,6 +3759,9 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmware_info *ucode,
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
index d2ce526dd95cc..c6b9078570456 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c
@@ -729,6 +729,8 @@ const char *amdgpu_ucode_name(enum AMDGPU_UCODE_ID ucode_id)
 		return "JPEG";
 	case AMDGPU_UCODE_ID_SDMA_RS64:
 		return "RS64_SDMA";
+	case AMDGPU_UCODE_ID_LSDMA:
+		return "LSDMA";
 	case AMDGPU_UCODE_ID_CP_RS64_PFP:
 		return "RS64_PFP";
 	case AMDGPU_UCODE_ID_CP_RS64_ME:
@@ -878,6 +880,7 @@ static int amdgpu_ucode_init_single_fw(struct amdgpu_device *adev,
 	const struct mes_firmware_header_v1_0 *mes_hdr = NULL;
 	const struct sdma_firmware_header_v2_0 *sdma_hdr = NULL;
 	const struct sdma_firmware_header_v3_0 *sdmav3_hdr = NULL;
+	const struct lsdma_firmware_header_v1_0 *lsdma_hdr = NULL;
 	const struct imu_firmware_header_v1_0 *imu_hdr = NULL;
 	const struct vpe_firmware_header_v1_0 *vpe_hdr = NULL;
 	const struct umsch_mm_firmware_header_v1_0 *umsch_mm_hdr = NULL;
@@ -900,6 +903,7 @@ static int amdgpu_ucode_init_single_fw(struct amdgpu_device *adev,
 	mes_hdr = (const struct mes_firmware_header_v1_0 *)ucode->fw->data;
 	sdma_hdr = (const struct sdma_firmware_header_v2_0 *)ucode->fw->data;
 	sdmav3_hdr = (const struct sdma_firmware_header_v3_0 *)ucode->fw->data;
+	lsdma_hdr = (const struct lsdma_firmware_header_v1_0 *)ucode->fw->data;
 	imu_hdr = (const struct imu_firmware_header_v1_0 *)ucode->fw->data;
 	vpe_hdr = (const struct vpe_firmware_header_v1_0 *)ucode->fw->data;
 	umsch_mm_hdr = (const struct umsch_mm_firmware_header_v1_0 *)ucode->fw->data;
@@ -921,6 +925,11 @@ static int amdgpu_ucode_init_single_fw(struct amdgpu_device *adev,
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
@@ -1500,6 +1509,9 @@ void amdgpu_ucode_ip_version_decode(struct amdgpu_device *adev, int block_type,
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
index 7c809692807fc..f8a57ff454c58 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h
@@ -375,6 +375,14 @@ struct sdma_firmware_header_v3_0 {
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
@@ -463,6 +471,7 @@ union amdgpu_firmware_header {
 	struct sdma_firmware_header_v1_1 sdma_v1_1;
 	struct sdma_firmware_header_v2_0 sdma_v2_0;
 	struct sdma_firmware_header_v3_0 sdma_v3_0;
+	struct lsdma_firmware_header_v1_0 lsdma;
 	struct gpu_info_firmware_header_v1_0 gpu_info;
 	struct dmcu_firmware_header_v1_0 dmcu;
 	struct dmcub_firmware_header_v1_0 dmcub;
@@ -489,6 +498,7 @@ enum AMDGPU_UCODE_ID {
 	AMDGPU_UCODE_ID_SDMA_UCODE_TH0,
 	AMDGPU_UCODE_ID_SDMA_UCODE_TH1,
 	AMDGPU_UCODE_ID_SDMA_RS64,
+	AMDGPU_UCODE_ID_LSDMA,
 	AMDGPU_UCODE_ID_CP_CE,
 	AMDGPU_UCODE_ID_CP_PFP,
 	AMDGPU_UCODE_ID_CP_ME,
diff --git a/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c
index d19d7f8add50e..722c85b2ccf3b 100644
--- a/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c
@@ -29,6 +29,8 @@
 #include "lsdma/lsdma_8_0_1_offset.h"
 #include "lsdma/lsdma_8_0_1_sh_mask.h"
 
+MODULE_FIRMWARE("amdgpu/lsdma_8_0_1.bin");
+
 static int lsdma_v8_0_wait_pio_status(struct amdgpu_device *adev)
 {
 	u32 error_mask;
diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
index a7c7dcb74d989..3c77db281068d 100644
--- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
+++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
@@ -684,6 +684,9 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firmware_info *ucode,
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
index 58b85fbba2ca3..e39a005b0faf4 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
@@ -1293,6 +1293,12 @@ static int sdma_v8_0_early_init(struct amdgpu_ip_block *ip_block)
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
@@ -1377,6 +1383,7 @@ static int sdma_v8_0_sw_fini(struct amdgpu_ip_block *ip_block)
 
 	amdgpu_sdma_sysfs_reset_mask_fini(adev);
 	amdgpu_sdma_destroy_inst_ctx(adev, true);
+	amdgpu_lsdma_fini_microcode(adev);
 
 	if (adev->firmware.load_type == AMDGPU_FW_LOAD_DIRECT)
 		sdma_v8_0_0_free_ucode_buffer(adev);
-- 
2.43.0

