Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EACD606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pl2ARVi7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEB7310F7CE;
	Mon, 14 Dec 2026 16:10:17 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012059.outbound.protection.outlook.com [52.101.48.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D63910F798
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:10:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hbTb38amRJG/36zlBpk+7+m9rZiU4CFwhLbQZdK88RzTr2JBXp4/SBEZla2wMS2FwD0XABlfw5rGcZycnkqg4W5aOAEu/yMAXbE+KoCRD92y9BMkSsOC5/7Tor+BSo6vb2+nD/N/Gsa49VxQeImWf+onV9/GZmu1vxprGhE/G2Q0SDs+exufN1JCuGVBhCbwo7rIuMnzMMXppiKxLX58X+NjW2g9mlO1YMs8qrSw2Kv5/QEzbCCTpJ+o8ZNoJWLqmkMSc0X0SmXcE17mOuzAFG6r/bHEM7/9xYSp0NgVJeEtJFdJBkj5H1IZureB9KbVX2GsqsiYXv59Pgn2gKTNMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HSzKVaAm8vihIRUIVHTt2ojglaCIB9ijjGphmpUavas=;
 b=BNqYjQHdW1u0zfhluHvFY1KOmgj4e9/J1D06voPcraTS9d3X9x3rUbMxylX0epAIRovHUtxt1RF8TTseBBID90siQK/xfHNC1dqaMviotJuXbFDHoa7XTR0bhEzkoQo2ZgZ1tbyupIOziTC8T8j/JMAEm8hpBRGJPOPojT1O7+EDxlS/3veS4PwQu3g6/hG5Av59NIUjk/71mR1ItlfR2Y3KnC+rj26RId7/z+88xm00zpa0Z8tjn5Sj4WxOFxfVWDxojPs4cN1YRHbus4g/m8ViZEn8UA1W3UOJAi2R/GvlEpTjfA2cG9UrLl39MyD59KbQPtehoMDR/JU8QTAPGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HSzKVaAm8vihIRUIVHTt2ojglaCIB9ijjGphmpUavas=;
 b=pl2ARVi7FCYR1GGq6Fzn6fblK8Sh9/8whRH8wLw90VoQmqOwyQHLxpIdNO6rdBbsxJZzovpg7mZNVSe+Yj+z5iTJm/p1agNz9SJb1f0BC3ebRA1ewvYXatvAYCt2e56QQREjX6OLL63861vTybZ+OE64d50OsRfc3CvLgZphJPA=
Received: from BY5PR03CA0026.namprd03.prod.outlook.com (2603:10b6:a03:1e0::36)
 by DS3PR12MB964154.namprd12.prod.outlook.com (2603:10b6:8:438::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 16:10:08 +0000
Received: from PH5PEPF0000002F.namprd04.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::33) by BY5PR03CA0026.outlook.office365.com
 (2603:10b6:a03:1e0::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 16:10:08 +0000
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
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:10:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:09:58 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 10:09:58 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7/7] drm/amdgpu/sdma8: don't access registers in MQD setup
Date: Mon, 14 Dec 2026 11:09:49 -0500
Message-ID: <20261214160949.11959-7-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214160949.11959-1-alexander.deucher@amd.com>
References: <20261214160949.11959-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002F:EE_|DS3PR12MB964154:EE_
X-MS-Office365-Filtering-Correlation-Id: c1db09f1-d902-49b3-dfda-08df59fcb949
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 3yHly/F17ILSZLhx3OWv38n4W1HKccMPf+nbaBTUuGxUILysWb3DfDLZVOlMchq+rmNANd0unEjTeuJPnwd3qZ01+LQy5B0bsyimwRkoYJ5M1EnHZ5/7oF7e8ZQg6zTi720JDRvZ/j/Jn9ZHYqeVC64zg+7fFkwaX/TaAOhKDTGlrJ1dbyN9JLcaYBcAJIrRlLb+2s5ebMZUAJrgUeqN78InFyLsJpBtxUyO9Bg/7UDvlWP/CWpjw8AfxDwfWUYV0DH6fqV+naImqJb0vL23T4vrdhEQcHulan+sVDMH8vxUCmrKQNdb7pSpQl4kGoWAme8MKGiwg4PwKrEBHWVH7q77ZJeAINcIEQt/g0AL0p2GgEJuECo5NvQrPekPuWqLLDMFLcMQ8sQTHwfqu0FyrtVbHTNXsfCbGfjCiLcdRd9P8vXXjnDyqfdX6cNXZrALJwKiV2dsRjO1bP92mI9nzJxd5NakIA2lrWh8Qx9oQe/PZslRQxaqC0suz0I9T6wBzaheuYlnaClXoeEM3ENiD5vNAjdCVQx0A0RdQsovHkPoI9EB/0ZYMU79AwcoanAgmTGvMpvsNCC+o+9ilqPRbJjvMUEk7KqSDjDuAjBtx1expnntYU8Yilb6pNAcZ0geQvkawzODKTJhIvSNjC+BnuFT/TApgiO4mb4p8ScOgvjDcgaEf5xO2evSlFyXfz/EPi42SBk2p8PMHcOXSgEA2A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XUswQFXlGpy3IA9UlhMJrQVQ4oHrgfmHU0ODn4BsGwYNiAc2SRbcGqBOSyq2dBtoEk+b7MqosB/IkQU+ZT6Z0bJglX4BGXbBn1ku8jAzoDSy6yeAF1XW3/qGRbkXcFckhVkwNVCPWFJIy7loddzjURYnCCGwlyhXVbS143n0rb2YvwSDECQ+cK5CO1VrYUk9lu7vtjmkgtkP6tEe7U2tgAH9LWRr0JdASzyHmvvu9RujEjmT+ZIyfWKyz5BHWCZePQK9t+fToVYEKP3sFmxaLlDupVOVkp+9g3VkNuOqpF0Y01/OPFrl/uaIxqeRJZCS5d/NF9Q1RXhQorqa0Huei6/kQZeOYW3mPQX3KG8bAs/kY/eQZZEEoqejXnTqmDC8fTq8DLnYxLKa77DilNYaGZ6CZ7x7URzRBBFcE+we4vZY+2SE8qgHD4S85jPLL4GL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:10:08.3990 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c1db09f1-d902-49b3-dfda-08df59fcb949
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB964154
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
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
index 0f273cc860ebb..2fa12c03fdd87 100644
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

