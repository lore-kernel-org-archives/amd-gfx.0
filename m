Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BC7606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wJl3J462
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C125810F83B;
	Mon, 14 Dec 2026 17:05:30 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012005.outbound.protection.outlook.com [52.101.53.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF87710F836
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Soj35k3WNTUBfGvE9/7DoK7hF6oTaB6IThNUNIXvJdpUiRRUNSkkr+tFt8/lPkOshndlHLZrNDBC6q2zZO7cjIkrsNi9Z9lxVBAemgkEIPXsoTxjbwHxYeV+xJLIBM0Jh69phXt0a9zXXrU13gaF2rxglvNagdyLVb12v6EydVB3iYVAEdkuVTZavp0TSRo+2LXGb4eyTfZ0WMK09GVzYkxNIjW02tUFSYS8brc1yVoou1wO62tBDhmTS6TTg7CgcfKNfOCPC9nIeTgYRLT2F7puxHlzYL+YDHY02a3oEzPYyXgiLWj+vfa7u9Y3DgSfI3NEAxISrP0ZouDGJ3HYmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pi47FV4C8JIhl3k1xPcEtnR98Q/BJEqUc1aOsAFxo+Y=;
 b=MBWGDMocu6wGbuvgFyrhAUh7H61w1bBLv/8aeoT/OF/5YGWbmE650p59YN7Y7+R2AErv9J3sqscNT8/Uw0SsGgSvXF7+NQdYkYWfA5v/f8rGwkHtV/tKV6f2BGRg/WlH/kuPU8o+JLEjYwViFl2K8THPjDcWvhVsI9JPD+qTXhSSTbBJd8s0+8zfVP8NOezYY4KEcYwNsZxognSIVmV3Ge4cW38vPlLfbsJu7H6sbD3AN35+ikjVoqUDfI9avhYWfH4pM0wgU/UREiK3tGdK37+/sux7yRdkxF18M59G3Wnpf1csjgguOaYDz931YJbN4sLK8I+DDcJFdbzn7m6dSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pi47FV4C8JIhl3k1xPcEtnR98Q/BJEqUc1aOsAFxo+Y=;
 b=wJl3J462vBcXOQpKG8Tw0EEMs4Lswut6zRyvOBQgh0W2TqebjK2pRdZERBYEupk9sSH0mSMQ6nu9L0YOusSFFQtjsCXPRTSXwiEnqmdjf8l4kw20OXFCZb3HitfVL6ZDvg2bNXdjV0I4/YRuAxOYPbbrWotXrFWXnZcMCVi/Nfk=
Received: from MN0PR04CA0006.namprd04.prod.outlook.com (2603:10b6:208:52d::23)
 by MW3PR12MB4361.namprd12.prod.outlook.com (2603:10b6:303:5a::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:05:21 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:208:52d:cafe::82) by MN0PR04CA0006.outlook.office365.com
 (2603:10b6:208:52d::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 17:05:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BDB.mail.protection.outlook.com (10.167.248.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 17:05:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 11:05:21 -0600
Received: from jz-tester2.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 11:05:21 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <philip.yang@amd.com>,
 <Harish.Kasiviswanathan@amd.com>, <vladimir.indic@amd.com>,
 <Heng.Zhou@amd.com>, <Felix.Kuehling@amd.com>, <jamesz@amd.com>
Subject: [PATCH v4 0/4] drm/amdkfd: keep the CWSR TBA/TMA buffer in VRAM
 across suspend
Date: Mon, 14 Dec 2026 12:05:11 -0500
Message-ID: <20261214170515.383611-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207181319.4089368-1-James.Zhu@amd.com>
References: <20261207181319.4089368-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|MW3PR12MB4361:EE_
X-MS-Office365-Filtering-Correlation-Id: 977bd5de-e512-412d-679a-08df5a047020
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: k9MRyU0t/g9XZvSuV23+S673hqkoc4Il/M6H7hgSH5uBMRHuCGFc2clkH4x8cHAoZaAsz5eazZ5f39UXF07+9Hb5lwh/YjdyTGod4uXXTTGYwJQAgDDUvjytlKRVka+GT2qBd9A0o5OKlUx1W9pqGS0Hp3z5FKUJVq4Ll4KWQEc6hjZI2YRcoKsPeCbuH9YE5wHWYVh9//M5xw30aGIuXZg+xn7DtBDeaGq5vmUqY4uiMFFhseqL0JN5laerEpPJJzDveemV5v/E4oxXQCLIgk+3BedToMyM2zIiSvNFODQNn9Mxw9K5Rq8S7dV8EUGLXF2aZvVv6D9+uAtrQ45WcSTIQ5Xg5ka7pVhfFdyk1f+JN8LWnn/DU0yP0wnHYQbf3IAgPXYuoi+bRV6fAbE9nKCVVyGiV+e3NF8Sb8xZHk/+IAczgCQcyWaFQIRX1MOX+kU2ATT641Ums74EhHUDjWIgGiDGf3sNOPawD7vAihz3K9ajFR5Z4e8pqBe8YmyIr/hFaAcsw3fZO963usniNPEjX/H6ycnGOE2UoNrBzXa7ExKmdkUbz+qUJOurIgHKDc+OrtfDuXBJLlqSS1G77a49k8E9cVL8cDAiXi2xse+L+a1+jNqdS7PbLtTbgWhBVAcG4nrKoQJYfg49yQ35cA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CqFXoSajg9hXKc/vqb3nWMIlNrjZ25JwgNm3zLCyNU/kmtubdp1O3rC6f1v0VZwNQwdstsXJ9k9pRlNJjJfSOg9saqGFkcmQ8u794KdapSi6MeXpBRjpFmd2bE3vRej1ec/+PZLVai4NqjEtYAyLfRApVoeyQwBV0gApdA0Swx0u3mKsM7KlXkaPp8AY/ChuiENgXysf+f6TpGGK3eLYizIwJKEiAGIijLs4maIqktk+kCS/xUQBp4bD4ZvlfVpH/f3k/E9KQdzYg1+O0PeshXEHlmnEWB2RGFLUg/5f+QbCl0gE41foK1fB4sahorXGVguGFaaY2DwoRl/HLAMjFqIzXehQ4xHikb28Zrgs2DPJKwmC2NfDABy3DlD/t6CxIuHpELT3Pr+qC/O8Juge43hL9hDoD1Rm5cbvIAxhG1REHZ6LR4BHAwyn2Sda/tyN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:05:21.7048 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 977bd5de-e512-412d-679a-08df5a047020
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4361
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
  3. Use system memory if VRAM is too fragmented to give one contiguous
     block, because the kernel maps the buffer linearly.
  4. Revert the workaround.

Patch 1 takes the same approach as Heng Zhou's fix for hibernation [2]
and extends it to every system resume, with a runtime PM reference. [2]
would not be needed on top of this series.

Only the CWSR TBA/TMA buffer is covered. A general save and restore of
pinned VRAM BOs, as Felix suggested in [2], is out of scope here and
could leave this buffer out.

v4, from the review of v3 [5] by Philip Yang [3] and sashiko-bot [4]:
  - drop the first patch of v3, which restores the state a failed
    runtime suspend leaves behind, it is independent of this series
  - patch 1: remove cwsr_lock, user space is frozen on system resume;
    rename tba2_addr and tma2_addr to user_tba_addr and user_tma_addr
  - patch 3: new, use system memory if the buffer is fragmented
  - patch 4: refer to the mainline commit of the workaround
  - patches 2 and 4: add Reviewed-by from Philip Yang
  - rebased onto amd-staging-drm-next

sashiko-bot also noted that on a small BAR patch 2 pins 8 KB of CPU
visible VRAM per process and GPU. A 256 MB BAR holds 32768 of those, so
I did not add a limit.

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

James Zhu (4):
  drm/amdkfd: rebuild CWSR TBA/TMA in VRAM after system resume
  drm/amdkfd: allocate the CWSR buffer in CPU visible VRAM
  drm/amdkfd: fall back to system memory if the CWSR buffer is
    fragmented
  Revert "drm/amdkfd: move TBA/TMA back to system memory"

 drivers/gpu/drm/amd/amdkfd/kfd_device.c  |  10 ++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |   8 ++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 136 +++++++++++++++++++++--
 3 files changed, 142 insertions(+), 12 deletions(-)

-- 
2.56.1

