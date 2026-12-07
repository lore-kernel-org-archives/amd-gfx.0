Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709AF606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 09:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IVZ/ZPO/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F58010F0B1;
	Mon,  7 Dec 2026 09:01:07 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012003.outbound.protection.outlook.com
 [40.107.200.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EB1410F09B
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 09:01:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cBYt+GQRsjwnYXRmwqi6Fx83YuzK9VihYnqghEbz1UnvA2Ea4IgkxjfNYqYWgxATqEG1JzAXLC3cKtYOnliWtiGm4OF4uCjPVNvLGHPMT7+wVOe+kplvBJhnuXXc8aD13vlaC/HKS1mNLYE5i6xmoPSwyuOtLFGgUMAE5hSq99ULRftAqx5R7ezG7v3HSIL4BeevLirpZqcV0XrJj1fiMKSUX9ojCww3D1s+IaP8mnQ7FXsUdQ5tmoZdRZZDM/7Jirts8kqw22oWhiHzbKbhDhmTRKAcjKJtZ9C0x5oZOQy3S+o64xwIkeXWe8mQAczrZB8qAfNxPH9qHucVcHTvGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O+wQLBzbFpY+V+fvoySP765yuBu53+Ed3oUgC/FZxdQ=;
 b=IYGGxPq0Vwk9ZN3DP06Wqu7LKJnsuIokA3VSaZDgT/uwwoMUTXPg15f7rGv+8X4vHSzPy8smXBjGnd1Fxv2mE0z4dpWj3uaowAkd7tYEsdfaCz52zgiRHjdIrK/UgFvsTlykDPNWi/yzdZt8bQL32V3JIW5xnb5M0d2WusOHnVTa9HXPa4PxyqBrz8Bg/Buz1KgCjjqmUs6inD5sJPDWQakuCpuwk/IsHzh/sat3o4Xz8G8uaK6vWnULbr/NBBzo6TklDL0nH2sqxQvOZGCPttobOCWyWC+9Vw/xGE38nRjLuKTvNilgT/fb/5XXv1BUMOwJXVUvcTqBlNozuyjDZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O+wQLBzbFpY+V+fvoySP765yuBu53+Ed3oUgC/FZxdQ=;
 b=IVZ/ZPO/3zE8ZnbXwrMp6yyhLwRWjDQn4+cTFU130YQVoYRpiFY2C2LkwVUYlaA+Rovt/0lxjlTzCg6MDCLgklEyx+GQeJbiYoIkp680Jt4E9X5+6HW553Q4dLGQcFrpbdImO1nR182SjJKZbYNvJQJEoT7S2gIUkjrtqn8IQng=
Received: from CH0PR03CA0109.namprd03.prod.outlook.com (2603:10b6:610:cd::24)
 by SA3PR12MB9197.namprd12.prod.outlook.com (2603:10b6:806:39e::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:00:50 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:610:cd:cafe::81) by CH0PR03CA0109.outlook.office365.com
 (2603:10b6:610:cd::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:00:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:00:49 +0000
Received: from hawzhang-System-Product-Master.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 03:00:47 -0600
From: Hawking Zhang <Hawking.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, Le Ma <le.ma@amd.com>, Likun Gao
 <Likun.Gao@amd.com>, Jinzhou Su <jinzhou.su@amd.com>
CC: Hawking Zhang <Hawking.Zhang@amd.com>
Subject: [PATCH] drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout
Date: Mon, 7 Dec 2026 17:00:34 +0800
Message-ID: <20261207090034.20991-1-Hawking.Zhang@amd.com>
X-Mailer: git-send-email 2.17.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|SA3PR12MB9197:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ac422b8-3d2c-42ed-6101-08df544096be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6133799003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Kkj+dhGDQX6O5PDBmVj4xQ+9fGSvV6W8kx8jxMSJb/iOY9IqYOJI+Rn+uUeMzyZOrOkJU/vFtBfVvedUN6293fHkvKi3LESc9sXkeEDqniz34+WIKqbK0ZYfpfwYFKyJOS1GjREwWxfKin/+IPPl33H4xUUSJAF704zO04/zWyGS1Lg8gQZNJVuClR6wiKDGMSFDeO1/IOCfj0xAaPV2gdkffmkXztKRCQ3/lBE+PYIZTn/7qq0P2d7uwNOhovkF8SZ0F4carN6fRG2hZam38THq5qsYtgJ/XaDVt0S2QDGhe1lK1VlXfDQ/k9ng3XkiNsQ7ObzjSn6bK1g6k7a+onEcgew1QroqEbwok5DCvQk6FYBIsKR8Rh+OMOMmEQGFJNXqmzqBmWhGcFSGf88tycYIvJpkb4yOJKOOWAlIGCTzJ0GMwTsD8u6TpLS4X4qeKxxT6/0/TUlmfPzKFoh7V7wLxvUepJXXtiI5IWb82mssCJw9oaaV3Kg3nMtrmTqiLZNn6Bq4crOIr/IDtGMillNewKrrXp+BDf4WF+/p02UJREgrf9CpPLP4A8P3gSude/WS2dFDLKSZa5kWZZRNCkNdL9c5HHvIUyxwK+snZHwRBQRvcGvzUIddQ384/aHMzRYdMvJFaDkH3wTOa6o5iTS9kdJ4F1gEWxi3HIp2Qcqfww+LTRXBsQWiSaGKMR3WDrPpsA06o+CTFlPID72AbQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YiX5fjhi2NZ8Ry+3NBTeX7QPg0oOSKMeUTALP5G8UZZwtZAXKRTZALfEw9M1pOUGiK7NABwF2xjHg0uy9ChtwH017PsuJRHkyB0HTrlOnmDqrt/2SLCOPlBxuvD9TU2pKIJSAro2MI5tA6w+E0XMrfrrpbsKTAvUX1xaO2RB3HsFcdebd5rNz0hhmajzhOBiaCUliee3v9Xt5qMSUiWBg1jrrtukEhiRXGChlsw3ULx+VYeZIq7rmHkGzgrpc2gVdsaFNJDN6Q9KjNRm6JTX7G/qQz2FfiP6tTQ8+cBrZpN5BpL9LqBNS79AjUdKF2tELV8UevTaCg7EDxfcwhEX2NwaC9vlWpjyQjv5P5ETWihYQ8uonnf4euJCiBOxt9xDj7H+1DghEw3ZpqSB7h103zYmhe6cwdUdhwQa1yMob+9EOdp0TSJWnozEIA4sb//E
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:00:49.3100 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ac422b8-3d2c-42ed-6101-08df544096be
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9197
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

GFX12.1 RLC autoload wait loop discards the return status
from each XCC. As a result, hardware initialization can
proceed even if firmware autoload times out on an XCC.

Return the first per-XCC error so the existing hardware
initialization check aborts before marking GFX powered on.

Signed-off-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 2b38a88c1816..81d390a5ea83 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2017,10 +2017,13 @@ static int gfx_v12_1_xcc_wait_for_rlc_autoload_complete(struct amdgpu_device *ad
 
 static int gfx_v12_1_wait_for_rlc_autoload_complete(struct amdgpu_device *adev)
 {
-	int xcc_id;
+	int xcc_id, r;
 
-	for (xcc_id = 0; xcc_id < NUM_XCC(adev->gfx.xcc_mask); xcc_id++)
-		gfx_v12_1_xcc_wait_for_rlc_autoload_complete(adev, xcc_id);
+	for (xcc_id = 0; xcc_id < NUM_XCC(adev->gfx.xcc_mask); xcc_id++) {
+		r = gfx_v12_1_xcc_wait_for_rlc_autoload_complete(adev, xcc_id);
+		if (r)
+			return r;
+	}
 
 	return 0;
 }
-- 
2.17.1

