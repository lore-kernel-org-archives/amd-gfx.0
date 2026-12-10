Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA1D606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 03:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DymJh3ex
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDF6310E0E8;
	Thu, 10 Dec 2026 03:21:26 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010032.outbound.protection.outlook.com [52.101.56.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CA5010E0E8
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 03:21:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nA2Ht8bSqso+sNVXf4Izvh5CvA9TaoM/WRyLEybi8DJWcnwX5jxz3Wu3QhKsRhKl+BcNE4QbhG6sqOKhA8/dug9Kxa/hqvROk54nUHe3QIc1Mxhhp0RGXdFzZ2wG39YqTVhzlxYq/xcUBQr/hhJ+wEMvEFN2zqRJw3of9XbrotsjgLxVWxMoOFso83oyRCoFIdOYV6gFYDxK9nRggWU5rRIV4DWsGWXeb2ymLvSWWYrN9mGwXh+H8VfETd8Z4lZC8d2bBhzfMkRq5FYv/FVxadloKeZnQAWAEtPbIXkCLZfQzVseZnlXo21TlIwsunyvTevOnK7o8yqjLxiq4bJ/iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7g4WHzgwPDRRnJ0J5LdX0UfSTP3ie0/65GAdE5Ci4h4=;
 b=ikB9hG2n6fevSNgVbhB9ggYa1aJslcdgJmy/21fuEPuQEKB0ltZ+zdV7CirEE4Ck368R8U05BfTEG5K9XEI3JXo/jiTmJKCIbLcFjKsh9kPQb7h+DAm90wYVpd1J2k5VKhEliIH4Hf5SVmoqYhcoouhzasLYQxzcpeeTNdUNciJPK191g0TmBzjIKxjFuiniWvTwgv9vMVq4K0E7+vCeiJ7u5It7uLyn+BddhTSPRBFseBSWnuPDt4TKz4qYK8gQti8dTdjWMAK3IbqlpLltg0ESwVeoU6sdpPBcvMUWoU/iDTYgSP0U8H0cer3mggLsFFbOFx5t3bpQsKNTDPKxMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7g4WHzgwPDRRnJ0J5LdX0UfSTP3ie0/65GAdE5Ci4h4=;
 b=DymJh3exEoTxrNDu8srASZY1m729FR1R6gjkOxCQFhyLHbkexafIS5KrOG2EbxkNeAs9QHGQ+qJ8gXKbs/C3UXTu/kol5LCyj/OZ+iHSljHh0mroJEkRQD0zuiLjODnL+B8HL9s5SaX1jVCGuf58GC/4AvK0uoXixp4wFALfyIE=
Received: from PH8PR21CA0011.namprd21.prod.outlook.com (2603:10b6:510:2ce::19)
 by DM6PR12MB4436.namprd12.prod.outlook.com (2603:10b6:5:2a3::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 03:21:15 +0000
Received: from BY1PEPF0001AE17.namprd04.prod.outlook.com
 (2603:10b6:510:2ce:cafe::77) by PH8PR21CA0011.outlook.office365.com
 (2603:10b6:510:2ce::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 03:21:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE17.mail.protection.outlook.com (10.167.242.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 03:21:14 +0000
Received: from amd.com (10.180.168.240) by satlexmb07.amd.com (10.181.42.216)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 21:21:12 -0600
From: Yifan Zha <Yifan.Zha@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, <Frank.Min@amd.com>, <haijun.chang@amd.com>, 
 <ZhenGuo.Yin@amd.com>, Yifan Zha <Yifan.Zha@amd.com>
Subject: [PATCH] drm/amdgpu: enable HDP flush remap on VF for nbif v7_10
Date: Thu, 10 Dec 2026 11:20:49 +0800
Message-ID: <20261210032048.1242284-2-Yifan.Zha@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE17:EE_|DM6PR12MB4436:EE_
X-MS-Office365-Filtering-Correlation-Id: f4d73cda-1d54-492e-dccd-08df566ca5e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|10067099003|56012099006|261021123027099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: hApli8QmriF3+1RcR3mJu5RiguaQS+qC3gV0RTSJjvu72oJaGLxmbZEKBsY914PwrvO4mreHlvAx/7LV2NOMB2NZNultTRuxhhCZjj+TXl8Mlvdq4RrFSKXrQVvLWWHI6rjjxUoRoDrKLpQkMKRW4lG7k8gdb4I/V5TytGuCPjpqLNGWK9IlxcXY3w4yQJNbGX8apkuHslRJcnINZd5OCFp9BYV2flrYT6dRagIrw/QlWKLfp+nC5Ewd383QF1c+XtVqIvLtWJaN2xJhc2SZIR5DeJeh+ZZjZ/AU4POjgJGlGpDiesaib01bfqQP0n6AFROfsuaZAqz35OiZ6/LXhcyiOtzZGPYVIPpNanvS5m5s3fDYHPN9x4V6isW/NgBWdY7ToQhUkii+0h17GhseibY9V1pdiiNYA2uDDDRolzWlkcJJGoF8CPPcGnt0ZDCFe1zD28VxNsyESSNSLpkWpm1bSVPSqWRu2gu/7cr2kZXTq5Ofekh1bAjBqFkTaGLcO4ls7R15YXnjnfCPJ9ydBcZBuJM/Dmb9aqOM/sh4LR3le0J+DauSdl5fAYtBKJvlrav+GqdyOGRASu+W78yQAJ7dw878+hyEDxlvlFmVDqeeBzc+HiZJ7Is75zSJi7FI0hv4eMRd92GrRgPWtXnK0Ygw7Eh6dIXEwlAZNZdHRR5n6xAidGyguPNT5k+AkVeR
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 84DU5LjMBF/hkZNvFEwd+u38s8NyQaJVHLIiiVUrjps8EYV35u5cL7BV+vlkHFz+xim+8pttsu5J49iGVi610dKhp6WnhPPx8JjpQNONnd9QtIOVlzLTu9Y5UHJg9GUF0Nv1ikrlwD/HBu3P1JDYdw8s/CEYfHJmCjsdoL4iVtjqRZxUovBFLZXHQZ8mxX3B12JtBM4RYFnLzF91rOTQi/nLurWOyGaf9pyLXAZApGaJ5S1tDH+SaoVibKlZTEBf4POMlYhsGgtZfS0tnm75wOBaBhZKlhXmzvOI8NcRBAhh2a51/7xnOdA0AIHV2ncy+PesXFg3zjtFTdTOtHFcDGuecteDBwirFexJhEHeEJ8eDOZipH5c52Cr6gF9lsCWURQHrr3QuwaIL+tJfqKLa1Twg87xuidINIsjIfAVHUipnNh/eRFxloVcS7ERc4aA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:21:14.8331 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f4d73cda-1d54-492e-dccd-08df566ca5e0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE17.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4436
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ROCm needs a user-space HDP flush page, which KFD exposes from
rmmio_remap.bus_addr. nbif_v7_10_set_reg_remap() excluded SR-IOV VFs,
so a VF had no remapped flush page and ROCm reported no HDP flush
address.

The host programs REMAP_HDP_MEM/REG_FLUSH_CNTL to the MMIO hole for the
PF and all VFs and opens that page to each VF, so let a VF use the hole
the same way as bare metal. REMAP_HDP_* are PF-only registers, so skip
remap_hdp_registers() on a VF in soc_v2_0_common_hw_init(), as soc15,
soc21 and nv already do.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifan Zha <Yifan.Zha@amd.com>
Reviewed-By: Frank Min<Frank.Min@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c | 2 +-
 drivers/gpu/drm/amd/amdgpu/soc_v2_0.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c b/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
index c7e17384ab2b..06c2582062e6 100644
--- a/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
+++ b/drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c
@@ -319,7 +319,7 @@ static u32 nbif_v7_10_get_rom_offset(struct amdgpu_device *adev)
 
 static void nbif_v7_10_set_reg_remap(struct amdgpu_device *adev)
 {
-	if (!amdgpu_sriov_vf(adev) && (PAGE_SIZE <= 4096)) {
+	if (PAGE_SIZE <= 4096) {
 		adev->rmmio_remap.reg_offset = MMIO_REG_HOLE_OFFSET;
 		adev->rmmio_remap.bus_addr = adev->rmmio_base + MMIO_REG_HOLE_OFFSET;
 	} else {
diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
index 51a5e553181f..011a3d13e77b 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v2_0.c
@@ -653,7 +653,7 @@ static int soc_v2_0_common_hw_init(struct amdgpu_ip_block *ip_block)
 	 * to process space
 	 */
 	if (adev->nbio.funcs &&
-	    adev->nbio.funcs->remap_hdp_registers)
+	    adev->nbio.funcs->remap_hdp_registers && !amdgpu_sriov_vf(adev))
 		adev->nbio.funcs->remap_hdp_registers(adev);
 
 	if (adev->df.funcs &&
-- 
2.43.0

