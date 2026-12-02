Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1A8606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3LTPXjJ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12D0A1124ED;
	Wed,  2 Dec 2026 16:03:46 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013029.outbound.protection.outlook.com
 [40.93.201.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DCCB1124ED
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 16:03:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9zoPxoMkMhZGCS8pVKBTujSdkz+sCpYiVAd/7sQtqsr3cj4w7Dz4u8k1zg710FW/4dROWqwJtcLuOcAnG7Xk3S7FUyNVaCGkrNGo8lSgaOn5NLVAGOTJu/f5229RcLTv7BBc4jcU7tYsfaSHtMGwthVcYlWvmRvneDmay9SuFR2wL6VfF/4e8idMAQi3WrJmwebHrnXlEI7UQkBhFDHwhwcqcP5gMw6bz/Y8ir6ypsYuJb0ovFmGDJP90I0GJI2Tqp/8Z43ty8euvOxSDkzsVQP8B7zfo28bt0PDmjTyXO2EbtbClyBAlL91KcNaXlQjpBsgNP6ZSUZ7EgT+JpykQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wHKFm9rA7ffYhY9yn14AIOH5XLpfTduqkYbyLAmTd/g=;
 b=dV89e3fqkbZXSIhVLrUB54unCzKFW/N2jkmbRY4Wbcj91jV8XDIbV4Vz3Fce5z7445CteWM0ntAOlTVR3X+CV5r1U8cagaokZrUEf7+DuATqj0bQX5+pUFxJ9gEyQSgWoX4AEHJ2/7w1o9Z9mRFTxb7odEbvUvxgjIs/ZslzQi9GUFn0ts8YpXkMmsykkGR8oThX7H6NBNTPQq44aSocGCCTmbgvsZlsTA48bbmeROP+2HKLBMJQNR3d/i6m3OArmF5XckOfsSE3YD2Xe07CFd5IIL8PfsjknlBMWrHovRUpEEVGxQ4XPJA7eu61nxtvHCyJTpt7YmsimI6HSsPFFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wHKFm9rA7ffYhY9yn14AIOH5XLpfTduqkYbyLAmTd/g=;
 b=3LTPXjJ1U1xCqaZ1jPcocZcGSMcEkRz85pE46Wda5+++qhRi74QQeJ7tROXMLhTyzDHFtSjZtPsC+/ePCSGKL+YcXXbHBYsZJ9Meu1IU2H5n0cncgXOxrPB6MVGvuw+t7Fs9ht0D89wG9M+QtjJud1BB3kjqH1ZJV3u/y7widnY=
Received: from PH5P220CA0005.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::15)
 by SJ2PR12MB7845.namprd12.prod.outlook.com (2603:10b6:a03:4ce::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:02:24 +0000
Received: from PH1PEPF00062F27.namprd02.prod.outlook.com
 (2603:10b6:510:34a:cafe::2b) by PH5P220CA0005.outlook.office365.com
 (2603:10b6:510:34a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 16:02:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F27.mail.protection.outlook.com (10.167.243.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 16:02:19 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 10:02:19 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 10:02:19 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 10:02:19 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/3] drm/amdgpu/gfx11: no need to emit frame cntl on rs64
Date: Wed, 2 Dec 2026 11:01:56 -0500
Message-ID: <20261202160158.1103416-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202160158.1103416-1-alexander.deucher@amd.com>
References: <20261202160158.1103416-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F27:EE_|SJ2PR12MB7845:EE_
X-MS-Office365-Filtering-Correlation-Id: f82655bf-d412-4dc4-00e0-08df508da4f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: E6bPhNAzAqap+psxuD5mG7IsQRULYspvNBkxKCk4VNaSX5nn38cmZ7H66tumsj77r3v3AtWnXTo8E3svMVtggPYFZv47mnIN6fwtUVXYOcTU05qplsOR00JIXiZYmdej32IvVyVLzN3gmH8bxag3EtUp4KL53XqFxHkT/g0XQa0yZ2k6Rc/668oj+LHgRB/qWVA3DGd3YsVt3Iz2xg+vdrtRCYJBG1LJDJnsqEsEUqkrD8gaM1ZYw5j8BgJy77WqX5O7IfvxcC7Gib15Zoz6S7eKWxWD45tNOT6rqyZTarTkmj7jnMfp2MGJa6N5Vog1N1t7dMv0NMbsHprbu2QWfqWAIGUnp8MrOrsaksk6+fKZN12INWjdefl3rfjbJGluYvWLUetOEFG4ZbR3d/2OML1JHAcUtNwCVP7YRtSoAVvv/XGoU29I+1GZI9A35kiZk0H+m2wpbvWoCPRBAOVmC5ce0TeyVZpqoEfrGuZjdhhadS4E56fHPUv5VdQaAbgAqoezUYJouKXgKpHWUqiLEquFDWYcD+SEKjNIlKSA6mmIeHypicPBu72lCJM47EnVWU4uiyJ/zqPb7kB27Yn0gRcBE+gPYYeP2pg0HgqkzEF6yDLq0ulflW/evmllNieXrgG0c580DbDDew86XeN7GzfbFNZDVS2R05wwJabPxLwQGG7pYmCTDTlNHI92NkQCwIUAr8dyWLDp9lU5GTYxHA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tbSpSksfOPYqthFN76hyYiaaYHyf2pol9ExoRJK9aHgpVfoo5LvuHKEjnREoP0VfFXyw5lSoEBHDRuWGTSWkudSXy4F3+qmuroKMDVQtYFW/lBlC/kxbcy5ZbajdL0UgwG8rrpAaLP7gI1l/p7yibsn1SI3dclNbehVQ2tHIt0p9WwWe41qY9QGYnzdBueVbQmZ6Cb+lw1yquJt8wl0l4Tm2mmNGNXJ473EpA5P2DSFNvgw8RiwX0eqYtFR88CJUf9zExQ+q9vLkihFhNtxpU2Jz6N9hIqW255RpI1c9AXyzk0qm/WiK7J3hw82n117ZQh5K97NMuUKJfAOL1Axm/H9HQwkxT5ma72TdWTxgPOLSExjfGe8C3XJig6oHI63SZ4UDXzQYB1OAPOtJheW83gT+Vx2oOSUYlOS7Qr+RXQw3OAV/3LhpItSC5Mdjs52e
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:02:19.7245 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f82655bf-d412-4dc4-00e0-08df508da4f5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F27.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7845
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TMZ is only supported via secure queues on RS64, not via frames
so no need to emit frame control when RS64 is enabled.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index ab55789b51059..cc605ce2874a2 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -6299,6 +6299,9 @@ static void gfx_v11_0_ring_emit_frame_cntl(struct amdgpu_ring *ring, bool start,
 {
 	uint32_t v = secure ? FRAME_TMZ : 0;
 
+	if (ring->adev->gfx.rs64_enable)
+		return;
+
 	amdgpu_ring_write(ring, PACKET3(PACKET3_FRAME_CONTROL, 0));
 	amdgpu_ring_write(ring, v | FRAME_CMD(start ? 0 : 1));
 }
-- 
2.56.1

