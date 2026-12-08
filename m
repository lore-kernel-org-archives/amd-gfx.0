Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CADD606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tSc14x8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD1FA10E0F6;
	Tue,  8 Dec 2026 17:40:31 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011033.outbound.protection.outlook.com [52.101.52.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DF1210E79C
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 17:40:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qo8WaX1uIpgUTK/rCEuk5HiqtEbUcMOvfXe0p6uAp3YtTx2kTtZTJf5i2h7Gx1CzG/4E099HyhYrGAyVZpaEoKK4dwoa3fTwM5E3RvEcoadqPL01X5dVYtKnRgbWiIllO8ysye0km1zaQcjrxV0y3Ct6I88o09E6CtyH10NKrrz/7jOOPQG7yQAS0SP4Mq6drTlRdIvBetP7pxby+OV0awEZUTL1uNf0laklAhlmDmvL+86CaGxoRMEqqm+UKkl4agOEKgFFL6PA/sKyoMvqmnbbLOJyO2fCSgq29kCvEX80p7u9ikOoXzNH4FMiOLXnpPGJZ6oPPOjZL5xLyyaJIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NdkmCO5gNo3CnpMUehTGML8pNm5pUWsAo88fqwvDNn8=;
 b=ODB0XHpcHdKknCW2f++EygqCD80+spuDU0Go+1bj/VWrT5+rntkAc6Rtm3Vm2tzFm8dtY3jqXW+CWSitHJpfkwKxyoBt8QTq4IVhVrIOnQVk0oHCmg+RAlNsD7JIXG/VP4wQvQdNrazEx1eaWVIszT/znoukeND9Fx06dKRQaqSwUfRAgMOEXrZIOhd5pEc9uqXyPhzQv9S2M22JxOPH47OvbtPTZK9muSOusAb5JFE5IXTACqGtgqfki4aMYM+MF/NNG2TCWNVP3ud9ocfsNmdcflqqfc6+OiMaZT3HiBDDbK2iDMCFHqn647838LnASDKQJAwQO5FrkAyVPmebSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NdkmCO5gNo3CnpMUehTGML8pNm5pUWsAo88fqwvDNn8=;
 b=tSc14x8TLloMqmC7TIodoSeyCbQGMLvGVeVvsD2J0E9l4/22Lv3c9CeiSg7+2vcamntdvO4prwEvWnZlg5vIf/Mm4+cd1Ul27PBBUpFBjTUv+mymqSnPE6h7dNJE2xPKDPPbG6YX20Y4g39fHyTFM2JyLZSe4p66x1nPIpA1ewY=
Received: from BN0PR02CA0038.namprd02.prod.outlook.com (2603:10b6:408:e5::13)
 by PH7PR12MB9065.namprd12.prod.outlook.com (2603:10b6:510:1f7::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:40:18 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:408:e5:cafe::6a) by BN0PR02CA0038.outlook.office365.com
 (2603:10b6:408:e5::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:40:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:40:16 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:13 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 11:40:13 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6/7] drm/amdgpu/sdma7.1: don't access registers in MQD setup
Date: Tue, 8 Dec 2026 12:40:01 -0500
Message-ID: <20261208174002.1861453-6-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208174002.1861453-1-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|PH7PR12MB9065:EE_
X-MS-Office365-Filtering-Correlation-Id: ecf729b0-a41e-41f3-a3e3-08df55525288
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: PYxzDlL/H1Jh6EtD/cvCXDNzXoihAb2d+vIOZWzjPVSWjV61etNCm0B80SdNgPkLpJYTp7zuc/F9Po5jEuHYzTZfquRvZF/hhilozNYsv0TdtxhuzgA3YqWJUGVZ9E13H8PSK7J+6esDNTSgRKT+r7PvlMX68gRt9xcsUfwKcWumIfxf+k11KYfaBgoZrV35oHYDl4VvaMTZ3Xfd47W8mtZcrzziFxauvbcbeH51O/CcOFTj7QpNoQqetvY2IsUJI6p+xo4OG/P7mQ0fZMKynT+oGg4PSJPG+m+w7co9O0k9ck2hj1wTc2brkO+CJCeJQOgsv8uS/RBiN23S3QfxQ1eNoXN8nSpfMDpCJzk4ywV7j6T2qVK1uiSheyHreKs6I4+sHPTED3YpazFraDN8dCMPBCkf42XagkLbGWt4Vqmj9zeLWWyzUo3ZWbqp0tL5xjAo09hKE7W8IM1BYQi+w7BCbzD0qRhB/WMeU+QLEVfksZiVZ1Ehpi0RQRbVSye+bpZ7QL0ygBiMQjS8j+D7meHeZ/GpZ/UMbYxZ11/6lsjBdxyoeorqja0/cxmzAKLmim2zDFnvSNUeBLSwpPr8ZPq4wF2LLxr6cQtnB3+H2AljOVskJx9VdMCFuAylM9aVGCBDGFe0aH7qx3wC/D8dyGhjMQOldnz4lsp5i63eN2DW67exXqWY4gZttQ6RTJym22aiVttR4D/ldCOBDwTDIw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: OX8FHNxb5BGqRfnKXrN+/JVs8uhswGKAV+oARvStkrfmoiPfMqweFFSR5kB4IU3ovJJrxhZAB4a8kdeu+t4mGQ8jWbbQgfHrikji1YolqrV65IDwtLf/UIX1xrsjAVCM/Saf/qSlpgtgIq9nb3wFgL3rap2a60yW3BvL/N79wutTJcZfBCCWBqeD/Ky2vrc0T17z0yXqwiOctMP4w9KWgI0qj2cmQLd/2KSxlOGUOSa7w+lFbDW00Brl2qduEGrgAk9pTkLYnPQE9HlTU8cSkpCwV+XwvkFSJeYMA+tNNiN29zSzt7rGioXq0KzKeCZeT1bm51P5xkxfAEuNTq4lZye7m/sZSyN+BNl4RlMgTQHOFp+7aqnlHHchKmSbk4o3+0UqdV+y6B/aEG9NEEM5+0ZmCoqyvNBUK+uSROrermfnI5YgPK2Ob5ZRMtsqq7BZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:40:16.9890 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ecf729b0-a41e-41f3-a3e3-08df55525288
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9065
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
 drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c b/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
index 73c60d928fa85..ed2928b26a0ed 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v7_1.c
@@ -860,6 +860,7 @@ static int sdma_v7_1_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v12_1_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_queuen_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_SDMA_QUEUE0_RB_CNTL__RB_SIZE__SHIFT |
@@ -878,8 +879,9 @@ static int sdma_v7_1_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_queuen_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_queuen_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_queuen_ib_cntl = RREG32_SOC15_IP(GC, sdma_v7_1_get_reg_offset(adev, 0,
-							regSDMA0_SDMA_QUEUE0_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_SDMA_QUEUE0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_SDMA_QUEUE0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_queuen_ib_cntl = tmp;
 
 	m->sdmax_queuen_doorbell_offset =
 		prop->doorbell_index << SDMA0_SDMA_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

