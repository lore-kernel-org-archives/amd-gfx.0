Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9541606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VFVLyLUA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64F8D1123E1;
	Wed, 16 Dec 2026 00:19:06 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011059.outbound.protection.outlook.com [52.101.57.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EAE91123E1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:18:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r5nJW1lRwS6UzZk2CI/W5bOHHgJjwtEukegaU2ixb2TlbhQjhkWkjhMWLWJPDIKaeVU1jEsXryEb9nTxk/ldur+r1iJXjjruN5P3vqjEU6C9ISTbqRjQtA9K43DGlPDpIr/wRXsyGosiUXUDEbEQDeSNCvBLzKPifMQCbtl5IDm1/JYXDRnf6mOItQuWTdNF3aNAvI/6nCteclcD5piJxjON7aIS34uGv2QwkRovH1pgRpSdzVpjLI5a+iwqx8HObZcMG4UGq+JBf13xs0/SK6Qmzmbe8ajP85n073WR+LdrKAxLVxKbhq0z+ZxZmqDr6R5r+/CrmPuSFmtPWSvXSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gUxQL5Zq/EZd6dqed/VGHfvF1cjEfqYF2/dCejznhAs=;
 b=AheB7dLbW2TICvhK8/7841wr6idebkco2PMQY3CnASAJpGmhWeyto0OIY97gDrkB9FQLbJCo/YvhtbxPvAmdA4gF/r9QHAvBFthbg2Lr+yG3e3KCQxpEKK4/h/TgZGMgGDVhwB6BT7ojehhQ8gcQwmpEYZam9nSLwMf8Q4GLhshs7dblMtqFVb8+m5e3MukQpn7inbCgobRmM3EpPSfratalpCUd4vv5HWJKduil4PfCay7/bOxFJzJoJuIl0ffdNwPAtUEHPwoGCFCYFbF1601kyFc0gXeBBsVISWTygBTjwRKqv1xxBIyejIBAK7eMJbBABPE3bRcY3Z0AtVdbDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gUxQL5Zq/EZd6dqed/VGHfvF1cjEfqYF2/dCejznhAs=;
 b=VFVLyLUA9ZWvCr5D+EPs5SoAZ/3Vbb7tE/tflWtxYrEtcPM0MV7NSM1+W/S2ZzQKYzL8eg1etejZGOxaHSymM81e+zHw2Igjbb9Rb+E+9ocfbWAA7TfAwWmddLeKLTOm+Rg1b7u3dRHocx70vHfZNfjoxg4ZEr1q4KH6/HlQF3U=
Received: from BN9PR03CA0472.namprd03.prod.outlook.com (2603:10b6:408:139::27)
 by DM4PR12MB7768.namprd12.prod.outlook.com (2603:10b6:8:102::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 00:18:50 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:408:139:cafe::53) by BN9PR03CA0472.outlook.office365.com
 (2603:10b6:408:139::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 00:18:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 00:18:50 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 18:18:49 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v9 6/9] drm/amdgpu: add NVE v0.5 IP block
Date: Tue, 15 Dec 2026 19:18:36 -0500
Message-ID: <20261216001836.3240153-3-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271496@kernel.org>
References: <20261215212055.2966004-1-ruijing.dong@amd.com>
 <20261215212055.2966004-7-ruijing.dong@amd.com>
 <sashiko-outbox-271496@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|DM4PR12MB7768:EE_
X-MS-Office365-Filtering-Correlation-Id: ec10f9cf-8be5-4938-aedf-08df5b0a291e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|6133799003|5023799004|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: oK0AopwaTken78bkGg7M5k2/A6y0NSfsLZRhyuBSEg00DNxcLjD/OxkFMirMZDGda+S8WBQP+f97+o+gh/iNq3h0vmTmlhAScDE4+POGScl/1/tbkrXrbqDXixZWQeXKHT7nRARB/oMVBhN+RQ9t4MELWXtV6irqR0gnPpmpDM3xhcS/BZaNxB0Jx2VvOHPAvia5u5apPa4hAvMJxFUUceb1k3i4JLwmRFavvincuUcfZoxAxCMIdHrxathpXE+DMXq+edhlk50Ydtc1dQJn8Gu9IEuaaX3huSW0cL65wcQgSfiA+lnpijSeeQfqvNwOgRD3fD88snaEBC8glpDLsL/PiatdLq+xOGSqrPcLJYnVRPEK/H+OaJ6W7nN/MsSWkxerUvG0IciWO2MM9/jIZcijvSBpZQVSNHxDso97eQTRODwoND5Wai6M8wyCy5UVzxNBy8zQwQOoltKdDxs5xFr6UFPk1bgEkezx5r9piJZ6R5otcQKS841mAExQ7nsvzwrLKUEqzX27bYrxisKM2vZeSeTopn29uK7SxdrISB+eQE82XjteOWxf+4bI4V9G8zyQLHZmEYVsIOgN3L5iWIxEOTC1PYdKddJQxtde9jz1GSBxYPAqi3uDUo1myusMchyjdUm1liHtSWhS79Hxuj0AFhvYG7AJqMPLuNNjc7CipU9yrIzeSYLfj6AYZMznOJU+Ayz1ezoPQXP28tQ5EQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(5023799004)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: KfNijB7c223PkqTRcqMJacI0H5GXuP+xdBoDZDil7GrEI1asCrioy7X+fsXCWt20sjR7PFKzkQY9w80stW13tBfCCD8Ntwtqg4X2j4FEi5oiLbITpJx3LxxQe0vWX1W9cnI0geBZxwvQ7nyFXK8v3N1/oFYv5+mNDVuZ3i2sHx+b43fZg5YAmVZL8N9lhRI9tGLBtbYqM3qMS7cA2HGJ0Eg9tf/dW7bW/QzKCYkJ8AvBkH+XARNKGCK+XrbnVN8MHEG4A4ndy72uSZjH860yNLvguEuL82cugLqQd1kdeZVS/A3lDRsMxV9uinBvPW2f2thOwyzxbFZJ43J4/cxZMH8oUqHPqTmqBuxxH4KJSvSKSq9XaX9kttSxy6EwzvP/LHBCoUGuuZhDgHZQ6/bErcHkOg3TGFn2BQAHYbSzSHFGiTniaDMDce/eSt7M9cZJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:18:50.7156 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec10f9cf-8be5-4938-aedf-08df5b0a291e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7768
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 21:47:53 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 16 potential
> issues to consider:
> - [Medium] drm/amdgpu: in-flight job and doorbell races in
>   nve_v0_5_hw_fini() teardown

Right for the doorbell. Fixed in v10: nve_v0_5_full_gate() sets
cur_state to AMD_PG_STATE_GATE under doorbell_lock before the slice
power-off, and nve_v0_5_ring_doorbell() checks cur_state under that
lock, so a late doorbell does no register access. A job that passes the
sched.ready check while hw_fini() runs, and a hot unplug, can still
reach begin_use(); that will need some common teardown fixes altogether.

> - [Medium] drm/amdgpu: NVE reset races and reset_mutex deadlock with
>   PCI/debugfs

The self-deadlock is fixed in v10: nve_v0_5_resume() takes reset_mutex
around nve_v0_5_cold_init(), so a resume in PCI error recovery waits
until an NVE timeout reset ends, and cannot clear queues_up during its
queue validation. The other races need a debugfs IB test or a PCI error
recovery during an NVE timeout reset, and amdgpu_job_timedout() runs
every per-queue reset without reset_domain->sem. This will need some
common reset fixes altogether.

> - [Medium] drm/amdgpu: missing reset_mutex locking in nve_v0_5_resume()
>   and hw_init()

Right. Fixed in v10: nve_v0_5_hw_init() and nve_v0_5_resume() take
reset_mutex around nve_v0_5_start() and nve_v0_5_cold_init(), as the
wake path in amdgpu_nve_ring_begin_use() does, and both functions now
check it with lockdep_assert_held().

> - [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
>   deadlock

Answered on v8: this will need some PSP fixes altogether.

It is a rare case, not a practical one. It needs root to flash the VBIOS
through psp_vbflash, or to read the SPI ROM through debugfs, while an
NVE job powers the engine back on. The allocation under psp.mutex must
then go into reclaim and wait on that NVE fence. Flashing the VBIOS
while NVE runs jobs is not a reasonable use, even though nothing blocks
it.

> - [Low] drm/amdgpu: nve_v0_5_start_sss() ignores nve_wait_sss_logging()
>   return

Right. Fixed in v10: nve_v0_5_start_sss() returns the error from
nve_wait_sss_logging(), so nve_init_cmd_queue() does not run after an
-EIO or -ETIMEDOUT.

Thanks,
Ruijing
