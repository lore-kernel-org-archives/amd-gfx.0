Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595E9606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UoSWp73O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3548112A25;
	Wed, 16 Dec 2026 15:29:24 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012025.outbound.protection.outlook.com [40.107.209.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13A02112A20
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:29:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fJ/pwtauFTaqopwrvQX8M6TApJLvVjxZJoYnXuHN45IW7n1hL0spN16AoBvCEQPZgCSBuHWTT+bP3n9UgZKpI2LUcLJA4GK+DFA7DkeEjvrZ13CR7B2rppYamUnV99K6JIkW8kLYsgFKJn0HJXMlhzgj/Fpf9r5ZsH266LyolSjreyLJZgh/zZ4ppipse4QRWcB7XAeDqJoNZHRnCKVQX9bz7rGKlp4pMDM+UrIlzKeI4IuSz35hFfWtHPvVBM7e7xgHZ+K7Fc3Ke72+XRIqvtYBn/0G31i6LFruUrSG1znH3+Jc1JCogr4dtfEXvU4SxQ2jTCFaiH1mtIZ28vG0Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8dbvnscEbyqEuk7h6kn+mq1Lrb6Z5VVH/9qxrCbjlwk=;
 b=R7mjyVKP0vxBIuColz/RMxMT+0Xhk46/waKONXIHzyDuiiqc1WecjovUWHJdO6ltmMhHbz2fB+i9vWrjmF3ZFDwzOou+GlPvr16LFbzGcCOcEoFii9vcnlKW9+/XNfElBOA/ke/37l8iKnJJlFLTLfv5Jtv8oPwGPafF2MvYtAFmjdJl/PEyABkzXnU5+PCL6eGzziTHE1shCRiQ1WqeOBUCwPgMquRWwbQp6V1I6aaF7sRljRCn16011/LuA/E0C4z4Q1hxHOy03MYmXOUiN3xF7/hct3MPhpiP2zRz6R0QxXM9BvXV8GeWezfzOl6TP5cuwYyr78waOWNdttxAyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8dbvnscEbyqEuk7h6kn+mq1Lrb6Z5VVH/9qxrCbjlwk=;
 b=UoSWp73OdW7OJrsnszUzHJknyoQtzsK55rLjQOlr5itnzHl5Jseqj6TG5ATJibL0U1YHRYiArxmnAsT3Y0qB3T3fu1/mnn5k1gYYL18/8lhWHvmimXTBAC8m1mCDOvgz9/rbwSKEn8Oa+adu6zejf4kgWbFMKkma9a7CiJZ7zEg=
Received: from DSSP221CA0007.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:3d5::18) by
 CH0PR12MB8531.namprd12.prod.outlook.com (2603:10b6:610:181::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Wed, 16 Dec 2026 15:29:15 +0000
Received: from DS4PEPF000001C5.namprd21.prod.outlook.com
 (2603:10b6:8:3d5:cafe::38) by DSSP221CA0007.outlook.office365.com
 (2603:10b6:8:3d5::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 15:29:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001C5.mail.protection.outlook.com (10.167.23.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 15:29:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 09:29:10 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 09:29:09 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v6 3/3] Revert "drm/amdkfd: move TBA/TMA back to system memory"
Date: Wed, 16 Dec 2026 10:29:06 -0500
Message-ID: <20261216152906.417388-4-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216152906.417388-1-James.Zhu@amd.com>
References: <20261216152906.417388-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C5:EE_|CH0PR12MB8531:EE_
X-MS-Office365-Filtering-Correlation-Id: 152acf37-6c60-44ec-2fc6-08df5b8957a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|18002099003|22082099003|261021121427099003|10067099003|261026140227099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: F3sBPethEuljbgYQCDIogrB8TRvJ8l4mNAVRmxJHC5GNdIKalVps1C+ucSV2pYDJdTQdTaM9mYANyuKM1i1K/36SxOaYixMWq3amqtwGoIiCDIddQ4IzAKvLAplRTbqhdollIvdVyw4oOSbLdoBB68Z8lrOcfQDhFsb72mstpYSTW/Vu4piC7IBiZd3MhsiVOHGKGKm8Vzzm6cZUqylbu1jWQ41qDSICPTOHyWXknIz8fBiuxED+3fWiiSAhTeOsNPz5678PjO9ip0f5Y56iR4QGZndMbEqoOXZ+KRRv9zODjmG1dCXmihVLC/Cx/RCwcUgpkmFom1nABEFYaQ6OWoXrusTOXbovI/X3zRcx3xPZKKyaxq9CC5a6hDkD++Yz9bzWr8xr/dIuQAzy4zxrVgPgMn4qOIqLfyXxrVei9QzId11N4B8KbMREEKlVtb5ACwgr1rrFhu9GinC9CJ5ASGifdXBSjGFrTVP3c8PAMvnfBQ7V7Sh9P6Uht3HHkovFx9Bjff3NwP5lmGXhgs2hL0/dlSn/Mjm2xyANkaF2AsRYalqdwmYQY/M8D0pbbSQwHyv8RNVEkNYUxBOHuWsxVG3uzdCRtji2WH2pohIiPPFalB1+Xu7upFbRDBEjIk0Woelyz1gGV4w1QpsTXDQi6g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(261021121427099003)(10067099003)(261026140227099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: plOCGlkNOZBYU6PiRra+42uyBtp8zjkJCuHjjDNvPf8HqaSEx0WUK+2xB/pgj0Is1CWYSv1TLcUDhMGebERcPfk4WCU4sUT9ZQcsYC4XrKsW4UrT0IODaak6yDhS3Vj8j/wHlfJ3sT4WDlXrOqaTHfWKMwb3lZYx8p52GmbXNDhkO4Nmk+i6bonXu6FU2EnWOt3Z2vtV/TKDPClPk0uRK6PCwaLr9H0SnjaOFqeeEN5WzexY593pibCOD9mWWMC2QkB2nk7u8mniUr9KRab7VfqGPgzAwH/olpyGLyGMHKRiWsbWxrjcHrgtR0POnaQqk9t6Y19w8o3K443l0Z/IW0cw0dFXszLVa2uIhJx+U3uLW4XrHDYRfAUpzuAdFmm/j4piYfgBC1raWclieDfLPrHZLJTQT1PaZHDfHpfBAffmOid2gjvd/xnltZARejO3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:29:14.8145 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 152acf37-6c60-44ec-2fc6-08df5b8957a9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C5.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8531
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit c62502667469 ("drm/amdkfd: move TBA/TMA back to
system memory").

That commit moved TBA/TMA back to system memory on most parts to work
around GPU hangs after suspend, at a performance cost. The buffer is now
rebuilt on system resume, so keep it in VRAM again for GFX 9.4.2 and
above, unless apu_prefer_gtt is set.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
Signed-off-by: James Zhu <James.Zhu@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index ed0d840d2a7f..ea8ed6b9b81d 100644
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

