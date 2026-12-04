Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4F6606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NjL6eFlB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19284112FC6;
	Fri,  4 Dec 2026 14:24:34 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010022.outbound.protection.outlook.com
 [52.101.193.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F2EE112FD0
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 14:24:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GlNIpyRygYuSFGP0oP08hvnqE4GQ/WdsKORinDEwBPzJF0kt56BRgQjiACUzmx0rCpOZpQU+tb62iCv3qf7802NlH4ql0IsQrwG10DYUyGNdkZW0MQUpZluRwFdUtS2TSEcFEoR5gcc75xVmL2XjYP0Fl2eBGms16CMbYGCkx2G6SrcQvVRrNSG3bOyMbwAZ1bQCOukgtdv2M4VNzGClfss43F4Kkk/Aq4ePKPyKIyOat1wl6CpZ4VLIyEjRVIt0SdMqn6CjEYweVhsnZ288gfiGEypxVX86R26lQ8biw4PJ5MWyLfxND3YENtTpB1htjbjGETrzPhX6MHQaZpmKVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hyvIjorVMQchNpa51RqYkW0TgMQvnb/qeY6QFBQusmk=;
 b=d5Nj5rYBViQLmDoEfT8zVfsH3vXcW4udAZ8XtppDS0LcRwuW7MKAQfQgdE+Hlq2syc4KjsuZuauc12pIS39OU97Lwn/+4GQzB/gtIgh7iYgYiA0fyk4SvgdIQcCDKb3V2jVxa0mWwbWWe3IEs4P7uAy5VQ46rUrJGOuSMn57DEfQI/T/PabYuPN6tsmVnkMBs0FXFx2lbj2a2BGsV31QCLExsBwaBllNDCMQ8MkKY+nUsVelTxMxAQrTLkcYGyDWiyOfKzJp4oV6yr4aqsK4r7DxZBNrRVXa4uFnmSGpakRxqe7UtybDT3qfb0p98OPB22nAkHdhmQTaW6Ka8RwdfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hyvIjorVMQchNpa51RqYkW0TgMQvnb/qeY6QFBQusmk=;
 b=NjL6eFlB4D+S+MJbRx6ZhrA4skG7IsBAltp1AYENO1YVBE1nrbjvzyUODHbNgTtIEcl333heMOVVHfVtxvzbsOZAVsgCVNLNSR07q3V/JcBph0CG7VYE0AoIM8uKE3hf0GnJC20EfSXP3N9p4cLYTlrzkRMMMHQ3besLowtukEQ=
Received: from BN9PR03CA0664.namprd03.prod.outlook.com (2603:10b6:408:10e::9)
 by SA6PR12MB999200.namprd12.prod.outlook.com (2603:10b6:806:450::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:24:23 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:408:10e:cafe::9) by BN9PR03CA0664.outlook.office365.com
 (2603:10b6:408:10e::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:24:23 +0000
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
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 14:24:23 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 08:24:19 -0600
Received: from vbox-mint22-o.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 08:24:18 -0600
From: Frank Min <Frank.Min@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Frank Min <Frank.Min@amd.com>
Subject: [PATCH 8/9] drm/amdgpu: enable uni-mes for gfx13
Date: Fri, 4 Dec 2026 22:24:07 +0800
Message-ID: <20261204142408.988734-8-Frank.Min@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142408.988734-1-Frank.Min@amd.com>
References: <20261204142408.988734-1-Frank.Min@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|SA6PR12MB999200:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a12c2c0-5010-4c08-7a44-08df52124b32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|261021121427099003|10067099003|56012099006|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: nIlJqo0SxbNsoTWLmqyoy+wCBkG2rZtu9hatVKMG6fNQG69nbOStxQHWaWH3fJkztzpSfOYlqZwfvabb4n0sdGagzL1PXMvxcY9I7XvaKYewjdvOH05A2nDAc6ysbSghN2Z7+tkSEZNbDLDFqMhkv8fxN6QR6jx9UxrplBeAQ08EA3s4tnWc8K9mi52OzmRV1xJey06bMxXV1WygE2Z6o/2haQ0xg2/QToSOSYIMvRqnCW3Pn2ZLpwbEAU/AV8h1IQgLTeZ2XUkROlBLZ28r+qMJzGpZwx91uLQLbwgYTN2SA82TuWwjkY/ve/kekLZYjOIL6N5UzCkwrXs/hvEVEwkMqRKFF1IcWfEaxUIQCd7YmYpiox3O96WOISjqsE6UdEj9mep7RuZL+l5FhD4i5w76gy1R+uOMUIOzwMRu+AEdnCSJmHYY+pSvh4Bbl4bUTKoXReymTexKX6PTHU592LTA3qirZKcrYcG9PAyziFXrHtitdgPTT6Q5wB5kmXl2FKFZQylMHlwWX6bvun/29BGRkVNv5/OyHhGqZ721jNC6hiZqIASNyG43bXHBVY4PnOT1BMburIaatWrgsADWUpaLj+ddyKw51UDXLxor0+68Y2O5KDGrmTWjJ/K5ui+RoG/9yWCKj3sQ0ypj0CtsMkuplxvtFm1vZwPsXc7Yu6NmEfEbDn0Pz/32uBjB6IewhwuI4S6V8J+l7eAHR2fYqw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xIDiXBTCegVHoa7Pha1K1Fx+/IhlLaE8mtyv0sASuPaOU6pIUW4XG98d9XWEWHuBYfmGc/6d2e/wnn2dqURyVcdHPKl5VWaWD9vGfAcbSgm5T3fds1W2guMTvOPzx6GyINgSLPOR7CvhMzSywCXmF+EdGS/85WoXBvjT4w5cCJ+BqL6+jgYZ7s5b1KqNwvbtJPOHWwVmeRhCtIv6+Fl8wZMPA/XdgQx92xwFYWj7e5HwHJR7ZL6hOj7cXtJSgb8fFSckGeUVO1ltCyTRwwPsSxjmjOgUjFypbLnzbwlmZshA8M7UYMrlI1DXKKVMqcQaRvtGa3FTtI78rVZ6ijlXNBpbcDE7JYQ2xgP5wX3o980YMj9WSHl8ouh+FShlon2Th6uHAm1PRbZOQ+S8O+aH+jDtm9UtPOWkDE0VaWm8PilHctbE2TLFOpTqdG7huQcm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:24:23.3967 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a12c2c0-5010-4c08-7a44-08df52124b32
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR12MB999200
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

Enable uni-mes for gfx13.

Signed-off-by: Frank Min <Frank.Min@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 50b0112825c42..c8fe1cb45dd95 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -3424,10 +3424,10 @@ static int amdgpu_discovery_set_mes_ip_blocks(struct amdgpu_device *adev)
 	case IP_VERSION(13, 0, 1):
 	case IP_VERSION(13, 0, 4):
 		amdgpu_device_ip_block_add(adev, &mes_v13_0_ip_block);
-		adev->enable_mes = false;
-		adev->enable_mes_kiq = false;
+		adev->enable_mes = true;
+		adev->enable_mes_kiq = true;
 		if (amdgpu_uni_mes)
-			adev->enable_uni_mes = false;
+			adev->enable_uni_mes = true;
 		break;
 	default:
 		break;
-- 
2.43.0

