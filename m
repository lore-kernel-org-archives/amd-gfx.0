Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2D3606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mMcizN37
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AB11112588;
	Wed,  9 Dec 2026 19:08:37 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012034.outbound.protection.outlook.com [52.101.43.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8ED0C112576
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:08:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AU582rDyQQTQDZdkH42RKNCc6t+l/B9vUbWqUsntuYT9Q+XfP0k/u6scwKtQbIeOtu9f02HOdMCw6N3FhRKModyV3CIJ3tf3RNum0jSLvik8mbbWl6bja5Qw0tgpLSJhCNRB2bltwH2K6btlTEXL3KFAI7MLn/EhUCbPRiLl0HBMWPk8b+P8JtOOcZ/QvZjy1BUxbyp1BPYBRi/sNx0M70dxYoi14WsSxzUVlaAq3mDTBHaVl3WD33CzPW/zJkX1RzaAxwTnoZQXlOuufWVA5b8j1EHoJVz2rSZe1vh+k/Y0+AbM63Iz8ZrqmLNpN4VPFim/Y8kiGkwtnKqBasGsTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EjkdDN9aHU9SSuntv7PLuBcZ+eiUGWLbpITHdGW7swA=;
 b=u1Ed/icAcn6EdXU+TgMd38izvLXzJS4wsegkS/v+3i01jM/CArHzh+sjPWaH4Mg+Fa6l/TL8BTJwSTlARWQQTj3+CJQWcmCTim5Himo7k3PuqGL77ILTFdpzMpQWw2VbrYPvmGZX9wiPDa/6f3n5mcYy2KY54AfyWIz9wOFsYDF8GnV65OWzdoGDjnYmBkIQ9wDjXAnz9FYywpKLYg99hO/ZLmGQWPqSHyuEgOjDnt1/TApSGDW1DknWFoEgC0lcJbUqrtZVo+3WTLk9nzVsV5zm5OJX4zhOs1l+BZH7JxnKIfXWAUG6lrqV/7q6BK7vzUjJ/G8AJMje81oDLTwpsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EjkdDN9aHU9SSuntv7PLuBcZ+eiUGWLbpITHdGW7swA=;
 b=mMcizN37lyOwQKX+SVm9GxDBuncEubWhtfvIC07UjAupMt9YTy0W2185rtWjuO5qO64e9r0L+L3Mbb4+9hv9ZG5tncSbjhIvbqb2oJ5kIFhh8KVEwNLznn+FIZC0y1uRIcfI1j1W/xhNDd+NasgaXo3Hmc2AJMIgSUOLfrahsAM=
Received: from SJ0PR03CA0129.namprd03.prod.outlook.com (2603:10b6:a03:33c::14)
 by PH9PR12MB145095.namprd12.prod.outlook.com (2603:10b6:510:415::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:08:27 +0000
Received: from SJ1PEPF000026C7.namprd04.prod.outlook.com
 (2603:10b6:a03:33c:cafe::82) by SJ0PR03CA0129.outlook.office365.com
 (2603:10b6:a03:33c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.569.12 via Frontend Transport; Wed, 9
 Dec 2026 19:08:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026C7.mail.protection.outlook.com (10.167.244.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:08:27 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:26 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:08:26 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:08:20 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 08/52] drm/amd/display: End the connector list iteration in
 trigger_hpd_mst_set()
Date: Wed, 9 Dec 2026 14:03:56 -0500
Message-ID: <20261209190716.1867917-9-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C7:EE_|PH9PR12MB145095:EE_
X-MS-Office365-Filtering-Correlation-Id: f7bbc60c-24b6-4b00-813d-08df5627ce3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261022105027099003|261102123227099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: /4mfvDc5exh9lr/3AaB7fxFOxXw9c4hh5ac7cJ7senVS17EdgfXUcObBPuh+qzdYYpsfwqiiX23h1H5oSQwi29NX1J1tIRvbHYDXNJfBL1x2ZSBbzRz/oCOSxUw1qPZj5Ockxu2otMMhnCXL0C+DF+U+6X0sk78Vtxi4nB2h9GQ9PPMaMQxq31nx0GhNZIjW8PVUFvBPZBEjAQaMADykVqCfSpC0Ta6YgczfEF8I7kbf3dWBjQgjsqtXv6qSkIoFkFHsGS8Gz4RNc18gb6Gt74ZV/7EpNVM9mwoKIykTgegnZC0ZLr5bsHLWTbQVSKE7aFoyVZyH3wOcGNqeRbJC9/G67hE20S9dFKaXJDR+vX5J/DuxhtdD6E9PM91Vj5UhMUHErvd3XTN0O52Fno6Ez1yeatP1Z2Nr9YX675HTog0GlJyVrMovQEaKyT6tTmpf/G23w4mpaXIOK0TkJJ5/TtHvJU3r9DTPkfov3HjASwXdVCqZ6hfMC0sF/2Ii9esFDhHNQwQwS+B0/NCEIRNosOg8E4qwIFWADrABe6K4+l3miOrXcNp2XxCLFEwCZTmtwacG+ZfWp6xwjIeiqBDTMaJ9PbF4Fm6couIXwUCdTy1eN4EYntF7CNLsrEaBd0DJWOrm4jrxQ7GLl1Rv1iQqwESEE40FfS6tr+tTqcV7AQ5wgIfUFAScFfVzAqtAjPtPPyXCZaABvPkQylqT/fzMWw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dwNiOzScHrshhjy/kPr276PCtwnx04GrMDJN5+eNBH90o30X3Ke7xoc29rs3mzjKif22VNMK+Rvq10zNsxZFr4nhjMYgsFJ59/2Y/NfjBtetrPdCp0aqJyQ0A+s2nUe10WMu+bcmOKU3GxF5qBV2olBqx2wVd8CqGnPivaaShWoD+4bMVP+wHHaJpvQLobwGsQcsQ/dw2I3iJLHKTO28QBp6ScZxffLZQdH2IlYI+H2udGygZTcxMVfsRjBlwIBr8eVuQUGdjWOyUlONDUVTk0wX5zA1j+D7eeZbTf6dfIqtwmPxKPvL/azUrU8+XmC7MKnnWAhoxdpTbzhnKPIY/tkS3Ovew53yInKNpxMM5E2OPjJcHzDZ+c4cffpxQHIFIzUljc36LmcaoPdBZUXyrD5Noaqgm8jBBjtz2wvntg6Jn71huSNY9hC9PnyVqLPU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:08:27.2733 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f7bbc60c-24b6-4b00-813d-08df5627ce3d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB145095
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

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
Both branches of trigger_hpd_mst_set() call
drm_connector_list_iter_begin() without a matching
drm_connector_list_iter_end(). The loops run to completion, so no
connector reference leaks, but the lock_release() done by _end() is
missed, and with CONFIG_PROVE_LOCKING the iteration stays recorded as
held after the debugfs write returns.

[how]
Call drm_connector_list_iter_end() at the end of each branch.

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index e4740c3fe41b..301ef7351b18 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -4387,6 +4387,7 @@ static int trigger_hpd_mst_set(void *data, u64 val)
 					DRM_ERROR("DM_MST: Failed to set the device into MST mode!");
 			}
 		}
+		drm_connector_list_iter_end(&iter);
 	} else if (val == 0) {
 		drm_connector_list_iter_begin(dev, &iter);
 		drm_for_each_connector_iter(connector, &iter) {
@@ -4407,6 +4408,7 @@ static int trigger_hpd_mst_set(void *data, u64 val)
 			memset(link->mst_stream_alloc_table.stream_allocations, 0,
 					sizeof(link->mst_stream_alloc_table.stream_allocations));
 		}
+		drm_connector_list_iter_end(&iter);
 	} else {
 		return 0;
 	}
-- 
2.43.0

