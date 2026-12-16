Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379DF606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xeWfD61f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C25F0112A05;
	Wed, 16 Dec 2026 15:29:20 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012050.outbound.protection.outlook.com
 [40.107.200.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C9E1112A0E
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:29:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sEsVhPQijywWiiIADn8wzNAHYEiWuv/3KClZBW4+EJ/wGqnFWma5IbouRj3N9gPb3zmakq3MwqSNglAgfDFByjbIziyKy89l0Sh3cyYMjXtfH8ntzi0IDNwhQ5YtbmBpdn2mmG4LkXkU2deStgbHwWrwj+duzNK/+Qea0WwaR7jzm5WaoUojbyJjqzX//DNs/6CsS8Xxwev+C2TfvAe30Yt+FoaEHyeDgkubvrDxF/B2ZJpS+s7+sUlwJTltTNaxbiCz5IAUCi0SCWUL4rHfwxBQdyIjhrTV8x1zx+IYKr8Yu3i1NJ3XwpbmqCLcWZH0hIz/NVRXoQzoezM0EDF5+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8WNGGDnpOMhF8UpALQz2c/wIPQ0RWc1rOUKWa11RhzM=;
 b=RKW861lLy/BN5Ig6UcEUTRQCJ80Q42niR/ONgOE6mabkI34+ifkykkU1Pv+yuUK532M9Syyc9wUIBXv6I/xY8brvdqVmVBTPtRZgBIeuc9wNp9rjZtUKzz1L3XxWL1N9rgK+IjdElke/8jS5tNkLsUyWNDf9o2XadXpmxlEGA/sGZflWDaXHGqB3rfG2JwaB244idlygnPM0MN0Jw+lBdS+ZgXbjvmqofx77kAtZw3H3hfSIjqTqr9xyGRKWyw8KJOK7vftbeleMTbM4kVX7kQ8qunZTLrTYNAsOEwZr4SRVtJGP3n+u4Hbvk+Wib9wdHcpqseSK78vQQBvw2dBjmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8WNGGDnpOMhF8UpALQz2c/wIPQ0RWc1rOUKWa11RhzM=;
 b=xeWfD61fc3CCn6DOBGWPJmVCQhCzbXr+OVVh+xOUoT4laY3F6fN4WsqAT/DxYm5C5oBdrmWdPs79IzXgfMDAjPsvJVCv5QHmBrTEI1hzblHhOORx2OZb5csfXBDRMedhGD3uVYm06ti/Kwo31pITOxaN4JtRUNr27rW5aCpvZPI=
Received: from CH2PR11CA0024.namprd11.prod.outlook.com (2603:10b6:610:54::34)
 by CH3PR12MB9283.namprd12.prod.outlook.com (2603:10b6:610:1cd::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:29:08 +0000
Received: from BN7PEPF000000AB.namprd05.prod.outlook.com
 (2603:10b6:610:54:cafe::8f) by CH2PR11CA0024.outlook.office365.com
 (2603:10b6:610:54::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 15:29:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF000000AB.mail.protection.outlook.com (10.167.245.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 15:29:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 09:29:07 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 09:29:06 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v6 0/3] drm/amdkfd: keep the CWSR TBA/TMA buffer in VRAM
 across suspend
Date: Wed, 16 Dec 2026 10:29:03 -0500
Message-ID: <20261216152906.417388-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AB:EE_|CH3PR12MB9283:EE_
X-MS-Office365-Filtering-Correlation-Id: f47ab43b-b33e-4c51-0f2d-08df5b8953bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|11063799006|5023799004|261009223027099003|13003099007|18002099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8NdU1Nztp6It9pvEff954lkli+2hhWgrmxi/2u1HyupcxWX0BGeJDWyWCYZZk/l0RQ3jwBIdnNt4YAk/oBDxcccI9566+nSJkf7j4e7VWYLO4ZNBgL8inJ5G717U29HZYy6XhIrXRDvyFXZYTcTVkT0ysByT41aTBBrUlneZ2hUffI+ZLic/9uU2A+VV3L4l6eb6mVnWIn+vPdoH/kfsdJLS9MMPylqiGKVEcmyAynOfbMwpLoucVLO0NNFZWmt5EW6MRbM6QxOXqhSq+PpIrv2pCUpi14vkFh++ReMHu5ifV7n9qRsaLo7SJOznmXkG+SvjyOzZ5WNzCCSftLrOxkHkrvkw8F9HqLqJw6TzVJ87BkX3EbFdJKrUpw311CFcjaWCHRvWgzpLajlIiob4QAAYUHijBXbpGKqnv+d43pKW0F4lvYUhNoC3qIdWX311EXKw77KwPl3Ti0fUgHHyxN3J0Ldor3ZhKlXqspjUjkwv2KsqZbQXyHnM+xY0iRLJr5kt4OJb5CWZeSs5ojc5WJ/7dW2GHW8gIR8fu0sDCrhD4h6gCHSt6RWQwswDMaT1srY8KYsKMBXXfYHX3gsqxXY+14Jthp6QAk5ri9t6E+l3W0MxKfGVuqm6S0r3LZoUP6RSRXG1p6H7HnWHd6bKsQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(11063799006)(5023799004)(261009223027099003)(13003099007)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1i55BnxIQCHIv4afGoPjprFcxrnm/O/ru6lLpyZOVL9b2M1yny/TVwVs0fbhdvDCB6pjQp9wyF4NZacV7ZwhcxMMhOCgLJNimXBrMjLcd5rx7+/wJ1R9Mu8BXkDkLGp64/ecrR+0OuikRPz7hNnHnHsoXx1BOMfCSEkY2k70EDeeos2kRybAt6ON48Gb5vAc5swV+zo34qdt7p/5CjhRYwVa/yWmjDEfWb2335usXrXv5R3IjMS5al5w9UBnRfxusM8lJUg/TdecICaSq71PWFQXx3/VFohn35tSBXaV6HDMrJvxT4SFeoLQvKvbwxdz1feckljcuI0VPUElQ0DXi4Ot5ex8LrlKixpT6bSH2v5kUT0xJi4d+GQe6tW624038wTjxj/zDSbNJ7xpEfsv5uSUXjkk2cwxZ5hX1tAQXyL2uTcTzw3vB/3at+6NGjQs
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:29:08.2312 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f47ab43b-b33e-4c51-0f2d-08df5b8953bc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000AB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9283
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fe5966d4fdcb ("drm/amdkfd: move TBA/TMA from system to device memory")
moved the CWSR TBA/TMA buffer to VRAM for performance. The buffer is
pinned, so it is not evicted on suspend, and its contents are lost when
the GPU loses power. After resume the first context switch runs a
garbage trap handler and the GPU hangs [1]. c62502667469 ("drm/amdkfd:
move TBA/TMA back to system memory") worked around that by moving the
buffer back to system memory on most parts.

This series fixes the loss and then reverts the workaround:

  1. Rebuild the buffer on resume, system and runtime, before the queue
     manager is started. Only the kernel writes the buffer, so it is
     rebuilt from the trap handler and three saved TMA values instead of
     being saved and restored, which needs no backup memory.
  2. Allocate the buffer in contiguous CPU visible VRAM, so that pinning
     it for the kernel mapping does not move it, and the kernel mapping,
     which is linear, covers the whole buffer.
  3. Revert the workaround.

Patch 1 takes the same approach as Heng Zhou's fix for hibernation [2]
and extends it to every resume. [2] would not be needed on top of this
series.

Only the CWSR TBA/TMA buffer is covered. A general save and restore of
pinned VRAM BOs, as Felix suggested in [2], is out of scope here and
could leave this buffer out.

v6, from the review of v5 [7] by Philip Yang [8][10] and sashiko-bot [9]:
  - patch 1: rebuild on runtime resume as well, and do not take a runtime
    PM reference, the process takes one when it binds to the device
  - patch 2: squash the patch that asks for a contiguous buffer into it,
    and drop the fallback to system memory. The Reviewed-by is dropped as
    the patch changed
  - patch 3: was patch 4, no change

The rebuild on runtime resume runs with user space not frozen, and
nothing serializes it with the ioctls that write the buffer, except that
the ones that bind the process first wait for the resume. Philip, is
that acceptable, or should I add a lock for the rebuild?

v5, on top of v4 [6]:
  - patch 3: ask for a contiguous buffer instead of checking it after
    the pin and always using system memory

v4, from the review of v3 [5] by Philip Yang [3] and sashiko-bot [4]:
  - drop the first patch of v3, which restores the state a failed
    runtime suspend leaves behind, it is independent of this series
  - patch 1: remove cwsr_lock, user space is frozen on system resume;
    rename tba2_addr and tma2_addr to user_tba_addr and user_tma_addr
  - patch 3: new, use system memory if the buffer is fragmented
  - patch 4: refer to the mainline commit of the workaround
  - patches 2 and 4: add Reviewed-by from Philip Yang
  - rebased onto amd-staging-drm-next

sashiko-bot also noted that on a small BAR every context pins 8 KB of
CPU visible VRAM, and that a user can create many contexts. It is the
pin for the kernel mapping that needs CPU visible VRAM, patch 2 only
avoids moving the buffer there afterwards. I did not add a limit.

Earlier versions, patch numbers as in v3:
  v3: patch 2: skip the HDP flush while a GPU reset is running, walk the
      process table with hash_for_each() under kfd_processes_mutex
  v2: patch 1: also restore switch_power_state on PX, retitled
      patch 2: flush HDP after the writes at allocation and from the set
      trap handler and debug trap ioctls as well
      patch 3: new

[1] https://gitlab.freedesktop.org/drm/amd/-/work_items/6116
[2] https://lists.freedesktop.org/archives/amd-gfx/2026-November/158396.html
[3] https://lore.kernel.org/amd-gfx/bb3935e5-7f87-479e-b087-63f1f4e3d3c2@amd.com/
[4] https://lore.kernel.org/amd-gfx/sashiko-outbox-255021@kernel.org/
[5] https://lore.kernel.org/amd-gfx/20261207181319.4089368-1-James.Zhu@amd.com/
[6] https://lore.kernel.org/amd-gfx/20261214170515.383611-1-James.Zhu@amd.com/
[7] https://lore.kernel.org/amd-gfx/20261214185027.390012-1-James.Zhu@amd.com/
[8] https://lore.kernel.org/amd-gfx/bb4ee8de-0bb8-4821-915c-19f842b54105@amd.com/
[9] https://lore.kernel.org/amd-gfx/sashiko-outbox-269323@kernel.org/
[10] https://lore.kernel.org/amd-gfx/0300442e-70ca-49fe-af33-6e1dcaf63d20@amd.com/

James Zhu (3):
  drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after resume
  drm/amdkfd: allocate the CWSR buffer in contiguous CPU visible VRAM
  Revert "drm/amdkfd: move TBA/TMA back to system memory"

 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |   9 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |   8 ++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 103 ++++++++++++++++++++---
 3 files changed, 108 insertions(+), 12 deletions(-)

-- 
2.56.1

