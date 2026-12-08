Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AE7606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w1aUyLnw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A3E710FCEF;
	Tue,  8 Dec 2026 16:29:36 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010014.outbound.protection.outlook.com [52.101.61.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E64510FCEF
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:29:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qndo75Mvv2JmBN3aWBIlFYarGqMLJPoc8w6dNWzM4cuNRujbNllKNbbUsI7t6QQk9Z0kEGxY8if+YXylS2zB7XEWSAW6x0laBhBydeZ+LUpzsNfd1xVmA63x/ZrhhrCOuIAcp6bxyFS6MoDhZdv2ddiSsPu/gdjrxn8lMlhZ8mhw+yLbmsB4s3pGI3GUP/+GxRYv0wTypwkI/3xJ24cHg4aWvbkS4ST7wxRQhLd2jCuGF0tPxRpFY5uP01T7xuvJS4BbbIQMhaRb7XFhhCH2Ll8W4+8p8bfxNlBrPkLTWVVROtszccaUr13iysYmczUbHwu9KTTO99KTN/jO7nh4Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NLDQZZ+Sotj/a9HNquB9wGQdlbQXoMquLEBHxkuIsMw=;
 b=ekdIcroBBeWnK9o8QpL171xJGBzQZSP6b4kJu5EpLLilzOlyYuep/4rbRwrOpAQ1MSRwhbiNt8oLo1CIAwiVHrie0dqYACZvR6KNncqFOSuo4yqieEt1uss8B30vN31GLamqIVOq70cTqAkwxFrBbsVaq3zYic0DkOSc4f8wQEiaefknzyqa4n5i4t56zrDlPmw3WjIjC/Fms+PRlMiNVJCbV65YfFhPoL+ccjfNHkpSsWSWV5pmNs5dtFF5NZfyY+7QMTrYx6kkeOg6jy8R21nSVxjv5Heubvaf6KUV2niVhjHKM7GRkiRnDi3s31iAvEvreZgjdn57iTFn6tEndA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NLDQZZ+Sotj/a9HNquB9wGQdlbQXoMquLEBHxkuIsMw=;
 b=w1aUyLnwnlNxNGqWITowtL/+FKpUTq2njuicJhQQ8wsDO0RgZvWdrvfleKOmzQpRB+1o0ZuxDmwXQmEDwXgYDS2R3laulI5TKJFwXpQnFYXlxcd3m7lHZgoXVrUh+lFvbDBTALBN1P6rFK5USuXnVbVc+tXpEvkJp+XdO1fnSfY=
Received: from BN9PR03CA0972.namprd03.prod.outlook.com (2603:10b6:408:109::17)
 by CHBPR12MB971693.namprd12.prod.outlook.com (2603:10b6:610:340::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:29:25 +0000
Received: from BN7PEPF000000A4.namprd05.prod.outlook.com
 (2603:10b6:408:109:cafe::1b) by BN9PR03CA0972.outlook.office365.com
 (2603:10b6:408:109::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:29:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A4.mail.protection.outlook.com (10.167.245.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:29:25 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:24 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 10:29:23 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Kevin Wang <kevin.wang@amd.com>
Subject: [PATCH 2/5] drm/amdgpu: Fix system aperture size for gfx13
Date: Wed, 9 Dec 2026 00:29:18 +0800
Message-ID: <20261208162921.1228495-2-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208162921.1228495-1-Frank.Min@amd.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A4:EE_|CHBPR12MB971693:EE_
X-MS-Office365-Filtering-Correlation-Id: c339af81-9c91-4054-a3bb-08df55486c34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|10067099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|18002099003|22082099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: pweUzm176bCyWr+R58TdzwRq/GMgUDdz33wMaFRwGBb/0+66LSLhov9cBC67twVtkGW9Uw1/vsNCxmyZmuXeZSsBovtDAX/L4rzSBASKVSrTveCh5e2rYqXdpQSe4SQ8BNaoR2/uTPu6h5r+tHh+0b0Ac4IckKApjZhpmIq88u/uLO6XzqKWZiXbELZcsuyFW0ddVha45O5ysBzXrp4+rog9sh4WD6OwFBEuA1a1bicF/WNBHkgBAGTFP1a11LAbFLBPIOqHueS9mbV+8N7tnQUHPM91K1OlKETs2qko1DLXLcQ65OtDn+LsRzWmE/SqyMwOw8C/luM9KoYhJ8/VroOMMGH6bYYojCrt6QK4ztBEngZMij6BkHkqXlKcS+rG2OvpAhXtYsLIRwUn6yA/oipycAyZRMwfdyjjTdLIkWjsf3ur//FHzYheAA8T2/KFEYXdlruGm5vNws3SMaynrCOlqwe56bn1TpQy4/pSNR3ZwCd1QjJ4z2mnI3r36rL6bVF1U844Z/uBUE1z64RjH436vhDDR8oWoz3ajUV0iDRh0mgXCLJuO8HyvQwIpUhKEfmOr3t8Fe+9RmnOfnr1Y9+ej8RBAmgoHPWCzT4S/hA5gxEZKJwvuoRwzQWU1yjf/QvcsbK49Nrg5lnOxTZZPS7GMF2ogDzyhkKFEtxPputgl+Neyj7/uuHh5D4O40FcPitAIhMGqwpI9v/DxLtIzQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(18002099003)(22082099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9fWbapfOR4lZzUMPACiQ+KotQ9sOmvbvJ0QMWKd7idCU49vv+hh+oGpT0h0SDJClvXSZ4MhGAsTUsT67sciJ+Vy02lTVuGCkOPGsKYKeygankX7iTTgjIVZJ8w9IYIb0HNv4FPY6zGNLWTbvP88Q2in/61jdaxCZwM4H5DVIAqY559ddtoKnzMsv1vxJpSmO7Idi7swjtnHsVSvQiVhJOmmOzvVZEsiSPFsgwrqF6Q6LiNospk9I/wpP3YQ1ATwYu+ZR79vXOxI/dpmL7x7i1FILxcJ6kXl1Gcm1WIxKaOzGg1Y5S3/p4WfUoBG4nUQXosHF4i3okFk6tXBMOfvUsi6kEp1tOpJwKqazwLPdIVq0dUgTStn0m0Qfvqv5s6vBFzPMefiLjURKeABQvemMiyCVsbsjHwpOXLX0ZUxSOx3eujwevTB0TmMsKu/EU8tb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:29:25.0855 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c339af81-9c91-4054-a3bb-08df55486c34
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB971693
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

