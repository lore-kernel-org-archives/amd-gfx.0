Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C533606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 18:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3lPDt9Lt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0682E10E80F;
	Thu,  3 Dec 2026 18:58:42 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013031.outbound.protection.outlook.com
 [40.107.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A248810E7E5;
 Thu,  3 Dec 2026 18:58:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vmMUFj8OxZsLW9isOlI6N4w8xja09uYo+7Qr7dAjOudsXIMqQHsXl1fWr2YAsghwAilNyszNuMLNrvffuPziNeQj4xXUt+m5TNMZIAXrFzbKP+rdPu1JfHn4LO3W6B092+dknJP0fOinadYWqllRIVX1bL95xw9cvHi/NEfaTL0rzb0OJWn6zq+zDAAy8AnANOOZWQMoW6mBVnl4/CTy97ylyTX3gj4+I1PM/eMZUZ9+jrFQw2I8ov6P4KTFXJeAD+GLy7R2T0kffzwu+mNfPWzD0zGvETNJSJZ3ntMVyWjYDDEmtLlzAE+muZ+QH6W7SnTOLMjI/jugJQhk99f0KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KKreizNudQSD0bxcb2TS7uYHY8WO2AQQ6CzCmlFYXwk=;
 b=FuQB38brodz0T9BBcCF4apHw2hhzPJNnKx9Zuqd1T2IyeJtAYXwrHE4attj72nrW0nA4vGF6j7p9Qy0zzWtPrn2ZAN2MxhHlcZmGFG7+Nt3SP52uOwyNf3s0gk9Hm2b9HRq5uT1EHOc3qU3Z5bNXbyqoueSuEfvdkmjITtxw1CueMTZdhml2pS1gVz+P7kBm+TmZ6auHfiPDYr5HJfX/MbvOE9y9fFt3/4RivjRbhfWiO5Y4lYrSuDeKDORDlxu/OvEl2aVFkrsuhbHJQSy90UYVtEyubRFU4etuLA+BHyrIqLkT21bWIu3PhrxIiPrVg1j6/xkOxO+awVgoGp5GDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KKreizNudQSD0bxcb2TS7uYHY8WO2AQQ6CzCmlFYXwk=;
 b=3lPDt9LtOrhgQJjUDTIk887zCu2YOOp6fnXutUIWYUNc4b0hNTm0itTQMbt1X0DlA9KjgCed9KY2k5qID0b47MBrHeq200dtXiSIIt9qk771fmUlHPKIw0LaAOHuXvmEZetwG+QYoZpndPmlNZxJkV/cB5CHrCCBrfLWTXrJB8g=
Received: from BL8PEPF00000099.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6cd) by MW3PR12MB4364.namprd12.prod.outlook.com
 (2603:10b6:303:5c::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:58:29 +0000
Received: from BN3PEPF00022BBB.namprd04.prod.outlook.com
 (2603:10b6:40f:fc02::a5a) by BL8PEPF00000099.outlook.office365.com
 (2603:10b6:20f:fc04::6cd) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 18:58:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BBB.mail.protection.outlook.com (10.167.248.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 18:58:27 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:58:27 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 12:58:27 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <airlied@gmail.com>, <simona.vetter@ffwll.ch>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [pull] amdgpu, amdkfd drm-fixes-7.4
Date: Thu, 3 Dec 2026 13:58:17 -0500
Message-ID: <20261203185817.1823904-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBB:EE_|MW3PR12MB4364:EE_
X-MS-Office365-Filtering-Correlation-Id: 47b894e5-fe07-4fe6-ba74-08df516f6a82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|13003099007|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: vNthP45FBZ28N00fRQdcUkNeRyy4S+YVGT29tUIWv+EcH7sXQfct+KPswtClijdFcGVgvBMAUtO9tlHKuT2O++JrXLQNknxFZy/FWgiX9qITajyqR4ievR3WXTdGLEmkqhfxOPJ2eBZqkAZMbOZ5cyvT9ahHtvPBQrojbJW18C0v0GKjU9tu7h4gRrKoxnhWorY1wLw7bQqMt7q24l6wu7No44nI+YBNBp7GdQpgbLHdgtOaBqpZgg1IIjhUFrFLyb292hV+pE5ZNqsyWncIw/ScF5Oir03XI7dBWrFk3Z8velzwrQ0HBRo+O0j3USv5WGtJudBNKeH2Uuo2hpkv68Ob7ZLpyqTLaQvICeVgx8WTDqWVCOW6J7lUSY/GL23v0JZlNIcBhHQM4ND6CJw8YdUhgfRq4/27B7Gnl3lZvULjFj8zb56CxBHemj9U7XZklOz7FpD/IhTQvGBwm5iSZMzDveAujxrrg4+XoGtWNgfeii40QFEXzHFec9tr+5X6aX2iOuNAmh9axWkWcNZy4ZkFcYEsNdBqllzy1WT4l86ACus5lWsC4FbxS8/4rds9YUAQI4zw7gjfa7MenDpO/0l0o8GBK4Sex2wfNcysoftuQl4O8KKjWYrIL8AVJ7PQy0AIzmf6LU9rlj+hyxka3A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Err82DtUjd0sTIiB4T02GiKPAj1s5uppcmPOtGcz6J0fGpjVwZ8pwEdlX6CsaljLZi26TADjtARJsI1LPDgb3UMV2+NkNuLxfk3yYPK+oDa0PGW2d7r/fG1E/6T6+QBOuv4HLDOh3itSO2kfwN5qgRcDnw5m6ShOMtvNHX1uW4Jf+3P12LQaWnqYhOz8RAH/q5o+Y97fthsfgG4xl5igpAwQt9yD9kE2sSep3iysn49nTsCb6yX/idZ8mrwTGVCu0Lmlgbtkq95k6EtcmkL+0qtVwo++jnrJDfZcWevoNiDeLIs4/IsdxbmrI5X3LhcqGHWHPmKvkad/pInMl7R8LJIS41WNNHOaF1AefhSrGJZDOCA4uSZtPKaX9TfZUXSvChq1kqhbyjBYoQJ0gOnWqNyi57yo8bOIfqieBw8Vy54fH8tgoaf783kcr7jV+8IN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:58:27.9644 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47b894e5-fe07-4fe6-ba74-08df516f6a82
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4364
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Simona,

Fixes for 7.4.

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/amdgpu/kernel.git tags/amd-drm-fixes-7.4-2026-12-03

for you to fetch changes up to e8d8f603c33aa045bf5636a49cea47818a9fe4df:

  drm/amdkfd: only fence and flush the devices whose queues got suspended (2026-12-02 17:45:36 -0500)

----------------------------------------------------------------
amd-drm-fixes-7.4-2026-12-03:

amdgpu:
- TMZ fixes
- GPUVM fixes
- GC 12.x fixes
- GC 9 fix
- UALink fix

amdkfd:
- MES fix

----------------------------------------------------------------
Alex Deucher (4):
      drm/amdgpu: move tmz init into early_init()
      drm/amdgpu/gfx11: don't enable gfx on pipe1 with tmz
      drm/amdgpu: allow dispatch tunneling on GFX12
      drm/amdgpu: allow dispatch tunneling on GFX12.1

Bob Zhou (1):
      drm/amdgpu: keep the address of cleared PDEs with translate further

Christoph Berliner (1):
      drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Jesse Zhang (3):
      drm/amdgpu: unlink userptr bo_vas under the notifier_lock
      drm/amdgpu: reject userptr BOs at address 0
      drm/amdkfd: only fence and flush the devices whose queues got suspended

Lin Huiyi (1):
      drm/amdgpu: Unwind UALink peer GART mappings on sw_init failure

Shahyan Soltani (1):
      drm/amdgpu: clear root PT after setting vm->is_npa = true

Zhigang Luo (1):
      drm/amdgpu: align the sysvm GART start to 8GB

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  6 +--
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            | 13 +++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |  5 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             | 46 ++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          | 36 ++++++++---------
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             | 14 +++++--
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |  3 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |  3 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              | 13 ++++--
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c  | 12 +++---
 11 files changed, 96 insertions(+), 57 deletions(-)
