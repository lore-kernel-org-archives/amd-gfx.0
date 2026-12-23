Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96045606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N3pRkBGD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F81510F11B;
	Wed, 23 Dec 2026 08:52:01 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012022.outbound.protection.outlook.com [52.101.48.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA4DA10F11B
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sh/EYi5X23EbQmxKOcIZiYqa7oCXzuegH9QeCTwZ8RLpIA0FJz2Njt6Lx0qYTEwP66DhjEmbwvGo/APU8WLODhkWRNfb/oRxXvrv+PgY67donlAlwJ+2QVk1GQpRZf5WJ1Iv8UgPsPZa+R1Xlx23wrCpsYAZHBlooOqGmlOMG9mT0F4EWPFqBaMiEJIgyX7pAugC+fehNXZvk0XwsmijRf9rJlPJlIgbQ232LMX9E36YOohmL1delOlfVBMUCDubNWMTLPtS9wvbfvnyCTUDf6jqqo71nIlNq6N+G2PzalhJUtJtAb9aK0jNMwFB1DY3gzkdBHjKKnVM6sBVSv5uqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gVPORb6W6FQ2RdnS7EYBVGUmfztgiC3BG8anecosOXw=;
 b=idFHl+bpC+OXRNF23XRXBynFJxu+/Yt6P0lcnVuOd4tCSQWAreD5gV1NG88WMgcvc4mrg8PIqHSn08iHmDKXp0RJOoOJhQlbVvSaNv0KKXAe/kjsAJsp7LTkpk7Mv+WfOK82d5dT467qcVgqWxVcbnUBGy5eFi4a07E0fsrZ8/gC1Yi9nOpjcgZNZbjy3HXDb+NaSpS8Bh3rrJI0d97NoRxgNKcx1lpU0vqdTooUXQy63HLSgMk/8j2UuEziStbt3f/HKHN2yHy37oukTaFSvKuQY8IXBzTG45+89w96oqdtpk2yaSo/MaE+y9Y+JO7RHLjBBB6WSP9CmDRdwhZI6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gVPORb6W6FQ2RdnS7EYBVGUmfztgiC3BG8anecosOXw=;
 b=N3pRkBGDpqGw+/YL6qIkR0xVV50oXmG1gLtwNNvbtuhn1xXmYYN2jX+MterR/yguQ+rIPPXumSPemP84CAipfe7IaXcr7gInzZ06oZBfuND6/m6DHZRmYf8jSoLaWlOVNa6A1FK/KVSe/9GJt5gPqiqRkWKcy741INCA4U+kA9I=
Received: from DSZP220CA0018.NAMP220.PROD.OUTLOOK.COM (2603:10b6:5:281::16) by
 DM6PR12MB4090.namprd12.prod.outlook.com (2603:10b6:5:217::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Wed, 23 Dec 2026 08:51:52 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:5:281:cafe::6e) by DSZP220CA0018.outlook.office365.com
 (2603:10b6:5:281::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 08:51:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:51:52 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 02:51:50 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Pierre-eric.Pelloux-prayer@amd.com>
CC: <Sunil.Khatri@amd.com>, <Jesse.Zhang@amd.com>, Prike Liang
 <Prike.Liang@amd.com>
Subject: [PATCH 4/4] Documentation/gpu: Document AMDGPU user queue fdinfo
 statistics
Date: Wed, 23 Dec 2026 16:51:07 +0800
Message-ID: <20261223085107.1784461-5-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223085107.1784461-1-Prike.Liang@amd.com>
References: <20261223085107.1784461-1-Prike.Liang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|DM6PR12MB4090:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d395b1e-86c9-4af1-ba2d-08df60d1fd4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|82310400026|36860700016|18002099003|22082099003|261028144727099003|261102123227099003|10067099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: vqjtGXJ9GfsLYtnSAsonIhMclC1MDqmUsJ/hBJ+meX/PbVH6Lh8fNN9AwEU1oJ1cfT52VeYcA5KWwd4k808+9Lux2nfrN0vrP6URiGJMGUfY7CEu5mHikx8Q6K897KoBTFOef2Rmboz98JO1sRyKb+dMldh+ljV094U7fuR7JKg2Sui1P0G9TsIatdolH7VV1DynxFJyemszmz3jJ/5PeQsQiuMWasEoDdcKthkC/b0270bX8GDf9e1mIV7E4/W9xpb1h5yB2TNTLfgzo5Rdt4fXgq8EKEfsmSmAfreYjKpPm//OizTD96TkzldgZHj0hoBAcLkTEg0h9HqzM45cxPg3eEOoo0BEzDzAkzoxE3cnFuoMp9SzFeCf3zd6fNZF3+1Ume3sUHbZFM9UCmAXZijUQnGml0oHohZkhFIMEMVvMrs0LR3pAFp0gbDHzcEfqNj79mDcYV0jtL7MXnHSKCCYeec01MV580n5b2MqdURRqpMpk2ZKVDgzGuBH9+mFHTf5bhd7TEWsfQDnuWLQKuKV623ZNxYC4kxVxiFZ/pSFUcyPN7LLh2CIJAZG+u0D5hoIQetTOnmUeATQH7VPvH27hWIR3WQMkene6UOoRgFVNViCy1hpt/RgvvCmr79aCDH6+iV67/YmtcU5f8mqwN2o0MVJJw8nl9WlwodJeE60+dmrTT+sBkZluWd45HOkkSagCo80XBIGosmfyjgvvA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(10067099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GwA3I544srZ+CAwo89oG+l62u3rPXeuHnNEF0LKtmvRSwkPfckRBeru4wcWUysblYhTjTXGjwbQbMbq51B5BMdW6UKbQGhTBoFDE7hqO9Y3a3vjrpS5vvcH6oJBE3fxiWfAiyRvkGguZFwIg1J6SJAgwtKDdAMrpSzGWuuKpeZ2x+p3OjkxhCyCEEos7atR0hjmFC7eLQhYmcgyLuNDmbpVaFP1xuQABLgnTQUlb2dLbgscnjLLmvn+oo2uMzLX3EiZ9mkB72guUTzGGUsHq7tNTpNmq8Qk0XXnUGDgcvhoSafbAwD7dX5IqUWZZ2T+ILVWtfz5o5iH3E70g86dsD6Bptnyrep0fgkYf+muIXDbhKQwbXW18rLRNAwGjpugW1YPDWB2MT5usAWdlFl763VrM4yAQDmDHfinTrWCYHBx/rIxnXjYU+8/1ZUeoKvK2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:51:52.3360 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d395b1e-86c9-4af1-ba2d-08df60d1fd4f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4090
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

Define the scope and lifetime of the per-engine counts and explain
how the two health fields overlap with them.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 Documentation/gpu/drm-usage-stats.rst | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/gpu/drm-usage-stats.rst b/Documentation/gpu/drm-usage-stats.rst
index 70b7cfcc194f..93af8180907a 100644
--- a/Documentation/gpu/drm-usage-stats.rst
+++ b/Documentation/gpu/drm-usage-stats.rst
@@ -202,6 +202,31 @@ One practical example of this could be the presence of unsignaled fences in a
 GEM buffer reservation object. Therefore, the active category is a subset of the
 resident category.
 
+AMDGPU user queues
+==================
+
+AMDGPU reports the number of user mode queues owned by the DRM client.
+Each value is an unsigned decimal count. Supported fields include zero
+values. Devices without user queue support omit all of these fields.
+
+* ``amd-userq-gfx`` counts graphics queues.
+* ``amd-userq-compute`` counts compute queues.
+* ``amd-userq-dma`` counts SDMA queues.
+
+Only supported engine classes are listed. A queue counts from the time
+its ID is assigned until the ID is removed, including while the queue is
+unmapped or preempted. These counts do not measure GPU utilization.
+
+Two additional fields count subsets of the queues above across all
+engine classes:
+
+* ``amd-userq-hung`` counts queues marked as hung.
+* ``amd-userq-invalid-va`` counts queues marked as having an invalid
+  GPU virtual address.
+
+The driver samples each queue's state once during the read. States may
+change while the driver collects the counts.
+
 Implementation Details
 ======================
 
-- 
2.34.1

