Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C76606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 07:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aKnwIp9B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D91A10F2F6;
	Thu, 31 Dec 2026 07:25:08 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012033.outbound.protection.outlook.com [40.107.209.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CF5810F2F6
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 07:25:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nu56d6rsnXBwr3lmriBp5fYwy5ZFuGPOSdRhhURwGVLn7jYycF43H7u4UZRkF042GnqCO/xMecE3FSbqdNUm8sGS/RAZUKKEO0kxwZaEZoxiILzKC0mNm7ZrSM/4SDp5Se9GG/5bKd3ytCHI8cKok+qkWTFr1sJwabK2vCRdrxuHH0qmfaD5TqeF9WXLZWm742bG8g/zLiLC3PBpZ7BNAPPLX8QRPJ7akv/Lzbmld32LOcFTsAEwPWgkYpYQbyiD19CZpzRdiz0195gCUnlYRBtarBKefgpynb67PTFJK+TxwQk0NRyWdw5avPpCQ60oV4y3sm9s+uRx3+ACeY+3ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g3eS+aPFjj1q4VybyP/6VYDzRiYhpeIK+M2o+EruBsY=;
 b=SeuVKhkyU0HXsk6h0aMxQ24ENtBQHaiGpvPAz0l3lMOKqTjiAb5tTLrOyrVYKUSqoqzgnH/uzXCCg1SxqL5AmvD7c9JJR0N2IPpf7bfmdvYMZb2eTB3ILGwn1TTEip5byhZQ7wGgHEbj9dFqWyvHYfFxr3IMEy2ycgjSirs3JXwV4hNkmPmTR4C4Je7r7maKODlVTeG0YwWudrDLDb5QdsaoJiCCUFzYrgpX4x8+me90MfoHK4DHKglg4omkZwBMm9gr+QrR3SP+5m7UI+ZtigfnRnVxWu2SqEmZOoH4Anfj/uEowMumnF+LXsfTH7OL+csR1kz0DKHZe9dONjWRMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g3eS+aPFjj1q4VybyP/6VYDzRiYhpeIK+M2o+EruBsY=;
 b=aKnwIp9Bb5rvoEN9bhbqdi8R5tOYIJb1pRceslrKn5LlyYwaSj2MA9U0IesrcxJ2KPN0Mp0ZdGDpxZYf2VJxO7Rw3aSuXoqBu828zzXVqZpYvfZu05SkUOeVKDEFGqtxtLCzy8Ru1mVieger+yu8zIh9S8mDKFweiA7FUxjYJhU=
Received: from BYAPR03CA0025.namprd03.prod.outlook.com (2603:10b6:a02:a8::27)
 by MN7PR12MB219968.namprd12.prod.outlook.com (2603:10b6:208:632::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 07:24:58 +0000
Received: from CO1PEPF0001885F.namprd02.prod.outlook.com
 (2603:10b6:a02:a8:cafe::60) by BYAPR03CA0025.outlook.office365.com
 (2603:10b6:a02:a8::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 07:24:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CO1PEPF0001885F.mail.protection.outlook.com (10.167.249.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 07:24:57 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 01:24:57 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 23:24:56 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 31 Dec 2026 01:24:55 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Felix Kuehling <felix.kuehling@amd.com>, Jonathan Kim
 <jonathan.kim@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH 2/2] drm/amdkfd: Use both links to calculate peer bandwidth
Date: Thu, 31 Dec 2026 15:24:39 +0800
Message-ID: <20261231072448.1673102-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231072448.1673102-1-Jesse.Zhang@amd.com>
References: <20261231072448.1673102-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885F:EE_|MN7PR12MB219968:EE_
X-MS-Office365-Filtering-Correlation-Id: a4e9efcf-ea7b-4e80-d5b8-08df670f2c9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|22082099003|18002099003|261021123027099003|260925021311599003|260925021911599003|260925022911599003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: mTKcmw87lNbtgrWHXysWwCcBvdxCtQwc8D6ifCzfLhvisvMyAivUTUKby/PgmuEhvcaPvZ+8KIjK7y36+zy96LzSDzaONBhSzf/ZZwHciA6b6zu8evBzibKal9DX7sDILLBG/f0t+PcLXZA57m5zPLH5UU4FL6UbRYJnP/4uhOgnIraNaqm2FwWmtRUJh87IuxQIlZ06MAoneclyNpJole/BuZJl6x8O/J0w7CUKMVhlm5ncoMgsvk2QH0150ASHDmC1XpGCeQ8xRnIJ1BMLo3ZgdvJLDIH3lymKUDInQALJDHv47GcdDe2quqEvsqND1/8qKCkWuNTUSGBktQDEcbfUVihYPU33DXGyuSFdAzSXJx66S3wijaqClzJH4EHmAnYrooSPKFXakv2IRrtxF90at7ISZN7vbY6lfhdsth8nhmmYL0E1EolpVlUgPARpkcWE0TO2uQdoi/7Gm2IGTpkMz75qf5zXuTbDBih8iW8zRarbgdi2PUrZQDD7uWAEVYNkPljROEvEmw4sD4eTwzre+ljk77CV2yxhP4pXYG03q1wqJ/avgftUWzDxT9DY2OeQi9lobC1oB0w0ebLhIdIkrBdQShJ45KQUOXJ243faVN3HhOEzW2CbthnpQWtbdPrERfhD3tDCmnOhfHcE+Lq7qJ4rQym+VqW23SayVN9lzk76jl2y2MDxAGk/itmeAu59mj9DlAYMYvvpI4xK3Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iDJ1P7WPWZUDiCMJ+si2JC0ofIx9vVJDW8KV9itGgBb7I3RE+UeWNJjedvJCMJ3+kYq8XeKbnvmhSn5dWJziUExXZQFByQgV69kOmCi9RyQtS/k3C8l7PDPyXBVXVY/g6z5zzAlE1VtijcTvimAeLCTIQd4PFcZ7DqTqlWLMR1BFSjrPjI2afHXuci24Kp/WJr348kkE4hTLqI+FtLjMT0p/z7ILk8Reo06v336erZKsKzEI8s8ud5WYxM0ZXMsI4cqkPpMOD5YjlIoBOirpOATLWuWrT8cOOyYNBgj30GvebPWTzA5XNhUBoVmrBBy/TE5t8LIVqVaL1J8HX2EA4vreUImALie4kaWNGfTWB2L/6q7T+RxTJxKCqBwB+YtQRnm//v41P3wLj7j9Egne0BAPbb18zHC9+/APjsHYNhDRU3vUE3rJDtmxhz0mp64p
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:24:57.9141 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a4e9efcf-ea7b-4e80-d5b8-08df670f2c9b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF0001885F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR12MB219968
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kfd_add_peer_prop() takes the minimum of the same link twice when
calculating max_bandwidth. With links reporting 64000 and 32000 MB/s,
KFD advertises 64000 MB/s in one direction and 32000 MB/s in reverse.

Use the lower of the two link maxima in both directions.

Fixes: 0f28cca87e9a ("drm/amdkfd: Extend KFD device topology to surface peer-to-peer links")
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_topology.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_topology.c b/drivers/gpu/drm/amd/amdkfd/kfd_topology.c
index fe514e462311..5908042907a2 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_topology.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_topology.c
@@ -1521,7 +1521,7 @@ static int kfd_add_peer_prop(struct kfd_topology_device *kdev,
 	props->min_latency = iolink1->min_latency + iolink2->min_latency;
 	props->max_latency = iolink1->max_latency + iolink2->max_latency;
 	props->min_bandwidth = min(iolink1->min_bandwidth, iolink2->min_bandwidth);
-	props->max_bandwidth = min(iolink2->max_bandwidth, iolink2->max_bandwidth);
+	props->max_bandwidth = min(iolink1->max_bandwidth, iolink2->max_bandwidth);
 
 	if (iolink1->node_to != iolink2->node_to) {
 		/* CPU->CPU  link*/
-- 
2.50.1

