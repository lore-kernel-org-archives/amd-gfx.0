Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1475E606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uaa33RNr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9265910F7A5;
	Mon, 14 Dec 2026 16:10:23 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013044.outbound.protection.outlook.com
 [40.93.196.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF30C10F7A5
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:10:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sDqQUqjCPqlxBVqfs2iJeosAcLPhMwNkf1XHA3TVNaE0yujZ/h6+YDFJUwyA7pwBmaprP5OTo3G332I2gTI5Iu2bEEGYQ5QAaU+H5AOJQ2OBoXUiaBNqdSOTUoavXp3UMwxldhb4jrQyPgdd0WpIpSEDzTFLOSer10g93pCiN0dpFLtvHJva/OPgrZc5tGKkkcaivkR6KbTGygmRvrNKX7chaT7XH2h/OlsknjAA5ZJfnsjv7VfmTdnYZTFwOmFntEit+sZ5Vm0gxn18bUM602u2jwqDjOfwPSgus62Jr5DqWGT/TnDPsm3vCCs42pvSPvldsKe06ScXKFFVHeu3rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qAxBmZJPMQVLetPmT74vL5eXr1Ts2/B9UpqlNqSPUVs=;
 b=bdvVR4N3TpSejDQhR5ODlwv1TWNQkUwKjH439ewBT2jpqyCX4iKnkBwOgbbZEFyl+R36U8AyhE2mQEFaSSLkc2uF7JitMCbl9+0g0dj4lf09qvhkvkkPEPxMsBvgDIignliJ6wzVzbmml14OkG0xmWQXFF1aRwJTt1EohtCAYUQ1CMvvEcnDMZgk6b7cgZjrAvCzzIv15XqO9CVj1bsomy3k0KaIp6Dg3fcb6+F8fHwMu3MeSGFaUnVshywXFuN05XLmDHItfh/vQ+cEROqvPhVk1wAz2FxEc8Uv8Ki3Ph6zxyElHJx5hXTJiJ2/hE7l2IczU1pmD/S2jdDUmhi4OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qAxBmZJPMQVLetPmT74vL5eXr1Ts2/B9UpqlNqSPUVs=;
 b=Uaa33RNr3lWF/tWZt+trKgHflHj2hddbhxsrsUgfXchgCoIHGR3pxPj2JQTHDMa7Tgei8ugcqO+Q5jtI06nTGLSMdRU6DZIn9KOJzWijd26SXkVQuwuxeR3gqQ12bgVlwO7U8jdWBZ1NLPrf9NMCsgNVJXlElTeqWCrq25+Bs0U=
Received: from PH8P220CA0047.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:2d9::19)
 by CH0PR12MB8580.namprd12.prod.outlook.com (2603:10b6:610:192::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 16:10:07 +0000
Received: from PH5PEPF0000002E.namprd04.prod.outlook.com
 (2603:10b6:510:2d9:cafe::92) by PH8P220CA0047.outlook.office365.com
 (2603:10b6:510:2d9::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 16:10:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH5PEPF0000002E.mail.protection.outlook.com (10.167.243.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:10:06 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:09:57 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 10:09:57 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 4/7] drm/amdgpu/sdma6: don't access registers in MQD setup
Date: Mon, 14 Dec 2026 11:09:46 -0500
Message-ID: <20261214160949.11959-4-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214160949.11959-1-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002E:EE_|CH0PR12MB8580:EE_
X-MS-Office365-Filtering-Correlation-Id: a6c6ca5a-90a9-41a5-e266-08df59fcb810
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|11063799006|56012099006|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 9OvEpBE5JT1Fx5B/MMBbTg4jVtT3VeuofEWXf0clhGLLp0VW5OojooRrBkXg2YXh7U3jFeY4vbH9ofa2tYuw3d3GG36dOer88kgNb3iUw+gb9CdteFmi2lcRxZMwwe4xMTIODnRP90P1rSgjfEwHNMewGieKAsJ70FEn6URqhrHaZ9OfS8bX2sdEHTiCGbIurNti0yzEtin7Y3diKGTV/ap+zt2NODW5Pq59u5tLtya0nGsA82Vz3wIgM4+XxIhihlZZ+M/jds1duGn2YJZ8kRaK3hByjgEFOZ27Q2gR02ZRYoyw/vOeOU2qHNnRdFOgelUBwoLI4Xx2HOy1yh/4QI2LPjrcMFzmcUO+IcFxlfgopXoRcW5GEELKyXP7gzYREnp5moA6N4GE/0cCIOQUAEHL4mez/16lYZUCdvrvNyyAoTRrgIyPIXidMP9tr2hSohmyqltXrCJzOjtXp+MP72AYEBCPM9FIWkG7MDsdZyC13tsh5iynbDjMbqVEt2kZhXmmmdl5iC94zy/8aaeaILUMzz0L6lGP51oH3mVR8Sqqd1B8A1J4auda8BuqzwObSPvkqUQVgl2wUFsa0yODvdoyIadK7rYvoHeaZECy06v26m6b8ustHGD/Tr6IPfNhqcl+IwdfWtIEGRQ1amKfhq1nBIdZk5vzhkxxEvgZ5oH4h8eLk/D8syPAOx+KwGgPT9csSERfzYQ9NzqivpS9cA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Wnj30nI9RO9aN5wPnGDltv4JjEssf4wUZc08NI0niHoJO7+PFLphKjRAH5IJMNBIQyil+x5UoL/woitLjcgXaq3REp5gfsb4mgFGx4pRt55mnth9UpsOaMbuAnEJWy9tA8ErVDc6AEc7pq8cSEEpw5PFEEWteB1cPqjhjOuyZQeD+dOGHH8SevyO4X1bCbpT/5hfodmP7V3y4QYIUuxiDjrea0EGS2lk8z613nMjSuf/Q20gc+Qc+8u6GSkxhfDmP6Hu+RffxNYCdHxLt+NsHoWT3O1EVSaLc0WwI9DtwyqPIPgv6ICJFbu0sWrQhjsS+92me5dAZQXKXZ/JH3rMsMTEJooBfVidwaPgPYnBoY3w9vhIRdmg6I286baeSQQ44mACgZyLEuCQfHSronArT5+1u0p2yajtGc6mfhAbbAzgh7dlT+mNLQXvxSHCjbQG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:10:06.3518 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6c6ca5a-90a9-41a5-e266-08df59fcb810
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8580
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

