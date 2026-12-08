Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB28D606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 16:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=10ivfDR0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CC1010FCFC;
	Tue,  8 Dec 2026 16:29:47 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010027.outbound.protection.outlook.com
 [52.101.193.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51E3D10FCFC
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 16:29:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KqR/6vk9nsU8ieOhW4zQfLhwhmxdJPgw82/zkBRrG9CT3bbK6c1YbhGeKpqaVnVNH2N+rvEkbtxlMpPzMiBNIuIV2wcUSay0v7n2w+gtqiP1Lz9gQ91b31IDdVprihT95YxIjTwgnebdx+9149ORP6LPUw48IgmBjRLO2Cu3oL9gRfbAUtlGMvMUkafZHRZrg5RK0WwQZNoFtG+ce4x6dUcFuxdgcYnihM4APW1FY+IlH1d+dePy4fRJBD8uJhL/MrKPDg6MVpfn+aSEksFSf7qQt2pQSo8kH8wG+B5XWvMY905hC34bQwebN7cF4NHRJeYdJ4lJgBUOXGVM5On1LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CAsv6Os4mQTocV3si+Bv1uGRQ9Mol8Lnjo0UEo+AIgQ=;
 b=mgmK4HSuAVGGRtothhWOasG8sMB872UD2OS+Fv1aCx1BliZO3xblJGz55htHOWkf7mLtTioXABV5B3LCj9TWk6VsYktNgvgUE+0RRvatP2PmYwc2jF/8VHMVmb38X8dfDDzc54s3Sddsp/6/6wkFSWwHxIJN5ICa2e/EAh3ubrvfJQq0+cZpUU81qqYXuINTwiaugY6IrvuAbBPRIN4VlaqdP9Envo+tFeqsapJlCen4qh4C7zPQfZWuV+Z26mNqYNTpPMEm+P6YixfpfNDLVdXlNGyLD6ji6VSfOwoC7K2zp2T+M4ld/7qFtQ8z6qulpmi1kkQEt8bY/ijJI3aPUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CAsv6Os4mQTocV3si+Bv1uGRQ9Mol8Lnjo0UEo+AIgQ=;
 b=10ivfDR0J4969zfDRiUOSCCsfA4Jk4q5S4jVd/+GTE/KlrX3K9Kl7G19dZHsfcmG1aOH9Cb2eN1Mk4ybedCkhz7+vPGawg59mAwfJ6H5g/Z3bZEYM8S4DRnhoQ+cmwl9JvjLdhMJhSBvOKyvZi1UukIVuI7sDevG7+ermdDyzv8=
Received: from BN9PR03CA0218.namprd03.prod.outlook.com (2603:10b6:408:f8::13)
 by DM4PR12MB7598.namprd12.prod.outlook.com (2603:10b6:8:10a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:29:31 +0000
Received: from BN7PEPF000000A5.namprd05.prod.outlook.com
 (2603:10b6:408:f8:cafe::f) by BN9PR03CA0218.outlook.office365.com
 (2603:10b6:408:f8::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:29:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF000000A5.mail.protection.outlook.com (10.167.245.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:29:29 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:28 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 10:29:28 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 10:29:27 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>
Subject: [PATCH 5/5] drm/amdgpu: skip VM inv eng allocation for schedulerless
 rings
Date: Wed, 9 Dec 2026 00:29:21 +0800
Message-ID: <20261208162921.1228495-5-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208162921.1228495-1-Frank.Min@amd.com>
References: <20261208162921.1228495-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A5:EE_|DM4PR12MB7598:EE_
X-MS-Office365-Filtering-Correlation-Id: 620f7e7f-e1bc-4b43-8771-08df55486f13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: SCpUI5kaU/YgSJHLWK1hQZOF6tIVCrVzwEQ2wvpUMfbnfWGFV7la4vYS2b/ICfeQ0KiFn2r3BVcDTDP4YtGSbDY2STaa3JfPWxfFXPae7v/P8Ctv7U/WPtQ/30Zoe6ywhqyz4PwA5lND+ccqI0ADOL1GcX7kyJJr7liMabjcqXEXAKrdBxEUCJCMGyRwdxGCNPpqiH+9gqwbf1gUPJRd2Wg43Bea1t9ZMsH3oyZtfxIVxLiwVbaCtI2yH7eCVutok6aBkViHJvbly/8qmJNouX4en6XHsm8b4ZABLS7dj6Nco3ub1D4NBNVt1Q6tlovPEORwmCIh2klc7Hz2Y144fYLANqRM2wS05qr6VAxWrJAfxb3s/wfyxf4V7HAhydKM0g5dPytperPrYVEelPhoBg+sW/+sjBNDHgWNbFkdSSlNs3aR6x6nWtxbRIVWe0p8U4zvLhmXhukhu373xtwnU3P6I1zVA9KNndIOQLjC1iedNPOLKKLiIzd6ek1rhmuAQE8onBUp1EJ05A8VPMoVgdtX94F8gjnKCsiGeUs3o1uJNLyXKlmUKREYBESWX4SM/2BLduSGTMUDIbFw1amrSnCs2m/SquVBzL73V1vELCuxq7Y/GzTNpop8/to330YiEJCvPRSuv6LKfy/YLwkBi54RuHXPKzG86kczloBRHxsF6o9h6gE6t7YCgsx0dsE1PoP0jKwbwMiZ00YhGAG7Dg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: j8bDfVoWXIjERVm05NOVvcIrBxiI/2MUY7CUfLorEI8yyCMjBXEuVXb37FG5Q1JglON0keOLXQpWJTPvnRdwH/xFwEhGk0Ac6arTVC02mRecxQ0QcGeX0hChD9WdDhaLev6EhYS1EYw9jM0y4GdrPlD1WbJ7Cx7tQWSWcqusdbzowsOKfoz21e7EKL2bkaGsFusrzZNSt7/nZxD1TXoZ/a+w7XN73GQDcMeulfsIBrbKNxObOawZrt0Kuo1eVtlenZr3xzJetCQ2wojoHiv99I2T/p56krz80w4KFZofRef5yPtaQAtBspr9v11KUieEacklZEYRvmXfy2bQiCVEr0xerEsNOryBk7S30GKsV/EgXjRNWt7BFOU9bYFK+rQr6/wI1pFAWXY9+5xgTnZdHR7b8fegvj5b7bpwJHZWe7YOLRCDXQw/gDt5rfVNAzrX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:29:29.9020 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 620f7e7f-e1bc-4b43-8771-08df55486f13
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7598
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

Such rings never emit VM flushes, so check no_scheduler instead of
listing each ring.

Signed-off-by: Frank Min <Frank.Min@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index 7c52c91f3178e..9ed039991ffed 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -666,12 +666,7 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 		ring = adev->rings[i];
 		vmhub = ring->vm_hub;
 
-		if (ring == &adev->mes.ring[0] ||
-		    ring == &adev->mes.ring[1] ||
-		    ring == &adev->umsch_mm.ring ||
-		    ring == &adev->cper.ring_buf ||
-		    ring->funcs->type == AMDGPU_RING_TYPE_KIQ ||
-		    (ring == &adev->gfx.gfx_ring[1] && ring->no_scheduler))
+		if (ring->no_scheduler)
 			continue;
 
 		/* Skip if the ring is a shared ring */
-- 
2.43.0

