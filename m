Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85ABB606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 20:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5u8mGSqi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 169A010EB2F;
	Fri, 18 Dec 2026 20:14:02 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011041.outbound.protection.outlook.com
 [40.93.194.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9776F10E470;
 Fri, 18 Dec 2026 20:13:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rmdUi3hk0PJX2ZLMoSIYXOplURVWr0rA30NKWnKwi0q0pmz24dAwaWhv09EghFlkgaAntLIn0Wlf+zVYRj5WWxkhI9LE8WTQVi0KFYegdD7mNZgNcicpnzFiHxrWsqF8ol5Yh/ivfhzFTAy6ERbsxy5L6CWNLsIpGR+gcUp8qsVrg7XfCR+V6Gg64youzZq46slwLcIUWMV7e966QVuPnI1j1Rp9ESgkvruNcsBQlNpxVtZM2YX7R6F1ZY4sNhTx1CU4JFTLQ5MMZazotdPGVPAqne0Hmb2E7zq70TdaQkG6ayGwAN3dwePXEAYie3t/upWo2kk1RukfSsQhnyyjMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YKdp7IGmXE4gvf9jk0EspxiKlMC0Re7NnPhLU+r9G88=;
 b=d/Xk8XgvO8bjufj6yPMKsAvOS5+Iye6WSNXijkzWRy5A12IsENVtWMdk+q6AS5EjPGxpFYyD7jZm06PD0CJcU7oDNE60bRB2DjQ+ejJRa1mdSaQIrxmoIrakyHOGPe/TGho9WXFdDz6ircFISgwWanXHRJ8AOYB/hZLLv9XqL3C7DSbEuu4beVPqzwLqjkQiJhco9qKOwe2KvkFNqX2fL/HTQZhGGpALF7JnmsZXaA5RrOYGtWfqtadk0jL/OY8CiGAFQ9n2lxEfU+OK45EBu0RFBCXVxsrXY/D5yzE/M2PwSm0Al2edqHU/mkh8M4kCA5dRXCbXma5DDlOHdkjPxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YKdp7IGmXE4gvf9jk0EspxiKlMC0Re7NnPhLU+r9G88=;
 b=5u8mGSqirC+SRWVq0EQmMQX3xtWFhUEYZu0Rg7TGIOtngfe2heqq1oj4F7PSk7hq3858rNe2LKU/uIXK4Q2aBfO6Fw44xEUTSQw6Hh8dOezlSTPwAqVbEYgGtB4Pjl4NZVFdl6S5NpNJElcWwex3PYcFphsSyf969btF9BVTx98=
Received: from DM6PR05CA0046.namprd05.prod.outlook.com (2603:10b6:5:335::15)
 by CH3PR12MB9220.namprd12.prod.outlook.com (2603:10b6:610:198::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 20:13:47 +0000
Received: from CY8PEPF0000005A.namprd21.prod.outlook.com
 (2603:10b6:5:335:cafe::99) by DM6PR05CA0046.outlook.office365.com
 (2603:10b6:5:335::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 20:13:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CY8PEPF0000005A.mail.protection.outlook.com (10.167.247.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Fri, 18 Dec 2026 20:13:46 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 14:13:46 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 12:13:46 -0800
Received: from p8.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 14:13:45 -0600
From: Alex Deucher <alexander.deucher@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <airlied@gmail.com>, <simona.vetter@ffwll.ch>
CC: Alex Deucher <alexander.deucher@amd.com>
Subject: [pull] amdgpu, amdkfd drm-next-7.5
Date: Fri, 18 Dec 2026 15:13:26 -0500
Message-ID: <20261218201329.1386385-1-alexander.deucher@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005A:EE_|CH3PR12MB9220:EE_
X-MS-Office365-Filtering-Correlation-Id: dddca4f9-91e8-4b8f-448b-08df5d436c3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: L7ElA9L21sPXVuMWnUXc2d/wGpCqzL9GxoUirJbS5POGfcAvZMKLkLZ/q7Fbt7EbzV1z7QTZKg2UOaAJu7arFL/oSycvJHv0pS3/R1mGPhlT8r0XTdeEcLufJQibROXoUyWSHqBlePZmpT1QPMfv8pBBuwGNQCkKT74/VrKEk0Zl/K5YUK0mb/ZCqhbcKGzxERk306eWW8qL1vLBw3Ls1Se3I11QZJ2krSOcGRr07wO4UPhkj2/Z8NIFMK0bjuwlFyoJg6nzhRO8cXDzEzFJ1YjUhOeK8Xay6yFMLHBroXDwD70HBY1gZdgKjcTMxvCXGPt2hYwZwMD9Euv3SBbQ4KI+BhCRnAvKquKvucdmiMsiyE1pnTHMQbDwbMeWM1rXkO77eHcOB4aqNoygCKnTENARHkECEGc0Bx5bXNxDTVomEO2aeFiYhcGJoW2xshRbAyxmWatAQmhqQLuydfPEGV3cSR+3QPkUpW5wqYvbxBcpP/eAmkRfqU9r7QTiXrEXljRrsiF/SSgmSV4c//60OrYLlwrhojvBH4kVajEK6GxcQfX8/68E9I5PrcG8M9jZtKvIehVbqGXuhNqxZsr9dmIknRpM8uGRuOTAcmKPNUvUnyWMdUVkLjjXCQ66ylml/ILd3SKjeHK971yJJbwvXQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4Jh/hNFD1paSk8xFTWx0LWmtdHn+Qmwvf6xcPflz+CkmH6UHaX4eaJEbECpriIy6NTIxN/4Fq+Q7EpdUYqGDy+VPn4OhyDnDzBKNmiwsBqD6886MjDbUQJLWviyKdPMAv16eybdFCgDhs9Y5TlPqvinlt5Pgupa4VHf90dgTZHfEYtDEF/GKKDR5uPt5Xy9ml3y1Zkbtp4JPd5HHnXGxgEDmepEsG5OV9AumIHfuXZKOc0Gc++9B1WUCdSzaLuvBQOjJPzzn+Qd0SCcXlsbW/l5cTsDXRceRrCI8djNMzL59i/3jdfUzEjiQhLxqFb8AZjAg+XyM1Lpu/8XqBuDeg1xgVr0yz4f6bP4JW5LHOzwQkbvtoWHCYULNiEwLdRok3CXsEUzN/Fab307PllZR0GcfHQsNMEMnkWcPJbdbpU2hfj++/FHn+Llvz/9Rz2XH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:13:46.9295 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dddca4f9-91e8-4b8f-448b-08df5d436c3f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY8PEPF0000005A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9220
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Simona,

Some end of the year stuff for 7.5.  I normally don't send a PR this late in the
cycle but I saw some other -next PRs this week and I figured maybe with the
holidays there was some wiggle room for additional updates.  If you'd prefer not
to, feel free to leave this until 7.6.

The following changes since commit 7ec42cf1464271b4a977c933a3e1fd7d941ad5e0:

  Merge tag 'amd-drm-next-7.5-2026-12-04' of https://gitlab.freedesktop.org/drm/amdgpu/kernel into drm-next (2026-12-08 06:13:39 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/amdgpu/kernel.git tags/amd-drm-next-7.5-2026-12-18

for you to fetch changes up to 1fe77ae4352dad3841cca7eba06b14d7e08d4147:

  drm/amdgpu: clear ring backup pointer on init failure (2026-12-15 17:31:49 -0500)

----------------------------------------------------------------
amd-drm-next-7.5-2026-12-18:

amdgpu:
- UALink fixes
- Reset fixes
- hwmon power reporting fix
- Ctx stable pstate fix
- usrptr fix
- DP MST fixes
- DMCUB fix
- DCN 3.1.5 fix
- Mutex ordering fixes
- GC 11 pipe 1 fix
- GART cleanuo fix
- GC 12.1 fix
- MacbookPro16,1 fix
- RAS fix
- Display static analysis fixes
- DC clock validation fixes
- DC pipe init rework
- HDMI updates
- DCN 4.2 updates
- DSC updates
- MST fixes
- Misc driver cleanups
- UALink updates
- DCN 6 updates
- VRR fixes
- CRC fixes
- Spelling fixes
- Kerneldoc fixes
- GPUVM fixes
- GC 12.1 updates
- UserQ fixes
- GC 12.1 reset fixes
- NBIF 7.10 updates
- GC 12.1 trap handler updates
- LSDMA 8 updates
- RAS updates
- DC idle optimization updates
- Apple 6K display fixes
- GC 13 updates
- UserQ query status UAPI

amdkfd:
- Profiler fixes
- Fix firmware version reporting
- Fix MQD update flags
- execve() fixes
- APU memory reporting fixes
- GC 12 fixes
- Device page ownership fixes
- Event fixes
- Runlist optimizations
- GC 12.1 fixes

UAPI:
- UserQ query status API
  Proposed userspace:
  https://gitlab.freedesktop.org/mesa/libdrm/-/merge_requests/487
  https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47411

----------------------------------------------------------------
Alex Deucher (1):
      drm/amdgpu/gfx11: disable gfx pipe1 support

Alvin Lee (1):
      drm/amd/display: Add Alternate + DRR p-state strategies for DCN6

Andre Eikmeyer (1):
      drm/amd/pm: use the VBIOS trained UCLK levels on the MacBookPro16,1

Asad Kamal (1):
      drm/amd/pm: fix hwmon power1_input above 2147 W

Ashwin Santhosh (1):
      drm/amd/display: Make the Adaptive-Sync SDP line ASIC specific

Ce Sun (1):
      drm/amdgpu: skip ras error reset in gpu reset only when uniras is enabled

Charlene Liu (2):
      drm/amd/display: enable dcn42b hubp/dpp pg control from driver side
      drm/amd/display: Correct pg_status check

Christian König (1):
      drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4

ChunTao (Chun-Tao) Tso (1):
      drm/amd/display: Set Replay frame skip enable DPCD per support

David Francis (2):
      drm/amdkfd: Update mqd 12.1 restore for multi-xcc
      drm/amdkfd: Add checkpoint callbacks for mqd 12.1

Deshui Guo (1):
      drm/amd/display: Add set_low_power_state for DCN315 clk_mgr

Dillon Varone (3):
      drm/amd/display: Refactor Max VStartup calculations for DCN6
      drm/amd/display: Improve P-state admissability logic
      drm/amd/display: Block CAB notifications per ASIC

Dmitriy Chumachenko (1):
      drm/amd/display: guard NULL secondary pipe in dcn_validate_bandwidth()

Eric Bernstein (1):
      drm/amd/display: Do not read unused HPO stream encoders in hw state log

Fangzhi Zuo (3):
      drm/amd/display: VRR Support on Direct MST Sinks
      drm/amd/display: Manage Apple secondary DP links
      drm/amd/display: Disable FEC for 6K tiled displays

Felix Kuehling (1):
      drm/amdkfd: Check ownership of device pages for DMA mapping

Frank Min (8):
      drm/amdgpu: add lsdma v8 fw loading support
      drm/amdgpu: add lsdma v8 fw query interface
      drm/amdgpu/gfx11: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx12.1: fix mutex unlock position for ucode loading
      drm/amdgpu/gfx13: fix mutex unlock position for ucode loading
      drm/amdgpu: enable uni-mes for gfx13
      drm/amdgpu: skip VM inv eng allocation for schedulerless rings

Harish Kasiviswanathan (1):
      drm/amdgpu: ratelimit doorbell_bo errors

Harry Wentland (1):
      drm/amd/display: cover gamma 2.4 and 2.6 on the wide curve

Hawking Zhang (1):
      drm/amdgpu: Abort GFX12.1 init on rlc autoload timeout

Ilya Bakoulin (2):
      drm/amd/display: Account for downspread and DFS in clock validation
      drm/amd/display: Fix HDMI FRL no_timeout behavior

Ivan Lipski (3):
      drm/amd/display: Read max LSDMA BW from DMU
      drm/amd/display: Revoke alternate channel P-State before pipe teardown
      drm/amd/display: Force disable DCN6 DPP cursor on plane reset

James Lin (2):
      drm/amd/display: cast clamped rate conversion
      drm/amd/display: Allow disabling CRC capture when the stream is gone

Jesse Zhang (3):
      drm/amdkfd: Report the full SDMA firmware version
      drm/amdkfd: Fix overlapping MQD update flags
      drm/amdkfd: Update the perfcount bit on existing GFX12 queues

Julian Braha (1):
      drm/amd/display: cleanup dead link_hwss_hpo_frl.c

Lancelot SIX (2):
      drm/amdkfd: fix gfx12.1 trap handler restore barrier
      drm/amdkfd: gfx12.1 trap handler skip unallocated named barriers

Leo Chen (1):
      drm/amd/display: Re-enable HUBP/DPP Driver PG on DCN42

Logatharshan Thothiralingam (1):
      drm/amdgpu: wait for queued user submissions at suspend

Mario Limonciello (1):
      drm/amdgpu: run prepare-phase eviction for hibernation on APUs

Matt Turner (1):
      drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers

Michael Chen (1):
      drm/amdgpu: send MES limit_single_process change on the scheduler pipe

Michael Strauss (1):
      drm/amd/display: Update cable ID precedence to match spec

Mukul Joshi (6):
      drm/amdgpu: allow sparse UALink accelerator IDs in pPod validation
      drm/amdgpu: reject errored peers in UALink local vPod integrity check
      drm/amdgpu: add remove all process queues support for MES v12.1
      drm/amdkfd: remove all queues of a process with a single MES call
      drm/amdgpu: reject UALink imports from peers outside the vPod
      drm/amdgpu: make halt_if_hws_hang a bitmask of halt points

Peichen Huang (1):
      drm/amd/display: block pr in mst right

Perry Yuan (1):
      drm/amdkfd: optimize runlist updates when eviction leaves queues unchanged

Pierre-Eric Pelloux-Prayer (3):
      drm/amdkfd: avoid NULL kfd_process_device in kfd_profiler_pmc
      drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
      drm/amdgpu: always clear stable_pstate_ctx in amdgpu_ctx_fini

Piotr Maziarz (1):
      drm/amd/display: Split HWSS_CURSOR_LOCK into flat BLS operations

Prike Liang (2):
      drm/amdgpu: add UAPI to query user queue status
      drm/amdgpu/userq: implement the queue status query

Priya Hosur (2):
      drm/amdkfd: bound APU available memory by host available memory
      drm/amdkfd: bound the APU GTT pool size by KFD's system memory limit

Rafal Ostrowski (3):
      drm/amd/display: Make DPP_SET_INPUT_TRANSFER_FUNC BLS compliant
      drm/amd/display: Replace DISABLE_AUDIO_STREAM with AUDIO_AZ_DISABLE
      drm/amd/display: Remove PREPARE_BANDWIDTH block sequence opcode

Shichao Jiang (1):
      drm/amdgpu: increase AI mailbox message poll timeout

Suyuan Wang (1):
      drm/amdgpu: Unreserve the GART BO before freeing it on bind failure

TAKANO Mitsuhiro (5):
      drm/amd/display: Fix spelling mistake "pre-definied" -> "pre-defined"
      drm/amd/display: Fix three kernel-doc warnings in dc.h
      drm/amd/display: Document the return values of the dc_update_state helpers
      drm/amd/display: Document the union in dc_probe_status
      drm/amd/display: Document max_gamut_remap_coeff

Taimur Hassan (3):
      drm/amd/display: Promote DC to 3.2.410
      drm/amd/display: [FW Promotion] Release 0.1.88.0
      drm/amd/display: Promote DC to 3.2.411

Thadeu Lima de Souza Cascardo (2):
      drm/amdgpu: make amdgpu_vm_update_funcs commit return void
      drm/amdgpu: pass job id as part of amdgpu_vm_update_params

Tom Chung (34):
      drm/amd/display: clamp AUX reply length as unsigned
      drm/amd/display: keep the DPCD read result signed in the MST ISR
      drm/amd/display: copy only the status byte on a DMUB AUX write status retry
      drm/amd/display: test the DMUB AUX write status reply copy
      drm/amd/display: Validate link rate set index in edp_ilr_write
      drm/amd/display: Use scnprintf() in dcc_en_bits_read()
      drm/amd/display: skip writeback connectors in trigger_hpd_mst_set()
      drm/amd/display: Test the bound before dereferencing in debugfs parser
      drm/amd/display: Terminate the debugfs write buffer
      drm/amd/display: End the connector list iteration in trigger_hpd_mst_set()
      drm/amd/display: Count free MST time slots like DRM in increase_dsc_bpp()
      drm/amd/display: Test DSC fair share on 128b/132b MST links
      drm/amd/display: Offset the DSC fairness vars by link in the MST loops
      drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
      drm/amd/display: Compute FRL MST DSC bandwidth in 64 bits
      drm/amd/display: Give an unallocated MST payload no old time slots
      drm/amd/display: Do not report a failed DSC enable DPCD write as success
      drm/amd/display: Skip the EDID test response when no EDID was read
      drm/amd/display: Skip writeback connectors in update_phy_id_mapping()
      drm/amd/display: Clamp brightness to max in convert_brightness_to_user()
      drm/amd/display: Keep the freesync mode vtotal difference signed
      drm/amd/display: Take the bandwidth as u32 in kbps_to_peak_pbn
      drm/amd/display: Divide by the full divisor in add_fs_modes
      drm/amd/display: Bound the clock before the HDMI colour depth search
      drm/amd/display: Clamp out-of-order timings when filling the stream
      drm/amd/display: Compute the centring offset in signed arithmetic
      drm/amd/display: Keep the HDMI VRR max refresh within the u16 range
      drm/amd/display: Reject 10-bit and out-of-range i2c addresses
      drm/amd/display: Compute the refresh rate in 64 bits in set_master_stream
      drm/amd/display: Compute the plane scale in 64 bits
      drm/amd/display: Use simple_read_from_buffer() in debugfs read handlers
      drm/amd/display: Saturate the fixed refresh rate to u32
      drm/amd/display: Compute the max refresh in uHz in 64 bits
      drm/amd/display: Add KUnit tests for the connector range checks

Tomasz Siemek (2):
      drm/amd/display: Add pipe init to core2
      drm/amd/display: Add a per-ASIC default for the DC2 selection

Tony Cheng (9):
      drm/amd/display: Program DSC on one stream in DC2
      drm/amd/display: Flip every DPP pipe of the stream in DC2
      drm/amd/display: Report a DC2 BLS step overflow behind a debug option
      drm/amd/display: Program YCbCr output in DC2
      drm/amd/display: Skip a stream with no OTG master in DC2
      drm/amd/display: Sync OTG timing in the DC2 non-seamless commit
      drm/amd/display: Move shared dcn401 builder code to its own file
      drm/amd/display: Program ODM 4:1 in DC2
      drm/amd/display: Program ODM 2:1 with MPO in DC2

Tvrtko Ursulin (2):
      drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()
      drm/amdgpu: Move amdgpu_ttm_tt_is_userptr() under conditional compilation

Wenjing Liu (4):
      drm/amd/display: Support windowed average bandwidth probes
      drm/amd/display: Pause memory latency counters in cstate
      drm/amd/display: Disallow P-state during probe measurement
      drm/amd/display: Require a stream scope for one-shot probes

Will Aitken (1):
      Revert "drm/amdgpu: Abort guest trn during ras reset"

William Palacek (1):
      drm/amdkfd: fix eviction of a secondary context used after execve()

Xiang Liu (1):
      drm/amd/ras: tag the SOC PA lookup record with the current NPS

Yaohan Li (1):
      drm/amdkfd: invalidate destroyed events and track all active waiters

Yi-Ling Chen (1):
      drm/amd/display: Add is _odm_enabled callback to skip init_odm on active ODM pipes

Yifan Zha (1):
      drm/amdgpu: enable HDP flush remap on VF for nbif v7_10

Yifan Zhang (1):
      drm/amdgpu: skip PCI slot reset and resume if the device was not prepared

Yinjie Yao (1):
      drm/amdgpu: clear ring backup pointer on init failure

Yongqiang Sun (1):
      drm/amdkfd: reject KFD fd inherited across execve

YuBiao Wang (1):
      drm/amdgpu: Read nv mailbox payload before acking the host

deguo (1):
      drm/amd/display: Precompute EASF lookup thresholds

 drivers/gpu/drm/amd/amdgpu/amdgpu.h                |   17 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c         |   15 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h         |   10 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c   |    8 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c   |   24 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c            |   12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |   57 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c      |    6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c            |   20 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c           |    4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gmc.c            |    5 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c           |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c            |   14 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c          |   51 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h          |    5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c            |   13 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h            |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c         |    4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c            |    3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c            |    3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c           |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |    4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h            |   10 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c         |   53 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c          |   12 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h          |   10 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c          |   39 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h          |    1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c           |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h           |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c             |  194 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h             |   32 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c         |   18 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_internal.h    |   11 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_pt.c          |    6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c        |   26 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c   |    2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             |   23 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c             |    2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             |   11 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c             |    3 +-
 drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c            |    2 +
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c             |   32 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c              |    4 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.h              |    2 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c              |   81 +-
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h              |    1 +
 drivers/gpu/drm/amd/amdgpu/nbif_v7_10.c            |    2 +-
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c           |    3 +
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c             |    8 +
 drivers/gpu/drm/amd/amdgpu/soc_v2_0.c              |    2 +-
 drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c              |    1 +
 drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler.h     |  146 +-
 .../gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm |   15 +-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c           |   19 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device.c            |    2 +-
 .../gpu/drm/amd/amdkfd/kfd_device_queue_manager.c  |  180 +-
 drivers/gpu/drm/amd/amdkfd/kfd_doorbell.c          |    4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.c            |  122 +-
 drivers/gpu/drm/amd/amdkfd/kfd_events.h            |    6 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c   |    4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c   |    4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c   |    7 +
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c |   86 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c    |    8 +-
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c    |    4 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h              |   17 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c           |    8 +
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |    2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c               |   23 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |   10 +-
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |    1 +
 .../amd/display/amdgpu_dm/amdgpu_dm_backlight.c    |    2 +
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c    |  165 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.h    |    1 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crc.c  |   15 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c   |    7 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c  |  314 +---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c |    8 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c |    7 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c  |   35 +-
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.h  |    6 +-
 .../amd/display/amdgpu_dm/amdgpu_dm_mst_types.c    |   69 +-
 .../amdgpu_dm/tests/amdgpu_dm_backlight_test.c     |   24 +-
 .../amdgpu_dm/tests/amdgpu_dm_connector_test.c     |  510 ++++++
 .../display/amdgpu_dm/tests/amdgpu_dm_crc_test.c   |    4 +-
 .../display/amdgpu_dm/tests/amdgpu_dm_dmub_test.c  |   81 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c       |   32 +
 .../amdgpu_dm/tests/amdgpu_dm_mst_types_test.c     |   62 +
 drivers/gpu/drm/amd/display/dc/Makefile            |    1 +
 .../drm/amd/display/dc/bls_builder/bls_builder.c   |    2 +-
 .../drm/amd/display/dc/bls_builder/bls_builder.h   |    7 +-
 .../display/dc/bls_builder/bls_builder_internal.h  |    3 +-
 .../dc/bls_builder/bls_builder_private_types.h     |    9 +-
 .../dc/bls_builder/dcn401_builder_internal.c       | 1829 ++++++++++++++++++++
 .../dc/bls_builder/dcn401_builder_internal.h       |   14 +-
 .../display/dc/bls_builder/dcn401_init_builder.c   |   16 +-
 .../dc/bls_builder/dcn401_init_builder_legacy.c    |    2 +-
 .../dc/bls_builder/dcn401_non_seamless_builder.c   |  129 +-
 .../dc/bls_builder/dcn401_seamless_builder.c       | 1755 +------------------
 .../drm/amd/display/dc/bls_executor/bls_executor.c |  175 +-
 .../amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c |   26 +-
 .../amd/display/dc/clk_mgr/dcn60/dcn60_clk_mgr.c   |   35 +-
 drivers/gpu/drm/amd/display/dc/core/dc.c           |    2 +-
 .../gpu/drm/amd/display/dc/core/dc_hw_sequencer.c  |  356 ++--
 drivers/gpu/drm/amd/display/dc/core/dc_resource.c  |   80 +-
 drivers/gpu/drm/amd/display/dc/core2/dc_core2.c    |   45 +-
 drivers/gpu/drm/amd/display/dc/core2/dc_core2.h    |    8 +
 .../gpu/drm/amd/display/dc/core2/dc_core2_init.c   |   71 +-
 drivers/gpu/drm/amd/display/dc/dc.h                |   23 +-
 .../drm/amd/display/dc/dc_api_dispatch/api_shim.c  |   30 +-
 .../drm/amd/display/dc/dc_api_dispatch/api_shim.h  |    1 +
 drivers/gpu/drm/amd/display/dc/dc_dp_types.h       |    8 +
 drivers/gpu/drm/amd/display/dc/dc_probe.h          |   15 +-
 .../gpu/drm/amd/display/dc/dcn10/dcn10_cm_common.c |    4 +-
 .../gpu/drm/amd/display/dc/dcn30/dcn30_cm_common.c |    2 +
 .../gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c   |    6 +-
 .../dc/dml2_0/dml21/src/dml2_cga/dml2_cga_dcn6.c   |   43 +-
 .../dml2_core/dml2_core_dcn5_funcs_mode_support.c  |   11 +-
 .../dml21/src/dml2_core/dml2_core_dcn6_calcs.h     |    6 +-
 .../src/dml2_core/dml2_core_dcn6_calcs_dchub.c     |   36 +-
 .../src/dml2_core/dml2_core_dcn6_calcs_dchub.h     |    6 +-
 .../dml2_core/dml2_core_dcn6_funcs_initialize.c    |    3 +
 .../dml2_core_dcn6_funcs_mode_programming.c        |   22 +-
 .../dml2_core/dml2_core_dcn6_funcs_mode_support.c  |   18 +-
 .../dml21/src/dml2_core/dml2_core_shared_types.h   |    1 +
 .../dc/dml2_0/dml21/src/dml2_pmo/dml2_pmo_dcn6.c   |   50 +-
 .../src/dml2_pmo/dml2_pmo_dcn6_stage_optimizers.c  |  127 +-
 .../dml21/src/inc/dml2_internal_shared_types.h     |   15 +-
 .../gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.c   |    3 +
 .../drm/amd/display/dc/hubbub/dcn10/dcn10_hubbub.c |    1 +
 .../drm/amd/display/dc/hubbub/dcn20/dcn20_hubbub.c |    1 +
 .../amd/display/dc/hubbub/dcn201/dcn201_hubbub.c   |    1 +
 .../drm/amd/display/dc/hubbub/dcn21/dcn21_hubbub.c |    1 +
 .../drm/amd/display/dc/hubbub/dcn30/dcn30_hubbub.c |    3 +-
 .../amd/display/dc/hubbub/dcn301/dcn301_hubbub.c   |    1 +
 .../drm/amd/display/dc/hubbub/dcn31/dcn31_hubbub.c |    3 +-
 .../drm/amd/display/dc/hubbub/dcn32/dcn32_hubbub.c |    3 +-
 .../drm/amd/display/dc/hubbub/dcn35/dcn35_hubbub.c |    3 +-
 .../amd/display/dc/hubbub/dcn401/dcn401_hubbub.c   |    3 +-
 .../drm/amd/display/dc/hubbub/dcn42/dcn42_hubbub.c |    3 +-
 .../drm/amd/display/dc/hubbub/dcn60/dcn60_hubbub.c |   37 +-
 .../drm/amd/display/dc/hwss/dce110/dce110_hwseq.c  |   19 +-
 .../drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.c    |  140 +-
 .../drm/amd/display/dc/hwss/dcn10/dcn10_hwseq.h    |    2 +
 .../gpu/drm/amd/display/dc/hwss/dcn10/dcn10_init.c |    1 +
 .../drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.c    |   45 +-
 .../drm/amd/display/dc/hwss/dcn20/dcn20_hwseq.h    |    5 +-
 .../gpu/drm/amd/display/dc/hwss/dcn20/dcn20_init.c |    1 +
 .../drm/amd/display/dc/hwss/dcn201/dcn201_init.c   |    1 +
 .../gpu/drm/amd/display/dc/hwss/dcn21/dcn21_init.c |    1 +
 .../drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c    |   32 +-
 .../drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.h    |    2 +-
 .../gpu/drm/amd/display/dc/hwss/dcn30/dcn30_init.c |    1 +
 .../drm/amd/display/dc/hwss/dcn301/dcn301_init.c   |    1 +
 .../gpu/drm/amd/display/dc/hwss/dcn31/dcn31_init.c |    1 +
 .../drm/amd/display/dc/hwss/dcn314/dcn314_init.c   |    1 +
 .../drm/amd/display/dc/hwss/dcn32/dcn32_hwseq.c    |  102 +-
 .../drm/amd/display/dc/hwss/dcn32/dcn32_hwseq.h    |    5 +-
 .../gpu/drm/amd/display/dc/hwss/dcn32/dcn32_init.c |    1 +
 .../drm/amd/display/dc/hwss/dcn35/dcn35_hwseq.c    |    7 +-
 .../gpu/drm/amd/display/dc/hwss/dcn35/dcn35_init.c |    1 +
 .../drm/amd/display/dc/hwss/dcn351/dcn351_init.c   |    1 +
 .../drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c  |   74 +-
 .../drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.h  |    5 +-
 .../drm/amd/display/dc/hwss/dcn401/dcn401_init.c   |    3 +-
 .../drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c    |  243 ++-
 .../drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.h    |   18 +-
 .../gpu/drm/amd/display/dc/hwss/dcn42/dcn42_init.c |    7 +-
 .../drm/amd/display/dc/hwss/dcn42b/dcn42b_hwseq.c  |    4 +-
 .../drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.c    |   95 +-
 .../drm/amd/display/dc/hwss/dcn60/dcn60_hwseq.h    |    2 +-
 .../gpu/drm/amd/display/dc/hwss/dcn60/dcn60_init.c |    1 +
 drivers/gpu/drm/amd/display/dc/hwss/hw_sequencer.h |  199 ++-
 .../drm/amd/display/dc/hwss/hw_sequencer_private.h |   22 +-
 drivers/gpu/drm/amd/display/dc/inc/core_types.h    |    5 +-
 .../gpu/drm/amd/display/dc/inc/dc_core_interface.h |   14 +-
 drivers/gpu/drm/amd/display/dc/inc/hw/dchubbub.h   |    1 +
 drivers/gpu/drm/amd/display/dc/inc/hw/hw_shared.h  |    2 +
 drivers/gpu/drm/amd/display/dc/link/link_dpms_v1.c |    1 +
 .../drm/amd/display/dc/link/link_hwss_hpo_frl.c    |   62 -
 .../display/dc/link/protocols/link_dp_capability.c |   36 +-
 .../dc/link/protocols/link_dp_panel_replay.c       |   20 +-
 .../dc/link/protocols/link_edp_panel_control.c     |    3 +-
 .../amd/display/dc/link/protocols/link_hdmi_frl.c  |   25 +-
 .../amd/display/dc/link/protocols/link_hdmi_frl.h  |    1 +
 .../drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.c    |  218 ++-
 .../drm/amd/display/dc/pg/dcn42/dcn42_pg_cntl.h    |    8 +
 .../amd/display/dc/resource/dcn10/dcn10_resource.c |   27 +
 .../amd/display/dc/resource/dcn10/dcn10_resource.h |    4 +
 .../amd/display/dc/resource/dcn20/dcn20_resource.c |    1 +
 .../display/dc/resource/dcn201/dcn201_resource.c   |    1 +
 .../amd/display/dc/resource/dcn21/dcn21_resource.c |    1 +
 .../amd/display/dc/resource/dcn30/dcn30_resource.c |    1 +
 .../display/dc/resource/dcn301/dcn301_resource.c   |    1 +
 .../display/dc/resource/dcn302/dcn302_resource.c   |    1 +
 .../display/dc/resource/dcn303/dcn303_resource.c   |    1 +
 .../amd/display/dc/resource/dcn31/dcn31_resource.c |    1 +
 .../display/dc/resource/dcn314/dcn314_resource.c   |    1 +
 .../display/dc/resource/dcn315/dcn315_resource.c   |    1 +
 .../display/dc/resource/dcn316/dcn316_resource.c   |    1 +
 .../amd/display/dc/resource/dcn32/dcn32_resource.c |    1 +
 .../display/dc/resource/dcn321/dcn321_resource.c   |    1 +
 .../amd/display/dc/resource/dcn35/dcn35_resource.c |    1 +
 .../display/dc/resource/dcn351/dcn351_resource.c   |    1 +
 .../amd/display/dc/resource/dcn36/dcn36_resource.c |    1 +
 .../display/dc/resource/dcn401/dcn401_resource.c   |    1 +
 .../amd/display/dc/resource/dcn42/dcn42_resource.c |    5 +-
 .../display/dc/resource/dcn42b/dcn42b_resource.c   |    5 +-
 .../amd/display/dc/resource/dcn60/dcn60_resource.c |   15 +-
 .../amd/display/dc/resource/dcn60/dcn60_resource.h |    4 +
 .../dcn60/dcn60_soc_and_ip_translator.c            |    2 +
 .../amd/display/dc/sspl/dc_spl_scl_easf_filters.c  |  478 ++---
 .../amd/display/dc/sspl/dc_spl_scl_easf_filters.h  |    3 +-
 .../dc/workaround_manager/workaround_manager.c     |  122 +-
 drivers/gpu/drm/amd/display/dmub/inc/dmub_cmd.h    |   25 +
 .../drm/amd/display/modules/freesync/freesync.c    |    2 +-
 drivers/gpu/drm/amd/include/mes_v12_api_def.h      |   10 +-
 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 |   31 +-
 drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c    |   56 +
 drivers/gpu/drm/amd/ras/core/core.c                |    3 +-
 include/uapi/drm/amdgpu_drm.h                      |   21 +-
 222 files changed, 6511 insertions(+), 3698 deletions(-)
 create mode 100644 drivers/gpu/drm/amd/display/dc/bls_builder/dcn401_builder_internal.c
 delete mode 100644 drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
