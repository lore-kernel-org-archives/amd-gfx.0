Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E67606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 15:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w3Ba1FiE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3ED9112379;
	Wed,  2 Dec 2026 15:52:29 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013060.outbound.protection.outlook.com
 [40.93.196.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E7C5112376
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 15:52:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CxTTA9jfrLBJHeD15dq8mFfVwpFXDySRrtJN1IBcbFJFmiouwTtQ5dChMvUzSAb9tj20SaCTUMTBnttRPvumzVN8bryTDb/LDVSTKrRwtA7g3p9X9RT+eHNPPlMinrraDlkkKLQxoo4maIp4mTNI8aPvQaM39vkpGXhcnZkQJW8bdVrzuMX0AeXkfQc+rJLmaSgtnvMiY1g8AgRi2LzgloyjxhYWXeEpphhOtMQSL9fKU2PXtpk5DOT/lX+mHP5yqhOxApCKWOjtotBeM9thlcYRQvSLeqNhRUTn1ihd7nV3EmfxnMGJM3fYScqRt33qTZhls3rJxIKh2aLE/TwtJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gmNMqGBuJYqI41zbgGI081fp25bR2N8i67nLqUQTMQ4=;
 b=m5eum1FZb8QoUIdvUjN1MCpXv3CRNt03E5IcCg4KKBZ+OC3OOb0j4EoM9csA+blte4NWwjAQT3KpMuI3LQEGuXyPYUPhiIYPMIN+nIYCng/UscOrpCY3pGG5Dv69DIIAtIM/2Kp2l4guuJRQ3ISVWixVpKjM3ZkVdYU5oasTP5QISS+9r0csMo2wbdzcqHbdXNo6Umc5VRTMqHmvszrpa5AkKrcV8pSk9f+LrDtCS2946TikK4ThKdDPoAOe33MtUTvrARQjT4fxOXLIMIE7GayJuMxBQ81Agwl6xOFWWJtwT8xCZX27mHKR200euiCT+DmxmrxS30sqHXzPMZ0Scw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gmNMqGBuJYqI41zbgGI081fp25bR2N8i67nLqUQTMQ4=;
 b=w3Ba1FiEcYB8+LAN7zEw3yeSJb06K4OFTqfKqbzTWFqic2IkfQi3P0uQk8ztEy7QrkC+GmIwoQlghexSvW03R/zTmEg6bZcgDyFk0Rom0/btQXqmmEHwcg/0L+GuTyKSfaS6OpISMNfVbg4bPepQ45+MmtKpDt637RDP0IWpkZM=
Received: from BY5PR03CA0016.namprd03.prod.outlook.com (2603:10b6:a03:1e0::26)
 by CH3PR12MB463434.namprd12.prod.outlook.com (2603:10b6:610:39f::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 15:52:18 +0000
Received: from SJ1PEPF00002310.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0:cafe::7a) by BY5PR03CA0016.outlook.office365.com
 (2603:10b6:a03:1e0::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 15:52:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF00002310.mail.protection.outlook.com (10.167.242.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:52:18 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:06 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 09:52:06 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 09:52:06 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 11/11] drm/amdgpu: bump driver version for userq updates
Date: Wed, 2 Dec 2026 10:51:37 -0500
Message-ID: <20261202155137.1102730-11-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202155137.1102730-1-alexander.deucher@amd.com>
References: <20261202155137.1102730-1-alexander.deucher@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002310:EE_|CH3PR12MB463434:EE_
X-MS-Office365-Filtering-Correlation-Id: 063346c8-572f-4c98-f8df-08df508c3ec2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: VTGPSwEYfzsuLmTDsvdqgVxwCr38hTtmV81LynLuyKb/BXb1v/g8vHXBomHSsdbL81L6wPTbAQjBgS4Yg3r+z+DWGPRXUEqFPB81KpxUG/KwFA/qxTgmDxdwXOM466RHlbnbTrdiixQEmnGADW6o+72+Gm/EDNY7GDPyN8NxBFEwnP/wRSLthOEZxgZLP63oiWLDGjV5akNB5pKfPZo+dS3veR/V/tVqERAf+XC5SV/OjclyBUtTwUsEsuGONs+gMVfmEoSeDozqnUj54DSg+BI6EkMF+W42an3Jp+E5mTLnylZ7E8HHHZ7jbVEJhbDFzobmFAJHXD9E3P/XuuhdTXzRxc9akue0GTPvIj3Egr35hi7Gb46d2KXchtSOKFK6oiIryDdQPIHHyExs+V3wsg3eMhvHRarUkSlERwhwCLAok00NQXFXwLu4mhHFYWl61y8QO/z0zTinTDJY+IApzERI8sAHjmlrKjTD/6ujV1hsvaK7bKLyeZtLbqu7JVNr0qglusMy+LP5rUYF6XJKZxwuZsdZjmyrqRYLjIwO3QhIyKIcLw7BHXdXzxEBsOR4zTFtiFNAhyzGYKzhMfgKvFetCA6pgMagbmhZlDlFzO3csBUZQwkNqS9Org7RTRnu9qdVKSSJ/uPVDFJgt1saLUjsu5q3pgV2qNjurVcBI2ZFwR5/qCvb1ktddDXUGEyt+9taiAdVHAszMX4ZBlZryA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: S3guEw79N0bzKKbr3RYzJ8c4af/XCg++/Sgf6GAXUpHfUtyN0Xbv8VM7ujpJBk4I2q8nJ+NXIyFDnZt0zyzpI7Rl5em/sp4QPtyNqGcrGpIzR3ngppaBEcb7TdBfHX2WQUIkL+axO8UtNe4MQ19UzrzOmdZuVsJV8gMSCJtmcj0b5ttUTNnLojQAbgm2Ic3f5Ddg4yePiep720iSJZUQbxftUq6MUX0UD4YcAIjiDjre2kpW9PP+JCLI7Fz/BuwnJkZkyY2T/1+eyhDYMnQyy4rCsfy2pGRlsuS01UQgxn5cZ7IcoO5jFKMe7vgzXPls3W0MuhROIf+g7oCqt0bfDukCQJBW1giL4eYsCDuJu80LfZ/TdFQP4K4Sm6CJuW/jhUl6ouhQ/A6IwTDOQfF8ozBlIumj7r4klbQyWGiIGFAeJQUWa9uUpCP8hxD0BBxS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:52:18.7860 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 063346c8-572f-4c98-f8df-08df508c3ec2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002310.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB463434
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support for ganging userqs and doorbell offset queries.
Ganged userqs are guaranteed to schedule together and
the new doorbell offset query allows the UMD to query
what offsets in each dorbell page get routed to which
engine.

Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 2a86142699842..17d609480361f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -129,9 +129,10 @@
  * - 3.64.0 - Userq IP support query
  * - 3.65.0 - Add userq syncobj timeline signaling support
  * - 3.66.0 - Allow jpeg type 4 packets and VCE SEI command
+ * - 3.67.0 - Add userq gang support and doorbell offset query
  */
 #define KMS_DRIVER_MAJOR	3
-#define KMS_DRIVER_MINOR	66
+#define KMS_DRIVER_MINOR	67
 #define KMS_DRIVER_PATCHLEVEL	0
 
 /*
-- 
2.56.1

