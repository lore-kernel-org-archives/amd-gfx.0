Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E7F606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kGDGGQ9X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20202113449;
	Thu, 17 Dec 2026 22:35:24 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011070.outbound.protection.outlook.com
 [40.93.194.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2E3B113189
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:35:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=en4eJ5jfpoq6yMoWguz0ny1DicV0tfw/MlKZ0CrwddL3mtVxtlaIRwjYTGVmPRLcKIntytHZ6a13pR3knuiMIowVfHinsl/oBBid7N7fDR9kJyBGzuNC6C/yiRwDW/Ob9gQ7HBMIOGtPwollvy0rmnl1Nf8t0GfbNMAdyW/OiJcj57K/Swlb4hAUA6ldkpwNQJpVaw3KJLTl8ieFmjGAZUSsfPQAq6NVxDNAAwDMgIoNVBvJvUK2knGlNq0DzrwRc0XBD+DM1MKNUuZ3N/zxnEku7Pw+jjvBecKbW0ta1VvLvZDBrvCmi1ka1INto7DEap/aspZ+3t1I8E0WRKVOQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/7tOsrbOHzqaOWXRCCmh56Op3xvXn2VVqS4xK0Bz4B8=;
 b=FhDYa5ciihJst5Xo9E3qynpHMVpG/FxafLB2KcPFvAtx6Dl1wizPVmm2ofNlIenR+6PsSAzuXS3Olg+2ka9AyGAUTPCZyKxjg1rh9C8uXVidoJC4aVnaAFIxeyOEqnsG1ajAo03T3pn6/YJpAzeOX5P3n8S07e/74jK+3DC3PbDNRrv8O6TTz5A+q+cSdeYp9+7ZEIFc/A7Os6V2BgphZlu5oindFmbLCnQjz+bbOUBCOyk2vfZe3UjKFq0917Ifwc6X3xXNEmMUKWrknDgtTKaFy7CpHq2fR2RBkMZO7+34cxxM5yFrwqnJ9bauM+wKMRtVaWOWKHRqCgFsGbahOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/7tOsrbOHzqaOWXRCCmh56Op3xvXn2VVqS4xK0Bz4B8=;
 b=kGDGGQ9XetwF5eWfvKf7AY36ond8lpCP29AKAfHniwmM4a4mmzd2ibzwF8s4h9oQx1b+xNc7LoWrvBIvpPtpUM+L3rsfOCaWWiDZnydbarapZrcArImxvRGT7TKjmIhIeHKdRCchLxcYJfHqleDD9aBw4+JMxglyqvwdhqymtSg=
Received: from DS1P223CA0022.NAMP223.PROD.OUTLOOK.COM (2603:10b6:8:44e::8) by
 IA1PR12MB7760.namprd12.prod.outlook.com (2603:10b6:208:418::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 22:35:09 +0000
Received: from DM3PEPF000265B8.namprd04.prod.outlook.com
 (2603:10b6:8:44e:cafe::57) by DS1P223CA0022.outlook.office365.com
 (2603:10b6:8:44e::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 22:35:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DM3PEPF000265B8.mail.protection.outlook.com (10.167.23.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 22:35:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 16:35:06 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 16:35:06 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v7 0/3] drm/amdkfd: keep the CWSR TBA/TMA buffer in VRAM
 across suspend
Date: Thu, 17 Dec 2026 17:35:03 -0500
Message-ID: <20261217223506.462594-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B8:EE_|IA1PR12MB7760:EE_
X-MS-Office365-Filtering-Correlation-Id: 41d9eea2-6d6c-4d96-0992-08df5c8e0192
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|10067099003|18002099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: v5HcjPmkqngZPq9a36GfgFUjGWc3IGTDUimM2GV/0/XJuj+tFr+EaFaFsgk/DDH9bkxoMNG1tRlcDAyDazF7N+kMcj4m+jFi0pAckRDzlXRe5fm9wN5Q9gd9cKEzynWiK9jl3Lc7oAi1Z+kpBJQS6oAwdveod5JyxMiNmWqgJS5jaDpcLcWcPlXFYs4VGXkF0CU97x8IN3TVNnRjHnGdy7hzv0rsC43Vk10xYPd2tPez/3DNyVoIT6ktC/IC/7/B0a5GuwNOyWdxnIh3UUpHmcJ/4E69MnHtbcPCsw1B4agt/dDJ5KNsubi05Q85UB7IZJiZ+dz/UTfLbJLhIO9F+Wfm9B20ugZ5PRXo58kckF0Im6IKCIUgmzc36Fq3jd8K4Jane2FkclSQeDxaHzuM/S1WP2vBR7Tw90VUbDSnHNgVQ52msVzA3Gba69SMDejeIZ6LZsGTLzWPWbutWKbaSZL3++PH3Dg7NW4sX3ZEPqfKVJFS3wu4GA40ZJ5AX7oQLJ0hljbA3bJdiIsn6dmFpeU1RhNOwBekuYd2PFXH54yD8kxWmm4+GPb8hrrkixh6aNt4Rr1Rnvqtu2jmwJzlTM5SPuf9ZdpHBTtZfrOzmoq5n3hzXuOrbUB7qTnxHG98gb2b+7O9QIYknlvr3Y4nrA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(10067099003)(18002099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nWL6bDmqKdS7rX3HRt7D6H/2EI20/fb+Ls//0xNTBdN1YL+cXFcnDJaK4nDKYISYLUKy3xGEN/W5zkbGWGHPv7q9b34wg12ee/WOYH2EBJhChHgc8VHNld6pf8r4m57+KRc4BQbZLlrRL5+yiQmwIUPcYTvjbxVHFjfdQq/E6bBQ1QNSN4SdS9qNytP2zOtsD0rfteWOMSyiCbYl3Ma6b6kAYXSIoT2zmTo16JKm+d41PxzNNPbIc6F0wJGftwJYhgxCD7sc+HcV+VFHlYGVAbictSoyJCxz4F9WlXm9UVdDApc3ff+3GR/2sLafu46fVxST/h0aYp0z7CyxwjFnxXfFjpfExXH4O3IlH4e19I6GMyOrx+EAlKC60kSWGG0ePc6DVZ3gXNdpMOg/H3shG3T4kziKSoiIJHqlZc4vfIyOYjrdTQYfMagsKryFrVLA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:35:09.0590 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 41d9eea2-6d6c-4d96-0992-08df5c8e0192
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7760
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
  2. Allocate the buffer in contiguous CPU visible VRAM, so that pinning
     it for the kernel mapping does not move it, and the kernel mapping,
     which is linear, covers the whole buffer.
  3. Revert the workaround.

Patch 1 takes the same approach as Heng Zhou's fix for hibernation [2]
and extends it to every system resume. [2] would not be needed on top of
this series.

Only the CWSR TBA/TMA buffer is covered. A general save and restore of
pinned VRAM BOs, as Felix suggested in [2], is out of scope here and
could leave this buffer out.

v7, from the review of v6 [11] by Philip Yang [12][13]:
  - patch 1: rebuild on system resume only again, not on runtime resume,
    where VRAM is assumed to keep its contents. This also avoids taking
    kfd_processes_mutex on runtime resume
  - patch 2: set the VRAM, PUBLIC and CONTIGUOUS flags together in the
    existing VRAM branch
  - patches 1 and 2: add Reviewed-by from Philip Yang
  - rebased onto amd-staging-drm-next

v6, from the review of v5 [7] by Philip Yang [8][10] and sashiko-bot [9]:
  - patch 1: rebuild on runtime resume as well, dropped again in v7, and
    do not take a runtime PM reference, the process takes one when it
    binds to the device
  - patch 2: squash the patch that asks for a contiguous buffer into it,
    and drop the fallback to system memory. The Reviewed-by is dropped as
    the patch changed
  - patch 3: was patch 4, no change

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
[11] https://lore.kernel.org/amd-gfx/20261216152906.417388-1-James.Zhu@amd.com/
[12] https://lore.kernel.org/amd-gfx/ea6f6186-5b7b-4c5f-92bb-fd826278b130@amd.com/
[13] https://lore.kernel.org/amd-gfx/8e3905f4-bae0-454d-a52e-45db148d0caa@amd.com/

James Zhu (3):
  drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume
  drm/amdkfd: allocate the CWSR buffer in contiguous CPU visible VRAM
  Revert "drm/amdkfd: move TBA/TMA back to system memory"

 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |   9 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |   8 ++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 108 +++++++++++++++++++----
 3 files changed, 107 insertions(+), 18 deletions(-)

-- 
2.56.1

