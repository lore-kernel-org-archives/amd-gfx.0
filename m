Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2607A606A33A
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lWj155Ov
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9A9910E538;
	Fri, 18 Dec 2026 18:27:39 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013047.outbound.protection.outlook.com
 [40.93.196.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 399A9113947
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:27:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CRf84PTxSTKdsGG2f55joKhwe1ItaY3FqMyhddjUA0IL4yu1VaNHO/a/C9DbolKFvwVHl2i2u3d2zuOKERY3B2rCo68JzJBtsXCTH2NE4QFBZZ4Sp3A7dn2u/rQMgb//qCaGRKNstN5o+BLSJ1uDsF6viDcuiSlgCBqrr6Tr6xqFAgygBUhrIwvb0NRhtSLFZXZKDmRv8pJTrJ+VbWfZp7YtkTbZpKrxO45kMC/fab8TqyxaZCC4p1F3gqKUcwvr54tqbv/Xd8Be3h8ls7McP7MYgR8W5CjvJ09N3jOWlgiLgnYBD4yAvXtRpMf4PNmCXaGjg+r5JVPOPfN8wNOiPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t+SbbvZhc86ul64ZEikY/EY8s9p4Gy/Lj6j46A93988=;
 b=U285gW8yCcxP5joht4ByFb6KJd+jQwD+F3MR90+zzvKI94uHsdqeBk4P3ByA6hmgC6L4USj+2xfg9aSALM4CiyESjEoLb2KA6XeP0CIGiq+xmTb2dU7tcOQ1cO/XliObQsUSPUt1Mvqew46ht3Jej4ad/e/xbTMPTCdzIjmJjftPHCTtkLAM42KCIz5hO/m8h8HJ0CHpftyPasNMCoJo3ux6hog/lAp58gX5x9W31E2bN6wQ7LaYtdC/Bgwa9jYE30QEVJdyaQPUO+nD7bXkhSoxANVZDsEuqvMO9bsOYnpT4y9SZhZ0DzeHHqzhQ/qSTtBq1Yn5y/9UeRfA3oYDnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t+SbbvZhc86ul64ZEikY/EY8s9p4Gy/Lj6j46A93988=;
 b=lWj155OvYd1SiisrQ5anNnSX1OJ5j9aTb5Th7a1qfoY/aiMfxMBaOnQ1gM14Wr5/d1+zne6bydjM0g+lruadYLhpuyDBi2vnkfvBjpeM23A7obwi9EtMfCmvqjsY5INOFT8pmMZu/F74bGUWu8mHKZS63vQ4YzkzLQH9Orayq8Y=
Received: from PH2PEPF0000385D.namprd17.prod.outlook.com (2603:10b6:518:1::6b)
 by SJ1PR12MB6266.namprd12.prod.outlook.com (2603:10b6:a03:457::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 18:27:28 +0000
Received: from SJ1PEPF000037B9.namprd05.prod.outlook.com
 (2a01:111:f403:c918::6) by PH2PEPF0000385D.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:27:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037B9.mail.protection.outlook.com (10.167.244.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:27:27 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:27:26 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:27:26 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Jack Xiao <Jack.Xiao@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 1/2] drm/amdgpu: support GFX13 queue recovery with user queues
Date: Fri, 18 Dec 2026 13:27:16 -0500
Message-ID: <20261218182717.1352001-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B9:EE_|SJ1PR12MB6266:EE_
X-MS-Office365-Filtering-Correlation-Id: 85b534e9-b8e8-4563-34f9-08df5d3491f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|11063799006|6133799003|261021123027099003|261022105027099003|261009223027099003|261022075727099003|3023799007|261021121427099003|18002099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: oekoK9gWlrM7+mxCbM1LQsy0dwK3TAKzewjhe1cUSfdEysx38BtKw4oljjvMgcpt56YMRK5F10Z0Ez0rFVSiZkLd/Gdc+xbRMbw2Ea34faKOCaLXFNvpbefCToKUSE/SxqOif+Rr1/CndydqiLr67D6OKXhkvIsV2cfvh7ZkKAosmTh4tpYh7xr2apVh9NdeTUCSALwmgg/XKoYTDt0lcnv0EEaz1SboomIWVWP7oUqb/DxuwBJ0Km2btG5VLztQZEc6ZWviHaLh8d1V2fWLkjFXrv+19bIJv5+FSU2DjKwYsgFFSlXnQRPP50bMgC7mdyX6uzghSGBR0Iw/QaWwI1IvI2yQkIUypcymGLotXuYK3Vs5LpCYPyLAQ38xnKrnIo1znN3cJ4wnmHerUoXD5sjcYYVLqUB/eGdhyiN2em+WxE4InYQT2OpO/AqUgELToob9bS9ejWWa86ze2Z+tOTAkMMg6eoMpvw2qzJ0fveOgrkk6mTfE8Hkv1gDCyGoNrd6HmuauHW7PDuli71G1363seHmhXAjaTXjOE1j9nEqLBSdRymzDxtLECQO/Nl631oMoWXC8GN+/Y/fvtIYScPLXi5taQ5DC2Ury+CaRIuShlxLdmZBkkW998mzlbXIvvf/aotvOjPjmBoWmtBO5GZJ3g9ReuU9y87PovBm6ILb3j5Ohdx9ATTJ6tjiV4L4bguPAUOsnBUkUPqI1pPArSw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(11063799006)(6133799003)(261021123027099003)(261022105027099003)(261009223027099003)(261022075727099003)(3023799007)(261021121427099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4F9pochr0iCrgJxWaqwsP8svWYug7wqUI1eIoUI5Mr2ev8556J2+iI1aDcwlYyRANYCgdK821MTGP9Y6i+DOjIhN3xO6y3azmBDo+ZotDUNa/Fa+XxUrgjmtZ5Wi91PgHzCHiPbBsfarhtWldimAGpg414hrAlsfBNxyoopZcRIOxkoKMChJzU+mfNYmAu180frGvb9mNdn7u0FeOdXudD06mqGLEAmv6UuG6ggcFoaRAAX5iETvpnBrHyx5HskiG6HDVOFFu2G2T6OslIjRAO9cvOLmCx2URyJCKgQ/8bof56gwMjliMymD95GECnSPncnN+QLQp/ZOSSwD9RucobWMje3tKiF59TznHwAecsAg8cHewoPQdHlMLRJyeheuD5HlJu7IrzGQ+bMU9MfyvzJb/U17pSTNbekdf8J0jhEnjqdZxjGAJFPe6RSMb52s
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:27:27.6942 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 85b534e9-b8e8-4563-34f9-08df5d3491f4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6266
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jack Xiao <Jack.Xiao@amd.com>

Use the common GFX and compute queue recovery helpers when user queues
are enabled. Retain legacy recovery and its pipe reset fallback when
user queues are disabled.

Initialize the reset policies and compute reset mutex, implement MES13
gang suspend/resume, and use the scheduler pipe for non-unified kernel
queue reset commands.

v2: rebase (Alex)

Signed-off-by: Jack Xiao <Jack.Xiao@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 194 ++-----------------------
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c | 179 ++++++++++++++++++++++-
 2 files changed, 185 insertions(+), 188 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 5eacf1416e833..2757e72ecd6b8 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -1552,8 +1552,11 @@ static int gfx_v13_0_sw_init(struct amdgpu_ip_block *ip_block)
 	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
 	case IP_VERSION(13, 0, 1):
 	case IP_VERSION(13, 0, 4):
-		adev->gfx.compute_supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
-		adev->gfx.gfx_supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
+		if (!amdgpu_sriov_vf(adev) &&
+		    !adev->debug_disable_gpu_ring_reset) {
+			adev->gfx.compute_supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
+			adev->gfx.gfx_supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
+		}
 		break;
 	default:
 		break;
@@ -1592,6 +1595,11 @@ static int gfx_v13_0_sw_init(struct amdgpu_ip_block *ip_block)
 
 	gfx_v13_0_alloc_ip_dump(adev);
 
+	adev->gfx.me.use_mmio_for_reset = false;
+	adev->gfx.mec.use_mmio_for_reset = true;
+
+	mutex_init(&adev->gfx.mec.reset_mutex);
+
 	return 0;
 }
 
@@ -5273,165 +5281,14 @@ static void gfx_v13_ip_dump(struct amdgpu_ip_block *ip_block)
 	amdgpu_gfx_off_ctrl(adev, true);
 }
 
-static bool gfx_v13_pipe_reset_support(struct amdgpu_device *adev)
-{
-	/* Disable the pipe reset until the CPFW fully support it.*/
-	dev_warn_once(adev->dev, "The CPFW hasn't support pipe reset yet.\n");
-	return false;
-}
-
-static int gfx_v13_reset_gfx_pipe(struct amdgpu_ring *ring)
-{
-	struct amdgpu_device *adev = ring->adev;
-	uint32_t reset_pipe = 0, clean_pipe = 0;
-	int r;
-
-	if (!gfx_v13_pipe_reset_support(adev))
-		return -EOPNOTSUPP;
-
-	gfx_v13_0_set_safe_mode(adev, 0);
-	mutex_lock(&adev->srbm_mutex);
-	soc_v2_0_grbm_select(adev, ring->me, ring->pipe, ring->queue, 0);
-
-	switch (ring->pipe) {
-	case 0:
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
-						PFP_PIPE0_RESET, 1);
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
-						ME_PIPE0_RESET, 1);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
-						PFP_PIPE0_RESET, 0);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
-						ME_PIPE0_RESET, 0);
-
-		break;
-	case 1:
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
-						PFP_PIPE1_RESET, 1);
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
-						ME_PIPE1_RESET, 1);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
-						PFP_PIPE1_RESET, 0);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
-						ME_PIPE1_RESET, 0);
-		break;
-	default:
-		break;
-	}
-
-	WREG32_SOC15(GC, 0, regCP_ME_RS64_CNTL, reset_pipe);
-	WREG32_SOC15(GC, 0, regCP_ME_RS64_CNTL, clean_pipe);
-
-
-	r = (RREG32(SOC15_REG_OFFSET(GC, 0, regCP_GFX_RS64_INSTR_PNTR1)) << 2) -
-					RS64_FW_UC_START_ADDR_LO;
-	soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
-	mutex_unlock(&adev->srbm_mutex);
-	gfx_v13_0_unset_safe_mode(adev, 0);
-
-	dev_info(adev->dev, "The ring %s pipe reset: %s\n", ring->name,
-			r == 0 ? "successfully" : "failed");
-	/* Sometimes the ME start pc counter can't cache correctly, so the
-	 * PC check only as a reference and pipe reset result rely on the
-	 * later ring test.
-	 */
-	return 0;
-}
-
 static int gfx_v13_0_reset_kgq(struct amdgpu_ring *ring,
 			       unsigned int vmid,
 			       struct amdgpu_fence *timedout_fence)
 {
 	struct amdgpu_device *adev = ring->adev;
-	bool use_mmio = false;
-	int r;
-
-	if (amdgpu_sriov_vf(adev))
-		return -EINVAL;
-
-	amdgpu_ring_reset_helper_begin(ring, timedout_fence);
-
-	r = amdgpu_mes_reset_legacy_queue(ring->adev, ring, vmid, use_mmio, 0);
-	if (r) {
-		dev_warn(adev->dev, "reset via MES failed and try pipe reset %d\n", r);
-		r = gfx_v13_reset_gfx_pipe(ring);
-		if (r)
-			return r;
-	}
-
-	if (use_mmio) {
-		r = gfx_v13_0_kgq_init_queue(ring, true);
-		if (r) {
-			dev_err(adev->dev, "failed to init kgq\n");
-			return r;
-		}
-
-		r = amdgpu_mes_map_legacy_queue(adev, ring, 0);
-		if (r) {
-			dev_err(adev->dev, "failed to remap kgq\n");
-			return r;
-		}
-	}
-
-	return amdgpu_ring_reset_helper_end(ring, timedout_fence);
-}
-
-static int gfx_v13_0_reset_compute_pipe(struct amdgpu_ring *ring)
-{
-	struct amdgpu_device *adev = ring->adev;
-	uint32_t reset_pipe = 0, clean_pipe = 0;
-	int r = 0;
-
-	if (!gfx_v13_pipe_reset_support(adev))
-		return -EOPNOTSUPP;
-
-	gfx_v13_0_set_safe_mode(adev, 0);
-	mutex_lock(&adev->srbm_mutex);
-	soc_v2_0_grbm_select(adev, ring->me, ring->pipe, ring->queue, 0);
-
-	reset_pipe = RREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL);
-	clean_pipe = reset_pipe;
-
-	switch (ring->pipe) {
-	case 0:
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE0_RESET, 1);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE0_RESET, 0);
-		break;
-	case 1:
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE1_RESET, 1);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE1_RESET, 0);
-		break;
-	case 2:
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE2_RESET, 1);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE2_RESET, 0);
-		break;
-	case 3:
-		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE3_RESET, 1);
-		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
-						MEC_PIPE3_RESET, 0);
-		break;
-	default:
-		break;
-	}
-	WREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL, reset_pipe);
-	WREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL, clean_pipe);
-	r = (RREG32_SOC15(GC, 0, regCP_MEC_RS64_INSTR_PNTR) << 2) - RS64_FW_UC_START_ADDR_LO;
-
-	soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
-	mutex_unlock(&adev->srbm_mutex);
-	gfx_v13_0_unset_safe_mode(adev, 0);
+	bool use_mmio = adev->gfx.me.use_mmio_for_reset;
 
