Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F7F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3G8w2hES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2F3010F7AD;
	Tue,  8 Dec 2026 17:40:37 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012068.outbound.protection.outlook.com [40.107.209.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC39010EB5F
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 17:40:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SGbt9tPgwPULyfdJXUJ7ibQPgOI5UVXFs12izEhHtrTJcpmDghdpK89BSlA7U/bYcY864kW47h4/3Q8AzhnSVz6r0aXExRLFUSjuGvB8XxTeWJOMFcMcH+WqeUvEGVZuaoGnOqB0HMbjWFoRWVYw+H+uqVJBm/DMUFLqp4VGd5iQ6xub7qMdZkPySx39cUnod6Ajqw5Vm20mip0eV3uGrJbqFUT83zV0a1ImLh7BjW2pVFYi7rsd7PYfrqZcQIbFkv+Ee+SR/Uf5v+Eh3Ko9Siqktr2D2JjQXkfkoAzYBLEYDWVeePmTm8Xcmvd620spY29JuJT/zO+e4ODPdhyVyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qAxBmZJPMQVLetPmT74vL5eXr1Ts2/B9UpqlNqSPUVs=;
 b=ESb319VUAq55IsdgC+JEYbftuWyZ/mZrIX/JLO9MWKtaDMbxJhgXyFSrUHoomlYF0IJ9Oc/rIAJDUA8J7kB2Nj6iy+VEk3WSxqJIQnbPboKje410bh/qVI3QTZuOW1qFBdIrxncw61De3J8ZmpWZioUPALpIp7bOb3IBV+S+1/yNcI8DAwerCf48oya/Sso/Hr8K13G0F4dF4YlV+sn/qDOPx2uVgaYVOTy7a33CiD1rTJNi0AuYKUgXs2rkdebPxGzKZgebx85bLJOm3LAqsCGdOr2K/5nVwsiGP/25vFv84QPs22TLArhMS3cR8ELKB0QIaLX7/H+fjSZtfjqYjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qAxBmZJPMQVLetPmT74vL5eXr1Ts2/B9UpqlNqSPUVs=;
 b=3G8w2hESgQzQ/RZgpzyxuRoNLIp2XMGqvWtlUg5F7K1txCGA/JbsS/epm9jxdOhshnbBqAvJhgo4SISlrGhhK168lLBipCIuOMUXMgNPmoHnYdRmJQuaGISvi3NwwL5L1D7gFUVtnDsFY5tWwloOGcDU9eLjGBjAVPudxg+UBgE=
Received: from BL3PEPF0000021B.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::632) by DS0PR12MB7629.namprd12.prod.outlook.com
 (2603:10b6:8:13e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:40:21 +0000
Received: from BN3PEPF00022BD5.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::a44) by BL3PEPF0000021B.outlook.office365.com
 (2603:10b6:20f:fc04::632) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:40:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BD5.mail.protection.outlook.com (10.167.248.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:40:21 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:12 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:12 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 11:40:12 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 4/7] drm/amdgpu/sdma6: don't access registers in MQD setup
Date: Tue, 8 Dec 2026 12:39:59 -0500
Message-ID: <20261208174002.1861453-4-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208174002.1861453-1-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD5:EE_|DS0PR12MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 72f8d350-09bc-474f-28de-08df55525504
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: aLL58cqjeposf0rGIipjC73lC5DdCqb0PZfWJkFbAc2P02h5Qz5ChIHn2Q605Kv7lbAFg19kfyped5Gd8SLpGBvbNGPksYnBCI7dKONsQ9q3BSELDz0dYHm1nlEAOm+IWuLFsK8q+aBIjXTWRUKd2s+jf+Etx0wGjEvOOwF5ZoV1ja4bV5XBaYPMeM0QgcJEfMiN6vEo0/DCZ/AKba4kCgzTP+7WtzMlTIg2JrE+xke+MDXtdyFNX8RvT94Quo1jR5qG+qKBB9l6sewvXUDOFzJtF6tQSGWjY/w0WbMGZx0carzglhyIedyLzzd9qpfKc59VfTmtEe91Bj/K327KR/UzjYJNsVAvclMfwdqFz5whd83PkOHQJe+PVT53hg/iUbOSqkdXg3njSWEfGJ0g4DFU0Bhr4A2Lo8zRLpQiDz+jHdrJYEhvyzzxKThTm3gW1hQcn0k0rtDSN77T7f6cVvYkbLn19TaImAJTF58meBfBtV5Jjm/WUWk79ZMeOSW+NvvvQCwy/rX9J/Ah5H8EtPJRUN28oCpand7aQWmdvLJyH9qHLeKDGvbL9Z/YHO7GZ3IgzNZiGbG7G3aXr6AGkNoUQf5JW8O+VC4CuyNEjpcZ+VSbn5IG5O3bCaOVXz5qyS5xBjDZeVJ4lRV0wSYc9TpYRMsn9xsyVg3SjLpMSpF2SGLxZW+sbHt9TrRE/pjTYLxdgGHmnbMwxVbUUfr97A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CRa+MF7MrK6O+imP+o+Cn9cFJr73KqH06UJ5OCw6flplQLkJl7MMey+Yg6g2INqKE9uHk6DbFcNRLmG08coKzYmtkSg280H1R1/4mo/wnghF21efqEkUGf3wST2bwsRlPrVSLfSlS8/mGGp9Pu/4daURNH/5MOJ6YQ7xOFIU2+tCbS64yNlF+UzmXf0RziiyDb/Gmhgb7ccvSaJc3SUsf0XTts6KjPSlwgCkvqX2urPuUsi3PL85H4h1NnW9qjmuA++wkmNFetyQU4Mnw4otHN8FmgE8wMCFKeITtGTAL1GgYitEB+8UHinO2RacJYIoywaOB6eUgLcQgUuCPpPBNDEAk0eRWiZaKzBCO8nDEO27wP4W3Cecp17BcFTvER8CrhNBiX3hf8eBDSHFR0Uze/wiuizwNATc3nmtbj1OwbvsXyEE95tAWDA3EyAbXqTx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:40:21.1485 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 72f8d350-09bc-474f-28de-08df55525504
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7629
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No need to read the register state from the hardware, just
program the settings explicitly.  This could also cause
problems when gfx is powered off.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c
index 6ef85785ae44e..bfceb3b5c49f2 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c
@@ -823,6 +823,7 @@ static int sdma_v6_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v11_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_rlcx_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_QUEUE0_RB_CNTL__RB_SIZE__SHIFT |
@@ -841,8 +842,9 @@ static int sdma_v6_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_rlcx_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_rlcx_ib_cntl = RREG32_SOC15_IP(GC, sdma_v6_0_get_reg_offset(adev, 0,
-							regSDMA0_QUEUE0_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_QUEUE0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_QUEUE0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_rlcx_ib_cntl = tmp;
 
 	m->sdmax_rlcx_doorbell_offset =
 		prop->doorbell_index << SDMA0_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

