Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF69606A32D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 18:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z5Gz4dQi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D22C10F5A7;
	Mon,  7 Dec 2026 18:13:45 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012013.outbound.protection.outlook.com [52.101.43.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56FC010F58D
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 18:13:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EezjvPvZoWjvLGCPGcY7XR4lqGSfLiy5whPX2FpYd6kvL0GCzP1x7030MIDWyzaHZnq0Q2MCnw38pI3U0l2rCDydsm94T7TjSo9S1Xi8Ats6JZchznwiTh3IX5L93ghw9GD/oXzwHLSfvpcegLG1zvyx7aF0Q8PMdMi1kkLPvf2l7yr8xU+0lvHC4Euaw6UKZ5p6/yL4PKKI2aA0CeH0hCCUwtuDhwN6iXU64JnrOrPnJtpOlbNgifDiLI8ZXAAd1DPdrw/2qJnkMbDuuX/OpatBxz7ql5fezkbnLRKVDCiMDVfnxjTrFvpgLx9R4h5isozMnQHXm3grpKIl6P4X2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OUFLZ7POgU042VdjevLCmEG1rRblVLPDM3vM4jTVn+4=;
 b=h6RVHuvL7kyk160FQidnOj9t608C2Z+aVGPlNbFhiSCRcdyvVXTqJFwWDnoDG110GAfIck4QKDVeUuHdq1UB70XgyM9Tm9iaTLlb6azYWg6SKZ8Okwx5MItpnbrW6v9r1UXMqbd6mhdU2LpmCIdKLKDjCxe1+DlD03y2p0b2dvfYh8+t5UAk9DklZN7NTL6yaN4eYBEKeayOD26V8EgIyfWcO5l9jJjJxrzD6QzyYtTkjv5QrAIOS42yC7iOWmmTXPV5t5DrZLNfMYUz0G124T0LnBq7vP/KVHhHNenM+u2e+WyoZHB9Eqx3bBB4vOztyVAqDDO/TJ8Y90CFf8w1OA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OUFLZ7POgU042VdjevLCmEG1rRblVLPDM3vM4jTVn+4=;
 b=Z5Gz4dQiONSuwRhB3HfgjMsgp7dtSyNu4/HiBxoI55PLYnHi+eWRCGv82acEM2JdRrteqfQNoauTbluWzwl6lWE3p/iBFWgfu5XgPXSYsSEG6PxP/CqxraVmE3qRtrQ2ksflEe09qyTW29kQKnruwc0DKHa+KvnBaoknUs2NcmM=
Received: from CY5PR15CA0187.namprd15.prod.outlook.com (2603:10b6:930:82::6)
 by DS7PR12MB6120.namprd12.prod.outlook.com (2603:10b6:8:98::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 18:13:34 +0000
Received: from CY5PEPF00000E77.namprd02.prod.outlook.com
 (2603:10b6:930:82:cafe::64) by CY5PR15CA0187.outlook.office365.com
 (2603:10b6:930:82::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:13:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E77.mail.protection.outlook.com (10.167.247.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 18:13:32 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:27 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:13:27 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:13:26 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v3 4/4] Revert "drm/amdkfd: move TBA/TMA back to system memory"
Date: Mon, 7 Dec 2026 13:13:19 -0500
Message-ID: <20261207181319.4089368-5-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207181319.4089368-1-James.Zhu@amd.com>
References: <20261207160852.4074298-1-James.Zhu@amd.com>
 <20261207181319.4089368-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E77:EE_|DS7PR12MB6120:EE_
X-MS-Office365-Filtering-Correlation-Id: 690418df-3923-4a7c-2bc7-08df548dcdc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|4143699003|11063799006|261009223027099003|261021121427099003|261021123027099003|13003099007|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: wG6NE0N7tIyMbzmIKs4/8ZhueTgTvkrUb4CxxK2xj/5akKPONJOa3ZwBxMIoNfTsNOjcroTPbFC9IhnAgJCMFVTD/hTfmnlR8pZGL+MkElEcR2k06bC8kglHJBI9DeuYWYpG0HdL3InRdM/bQ1OwBsVeAsiTd9zoymEKCiqyXGYTkomJfLyRMxK/BdHBUcR+UfuPt48wgDecVn2v7gwsTTkbbuWwHrXR4dHf1u50mudiFUogU8QP4tt1WyYJRzzrlza8z0QFKZY/6q2uTl1G2GJnoOAYsMyxxA1OmlXO4pCyDR7WcgmP6r+Du7CXHJQvWrosy5F80ySKw9zI2sOhgmpzh5hGTR7laNgNr+xPuCd5vKtTGJ9AiSAa4KaQnp/7iBFzYvg4n79+rYdickjwp5OsnlYvSteU+E67k7n0EImt7NNfS+OIAWsNjWdHOtTiGQPKrzsArd4xFsYd6u2h2WcVwaZSIMO4K8JU59kB/SR84kgehXXqOrwC0zEbZssxcobcZJFR3G0NcFfc2fk0RWHK21VBbjglFOY+BjXTUksh/zrk4gTu8EJUoHzm4b9+gJetQ3ZeFF3mIjjglt1O5F2rIdczOLOqhBXZvMR7S/t3imxfHEOZ9WT+IKoAUJ7f/sBquK48EyNQH0Zs93kCDw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(13003099007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xP0jiAoGzwMvgAc6wPAu6GIMnn2GOnsclJQLQeP7E5xjSBQ/fZ3B6JQhL58KK7mKzHyg7ibaF274SE/ugbO4p9pTmIZqNh4JGD2tjxPKeJds60uFTOUz7Ukz3tDZa7+jINZLqM0XMH9j+UvBj3FiqAhbWrVmEZWoQc2M+PgdKEGq0lxIzkkmTisALFzZyxwkTrnL3ZcaOAInsmID1uKmxhpxmgxkk68qaV1ugYwQDafRhcz3bMjCV95WKd9r35SLWJGDcECD0ZkFBT7WCTQBICE81klet1OcncIX9d2+SyvE1MK1wrJoBOMFZuQnoW+AZGhuIuyHyknofU55OJC/NEsEja3w+lTQk7/AxSC09rg+1dUvognI/aBt6y7CPMfGMJacdDFaEGzaSFsG8nBfitK2vzWjLj1C+YBggaKn9NVZefRcPukAITSj5gYPnHNJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:13:32.8266 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 690418df-3923-4a7c-2bc7-08df548dcdc3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E77.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6120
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

This reverts commit e5e12a10e817.

That commit moved TBA/TMA back to system memory on most parts to work
around GPU hangs after suspend, at a performance cost. The buffer is now
rebuilt on system resume, so keep it in VRAM again for GFX 9.4.2 and
above, unless apu_prefer_gtt is set.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index b9a94237d3c9..4e99e804dc8b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1667,12 +1667,7 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
 	if (!dev->kfd->cwsr_enabled || !iosys_map_is_null(&qpd->cwsr_map) || !qpd->cwsr_base)
 		return 0;
 
-	if ((KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 2) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 3) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 4, 4) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(9, 5, 0) ||
-	     KFD_GC_VERSION(dev) == IP_VERSION(12, 1, 0)) &&
-	    !dev->adev->apu_prefer_gtt)
+	if (KFD_GC_VERSION(dev) >= IP_VERSION(9, 4, 2) && !dev->adev->apu_prefer_gtt)
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_VRAM;
 	else
 		flags |= KFD_IOC_ALLOC_MEM_FLAGS_GTT;
-- 
2.56.1

