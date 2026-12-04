Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE8F606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=L0mIpGwS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0854B112FC0;
	Fri,  4 Dec 2026 14:24:31 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013027.outbound.protection.outlook.com
 [40.93.201.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33808112FC0
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 14:24:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r75ZCu0vaUv7y9j4rdjv9B0SkVS3bIfVA3NzUgLrQl5geaHGkxgQrmljnZg3q233GKOYYTII7JyZANaV0nxP/Pi+ZDWw8/s1YW5A1gAVswcDhPXnV/JbqzXiliKA0bypGq36lr4tQA1l24kNDg8l7dM+pv+/5cacLChx09gMR6uhg74X2h+Aw3kZ40gCAMSc/ZtYQCVZ172mzHbQo5kzxqPWNwvT0QxPXbuK+zKX/iLKZTDDzBLMmbQ2/dJk0zY/0J3RLDhM4QNYj1dYkjPvgE4lr2lNSngEYgvYwY5/BzQM5iibzykfx58LVSEpkeRI+TnXjPAonn8uebWWrtQoag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NLDQZZ+Sotj/a9HNquB9wGQdlbQXoMquLEBHxkuIsMw=;
 b=Ctjwei8/uGJ0gqC76GJZOEPIjH8uhBgczY096UR5EOtZ8b1mE5E3qYJ2L7E2nT7TZXN2iX+HoCwl/fCAhIN3iDSgTFPIMFvtHn5919981JvF03k9/+UsYhDQNN2cxPxcrmcoLol52wlBL/9jDTB4OoLPFeqrsK6Yr99q2WxjgZ79Q/C9UBhrkfdwO209AqVg49bD7dQ95AJttm5PSd98+SbWZRRZ8MPfeI19f+928kz9Fn7Fyqt674HX+2yiUpsjZ/tZahJMLOlrjxn8ZPEgL7UnRlkBje/TbiFgxT0/oPGXLFLnE21Z30BKUvT7aYM3HCIyexhmnnTiLMH51JtZ9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NLDQZZ+Sotj/a9HNquB9wGQdlbQXoMquLEBHxkuIsMw=;
 b=L0mIpGwSpZxoiKZ6wuTZDoHVxhR4Z8m78AsFTOU/xr1lMrk0tgsqp7b76QeoxPTj/fdMKmc4aVygFkyql+p2vdHiIzSURuJLR/yepWFnQLLG0qL7scK42EG/ly7coUTSzD2Z0j8c2cfjFQ1PbfwQ7YuF0Wm3nUh44a0KOMO2RVU=
Received: from BN9PR03CA0684.namprd03.prod.outlook.com (2603:10b6:408:10e::29)
 by PH0PR12MB8776.namprd12.prod.outlook.com (2603:10b6:510:26f::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:24:18 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:10e:cafe::3f) by BN9PR03CA0684.outlook.office365.com
 (2603:10b6:408:10e::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:24:18 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:24:17 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:17 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:17 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 08:24:16 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Kevin Wang <kevin.wang@amd.com>
Subject: [PATCH 6/9] drm/amdgpu: Fix system aperture size for gfx13
Date: Fri, 4 Dec 2026 22:24:05 +0800
Message-ID: <20261204142408.988734-6-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142408.988734-1-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|PH0PR12MB8776:EE_
X-MS-Office365-Filtering-Correlation-Id: b9b6b4e2-afb8-4035-f7a9-08df521247eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: J0RUFFORY1zO52Z8cKA1RrKiWp2jhnMkPj3TZ5KlrxfRNqIErhkJOhddsN0HIMapm6fnRQrzGeBOZsbnYqxZv4Mpy8JQqQlDEd5ciyCxSMPVSca+W7yXJ4TdX8+jBLyuZw7tpSEN3a4ZJOBzrG7b2xqBIgqbsmWr7HxnAR35xrU0Br87rQkXSt4w7Wyw79vsL6Kjh/S29ajqGVQqYr3txtWd2Zyx2TD+aHjnydsWVrv4eRFoj/um3YjK9wTgsUERyfH2siLKKETmNbIw0MahXHPzVwUtyxHmTBIcGsZC5vKMWi47GNyng6PRq/SLWfrxm7uSQdWCiYPsLHQu4WWYHHVPBwdjI+dOfrLqqiy5aNW6leQstdzADRbFTL8du+NS5rKMX5eN93svIunisvE6yNhlf4OAf6sIko375S3noiRWUHBJCBDko7hyNi3d8AfJAryzoscLvEfOU9GpxK1ymwp6hrj1syqyoYidtBEtoplExyNT8YN1me5volOo0+dU4k0wdHJPzI8VsOuduaOv1qPhfdqmNgm4coF7yVwPF13EUKYK0GYUA3Ygddf83Wd73MbLJAzsZ7wQAG+sfm1GoTL2EsFngI7bRrmcpmIfsXx72I1gYo7ohV5isPy81rOblJRC17fnMWKZjtjfsLSFUHbIURMOgc5NnN5m35REqPefo88VdwsU0NxOSY/F6+dODA6Iz/wswuni4At5+mkgYw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4xQS2WjD+0xNeYcWZh3DpFNk+eU1Tzut+knfi+oLV6dn4OupVjVTE17caRRQwKf8da0b/nfdxv85bLoDZMRAnun5gFT8zh1p31wmqKIV2o4mT2mtRpOyCTf2r9OYhSMOhxbXXMg7NzDaq4+CkKoWgjn1bBX8SNvdokuJevWOZJUBi+6ICCJZbgno9EmwGHXgVK+MhY9+blNaMbJ0an0lbvD4Nur2H9idzfL6WMRDZ6wQuGqvrhD8AM2WQGI4EJyz2iRYhoaT0ULx923zCIMeW4u16VtGxhVV2hTr1UXbK806yFySxG8G2zPb0qPpqLRzL7zEICPfVIasKEvj7GEBFQmbxLhPwll4mK56nOM/TXGCbs0w0ql7LxM45jxxh1wo6F4D38GxnN92zLbhvoY9HG0zU4E5HyhCqAJ3yazPMlf7uakSpWVJ6ZxSLHibAV3b
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:24:17.9006 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b9b6b4e2-afb8-4035-f7a9-08df521247eb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8776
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

Gfx13 vram layout introduced vram offset, but aperture space should
not be affected. So fix system aperture size to align with it.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Kevin Wang <kevin.wang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
index 49fee18eb5253..b548b748d670e 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c
@@ -618,10 +618,14 @@ static int gmc_v13_0_late_init(struct amdgpu_ip_block *ip_block)
 	return amdgpu_irq_get(adev, &adev->gmc.vm_fault, 0);
 }
 
-static void gmc_v13_0_vram_gtt_location(struct amdgpu_device *adev, struct amdgpu_gmc *mc, u64 base, u64 offset)
+static void gmc_v13_0_vram_gtt_location(struct amdgpu_device *adev,
+					struct amdgpu_gmc *mc, u64 base)
 {
 	amdgpu_gmc_set_agp_default(adev, mc);
 	amdgpu_gmc_vram_location(adev, mc, base);
+
+	if (!amdgpu_sriov_vf(adev))
+		mc->fb_start = adev->mmhub.funcs->get_fb_location(adev);
 	amdgpu_gmc_gart_location(adev, mc, AMDGPU_GART_PLACEMENT_LOW);
 	if (!amdgpu_sriov_vf(adev) && (amdgpu_agp == 1))
 		amdgpu_gmc_agp_location(adev, mc);
@@ -630,7 +634,9 @@ static void gmc_v13_0_vram_gtt_location(struct amdgpu_device *adev, struct amdgp
 	if (amdgpu_sriov_vf(adev))
 		adev->vm_manager.vram_base_offset = 0;
 	else
-		adev->vm_manager.vram_base_offset = adev->mmhub.funcs->get_mc_fb_offset(adev) + offset;
+		adev->vm_manager.vram_base_offset =
+			adev->mmhub.funcs->get_mc_fb_offset(adev) +
+			mc->vram_start - mc->fb_start;
 }
 
 /**
@@ -689,7 +695,7 @@ static int gmc_v13_0_mc_init(struct amdgpu_device *adev)
 	/* set the gart size */
 	amdgpu_gmc_set_gart_size(adev, SZ_512M);
 
-	gmc_v13_0_vram_gtt_location(adev, &adev->gmc, base, mc_vram_offset);
+	gmc_v13_0_vram_gtt_location(adev, &adev->gmc, base);
 
 	return 0;
 }
-- 
2.43.0

