Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1262606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c0MJbe0+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6430A112FA9;
	Fri,  4 Dec 2026 14:24:37 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013066.outbound.protection.outlook.com
 [40.107.201.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33A61112FCD
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 14:24:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=attqnjqMoP33EknluzEtJA0o1kVO/v2VBunNxALTpnER4VEsSvKg1/7+jKLnBIBcVHSsCBYsQr1T7qKOiw1TMMKG/xIMPTg6FtWRAzA+rp4761DexIDuumcmPmzKWJEXo9DS5CRYRYFcB2WdhGWZi6BLRVuZIkc07+J/DUxJfdYM2hnIUrlduLmGhGVcVoXmh7ovrCDCp6o4+HnNHOl5pLREO3ivN6zYJTELS9WtR6Z8+3dgjlqAE3ZhOhHhfmo41HHBHwpCzqVYZ8L3WEYplZCukHtcT6SQp0URbCCkifNV1/a8giXKzkLiaUbFqePTiEy4FAkxLPq6I3fP51cBQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0YA7Al7xwLpfvxSiFIv6URwOMOvVlHpqqIAh/maKn/8=;
 b=s+ghyO1IN3No0+gxzi9nZ8/U9UHGNL+Ime83kW+kklc5kUu0ACD3INrNYTvpsnH3g+qMeE7Cka9gl9hMUFFmz1pGXMLggeIwtglaB70bPyRKLrf635N3qh1XFaSiEBKHXcj74OBYOzvwnchBJzho/cs35RBp2qbWfTxgYPvy5uultwLJooUSVEfSLu3T6h5goxLuGS3xVv1vq+sMz4zZzJ3JAE8dXxFxJoYbnN+WObmZO5dxBbKN34gD2mHQj6/cn08zBj9FyUOJ/7wf5apGDq3PY5+P9skAcSMAZ/aiPeT5bxEd4uCxLTIdJWhrdKy4e99QF9yLvCCXsbdVt0Kj1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0YA7Al7xwLpfvxSiFIv6URwOMOvVlHpqqIAh/maKn/8=;
 b=c0MJbe0+nEuvRpHyITgwER+cLstzo/b32kS2Kz93z9xrWp+5EfJbxSP4WPTWkSkvg4Z3XuuUFfSz3sG6TKbO5BXbKiLEHkvk69j04F2/Gw0SAS/HQpfXX27T99u07DnnNKd6ZqDgJt+Kq6jxIN/VcOK/b4kccKz60dAHyCeKJvg=
Received: from BN9PR03CA0673.namprd03.prod.outlook.com (2603:10b6:408:10e::18)
 by DS7PR12MB8275.namprd12.prod.outlook.com (2603:10b6:8:ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 14:24:21 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:10e:cafe::3a) by BN9PR03CA0673.outlook.office365.com
 (2603:10b6:408:10e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:24:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN6PEPF00000074.mail.protection.outlook.com (10.167.248.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:24:19 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:18 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 08:24:17 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>
Subject: [PATCH 7/9] drm/amdgpu: remove the unused ring parameter in
 update_spm_vmid() for gfx13
Date: Fri, 4 Dec 2026 22:24:06 +0800
Message-ID: <20261204142408.988734-7-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142408.988734-1-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|DS7PR12MB8275:EE_
X-MS-Office365-Filtering-Correlation-Id: 127cc1a3-4dce-416c-13ef-08df521248a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|6133799003|22082099003|18002099003|56012099006|10067099003|11063799006|261021123027099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: CIX2+avcWkrAVU7PKDkfza7mV2kBa2ZB1piL8e56UbhNu8tjlUNFrjvvw/fTxC2qDmSdUzayiS3HtN0WqraWxrECp4aqMXZwUT5noI7I4YSQaAHK2wyLxppgPrhxAvHwWFDcAKaAbTQbMwQ01g22eq2d5eRFx6xLbVQ+nKbqPbB0lJhOtN3kot4rKI/WOWj2UVGk8F31vGcDI3CRqMWbOnkg+uBsXWQZlD6EZRlT0LcScKDtw4KjvaySx624F6KmeCFb3YQqxpvqwLs8CA6W/mYMMqgDzvhbGub0O8iATClJbn/QvM/jVXFc9+kpDWJvMzelNrwL3XPBoIIj4IZGZcqP9vCJH7qSXgl3dA4Mq3xdk7mI9YDlc200PKVVfXwavTqE8Ntj7j+E99TwQ0e3yBYH8Yl6+4KOE1XGFjKUEqX4loIBXPh5DzP+G8wBtiVZZ2qJv3wSEyjnpcmV1FY2dnfF3Gfs57qhzWfTfnwu41p9LCD1CHzlTV1NLOXSZQnkKkxBRDc4cR7lrbV+0vKaJgpRqmi5W+wNdMbsDhyIzVXQGs+nTohXNOvz5Bs97Q71gmZSRz3STuBHrHTZNfxXAtwLlNlBYGKfhczqSItyuyPOa7HVIPuyhDz8s0IQV39ezy3T20uUjZXPlUx4nZ9YaX1Pd5DGmsGgocx+28vNCJgthwdA/PdlVuqsN4JpAZaj/eSizcrbmk9IQNaOZDWB8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(6133799003)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: De6dQbcTjwceE/prBmtCcR6dUHFeqsNsjC+zdlZ0tOUBW2+phreUGoWEvKj17M0sSNIVql9+EAtxeqLWNrXW/cSYODho2+3Bkuw071j2UEo0J77pa2fd6zIlBBypeVKCYJ2DlRdEYWTZ3G1503n43oG0GR6T5VN1cE2hGbGgWeOCnYwL1DqY4+jnuH8FqQvZXUeIdMhdTFKhnllGdkRJ60r6RPl4urG/NsdN83tMQfXiMyzaUcwK6dJF27L5sExmCX4PAcn/P4LVx8Focf672qvB5GU4gfyAqnmyZTIsKLxgn+ohFf//sgM+IsJBLKhv8SCRd8qx6eiGPBuMY+XPnqv8BkEEht6ujyHP1M5nRJY6A5wngIYvJPRSk6pDA4yyK145OAaNcMZvR69rIl3iCjjPcEaarIYxUrkVxmcf1bFpL+SsmaauU4QXETjYwUq6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:24:19.1130 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 127cc1a3-4dce-416c-13ef-08df521248a5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8275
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

remove the unused ring parameter in update_spm_vmid() for gfx13.

Signed-off-by: Frank Min <Frank.Min@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index f0ac919a43480..9ef249b95f916 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -2134,7 +2134,7 @@ static int gfx_v13_0_rlc_resume(struct amdgpu_device *adev)
 
 	/* init spm vmid with 0xf */
 	if (adev->gfx.rlc.funcs->update_spm_vmid)
-		adev->gfx.rlc.funcs->update_spm_vmid(adev, 0, NULL, adev->vm_manager.spm_vmid);
+		adev->gfx.rlc.funcs->update_spm_vmid(adev, 0, adev->vm_manager.spm_vmid);
 
 	return 0;
 }
@@ -3963,22 +3963,12 @@ static void gfx_v13_0_update_perf_clk(struct amdgpu_device *adev,
 
 static void gfx_v13_0_update_spm_vmid(struct amdgpu_device *adev,
 				      int xcc_id,
-				      struct amdgpu_ring *ring,
 				      unsigned vmid)
 {
 	u32 reg, data;
 
 	reg = SOC15_REG_OFFSET(GC, 0, regRLC_SPM_MC_CNTL);
 
-	if (ring) {
-		if ((ring->funcs->type == AMDGPU_RING_TYPE_GFX) ||
-		    (ring->funcs->type == AMDGPU_RING_TYPE_COMPUTE)) {
-			data = (vmid & RLC_SPM_MC_CNTL__RLC_SPM_VMID_MASK) << RLC_SPM_MC_CNTL__RLC_SPM_VMID__SHIFT;
-			amdgpu_ring_emit_wreg(ring, reg, data);
-		}
-		return;
-	}
-
 	amdgpu_gfx_off_ctrl(adev, false);
 	if (amdgpu_sriov_is_pp_one_vf(adev))
 		data = RREG32_NO_KIQ(reg);
-- 
2.43.0

