Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5799D606A31D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uque/Q4c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E744B10F17C;
	Fri, 18 Dec 2026 01:22:47 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010026.outbound.protection.outlook.com
 [40.93.198.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAC2010F17C
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 01:22:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXrXzrsgBeuDfyq3hFpKT9T7pLGLxR8nZlANYLHlf2RXzIQeSeWdfVOCSJ8f05QBK+nrkg5Nb4spaJypOn3kMTGOeSZKeJ3Z9/E5WY4oHzMofmLGk5w5qatlLW3JYkIsIz9FDSL5nIjwuxBxuzam0PjIWPsPBwmpGy6uJiu6vJNz81A3aW4fYgkI6Olklnt+YmpOP1kFrBdvXqMCl9nrhz/QniE5QOKcZFlFgarhsievxFxefDp20ItKJwC/zcO+ZT/Ejv+1ShM+dwUyDK+xopNnaQvUI5NhlAX6WF5k0ZqXOEpAU9+gAs15/VfsnMnsv5brqSC2jSNK9vX5YQpm+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ZMuHTSvwUBSBuB2zYUFdQN9NyYS5OWgLg9gEZeWX24=;
 b=r+Z8jqx1OujOcrocY8WpdA5V98zzR5OjSgbzrm+Df/oPO8w+inCJxS4t/qwEcw2TgnVbk/iUV5QUhtoBBI05C89TzfedI675E7wtJNZrA31f3052vdV+V3VT6GZ1paMCr5GOLS9TqLFnbugRYb/oIZD9GTCRV7Vhpe1sBv5XM1BupOS1hdBnwP4lkMG94BpAI1Dhi0ZzBQg1eMwnsObGPuxVlBVjLXpMSmpcLqGQJb7hXXIrMU6UP47NjDjYwK69JLYfHL5SCvpm5lpQekWK/hXBvawgLEPu2IEQPU9MJw3s/7YUuGkqz4OmsDfhI4gPgkHJlMIViTH1FotmGmborg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ZMuHTSvwUBSBuB2zYUFdQN9NyYS5OWgLg9gEZeWX24=;
 b=Uque/Q4cJnWHVCQ9lPw/AEH3gIGACy8seq4gCzOOOsgUTAPP9HrNg80GTdai+f41NBT6YHxQe8FfouYnr+MpT6ay8Vqsvb1iSNfUiOeB8/LFUjfqlS7y7kLzydcgJcvjZr9lHQGB8wysI1juWp1j3Pnqi4aqED15ourBswer14M=
Received: from CH0PR03CA0410.namprd03.prod.outlook.com (2603:10b6:610:11b::22)
 by PH8PR12MB999298.namprd12.prod.outlook.com (2603:10b6:510:40b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 01:22:38 +0000
Received: from CH01EPF000BE941.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::69) by CH0PR03CA0410.outlook.office365.com
 (2603:10b6:610:11b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 01:22:37 +0000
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
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 01:22:37 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 19:22:36 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <Pratik.Vishwakarma@amd.com>
Subject: [PATCH v14 01/10] drm/amdgpu: skip unused entities in
 amdgpu_ctx_fini()
Date: Thu, 17 Dec 2026 20:21:49 -0500
Message-ID: <20261218012158.2695472-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261218012158.2695472-1-ruijing.dong@amd.com>
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE941:EE_|PH8PR12MB999298:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bfe084d-7c69-4f97-bad9-08df5ca5670f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: KQpNNXZS3pv7tYgc4H+QwlpXvbovXUuXfmcUy92QhDAKjHIxky5L7m2X7DUEG83O+DlOiM4zTunoVySJgqsFcUuU8KtBG8gkUXto9U07ZYeJ88x0ccbWR0+xaIQeiS01T1ufIdv19greK7PZGvkMFNI5nobIk1EGf8LhV7gYB+Y6YMwHGZuB/8iV///g64hGJlOWIy9nW6+TabF2CD+X+bHc8yuNjmudolpShrPqLUdGuoe6lGbNr7Fnv3TQKHr3TyI6ZNvYYeniTuIGD+6H7EB+A1cf1PB/MJcrKBqklgKWm6JjLMsQEciwc/48NBVPjUUUlGOk9ZybBmC7/O31B60nXkAY4dvj3CbMoiBNvhSKON2BPSin870ItOnXMPHH48sYK8UYQyOQe1Rmu0Ztfb5juYzKDwPei1c2Qw+i78RQEi5uqbpgpSDgIG1Ik2vqH5I2/craU0VptnEABZVcyAVNN08NAD9RLy2cmXb7bNw/D3iRfiVF++NFn6cy4D82NKPv6GyUNR/P/2TOuykNtfe2Sw5H6zu9dVoFEmJW5/ESLRahP83kaXeWJHVUCuO+13rz+TeaMZ3G1NH3aC2QA4vuisYRh676JbJ3YbV45RFq2m2YWjsPjI5JYLPDV6YHQKp0q3HSNyPaE160wh1nYKON83pV5EMSysFbfdNjoRliG37S9kvT7NrW9ZJNPV47n13wkViZXhgVV04lz6qczA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: U3rMLzq2AcY4IoYqxnl/sdEQE5A26Gjw+1e7zEk2YiAL5PeCxzpOcC92AXsbvBbQx8GaOll3YzeHtI25Frt52TRz9MKNxl+6KYCLmGTjWWJFmh+qbTeJbT3xB4fhVvNokNe8kU99t8T1AiKrgUTa4mO0ccoU8ZhSpqoAFeLzU+N4OrXqG/Tt0wMlM95og5oolrpDnSu3nS6TcCZWhOlAh9RIsqZL22ZRhP3Ma3sf6UzVWw9pE6YQreC1aotoPNKgsAR6dtMJoTtxQk8e0ICACdlGlYIchOycXnGj+kP+a4KoK9U28tZiRSfFat+iMr6aNEGFNAMxE/Hy+yDU6axYKXa31Ydagq1mwrQMQTWPSNAImNk8cEfHhlwWYaEKq07JFlDHULG7KevgtlOexrI2kXc7m4XLx6cAfzr93MgFC5B722oJqJyQn0tZRyiPcWdx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:22:37.7540 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bfe084d-7c69-4f97-bad9-08df5ca5670f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE941.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999298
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A context creates its entities on first use, so most of the
AMDGPU_HW_IP_NUM * AMDGPU_MAX_ENTITY_NUM slots are empty. Do not add
their zero time to the manager: each add is an atomic operation.

Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
---
v13:
- new patch: the NVE HW IP types add empty entity slots to every
  context

 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
index 2f0349233695..d0d839b38578 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -421,6 +421,9 @@ void amdgpu_ctx_fini(struct kref *ref)
 		for (j = 0; j < AMDGPU_MAX_ENTITY_NUM; ++j) {
 			ktime_t spend;
 
+			if (!ctx->entities[i][j])
+				continue;
+
 			spend = amdgpu_ctx_fini_entity(adev, ctx->entities[i][j]);
 			atomic64_add(ktime_to_ns(spend), &mgr->time_spend[i]);
 		}
-- 
2.55.0.193.g27ea71069a

