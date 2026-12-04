Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BDB606A681
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 10:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=v79AYD16
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25BCD10E4BF;
	Fri,  4 Dec 2026 10:52:19 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C42DD10E4BF
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 10:52:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ClDqUA7JPWfoUmwdkRFmK4IqP3v8H/t85QxN3p8TBFMSMc3rWwUxGfsCFb1Zii7seQ6vGA1N+jrNaqe9/yTKDi3DQRWEI/3xNNFDbrlMD5dU1GwR/BhJFlY/IRAqe/JeJdVSPQvy3+k9siJu4SZptT3oLRe03BDXgMQ+cZvZoHWz9BPi+pVSMkVhrdv9MpyARPdEdB+0HAgy3q0CFHW3beBhJP1MO7N7lSLHAHH7fgdCehLhbfULd7w9sUtQDREeAdXzs9ksWNm0tQeiYQn7gMv1vM7yvd8jzWBrKeXyvlH9qsTiNF3QxV309o7YdgK4YzMH2EGXitaoZk3cdl5dqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3J/g+cvV1+HeTYyyHoEPZYbly3nPZo2+v5JJQIGX528=;
 b=PWMn+dMSY2rSspzzKDP7Npa38cMp36Y39dK2P0mJhy/3igubIs1CMCuUqW6u1Ws1/kEsocrZTFoCDjrfmV+X4Qd8SnTO3Y+kQH5jJ/QC0HkIVqcjaLxruXd1jW9hv/GsIizzMJ+YwLrcUeLRLNgVhV6vgppFuoR1FgdFxdkveqm62WD4gVk43vbZiT7NE7r5EZIeGpI+SkUJaIe8QWdiolf/AOUVCvdQeN1zLOJCh9UypiECMXb5eraIaiUySvjRrTjPKk7+dtn/tmdfIud9YN8QNwcfyX9KyO4c+nGxjPzHof2gPxA03SqqLWgBFZkXJEfSNV9cOBzm67z2W5Aiiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3J/g+cvV1+HeTYyyHoEPZYbly3nPZo2+v5JJQIGX528=;
 b=v79AYD16d8xNYFCloUraIWxKkHsop1G9Fcu/NJBqDLCLIMyhqhjdJqvwPTmu84vGJvmTtOfhIyqbUqLc7osFFdtC+JIzx9DFo5w9Rfe1Br5uSS5vzzsQ0xBqcrW3WcOOOqWQh1qXCux0kQs7FufpKy0nLOmyP0G6UflPnM86zGo=
Received: from PH7PR02CA0019.namprd02.prod.outlook.com (2603:10b6:510:33d::25)
 by SA1PR12MB9246.namprd12.prod.outlook.com (2603:10b6:806:3ac::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:52:07 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:510:33d:cafe::8d) by PH7PR02CA0019.outlook.office365.com
 (2603:10b6:510:33d::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:52:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 10:52:06 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:52:02 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:52:01 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH v1 00/34] drm/amd/sriov: add PF SR-IOV host driver
