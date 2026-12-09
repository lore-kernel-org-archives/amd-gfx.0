Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFEE606A331
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 19:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A3vv3uXH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E64D1125C3;
	Wed,  9 Dec 2026 19:11:02 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010042.outbound.protection.outlook.com [52.101.56.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4284F11259F
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:10:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eahLlXVsy1qfx/JgtWty3mPaWbc0DUgQX+S4OsKG33ddozuas2nozF9yoXFofNROqlE0Re5N7m7u1Md2YyiqJ9RKqjPVw0gvL35AnkxIKfhYvV5+1rVdRZTx93UlEoLdbVCNgwjMJsMvKTNK29H4QgGP3SG7Vp43f8ieq83ALY2GtIhq+PZT9u9zx3P0907+Gt0iDwEkbsVmJOCjqu+rFdRnRcp1JjPfzJGlPvSw3z2ZWKrIYa5ZGv1KxNg+eWWLklac0jFRPHE7FfcCQlpiIWiAKRcfDg819F+f71ifh2DjCLl2hl398BwbkMKbkX50wSN/4Cygr/lUyaiwRnhbkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/WVOBDuIVHYr2ykeeQGm3zHpYZIv5J51mN0APbNbBd8=;
 b=Aub/vg9YDu+830SnlwZF8vzMGRjBZ2sB0bX+VSpWIkb62ePvIw+4h3LWJqxpRumlH2NchGegq7uscvRMH4lAFmpAyRNMjgWfiFMnjZKUO2HwVpixgzTV67ftF/9eKr0scJy2scupalXNFkTSnuxa3/M+mSTBuoU7TrRenfm+lnqUU2mNGt0wnMky13OXPXgor+DDh6orCNcVts5J6tyGfofFbUfydufP6QSZFPlHhOkhbFv2+v7CicHTZqAOAgUb8zixIwNkT/pZwxa6IJi3wThjLzZNnerSmfx9w05ekGNDiLY4cI5aScz0F2khnRjYpxuryCsyPvFHtIQsGh4/eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/WVOBDuIVHYr2ykeeQGm3zHpYZIv5J51mN0APbNbBd8=;
 b=A3vv3uXHGyeDP8/f+QoB4II73QRTD2A4kjj8c2p5gRqKXFxEvjYXCVYca/8DuHdLTrvlP72hlMiUsn563TH7cLNdU4qn8EH4pFhHoA249slaL4ULX1Z/8YI14inf144d6dl74wmTVAyzHdUS7XaYeIodFe4jJPmYW1e/qJCxX3w=
Received: from BY3PR10CA0022.namprd10.prod.outlook.com (2603:10b6:a03:255::27)
 by SA3PR12MB7974.namprd12.prod.outlook.com (2603:10b6:806:307::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:10:43 +0000
Received: from SJ5PEPF000001EB.namprd05.prod.outlook.com
 (2603:10b6:a03:255:cafe::60) by BY3PR10CA0022.outlook.office365.com
 (2603:10b6:a03:255::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:10:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EB.mail.protection.outlook.com (10.167.242.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:10:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:42 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:10:42 -0600
Received: from box-0.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:10:36 -0600
From: <ivan.lipski@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH 42/52] drm/amd/display: Saturate the fixed refresh rate to u32
Date: Wed, 9 Dec 2026 14:04:30 -0500
Message-ID: <20261209190716.1867917-43-ivan.lipski@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209190716.1867917-1-ivan.lipski@amd.com>
References: <20261209190716.1867917-1-ivan.lipski@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EB:EE_|SA3PR12MB7974:EE_
X-MS-Office365-Filtering-Correlation-Id: 1416610d-4993-4fdf-4089-08df56281eee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|18002099003|22082099003|56012099006|261021121427099003|10067099003|261026121527099003|261009223027099003|261102123227099003|261102130727099003;
X-Microsoft-Antispam-Message-Info: vqqn4/5Zdpm8m0k5e59rupEgxjxKCa7oW2Gi/6H3XRPgIncAWvBih5OO8oqPeubTceGXOyCU/YTwPeWQqYtOS3p+xQUV6KrE030f7OlYX+V8tRAp0K9/vI/H92GDEe2dnXc4/LV8WQLDOAYViFJzBMQ1O++j6md8xRYdcPb3mv/cl8y0WJUgRuCRm6t6HpJZ062wRDVD37b3q6d6mrGhg76s/2SRTtYXO3sGAVoin+WDRMMVUnPixFflCfOlgfc/hiIOWVhOsJ7yuwf6p4Nz7K1hLOulWuaDDxnwD1IsVv8l3iwmG/nyDJZa7Kpuab1cRJyutBQY1RXSmMXoSsEA7xbZLLgjIJfv32X43DRqrozrFf9Gjr47fOjGJUDKcjNx1+zUf95up/jYMS+vtgE/nFomFbqgDgWdDjlJe/viuvV4OhuvlOZuS8XpiF949T4+Igtqvguxsg/DjN/IiAcxfSR0Pvnw0qgbkNo5aDtlx8Xqv3tx9nXfyzLXJ3B488+vpY8DLnTS4CpWoMdwNG7zRlbreku2IdiLU1ubrFvDnNtSdXFGeC2/Bey7SiXVtYnffJCFz+x8pdovPse39AbhxPD15YCC46EpXbro0zTSd7wXE277wsD0On9AiHNL+hjkD/BfdyL2sES44qGCauW7mQH+1GBHKgeiVaqbRh7lFHb/389d+S7i4xZlRTuCI0DnDfqJx/a5M6l8TuWdOvlzxA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(56012099006)(261021121427099003)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261102130727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: B0Uk/6dFPKLBxLYvG+N5NfWcmQsJisqrAckw1rCgiuRu3TJYCGy0g0eFFozLvMCt26ZPg46rQfJ82lfw0JwTR2/ysEya+8paQz5OJBpXoAs8XY8JY9BvpDm30VIRuqql4sUpExgmetMCRPJCgLiFzwtSOaW3N4OfSxPhqiT8D2axS44FHOsalmG5/UPkXMhwda7FOP20ZMMMZHgRCzyB2Jpigwj9p2Q1c2zFUsEmWmYV0YnvLz417+riCQvuJlSBoCagCwJ2kR7PkrqdeJ6dcUu7GH3pZ7u1UmLXzpl1Hnc3EYDuE/5cNm5ox1bzmW31U+T6ArK+YfVfPnO97WqeMu6U8Wv+AGnhpiJ0z+jWMQ5iHxSXEptmA5opfz+L7PJhejNCt6b3RVwcmc3cEvLhgGHpPslA8HFlS6n2KEpmm/5WtV2t8b96kXc9qWNYqfmU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:10:42.6866 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1416610d-4993-4fdf-4089-08df56281eee
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7974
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
amdgpu_dm_set_freesync_fixed_config() stores a u64 refresh rate in uHz
into the u32 fixed_refresh_in_uhz. For a degenerate timing above
4294 Hz the value is truncated.

[how]
Saturate it to U32_MAX before the store.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
index 318b0c5c1dcb..e55c0b08c4b8 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
@@ -96,6 +96,8 @@ void amdgpu_dm_set_freesync_fixed_config(struct dm_crtc_state *dm_new_crtc_state
 	      (unsigned long long)new_crtc_state->mode.vtotal;
 
 	res = div_u64(num, den);
+	if (res > U32_MAX)
+		res = U32_MAX;
 	dm_new_crtc_state->freesync_config.fixed_refresh_in_uhz = res;
 }
 EXPORT_IF_KUNIT(amdgpu_dm_set_freesync_fixed_config);
-- 
2.43.0

