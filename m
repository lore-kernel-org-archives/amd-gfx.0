Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76BB606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 20:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gMBLSzKI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64E8310F466;
	Mon, 30 Nov 2026 20:41:54 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010031.outbound.protection.outlook.com [52.101.85.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A35E410F466
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 20:41:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Je1bwQ6uzrBXW2pGjSYiBvexMvC9hbX5331F7NZ+qy64e6FEWy7kOF2EpztPRvXYeARUSd5eiwJVnTYKAeSojx3X8xLcltgtkyC5C/4iVn/+Pu/AxZEKmUyuHGpwovAyQqmdhj7jabc2zrc3AS5OEu6xrYl3w9Eb0KqqbqwL1PyV9VyXFj8RD75O/lnp/CG6cdBbmXOPLE2LF6UGKcClEk8zqQ9cbH9AaItzrmOkh3YFIZavlsb9g52igAP+wHc8gLepaUtfBjRenFSvHTszp3vrP1XnDZ3aNbQlz9he12MhioCJIBxh9rdQw/7aw4Lj7nmA9/tz0WaYL4sbaS1SmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ShJ7jNT7EmPIQvOmMvNplE5V/9Pu4d9Qy1cmtuHZDU=;
 b=l+9xl6snCvCauNj0T5hCC8diY5MilbtX0zSX7FkhIeb8wfxt6KNU+FDqYhiiD+vzCJ4S37Sd2/8fO+VDZRKdtU/WEgI7hc9ze+5yEzRIkB2njrDYvDQmvfeHhrUnu4d6qWAiUsH7YHd71MpzgqvFHuTCCIBDLBrDcZ3NL18wKAkVS23tLMeF65k4FdpSsWG27tI3neqYsJsuWL+Iqhfft/cGDH2hTEjPI4Am6CWcLnPVhtUYQ0/aNN0aSjQcjDq1mCYBeqYF6QAsSWoFQLAlxoKzihnLBmK2HuXqkKlIrdysyUsXUsCnl4lRZ+8zcJSciAsZa9et/nc9THiBSuk1tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ShJ7jNT7EmPIQvOmMvNplE5V/9Pu4d9Qy1cmtuHZDU=;
 b=gMBLSzKI81V3Z8Ae9N5YsOkdO1PphzqLM7lmm1+hkDkMk/mblKBITLeU7T9IyShKSa6K59asxVsFEp0nnE7Hjno3kE80UDmSgkf6GeEccWYA9q1K4Lp2sNUsN/8JACfLSsYUBbFQiDbPPnbrMeu2tPoiutYMXcA1ZOZtujUGNlo=
Received: from BN9PR03CA0850.namprd03.prod.outlook.com (2603:10b6:408:13d::15)
 by CH3PR12MB8512.namprd12.prod.outlook.com (2603:10b6:610:158::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:41:39 +0000
Received: from BN6PEPF00000073.namprd03.prod.outlook.com
 (2603:10b6:408:13d:cafe::a5) by BN9PR03CA0850.outlook.office365.com
 (2603:10b6:408:13d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 20:41:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000073.mail.protection.outlook.com (10.167.248.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 20:41:38 +0000
Received: from amd-desktop.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 14:41:38 -0600
From: Shahyan Soltani <shahyan.soltani@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <christian.koenig@amd.com>, <alexander.deucher@amd.com>
Subject: [PATCH v4 0/3] drm/amdgpu: rework amdgpu open() path to function in
 sleep state
Date: Mon, 30 Nov 2026 15:41:24 -0500
Message-ID: <20261130204127.95599-1-shahyan.soltani@amd.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000073:EE_|CH3PR12MB8512:EE_
X-MS-Office365-Filtering-Correlation-Id: 70a84c2b-7f4d-480b-2b7b-08df4f22551f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021121427099003|261009221227099003|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: sHcLFIE7kz/WZ+cOAFK8ZFZLcopvrpoISEjDHhWXl4SKqdiqHvF3KK3XlLWJPqmLJzI/NWD7K5AMWonYsqh/05t7hmc5i8LejZ9mjzEz/zOUP4HDfhludYskPyDvv4TQB6Di6Smb4Zjo5O2D6KRM6BOmx6BRQ9GxsLEwNYIsPoSFvAnJXyMrIMn6gTG7RNLHunvdaa1qlOOrnZck80G3b44oInVfsPEM/BtyveZWyPFTBjaQy8uccBKuagQLtyIUv+1PJyKbnKKLmJPeDcAAevd9Z89sT499RU+BHy6Q3EpQ5JCJbaO4Xr4Dzmj9uII13tyYWWNmjkWxhreVVVfmAgXLkM8mFF76/FOaS2/bspIkPXEfE/Vinda/eyQTPS7MniVAjcGv7tv7Hk5c4lexy2ulFH1toUszJeUTy5Tzt33HZQvJQxelhLGVkeiWH/UprGmqa2k1847D3N4VW54Lvqw6vqk+pITm+CYvp0+39wdaWpSnrVsISnq4DfupqKmNMmYWOeooaGxWweMvcpyEbX6z1d6ezDS6JWriGTekv0iBfAoE6Xt9lHwvJWtSGL5Ixl/z5Pnmzpi5GMhYRGIJ2a5bkJGFJ/tFCiTnCEiQEhggiv+CLcd97ci39hyfVzDxNQU95yrTygOVbkIwimADnilKccFoDqFUMIrbwuzJjQQII0gbH1IDUgHSv6DQzwLgwIaR6LvYIXXAXncfhEnKaQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009221227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: aegLul7ggiYuYZGgBe8PoElh4rV8G3h/jmeueN2qksBUB5/fqedePbtyixJ3TRtXz6NvKx90Ky/Op4B/rUMr9rxm5Z96kxveVa+eU0j8Hjsv5Y4bffR64kLVOZtWf9LcrxvH7SftdGHaC1IEJym+3zFgWxQdjEJWY1WxX/XRcMP9C6OyDUoCBflykSaqyPdmQSMtBLXS+8Ggv4WaZhDz7nKXn24VKlzjo0NU7igZfqzbAX1mSKBPBXWnyPoeKr+DwAB377SmZ0aulmK+2A5f2/FuSbqcpbkKWYWKSNVi6pni0hp9dfuehHAUD/oHCaWbn7LlNBE+18Ux7irHlB9Sc3xOQ2V1jWTgiKP6ap2gqCx9SyK+WYTf0bO0oUXSrPOS1s7IxpSatYfPcjam69+UGF4LdEc5hutEznrY800PJ1QLqd6719E83qmk8EBRUXjF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:41:38.5054 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 70a84c2b-7f4d-480b-2b7b-08df4f22551f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN6PEPF00000073.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8512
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series reworks the amdgpu open/close, vm, cs, and validation
functionality to allow for access of the GPU's CPU sided bookkeeping
data without waking up the GPU from idle.

The overhaul will allow a few tools to function without waking up the
GPU, which can improve power efficiency within relevant domains, and can
hopefully be expanded on later to adapt for useful utilities.

v2:

- Force a vm->generation mismatch by adding 1 to the result of
amdgpu_vm_generation.

- Separate validation logic from patch "drm/amdgpu: defer GPU resume from
open/close to first use" into a new patch.

- Change validation logic to not depend on flags to operate. Instead
relying on a vm->generation mismatch.

- Clear vm pts in the kernel.evicted loop instead.

- Remove the root_cleared flag.

- Let the vm domain be initialized to VRAM in amdgpu_vm_pt_create if the
vm->root.bo is not null.

- Clear the root page table on vm_init if pm_ref was true.

v3:

- Merged: commit fbbcdad4c7c8 ("drm/amdgpu: clear vm pts upon a
  vm->generation mismatch")

- Remove pm_runtime_get_sync() and pm_runtime_put_autosuspend() from
  open/postclose kms.

- Remove the powered_init flag and parameter to vm_init.

- Remove amdgpu_vm_generation() result + 1 patch to instead depend on
  setting vm->generation to ~0ULL to force the mismatch.

- Initialize the root PD's domain to 0 (system memory) instead of GTT.

- Add validation handling in accordance with amdgpu_ualink.c vm
  initialization.

v4:

- Add patch "drm/amdgpu: implement IOCTL specific skip resume list" to
  allow DRM IOCTL's to resume the GPU from a suspended state.

- Add pm_runtime_get_if_active() within the uvd and vcn path of a
  amdgpu_driver_postclose_kms call. 

Shahyan Soltani (3):
  drm/amdgpu: implement IOCTL specific skip resume list
  drm/amdgpu: defer amdgpu_vm_pt_clear() to validation
  drm/amdgpu: remove pm_runtime from open/close kms paths

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   | 102 +++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h   |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c   |  34 ++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c    |   5 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c |  13 ++-
 5 files changed, 132 insertions(+), 26 deletions(-)

-- 
2.56.0

