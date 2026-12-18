Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB55606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FSdHMYTh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5245113980;
	Fri, 18 Dec 2026 18:25:45 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010034.outbound.protection.outlook.com [52.101.85.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BB7B113970
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:25:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=It0iNdNbr4K37s5gDK79O6A+Z3EsWeHtmmX8jSFpHYkKn/b7FgVRo54J01RYsTnkKk3YRfoVV2MiUkvPbPWa75LQGhfh+7CUeU/1OBnKV6N3sJwuJo7NQum9CiVNh4HhHRIu5fH18EFmbSxbZ2+ugSIh4m4mvosX3KSClBs+ZZbslILchOqWClgiEmlUDTjUVloxN4dV9pp/rMCakRBZ9KB5yuiCqQWHSrZLQbyY8Hs3mma/blS7lcOIuyecWLfnU8Q9Ff4hyQ/5RQQl0TU2tlyqzORLDDiuEaj0n3FngkApBs8i3PH1BTe1WsAvDrQZlYPTVh233ksEcSM9OA7SBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UJyDh0cl9HvX39/UP1GgueQw/NqTfpFEOzcjo3LRwEA=;
 b=kLbtEk5k84E6bOdrw11ZVG2yi4BNkBXADPyz0ry+5K4Zw2pLSunUNNKDcts6nYyAjXJlKDMH9lCKlvbh6gIHVVN3v0gkxkk163EB26dYH7I5vvY0SZT6ZSPe4LRwbTraHGS6Jjm0Xwi1LyybLhqPr6K7BbE+/JK940t9A59lbI8I5qaNqhmeB3W8hsnBYOXiv9uIHKefIozxVDp3dZl68lExWmO5TjnfbYs1o3HQpvoIRpbhcselYMozqoUxA3irz4Gc362APUNg+7X9JvbO5rCNbcmqbG/NUKx6H/s6wotBg4VPPqALwcpH91cuyaVvX3CkExJQdZI+vJPc/L2mAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UJyDh0cl9HvX39/UP1GgueQw/NqTfpFEOzcjo3LRwEA=;
 b=FSdHMYThsJWBsfF4+piwUiRhYezKIRfDP6nBrkvqr8dVALgOKW66bShYUD8ex2KJhbBaoGsKB+PLoOhSnNvqp5Zhit1heAg7LGfAoIiTrWpgn8UI3yTdGNoj8pDatonYXUztGHREXN3ctVjaYB4dep2g5k3iGkwKIq6NtfvDdwA=
Received: from PH7P221CA0038.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:33c::7)
 by DS3PR12MB153673.namprd12.prod.outlook.com (2603:10b6:8:611::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:25:31 +0000
Received: from SJ1PEPF000037B7.namprd05.prod.outlook.com
 (2603:10b6:510:33c:cafe::90) by PH7P221CA0038.outlook.office365.com
 (2603:10b6:510:33c::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:25:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037B7.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:25:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:25:26 -0600
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:25:26 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Dusica Milinkovic <Dusica.Milinkovic@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>
Subject: [PATCH 4/4] drm/amdgpu/gmc13: read IH_VMID LUT directly in PASID TLB
 flush
Date: Fri, 18 Dec 2026 13:25:18 -0500
Message-ID: <20261218182518.1351640-4-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182518.1351640-1-alexander.deucher@amd.com>
References: <20261218182518.1351640-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B7:EE_|DS3PR12MB153673:EE_
X-MS-Office365-Filtering-Correlation-Id: bae52137-677d-4ef7-b833-08df5d344bf1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: nGtkbrC8KPZMixmrkSFmvKezqPmzLKCxl7VRMLE42/XmBMOKW9DIm64HVKlyOqizhz3pPmQxMR9Eo5VnURT8Wn3Y2lYBVkzz3X+dCOUVnERo7axPpqM88QpgBFCUZAdIy8lu0L64MTA29M7UALsf2rJQuS3O1VA60dE5/mdJL8AYjyeqiYrjH4DBEqIo4hvPa1/oqMYei7ojw9TzehhzlSah5DGjD15rj853PBCSmhKSRqUmc3LwlKKU8Ma0XFzGJBZg3lGMAgsf7MTcpjXnNZP1wSbHfO3rbp6zSQduYwVdVPto1NY+YE2lXaSV7R+tAAPCjDvfRFgVKUh9IlJQ5Sr8xwYPUT2E3lRlxrkNB/4GleOvEqODeD5Bysn1dzChQsMseTQuMOr6ZtGFELORMPm0Ea6p9N1fuNhLgyc5QvBaXQy8NmJxeTSGQhgKFeBq2Fxw4x/7TEpvpN7GsoZNFCYrydoTSLRBDzsErwt1qZY5fPU5KbcYii8R4zuwTABhBqOYkSF1d+/NvesaVWrAucFvEQa6AGwu6kVrpM+5Z9HVDL3GqoH00BNb2Dng2rpE066k2mADMWoOcEO7WqQluiTsNpqPtLkJSlGb/AGGgDO7xfICecGQijXHqUzHJDLRCT6xLChEwLUPMNkJ6rT1Jfj9Z1gO5bvMlx96BwJTSHiqeFfmAxDiMrq3e06WI5FFgw8TohfmUIiXA/Bf4nFngg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QeBu7erstUse4vp/SQoSkpmOuLMRsXo1qm073toJTM/WKnTjOyxHfChTShFTBemgMdfSxMtmMttwogAcZrECtbEuULe8azPi0+aPljXFE2bD0a7xHrGuzZYiBPH9juRrJFpnveRiVgjsMoYtiHpPwRvii2M2T3rPxM0m47TqA8rAbtNGkQdrUCsGlkDpJbdHexvQw8Yx0Jywbf+0b79Hcb53m3zA1lnvID83J8koOnLGlwRXIdjo2YqA/qc9FZljAmltLi2HJkrMXHqn/MqbVjTHZ+lpyJ7ECm8nYIgkaH1oPlM2ED39vNPImHMyZnkfSf4A1FPJ12xTkkBhnSFKeXTBZLFBeVbT6MyuJIPRBF5fE2xOC4/LgQ1HiPkv3VmAhNZlWftsFx34UzoNL9vAgKqkTjyyRUfY1J3tKef3JmKH2o8yYVYhfgeT5SC1BROQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:25:30.2407 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bae52137-677d-4ef7-b833-08df5d344bf1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000037B7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB153673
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

From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>

[why]
On an SR-IOV VF at runtime, RREG32() goes through amdgpu_mes_rreg(),
which needs a writeback slot and an MES round trip. A PASID TLB flush
reads IH_VMID_n_LUT for VMID 1..15, so concurrent TLB fence work
exhausts the writeback pool and the reads fail ("too many mes
readers", "failed to read reg"). A failed read returns 0, which is
treated as "no mapping", so the flush for that VMID is silently
skipped.

The LUT can be read directly from a VF: it is a per-VF copy register,
it is not RAP-protected, and the VF MMR fence allows reads.

[how]
Read the LUT with RREG32_NO_KIQ(). LUT writes and bare-metal behavior
are unchanged.
The LUT lookup should eventually be replaced by the MES INV_TLBS command,
as gmc_v11_0/gmc_v12_0 already do, once MES v13 supports it.

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
index b548b748d670e..aa94221d9d7cf 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
@@ -175,7 +175,7 @@ static bool gmc_v13_0_use_invalidate_semaphore(struct amdgpu_device *adev,
 static bool gmc_v13_0_get_vmid_pasid_mapping_info(struct amdgpu_device *adev,
 						  uint8_t vmid, uint16_t *p_pasid)
 {
-	*p_pasid = RREG32(SOC15_REG_OFFSET(OSSSYS, 0, regIH_VMID_0_LUT) + vmid) & 0xffff;
+	*p_pasid = RREG32_NO_KIQ(SOC15_REG_OFFSET(OSSSYS, 0, regIH_VMID_0_LUT) + vmid) & 0xffff;
 
 	return !!(*p_pasid);
 }
-- 
2.56.1

