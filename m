Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C702C606A32F
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 13:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mH3dYqMC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D4AE10E441;
	Sun, 13 Dec 2026 13:10:08 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012061.outbound.protection.outlook.com
 [40.107.200.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC26710E441
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 13:10:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ckd5+MFI++IvGY4T48jiTI4IP58df1G9idF+XsLWzz4piQ6J3NTtXiQ9xokMVi+r/k+Mn1zk/S2gDf5hg0UMHetmdhG6C54bcVzWQRrvnd/k+NsmwI+akeANE9Go3G6Qj3rldl0gd/qPhfp5HerGik01UW4JR7iS8Oq0ZUt3SLGwcVg8WOZvCYzG1lSo1PHFH8p7AfX/SJJN4l1pAl2wb0NYSOXlIBmml9RQuZYiBrAd5rEwkyTrWyhHs3uNhzZpv71LEGk/KAwdaswbkEkzQea6zbBvVWBRA79qTjdzXqTQGqS8lpQnnNYeB/nMmY8qAUXDjVAZG3AtZD2Akw8VDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sgoDHbkiLs45c4ktOqcvwh3Pb2V+9g3O5kVneFC1kTw=;
 b=nFOWedPLUMItd5s0awoEy88LRFDF3235Dfro8VMaAIYLmLA2JJ41jO1IXtETLhyUs+0Eqg8+6kV2d0Mhr5Ij91JWjrGX7/r5b8FjRBT1XxYvn1TMH0e7s7cNqxDwb+jafl7Xpbf9f/j6vAFfaH7oXyNw+F2h6BIxGRAafvx2Wx5gWvLCt7PVBo3n3SyZ4zH9cINlXDohQ1eEAi1dqa+cxjT5il9gZdT6i5kbw6wziMcQGvOaVW4XuV79vsuMRmtJhsTLT+JdFweFQ3gaI+Azr1V6ZWZk7sAdAUrWn81tEvl/rwNcxqW+Y5RZBEjFZ287LUNMvAaDKzmhyI4Q/tlRUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sgoDHbkiLs45c4ktOqcvwh3Pb2V+9g3O5kVneFC1kTw=;
 b=mH3dYqMCq+8pB+BJeTNpqTOl3FvVD2ZHEbzEhbzzYE7Nu5To7uLbirGFNEvIYTI4eY7TwciA2OgpAm+7mE57Ibz3qTm9qlhNJd3BgL9JkajKsSFXXzpA4fq3FbKA/KRGqS5843+rjo5bnOoSAZ8vQ4HCiGS6Ce4Q6zfGLgFmtrM=
Received: from CH0P220CA0022.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:ef::24)
 by SJ0PR12MB8166.namprd12.prod.outlook.com (2603:10b6:a03:4e2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 13:09:55 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:ef:cafe::5e) by CH0P220CA0022.outlook.office365.com
 (2603:10b6:610:ef::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.9 via Frontend Transport; Sun, 13
 Dec 2026 13:09:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:55 +0000
Received: from alex-sierra-dev.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 12 Dec
 2026 12:30:32 -0600
From: Alex Sierra <alex.sierra@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Harish.Kasiviswanathan@amd.com>
CC: <Felix.Kuehling@amd.com>, <Lijo.Lazar@amd.com>, <Mukul.Joshi@amd.com>,
 Alex Sierra <alex.sierra@amd.com>
Subject: [PATCH] drm/amdgpu: add SDMA activity counter for GC 12.1
Date: Sat, 12 Dec 2026 12:30:19 -0600
Message-ID: <20261212183019.662478-1-alex.sierra@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|SJ0PR12MB8166:EE_
X-MS-Office365-Filtering-Correlation-Id: f196df61-1122-4d59-90aa-08df591a619f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: yziOMvQplliR+dPjpIuCNpMbFpxsYWckgAqUoQkU4EbSg5rA195EVeulS1xTyTyrmJP6Zp9szgclRXM9eu8SbR/SYPacCbOgHwHq4oYElpEW+P1AQTOLWGRsyXL1sw8UPZPIpnvKFw9uATAIuMlGiG7fHBFNW9FM9E4bnHCXIQlKNPF74yD2TN1SdIVDp5CqKtuLPq40N/r+v/Qmm2VYAv8Jqq5E6ixrNYl0uOSDBI8Syl1oa+AHV/vzuu01bT46TL88OFyYEQNSFPs4njNhNZle2PCa770M+xF6qPpLxbSEtaz83h1zdqONMkBNAC7GY0d+3eYGud5YO/NfYZpFjJLxcnk9a7Y/rxMxbgs/HF4dO16DF6eWaFG5LA9QajGNbvFffT6fRPHiwBoNjAcaRUL/oUqg27MyZzGcE5vv9Qx0LCIrG8zv2lcTHEYBELuc9T2NT0hMLXlWSQArfpWwodgaXVnjCNTlcw9K0YRoGyIvbIbZKYlpxdZfiXY3QlQLkvSPt//KP5rgwx1pnGZqAaFJslUvnS0wrgxbck7B5SsfiK6YWG57xQH1hJaUS/Jo1YE5BJoXDxfplpb+KWqRH1T1pNJ2Oj2qT3Uvp7SXrZdPPOvPEHA0Koaj+9Moe173WY/f5KoxhGrbCbkkika1SrYZIvx3lTLZ0bIAwRCGy/JV+GZ+fJ194473LiFBEwyOuPUmfdXghBaUJnKPrTjEXg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PAE8oDFFw4RAvFK8+EmBVcBqm6XEPc7zK7zuXWHJdmfUf3haQMVwO74lLmSoFw2UWeR6pVHkBGtrqd4wbI6VoJPdcKumL75+wqBlbe2V/DvrXpWdWw7dXX36tYtPtbA/ftz4IPymXVc7/6zyS6AAXdQSpeVrh+olVHEEWvQX/8Cr3UAGn09Dkwgc/8g31//JywgcXOe4SSbQDaf7/4oHRqJ8xlfOrn4Wd7ljTWt9INJsqblBmcup3IcfaNpEU9B10kphkZzxe5E8nqHSLVSTiDBkQ10iFO0b3XXghbPNP/bGLkxNirzlMXOtuVzHOUi+EKyL+/NlgOXvfSm0XI2npsjI8jNjmmprdcexDUzL7UB325FGuNyuzUYZu6P1Ov/kT+tRCqVV+1xH1nFJtXxMIIcgRVqjVL4Z9hq1B7RIB4LFCC+IG0zpdQSf3PDpsh5j
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:55.1211 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f196df61-1122-4d59-90aa-08df591a619f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8166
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

KFD reports per-process SDMA usage in
/sys/class/kfd/kfd/proc/<pid>/sdma_<gpuid>. Without a kfd2kgd
hqd_sdma_get_counter callback, KFD falls back to reading the counter
from the queue's user-space RPTR + 8, which SDMA v7.1 firmware does not
populate, so the value always reads 0 on GC 12.1 and amd-smi reports
SDMA_USAGE as 0.

Implement hqd_sdma_get_counter for GC 12.1. Locate the HQD slot holding
the MQD by matching RB_BASE and DOORBELL_OFFSET of enabled queues, and
read SDMA_QUEUEn_UTILIZATION_LO/HI. If the queue is not resident, use
the utilization value saved in the MQD.

Signed-off-by: Alex Sierra <alex.sierra@amd.com>
---
 .../drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c  | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
index 4a56b949195b..e61abb1154c4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
@@ -27,6 +27,7 @@
 #include "gc/gc_12_1_0_sh_mask.h"
 #include "soc_v1_0.h"
 #include "navi10_enum.h"
+#include "v12_structs.h"
 #include <uapi/linux/kfd_ioctl.h>
 
 static void lock_srbm(struct amdgpu_device *adev, uint32_t mec, uint32_t pipe,
@@ -379,6 +380,56 @@ static uint32_t kgd_gfx_v12_1_hqd_sdma_get_doorbell(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int kgd_gfx_v12_1_hqd_sdma_get_counter(struct amdgpu_device *adev,
+					void *mqd, uint32_t num_sdma_queues_per_eng,
+					uint64_t *val)
+{
+	struct v12_1_sdma_mqd *m = (struct v12_1_sdma_mqd *)mqd;
+	uint32_t sdma_rlc_reg_offset;
+	uint32_t engine_id, queue_id;
+	bool found = false;
+
+	if (!m)
+		return -EINVAL;
+
+	/* The HQD slot is picked by the scheduler, not by KFD, so search
+	 * for it. RB_BASE is a per-process VA; also match the doorbell.
+	 */
+	for (engine_id = 0; engine_id < adev->sdma.num_instances && !found; engine_id++) {
+		for (queue_id = 0; queue_id < num_sdma_queues_per_eng; queue_id++) {
+			sdma_rlc_reg_offset = get_sdma_rlc_reg_offset(adev,
+						engine_id, queue_id);
+
+			if (!(RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_CNTL) &
+			      SDMA0_SDMA_QUEUE0_RB_CNTL__RB_ENABLE_MASK))
+				continue;
+
+			if (m->sdmax_queuen_rb_base ==
+				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE) &&
+			    m->sdmax_queuen_rb_base_hi ==
+				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE_HI) &&
+			    m->sdmax_queuen_doorbell_offset ==
+				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_DOORBELL_OFFSET)) {
+				found = true;
+				break;
+			}
+		}
+	}
+
+	/* Read the live counter if the queue is resident on an HQD,
+	 * otherwise the value saved to the MQD on unmap.
+	 */
+	if (found)
+		*val = (uint64_t)RREG32(sdma_rlc_reg_offset +
+					regSDMA0_SDMA_QUEUE0_UTILIZATION_HI) << 32 |
+			RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_UTILIZATION_LO);
+	else
+		*val = (uint64_t)m->sdmax_queuen_utilization_hi << 32 |
+			m->sdmax_queuen_utilization_lo;
+
+	return 0;
+}
+
 static uint32_t kgd_gfx_v12_1_get_hosttrap_status(struct amdgpu_device *adev,
 		uint32_t inst)
 {
@@ -665,6 +716,7 @@ const struct kfd2kgd_calls gfx_v12_1_kfd2kgd = {
 	.set_address_watch = kgd_gfx_v12_1_set_address_watch,
 	.clear_address_watch = kgd_gfx_v12_1_clear_address_watch,
 	.hqd_sdma_get_doorbell = kgd_gfx_v12_1_hqd_sdma_get_doorbell,
+	.hqd_sdma_get_counter = kgd_gfx_v12_1_hqd_sdma_get_counter,
 	.trigger_pc_sample_trap = kgd_v12_1_trigger_pc_sample_trap,
 	.setup_stoch_sampling = kgd_v12_setup_stoch_sampling,
 	.get_cu_occupancy = kgd_gfx_v12_1_get_cu_occupancy,
-- 
2.34.1

