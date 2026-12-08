Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873CB606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 18:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P+WLOvMs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 240CE10FA60;
	Tue,  8 Dec 2026 18:10:30 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010004.outbound.protection.outlook.com [52.101.201.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B08810FA66
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 18:10:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jEf48lRVib3DAM/KuWKjffqJ2GyN8MlXu50epgm9kHq31fDnXkF+nvhMurB1onsuFUNux1motskWTA/TrgZoJ8lfGGKpmY+PlbuznWXHwi60kOuD+Qjxft4KGZMDDu6Vpa0XYd9rAcAQGvKXlszXKsYgIJ0wVYjnOJzl9tk95jfPcl+ooeGdk6dQMIQagOY6yVmnvuHbPVPoQdHTUaQ11s1lzEcobIHe7TLR9WxSqTaqQG38hjUWj72Blp5XJAmvKdXqeHL22Pozh9dFXyOQ3+mWX6G3fuwzvdzOJsXDEMOwYxSp9+OrFzzqFzZKtaLZyuVdKkpWvbaRJ2ZfrraK5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YsM8fMe4L/XduoQk4iSq1Q1GLhV/e8w/21W7nXU7ips=;
 b=aANVyE4gW3O/BI41/nGwXjj2AsgfpbEKeLmMfr3slmth+Iidp/R8Xaxn66rguke/fxemGvD132fCjR+0VwpGRJqQDiVPpgxx1W/zIbySsORHlQEcN/qWB9myslciW9Ng/H5pGmRguc0GtsVFSFjsol6cp008SbE6dR+8kokAwoCNRJOzgeDGSsLbKSUZ7pI2NNz9ElU/ZMTS6jfipyemokiP8NSAxOmr3buwy+Ww0wiWULAua3oTdtB2W31xIpOUcp1YAnVsL7GaYmSrYQHFKU1oZVooL27giteLEDrhu3/jx0xPBJZBfP4PQYt/4jtaRYyCgbqLHN+Z6P31DdjTDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YsM8fMe4L/XduoQk4iSq1Q1GLhV/e8w/21W7nXU7ips=;
 b=P+WLOvMscKRB0t/5zTem6h6GNcexsojGhoUkbbpks3pNybiUILTKvm2J4YWJ71429drPdfRGzbjSZ5yCenauQwlgJcW+QzaA0G6Fal9fgRqaWF0AiZyQW81NqOgJV47EDOWoJkogyHn5lyVDwB4UXxnHOc23v3BfKJU0V7YPXpw=
Received: from PH7PR17CA0034.namprd17.prod.outlook.com (2603:10b6:510:323::12)
 by CH2PR12MB4264.namprd12.prod.outlook.com (2603:10b6:610:a4::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 18:10:19 +0000
Received: from BY1PEPF000264B3.namprd02.prod.outlook.com
 (2603:10b6:510:323:cafe::9f) by PH7PR17CA0034.outlook.office365.com
 (2603:10b6:510:323::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 18:10:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF000264B3.mail.protection.outlook.com (10.167.242.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 18:10:18 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 12:10:18 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 12:10:17 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 12:10:17 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH] drm/amdgpu/gfx11: disable gfx pipe1 support
Date: Tue, 8 Dec 2026 13:10:10 -0500
Message-ID: <20261208181010.1883998-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B3:EE_|CH2PR12MB4264:EE_
X-MS-Office365-Filtering-Correlation-Id: a7dfbaa1-a7d4-4fcb-7788-08df555684a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: c6iV3rVDYLF57Nh1jRtMSdhQ/DsxRaHI2EGqb964z03X5KxqeeDxJJ5Eiz4euAp7jA9slojiFzpZx8q5txVwlH6Mdw7iv8+R9jxlOu0tLwQgh2favJI81r9adZInnH0viky5ALhJL1cROufZO5134abK0tdw2/eELyu4XOh/yLB56E3OXdA1N39vgahmwCFK1pn0YSmH+YE/WIHao6LLkm1vzg6d+CiHGPlRcU23Hl8tukUdjMizBz/ItzqTDIZON5X8dS2o00POmQfOU0D5TX4Ok0HLod+xdZRKboVjWrjLlW9Md5KU8/wRdlebVb7aVT+LqMvCX7LrUvfhYem6Y0dGnFz9caLhUjJVfRaB3BmxzwkQMp/H7Z9SRyN0nbF/0U+0P8wyCmuLt9rt7qyFngkkQmHsRCCslSLfd1iQlkwq6sjkJ8hP8F8Egp4nioLOWDDVLfFk7tgAb+uyEDNyDCqyhTz2uz1XA6fD0RWhCOdv0OMWoUNeYLztCzhLAdSX5Qu6htZmSRd32ezqY0mX2mZUR4msoippcPMBZygr+TGfjbdBp1glMRIdH04N8uzaFyDIUG7evQcRwNYVpJaZtel1YXhhMTW2Fs5nGXW+l4NXv2W2LDQooEYR8/kfrmNkUNFevdbXL5YCtmkmH9jz5w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: m3FijjO5kJhyxADqjtWsK1aUv3ckiFVbPfvbGEjXioyYlP+dUR9j9uGMdoem4Pv8e6ag2FPKbHgmPSq4OaTiDYtJGwV3LUoo9xEFleksk7Op0oDX0VvNXpmMcGILa5itFdZuW+ksRztENkHIMxT7FydT+51n+Cz4j0KkuR0BEkpNi9D3gwxhRk8a65QTdirM2UvDvrVZg4Cue3F0SialQnkSJztrmqpF5eNNRnewHrMitzZShJcbNmKjgQU0UV5VKb0OCsGLboHV+AxId6k6A65fgrlimk2INHvtFR9L+fWRvYK8uMrljEfFLvgKL19I6kAcY+qEZkpcjdFuz05+GBwyxFntJ2g4n0CEEHnyvGr4kxV9fRyhBFM7mbdHlYYo9M3fiJEbrOafV4AmNvemHWifLyFDyk3q+MlmKa4xPsCeQPNBELOj7O0DOwCxAFLx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:10:18.9398 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7dfbaa1-a7d4-4fcb-7788-08df555684a3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B3.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4264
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

Several users have reported problems with pipe1. Since
other OSes don't use pipe1, best to align with them as well.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6107
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6241
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6220
Fixes: fec62b5e1425 ("drm/amdgpu/gfx11: enable gfx pipe1 hardware support")
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 89ba11a144ea4..802506f6e0f35 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -51,7 +51,7 @@
 #include "mes_userqueue.h"
 #include "amdgpu_userq_fence.h"
 
-#define GFX11_NUM_GFX_RINGS		2
+#define GFX11_NUM_GFX_RINGS		1
 #define GFX11_MEC_HPD_SIZE	2048
 
 #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
@@ -1692,11 +1692,7 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 	case IP_VERSION(11, 7, 0):
 	case IP_VERSION(11, 7, 1):
 		adev->gfx.me.num_me = 1;
-		if (adev->gfx.rs64_enable ||
-		    adev->gmc.tmz_enabled)
-			adev->gfx.me.num_pipe_per_me = 1;
-		else
-			adev->gfx.me.num_pipe_per_me = 2;
+		adev->gfx.me.num_pipe_per_me = 1;
 		adev->gfx.me.num_queue_per_pipe = 2;
 		adev->gfx.mec.num_mec = 1;
 		adev->gfx.mec.num_pipe_per_mec = 4;
@@ -5338,16 +5334,7 @@ static int gfx_v11_0_early_init(struct amdgpu_ip_block *ip_block)
 		adev->gfx.num_gfx_rings = 1;
 		adev->gfx.num_compute_rings = 0;
 	} else {
-		/* rs64 only supports one gfx pipe */
-		if (adev->gfx.rs64_enable) {
-			adev->gfx.num_gfx_rings = 1;
-		} else {
-			/* FW doesn't support TMZ on gfx pipe1 */
-			if (adev->gmc.tmz_enabled)
-				adev->gfx.num_gfx_rings = 1;
-			else
-				adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
-		}
+		adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
 		adev->gfx.num_compute_rings = min(amdgpu_gfx_get_num_kcq(adev),
 						  AMDGPU_MAX_COMPUTE_RINGS);
 	}
-- 
2.56.1

