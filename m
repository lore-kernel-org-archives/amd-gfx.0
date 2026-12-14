Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4710C606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FAqpl1uI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1C2210F79F;
	Mon, 14 Dec 2026 16:10:11 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011012.outbound.protection.outlook.com [40.107.208.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3B1D10F797
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:10:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f1sGvnN6sQiuRjaL/0XdNYbUDGw5PNx8aJ9ZZyV1awBKbcnV+BldbPJdsyt1L9kHv1Uc1JxJHpxtlkpqSD8SdzczTPH6xTcaek1pmg3R3U47x8DIZaa/TXV5MTI5BokI00F51YHMiv/9GmMU4mNDaIGLD3MmTvQeVSRB6+x+dyzrSjLHQEoWoGJbgNF9/GWrnP3w3ToAeMJNpg0HcE6j+xXIYKASF6zAFFAzzYlBQN8D16K1RwCYBaWr+rCizbnIUdFrEGQnSegdJLPxxwBp32k6yQMhzmuPKLlM7vF9XyQNnmNNCWey7K+XWpK+/bv2gXTlqQg/s/Hrsu/aSSfkHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e8/j2cLQSPR5KBA583jZeAoTd+ajceW1QmXdzkg9zQI=;
 b=dnyUkTZU/bUXHapSEorDFJAdYGgSEJ2FaHTh1RBdJWM3Ly3fPuTs1j66cIRMKbdpJlLT5cFDju9OVQhyTHCbQ8gdLqfbMC7PhKnOz9ahbpq0qYajHc2yMXj1k+FufmeA9TP5T94nXQlu1MYHAF3POCwNqVKSz+hYwU5zoPH5v833XsiTqAZclRSdBh3nUMG7G6OLCg0foakI+186rY5YZ02DW1q4oU+hSonpCcpsisSPwStDaMluEPhMC+Fx5npkFq952Kdxg4qItsjFf/U8MNuVbjIZrRuScZuMZ5GsvFc2gVRCd8ROdQ9eYuvEyiR8qCOaGfwL+0p4zHwPOVjhXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e8/j2cLQSPR5KBA583jZeAoTd+ajceW1QmXdzkg9zQI=;
 b=FAqpl1uIT0Xgiw4shLZA9N5dlEW6NM5NqQ6hrAYzggHG/ozgIpnzbLvDGncCdu++bsloqLP4LUKDx88dDpp7Mgh6CaWg7BTH1H7c7Nts4FsiIyWFyal5R/v73/k4/NAW15hmC0avPCI2YYsUCRo+VJDaCDBPyLWNELBrUaSLo8Y=
Received: from BY5PR03CA0025.namprd03.prod.outlook.com (2603:10b6:a03:1e0::35)
 by BN7PPFA42F4F89B.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6dd) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 16:09:58 +0000