Date: Fri, 4 Dec 2026 18:52:00 +0800
Message-ID: <cover.1796380206.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|SA1PR12MB9246:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ef9cd64-e208-4502-9de3-08df51f4a3b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|261026140227099003|56012099006|261026121527099003|261022105027099003|261028144727099003|10067099003|261022075727099003|261022115727099003|261021123027099003|261102123227099003|261102130727099003|261021121427099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: qK91R0ppzL1AQ/3JP0E7s9lsv5x96Qq5jCwe4WNe2/n61CDGrITCWuF6NxfmHbPkqL/onlFUnciAYCHr38OfQHfkWSXDlvfhO9SYucJprCaCabhIETSCHMxuGJJZoKjUwontedTKxS+zngIVJziTO3uUmMGUToFTzmPLr1pqVHmhlpGzRR+ltJaqQp077rdBwUBgokBbgpFsvxjAQRWbli0lPo9cewwDJXNvTpK9X4WTsvrg1toRoSpop82pGIkriybkPrQ+RhbY08lTITH5JuC2AZ5S6Fil45d6B+KrR3y14+QI1xwIxfsrm9t8MJRVvO8IZJ9WXDzW+Mc2Txiq7CW1GFjl+EvkhuXkdhVhp1+gh6V6YUbAAhcWphldBfHH4TZ1mKJyCz73g4P6X+VDIzgJTbQuNCQGLUNx0xSsvKbj3JS+S5UcKvpk9eOfUuofgIB9ObaADvrAGYBgrlgFr5hkvBSlAtG+0PTw7bZrtJQ9t8Ku2aqFNddtnX4QqHRj7JHtREcfD9ov32TWcpj7vvnCBBOlmAKEJ6kZxgXcTEAQTETKvd9iV/IsaZAruUajaNHHbjFDdT4t+pjbp8kC0944qN6vsycr1u9KEnVp+sxrn/O89/X2CD+dhZ9PD9+7mLaOQSP30pDm0xZHfZwZQrJegNRrD46Ghthf2VF/ulannTb/j+M/+Gk0v7SK69HXohALeny2PgauL0HpzjkF9w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(261026140227099003)(56012099006)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003)(261022075727099003)(261022115727099003)(261021123027099003)(261102123227099003)(261102130727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hsPhi/XjOjK4At9Qr/6Ol5INHgo+miwvYMHZ8WOpQImba5D3l3w/wW+I/2fbWJm+XTP2RsuF1eurgU1zkTlCrZAC5u83WFon1Jaml0ZD7Self/qo0Crt51N3vgCcNYBPVLNE2uYudcJkMyePihzRPw/ykDNCvcPvbr5PKUFCuRiLK+bc+pgMcPVVH2RWgfaopdTsGkouekVLUfeIhW14aEgPIV/C4bOE36wG7pn3lLvsAsELn9abqyqJDrrFnvppahh97Pd+mTfTrqA0x+EQV5ebx6jJsKF6xLL216w6N+Tr7MBfFg+zJQ3KOmlJ93cs1Avp01SNYmK7tY9kHbNRJMDhQmorsb+ftribOKl8AyUpoSw6MhUpHWSzj6RyVmjuwIo9GpszlObSu2JG2GF2tVcs5jNcCrkZJEPuRdOubIjabnhUaexNPxpsnyxtcnlD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:52:06.9285 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ef9cd64-e208-4502-9de3-08df51f4a3b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9246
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC adds SR-IOV PF host mode to the amdgpu driver.  It introduces a
new `drivers/gpu/drm/amd/sriov/` control plane under the existing amdgpu PF
device lifecycle.  The validation target is 1VF bring-up on real asic:
after a clean PF host load with one VF configured, a single VF is created,
the guest amdgpu driver load and reload complete, and a guest workload runs.

Thirty-four patches are attached.

Ownership map
-------------

`struct amdgpu_device` remains the single source of truth for PF physical
state: PCI lifecycle, BAR, IP discovery, firmware, IRQ, reset, RAS, PSP,
SMU, GMC, GART, TTM, VRAM, and other hardware-facing PF initialization
stay in the existing amdgpu owner paths.

SR-IOV PF host mode adds:

  - `adev->num_vfs` — resolved VF count from boot-time module
    parameters
  - `adev->sriov` — SR-IOV host subsystem root object
  - `drivers/gpu/drm/amd/sriov/` — PF-side control plane for VF
    management and service orchestration

Integration uses one host-style IP block, `sriov_host_v1_0_ip_block`,
mounted through the existing amdgpu IP block discovery path.  GPUIOV,
mailbox, FFBM, VFMGR, and scheduler are service objects under
`adev->sriov`; they are not registered as separate physical IP blocks.


Request flow
------------

Guest VF lifecycle request (VF2PF mailbox message):

  VF2PF mailbox ingress
    -> decode message, manage valid/ACK state
  scheduler event service
    -> queue/worker, timeout, full-access state, PF2VF response
  manual world switch (single-VF path)
    -> idle/save/load/run/shutdown/reset through scheduler-owned actions
  middle services
    -> VFMGR (resource view, boot data)
    -> GPUIOV (command/state, VF PCI exposure)
    -> FFBM (VF backing map/unmap, GPA-to-SPA)
  hardware / firmware providers
    -> IOVM PSP command transport
    -> NBIF mailbox registers
    -> GC/GMC provider hooks

PF physical bring-up (firmware, discovery, PM/user-path policy) stays in
the existing amdgpu owner paths and gates entry into the flow above.


Boot-time contract
------------------

The user-visible module parameter remains `amdgpu.sriov_numvfs`.

Supported forms:

  amdgpu.sriov_numvfs=all,N
  amdgpu.sriov_numvfs=dddd:bb:dd.f,N

`amdgpu_parse_sriov_host_params()` runs immediately after IP discovery
data is parsed and `adev->ip_versions[]` is available, before display,
multimedia, and SR-IOV host IP block registration that depend on
`amdgpu_sriov_pf(adev)`.

Mode helpers:

  `amdgpu_sriov_pf_supported(adev)` — hardware / IP version capability
  `amdgpu_sriov_pf(adev)` — `adev->num_vfs > 0`

Unsupported devices, malformed parameters, zero VF count, or a device
without SR-IOV VFs fail closed and keep the bare-metal path unchanged.
If the requested count exceeds the device TotalVFs, the driver warns and
falls back to one VF.


Patch list
----------

 0001 drm/amd/sriov: add PF host build wiring
 0002 drm/amd/sriov: add PF host boot parameters
 0003 drm/amd/sriov: disable PF host PM defaults
 0004 drm/amd/sriov: block PF host user submissions
 0005 drm/amd/sriov: block PF host KFD user queues
 0006 drm/amd/sriov: skip MM IP blocks on PF host
 0007 drm/amd/sriov: skip display blocks on PF host
 0008 drm/amd/sriov: add PF host IP block init and fini
 0009 drm/amd/sriov: load PF RLC firmware variant
 0010 drm/amd/sriov: extend PSP GFX interface for IOVM
 0011 drm/amd/sriov: add PSP 15.0.3 IOVM driver bootloader callback
 0012 drm/amd/sriov: update PF PSP init for IOVM firmware
 0013 drm/amd/sriov: add IOVM driver PSP command submission
 0014 drm/amd/sriov: add IOVM PSP command helpers
 0015 drm/amd/sriov: add GPUIOV service
 0016 drm/amd/sriov: add GC 13.0.1 GPUIOV provider
 0017 drm/amd/sriov: add GMC 13.0.1 GPUIOV provider
 0018 drm/amd/sriov: add PF mailbox service
 0019 drm/amd/sriov: add NBIF 7.10.0 PF mailbox backend
 0020 drm/amd/sriov: add FFBM service
 0021 drm/amd/sriov: add VF manager
 0022 drm/amd/sriov: add VF resource setup
 0023 drm/amd/sriov: add PSP 15.0.3 VF access gate provider
 0024 drm/amd/sriov: add NBIF 7.10.0 VF access gate headers
 0025 drm/amd/sriov: add NBIF 7.10.0 VF access gate backend
 0026 drm/amd/sriov: add VF mailbox boot layout
 0027 drm/amd/sriov: add VF IP discovery table builder
 0028 drm/amd/sriov: add guest VBIOS image builder
 0029 drm/amd/sriov: export VF boot data to guest FB
 0030 drm/amd/sriov: add PF scheduler documentation
 0031 drm/amd/sriov: add scheduler event handling
 0032 drm/amd/sriov: add manual scheduler topology
 0033 drm/amd/sriov: add manual world switch support
 0034 drm/amd/sriov: add VF guard event limits

Thanks,
Emily Deng

Emily Deng (34):
  drm/amd/sriov: add PF host build wiring
  drm/amd/sriov: add PF host boot parameters
  drm/amd/sriov: disable PF host PM defaults
  drm/amd/sriov: block PF host user submissions
  drm/amd/sriov: block PF host KFD user queues
  drm/amd/sriov: skip MM IP blocks on PF host
  drm/amd/sriov: skip display blocks on PF host
  drm/amd/sriov: add PF host IP block init and fini
  drm/amd/sriov: load PF RLC firmware variant
  drm/amd/sriov: extend PSP GFX interface for IOVM
  drm/amd/sriov: add PSP 15.0.3 IOVM driver bootloader callback
  drm/amd/sriov: update PF PSP init for IOVM firmware
  drm/amd/sriov: add IOVM driver PSP command submission
  drm/amd/sriov: add IOVM PSP command helpers
  drm/amd/sriov: add GPUIOV service
  drm/amd/sriov: add GC 13.0.1 GPUIOV provider
  drm/amd/sriov: add GMC 13.0.1 GPUIOV provider
  drm/amd/sriov: add PF mailbox service
  drm/amd/sriov: add NBIF 7.10.0 PF mailbox backend
  drm/amd/sriov: add FFBM service
  drm/amd/sriov: add VF manager
  drm/amd/sriov: add VF resource setup
  drm/amd/sriov: add PSP 15.0.3 VF access gate provider
  drm/amd/sriov: add NBIF 7.10.0 VF access gate headers
  drm/amd/sriov: add NBIF 7.10.0 VF access gate backend
  drm/amd/sriov: add VF mailbox boot layout
  drm/amd/sriov: add VF IP discovery table builder
  drm/amd/sriov: add guest VBIOS image builder
  drm/amd/sriov: export VF boot data to guest FB
  drm/amd/sriov: add PF scheduler documentation
  drm/amd/sriov: add scheduler event handling
  drm/amd/sriov: add manual scheduler topology
  drm/amd/sriov: add manual world switch support
  drm/amd/sriov: add VF guard event limits

 Documentation/gpu/amdgpu/index.rst            |    1 +
 Documentation/gpu/amdgpu/sriov-scheduler.rst  |  737 ++++++++
 MAINTAINERS                                   |    1 +
 drivers/gpu/drm/amd/amdgpu/Makefile           |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |    7 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  138 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c |   54 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |   60 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c        |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c       |   22 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |  132 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h       |   21 +
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |   37 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |    5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |    8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      |  103 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h      |    5 +
 drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h   |   13 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c        |   23 +-
 drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c       |    4 +
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h       |   55 +-
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c      |   13 +
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c        |    5 +
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |   38 +
 drivers/gpu/drm/amd/amdkfd/kfd_topology.c     |   55 +-
 drivers/gpu/drm/amd/include/amd_shared.h      |    2 +
 .../asic_reg/nbif/nbif_7_10_0_offset.h        |    6 +
 .../asic_reg/nbif/nbif_7_10_0_sh_mask.h       |   11 +
 drivers/gpu/drm/amd/sriov/Makefile            |   46 +
 drivers/gpu/drm/amd/sriov/sriov.c             |  590 +++++++
 drivers/gpu/drm/amd/sriov/sriov.h             |  162 ++
 drivers/gpu/drm/amd/sriov/sriov_ffbm.c        |  332 ++++
 drivers/gpu/drm/amd/sriov/sriov_ffbm.h        |   71 +
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c   |  295 ++++
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.h   |   32 +
 drivers/gpu/drm/amd/sriov/sriov_gmc_v13_0.c   |   77 +
 drivers/gpu/drm/amd/sriov/sriov_gmc_v13_0.h   |   32 +
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c      |  695 ++++++++
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h      |  184 ++
 drivers/gpu/drm/amd/sriov/sriov_guard.c       |  255 +++
 drivers/gpu/drm/amd/sriov/sriov_guard.h       |  100 ++
 drivers/gpu/drm/amd/sriov/sriov_hwsm.c        |  235 +++
 drivers/gpu/drm/amd/sriov/sriov_hwsm.h        |   50 +
 drivers/gpu/drm/amd/sriov/sriov_iovm.c        |  715 ++++++++
 drivers/gpu/drm/amd/sriov/sriov_iovm.h        |  111 ++
 .../gpu/drm/amd/sriov/sriov_ip_discovery.c    |  627 +++++++
 .../gpu/drm/amd/sriov/sriov_ip_discovery.h    |   47 +
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c     |  582 ++++++
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h     |   89 +
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c  |  401 +++++
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.h  |   32 +
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c  |  298 ++++
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.h  |   32 +
 drivers/gpu/drm/amd/sriov/sriov_sched.c       |  192 ++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 1428 +++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |  190 ++
 .../drm/amd/sriov/sriov_sched_event_data.h    |   84 +
 .../amd/sriov/sriov_sched_event_dispatch.c    |   88 +
 .../amd/sriov/sriov_sched_event_dispatch.h    |   62 +
 .../amd/sriov/sriov_sched_event_handlers.c    |  179 ++
 .../amd/sriov/sriov_sched_event_handlers.h    |   55 +
 .../drm/amd/sriov/sriov_sched_event_priv.h    |   78 +
 .../gpu/drm/amd/sriov/sriov_sched_switch.c    | 1564 +++++++++++++++++
 .../gpu/drm/amd/sriov/sriov_sched_switch.h    |  209 +++
 .../gpu/drm/amd/sriov/sriov_sched_ws_manual.c |  512 ++++++
 .../gpu/drm/amd/sriov/sriov_sched_ws_manual.h |   33 +
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       | 1295 ++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h       |  130 ++
 70 files changed, 13696 insertions(+), 57 deletions(-)
 create mode 100644 Documentation/gpu/amdgpu/sriov-scheduler.rst
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_sriov_host.h
 create mode 100644 drivers/gpu/drm/amd/sriov/Makefile
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ffbm.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ffbm.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gmc_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gmc_v13_0.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_guard.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_guard.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_hwsm.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_hwsm.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_iovm.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_iovm.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ip_discovery.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_ip_discovery.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_mailbox.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_mailbox.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event_data.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event_dispatch.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event_handlers.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_event_priv.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_switch.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_switch.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_sched_ws_manual.h
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h

-- 
2.34.1

