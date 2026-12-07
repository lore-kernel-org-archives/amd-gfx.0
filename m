Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6722D606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FSTx3WOC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0900F10F162;
	Mon,  7 Dec 2026 10:19:22 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012021.outbound.protection.outlook.com
 [40.93.195.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7791C10F160
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aWCq1Qhdtc6BXsJAZfl3D9y7z/qrFDakssv6oJ3/b7zRSJxzYYsmiSXssbqdCt2x6gOW0lx+ZynoKaCpy7Wrj5KvEmqo29WkhxZ89XR6jZJB08A63U9rIilFHB6lZXIewueNi7ZlAe1q1zcupWNz0UYCxZ951+2h6C3S8Y0iYshMQBKD6+Bo2MkdSXpoOsoIh8N7qOCLfrZRpaMai1x1bGXNkC+1DMjwnzD3bmKZJ0tmiHy+QZey7cd0UTkWJvBvyAJbDtrltzLJ1eI3alb76rTvBnNwDS0J8/dd100NGWtWdoRGIfdLb9QN9Dn1adMuvhOg6Rx9DNkTtHSHFI9FtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YXgCVB93R8kfioIxb01uK/+fceuncDceAM3b2OJcWn0=;
 b=tLaQNFF0Qz9lH5+OrVMrHnUM1ie9/LOvTvn2suHqmdbESLriNaepVmVBu1IB5S+xztcsMnMPRHdpzjXV6iM62RlYio37FJQWK4YIGA4XsA/qKSFcOmXd5/UU4GlWhNTC0R3HMfCpS2G+mrrmnal5wa2IGA6RxK5Fc9NSFDU21A2/VHukxEBBcsSqxK+pEOucxy4B+rpUFLMyNLMz8sTdVBwJfmMO92hmsqO52dkzTa6LihLzI3srB2lpn77hf+w7pMecY9a4d7nHEBfLI6PH9S/auco1BZrX+vj9DcVZEg1Xn0NE1mxhyAssyohOI15Du6zFOFuZ7CN1oZlHkD8PWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YXgCVB93R8kfioIxb01uK/+fceuncDceAM3b2OJcWn0=;
 b=FSTx3WOCI0pvNrzw2KVIx2v/Wt33sQJmiRlZ2EP8Ipxgygp4eOjp0SdDBeI6WUOf7wqXpOalAlWtz+Rl4f28YiJdsU9yfvRI51VSqf9+qXnJhZNi0TQ2taQrkjDCllq2TTYpssPTZaKLJUAitObXL45iiJGmlQAZoCdMU508ggc=
Received: from BN0PR04CA0010.namprd04.prod.outlook.com (2603:10b6:408:ee::15)
 by IA4PR12MB068426.namprd12.prod.outlook.com (2603:10b6:207:12a::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:19:11 +0000
Received: from MN1PEPF000793FB.namprd05.prod.outlook.com
 (2603:10b6:408:ee:cafe::2d) by BN0PR04CA0010.outlook.office365.com
 (2603:10b6:408:ee::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:19:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FB.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:19:11 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:11 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:19:10 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:19:09 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 19/69] drm/amd/sriov: drop ineffective VF
 RCC_CONFIG_MEMSIZE programming
Date: Mon, 7 Dec 2026 18:19:04 +0800
Message-ID: <2ef342c5e4353073eebf4c37a959d0e6efdca05d.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796637902.git.Emily.Deng@amd.com>
References: <cover.1796637902.git.Emily.Deng@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FB:EE_|IA4PR12MB068426:EE_
X-MS-Office365-Filtering-Correlation-Id: 52ac868a-8262-47be-cbe0-08df544b8966
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: xvqAtV1Qp9Ovep0UIcjTLBAqH/YtB6wkui0wGTIC4/I8X4X6lqFzy0EPS5VrMQwuhIxtkXf23MKMWk699FheS+QpFJFMHM6V+NKs0kDTct/aa1uw0c+JQfMT5WmoUAK0ifrsgio/9DXk9wtknOp6Syi4Od5zcbPmXFrTCwhYQXyP0TNiag5l+V4KeSuosSckn15JVaZukFy62NtMctYuw+Ef5AN4uSl4tbnapJcKUJRPzZrUcAX/j1l3+8/ezGeIlfxpN+ETvQMRVJjoCbz2RhUOkqJweJYgZh11KzXXbNFZlc+J2ofhys8LqRmO8tsUm1Acgb5+bu/nc+iANp0cpQMGlS4CEtCMNsh20tzOfB2DIggbgo2fXERuKS2NOMpzPfN2H0S3Au5aNglLyNVVK4RMIazEJWKJ4U30tR4S1ODyKSIBmVfvIJRQuRaBROax526+W1YoIiYShiRLqAYJhdDMcRJhTGbsn6+cUZRNZ4gJgL1uSF5lXiyu6tLPyDWNCCjCeHqdq0InjOrnhUBFjT21VHyE+xJw9viTJtvTmR66HDvNrc4zHDmmCusWqwLrlpDmzCtyc2GeVCXuAb9AdYEBv+P/dBOUU/fMlNhO7KB2sLcd+5iCvYfMo9cBIGaG6wq8WcxN9wkTHDOqmt8PjbZfE4zrfgUiMC99jJgOAuPFONKTRaaWQ+EzxSrhs3gZQU/e7zheZykmHeHvfjZR+A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: piL4lEnLRn/XKg4r+oQvR5ex73+S4VcL3VeSUX1e5O3/qemmE7orUQcT3xvBEuuy7ElTVU926Ksxh2ZvnIPwuwIHrl/eG1a9yD4GyJWB/Ge4OimK/VVtxZDNsBe4OSErDeUJGGC39kvp8jemGWqOFycyPAsv9sIc8V4YmgR5pSFjtAk8t0PwN8OJo4B7NjYKCgSP+Gtd+hY41Kn24BEWODSUqkbSiZ6/Q7mmGMVDkcOOKVHOxXuWTR1st94e/OwwoKOjLYlzg2ePQJaSultjzfr3pNRVjFMao1SwotpFD/UzHmPC0HSZLEwOQT8OyY3nCzku/j/P8UVAphkXioYLEADo/0tZeFx6iXYlJw8uEhnMgwjlgOK4YMG6htW7rv2/k7iucJGR+TlknikweMQUU0oYAiTwTLBZxaciF2JSQGY4nZlOALaZKN/HEtCALd2J
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:19:11.3950 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ac868a-8262-47be-cbe0-08df544b8966
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB068426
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

A VF's RCC_CONFIG_MEMSIZE is read-only, so the PSP register program
never sticks and the guest reads 0. Keep the RCC_HW_DEBUG workaround
that the guest falls back to.

Signed-off-by: Emily Deng <Emily.Deng@amd.com>
---
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
index d828812c9600..12daaba2fbe0 100644
--- a/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
+++ b/drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
@@ -43,7 +43,6 @@ enum sriov_psp_ih_reg {
 	SRIOV_PSP_MM_MC_VM_FB_LOCATION_BASE = 0xC,
 	SRIOV_PSP_HDP_NONSURFACE_BASE_HI = 0xD,
 	SRIOV_PSP_HDP_NONSURFACE_BASE = 0xE,
-	SRIOV_PSP_RCC_CONFIG_MEMSIZE = 27,
 };
 
 static int sriov_psp_15_0_3_submit_cmd(struct amdgpu_device *adev,
@@ -241,9 +240,6 @@ static int sriov_psp_15_0_3_program_guest_mc_settings(struct amdgpu_device *adev
 					      upper_32_bits(nonsurface_mc_hi),
 					      SRIOV_PSP_HDP_NONSURFACE_BASE_HI))
 		return -EIO;
-	if (sriov_psp_15_0_3_program_register(adev, vf_idx, vf_fb_size_mb, 0,
-					      SRIOV_PSP_RCC_CONFIG_MEMSIZE))
-		return -EIO;
 
 	if (vf_idx >= adev->sriov->vfmgr.num_vfs)
 		return -EINVAL;
-- 
2.34.1

