Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E53606A32F
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0x9GJiPB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3452D113947;
	Fri, 18 Dec 2026 18:28:27 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012047.outbound.protection.outlook.com
 [40.93.195.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EDF4113947
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=he7ULmKSsPg0PNjEoGaFjPt4kW6y5+wFJM/Va7rAg1CiYKsHlK5EyitIzAgMDSOeJax8gjtcPQ8NFj9ftUbjXaD1TE+CqMqphp+dT5ihftGltPpHuuA+S5Tx4CCdGRTHReGUU+wk6VsIDI2WIS15LEOYa0m/V0zYylvumnBi+4QCIZcgePBhwvbN0mq3ooTtXS5PiPgihh3sTwNK9kJKDLbKgdWO8rTTZyNxlvoOX+bm1uZDi41yPhrhsZ47E1pR4k6j17GQWMiQqc8EVed7+1Gy28jJS7LScmQF7cqYZ041LBD6YlDfCESZFpW1bBb+aPVRjuUxuUrAAuTAayMYZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fb4JYrWKyRNqL/OxkURq2xVv+Zj/CFOZTYNq9DByvT0=;
 b=f9Q48xmh9iTYS7EJaR9EO5gZcz6I6ohoLekmYEONSLCH/Qu0RbvQccKiXdjiTdh6wUm6FkK9SJsg5lHg139yiOhlGiU3sSRgRlcjWVB8+EabTk0l3OlmKsgtHHLACuJN0ixKLkObFrpY+96ESF4Cw2CQ71wlE+eS6FCI848bCd3yUNvP2VWVisEdHjgt3qSMQXgEDVBhTfp6wgklEUJb7p7bmkZt9hLNFbnbJHAAPXsx7q0J+G0v7Z8Pk3j4S5ybC86d7O+4oxTAMnmzXs830RzUtUbIZvmdECJqfEtObCg5hBNxcCZVoZMEWClbWwmJsMleDKZmYjIIvhPZerf5RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fb4JYrWKyRNqL/OxkURq2xVv+Zj/CFOZTYNq9DByvT0=;
 b=0x9GJiPBjEdpLaXQJjoWIscUX+iEdp0D0CUxK5q22P9wwA0TuGs854xqaZ7NfddIP2163MNgBkp+ILfT+jMD88dtKsUVDgT7TecWjk7rxMXNBHnQIos0fr//ptEsKUzvhg3H+BBbbwAlJH2tZNwRQ3pHGONLJybbVp3QK1baHyI=
Received: from DM6PR04CA0021.namprd04.prod.outlook.com (2603:10b6:5:334::26)
 by CY5PR12MB6179.namprd12.prod.outlook.com (2603:10b6:930:24::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 18 Dec
 2026 18:28:14 +0000
Received: from DM3PEPF000265BA.namprd04.prod.outlook.com
 (2603:10b6:5:334:cafe::54) by DM6PR04CA0021.outlook.office365.com
 (2603:10b6:5:334::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 18:28:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BA.mail.protection.outlook.com (10.167.23.247) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 18:28:13 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 12:28:13 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 10:28:13 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 12:28:12 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Kevin Wang <kevin.wang@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/3] drm/amdgpu: gate per-queue reset behind debug mask for
 sdma 8.0
Date: Fri, 18 Dec 2026 13:28:04 -0500
Message-ID: <20261218182805.1352177-2-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218182805.1352177-1-alexander.deucher@amd.com>
References: <20261218182805.1352177-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BA:EE_|CY5PR12MB6179:EE_
X-MS-Office365-Filtering-Correlation-Id: f1630908-8256-44bb-6454-08df5d34ad77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Yg4Jk1QlOgHJuylYrtIyzl94bxViIH/TEyvamII3Ho/8geyDZ+Hn/PCUYdjY+GFgegocTPp4lLAyesoj2+1is1aiP7EoxPpJ3+U5266PoQpFC8QncKzxiLaRJV4OmRFG7byDdkyiTDtWf9Bs8A0AOkgVS7vVlQPRRkUnEQsxO7NwN5jkWos/7dyhTFwM9wEax4GafeuOJmZg4LqfKh2jYftkr+G/9Z1Zd/ZTIi7neEiZ86GoD7lD0lvAn0PhJNse4cijGt3rBOfJ+lLZNWpbcEi6dqcXZqWVLHplTJ+lfN8dwauK/hTukbfAtsuieaMAyXb7eVnlazM4vNxjs0NcVZFuyiuxKMWvdNC0ewUkO9jgmKCUPoSpJw3uKSoK5eGXcXx5QMmKL4YtyhynK7LqTayh3V2XbudjA9+xw0bN1taoVCYCUDVpjY8B/lFqfoIAps5x+gDwK3tIVtnnhMYTkFsKquSs7jfAbV6wVqJquQ3dKNlvJiCTCsNMsijhMaNo2iirmKgfnI64MqT3BTgnJ+zrYmL8VNlfOmPrUV/45pgfqg892oA2UF1FsB9mZcIhIDbU9Ur0z6KeboNWuj1TCv3IsYdhR7Xh5bkv0KWhLNnXuCM1ObKKHCPpzdAKz9BZ+GwatOGdPlZ7vNFAGZSecW9Q8toX09Tku70xCibCZMXdbFEvZW0yCRNcu/hk/iPO3D5kVVK4T6JfI3/JA+3wCg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nhmwe33zApiglwIspi0GU8kN16/UqcYOnDBLmTDxtDJbq7ynfOAVIIVKeKBODgxgW8Gsz1tCvC4GCylQ+mRuWAycclj3EsHi6H9i8cIxz45Cj7+MiYgGhyDXSyKDQkW2XhwMM2Bg6zIwAU2qHuGsdhkG8IuC41gLRbu7LnEvf44NDY4oYZaehpPLRYU7oA/6sqau9NaYTrLH4AJFi4h5TunLJyayBrnwwWbehIH/+Pb/4Csk8nF/BxXHAwDabwc63b5XAP4Duu0ZdpZGiUWVuGNqogMhgE5bnjg0+FyU/Vb5qMAKrz30ezOaD52dHnIuLfZ7rtynkoopERVyzhaKGF0OW0qiZEVwFKSIGrqRcDdhF/LNVAH/BQIf/f7UF4nwylwaLv86n6zZ8LesatHK4Rid/Vtn6Zg2xrzUAYO7YbN18a9wqWuNYYB3fo5znBjT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:28:13.9384 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1630908-8256-44bb-6454-08df5d34ad77
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265BA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6179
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

From: Kevin Wang <kevin.wang@amd.com>

gate sdma 8.0 per-queue reset behind debug mask and disable it,
allow developers to control this feature through debug_mask for testing.

Fixes: 461bdf6ca72c ("drm/amdgpu: Add sdma v8 ip block")
Signed-off-by: Kevin Wang <kevin.wang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
index f58f018836093..a194bb11a7dc2 100644
--- a/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c
@@ -1352,7 +1352,9 @@ static int sdma_v8_0_sw_init(struct amdgpu_ip_block *ip_block)
 
 	adev->sdma.supported_reset =
 		amdgpu_get_soft_full_reset_mask(&adev->sdma.instance[0].ring);
-	adev->sdma.supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
+	if (!amdgpu_sriov_vf(adev) &&
+	    !adev->debug_disable_gpu_ring_reset)
+		adev->sdma.supported_reset |= AMDGPU_RESET_TYPE_PER_QUEUE;
 
 	r = amdgpu_sdma_sysfs_reset_mask_init(adev);
 	if (r)
-- 
2.56.1

