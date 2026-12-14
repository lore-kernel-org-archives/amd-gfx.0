Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9695D606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2r2Bdo6N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F029510F96D;
	Mon, 14 Dec 2026 18:50:40 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012042.outbound.protection.outlook.com [52.101.48.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D614310F927
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 18:50:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LhmQoXE4etnNiRz4wmP5tl1VaSpH8wKuSf6sztFHZMUYkmsUNdIk9lAU1g6ydQ86cWyI59Ey3DXRi7q7ytrEotFKvnQTi3c00K8nm/3p5e8wBSs695EkBEB+9RItj/p4CzkyRcrn2XB/pV4XorZrjsJNCjNSCJVD4joAhuNLeaouWDeCJwWeEeCz9N3466xrr6T7b4UMXzbu/w885FCsuzNKMqOda7pDlm7RU4k3zpY9MJgjtEUPPWjwjEDNAlIVOzq31P6OJLiVCVhYlT93wSR+GGPtUhkS6ndnHW+Nhng176hBCs7QDYi+jpibFTziTMKJ/taUF6vUuzuwQKjy/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bkYNtRzDrKkPoROL5TXqrESynebnUq+xhDz5Pza4Aks=;
 b=ANj6e3ugZdXAjJ89dGybqDCPhjv+xm2xcWE5jOiTG5FKFeB5a5QdmKrKu+CQ9s8fO+Ti2B+Q6FB02c1L2hCX1syHKDE5puUNefHLvqQ2JH1DqSlrQiRpcprDuquEMp51vzTN2d3QsJgS3IwvXULWdMX6qS9e33ybfd0cP0zhKTtvTtDA8WibBCsBuac5fm9WlVpk+ZKBwwX0Hxf1oqjgi7jHJ8crq2RzjOJHZCCEXgn/hDuPPevSIBjj0OQNnMKpH9IjR90Zw5KU0rrz9QLKKY21FfwlYuFlJNNY+10i6+zdQpYSnYFa54/szW5sv3pYwGKl/iqjdQhrOF0VeIZuMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bkYNtRzDrKkPoROL5TXqrESynebnUq+xhDz5Pza4Aks=;
 b=2r2Bdo6NpOccyNiPFcn+D8ySL/LPV26mHYn6cZ573vjX4ENaFICHOpyl3d/IZO0L8wBc7m19kCfD+y6GxmKBRpDYaUgHARi03feXIp/4mv8Pd0e4paHDuroE+7rFRpfYLlTZi/nsGlBK642hX8+lNDFYWtEc54l7Dlhmwmthnno=
Received: from PH8P221CA0036.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:346::25)
 by SJ2PR12MB9244.namprd12.prod.outlook.com (2603:10b6:a03:574::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 18:50:29 +0000
Received: from SJ1PEPF000026C4.namprd04.prod.outlook.com
 (2603:10b6:510:346:cafe::6f) by PH8P221CA0036.outlook.office365.com
 (2603:10b6:510:346::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 18:50:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 SJ1PEPF000026C4.mail.protection.outlook.com (10.167.244.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:50:28 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 12:50:27 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 12:50:27 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v5 0/4] drm/amdkfd: keep the CWSR TBA/TMA buffer in VRAM
 across suspend
Date: Mon, 14 Dec 2026 13:50:23 -0500
Message-ID: <20261214185027.390012-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C4:EE_|SJ2PR12MB9244:EE_
X-MS-Office365-Filtering-Correlation-Id: 410170c9-2ac8-4474-b05a-08df5a131f2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|261026121527099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: gKXXFy4LoXevgL2v0SoFhylzhCVTwtqvJeXtqsiWDGkniCxad/9LntyWRcj9rcYH4ukfyF5A82gB2EWmbB0NvCpZvQ9iW0r6L0mHez6xDsCNIoY7faBWla5PzsivhhpTDoRx/Y8Rymmfrof3KStifo14lRkH+67CRFDLQTH8gGjeLlNSemyfePeWI1R2cgZM2KKzhAL7nNzqmkaa+ImMtNoToyju/2xd0HROU0eaDwLOPBX2L/xMXgYL825auSnKBzh+mKRD+BsOqtrsg/GDdbS/ygMx12wemsFvFYmIfHXpQBAJChT3phkLt29EHtZ81jBb3QHknuCQu/4XbDokM4Roz/VAHlSTAaovKY30s1mp+X8TU9dg0l/0ZsxGi/3n5y/EM+lHVkuOZP7sAsBsSUZa9cQR9qzDK9dc2j7kALZFW5Q8++TRcccMgsryZg0sLJrCP5Ej5EnYlkHmqbSLlhNKWBbnDA2q6jlC3JjDMizR/CNWMDUudBo1eF0lcbfiJbDimIieiu1JCgntcgt046AxRwoW4+hoCaeclTb68MqRTXm7c14M+cYerXOiX9ImmIlePmI45nm6Z8qc68enzwgRdm2NRHlYfHxzr0QLyeie7fikBMI3IuDONiO5ym0yR1nA/zUGjrxKJP52HHy/6A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(261026121527099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Xki7uiegnVk4Sus1TbzO83vSju/28MrIooNQQ4+Sj+EfrKlRf1vIPZnbrDK/ija2vhe1wJGPwUhzN/ywEaiB3EJ2H6q0AuGWV9B9cwg3pOwlom4v61LOIbONn8TbyHbSVWmtGTtub7z1c3f3iAt2IVik0FQ72+HekObvFFJ3+9PtH+3apfubWpkrbaWKQO5VdtjrxlV8EQ474bxjAjIfZup201AOsP1qTbHSBc4y7qsZfX4quDByATZbSztUY9OYLXuK28acssaqGz2lB5bo+kBrEBkhTFnSAQPLEXBk5uNSqkXTJJYbD9ZhSq//VLLkL2juMTFxOpwgrgmKnv5gryoFmhJkR22GbdfsEmh0rVfmJPWIpV8HRXEbsnVPmWXus9dJsXNauSkKwHt9tSytI1EZq/C8GI4WprnNja2yFm1D4p9AkpK/klN42bOux51o
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:50:28.2785 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 410170c9-2ac8-4474-b05a-08df5a131f2d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026C4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9244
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

  1. Rebuild the buffer on system resume, before the queue manager is
     started. Only the kernel writes the buffer, so it is rebuilt from
     the trap handler and three saved TMA values instead of being saved
     and restored, which needs no backup memory.
  2. Allocate the buffer in CPU visible VRAM, so that pinning it for the
     kernel mapping does not move it.
  3. Ask for a contiguous buffer, because the kernel maps it linearly.
     If VRAM is too fragmented the pin moves the buffer to a contiguous
     range, and only if that is not possible it is placed in system
     memory.
  4. Revert the workaround.

Patch 1 takes the same approach as Heng Zhou's fix for hibernation [2]
and extends it to every system resume, with a runtime PM reference. [2]
would not be needed on top of this series.

Only the CWSR TBA/TMA buffer is covered. A general save and restore of
pinned VRAM BOs, as Felix suggested in [2], is out of scope here and
could leave this buffer out.

v5, on top of v4 [6]:
  - patch 3: ask for a contiguous buffer instead of checking it after
    the pin and always using system memory, so that it stays in VRAM
    when VRAM is fragmented; use system memory if the VRAM allocation
    fails for any other reason as well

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

James Zhu (4):
  drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume
  drm/amdkfd: allocate the CWSR buffer in CPU visible VRAM
  drm/amdkfd: ask for a contiguous CWSR buffer in VRAM
  Revert "drm/amdkfd: move TBA/TMA back to system memory"

 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  10 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |   8 ++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 129 ++++++++++++++++++++---
 3 files changed, 135 insertions(+), 12 deletions(-)

-- 
2.56.1

