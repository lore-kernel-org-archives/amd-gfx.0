Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EE6606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 10:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NRhztgGk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0CE310EA00;
	Mon,  7 Dec 2026 10:15:53 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012052.outbound.protection.outlook.com
 [40.107.200.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D99F10EBEF
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 10:15:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DCxZ1NR4crf1WfUr69hwJoLPH5zU9UEe1KdstEO8x7BuqTiiYmzsNYHpdbRmZq5S0ZFhutEuJYLQeT92H+lyAICwZyYEzibQpF79cT/EVNhKbHU2JBEIXktC83OLvXVedAPmDkYkOOltPQEexknRErJ02zP8ox/PQ7bRWiJg7EQXpjgTZJTPy+spxKJKixpZSykRlX3nZpbSikNJ7TmnhywHV8osrFuwj8OwDhAlcq9iP7s+1epwDswj00Bt5kCbByUXg6G/qnSFY8WpLiWskZOY0yGEA7taTuJ+ngwGCXXJrf7LKsgAcgHsihniot9GgtppqobFwVABMRiQdLM7bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xWZppZ1ljfyJH6LrhB9SNExEbeaUbiDwL3bamHji0ws=;
 b=h79jxxNeuHIsj4VK0QLYRr0JkraEkk3j1GMJiLYyRkEjr6ILZdZgMqPSBGBkBOwPHGzGO8rWK0jn5h7s+jET9GZq118eJEm+UO0IfgrL1Ckx+dK6nv1InY682Pm+UB8TWXxFzxK8ZhIfuAirIjLpmWfhPnCK6MbuyadSF9mXn2PXhQSIDeBTvsNE6UHoSPTtBjdKHzTZ+SxGlRnG86JImgSU+cQ+LVXts/6QhDaDZHIvnlQmjUwtlfLz3jnjzUgwmCnyFYtTDH1kZ/ZPKnWDxEtCyrwjf9viLB2iogGg7Uy8Is3/rNZTfc06k+aFkp1NCqeksomCulsMcksYNr0T4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xWZppZ1ljfyJH6LrhB9SNExEbeaUbiDwL3bamHji0ws=;
 b=NRhztgGkLe27oWuDabJ74lSCC0KAhpgJZITzuC37T9NazLlrUj5xwaQ0PD0nSSpUIeN/i82h4Yk2gsHizKEPAHfzO5NlqIh8KsPozNpqZocu0TNxgiWpjhriJLFUdZBoHp0vsHOFHFxECC8cmMKhLYMdm3f48X4rvnbR9DucyHE=
Received: from BN8PR04CA0056.namprd04.prod.outlook.com (2603:10b6:408:d4::30)
 by CH2PR12MB4230.namprd12.prod.outlook.com (2603:10b6:610:aa::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:15:40 +0000
Received: from MN1PEPF000793FE.namprd05.prod.outlook.com
 (2603:10b6:408:d4:cafe::58) by BN8PR04CA0056.outlook.office365.com
 (2603:10b6:408:d4::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:15:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FE.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:15:40 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:15:39 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 04:15:39 -0600
Received: from br10-5-1-emily.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 04:15:38 -0600
From: Emily Deng <Emily.Deng@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>
Subject: [RFC PATCH series2 v1 00/69] drm/amd/sriov: PF host bring-up
 follow-ups, debugfs, and reset
Date: Mon, 7 Dec 2026 18:15:32 +0800
Message-ID: <cover.1796637902.git.Emily.Deng@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FE:EE_|CH2PR12MB4230:EE_
X-MS-Office365-Filtering-Correlation-Id: e611e2b6-8bfb-4c3d-00e9-08df544b0b74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 5b4cKWzSboQS0pJfpII7jKy67PoecRfvf9FbSk/wmUF0IH7r1o3GIR8XnvPTjae/rFyxFlPnZ8KqkxmFNmKR6AwbgFaLU4QPR6Ymi9rJ5VgEpSjEAe5VEC7tqthmqvtR+9f+zZegK+L4HjLWZMzTNFh9g/f/D9xkjBQUlEsZpx//EyE41z/AQDpCH0bbpvUrFZ8Y27MjykIJmjJPhtnpRUlJO6l8oKuV0OqlPNRs75IwBBSt729VcMpnL/FtCLZ0GG/tbSZ1SkJ5GZygI41AsEsoAPDwkCBE8TUzWLD6TfysM/YpfcnlAJA2wtFqBIOdPyNpt9E1cL55YrNWTZBv6rTplr5rg62ny2VaY3Ge47Qnz5Kk7bzn90PS1DcwVWTKan1KidYf96EEQtAOC20xPUaG1Eefe0Sm0mPCvnUUAfifD56ypEQ96aV16MCFCSY9EBRHyBQNnAkuwK6hrXtXQN94eGexBGr5GFsmEYtGrodckHWlxld5L1pQdJjAXzThb3YipfeefIEtwl9Lx7QlfGh1V4ZoSjO6F/UqDXquD+JxOWXrGHl3kfKD9MXK8IQchZL7H9hxPz0EwfR/hEgIN1BCNNYKgaCQoIGWFggBmjTxcyCi0yfBsQ+9AfV58ECcwLvRvd3Yf4pw5XZIEX4qkPfem4StZLg9Gl3Uy8jf3xEVv5BtRUQG2bSSpuSiH/OgUpbX6+CDlYXBhz1Wkng7FQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Pem0Tqh/GOWyjjq5CcjKgqAasH4kheksUqkiOHfBRdcsPDDWkzluBRdtmm33vCwgQGJiNqDoDJb+ySFcRpUroBPHInMbBGZoBd4MSClwHEoWTNnIewjC5/v3LC0MzDyOHDJywpN0mEOA+bkJt3jHlwC+PJbZWyd74P7IpJhGFMwvQUjsrvtfHo4wQ6IfknX4mQdCcfKZo+4EaUqlqcj8Dg/Tye/XJ/kRsvHdQRvg1ETYzuYC++WcTLainD+cd6VgehxH9r6TP8vMdpjTeduIkHBEJTljV3H/XvcT6UHG/Q4rWu/JH9w3Iw/4suzkVKE07TPNV6UBylxV0nle07Qnht2Uez0x6rDIVl45TBOSh5HU5JpCx2Czyien0zcUXAlFlDW+YZ0H7C+ZniiKtRqv0Nyzde5WjuQmxoZtuEEr+XI5TWl/xIudbtqJ+TtrFXkq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:15:40.0892 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e611e2b6-8bfb-4c3d-00e9-08df544b0b74
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MN1PEPF000793FE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4230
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the second RFC series for the SR-IOV PF host path in amdgpu.  It
follows the first 34-patch RFC that covered PF host wiring through manual
world switch and VF guard limits.

These sixty-nine patches harden the 1VF PF host path after that baseline:
lifecycle and power policy, critical-region / IP discovery guest data,
scheduler workqueue and logging cleanups, VF framebuffer reservation,
PF debugfs knobs, LSDMA-backed VF FB clear, and whole-GPU reset / VF FLR
framework with matching debugfs.

Sixty-nine patches are attached.


Scope
-----

  - Move remaining software setup into sw_init / early_fini cleanup
  - Drop PF GFXOFF, reject host suspend, and related PF policy
  - Critical-region V2 negotiation and VF IP discovery harvest / cache
  - Scheduler workqueue split, world-switch / event logging, FB / IOVM
  - PF debugfs directory and runtime knobs (timeouts, bp_mode, ffbm, ...)
  - LSDMA 8.0 VF FB clear and HDP_DCC guest copy
  - Whole-GPU reset (WGR) and VF FLR frameworks plus debugfs switches


Patch list
----------

 0001 drm/amd/sriov: move software setup from hw_init into sw_init
 0002 drm/amd/sriov: free adev->sriov via early_fini on failed init
 0003 drm/amd/sriov: drop PF GFXOFF and reject host suspend
 0004 drm/amd/sriov: share the per-VF world-switch walk
 0005 drm/amd/sriov: add GFX 13.0.1 critical-region caps
 0006 drm/amd/sriov: negotiate GPU critical region V2
 0007 drm/amd/sriov: skip guest VBIOS VRAM_USAGE patch when out of range
 0008 drm/amd/sriov: cache the VF IP discovery copy
 0009 drm/amd/sriov: read V2 IP discovery harvest data
 0010 drm/amd/sriov: wait for VF users before module exit
 0011 drm/amd/sriov: ignore clear_vf_fw error
 0012 drm/amd/sriov: correct VPE idle work
 0013 drm/amd/sriov: drop the PF PCI atomic request enable
 0014 drm/amd/sriov: document scheduler workqueues
 0015 drm/amd/sriov: split scheduler workqueues
 0016 drm/amd/sriov: skip MES unmap when the PF is not running
 0017 drm/amd/sriov: log world-switch commands with dev_dbg
 0018 drm/amd/sriov: log scheduler events with dev_dbg
 0019 drm/amd/sriov: drop ineffective VF RCC_CONFIG_MEMSIZE programming
 0020 drm/amd/sriov: set vf fb with iovm
 0021 drm/amd/sriov: reserve the VF framebuffer with pf_fb_size
 0022 drm/amd/sriov: move PF host parameter parsing into sriov
 0023 drm/amd/sriov: add GFX 13.0.1 clock gating update
 0024 drm/amd/sriov: gate GFX before the first PF context init
 0025 drm/amd/sriov: print world-switch failures with classified errors
 0026 drm/amd/sriov: skip KIQ TLB flush on the SR-IOV PF
 0027 drm/amd/sriov: load DFC firmware on SR-IOV PF for psp 15.0.3
 0028 drm/amdgpu: fix SDMA instance mapping in IP discovery
 0029 drm/amd/sriov: split mailbox valid and ack interrupt handling
 0030 drm/amd/sriov: add the PF debugfs directory
 0031 drm/amd/sriov: add a mes_info_dump_enable debugfs file
 0032 drm/amd/sriov: add a disable_access_protection debugfs file
 0033 drm/amd/sriov: add a disable_psp_vf_gate debugfs file
 0034 drm/amd/sriov: add a force_switch_vf_idx debugfs file
 0035 drm/amd/sriov: add a cmd_timeout debugfs file
 0036 drm/amd/sriov: add a full_access_timeout_ms debugfs file
 0037 drm/amd/sriov: add a bp_mode debugfs file
 0038 drm/amd/sriov: add a bp_go debugfs file
 0039 drm/amd/sriov: add a bp_info debugfs file
 0040 drm/amd/sriov: add an ffbm debugfs file
 0041 drm/amd/sriov: add LSDMA 8.0 IP block
 0042 drm/amd/sriov: cap CPU fallback for VF FB clear after LSDMA failure
 0043 drm/amd/sriov: copy PF HDP_DCC_CNTL into the VF guest copy
 0044 drm/amd/sriov: document whole-GPU reset and VF FLR
 0045 drm/amdgpu: hook RLC autoload wait on GFX 13.0.1
 0046 drm/amd/sriov: enable VF FLR on NBIF 7.10.0
 0047 drm/amd/sriov: read NBIF mailbox transmit state
 0048 drm/amd/sriov: use REG_SET_FIELD for NBIF strap bits
 0049 drm/amd/sriov: enable VF 10-bit tags after SR-IOV is up
 0050 drm/amd/sriov: add WGR reset host framework
 0051 drm/amd/sriov: add GPUIOV WGR suspend/resume
 0052 drm/amd/sriov: turn VF mailbox interrupts off after SR-IOV enable
 0053 drm/amd/sriov: add FFBM WGR suspend/resume
 0054 drm/amd/sriov: add scheduler WGR quiesce and reset entry
 0055 drm/amd/sriov: add mailbox WGR notify and restore
 0056 drm/amd/sriov: add VFMGR WGR access and PCI restore
 0057 drm/amd/sriov: account WGR in the VF guard
 0058 drm/amd/sriov: allow PF reset-on-init
 0059 drm/amd/sriov: add GFX 13.0.1 CP_INT save and restore
 0060 drm/amd/sriov: add VF FLR reset framework
 0061 drm/amd/sriov: add scheduler VF FLR prepare and post
 0062 drm/amd/sriov: add mailbox VF FLR notify and completion
 0063 drm/amd/sriov: add VFMGR VF FLR prepare and post
 0064 drm/amd/sriov: account VF FLR in the VF guard
 0065 drm/amd/sriov: add a force_reset debugfs switch
 0066 drm/amd/sriov: add an flr debugfs file
 0067 drm/amd/sriov: add a hang_debug debugfs file
 0068 drm/amd/sriov: add a guard debugfs file
 0069 drm/amd/sriov: add an fw_load_errors debugfs file

Thanks,
Emily Deng


Emily Deng (69):
  drm/amd/sriov: move software setup from hw_init into sw_init
  drm/amd/sriov: free adev->sriov via early_fini on failed init
  drm/amd/sriov: drop PF GFXOFF and reject host suspend
  drm/amd/sriov: share the per-VF world-switch walk
  drm/amd/sriov: add GFX 13.0.1 critical-region caps
  drm/amd/sriov: negotiate GPU critical region V2
  drm/amd/sriov: skip guest VBIOS VRAM_USAGE patch when out of range
  drm/amd/sriov: cache the VF IP discovery copy
  drm/amd/sriov: read V2 IP discovery harvest data
  drm/amd/sriov: wait for VF users before module exit
  drm/amd/sriov: ignore clear_vf_fw error
  drm/amd/sriov: correct VPE idle work
  drm/amd/sriov: drop the PF PCI atomic request enable
  drm/amd/sriov: document scheduler workqueues
  drm/amd/sriov: split scheduler workqueues
  drm/amd/sriov: skip MES unmap when the PF is not running
  drm/amd/sriov: log world-switch commands with dev_dbg
  drm/amd/sriov: log scheduler events with dev_dbg
  drm/amd/sriov: drop ineffective VF RCC_CONFIG_MEMSIZE programming
  drm/amd/sriov: set vf fb with iovm
  drm/amd/sriov: reserve the VF framebuffer with pf_fb_size
  drm/amd/sriov: move PF host parameter parsing into sriov
  drm/amd/sriov: add GFX 13.0.1 clock gating update
  drm/amd/sriov: gate GFX before the first PF context init
  drm/amd/sriov: print world-switch failures with classified errors
  drm/amd/sriov: skip KIQ TLB flush on the SR-IOV PF
  drm/amd/sriov: load DFC firmware on SR-IOV PF for psp 15.0.3
  drm/amdgpu: fix SDMA instance mapping in IP discovery
  drm/amd/sriov: split mailbox valid and ack interrupt handling
  drm/amd/sriov: add the PF debugfs directory
  drm/amd/sriov: add a mes_info_dump_enable debugfs file
  drm/amd/sriov: add a disable_access_protection debugfs file
  drm/amd/sriov: add a disable_psp_vf_gate debugfs file
  drm/amd/sriov: add a force_switch_vf_idx debugfs file
  drm/amd/sriov: add a cmd_timeout debugfs file
  drm/amd/sriov: add a full_access_timeout_ms debugfs file
  drm/amd/sriov: add a bp_mode debugfs file
  drm/amd/sriov: add a bp_go debugfs file
  drm/amd/sriov: add a bp_info debugfs file
  drm/amd/sriov: add an ffbm debugfs file
  drm/amd/sriov: add LSDMA 8.0 IP block
  drm/amd/sriov: cap CPU fallback for VF FB clear after LSDMA failure
  drm/amd/sriov: copy PF HDP_DCC_CNTL into the VF guest copy
  drm/amd/sriov: document whole-GPU reset and VF FLR
  drm/amdgpu: hook RLC autoload wait on GFX 13.0.1
  drm/amd/sriov: enable VF FLR on NBIF 7.10.0
  drm/amd/sriov: read NBIF mailbox transmit state
  drm/amd/sriov: use REG_SET_FIELD for NBIF strap bits
  drm/amd/sriov: enable VF 10-bit tags after SR-IOV is up
  drm/amd/sriov: add WGR reset host framework
  drm/amd/sriov: add GPUIOV WGR suspend/resume
  drm/amd/sriov: turn VF mailbox interrupts off after SR-IOV enable
  drm/amd/sriov: add FFBM WGR suspend/resume
  drm/amd/sriov: add scheduler WGR quiesce and reset entry
  drm/amd/sriov: add mailbox WGR notify and restore
  drm/amd/sriov: add VFMGR WGR access and PCI restore
  drm/amd/sriov: account WGR in the VF guard
  drm/amd/sriov: allow PF reset-on-init
  drm/amd/sriov: add GFX 13.0.1 CP_INT save and restore
  drm/amd/sriov: add VF FLR reset framework
  drm/amd/sriov: add scheduler VF FLR prepare and post
  drm/amd/sriov: add mailbox VF FLR notify and completion
  drm/amd/sriov: add VFMGR VF FLR prepare and post
  drm/amd/sriov: account VF FLR in the VF guard
  drm/amd/sriov: add a force_reset debugfs switch
  drm/amd/sriov: add an flr debugfs file
  drm/amd/sriov: add a hang_debug debugfs file
  drm/amd/sriov: add a guard debugfs file
  drm/amd/sriov: add an fw_load_errors debugfs file

 Documentation/gpu/amdgpu/index.rst            |   1 +
 Documentation/gpu/amdgpu/sriov-reset.rst      | 246 ++++++
 Documentation/gpu/amdgpu/sriov-scheduler.rst  |  93 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu.h           |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c   |   2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    |  33 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 126 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c       |  15 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h       |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c        |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.c     |  52 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_lsdma.h     |  24 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c       |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c       |  61 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h       |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h     |  16 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_rlc.h       |   1 +
 .../gpu/drm/amd/amdgpu/amdgpu_sriov_host.h    |   6 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |   5 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c     |  19 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h     |  11 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 103 ---
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h      |   2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_vpe.c       |   8 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c        |  33 +-
 drivers/gpu/drm/amd/amdgpu/gmc_v13_0.c        |   9 +-
 drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.c       | 205 ++++-
 drivers/gpu/drm/amd/amdgpu/lsdma_v8_0.h       |   4 +
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c        |  14 +-
 drivers/gpu/drm/amd/amdgpu/psp_gfx_if.h       |   1 +
 drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c      |  12 +
 drivers/gpu/drm/amd/amdgpu/sdma_v8_0.c        |   7 +
 drivers/gpu/drm/amd/include/amd_shared.h      |   2 +
 .../include/asic_reg/hdp/hdp_8_0_1_offset.h   |   2 +
 .../asic_reg/lsdma/lsdma_8_0_1_sh_mask.h      |   2 +
 drivers/gpu/drm/amd/sriov/Makefile            |   2 +
 drivers/gpu/drm/amd/sriov/sriov.c             | 423 ++++++++--
 drivers/gpu/drm/amd/sriov/sriov.h             |  77 +-
 drivers/gpu/drm/amd/sriov/sriov_debugfs.c     | 706 ++++++++++++++++
 drivers/gpu/drm/amd/sriov/sriov_ffbm.c        |  84 +-
 drivers/gpu/drm/amd/sriov/sriov_ffbm.h        |   3 +
 drivers/gpu/drm/amd/sriov/sriov_gfx_v13_0.c   |  25 +
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.c      | 328 ++++++--
 drivers/gpu/drm/amd/sriov/sriov_gpuiov.h      |   1 +
 drivers/gpu/drm/amd/sriov/sriov_guard.c       |  93 ++-
 drivers/gpu/drm/amd/sriov/sriov_guard.h       |  11 +
 drivers/gpu/drm/amd/sriov/sriov_hwsm.c        |  11 +-
 drivers/gpu/drm/amd/sriov/sriov_iovm.c        |  13 +-
 drivers/gpu/drm/amd/sriov/sriov_iovm.h        |   5 +-
 .../gpu/drm/amd/sriov/sriov_ip_discovery.c    | 139 +++-
 .../gpu/drm/amd/sriov/sriov_ip_discovery.h    |   2 +
 drivers/gpu/drm/amd/sriov/sriov_mailbox.c     | 505 +++++++++--
 drivers/gpu/drm/amd/sriov/sriov_mailbox.h     |  24 +-
 drivers/gpu/drm/amd/sriov/sriov_nbif_v7_10.c  |  93 ++-
 drivers/gpu/drm/amd/sriov/sriov_psp_15_0_3.c  |  38 +-
 drivers/gpu/drm/amd/sriov/sriov_reset.c       | 318 +++++++
 drivers/gpu/drm/amd/sriov/sriov_reset.h       |  73 ++
 drivers/gpu/drm/amd/sriov/sriov_sched.c       | 418 +++++++++-
 drivers/gpu/drm/amd/sriov/sriov_sched_event.c | 428 +++++++---
 drivers/gpu/drm/amd/sriov/sriov_sched_event.h |  13 +-
 .../amd/sriov/sriov_sched_event_dispatch.c    |  15 +
 .../amd/sriov/sriov_sched_event_handlers.c    |  78 ++
 .../amd/sriov/sriov_sched_event_handlers.h    |   6 +
 .../gpu/drm/amd/sriov/sriov_sched_switch.c    | 134 +--
 .../gpu/drm/amd/sriov/sriov_sched_switch.h    |   1 +
 .../gpu/drm/amd/sriov/sriov_sched_ws_manual.c |  92 +-
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.c       | 783 ++++++++++++++++--
 drivers/gpu/drm/amd/sriov/sriov_vfmgr.h       |  25 +
 68 files changed, 5322 insertions(+), 771 deletions(-)
 create mode 100644 Documentation/gpu/amdgpu/sriov-reset.rst
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_debugfs.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_reset.c
 create mode 100644 drivers/gpu/drm/amd/sriov/sriov_reset.h

-- 
2.34.1

