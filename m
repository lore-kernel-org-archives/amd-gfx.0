Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FE1606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 14:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IpUcYiaG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFF7410E6C0;
	Wed, 23 Dec 2026 14:52:31 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010058.outbound.protection.outlook.com [52.101.61.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FF2610E716
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 14:52:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eS6f/40aciRGX9Aio6/qeVYQTJuzGJGO8gWa7dM9PdrKaCX9fDIIjfAmRXu45B/8knJ46vRLWKGdwi7tQraymujNCMMffmU2KTLnaWtWPvLh5541JySt/TSXgu7L6zVLltYnMhwDjIUVh2hPZwRncDdSDOrVi2/cFuELQbXQJheJgkSnIab4wYnZopZ20f2Xeh4Z5C8Wc0loSvWJdMA06cxS0oIujy25bdDpJr/BhIu0nv2xacjt18+VSFfMLeG0GmTrn1ILHvPZe5YIU/LOuZ0Dx/Q20eVv1gaFApwu5HtfJ79GZ6j3F5YHxT/ut1bLAhDH4qNa6HPPVRN1hWNBXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hOIYC2gIqKj3Nz1xwszELYvlEVL8jTx/zbzi3/aVfOk=;
 b=sjuIJwH3HaILutvDPACVii1/FfSHjFd47FmdQ2z5GmZnoU8eHZg1q8zV2dyoZqrZeSy0WYiz9JTNQRvRgWnn/PFKPplvBXNqFsKSk9QXF4HjL5gImGSYs453qiRt2yKEJRnTU/xf8dk0PQ0yhdaoblzp8uIFwztn91eR0+Bm7ZlM69nNvEmGZTqJJoCmaa1R/xRqtrpETqV8W/lEOUlbmMBlx4VvIev13qxSA91zTBdEVdolXT9KdPgK7xe9bm73EWc8bxlHN+mp7k08kwQioZ2qj0oZJl44rdn7L/K/7+UPM9nDUXVelseLylUOLnYVzVZ3WbKm0IlG7cXJ5YezYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hOIYC2gIqKj3Nz1xwszELYvlEVL8jTx/zbzi3/aVfOk=;
 b=IpUcYiaGHj1ZhcqJjHzjrnwSRGNmbGGKRxh38WAYQWzAAYxoqdiU4N/xrTEad+LefWpOn89JIi54W6rPlM9qllcwMca3giWGNLdGH/4rGGW44X4+nJnKE4RXiif0D8qSAZZHqtHJJkQU6nRzH9qoBw4q8mdokFUvUcPWTsSkFOg=
Received: from CH1PEPF0005C399.namprd02.prod.outlook.com
 (2603:10b6:61f:fc02::111) by SJ0PR12MB8167.namprd12.prod.outlook.com
 (2603:10b6:a03:4e6::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 23 Dec
 2026 14:52:21 +0000
Received: from CH01EPF000BE941.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::3a5) by CH1PEPF0005C399.outlook.office365.com
 (2603:10b6:61f:fc02::111) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 23 Dec 2026 14:52:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE941.mail.protection.outlook.com (10.167.244.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 14:52:20 +0000
Received: from siweihe2-Desktop.taildc40a4.ts.net (10.180.168.240) by
 satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 23 Dec 2026 08:52:17 -0600
From: Siwei He <siwei.he@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <harish.kasiviswanathan@amd.com>, <mukul.joshi@amd.com>, <siwei.he@amd.com>
Subject: [PATCH] drm/amdgpu: Refuse partition modes the memory partitions
 cannot split
Date: Wed, 23 Dec 2026 09:51:41 -0500
Message-ID: <20261223145141.3975865-1-siwei.he@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE941:EE_|SJ0PR12MB8167:EE_
X-MS-Office365-Filtering-Correlation-Id: 06f2a392-65df-4b4f-9304-08df610458ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|56012099006|11063799006|18002099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /1n4jSZ7qvF6trHdQ13DLYZIBL7+w44j2LUi4dbPXrSTUhDjegpsed5XJMmgcZZ/4Zjpw02jryiIRv/+7geOBRSSppjwz0327BZ6CSCwKuDARx3liD572+JdsbKZa697urL/coZrmJ8YxQebPMMLfSFewWNn26C15wAV02w1F588MBvPsNLX7rJ+I3Nu+XjhrE6QSGNQqJcaI97ngudbzf90qPXS3r7s48gg4KGZ96BDns1ZsuUoHBbTMGVhBwnt/Y6tVrfbk7zowG83yakT5ve4SOF22h6BENhe0Yx8lxeSEvH0hX9O2uncoQskZSTK9uRBrzBY4LaYxFD//cY/LM5t5yzSOM654NvAbnhEGQ4DdwKbvki2u34RIl/DmBhnMkJm5cL3SZ6JTI/zfuzsqkWj0iT3esFXEi19DnG8h6YMwxumE8aEN5M5rMugKacn8uzqkfVhBA4PXJ/5MmOFmVN4rwleVM1B2fBgnYm8y0+3AVMiSN9GQwMhsj+eupKKkyDrlVSnbH9HwdgFmnUnWjIjSWtK9BJs7WRQ++6oMYwCpH8X097Y23kryq9tg9IGSWe4bt3Buy00h7QIQ4p0xLqq4EfhfDrkixZrU4ylB+zyU2X71JcI+N55CT2YmnwPKvd8wFrDC0JmN8ThBfmFmJatcGdlPLCykLgCYizG0/POuqv+XfK2P5GaywAGcMCF21XXK53AnTsFQyp9D6Xksw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(56012099006)(11063799006)(18002099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KkQb4s8bbv6ViiW8fLNuX0MgwN0xaefpxyo/5IJbQryRl/UQ4a3o8gGRYcVtqaon9jYnf6+PgyVYrSKX7n1c6PTGP2fJ7qO7Dv2NNSaNqEMb4KODl/6VvA9TT+ttuFBpSDH3OCr5Wkh+ta+w+VwwWCKVdUW0KFf0YTDtoWcyzahUn6HkJwz5Z96p6Vdb6jdZEONLftV5wiRLy6SdcmwrsGsmgYabQDtlfXdzi5TbQjFy3syiNbz2VfFC79T8KoHmBsQ4jH/GfhAU2nxyOkcavUcquBAY2pbWVZ2R9f4prjuIaCiDniHz0rLlGtKyJ/1UpJLBdeb+ymDnoFpnK8bgg4B1pS6OlyPPy/51biqHystCv5XhguWkP26gFRLGufvrL7jN5TLoI6z05e7IjCxGr5TfSRduaTwn3QtsIVhKXZ5CHPi9utKGdkKsOARGZQCW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 14:52:20.4878 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 06f2a392-65df-4b4f-9304-08df610458ad
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE941.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8167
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add more partition mode check when NPS mode is also used.

Signed-off-by: Siwei He <siwei.he@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c    | 12 ++++++++++++
 drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c | 13 ++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
index 9184a9e27f69..af68d103f2e3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.c
@@ -150,6 +150,18 @@ int amdgpu_xcp_init(struct amdgpu_xcp_mgr *xcp_mgr, int num_xcps, int mode)
 	if (!num_xcps || num_xcps > MAX_XCP)
 		return -EINVAL;
 
+	/* The memory id of a partition comes from dividing the partitions
+	 * among the memory partitions, so refuse a layout the memory
+	 * partitions cannot split.
+	 */
+	if (!adev->gmc.num_mem_partitions ||
+	    (num_xcps % adev->gmc.num_mem_partitions)) {
+		dev_err(adev->dev,
+			"%d compute partitions cannot be split across %d memory partitions\n",
+			num_xcps, adev->gmc.num_mem_partitions);
+		return -EINVAL;
+	}
+
 	xcp_mgr->mode = mode;
 
 	for (i = 0; i < MAX_XCP; ++i)
diff --git a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
index ec8b0c8f5e6d..cb9afa7584a2 100644
--- a/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
+++ b/drivers/gpu/drm/amd/amdgpu/aqua_vanjaram.c
@@ -331,6 +331,15 @@ static bool __aqua_vanjaram_is_valid_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 		return false;
 
 	comp_mode = !!(BIT(nps_mode) & supp_nps_modes);
+
+	/* The memory id of a compute partition is derived by dividing the
+	 * compute partitions among the memory partitions, so the memory partitions
+	 * have to be able to split them evenly.
+	 */
+	if (!adev->gmc.num_mem_partitions ||
+	    (num_xcp % adev->gmc.num_mem_partitions))
+		return false;
+
 	num_xcc = NUM_XCC(adev->gfx.xcc_mask);
 	switch (mode) {
 	case AMDGPU_SPX_PARTITION_MODE:
@@ -403,7 +412,9 @@ static int aqua_vanjaram_switch_partition_mode(struct amdgpu_xcp_mgr *xcp_mgr,
 
 	/* Init info about new xcps */
 	*num_xcps = num_xcc / num_xcc_per_xcp;
-	amdgpu_xcp_init(xcp_mgr, *num_xcps, mode);
+	ret = amdgpu_xcp_init(xcp_mgr, *num_xcps, mode);
+	if (ret)
+		goto out;
 
 	ret = amdgpu_xcp_post_partition_switch(xcp_mgr, flags);
 	if (!ret)
-- 
2.43.0