Received: from PH5PEPF0000002F.namprd04.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::a9) by BY5PR03CA0025.outlook.office365.com
 (2603:10b6:a03:1e0::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:09:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH5PEPF0000002F.mail.protection.outlook.com (10.167.243.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:09:57 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:09:56 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 10:09:56 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/7] drm/amdgpu/sdma5: don't access registers in MQD setup
Date: Mon, 14 Dec 2026 11:09:44 -0500
Message-ID: <20261214160949.11959-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214160949.11959-1-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002F:EE_|BN7PPFA42F4F89B:EE_
X-MS-Office365-Filtering-Correlation-Id: 4be8fc90-07a6-488c-acd7-08df59fcb2aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261026121527099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: JrnV/pN+mDCtKOY0OJRUD4s+JqfAFgZPK1HJPKKEqrQx5OxxJW09zQ+3nz+odE/cqO5liDEgSgPeN+9tyLjUmvRTS/ESOgu+9aL+CSq2qsXbE764i3YEx6n0JXts4CTbcxj4fyEwvLlDfAkTX0inioGJlaenBVjJ3MIaawTuL0wSW2g24e5dvnhucSSDwhfYU9I2rTUvnp4ocam2cgKZlXI9CE27loB7cCHJF5rymkGDvSs/BrktTLsslniGJ0VJQVST6n/ofObgvo72n4h4pUyDaxX5FFXviEN0Cumlc7mzYBWPyTE0fMcF6v8nDOCbfkouHonf/jBynC5uGDY3tGYcBbZY3qBGbIYrEmvcW9rst4XZVy8OdAnMW2CFsLqZmEiZITZpsUNEDhCknVsI48hGzm1TBCcXMGTl1YIKRja6NLyTZtRTCzH3/KRJFlDIfHX2MmnxLtkRXW06m/4pATcxi4cTVVEhff17MAqIYo3eFDPjdw+NUj7md4+o/zAPe7MxZM/6IOWu9rE/1WfieIRPGif5dKCBikkhY5CkytSjMJEikppYM/SnSqvw85tQybR5TMx5Oecjp+ViXp5+yJ1oiVq3X/0xsGMRXpim2uQUTQQ87hnfKjcm+nf0CSqwrX2dP/ciej8s3Om5+oEHK2wIGUrA7oSmhXgrqg9/MMUYGG1Alk4Dx5pyqH714wWwSxXME6PJaviG/VlMSduiCA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261026121527099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Km/wq91Rx4ylO0RXAbk6kblJlgcQJoLhmk6uHCnQinHdH5dRlNLQhePwUYpC9Hw5eFgHIlf3A1kIgTJ2dXaq+MIRVhiVrJ8L2AIpwDEsFj+4YACaWB6hpF2jm8/LUe9+1tOo7QLwww4dD/H51DBQCAY9llEl9Wo8hXS9OHDnnmhZeNlpjI/SwFLxzhQHEHAD8ADMunvN4ersfGTHoW9Qz3FdrXSZvqjQCk/2xnvB/PnNOCfnkBf2QMSs8TSfoqsc0H2peM3mP+3cC1hYBCdP/YoG3l35rcxrxS5YY+cBTnK4ebSYy0ZSMdbka1wT4eJEZmd9m448wDrBQEzU1wa/q2mqA+4l8kramUPidQpFs/K+jk/TzUsHrRrnu/dPIwCw8hN289ztvF3hTlAL7BnL7akwMeRtBjleGIquExvUuXG3OD1BZRN0IrewHkI7kMFc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:09:57.2940 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4be8fc90-07a6-488c-acd7-08df59fcb2aa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFA42F4F89B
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

No need to read the register state from the hardware, just
program the settings explicitly.  This could also cause
problems when gfx is powered off.

v2: address comments.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
index 1a1427d2dd20e..1091768de8c7c 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v5_0.c
@@ -932,6 +932,7 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v10_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_rlcx_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_RLC0_RB_CNTL__RB_SIZE__SHIFT |
@@ -942,8 +943,10 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_base = lower_32_bits(prop->hqd_base_gpu_addr >> 8);
 	m->sdmax_rlcx_rb_base_hi = upper_32_bits(prop->hqd_base_gpu_addr >> 8);
 
-	m->sdmax_rlcx_rb_wptr_poll_cntl = RREG32(sdma_v5_0_get_reg_offset(adev, 0,
-						  mmSDMA0_GFX_RB_WPTR_POLL_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, FREQUENCY, 0x300);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_RB_WPTR_POLL_CNTL, IDLE_POLL_COUNT, 0x40);
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_RB_WPTR_POLL_CNTL, F32_POLL_ENABLE, 1);
+	m->sdmax_rlcx_rb_wptr_poll_cntl = tmp;
 
 	wb_gpu_addr = prop->wptr_gpu_addr;
 	m->sdmax_rlcx_rb_wptr_poll_addr_lo = lower_32_bits(wb_gpu_addr);
@@ -953,8 +956,9 @@ static int sdma_v5_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_rlcx_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_rlcx_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_rlcx_ib_cntl = RREG32(sdma_v5_0_get_reg_offset(adev, 0,
-							mmSDMA0_GFX_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_RLC0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_RLC0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_rlcx_ib_cntl = tmp;
 
 	m->sdmax_rlcx_doorbell_offset =
 		prop->doorbell_index << SDMA0_RLC0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

