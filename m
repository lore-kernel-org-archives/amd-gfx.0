Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFD7606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 22:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=A9S6nRQp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77C39112F8C;
	Thu, 10 Dec 2026 22:32:26 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012049.outbound.protection.outlook.com [52.101.48.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8706D112F6A;
 Thu, 10 Dec 2026 22:32:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zBVZfnUgf1+si16nwqgrvvVnlKs3Id22bwIo+jep60xG4zQshxBuVOBpyzzHVfmqERvmiDR+f5oIRbah6rwpuzesvBPDEViiZ8ih6RaBrfNWkBjjgWnW6PnLuo0R/KzFuyxrE3v/FGZRJ/ob/C8LWp/2U55yofqa7CWVpAeGVHe/9mQWeuHM3xR0HjoGLHEf/U7Q5nCTiqg5TLQdMk9+3Zo8JvGecleudAq+MVmQAqdBSrKPGQhvjCnN8MjfVo61aeZ2jdyO9ijmF09CjL9uQFh+e1iP2Vjggx9RB2sANtiJUy24M9vjXjLMrHPYeCFdS4E9ij9ev53mcKzJeU0ulg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OmywHCE598iwEPhUjIzsQpsZdpH+KRmpcUh48VeNErQ=;
 b=kZ2iVcX5f83f7PVZ8JOV0YRqo/pvt2HyW8FCgDCSddPkQHcO/egESJhven+7YXaTqNoav96w411Wox7p7z/2Wa2yUmJ50fsUfxYkb/J03kX/dxy7P1yd+2yyg2vpMhT6ckaWk00Ru8LJdsL5QHXMY2/a1BqQJ2/WSuHFMyYqDkF6UQwsB8a7WfDohPVnoiYAmDavpB5dy3/qPoWQ5P5s9mPlZJi2TgxQXfnSygvgYsqVdPgAd+upClkXKsYs/fCp5DhPd0J8kxlUt7l+Az/KPOaBDHmelM0s7qq03OHNlIy85h0+D7tkVztJLtYrKB3xjxJmZMQbzJfdL4VX+9l51g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OmywHCE598iwEPhUjIzsQpsZdpH+KRmpcUh48VeNErQ=;
 b=A9S6nRQpgrqSAFdETgl5RCYlZkMbTsBDXBlU+3dqnlzmj/4GyZ87kN3bnF8MaMtby4ctRtsnIj6XiipOA+QPg+ZO7KS1XWwKAsMeG3tqheC05XxGI6zcQpoqaLFM+rJG7JGmJWfZ6anxVqbiWFEj/g+XomNpGlw4Naja1UTOvVk=
Received: from SJ0PR13CA0002.namprd13.prod.outlook.com (2603:10b6:a03:2c0::7)
 by CY8PR12MB7122.namprd12.prod.outlook.com (2603:10b6:930:61::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 22:32:17 +0000
Received: from SJ1PEPF000026CA.namprd04.prod.outlook.com
 (2603:10b6:a03:2c0:cafe::4e) by SJ0PR13CA0002.outlook.office365.com
 (2603:10b6:a03:2c0::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Thu, 10
 Dec 2026 22:32:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026CA.mail.protection.outlook.com (10.167.244.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 22:32:16 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 16:32:16 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 16:32:16 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <airlied@gmail.com>, <simona.vetter@ffwll.ch>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [pull] amdgpu, amdkfd drm-fixes-7.4
Date: Thu, 10 Dec 2026 17:32:07 -0500
Message-ID: <20261210223208.3698854-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026CA:EE_|CY8PR12MB7122:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ca817ab-cc47-4a94-19b1-08df570d7205
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|6133799003|18002099003|13003099007|261021123027099003|261028144727099003|261026121527099003|10067099003|261022105027099003|56012099006|261021121427099003|261026140227099003|261009223027099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: fWB6xJhwhfJSh8Oyhk0krq4Ob+SKUuNmB3BlO/wm1b5cw7ovivPtn9C2iyiWZhXRHRbC/pINUIqD79thtqyeXpiquLu7YyTXU1XW0PPKahhcbbeH7N7tKLQR09BwBNVlhiuI3iVBt/57GiyJj/fimHLkDIEDorCMI5fWMHH6DNtP/aJZq1ke8WA/jPS2+gNnsAw6jVyztITcxUB1UfetuE04arhh3LLt7NnujFblOjntkqpVw6AXTyiP8aTs5v130hmp6YnZEd9dljsT3j8gUe1a8+2rJBvYg8+QYU+6mRvLhgF8UkenQ5yS8cRqw535/xdTMf1DpSDaDxxf+L9z3IWPswUtm6tpSFwnzEAYuQsPmCsH1l+QnPclx9xykR8m6WsHEOmNH4HAr8cqz4KEqFJTsgwt1xHRvH7fioONZnVQLifxCJwEaxrfzQaVDBXXR/eC075RaMHXVEup0E99qRJ2bY/9zyVWrnoA2Vz3tmkzHliA2cyr09MFoAWqXAV2wB29fgdx5gE1xKA8S9UvWS4bXIrj8XlwojeNQwzkFwbDN/Xr31TSr8zKlK4yy7b7PCRY+RKaSXHq9Dzg42MESs2du+EsL12Jfu+ZMBDc3n0OCih+3ZpMN8WBdKD58/FGW1nieo8l1XNYyVct5jsvAQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(6133799003)(18002099003)(13003099007)(261021123027099003)(261028144727099003)(261026121527099003)(10067099003)(261022105027099003)(56012099006)(261021121427099003)(261026140227099003)(261009223027099003)(261022075727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MmW8kcvjfwYCsYxY3hC8s+g3Eqf8drrmaQmAjUYdhak0ja6wcGN6egmV7OjkNYREjy5h2gawcTdgZ2zcgcNY1PGqaUiWsfBavW61d2JB80fvh52GNjHVTkT0aYSWtdvhKs/RCKXXxETbBku6gUxI+dw9UGKFOPXlPUF5vUiAejjJrI9TDBkSr2onadsSFAocP6MleGh6bZQqjmjCV2UvxC5Cr2C0PittNBxVwMiauBrwLZm3oS+qhivPNMmiLPYBdDfqu/x7wcVuHSaHGAuWEtLgEUZuV9u8KnAmvHjT1rwEJFC6eu1HzIJvNmJlcbloIRWgUFzH6D16q7Vn38/qYyu1aJ7GzC5ojwnEH6DuEr4Tk6iW5OQxqoL1MaDab7isdirx+HnNDExoGN6HLJZh8S6ABQjg5oNIIYBmqFnyomCj1S0YThlLL+JPtr2nK4tW
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:32:16.8360 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ca817ab-cc47-4a94-19b1-08df570d7205
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF000026CA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7122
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Simona,

Fixes for 7.4.

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/amdgpu/kernel.git tags/amd-drm-fixes-7.4-2026-12-10

for you to fetch changes up to 8e81983738d6f3a494e0a7c7b2687f0e3b7ab1cd:

  drm/amdgpu: run prepare-phase eviction for hibernation on APUs (2026-12-09 18:41:16 -0500)

----------------------------------------------------------------
amd-drm-fixes-7.4-2026-12-10:

amdgpu:
- UserQ fix
- Runtime PM fix
- Suspend fixes
- ACP error path cleanup fix
- Cursor fix
- UALink fixes
- PCI slot reset fix
- GPUVM fix
- Hibernation fix

amdkfd:
- CRIU fix
- SVM fixes
- PTL fixes
- Event lifetime fixes

----------------------------------------------------------------
Changyul Lee (1):
      drm/amdkfd: lock event_mutex while counting events for CRIU

Christian König (1):
      drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

Claudio Forain (1):
      drm/amd/display: Disallow idle on cursor update during ISM hysteresis

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Felix Kuehling (1):
      drm/amdkfd: Check ownership of device pages for DMA mapping

Guangshuo Li (1):
      drm/amdgpu: Fix potential stale ACP domain on initialization failure

Kevin Wang (1):
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Mario Limonciello (2):
      drm/amd: Apply the suspend state guard to dGPUs
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs

Mukul Joshi (2):
      drm/amdgpu: allow sparse UALink accelerator IDs in pPod validation
      drm/amdgpu: reject errored peers in UALink local vPod integrity check

Perry Yuan (2):
      drm/amdgpu: keep PTL disable requests across GPU reset and resume
      drm/amdkfd: Fix leaked PTL disable request on process exit

Shahyan Soltani (1):
      Revert "drm/amdgpu: get rid of amdgpu_drm_ioctl"

Thadeu Lima de Souza Cascardo (1):
      drm/amdgpu: pass job id as part of amdgpu_vm_update_params

Yaohan Li (1):
      drm/amdkfd: invalidate destroyed events and track all active waiters

Yifan Zhang (1):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prepared

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

 drivers/gpu/drm/amd/amdgpu/Makefile                |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  53 +++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  55 ++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h            |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c          |  45 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |  32 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c          |   2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h          |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             | 186 +++++++++++----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |  32 +---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c         |  10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h    |   7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c        |  15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |   2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c            |   6 +-
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c         |   4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |  18 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.c            | 122 +++++++++-----
 drivers/gpu/drm/amd/amdkfd/kfd_events.h            |   6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   3 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |   2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |  41 ++++-
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c  |  17 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_ism_test.c   | 110 ++++++++++++
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |   6 +-
 28 files changed, 574 insertions(+), 224 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_ioc32.c