-	dev_info(adev->dev, "The ring %s pipe resets: %s\n", ring->name,
-			r == 0 ? "successfully" : "failed");
-	/* Need the ring test to verify the pipe reset result.*/
-	return 0;
+	return amdgpu_gfx_mes_reset_queue(ring, vmid, timedout_fence, use_mmio);
 }
 
 static int gfx_v13_0_reset_kcq(struct amdgpu_ring *ring,
@@ -5439,33 +5296,8 @@ static int gfx_v13_0_reset_kcq(struct amdgpu_ring *ring,
 			       struct amdgpu_fence *timedout_fence)
 {
 	struct amdgpu_device *adev = ring->adev;
-	int r;
-
-	if (amdgpu_sriov_vf(adev))
-		return -EINVAL;
-
-	amdgpu_ring_reset_helper_begin(ring, timedout_fence);
-
-	r = amdgpu_mes_reset_legacy_queue(ring->adev, ring, vmid, true, 0);
-	if (r) {
-		dev_warn(adev->dev, "fail(%d) to reset kcq  and try pipe reset\n", r);
-		r = gfx_v13_0_reset_compute_pipe(ring);
-		if (r)
-			return r;
-	}
-
-	r = gfx_v13_0_kcq_init_queue(ring, true);
-	if (r) {
-		dev_err(adev->dev, "failed to init kcq\n");
-		return r;
-	}
-	r = amdgpu_mes_map_legacy_queue(adev, ring, 0);
-	if (r) {
-		dev_err(adev->dev, "failed to remap kcq\n");
-		return r;
-	}
 
-	return amdgpu_ring_reset_helper_end(ring, timedout_fence);
+	return amdgpu_gfx_reset_mes_compute(adev, NULL, ring, timedout_fence, NULL, NULL, NULL);
 }
 
 static void gfx_v13_0_ring_begin_use(struct amdgpu_ring *ring)
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
index 680618b32d705..aaca9aa78c2dd 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
@@ -397,6 +397,118 @@ int gfx_v13_0_request_gfx_index_mutex(struct amdgpu_device *adev,
 	return 0;
 }
 
+static int mes_v13_0_reset_gfx_pipe_mmio(struct amdgpu_device *adev,
+					 u32 me, u32 pipe, u32 queue,
+					 bool is_kq)
+{
+	uint32_t reset_pipe = 0, clean_pipe = 0;
+	u32 tmp;
+
+	if (!amdgpu_gfx_me_pipe_reset_supported(adev))
+		return -EOPNOTSUPP;
+
+	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
+	mutex_lock(&adev->srbm_mutex);
+	soc_v2_0_grbm_select(adev, me, pipe, queue, 0);
+
+	switch (pipe) {
+	case 0:
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
+						PFP_PIPE0_RESET, 1);
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
+						ME_PIPE0_RESET, 1);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
+						PFP_PIPE0_RESET, 0);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
+						ME_PIPE0_RESET, 0);
+
+		break;
+	case 1:
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
+						PFP_PIPE1_RESET, 1);
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_ME_RS64_CNTL,
+						ME_PIPE1_RESET, 1);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
+						PFP_PIPE1_RESET, 0);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_ME_RS64_CNTL,
+						ME_PIPE1_RESET, 0);
+		break;
+	default:
+		break;
+	}
+
+	WREG32_SOC15(GC, 0, regCP_ME_RS64_CNTL, reset_pipe);
+	WREG32_SOC15(GC, 0, regCP_ME_RS64_CNTL, clean_pipe);
+
+
+	tmp = RREG32(SOC15_REG_OFFSET(GC, 0, regCP_GFX_RS64_INSTR_PNTR1)) << 2;
+	tmp -= RS64_FW_UC_START_ADDR_LO;
+	soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
+	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+
+	/* Sometimes the ME start pc counter can't cache correctly, so the
+	 * PC check only as a reference and pipe reset result rely on the
+	 * later ring test.
+	 */
+	return 0;
+}
+
+static int mes_v13_0_reset_compute_pipe_mmio(struct amdgpu_device *adev,
+					     u32 me, u32 pipe, u32 queue)
+{
+	uint32_t reset_pipe = 0, clean_pipe = 0;
+	int r = 0;
+
+	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
+	mutex_lock(&adev->srbm_mutex);
+	soc_v2_0_grbm_select(adev, me, pipe, queue, 0);
+
+	reset_pipe = RREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL);
+	clean_pipe = reset_pipe;
+
+	switch (pipe) {
+	case 0:
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE0_RESET, 1);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE0_RESET, 0);
+		break;
+	case 1:
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE1_RESET, 1);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE1_RESET, 0);
+		break;
+	case 2:
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE2_RESET, 1);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE2_RESET, 0);
+		break;
+	case 3:
+		reset_pipe = REG_SET_FIELD(reset_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE3_RESET, 1);
+		clean_pipe = REG_SET_FIELD(clean_pipe, CP_MEC_RS64_CNTL,
+						MEC_PIPE3_RESET, 0);
+		break;
+	default:
+		break;
+	}
+	WREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL, reset_pipe);
+	WREG32_SOC15(GC, 0, regCP_MEC_RS64_CNTL, clean_pipe);
+	r = (RREG32_SOC15(GC, 0, regCP_MEC_RS64_INSTR_PNTR) << 2) - RS64_FW_UC_START_ADDR_LO;
+
+	soc_v2_0_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
+	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+
+	dev_dbg(adev->dev, "MEC pipe me%u pipe%u queue%u resets to MEC FW start PC: %s\n",
+		me, pipe, queue, r == 0 ? "successfully" : "failed");
+	/* Need the ring test to verify the pipe reset result.*/
+	return 0;
+}
+
 static int mes_v13_0_reset_queue_mmio(struct amdgpu_mes *mes, uint32_t queue_type,
 				      uint32_t me_id, uint32_t pipe_id,
 				      uint32_t queue_id, uint32_t vmid)
