Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E74F606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 20:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2wUy46Yw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8F9C10EC65;
	Mon, 14 Dec 2026 20:24:18 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011031.outbound.protection.outlook.com [40.107.208.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3DE510EC65
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 20:24:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hoEzk1WV1OymFTBUoeL2MsYQMuzhvvVriw8TOpP4+c6ZunEsgc93xfmNiNPtaJht5f2mMk3oQMn+5hrTBSb4P/zSgVU4ec9PuMtqParrybJ4GXPI44C6rfT4Jkily0bJdKbwk8ZMIqYgQ+T+2QHjI8gY1s+xS0W/W9y25KFApnW8RSC0dQWCZfXw9eh5VfJSjks9VFWFFEIzxEZySJrWmHuRxmRG47Egi5E8jwR0EWLafISArNJsIWAYi9SRUs37VxKx8h2HXzZN3HE61WP620IUFh+9V48bNW0BimcCbzewX4iyHajBhkc9oN6vHJx/krObZs2xVM20OFMSFb003w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y8LXkv6eCSHPaFQKJESiNqiZD6OBIxANGHVr0SpDDnI=;
 b=n/+rqcIBnDNGm81j7tc+kVMpCzwvufcNBkaOG3z/sQxJDrqWdo6hcpQwE0fzPAD3hSTb9utMz+Ogl2fBHambWfJEoAangl9lI7EWRHRPblDMQ31X40nldBAl2MtpdiGsVrZ+UF/+pdX4124Hzuv9wjkGu3BRjwA8dK2DzBi2XNuWXXOJmvP0eKGBUeIIgDw5rzw6WRf5J/SwF+NTkgjBecHkRPFExsrAPaVy2h8VmL7MuQ+FOW2DwQfVs0Esn5r7Hh2xvKkBPDWCyNfyCLF3AwI7zQt6cF45fcGEHGaVdbxiiKCWoapcGOantANHUMYm6t5XmF4Ml4iTPH/y4sMrAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y8LXkv6eCSHPaFQKJESiNqiZD6OBIxANGHVr0SpDDnI=;
 b=2wUy46YwdKHJSfi10RXcjoDy92jd6yBkcOCo0Zt0xrh9wchtvJ+kkfqoAGIVOC/MFIkc3bfcb+eGcxOvOCp0z5wQIUpJ43QYKXhiOXHNRmJgzqyiw1D+QV8HPoEJfmIFwWQ/f/VfZKS7+JYIAgJ75BtlZC5e7PYGQ+DKpvYYV6I=
Received: from CH0PR08CA0025.namprd08.prod.outlook.com (2603:10b6:610:33::30)
 by DS0PR12MB7535.namprd12.prod.outlook.com (2603:10b6:8:13a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 20:24:04 +0000
Received: from MN1PEPF000793FD.namprd05.prod.outlook.com
 (2603:10b6:610:33:cafe::80) by CH0PR08CA0025.outlook.office365.com
 (2603:10b6:610:33::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 20:24:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MN1PEPF000793FD.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 20:24:02 +0000
Received: from alex-sierra-dev.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 14:24:01 -0600
From: Alex Sierra <alex.sierra@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Harish.Kasiviswanathan@amd.com>
CC: <Felix.Kuehling@amd.com>, <Lijo.Lazar@amd.com>, <Mukul.Joshi@amd.com>,
 Alex Sierra <alex.sierra@amd.com>
Subject: [PATCH] drm/amdgpu: add SDMA activity counter for GC 12.1
Date: Mon, 14 Dec 2026 14:23:48 -0600
Message-ID: <20261214202348.765503-1-alex.sierra@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FD:EE_|DS0PR12MB7535:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c2c2d53-0c09-469a-07e2-08df5a20319e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|10067099003|261021121427099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: oEarFAWuPusXzZyebvIsLWWho4VYmjUm9+LD1rTYgCHd3HR6Rm2IufKFSsmU1PomesrxI2+BIYOa6/By/F5auEjVY55x342DPlhK6MGK6EuyeOFj+HX+rsepkpcfYG9odONr8oLhUb1Eq6t6HHlTMB6x69/EOvq4cKl8k+qrQtQy6iz09sInc5DkaTnrBjYOA6nkOPzcBMu/7Z2GohJ0je8HKgwH5HEshOd9q7YYUl05oLR+pTuLWvwm3YHp8VgNq4DkUUcRN7hiZx32KQpaV/zUow+JIzJQttuwM7TWGKoq+2Y6ARa9tcaWgJq7p79/J5nqxOizZG5SN+BiRLhCTWDBGUEpWC4oiHKooIqFDXuosjpX+LSJ0ULdFmjiVk1VDMv1U538Epo47reMCrZObP/VQ737bNNY8FVot0GkS+IaodSFMTjJljrkk7t4sQpWVBxgTiSUHbr4W9Hn1Cz/NsxmMGS3TkWyaNv/EzvMxrp3gYz0lZkb8iHDZ78gyrtDZoU+zho+6piz4EG5cWUTAjK+m+tPy0WgX33pamh4m8GJTR3MoIisMfzbJ3FaddtBfZ6Ou8XTNSlZUSbj0qwtu+iyaHC7LeNsob5Ivy4fTEeS09pK5BdGBuCpV9HKWqKtePv42RbaP54TuuDklwA6HhvkR/ushDBSgOsUyXQ0DvMlQeUdvYg1x57zUIk3WQBoZqcOz+MNVbeIz6NsIkzQNA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZPkNbDXTshlMMvyYF+djiRmj6cEDh6ZQWL2QJGGXSeOAAIIPTbXxWOhuvdt9gFRXjDxM5wjzCx+81I1qwGYkkvz7XbemvuBOFy6lA3hGX0bGnJH5Ef1NUDmFWrwJhy/G9xo4Uy1DQKAHlD5I53u4xytl/F7MwxjIJLNuEriMEfEvwHRE8siBMl9Fo5YDPApCsNKO85TwX5drn1bdRIkkWArM+loC56Dp3GO8kVPWFEJeiiRsFI4bWUuBHU5IASzCpkysoAbaRxd1LdXKrmJc/sGtcAvSStYobASyXkP7IcfH1VFCHPcQeYdbuhaicLGi26dr5e78NRTkP9Vltck7ToaQXbE6AsONhHuziN4V6t0JYc6vJQPMyC0XHHqaiHFipMNqRZ9qcBWwLknAQaRcMaYR+eNizjbIh8q449hNxdToNVx2e7s+sbFfwNz9+Nf/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:24:02.7355 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c2c2d53-0c09-469a-07e2-08df5a20319e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7535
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
 .../drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
index 4a56b949195b..9f3a6898ac52 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
@@ -27,6 +27,7 @@
 #include "gc/gc_12_1_0_sh_mask.h"
 #include "soc_v1_0.h"
 #include "navi10_enum.h"
+#include "v12_structs.h"
 #include <uapi/linux/kfd_ioctl.h>
 
 static void lock_srbm(struct amdgpu_device *adev, uint32_t mec, uint32_t pipe,
@@ -379,6 +380,55 @@ static uint32_t kgd_gfx_v12_1_hqd_sdma_get_doorbell(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int kgd_gfx_v12_1_hqd_sdma_get_counter(struct amdgpu_device *adev,
+					void *mqd, uint32_t num_sdma_queues_per_eng,
+					uint64_t *val)
+{
+	struct v12_1_sdma_mqd *m = (struct v12_1_sdma_mqd *)mqd;
+	uint32_t sdma_rlc_reg_offset;
+	uint32_t engine_id, queue_id;
+
+	if (!m)
+		return -EINVAL;
+
+	/* The HQD slot is picked by the scheduler, not by KFD, so search
+	 * for it. RB_BASE is a per-process VA; also match the doorbell.
+	 * Read the live counter as soon as the queue is found mapped, to
+	 * keep the gap between the match and the read as small as possible.
+	 */
+	for (engine_id = 0; engine_id < adev->sdma.num_instances; engine_id++) {
+		for (queue_id = 0; queue_id < num_sdma_queues_per_eng; queue_id++) {
+			sdma_rlc_reg_offset = get_sdma_rlc_reg_offset(adev,
+						engine_id, queue_id);
+
+			if (m->sdmax_queuen_rb_base !=
+				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE) ||
+			    m->sdmax_queuen_rb_base_hi !=
+				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE_HI) ||
+			    m->sdmax_queuen_doorbell_offset !=
+				RREG32(sdma_rlc_reg_offset +
+				       regSDMA0_SDMA_QUEUE0_DOORBELL_OFFSET) ||
+			    !(RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_CNTL) &
+			      SDMA0_SDMA_QUEUE0_RB_CNTL__RB_ENABLE_MASK))
+				continue;
+
+			*val = (uint64_t)RREG32(sdma_rlc_reg_offset +
+					regSDMA0_SDMA_QUEUE0_UTILIZATION_HI) << 32 |
+				RREG32(sdma_rlc_reg_offset +
+					regSDMA0_SDMA_QUEUE0_UTILIZATION_LO);
+			return 0;
+		}
+	}
+
+	/* The queue is not resident on an HQD (or no longer matches), so use
+	 * the value saved to the MQD on unmap.
+	 */
+	*val = (uint64_t)m->sdmax_queuen_utilization_hi << 32 |
+		m->sdmax_queuen_utilization_lo;
+
+	return 0;
+}
+
 static uint32_t kgd_gfx_v12_1_get_hosttrap_status(struct amdgpu_device *adev,
 		uint32_t inst)
 {
@@ -665,6 +715,7 @@ const struct kfd2kgd_calls gfx_v12_1_kfd2kgd = {
 	.set_address_watch = kgd_gfx_v12_1_set_address_watch,
 	.clear_address_watch = kgd_gfx_v12_1_clear_address_watch,
 	.hqd_sdma_get_doorbell = kgd_gfx_v12_1_hqd_sdma_get_doorbell,
+	.hqd_sdma_get_counter = kgd_gfx_v12_1_hqd_sdma_get_counter,
 	.trigger_pc_sample_trap = kgd_v12_1_trigger_pc_sample_trap,
 	.setup_stoch_sampling = kgd_v12_setup_stoch_sampling,
 	.get_cu_occupancy = kgd_gfx_v12_1_get_cu_occupancy,
-- 
2.34.1

