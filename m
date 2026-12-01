Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CF2606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xQcFjL4c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC02210F948;
	Tue,  1 Dec 2026 14:16:35 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012060.outbound.protection.outlook.com
 [40.93.195.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACD4910F946
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 14:16:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UvKNOTqpWIsnTnnb9yYCT4K/5eDl6YHtFfq3F6EvzkYr/40DTkWbtGU6PJlfBBL/ywN/Y2y0oGIqf2hcWLM1Ipi+a4+kLXe2/S6gmcglR60kWhYXmUp3UH3A7xLSkQxlX3Q+wOE20rTHckZ5fDsIFBwZHsQHhvxBC0Amfz6N4t0KdFPRekiP2IORPG4hRSefdpTq4FQQ05sWzfxEkGCipnlKfTiJk6qU5fIihfcal54gdnbJN9GXeFqqV+NoTWxKzLNAyl/GuDQiPHqey6nyl9NJVbYr0o9EHgK9IpTzQjc5qT62szHpdPc14pLGT4YMM7zqqechLQ1ZjviW9cGLeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AMnCqi1bDbaPV8bZgubF/MlzjunJ5uSqwDaDXiAnfRE=;
 b=cuT//MB505L0gxy1HiTYNvuoL5X/JTL4zsDKyE/nQHDegBdCKvtwIGnCgaclLbK6xUbeK/Ol2yyHPuWS0U4wjTZt89G266B/yivhalRomzrxyJ5W2kUaWB2Yf8kdtJedkz0W5nzP0wLLb9Ai9liZMguH5JH1u1lkOUhXIndkVZA609NQB1LuBtUgs2OTqsYEzr7N6hq5yJp53n2xqqW+xzKeNBS6mMjQljy5r/ShLr5jhhXX7uwphDDhKRcboaR9IkodSsFIHnuBHO+hO38wVOG4yOHGJwISNWCqETrhOz0NCaxDX5Buc4aOxfUtPeGGrjlbAtPlpl58xS7TN7ds4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AMnCqi1bDbaPV8bZgubF/MlzjunJ5uSqwDaDXiAnfRE=;
 b=xQcFjL4cDFCoQbGgHFAWlPvRMUJm7l45WcVCji/7/7FvJPlw8gRax5PKT6thfu3323hpH7rdP48Fee8awMHLI5QoTbVNV1vDmWBXdWiQO9SxTcwML3tJkSDlxhD2biEK+6dcvqOGm5ttyBR8G0O1Y7+bSCVwsJ8NbpCFCFfIgm4=
Received: from DS7PR07CA0010.namprd07.prod.outlook.com (2603:10b6:5:3af::29)
 by FT1PR12MB863618.namprd12.prod.outlook.com (2603:10b6:170:e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:15:15 +0000
Received: from DS2PEPF00006E23.namprd05.prod.outlook.com
 (2603:10b6:5:3af:cafe::88) by DS7PR07CA0010.outlook.office365.com
 (2603:10b6:5:3af::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:15:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF00006E23.mail.protection.outlook.com (10.167.23.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:15:14 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 08:15:13 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>, <jamesz@amd.com>, 
 <Heng.Zhou@amd.com>
Subject: [PATCH 3/3] Revert "drm/amdkfd: move TBA/TMA back to system memory"
Date: Tue, 1 Dec 2026 09:15:00 -0500
Message-ID: <20261201141500.3346608-3-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201141500.3346608-1-James.Zhu@amd.com>
References: <20261201141500.3346608-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E23:EE_|FT1PR12MB863618:EE_
X-MS-Office365-Filtering-Correlation-Id: cf313984-af0b-4c15-2673-08df4fb584f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|13003099007|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: QchjBrDuSlOldiYP1DmPnoRH68J/zQTvT8CYt54n+GxfH+CWqVqhIl7k7UC4WClUpFef7RgHJugApGllCmiFMcKqBMO2rPrIhp2EohDbBI5xlhU++fxvf9B8tUcL9ADQvfYLgrAjmQzZGjSMwu9PrvXhiYQCmSdA0maKvtQL2RTKZHf1xddCNB5izvcxJBKf40Sda+khZ7XawPWQOIbnTy73FS58PbVWYnpo3kiB8wLy1IbVjkwVBL9nKw6wQJnz519IAfebZrN2NPs0jZnwnoNOSr+y9On24ws4sh4UEPRG2CE6Wa8/BT9VpOxG2CsYS3VUtYTYg+HNezynJVb2Q8gp9MJf/FRR6NVQjkDp9W2N7Qoe+0lSD0FeBJZ3JcGsf8qoM8vGLkpDD5tvJYGY3zdFkb5AprMiycmRjs5J+TFurUzXZXY9x9v6KjEcc72gGH4GIHwNUS3dLhsVxGeQGuHPwTH8b888AG2BHSKsmDszj1+J0mQkFWYnw28isnnMTevGtLjA/7kdVxnPWB4X4CozyNcDNl7aa296O7PUNasfO2geyVLqgw6aiOaP/OElSf/QMHNah+gzgWSRkU09q+BKasyNlE5PBnh5n11ai83B0UQGazju5fB1zrxz6p/JNCsQDImeBNBZRkonwYWvTg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zB2iPb5ooqBj6DlUX8r59LHXEuMypgnWsQBiMg8KmTHnuPNLo68Lrww3ddRcUn1haUFtikObG9srhAe3beVKDaD8fblq+3ggPtb7dijJ5KgO9vwdQ5iYSoBYrgo42ym1qlLq7uxtQLiml7Keb5sEvwQCOzoI2Tzqz+gceIuKXNJ67A4MizZTtSMNJcqW3tfMxTt5EzhQZuCE27Y/jfMChw8btqWUaL1+yQQAy1n2U7tS24JW54dlill/5FA3SIeJk8ggxcEajSv9VQwMHvrrapLfKI2QxQxmnwHbACFeiSxEQx4whB+xQbMXiqAgZfXBWt42HXhYFhFDQ3RlQjoFHOT3saMT4DIuCyGcbCkmLoXVrO85iiEBwvypkBD2ik1PUSYo6biGykv67w5fuXPrpo2aztXNNJz3/0UNao+LI8VENOHcNjdI9WgnKCDE/zK1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:15:14.7563 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf313984-af0b-4c15-2673-08df4fb584f7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E23.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB863618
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
index 7118ad38957f..81fabc0edc34 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1655,12 +1655,7 @@ static int kfd_process_device_init_cwsr_dgpu(struct kfd_process_device *pdd)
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

