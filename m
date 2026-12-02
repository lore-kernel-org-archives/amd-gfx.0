Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7D6606A339
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 16:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gf2HzKPz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6088B112389;
	Wed,  2 Dec 2026 16:02:33 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011040.outbound.protection.outlook.com [52.101.57.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0B0C112197
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 16:02:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yPXSL/7FtpBeQU5ANLM/mHg+aQjL4oBYeDJuChp5zAWciKcqtsmDtBtfSgEWxNO2RWz743RPSkhC0ub1NUmc1jdK7T2jzCmMxRFXzgEKhgVfViLRBD4CJ+0H108IBnbOpxHI8RSYGgCC5VoiuEBptsW1+l3IpkZNFfcEREAIA0KNXwle8XfgdtZN32nKxYEHL9i4LG2toO6Xt69whd2LqR4CWuFxCSiAuFn7IbeStykFJXxQUBvyxshd2aqiwH2fXCmkbetJHDgdmBgmFZFXFUGaeQ6xYLwYMnu+y08qux8R0PZUqDKysLSJpkc7P9h5PZ3C7KbfmZeiY3kihAvc/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rQJ4qqqL6mkAOwzaw0tFirYYOSis3OLQoLlFOidTf9Y=;
 b=OBZWH5E9pzJ04wsUOwx1e3ipiRyQQ9r9UBI/Z1vLkw6HX7VVetZmW/DPY3Erjj+ohgZvu9nY/gHBp1Q/Y/cxP62oB7bW4kZtOpkwqZESZwFgKHXXe+mySnYq3Gw56/adW526eF5j1YT3Py6BqDBd50KsXlfQQVuiBi0nK8BfYq8S1CFwRaDuugNIOWEOtTNiJcdhw7r6huW/iQyXLDV00S68iBweP+BKOE43Z9FnM4/Il+PNcgzQGpEC639pyiDw5RXF+eWE7E1zlumVJwp2Fey6kEu59gtyR2+sTBBglnSBndd3XOBj5Esk/uy9yFPohowtlvzOZ0wpzx/8zRyNYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rQJ4qqqL6mkAOwzaw0tFirYYOSis3OLQoLlFOidTf9Y=;
 b=gf2HzKPz22lmZQgavUvmA7QMScWARk1p/gUFMw7m6JkqK/a+IEn/QvV9yE160C3ZxqVGzqojhyJP1+dl1svr/yNl/EBc+qzv9NbzQyPdQmPm0NtL2yD4QNpfL0mDhsqEpWiBlhU9T+FJZIFpuvRJS4YCryyecyDvdo91kBZbHOA=
Received: from PH1PEPF000132F0.NAMP220.PROD.OUTLOOK.COM (2603:10b6:518:1::33)
 by SA1PR12MB5659.namprd12.prod.outlook.com (2603:10b6:806:236::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:02:21 +0000
Received: from PH1PEPF00062F24.namprd02.prod.outlook.com
 (2a01:111:f403:c95d::7) by PH1PEPF000132F0.outlook.office365.com
 (2603:1036:903:47::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 16:02:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F24.mail.protection.outlook.com (10.167.243.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 16:02:19 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 10:02:19 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 10:02:18 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 10:02:18 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/3] drm/amdgpu/gfx13: remove frame cntl
Date: Wed, 2 Dec 2026 11:01:55 -0500
Message-ID: <20261202160158.1103416-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F24:EE_|SA1PR12MB5659:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cd7ff7b-d846-4b23-babd-08df508da4cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: KK8SR8NocHtwOVlXt3Uehz5Rms1SU78ToLSSQ5ekcCuw4CL5vtYT1goE114z5s9Y8blo/833Skf/6iExyeTw9Xj8hSeTPiumB+gtYl+7aHvlb/NcMtqCtu8HV8o401QDlfvRpmR4th6NlAl+F6GOUn1oW5/HW6TE/b+Y9eXryT6qwcSVRfgNnXR3Dgpsu9L7VtGIlQFvGjblFgmduwpAt2LVlPRhBp47VNk6APChQK2TuZCxmvMCYsNhukKMX2IkeJCaHfMDGhvDT2FZfJKZXVahdZrHI3W0c3ogyoQoi5YdtMGSmpDQsmf86ujwZERU+SPuzOMDpyg2awpWuh8o/vVn57Up/Vhj+4D2xKYngQHx83NzDwvU0+iuMaUMhxKobDZuH7eA1TSUnsy3p9bgO+P2tlHa//V8aP6YQnYddtJbIt2kTgWUVNXdy3Dt4fCYqeRmwvRKGFbzEcmSg60GndsW3cRjwhBxQvIJyTNu65gFC8UEQNmqJQcyWm/hYQMPz5i/FCc4Mpnl1/RbPPoIuz6X9gGN001TsOiX9AoZU36tf/nyR2w0zJfXIWQSW1n2xnkXSNiJtxWu85ZHRLNqRTpM04g5NDU9/N4wY+2CLnSAPBXmlGTQ7gwU6AFAuWB6An+S2jA7hkB+THp1Gwqb4pYCEi8wQmM7iKcbT2zqOT/3MtT0tVZDMuptPVm+clbGatWYmFuNapfo1jvm7pX2wg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: G3W7zaT/qLtVxmn8W0Pr+d6rQLOgnUibRDPFlV+4AfXy1cXJ1ZRyHWUDqsf4DQneVXUvTE45jf66Sj3gHcvhuu4y131IFbehRVZk4ldMm7VFImeNaUr3bgOCIApl41goDzZlzTe8z9UVOdg/I4J1YjHN4XGy4ZktWsW7I5pj2JCaZwqRYbqHZ3nnZLF6izSl5qJ8hnsQdnSwWDJyffp4Ae/wdZ6IxVWZmQi5x3+XIni/VbdmgLs43x/1SM0f6Y7OiZbnkJeieqzLmC/977/gc0DJ9QnfjGisxKcTQAS55FkAcL8c6UC/hIcrrC072AY2ljPaYOAMpFYwRgTUcK5pc/dV/PomYZVbdkXHrlThCgNSRnf4g0xl2/W1Q0xJhTjyM5PJf3qC1wTfcWlA37A97EcfmbmElOIhsM5A0HDSk1Xha5N17Ni0z8qAdWiT8qHn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:02:19.4738 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cd7ff7b-d846-4b23-babd-08df508da4cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F24.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5659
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

Remove emit_frame_cntl function for gfx v13.  TMZ is
only supported via secure queues, not via frames.

v2: drop secure supported flag as well

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index c06fa6b9b2991..2d231a24c5c54 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -268,7 +268,6 @@ static void gfx_v13_0_select_se_sh(struct amdgpu_device *adev, u32 se_num,
 				   u32 sh_num, u32 instance, int xcc_id);
 static u32 gfx_v13_0_get_wgp_active_bitmap_per_sh(struct amdgpu_device *adev);
 
-static void gfx_v13_0_ring_emit_frame_cntl(struct amdgpu_ring *ring, bool start, bool secure);
 static void gfx_v13_0_ring_emit_wreg(struct amdgpu_ring *ring, uint32_t reg,
 				     uint32_t val);
 static int gfx_v13_0_wait_for_rlc_autoload_complete(struct amdgpu_device *adev);
@@ -4650,16 +4649,6 @@ static int gfx_v13_0_ring_preempt_ib(struct amdgpu_ring *ring)
 	return r;
 }
 
-static void gfx_v13_0_ring_emit_frame_cntl(struct amdgpu_ring *ring,
-					   bool start,
-					   bool secure)
-{
-	uint32_t v = secure ? FRAME_TMZ : 0;
-
-	amdgpu_ring_write(ring, PACKET3(PACKET3_FRAME_CONTROL, 0));
-	amdgpu_ring_write(ring, v | FRAME_CMD(start ? 0 : 1));
-}
-
 static void gfx_v13_0_ring_emit_rreg(struct amdgpu_ring *ring, uint32_t reg,
 				     uint32_t reg_val_offs)
 {
@@ -5504,7 +5493,6 @@ static const struct amdgpu_ring_funcs gfx_v13_0_ring_funcs_gfx = {
 	.align_mask = 0xff,
 	.nop = PACKET3(PACKET3_NOP, 0x3FFF),
 	.support_64bit_ptrs = true,
-	.secure_submission_supported = true,
 	.get_rptr = gfx_v13_0_ring_get_rptr_gfx,
 	.get_wptr = gfx_v13_0_ring_get_wptr_gfx,
 	.set_wptr = gfx_v13_0_ring_set_wptr_gfx,
@@ -5538,7 +5526,6 @@ static const struct amdgpu_ring_funcs gfx_v13_0_ring_funcs_gfx = {
 	.emit_cntxcntl = gfx_v13_0_ring_emit_cntxcntl,
 	.init_cond_exec = gfx_v13_0_ring_emit_init_cond_exec,
 	.preempt_ib = gfx_v13_0_ring_preempt_ib,
-	.emit_frame_cntl = gfx_v13_0_ring_emit_frame_cntl,
 	.emit_wreg = gfx_v13_0_ring_emit_wreg,
 	.emit_reg_wait = gfx_v13_0_ring_emit_reg_wait,
 	.emit_reg_write_reg_wait = gfx_v13_0_ring_emit_reg_write_reg_wait,
-- 
2.56.1