@@ -505,6 +617,22 @@ static int mes_v13_0_reset_queue_mmio(struct amdgpu_mes *mes, uint32_t queue_typ
 	return r;
 }
 
+static int mes_v13_0_reset_pipe_mmio(struct amdgpu_mes *mes, uint32_t queue_type,
+				     uint32_t me_id, uint32_t pipe_id,
+				     uint32_t queue_id, uint32_t vmid,
+				     bool is_kq)
+{
+	struct amdgpu_device *adev = mes->adev;
+
+	if (queue_type == AMDGPU_RING_TYPE_GFX)
+		return mes_v13_0_reset_gfx_pipe_mmio(adev, me_id, pipe_id, queue_id,
+						     is_kq);
+	else if (queue_type == AMDGPU_RING_TYPE_COMPUTE)
+		return mes_v13_0_reset_compute_pipe_mmio(adev, me_id, pipe_id, queue_id);
+	else
+		return -EOPNOTSUPP;
+}
+
 static int mes_v13_0_map_legacy_queue(struct amdgpu_mes *mes,
 				      struct mes_map_legacy_queue_input *input)
 {
@@ -578,13 +706,43 @@ static int mes_v13_0_unmap_legacy_queue(struct amdgpu_mes *mes,
 static int mes_v13_0_suspend_gang(struct amdgpu_mes *mes,
 				  struct mes_suspend_gang_input *input)
 {
-	return 0;
+	union MESAPI__SUSPEND mes_suspend_gang_pkt;
+
+	memset(&mes_suspend_gang_pkt, 0, sizeof(mes_suspend_gang_pkt));
+
+	mes_suspend_gang_pkt.header.type = MES_API_TYPE_SCHEDULER;
+	mes_suspend_gang_pkt.header.opcode = MES_SCH_API_SUSPEND;
+	mes_suspend_gang_pkt.header.dwsize = API_FRAME_SIZE_IN_DWORDS;
+
+	mes_suspend_gang_pkt.suspend_all_gangs = input->suspend_all_gangs;
+	mes_suspend_gang_pkt.gang_context_addr = input->gang_context_addr;
+	mes_suspend_gang_pkt.suspend_fence_addr = input->suspend_fence_addr;
+	mes_suspend_gang_pkt.suspend_fence_value = input->suspend_fence_value;
+	mes_suspend_gang_pkt.doorbell_offset = input->doorbell_offset;
+
+	return mes_v13_0_submit_pkt_and_poll_completion(mes, AMDGPU_MES_SCHED_PIPE,
+			&mes_suspend_gang_pkt, sizeof(mes_suspend_gang_pkt),
+			offsetof(union MESAPI__SUSPEND, api_status));
 }
 
 static int mes_v13_0_resume_gang(struct amdgpu_mes *mes,
 				 struct mes_resume_gang_input *input)
 {
-	return 0;
+	union MESAPI__RESUME mes_resume_gang_pkt;
+
+	memset(&mes_resume_gang_pkt, 0, sizeof(mes_resume_gang_pkt));
+
+	mes_resume_gang_pkt.header.type = MES_API_TYPE_SCHEDULER;
+	mes_resume_gang_pkt.header.opcode = MES_SCH_API_RESUME;
+	mes_resume_gang_pkt.header.dwsize = API_FRAME_SIZE_IN_DWORDS;
+
+	mes_resume_gang_pkt.resume_all_gangs = input->resume_all_gangs;
+	mes_resume_gang_pkt.gang_context_addr = input->gang_context_addr;
+	mes_resume_gang_pkt.doorbell_offset = input->doorbell_offset;
+
+	return mes_v13_0_submit_pkt_and_poll_completion(mes, AMDGPU_MES_SCHED_PIPE,
+			&mes_resume_gang_pkt, sizeof(mes_resume_gang_pkt),
+			offsetof(union MESAPI__RESUME, api_status));
 }
 
 static int mes_v13_0_query_sched_status(struct amdgpu_mes *mes, int pipe)
@@ -859,10 +1017,17 @@ static int mes_v13_0_reset_hw_queue(struct amdgpu_mes *mes,
 	union MESAPI__RESET mes_reset_queue_pkt;
 	int pipe;
 
-	if (input->use_mmio)
-		return mes_v13_0_reset_queue_mmio(mes, input->queue_type,
-						  input->me_id, input->pipe_id,
-						  input->queue_id, input->vmid);
+	if (input->use_mmio) {
+		int r = mes_v13_0_reset_queue_mmio(mes, input->queue_type,
+						   input->me_id, input->pipe_id,
+						   input->queue_id, input->vmid);
+		if (r)
+			return mes_v13_0_reset_pipe_mmio(mes, input->queue_type,
+							 input->me_id, input->pipe_id,
+							 input->queue_id, input->vmid,
+							 input->is_kq);
+		return 0;
+	}
 
 	memset(&mes_reset_queue_pkt, 0, sizeof(mes_reset_queue_pkt));
 
@@ -886,7 +1051,7 @@ static int mes_v13_0_reset_hw_queue(struct amdgpu_mes *mes,
 		mes_reset_queue_pkt.doorbell_offset = input->doorbell_offset;
 	}
 
-	if (input->is_kq)
+	if (input->is_kq && mes->adev->enable_uni_mes)
 		pipe = AMDGPU_MES_KIQ_PIPE;
 	else
 		pipe = AMDGPU_MES_SCHED_PIPE;
-- 
2.56.1

