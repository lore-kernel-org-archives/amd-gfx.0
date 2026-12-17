Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4F1606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 03:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4QIAEvgq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4505810E24F;
	Thu, 17 Dec 2026 03:52:13 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011033.outbound.protection.outlook.com [40.107.208.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A047710E24F
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 03:52:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XJ1pVltEmJneyXz4OueWGva1tSmH7OJ14yBR2DpzTpzOrAYQNUj/eON2wlc7NKzZqOQhJMAfBV0NR8cF5lrQH1IGhoLL4egfOONZAK9btiNXiInx+P/uihNAb/ujtzdhypNj7mqFmoUYwsKLjuWwnX6N8ZOajy+wdJDChnZ0aboiAkgZQVIwzdbqgL7sPyjHn3MObe/xKQpRgwqx4WKJzkT9jpjvWGUfw2gejwZWpE4mBhjJfSYE2otTW2LAVg/rxhdD550HTE1pQZLxVuiVikQH4ke5wz8rKRoVqJl8r+uFhVBDGt8zEgcPAbcm9CoY0IkW8ZVYJLzNyJtwEbxEXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ZMuHTSvwUBSBuB2zYUFdQN9NyYS5OWgLg9gEZeWX24=;
 b=tlMLd5EwPyDVnrtSIa2UGgzWvXWHtLtqc4e54rNeVLraBVn1my/43Q2nSrT5yR9hMt9ysXo+qwlzbL0ekHKxsDvopBeW9yxhHjbpl5AXT3CYiYSrCxJFwpV745/LXF7VVC/LWr4ReJfZqG/KVq7f7oERAehnbgboTa7WuOVg5y3V42Q9eza8fIKR9UA9SgDY/4az0FFSm5ojKdc2figAlNTgVLmyRKTFw/JXI0vQzqd875p/gVVCtNok6QnnB+KUJz5jbi0i9da7MTxFg8TemID4TnTAxiOZ5q1GC4ZG/iYkXyK+BJKCj4wt1ZgTxduHNbqYvJxTTNT0Ggk1BzvBvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ZMuHTSvwUBSBuB2zYUFdQN9NyYS5OWgLg9gEZeWX24=;
 b=4QIAEvgqtEl8klzxJs1C/tJF6iHsDgmZTQDJQtJPxDjJUiV7NoAYU95IV0m9KN5nsXggNc7FNZpYWe3Ds9+EVTs1MkOS3/Fi+a1/GIH2iX7ayIvAYUXm+svMwH5f8XmHO73APl0zT+VSMcwDS53ZoOzvg+xBWwKDYWAP9TPCA+k=
Received: from CH0PR03CA0216.namprd03.prod.outlook.com (2603:10b6:610:e7::11)
 by PH7PR12MB8777.namprd12.prod.outlook.com (2603:10b6:510:26b::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 03:51:58 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:610:e7:cafe::9c) by CH0PR03CA0216.outlook.office365.com
 (2603:10b6:610:e7::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 03:51:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 03:51:57 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 21:51:56 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Christian.Koenig@amd.com>, <alexander.deucher@amd.com>,
 <leo.liu@amd.com>, <Boyuan.Zhang@amd.com>, <David.Wu3@amd.com>,
 <benjamin.cheng@amd.com>, <yinjie.yao@amd.com>, <ruijing.dong@amd.com>
Subject: [PATCH v13 01/10] drm/amdgpu: skip unused entities in
 amdgpu_ctx_fini()
Date: Wed, 16 Dec 2026 22:51:29 -0500
Message-ID: <20261217035138.1031171-2-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <20261217035138.1031171-1-ruijing.dong@amd.com>
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|PH7PR12MB8777:EE_
X-MS-Office365-Filtering-Correlation-Id: 896e1b37-b3f8-4afb-dc0d-08df5bf1194f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|22082099003|18002099003|261009223027099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261026121527099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: inMXm7xXVFE00sYXXltN0vkgCdEQXgAkAMIee+tEGJy+t7upIWexEnxF7Lnssk9Nc8GHpTVcA0X9aPQhLYmHDJz+P76VqpIgl9O/ApnzfMlrvD5B9B39Qm9awwQWIrT+yW340JoRZh6wAh2pytUsNF7vTEGkAm3ASfHBcB7w9pz8IcVlnAXj0E7MbbH20X4Z0mhU7qtv7g9Mo44pRAOsmR5+PtARSMLSEmmDunItu7Wrlbohj0w4LSJ+4KFMHmQHCtvW0nlpctEvOoRdsaa5rxkblMUCdjKnMWhClx8sFzaMvuWr05nHWCEpB7nJ7quoT9umhVO2fLssFbi6OBYIFGIB2e76JtKzW82Oe3A3NkBeW4VAG4os+HrVa9A365yMQRTf+Sz6e1cxpHfZMBRlTZna5gZbhKGn6Xxx761ZBiP/+JPFU+LknEZDlv0TrEC10MQvx4G6KNIsOA47mPKtZ+suy+BzLaooccBXmIw17IbZyXWwDH5QJJd+mMq+z8hHF5fcVGUciaizX+UI3Udmq8OHX2sEVsnLiPm+vCtzef1wY13kHzOM04onb9557HEH51ayzZ0t7Qnvn5QhGM/EgGqLw5tQp23+iwluK34mPeo1f5YqyiFqpVAhh87YO7LFbLw0S/oF6syVqyrVS+I7mQA+HTy+O9AYCCxFHERByUwmBs0AU3LzA512TpwRLsX8bfUiHm3OkBnja8iV3an85Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(22082099003)(18002099003)(261009223027099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: N/Z1oc+jA1J1cY5XG5UVZEdA2OgtSbLJvjCS8hHbkAu0fSVn4wkoLYDiuOg4t5ew5iCddymfVjgT/HaRcfb5N1juO9ezbZdyKNl/bLW97cV3LGNc/utkaDVw2h+Vp5X4dYAqp/5xY/f2PVhtWYDfdU4VJebTjf76u46dH0vQ6f6MULubc+UxtWzAUiohX5ddkA526NgoZXP8TG/UkPABS0wm9E+CjATuDyrxAF4YWx7Rt4j3Ied8OPNSGcicYHio07fj/0FCS8A3s2AZoBO6yPRGmB6ge3w99pSA8YhjhdolL+SoNzzp5MmXb6WlnhILmvcEek2ySTWCT0sNSlEJ7cUWoS3TJI0YUbjZGajvHR0v/tSET4UIyeJDA3Ppnbvzsw6steGflNPzzTBemgF26nu6Q1ivz9zkEi0q7gItwD80MqrFPfuVfAjBAeTzZefI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:51:57.9363 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 896e1b37-b3f8-4afb-dc0d-08df5bf1194f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8777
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

