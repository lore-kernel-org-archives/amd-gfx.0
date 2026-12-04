Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE83606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EWHqCAhX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0E7C10E1B6;
	Fri,  4 Dec 2026 14:24:28 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012037.outbound.protection.outlook.com
 [40.107.200.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BBE110E1B6
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 14:24:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dtwycBhfhMHNyN2AtENOiH+FuD2wTpJntc127oBXQzC0QXbSCEkCCI/xWY1eBMbkjkHXE+/IfYNOPw8jKd8AClmFC7s8Pc6m2GiBfe8CSJXTjpP1rDV9tocXz24+GFKa74khf9wPAT1ccHCkgN2bDPnSBuaHwVUla9oa+kSC3gTE6C758WCgiO+mAKDMfv8fvlbFTz5QntYH65WRsCTidRUTB2twWL9SsgMSRmAY8Gvf6mjkWPc9wOPqWH9STkbW0Lhyr7kCHzvRLF1FgLPVDk8WUd/xsOnP12VRCKKzCpJRZO0IoXvrMiUNez85/N50Lv65rZKwMCap4tHKBeBIPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s6xnYH5+9j5BjzQkvaExFOqV6PWaiflbwYJ9IdUo4eI=;
 b=w850pQoXxq5t82o2c3tYErCpfmYHGVaTd1MkxvFR6SQbDmeH9RgyakEBmX9GoykczSiIi8pI/afJrebJ7i2zPapSc6fsGfmJHN8TlREZzkfv4I8RvJ2lPTLvHE/6bqcoD04kiEPZq0ho51cGCPg0BWkFZnftFIBcVDr95w4JDDwKtKKqs+PZS3aRi5I3i2uupBt8RTpfVpWRdc5XeIEw+Y/9vE1DMtsWYnj0a8dTEz6vmsn/mUL7F2H5giCopKDxAg+4Ll0WI5Wz4aPFsCrpgRUjf9ajBbw6NUcG4j+ytpaXsXEajZqm+EbIOoophxWPB8m4fRgiDya2MYxA3PH2gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s6xnYH5+9j5BjzQkvaExFOqV6PWaiflbwYJ9IdUo4eI=;
 b=EWHqCAhX/SZjZFh+1BoY3y6E/RqDEeKMZNfqysd4p8/ZaFz0sStUmJScQDxIjhp5oTAb+mB29ewQ9ArJJZX97NH2nJM7VI1h0nQ7VE5hrno3PT+F5c5o+peIWKLKCSfU2n80hIisHzYPhElqlPFvhoQp1SRzXWQTr0JHE44IUco=
Received: from BL1PR13CA0290.namprd13.prod.outlook.com (2603:10b6:208:2bc::25)
 by SA1PR12MB8723.namprd12.prod.outlook.com (2603:10b6:806:385::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 14:24:13 +0000
Received: from BN2PEPF0000A893.namprd04.prod.outlook.com
 (2603:10b6:208:2bc:cafe::95) by BL1PR13CA0290.outlook.office365.com
 (2603:10b6:208:2bc::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Fri, 4
 Dec 2026 14:24:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A893.mail.protection.outlook.com (10.167.248.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:24:12 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:12 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:11 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 08:24:10 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Subject: [PATCH 2/9] drm/amdgpu: disable gfx 13 pipe 1 ring
Date: Fri, 4 Dec 2026 22:24:01 +0800
Message-ID: <20261204142408.988734-2-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142408.988734-1-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A893:EE_|SA1PR12MB8723:EE_
X-MS-Office365-Filtering-Correlation-Id: cca95040-403f-46f1-1f2a-08df52124496
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|261026121527099003|56012099006|10067099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: XpeKEngwMJm5z+mKmIRYPZMc01jQgnefkrw7S0zI4yHe7g0bepkVdNa8gRl7ObNqwrpxALLKYeZZjasb6MLYeC/SeencP1mMJ8qL8XF9PfD3uA34+4C6TNoeZ+BP4GSLe1lAw76mRZ4DZpiq/McGyecskHxxwAAnwwDkyvd2iHtMHNtORKK31KJVQ7nhBuTWFruwI/8ea6LLIhHWuf/cxRcBe3lb5BMnaXS86CL3y6V5W7GzFEZpyLTTkw1gH6H8Y0KnynbE1s6xcYDWNDT3skEzjV/0yi/CRPWjcNcKjuUH0IXE9RLtbjgxqHmZFMDGMOFzTwNA5H0tUkt5WYPC1xf2bNjUugB87ASJtEm5BtxpBz/USUf89t2hfEYNbq5uZeC4Wvi+bx4KeyRB2WkUYZbaf0I2X3XJ5nuwOTaI6yLZzJnN6fVVNHcF3f/xqHF/6ttt8CEHmzlicA/5rgPQczPsBZH14Aw9WvOEBb8enQ8sDogubrbXej/ydTouZPBblDU6PKzWiNIY02cEgsS0fFEaFZeQXKun3XxTedLdnUuLzGlRxGXCJfPqGiJn2caUsKOUCflxzj3tsDeUqgE/tffcKHQAEI8yjYnTpvy7q6z8UCug/ZXsPCYyzwYq0dBq1AYRhMkzEvRBiiwK1zwPpXgRcYoJxJgEz2jGplTmrW30jIoiWMYfgztYGy0onkydnOZhPhFNLd3kRbSQ3foFow==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Gu394fiXbaVQ1bjKxbjDbDtem1jXVnOwtCjXiVhqWMS6rmkdS/5xHIg6i7OhetPhtBxwA06dGEQgpRzrz0OSz3RiT5oTnQpK0mMzBGf9Fl10KQKnG28+BnxG409l9jAKcYm+yIik3V+958oUkW38Ivy3hWx+zigdhEQ0AC4o1GA0BtUcYo7DjfCuLx+s37BXfo+kk/OiBj8nlZKNubbDqcgd6SmcdqYWEXmEMfgmmNPpc0dlGw2bUSzg++WmRi8blLZIJtciBK+31OTf0xc0V19Tm+Yv+K2ZGeTZDh1+CnZTskKyKkmfoLlAt/C8lwWGpsxYY6FTpzfLZ4WBH/rr4wy6319gi1CYYQpGvSoYJxQJaNmBIZ+dNjCtv8TH05uh/xVivbJaL41hPzh+m5JN/yTPN8voZ5JIzhkXLQTd14WbeXuV2IxLWGFvqrXq3gPL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:24:12.3056 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cca95040-403f-46f1-1f2a-08df52124496
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A893.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8723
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

Disable gfx13 pipe 1 ring usage from the driver.

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 3 ++-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c  | 9 +++++++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index 75c3ded068db5..1a1d176357b30 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -676,7 +676,8 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 		    ring == &adev->mes.ring[1] ||
 		    ring == &adev->umsch_mm.ring ||
 		    ring == &adev->cper.ring_buf ||
-		    ring == &adev->gfx.kiq[0].ring)
+		    ring == &adev->gfx.kiq[0].ring ||
+		    ring == &adev->gfx.gfx_ring[1])
 			continue;
 
 		/* Skip if the ring is a shared ring */
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index c06fa6b9b2991..f0ac919a43480 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -990,10 +990,13 @@ static int gfx_v13_0_gfx_ring_init(struct amdgpu_device *adev, int ring_id,
 	ring->ring_obj = NULL;
 	ring->use_doorbell = true;
 
-	if (!ring_id)
+	if (!ring_id) {
 		ring->doorbell_index = adev->doorbell_index.gfx_ring0 << 1;
-	else
+	} else {
 		ring->doorbell_index = adev->doorbell_index.gfx_ring1 << 1;
+		ring->no_scheduler = true;
+	}
+
 	ring->vm_hub = AMDGPU_GFXHUB(0);
 	sprintf(ring->name, "gfx_%d.%d.%d", ring->me, ring->pipe, ring->queue);
 
@@ -3658,6 +3661,8 @@ static int gfx_v13_0_hw_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		return r;
 
+	adev->gfx.gfx_ring[1].sched.ready = false;
+
 	return r;
 }
 
-- 
2.43.0

