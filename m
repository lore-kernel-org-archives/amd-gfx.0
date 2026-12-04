Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71639606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 22:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rnfuco3S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 099D010E699;
	Fri,  4 Dec 2026 22:12:54 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010066.outbound.protection.outlook.com [52.101.46.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5477410E699;
 Fri,  4 Dec 2026 22:12:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+4DLadAdB+K+OfXrBDvo2O6TQMRmMiLudbellCDvZDEJKz2pk3YmktHT8z0N6IdL+XkLPzxL85BvbonAybbofgZC7+lDH9lKFFxmQ2mUjG5zZGHbODz/LQvk+IHkokIF/bels4QaydngsF5s746j6r1YeajQXKZyjoafkOltbqpjGTLAU7bWmIkg/Q8ZI4JqEIWPANUQfKUyVW3LdJG4KjHXeaS0wAgfxPbyfuakRiMO8ZllPa19OMTZGMqz8WaITTcFe2fNQFLb46+qGXlh4NjsBGmEICz+Z1+sUvIQLZy9NQdoa1RuiUAAO26H6FHlIzgXm+i1RJvy+as86ufOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e2r1nLVh50w7yhVg6+aPYl8IwRUqRM+gMwYoVQCXD34=;
 b=hmCIsSNPBX/UMt66Dbkgofjd8xGKQPX4Z3+bVBPrRxTHdu0wXdRuRcJn4iOlwtiwTL3Vetd1Kztvv6gW0PEu5l0NglFi4+W+gNbKHMrhha+Z6fYvrd0ocTiPZKwf0o+UbAEvmul9Su+cBpKhccV4ffEcfFhGCTwT6eYefl7R+ArbS8g0tbD+ojLhxXJZF41us86yurGQwWW/f50joev3N7rN6lc5fkWq4QXN6cozOXfCXOED7x5ACAobqQ8lXMuCnLi3OWTxA2JwXH1TGm1wS7ac8zkPK8ADZr6WSh36A4hIZ4IEIpx45bIsS5oyI6DtTPe7phfHaJXEFYrP/mmC5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e2r1nLVh50w7yhVg6+aPYl8IwRUqRM+gMwYoVQCXD34=;
 b=rnfuco3STNE/3lsK9JG9Ul+Li7HaWdGvig5fpAlDIQWC/IuYD9CxFk1XlmZerIN/Y2R+wAATqmVj68nZHJKG3RIpugerigzdsJHwloBcH+cUcYVzO+/M5OTIMzu4IDf8PYUiysnLk1HgrsK1txVMjF/B4dAatOat02rNbTPsSlg=
Received: from SJ0PR13CA0132.namprd13.prod.outlook.com (2603:10b6:a03:2c6::17)
 by PH0PR12MB5679.namprd12.prod.outlook.com (2603:10b6:510:14f::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 22:12:37 +0000
Received: from SJ5PEPF000001D1.namprd05.prod.outlook.com
 (2603:10b6:a03:2c6:cafe::9b) by SJ0PR13CA0132.outlook.office365.com
 (2603:10b6:a03:2c6::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 22:12:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D1.mail.protection.outlook.com (10.167.242.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 22:12:37 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 16:12:36 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 16:12:36 -0600
Received: from p8.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 16:12:35 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <airlied@gmail.com>, <simona.vetter@ffwll.ch>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [pull] amdgpu, amdkfd drm-next-7.5
Date: Fri, 4 Dec 2026 17:12:23 -0500
Message-ID: <20261204221223.143925-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D1:EE_|PH0PR12MB5679:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b97faf3-8e69-4257-5e40-08df5253b45d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|10067099003|56012099006|261022075727099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 8gF+pRpAgOQ4po+0NSzT0yujtibXrKRX91yYtKGiVggjwoXKyiA9f4PHVuddowxqZ4rOvZUDNWrxrhZxCOPSyonnfukpdjYzqBAP1Kt8fZPk0KHUd/C0cyy3YYvSU7U0wsR/30ity4bgo7lzdA2ogzrupFQoPD6fMcaH5lSfPS1HSVFushPY/hYGu7qCmkVgzX5h/jjqs7HS5xDL+v7+qh0RS2uardYns8HN0eVmLM21dn/ZR2Wl15QnNo1dr3ePUA1aCd2uEC/ldbkSP9N92iolJDWyavYPf3HDNsxGjfss6N/TZhVZnuH52AHi3YRLKXMiQ3XnJG1CAZyZMByB11KQkB+g0Tc2Fvf9K6kGJQlk5lzfqae5ewQft2DDgNqqsUStg+w23edtRZjHGABGuJtRZD3PNTL21+ea0buB5bo561P13T0A/A8Q+Gskfxz+jkPuejflvQ/7a90GZRWwT/fx6VSyO1SzpOFnm49vr+EAkxOXCIjm14h84BNAxGf3Js8dLZyv3J/hnu7QWZY25tFylQRb9hyWkVZHRq1y2va7nrsSGJFKGPnaiohQ7XYfhzBjUkf2KvcGMnBin/c+YAIjSBwvrlzVh1fvgQmSVwJD2rFOQWH2JyD9j4jLIzB2m3oCHZavggF4mN8PCNpXsw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Qhvc+mdwkddjTNetEPHHQgZCf7ybGhm6fKbpmLHzqmo4WChZ1k8aXPm+u1EasyhzB5wnEAlw2h+DPJk9lPhSWiX0pDY5RQOsj8fBn1jBEomGls60tHsrO0Do+DubVjQ3cmcdRcUraGrxzSaOeEdOXsNsmfMPvyMlFBYP/zS+w7lskkXWFQCt3j8Ke+SgKCuAbfad+7EZBluanbFUS37/uEsitxw2MLAx3+Nr/Tk3zTz0ES1LvpZxNZeK5zou9GQufqTddDKkxeMAxK2YRf16f5sthmSd77gJU+6U/ltgj8jmZyFOhU4l30f+W2Dz5KtBZaFQxs8syKowEWhHasBn7ysvdG6NXcWz/Nkbtgj2+oMCEQ5vzVMRJcVskFc19gfPsGMrIi7y4WWcmDDJv2HFeMC/q+OQ+6Ulf69g/4HSrhairPCWTj3uGSRcH6nivFFl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 22:12:37.0414 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b97faf3-8e69-4257-5e40-08df5253b45d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5679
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
X-Spam-Status: No, score=-24.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Simona,

Last few updates for 7.5.

The following changes since commit a69db917063c539fa09325ea22f3ff7b0626b478:

  drm/amdkfd: Correctly handle multi-xcc mqd size in CRIU restore (2026-11-25 09:06:05 -0500)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/amdgpu/kernel.git tags/amd-drm-next-7.5-2026-12-04

for you to fetch changes up to 43ddf7887581fc59f762454741f2c69177f763a3:

  drm/amdgpu: Add pci_domain to struct kfd_dbg_device_info_entry (2026-12-04 12:06:06 -0500)

----------------------------------------------------------------
amd-drm-next-7.5-2026-12-04:

amdgpu:
- TMZ fixes
- GPUVM fixes
- GC 12.x fixes
- GC 9 fix
- UALink fix
- MES 13 support
- Various Mac fixes
- PSR, Replay improvements
- ABM updates
- DC gamma optimizations
- DC diagnostics updates
- DCN 6 updates
- DC bandwidth updates
- Display i2c fixes
- OTG fixes for multiple streams
- PTL fixes
- Documentation fixes
- Various unwind fixes for error cases
- A+A GPUVM fixes
- SPM fixes
- Initial infrastructure for supporting trap handlers outside of KFD
- SR-IOV updates
- Runtime PM fixes
- Suspend fixes
- ACP cleanup fix for error case
- Remove dead code
- Cursor fixes

amdkfd:
- MES fix
- Profiler fixes
- GC 13 support
- Reset fixes
- CRIU fixes
- SVM fixes
- SDMA fixes
- Add pci_domain to struct kfd_dbg_device_info_entry

UAPI:
- Add pci_domain to struct kfd_dbg_device_info_entry.  This adds the missing domain info in
  in addition to the BDF.  Proposed userspace:
  https://github.com/ROCm/rocm-systems/tree/users/lancesix/read-pci-domain

----------------------------------------------------------------
Alan Liu (1):
      drm/amd/display: Avoid per-entry long division in __drm_lut32_to_dc_gamma

Alex Deucher (4):
      drm/amdgpu: move tmz init into early_init()
      drm/amdgpu/gfx11: don't enable gfx on pipe1 with tmz
      drm/amdgpu: allow dispatch tunneling on GFX12
      drm/amdgpu: allow dispatch tunneling on GFX12.1

Alex Hung (4):
      drm/amd/display: Test amdgpu_dm_dmub alt-ch apertures
      drm/amd/display: Test amdgpu_dm_dmub SET_CONFIG sync wait
      drm/amd/display: Test amdgpu_dm_dmub AUX transfer timeout
      drm/amd/display: Test amdgpu_dm_dmub fused IO replies

Allen Pan (1):
      drm/amd/display: Add debug option to force DP link rate

Alvin Lee (1):
      drm/amd/display: Add DMUB timer reference clock to ref_clocks

Amber Lin (1):
      drm/amdkfd: Move gpu_recovery location

Arnaud Bonnet (1):
      drm/amdgpu: fix function parameter documentation warnings

Baran Tuna (1):
      drm/amd/display: Document DM IRQ return values

Bob Zhou (1):
      drm/amdgpu: keep the address of cleared PDEs with translate further

Changyul Lee (1):
      drm/amdkfd: lock event_mutex while counting events for CRIU

Charlene Liu (1):
      drm/amd/display: Set HDMI bypass earlier

Christoph Berliner (1):
      drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Claudio Forain (1):
      drm/amd/display: Disallow idle on cursor update during ISM hysteresis

David Belanger (1):
      drm/amdkfd: Add initial GC 13 support

Dillon Varone (1):
      drm/amd/display: Capture more diagnostic register state

Dmitry Antipov (1):
      drm/amdkfd: simplify kfd_debugfs_hang_hws_write()

Dominik Kowalski (3):
      drm/amd/display: Add DPMS-v2 init
      drm/amd/display: Add DPMS-v2 tx init
      drm/amd/display: Implement link_set_dpms_off_v2

Eren Özen (1):
      drm/amdgpu/gfx9: make room for the SPM VMID write in the compute rings

Eric Huang (2):
      drm/amdkfd: disable queue reset in topology for gfx13
      drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation across engines

Frank Min (3):
      drm/amdgpu: add mes v13 ip block
      drm/amdgpu: Only suspend/resume VKMS modeset when it is initialized
      drm/amdgpu: add support for gfx 13.0.4

Gabe Teeger (1):
      drm/amd/display: Fix two streams sharing one OTG

Guangshuo Li (1):
      drm/amdgpu: Fix potential stale ACP domain on initialization failure

Harry VanZyllDeJong (1):
      drm/amd/display: Reject Replay activation on an inactive link

Hugo Sales (9):
      drm/amd/display: Add helpers to check PSR and Replay events
      drm/amd/display: Leave self-refresh before an ABM level update
      drm/amd/display: Send a changed ABM level once per commit
      drm/amd/display: Render the panel power savings kernel-doc
      drm/amd/display: Add the CRTC's planes when the ABM level changes
      drm/amd/display: Don't force a modeset when the ABM level changes
      drm/amd/display: Give the panel_power_savings store tests a full pipe
      drm/amd/display: Commit panel_power_savings writes from the kernel
      drm/amd/display: Test panel_power_savings commits

Ivan Lipski (2):
      drm/amd/display: Expose per-CRTC pstate method in connector debugfs
      drm/amd/display: Derive DCN6 DSCCLK range from DISPCLK

James Lin (1):
      drm/amd/display: Guard connector I2C transfer without DDC pin

Jesse Zhang (4):
      drm/amdgpu: unlink userptr bo_vas under the notifier_lock
      drm/amdgpu: reject userptr BOs at address 0
      drm/amdkfd: only fence and flush the devices whose queues got suspended
      drm/amdgpu: enable traps for compute user queues with an L2 trap handler on GFX 11.0.x

Jiahao Li (1):
      Revert "drm/amd/amdgpu: Use RSMU index and data pair in nbio_v6_3_2 get_pcie_index/data_offset()"

Julian Braha (1):
      drm/amdgpu: cleanup dead dimgrey_cavefish_reg_init.c

Kevin Wang (2):
      drm/amdgpu: enable mgcg/cgcg/cgls for gfx 13
      drm/amdgpu: preserve userqueue WPTR BO relative offset

Lancelot SIX (2):
      drm/amdkfd: Add CWSR trap handler for GFX13
      drm/amdgpu: Add pci_domain to struct kfd_dbg_device_info_entry

Lijo Lazar (1):
      drm/amdgpu: Add CWSR and second-level trap handler infrastructure

Lin Huiyi (1):
      drm/amdgpu: Unwind UALink peer GART mappings on sw_init failure

Mario Limonciello (4):
      drm/amdgpu: unwind TTM on amdgpu_ttm_init() failure
      drm/amdgpu: unwind bo_init on GMC sw_init failure
      drm/amdgpu: release WC memtype and MTRR when amdgpu_bo_init() fails
      drm/amd: Apply the suspend state guard to dGPUs

Ovidiu Bunea (1):
      drm/amd/display: Use Z8 enter plus exit for vblank reserve

Pavee Zheng (1):
      drm/amd/display: fix kernel-doc warnings in amdgpu_dm.h

Perry Yuan (4):
      drm/amdkfd: fix deadlock between profiler_lock and dqm->lock
      drm/amdgpu: add ptl_format module parameter
      drm/amdgpu: keep PTL disable requests across GPU reset and resume
      drm/amdkfd: Fix leaked PTL disable request on process exit

Piotr Maziarz (1):
      drm/amd/display: Decouple PROGRAM_CURSOR_UPDATE_NOW from dc and pipe_ctx

Rafal Ostrowski (1):
      drm/amd/display: Refactor ABM_SET_PIPE and ABM_SET_IMMEDIATE_DISABLE

Richard Lane (3):
      drm/amdgpu: use pitch and surface offset for GMC v7/v8 fb size
      drm/amd/display: report synced displays to PowerPlay on DCE <= 10
      drm/amd/display: unlock secondary tile on Apple 4K/5K iMac panels

Shahyan Soltani (3):
      drm/amdgpu: clear root PT after setting vm->is_npa = true
      Revert "drm/amdgpu: get rid of amdgpu_drm_ioctl"
      drm/amdgpu: implement IOCTL specific skip resume list

Srinivasan Shanmugam (3):
      drm/amdgpu: Unbind SPM VMID before freeing VM page tables
      drm/amdgpu: Make first-level trap state GPUVM-owned
      drm/amdgpu: Program trap TBA/TMA for kernel-managed VMIDs

Taimur Hassan (2):
      drm/amd/display: [FW Promotion] Release 0.1.86.0
      drm/amd/display: Promote DC to 3.2.409

Tony Cheng (4):
      drm/amd/display: Carry the stream and plane update bits in update_flags
      drm/amd/display: Add the vsync flip to the DC2 seamless update
      drm/amd/display: Add the immediate flip to the DC2 seamless update
      drm/amd/display: Count planes, not pipes, in the surface check

Victor Skvortsov (8):
      drm/amdgpu: Extract PF-VF exchange code
      drm/amdgpu: Refactor virt_xchg structures
      drm/amdgpu: Refactor amdgpu_virt_init_data_exchange
      drm/amdgpu: Store and apply PF/VF exchange region base offset
      drm/amdgpu: Refactor amdgpu_virt_init_critical_region
      drm/amdgpu: Add virt GPU_CRIT_REGION_V3 definition
      drm/amdgpu: Implement virt CRIT_REGION_V3 init logic
      drm/amdgpu: Bump REQ_GPU_INIT_DATA support to V3

Wenjing Liu (1):
      drm/amd/display: Preserve bandwidth floors in overrides

Zhigang Luo (7):
      Revert "drm/amdgpu: mark A+A VF VRAM mappings as system memory"
      Revert "drm/amdkfd: mark A+A VF VRAM PTEs as system memory"
      Revert "drm/amdgpu: take the A+A VF GMC aperture from SRAT"
      drm/amdgpu: set the A+A VF SYSTEM bit in the GFX 12.1 helpers
      drm/amdgpu: fill the A+A VF PDB0 through get_vm_pde
      drm/amdgpu: align the sysvm GART start to 8GB
      drm/amdgpu: keep the A+A VF VRAM base at the SRAT address

Zhu Lingshan (1):
      drm/amdkfd: don't give a GPU access to SVM ranges when no VM

 .../gpu/amdgpu/display/display-manager.rst         |    3 +
 drivers/gpu/drm/amd/amdgpu/Makefile                |   25 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu.h                |    6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c            |    6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v13.c |  521 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_atomfirmware.c   |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_bios.c           |    4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |   48 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c      |   46 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |  159 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h            |    5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c            |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c            |   10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            |   44 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c            |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h            |    8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c         |   20 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c            |   34 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c           |  782 ++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h           |  170 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |   57 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |    6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c          |   26 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h          |    9 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c           |  686 +-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h           |   69 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c      |  796 +++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |   88 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |   17 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          |   36 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h            |   22 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.h           |    8 +-
 drivers/gpu/drm/amd/amdgpu/amdgv_sriovmsg.h        |    4 +
 .../gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c |   54 -
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   18 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |   17 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |    3 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c             |    9 +
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c              |   52 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c            |    5 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.h            |    3 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_3.c            |   95 +-
 drivers/gpu/drm/amd/amdgpu/gfxhub_v11_5_0.c        |   50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v12_0.c          |   50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c          |   77 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v1_0.c           |   47 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v1_2.c           |   59 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v2_0.c           |   50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v2_1.c           |   50 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0.c           |   55 +
 drivers/gpu/drm/amd/amdgpu/gfxhub_v3_0_3.c         |   55 +
 drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c             |   11 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v11_0.c             |   11 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c             |   74 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c             |   19 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c             |    2 +
 drivers/gpu/drm/amd/amdgpu/gmc_v6_0.c              |    7 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c              |   23 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c              |   23 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v9_0.c              |   17 +-
 drivers/gpu/drm/amd/amdgpu/imu_v13_0.c             |    1 +
 drivers/gpu/drm/amd/amdgpu/jpeg_v5_0_2.c           |    2 +
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c         |   87 +-
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c             | 1862 ++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.h             |   29 +
 drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c          |   43 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c              |   16 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c              |   55 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h              |    3 +
 drivers/gpu/drm/amd/amdgpu/nbio_v6_3_2.c           |    6 +-
 drivers/gpu/drm/amd/amdgpu/sdma_v4_4_2.c           |    1 -
 drivers/gpu/drm/amd/amdgpu/soc_v2_0.c              |    5 +-
 drivers/gpu/drm/amd/amdgpu/vcn_v5_0_2.c            |    2 +
 drivers/gpu/drm/amd/amdkfd/Makefile                |    2 +
 drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h     |  570 ++++++
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx13.asm | 1105 ++++++++++++
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   18 +-
 drivers/gpu/drm/amd/amdkfd/kfd_crat.c              |    7 +-
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c             |    1 +
 drivers/gpu/drm/amd/amdkfd/kfd_debugfs.c           |   25 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device.c            |   20 +-
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c  |  179 +-
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.h  |    4 +-
 .../drm/amd/amdkfd/kfd_device_queue_manager_v13.c  |   90 +
 drivers/gpu/drm/amd/amdkfd/kfd_int_process_v11.c   |    1 +
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager.c       |    2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c   |  459 +++++
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |    5 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |    8 +-
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c             |    6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |   26 +-
 drivers/gpu/drm/amd/amdkfd/kfd_topology.c          |    5 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |  120 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |    4 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_backlight.c    |  118 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_color.c    |   21 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c    |    6 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  |   34 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c |    1 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c  |   35 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  |    4 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c  |   17 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_psr.c  |   24 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_psr.h  |    2 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_replay.c   |   25 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_replay.h   |    3 +
 .../amdgpu_dm/tests/amdgpu_dm_backlight_test.c     |  270 ++-
 .../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c  |  283 +++
 .../display/amdgpu_dm/tests/amdgpu_dm_ism_test.c   |  110 ++
 .../display/amdgpu_dm/tests/amdgpu_dm_psr_test.c   |   60 +
 .../amdgpu_dm/tests/amdgpu_dm_replay_test.c        |  102 +-
 .../dc/bls_builder/bls_builder_private_types.h     |   12 +
 .../dc/bls_builder/dcn401_builder_internal.h       |   14 +
 .../dc/bls_builder/dcn401_seamless_builder.c       |  482 ++++-
 .../amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c    |    3 +
 .../amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c   |   18 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c           |    5 +-
 .../gpu/drm/amd/display/dc/core/dc_hw_sequencer.c  |  192 +-
 drivers/gpu/drm/amd/display/dc/core/dc_resource.c  |   64 +-
 drivers/gpu/drm/amd/display/dc/core/dc_state.c     |    4 +
 drivers/gpu/drm/amd/display/dc/core2/dc_core2.c    |   76 +-
 drivers/gpu/drm/amd/display/dc/dc.h                |    5 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c       |   11 +-
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.h       |    8 +-
 drivers/gpu/drm/amd/display/dc/dc_state_priv.h     |    8 +-
 drivers/gpu/drm/amd/display/dc/dce/dmub_abm.c      |   66 +-
 drivers/gpu/drm/amd/display/dc/dce/dmub_abm.h      |    2 +
 .../dc/dio/dcn401/dcn401_dio_stream_encoder.c      |   15 +
 .../dc/dio/dcn401/dcn401_dio_stream_encoder.h      |    4 +
 .../display/dc/dio/dcn42/dcn42_dio_link_encoder.c  |   12 +-
 .../dc/dio/dcn42/dcn42_dio_stream_encoder.c        |    2 +-
 .../dc/dio/dcn60/dcn60_dio_stream_encoder.c        |    2 +-
 .../dml21/src/dml2_pmo/dml2_pmo_dcn4_fams2.c       |   35 +-
 .../dml21/src/inc/dml2_internal_shared_types.h     |    1 +
 .../drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.h |    1 +
 .../drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c |    6 +
 .../drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.h |    1 +
 .../drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.h |    3 +-
 .../drm/amd/display/dc/hwss/dcn21/dcn21_hwseq.c    |  108 +-
 .../drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c    |    2 +
 .../drm/amd/display/dc/hwss/dcn31/dcn31_hwseq.c    |    2 +
 .../drm/amd/display/dc/hwss/dcn32/dcn32_hwseq.c    |    2 +
 .../drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c    |    6 +-
 .../drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.h    |    2 +-
 .../drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c  |    8 +-
 .../drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c    |    2 +
 .../drm/amd/display/dc/hwss/dcn50/dcn50_hwseq.c    |    2 +
 drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h |   59 +-
 drivers/gpu/drm/amd/display/dc/inc/core_types.h    |    1 +
 drivers/gpu/drm/amd/display/dc/inc/hw/abm.h        |   10 +-
 drivers/gpu/drm/amd/display/dc/inc/hw/dchubbub.h   |    2 +
 drivers/gpu/drm/amd/display/dc/link/Makefile       |   11 +
 .../gpu/drm/amd/display/dc/link/link_detection.c   |    5 +
 drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c |   84 +
 drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.h |   29 +
 drivers/gpu/drm/amd/display/dc/link/link_dpms_v2.c |  250 ++-
 drivers/gpu/drm/amd/display/dc/link/link_factory.c |   90 +-
 .../display/dc/link/protocols/link_dp_capability.c |    4 +
 .../dc/link/protocols/link_edp_panel_control.c     |    6 +
 .../gpu/drm/amd/display/dc/link/tx/link_tx_v1.c    |   55 +
 .../gpu/drm/amd/display/dc/link/tx/link_tx_v1.h    |   34 +
 .../gpu/drm/amd/display/dc/link/tx/link_tx_v2.c    |   83 +
 .../gpu/drm/amd/display/dc/link/tx/link_tx_v2.h    |   38 +
 .../display/dc/resource/dce100/dce100_resource.c   |    9 +
 .../display/dc/resource/dcn401/dcn401_resource.h   |    1 +
 .../display/dc/resource/dcn42b/dcn42b_resource.c   |   82 +-
 .../display/dc/resource/dcn42b/dcn42b_resource.h   |    6 +
 .../amd/display/dc/resource/dcn60/dcn60_resource.c |    4 +
 .../amd/display/dc/resource/dcn60/dcn60_resource.h |    1 +
 .../dcn60/dcn60_soc_and_ip_translator.c            |   15 +
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h        |   12 +
 drivers/gpu/drm/amd/display/dmub/inc/dmub_cmd.h    |    1 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn401.c |   40 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn401.h |   39 +-
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn42.c  |   37 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn42.h  |   36 +-
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn42b.c |    1 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.c  |   38 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_dcn60.h  |   36 +-
 drivers/gpu/drm/amd/include/amdgpu_ptl.h           |    3 +
 drivers/gpu/drm/amd/include/mes_v13_api_def.h      |  890 ++++++++++
 drivers/gpu/drm/amd/include/v13_structs.h          |    5 +-
 .../gpu/drm/amd/ras/ras_mgr/amdgpu_virt_ras_cmd.c  |   12 +-
 include/uapi/linux/kfd_ioctl.h                     |    5 +-
 184 files changed, 12246 insertions(+), 1516 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v13.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_trap.h
 create mode 100644 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
 delete mode 100644 drivers/gpu/drm/amd/amdgpu/dimgrey_cavefish_reg_init.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
 create mode 100644 drivers/gpu/drm/amd/amdgpu/mes_v13_0.h
 create mode 100755 drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx13.asm
 create mode 100644 drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager_v13.c
 create mode 100644 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v13.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v1.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v1.h
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v2.c
 create mode 100644 drivers/gpu/drm/amd/display/dc/link/tx/link_tx_v2.h
 create mode 100644 drivers/gpu/drm/amd/include/mes_v13_api_def.h
