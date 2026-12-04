Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636AC606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OY3X7iXa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEE5A112FB6;
	Fri,  4 Dec 2026 14:24:20 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010051.outbound.protection.outlook.com [52.101.61.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FB74112FB6
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 14:24:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CgMUFg9rzHt7mR+LxY26lK2k8+DmjnL3gXIX9ptkQowhsbOdwOVbXt1p5Ik8nhLZPPxjvsWQJx/8oLtTNRnNCZnNix1slIcusYaYJrEj2shcU1gOfTakVxvNK7zmGTnAC0EFkzAdLCmaS9OmHo7nAjlZIcIogHlUj6BPySgNsMBSRrVnGh9l+QLbY5gD9JaFL+dlg31QXknHgJJDguXCY3SORnFFyR+99swftGkIeCFmlLNSvGFDcgr+aAMNaNT7a+VK8uSy7sHFLYQ81TYW9ylyfn4F25zLw+c9zQv1878fYWdEsIWNjpcbqR5uNGfg/TW64hSGsRHf+G5nTUX4kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VOKOYnHdDvHO6lXTPblFWhaB+LDt+1vLaAuMC5nVqlw=;
 b=OdjK1ZLqqA0F0uayo6vSZdpWVqqtEgBWk0EXXL8ApnvWPiYkitETWptsRR3sxQeepF/LGUoJmpEIorz142uXDfAkNKGzjHnz3MC6dkkcQYWmj7HO9h3x71+HjobAVM++X8u1E6Onb6tmoNNk/StwnUU3fdrRn6XtTx6whvvxmzKKpC9pXUq4gX+fjg5l4xuvGs6uPVhDadxFndHAvL0olZdjf5XuzxThHdzzGKAzHRDsEHK5djnMU7zJmNESX3Dio98gQQbro14xwbLFj22dthC0vxnojCE8YoIADL7/KAKh5GQO1IqOhzjQIDc91+OuoIGD6p+qE9kG9lH10zOCWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VOKOYnHdDvHO6lXTPblFWhaB+LDt+1vLaAuMC5nVqlw=;
 b=OY3X7iXasAZKibObZjqu/P/mxj+gYWLa76JlyaunljwI43gb6XUZJGkoIKu+RIvOfTRFmbzuW/5HS3o548rf1NE8OOy648gdRdr0S4hqZ5FyN+n0A67zfeEg+8UwDXcJPCtkdc4vgxPX5N6qGVhulHMLv9W7yaFk6DdejwEQAK4=
Received: from BN9P221CA0026.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:10a::24)
 by PH9PR12MB252631.namprd12.prod.outlook.com (2603:10b6:510:42d::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:24:11 +0000
Received: from BN6PEPF00000075.namprd03.prod.outlook.com
 (2603:10b6:408:10a:cafe::93) by BN9P221CA0026.outlook.office365.com
 (2603:10b6:408:10a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:24:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN6PEPF00000075.mail.protection.outlook.com (10.167.248.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:24:10 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:10 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:10 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 08:24:09 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Subject: [PATCH 1/9] drm/amdgpu: skip vm inv for kiq ring
Date: Fri, 4 Dec 2026 22:24:00 +0800
Message-ID: <20261204142408.988734-1-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000075:EE_|PH9PR12MB252631:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c0f916c-5022-4666-674f-08df521243b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|18002099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Qwr8SHJTQFujSKL119odBTGcVkeAQDhJGcoqvA+2J9yfJouOCasLxLwQmbeOU8eEU7fAiwXUCwzV5Z22Z6EP/SQy3Hp684FnZGlng4/N9p+xDVw9JkTZnochy1k/ICQY6a/5RjGpwTWZWuQ9v5xdsKe5z/Y9yoTriRWHyai+uGlZMX4wrc5oll4I3OrfuTunr78qG9u4V16FX4zmLq5SOAZVI9fXVVKm7DdK+XtGBsJgmW2XgOFxLYlyJvfnJCTzkQ+/dEAbVny2KMjMX1rE6XpTkuMvTyyUM5/+YoN8oWKjIIMlvU/EzT+7PtRG0yMEbV8WAchffAgaC6FU7BvWBWz6EhVAaSW411CQQEB3nm7cL/rKL3QuBT0MEaq1Fxl0lYuSdPQ2RpPMM0H0ClWcUPuUtHBGFyEYyAqcoeaaUtc5S07BcXCGzEaMbI5ImKJrLf0xgRQcf16SYDOf+Qfmdus0XD54pRhLdBqQbUKBVQuMTOGBT0jLvdyrXauOrv8zvQw90LWT8zGGz52OF0oNONWh273VGBDNJUnrppcLNlu7BbxohBLIau+Q39gFwA4q3fgQXnXiE8rLtafLoZ2+ZS3gG97ppo9JzvDeEvTtXyWcGIgdp3iokqAQLrO7VAZP7eDzx18yl4LNQd+ndd33gLQOYtDWsJaRo9hatJVEOnndbiEUdAo2vi9eRzWe/rudJ1CA9E/C14+V8cMlcpajbw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yH7F1K9iJIapDHGo6YP71qQX/+SUpUQ0SApPBOhImDGpFH8pHqMDhGUJ+Y+pX/ZQQZSgtN8TdzpFWr0WDeH1ykKhkLncqCUDtV7GF0d5DEk4m5DBKB0Izn2R9siSgWzrWAsoaNk4OoZIa6M/sXARTSjPrt90AbQVUnvyAfowrAigv85b5PESt8a8cqRt5LIvYrXCJyUn0GxdALG0SwkpOpAvSNM1j0fHqGAnRZO/dtC+40l6P+XiB6Eq+UfyCBbulOS1oi8hyR9NOTm+E5ymH7ewV7gmGKqQ8RfcFlY3Xl4wE9U7WuVswTiEdmfiW0/OVMZDdXyPb1NjnbaNnY4SIGXyjvI72hkHbjlMOGrUAJZdHcnMO6nfB+J0xbLhtSiqnUAHDbt6MFTWAKvg0p7otJkBJRuD/IebaQFQkY5bM+SOm1tv6Wj3G/jkTTmSd8Nj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:24:10.8525 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c0f916c-5022-4666-674f-08df521243b8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000075.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR12MB252631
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

skip vm inv for kiq ring

Signed-off-by: Frank Min <Frank.Min@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
index 23354bf366880..75c3ded068db5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c
@@ -675,7 +675,8 @@ int amdgpu_gmc_allocate_vm_inv_eng(struct amdgpu_device *adev)
 		if (ring == &adev->mes.ring[0] ||
 		    ring == &adev->mes.ring[1] ||
 		    ring == &adev->umsch_mm.ring ||
-		    ring == &adev->cper.ring_buf)
+		    ring == &adev->cper.ring_buf ||
+		    ring == &adev->gfx.kiq[0].ring)
 			continue;
 
 		/* Skip if the ring is a shared ring */
-- 
2.43.0

