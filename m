Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92227606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 17:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mSpa38ey
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDF8A10E7A7;
	Tue,  8 Dec 2026 17:40:31 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012031.outbound.protection.outlook.com [52.101.48.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD22910E7A7
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 17:40:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sykBTf+i3GVQWHKWxkucPoXLExGfsCaenU1KdwkL2SiDuUeqb7c0LVBBwe1cVfT7gy1Aruz3gtCx69INK3z3AU+T1ufK91MLfwJUR/f5QiuS0v/qt98vr6U942QZ7yu+iVC8639IAN9XXmH+Wf/KwH4KTIPLXO9iXY/Y3ak+fa3J8Rbir9vP84ihQMiUMRjL9qoQX5FpL/Qyx1sgNFaJNhK/KRdPzyDnZ+ytTAp/kM4HkFmZtFKm28vUCLGW5UrRsRLwpHknSC+5WGx+b9JFoli9fMvruDyWX9VdH3vS7jrFRa1iXJxByIYeTlB0xZtxFVo9M4YVW9cqiX9mPVVO/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qwAXsgsufXaXRNoLUPTecSYp+tK9gl+aRpZLaQrCIuQ=;
 b=gVUhueRv3YFFh0RItiDCBc1ZHdAHp/S7WyAMjOhK+sSdrunTh9JM6u22zdCWyTRQONgKkizboj2bi4qQ2xXe2Z/cS14MhFLsruCQBTYGrU0wlzodcNJFDQSpGyEl6lukqdbfXYG8dRth2+lbvOOUkEJtWxncdu7i28OHeq/YppqEm0cnNI7A+Nft0/JV88HdbmR0BN8Jj8g9OvRsdKfuwzwxuIJU7fjkyH8q5WxYkqL7sE3LmnD70KBYmLSjNRQmD89X6OI2SZkBBu1HCtUxr0QfK0Pf7qELSnv89EvmXxv3EyKf+ZvurQjE9qAKApVE/vy7n2yBbffLw2TIP4vNDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qwAXsgsufXaXRNoLUPTecSYp+tK9gl+aRpZLaQrCIuQ=;
 b=mSpa38eykzWuJGxlHPjGD3hdZlqu1Kx9kmqbYq5w6q9+bL+EmYJMU6I+JrzJ7eesq0Pctsb5gnJ5WkfwRBor9hTrFl6XKt+iCwS64WUNWlHsTb2EydgIqOy/HG/a2LmdevHr35SlYH0iZ20PAkI/8Dtsn4z15jLYq+VF2k2nUao=
Received: from BN9PR03CA0858.namprd03.prod.outlook.com (2603:10b6:408:13d::23)
 by SJ2PR12MB9243.namprd12.prod.outlook.com (2603:10b6:a03:578::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:40:20 +0000
Received: from BL4PEPF000003F4.namprd04.prod.outlook.com
 (2603:10b6:408:13d:cafe::35) by BN9PR03CA0858.outlook.office365.com
 (2603:10b6:408:13d::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:40:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BL4PEPF000003F4.mail.protection.outlook.com (10.167.249.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:40:20 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 11:40:14 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 11:40:14 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7/7] drm/amdgpu/sdma8: don't access registers in MQD setup
Date: Tue, 8 Dec 2026 12:40:02 -0500
Message-ID: <20261208174002.1861453-7-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208174002.1861453-1-alexander.deucher@amd.com>
References: <20261208174002.1861453-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F4:EE_|SJ2PR12MB9243:EE_
X-MS-Office365-Filtering-Correlation-Id: 16268fb4-496d-47b2-c275-08df5552547d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|11063799006|18002099003|22082099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: +ExyBmBX1UYABr5EDvvU0s0INp957x535HeL1JM0LLvc4kzTX9VenHLcLP+XS7bXDv/q2XalNfRq6gz0Y1W120pJoMKYu9Xen8j1NyWGRYUu/hYUUE7ryNl5LqbSKJMZmilOVixTUfLyomF/i4m9PBzQxWIKTSCs35ZjFGzgBr5wMYT/pxS0mc+k+038hIfCJjWRVXHs5r1mfud/buP4po1lO4KnccyfjBoeVEkalPlN10Mjio6z4neKbpde/UZlrRe4/BLsTRmt4VfuaWmJOH0O9KFkuyI7rTcr/1FuPwYDK1rniJ/sPk59Z9e2zMaPh4T+dlBWikSgYyyGaVOryoPU8Db4ZSHpIEuHadNVPjLcNh7Kq5/C7b0SGYs80dXio+OjWXPQmFeUYu4znp8fwkS9y8+grkHiQVVBJPiQeinywNT/ON2tgSyLYRimR1uWQr2d8IqtEc3RnnePJ8H4FhvC7LQWuCs6Dl38NzDLCevvuQwHLtuwOVsxJ2usE7yfpzs9qVBfKD7jAK+fuXN/8lZpL3dD8cDM4kM7s5FUJXrYu23lGxNCP6/z1PfWkEp4SWvgJsTuVm1h4ncH4fLAONL8JlOs22mXypE3y+8nPwi+yXb8PzzcfSgc7HcVCu5XxO9KJMmKn1WxKUCijbUR9c5bPQn5Rsgt9+iAO6DOvaashqnh1A9bT7qEhvGWZbBWZDms931G6I2OdOdjwCcViQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(11063799006)(18002099003)(22082099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +H2/hqo9/nPo+qG0V9+JPSospW9LQ6mhskCGX5cH9SxcPHX+JBDGmdJs1rMKqmdQjM5xLwldWjR3L5cDVIIt+/2jZOaeo5q773sX8omwR3wYwZZ4qDc65/APb7HzS2bDXrdQhjUTCbTxCXx6os1XctCJN0iswU5aci5zwWaz2FR1iurx6TO/+yRDSStOoHkUzoq6Zp3wqAbTx7DHBWSJdog++AFf/+ysBYEX6/yw84fpcPPED4BdrWZHnZz5YXsr6L50pGe/6ha2D8MEHgdz1cb6RdNMxnGyz1YJxcwa9l0+vt2t4xs99rcuLIv3wn/yjWLmupjD3FhRW0CA3ZAvPHS+/xSUKWJmFRXov2Yjj3lElYXPaRXVA+qtK2i33JVGKMlvPPS7bho6+70a9fEra+zCyFTsEWdU0TrOyXQdQpW9befJYB3ShNhiE0wjIJQ4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:40:20.2663 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16268fb4-496d-47b2-c275-08df5552547d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003F4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9243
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
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
index c510dcab7add4..cd649d77a17d0 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
@@ -877,6 +877,7 @@ static int sdma_v8_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 {
 	struct v13_sdma_mqd *m = mqd;
 	uint64_t wb_gpu_addr;
+	u32 tmp;
 
 	m->sdmax_queuen_rb_cntl =
 		order_base_2(prop->queue_size / 4) << SDMA0_SDMA_QUEUE0_RB_CNTL__RB_SIZE__SHIFT |
@@ -895,8 +896,9 @@ static int sdma_v8_0_mqd_init(struct amdgpu_device *adev, void *mqd,
 	m->sdmax_queuen_rb_rptr_addr_lo = lower_32_bits(wb_gpu_addr);
 	m->sdmax_queuen_rb_rptr_addr_hi = upper_32_bits(wb_gpu_addr);
 
-	m->sdmax_queuen_ib_cntl = RREG32_SOC15_IP(GC, sdma_v8_0_get_reg_offset(adev, 0,
-							regSDMA0_SDMA_QUEUE0_IB_CNTL));
+	tmp = REG_SET_FIELD(0, SDMA0_SDMA_QUEUE0_IB_CNTL, IB_ENABLE, 1);
+	tmp = REG_SET_FIELD(tmp, SDMA0_SDMA_QUEUE0_IB_CNTL, SWITCH_INSIDE_IB, 1);
+	m->sdmax_queuen_ib_cntl = tmp;
 
 	m->sdmax_queuen_doorbell_offset =
 		prop->doorbell_index << SDMA0_SDMA_QUEUE0_DOORBELL_OFFSET__OFFSET__SHIFT;
-- 
2.56.1

