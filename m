Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF13606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 20:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oc0mE+oX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2643210F8C4;
	Tue, 29 Dec 2026 20:34:00 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010063.outbound.protection.outlook.com [52.101.61.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F58310F8C4;
 Tue, 29 Dec 2026 20:33:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pw4zb/iEVATbG8SHzSmWO7eyTdBBdpdXcRaLIe8RfAjzIqFWrK3Z2lByJ7NAMqV6DthXtHhv4LygyCRUW0x6Nn9JJVR2UIE5PrYawkuX70z3TklORCAuMxJJtFFcFT5VqOCs3GTlbsHtaD3k5A0CQcyLJiJ45+3JijIIHXZyiYQVtnlbsZrEU1QxMGuoISKuqRHwkJY08cN6XpgkwBmwbqtBrU6SWCK3vDelG0AT5Ux5hcUHx4NqTlg6IFDVp5//zYNwzu8jn/YShxTX5RxaZmV4QDdDilaBoWN+pP7jiAgAguUV9KEwqLs/Mg77BXN3oaRPSuolyaR3YwUzQVgVCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oCUepYG1jtplMIyf2gt7gTxqq6n3b0CxzWAisFWECVQ=;
 b=rv5YN6jN0y90LXiIK6GAFwKgCGKw7rqrTRIgd7u3roYiHk/wGIQCwkmQRk21J+2hx3B45tO284MwTnZOGy+H4mQauQkLvocYxfDnQXZ1LGYFiU7ZgB5dPnmfd3yjB7SqJQ6mN0QfjCkmaICXBz+WoWjXyDofmgdgxtL4JTLOHSjGFHqM/Iq7qx5xmdnTYtsQeTBnJ0f9g0KS2qZaHt3PUO4YTUXFAAvXgvZkJ8jpZ/zhAoJuujh273sExCiyvYfag6+MkRIg9ZmWQ7zXJGy15FRyZGoSc1KVI5QNQ3jMWGZ1Gtxe+kQzyaeNpf/rIl3LvbbVK3+aqhMm4ZVhD29l0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oCUepYG1jtplMIyf2gt7gTxqq6n3b0CxzWAisFWECVQ=;
 b=oc0mE+oX/z5Z3F+/AAkQB/u+nNDySVdLl4yHy86m9oigM4KhrkRQfsBiDrU/BIiHZo4ec6u37vRQbhxHo0XhXjGp0RLq89SsOdioclNSrQKGDVOuJUtiUZLnG3KnGG+qTZ0tPcswuIOw7AZhhWQUmiNoMF5PubLgp20jeF3Kz4c=
Received: from PH7P220CA0124.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::27)
 by DM4PR12MB5722.namprd12.prod.outlook.com (2603:10b6:8:5d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 20:33:49 +0000
Received: from PH1PEPF00062F29.namprd02.prod.outlook.com
 (2603:10b6:510:327:cafe::9e) by PH7P220CA0124.outlook.office365.com
 (2603:10b6:510:327::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 20:33:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH1PEPF00062F29.mail.protection.outlook.com (10.167.243.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 20:33:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 14:33:48 -0600
Received: from flamewok (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Tue, 29 Dec 2026 14:33:48 -0600
From: <sunpeng.li@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: <amd-gfx@lists.freedesktop.org>, Harry Wentland <harry.wentland@amd.com>, 
 Alex Hung <alex.hung@amd.com>, Vitaly Prosyak <vitaly.prosyak@amd.com>,
 "Prike Liang" <Prike.Liang@amd.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, Leo Li <sunpeng.li@amd.com>
Subject: [PATCH i-g-t 0/3] tests/kms_display_reset: test display across a GPU
 reset
Date: Tue, 29 Dec 2026 15:33:32 -0500
Message-ID: <20261229203335.58356-1-sunpeng.li@amd.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F29:EE_|DM4PR12MB5722:EE_
X-MS-Office365-Filtering-Correlation-Id: eee9649c-0049-4365-230e-08df65eb0b5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|261223233116899003|82310400026|1800799024|18002099003|10067099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: P3YvvwkPI8RHyw6BfUrpRTlQ2//UdnCkRs257d+q6Gt0ZmctxtATSOVO8RcB3l6unah//FW++AedxjAsPLUvXXFz1jspIeRhhU2f3sKnStRMOdsiuWK+mqFnILsDsELzIfY3gDDBOrb5oVpD6k78xKEnWg12/4rTrR1cEKrEOEnUkW9ev+lqkMEIt6/DD0mvAoh8u3447O504Re7ZKFk5BK6X/Bgua7ozmRLQ5rRlj1KGy1Z2buEhB5HRaAvfzDCii9PrzjEanslBinG+q4r8FM18C8vHkSVQmWM2cpUuyfb3t/Um/ncZSB1X/bh4TxY4pyhdDRXvI+Q5SVToQFRfVXYzos3pJ0y03ZqwJF3oBrXSQpv27Uo51edzK8bWvz+K+BKXO43JD/jf+qGrRFED3rw+AjjsyFOk8+5y1+ufHHNK/zbvSKO3S4jR/28j7J3iTMNX+gTqA6X+VKFIZ2nd1gGH3g1/ibeavJheMqmvSFU6uqCThnsxqbfYiBM+ZdvhC0DFBq9dev5vv4/z+Vj86Trg/zNpbT3pAlIlzFu5jb2ktHMcfLe8QdKGidpxtqUHSWmNEx0nQ8J7zZv3ot2MOyO6GUSFfSnAKknyBaQ2724+QcVHlSqz3BOc9Om+57jttL+paQqgGakPiRWpe3IO795hAvXWDY7H/E1Chjdbdz+GohB4G02d6+S3DG8G7s9UR0Z3I3o3bw0F77+dbMVvA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(261223233116899003)(82310400026)(1800799024)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1fVuX6lxcRiyodMYIxzQNnJTNozvjldwEjDPv15ZgtCeRpwhNSPai41fvjksiuD5riaahoovEV8ANXWmpVoaaUgKmWp0qYgZlWSXaqndYb3UFBg/gtEFFwDC6K4IEdPgvDD1AOA6iihqurAPojVkAqxM9FWrFiIXHJ/gIOZj9WBhc+l4PdhQ9KMq31Ht4BxY9/LYZ96B7oezUJkMwKH+2ch2dt8RnLkNvEDVeofqn8m+iDQA1mJtvERiwglax7d8Wnl9NlCTscjf6gOoR2yG0x5dLVEdjH0ZthQuolJobDMHZyjt5yPk1q6dr+ojrcE9lWvvdwr9EiPoMaptMYeU58VMRHJlaUqHIMxlCacGOeY3C/I6QLTWv82r3ufb8s6NPz6lYzFG5tnv+F4gtAizPs0rf7dz7G3OgHt0stPt5M7V39ePac/TOLgc+8OpyKcj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:33:49.1412 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eee9649c-0049-4365-230e-08df65eb0b5c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F29.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5722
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leo Li <sunpeng.li@amd.com>

Add a test for what the display side sees across a GPU reset: vblank
counting and waits, sink CRC capture, AUX transfers and page flips.

Patch 1 moves the debugfs reset trigger out of amd_dispatch into
lib/igt_amd. Patch 2 makes the generic igt_force_gpu_reset() use it on
amdgpu. Patch 3 adds the test. It only runs on amdgpu for now, as it has
not been tested on other drivers.

Leo Li (3):
  lib/igt_amd: add igt_amd_gpu_recover()
  lib/igt_gt: support amdgpu in igt_force_gpu_reset()
  tests/kms_display_reset: add test for display across a GPU reset

 lib/igt_amd.c               |  27 ++
 lib/igt_amd.h               |   3 +
 lib/igt_gt.c                |   9 +
 tests/amdgpu/amd_dispatch.c |  19 +-
 tests/kms_display_reset.c   | 776 ++++++++++++++++++++++++++++++++++++
 tests/meson.build           |   1 +
 6 files changed, 819 insertions(+), 16 deletions(-)
 create mode 100644 tests/kms_display_reset.c

-- 
2.98.0

