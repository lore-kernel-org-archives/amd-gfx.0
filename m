Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A03606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3tQdN/6y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A78C51122B5;
	Tue, 15 Dec 2026 21:16:13 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012061.outbound.protection.outlook.com
 [40.93.195.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A1761122B5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:16:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OX/kHCf/cgymkRwma1LxHKGfn2Caf1ntpQjQpbMysr2MLIn41afseMv+l2x8PQKhTNEZAESqdVhIwgKDby0meQFRH/b8cgW5rip8RYAU0/7+D1yD/fCPMxf8zlRt4hiEFHwQzexS9UeuY4Fi1FfxBjfw+8ecGX4mdFWKhAePD2MGvvmaABZPlThiZd0WI3+30fL9w704qinBnn6tUtCmHEaPo2x4c0o2wGnOlor8pvZoz+gw6YbUJePjsPM3lWZK3dQl7265/n7MY4O+yyTFeiL4Ya9ZHCwX/rYfYzutmP++/5ltpftxYxd8TdE217uCbpu7v2b64PgQ997QHJ6eqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M8pqcngGH5JOR+34fQsKIFkwlqwy979v7wTeLEYkPF8=;
 b=q377lbT+XIXRppSYLTSjRS9wLnLQWuRXRcdlCryr6zde46cOHMjeupebUzxULfcIzpIljkzr9XqDlef/pz9+68d6LRVy8AjagnzWGDMdQWo/ovqMb0V08s1ESiAw+08AlbaLauRkrUbu/iuJbHUmiEWbbrw01LYPQtpVORA/wfNpuLx6fc5yASogne8iPWIsHSVS+kj9R0CUXiS3I/hhP9fgpzhpRwkOk8EVsiQtrFyrIzRvFUCM0WkfEpDj+3mqJsIhmGXmsSjmrKRHHPYNV6/wTIWCoPjSc1wnB0lRXq2cWDntZmIpaEtvxQZPCEwUWuHK6oqmqLHNu5TahlAKMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M8pqcngGH5JOR+34fQsKIFkwlqwy979v7wTeLEYkPF8=;
 b=3tQdN/6y4D7U4Ezaq3FWPYLucp+vcp632lE0GlJwUc5by12oggNXgCiwxXDgFnY4avQUHyu0gzSRqnTiOwEX+4K6T7nLFaqBXwMSlY62LVx9QLZLaTmPv/2ifeKOSVAYkVL/Up0lR3nN/LrgJ9n+BXsMr3ENKQOU21MOtMMBLDk=
Received: from CH2PR19CA0028.namprd19.prod.outlook.com (2603:10b6:610:4d::38)
 by CYXPR12MB9279.namprd12.prod.outlook.com (2603:10b6:930:d5::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 21:15:39 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:4d:cafe::8) by CH2PR19CA0028.outlook.office365.com
 (2603:10b6:610:4d::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 21:15:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:15:39 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:15:35 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v8 6/9] drm/amdgpu: add NVE v0.5 IP block
Date: Tue, 15 Dec 2026 16:14:54 -0500
Message-ID: <20261215211456.2959135-4-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-271321@kernel.org>
References: <20261215184936.2742365-1-ruijing.dong@amd.com>
 <20261215184936.2742365-7-ruijing.dong@amd.com>
 <sashiko-outbox-271321@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|CYXPR12MB9279:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f00f323-6a16-473e-f2ab-08df5af091c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: EJHlr7KfU6My74IXw/n0NYRX/mwIJF8JlX1cbSi7tkhpmkq47KOkwxyQ2iBfJYacDdAa/eHGbVAvKNTbBnpYi6hjZZuDz1XQlQ55VRWf8jN3eG3/KCCURFAThXMomZN55SeB0LDa4gqckzNUl86dTAxeUAi19RK1YT2ZmMJXgX8wLnE4D08ay22iIsl2lp+KztPPml1VfkKMQEWl19uHZboM0itsQOPny+W02MzKTUW0Ztc9lNtcV80JcglhCwo0JhYq1geofeHgXhyhMR6lyCExKvbHZo4p2k5gBK7Cl8FVJU60QbBiHSeJAzCzcOMaWNFJOIIkg/FEcjScpoH5evI5qxymR8gfThRK2m55zJSqCKUSYP0adp0044IqgxhhAcxQDXh2FZKeGG6RwD+/7p0P4fuXhZ2YtBdsJLins2A+ZI9YHi6tK2+ME52ffS+SXNyIPpXxmTsfGt23s2naEV7q+fmuSuYs7bxeclI2PU5lXh5E1v5TqKGdA1AvWpycD8UJ2r889VSRLB+KAWAo01yv3cby/z3tDdRKZ0N9HixvVV4KtXuet+0wzhJHgWGkOxv102gr9jgcjOqW2DaDOGLfiO+CaFSK3VlpwCkNPQvl9/VCoi8CB0uNIje5dcYk6tfeeNgY3aM3pHNfUlSQLdsbu9KJYvpat+HUa5Y3sedLjGZ+GTxyw2kuU+sZxCVcrSxBa+kmvkSK9B1hW1Zoew==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lSoUtImlHvjSKYuzg5iRTZ17jjpSYhPklC4fO2wkTJE7KCvwGiANVtutQITBOSSQps2EcU1+nGHkdZ3jkRU8+E8ILYUCMxdYiIc/ZIoQSV27ffyfLuLHhQ87Ia1WuX2ziodVZspT8oH7dqVdDlant6WyW15tbrJDYs0mNiapMMjYK3M5ZrCuHr/BNrTBoDVJuF/cwUfUJ6e8ZQEktIaZqi63vlJbzKerHQsQ1GEkuxnDpqvCSI5ORndEGzarJcNArEP74BxTUBv7Z2tDZrfLtqpwwka/sUW861qcRcOugfAZbLIduDA1kGYlLWNzdnsdN1/YoIMDOL9ULI16trNEPJPmVJImFPBJ9EbOBQkjuL+IAn9IZVgApzOkpAmtNzuL7Yn5lPEhdHg+nQpwMMwHPuQQDBIgE7Beju1r5Kc4bjxBTkKdPf3C2Ij7nc26TiwB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:15:39.3412 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f00f323-6a16-473e-f2ab-08df5af091c5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9279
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

On Tue, 15 Dec 2026 19:16:33 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 18 potential
> issues to consider:
> - [Medium] drm/amdgpu: missing NVE in
>   amdgpu_device_ip_reinit_late_sriov()

SR-IOV VF is not part of this series. Leaving it as is.

> - [Medium] drm/amdgpu: double-free and WB slot 0 corruption in
>   nve_v0_5_sw_init()

The double free is in amdgpu_ring_init(): its ring BO error path frees
ring_backup without clearing the pointer, and its fix is on the list as
a separate patch,
"drm/amdgpu: clear ring backup pointer on init failure". The WB case is
in common code too: when amdgpu_wb_get() fails at probe,
amdgpu_ring_fini() frees offsets that amdgpu_ring_init() never got, for
any ring, and a separate fix for that is in progress. The ucode entry is
not used after a failed sw_init(), as for amdgpu_vcn_sw_fini().

> - [Medium] drm/amdgpu: nve_v0_5_cold_init() wipes peer ring after ungate
>   failure

Answered on v4: valid, but only after a failed power-on, which is
already an error path; on the normal path no ring is written while
nve_v0_5_cold_init() runs. That queue's job then times out, and the
reset rebuilds the queue, or the whole instance if the queue reset
fails. VCN has the same window.

> - [Medium] drm/amdgpu: psp.mutex in nve_psp_post_load() risks dma_fence
>   deadlock

This will need some PSP fixes altogether.

> - [Medium] drm/amdgpu: NVE reset races and reset_mutex deadlock on
>   PCI/debugfs

Answered on v4: not NVE specific. amdgpu_job_timedout() runs every
per-queue reset without reset_domain->sem, and amdgpu_vcn_ring_reset()
stops, tests and restarts the rings of a VCN instance the same way;
vcn_v4_0_resume() does not take the VCN reset lock either. The added
self-deadlock needs a resume of NVE, as in PCI error recovery, during
the queue validation of an NVE timeout reset. Leaving it as is.

> - [Medium] drm/amdgpu: nve_v0_5_stop() runs unclocked MMIO and cmds
>   after power-on fail

Answered on v4 and v5: on NVE 0.5.0 this cannot fail in this series,
because its slice control is not part of it. On NVE 0.5.1 the base slice
is on whenever subsys_up is set; the SYS_STATUS1 read, the queue removal
and the SSS log disable need only that slice. The power-on failure is
logged where it happens.

> - [Medium] drm/amdgpu: in-flight job and doorbell races in
>   nve_v0_5_hw_fini() teardown

Not NVE specific: amdgpu_device_fini_hw() force-completes the fences and
then calls the IP hw_fini without stopping the scheduler, so a job that
passed the sched.ready check can still reach begin_use() and the
doorbell of any ring IP. VCN is wider: vcn_v4_0_hw_fini() keeps
sched.ready, and vcn_v4_0_unified_ring_set_wptr() writes the doorbell
with no state check. The NVE idle gate checks submit_cnt[] after it
marks NVE gated, and a late idle work sees vinst->gated and returns.
Leaving it as is.

> - [Low] drm/amdgpu: data race on ring wptr/wptr_old in
>   nve_v0_5_init_ring_ctx()

Answered on v4: only ring->wptr_old is written before begin_use(), and
no NVE path reads it; amdgpu_ring_undo() is used only on KIQ and MES
rings. Every other ring access starts after begin_use() returns.

> - [Low] drm/amdgpu: missing firmware size bounds check in
>   amdgpu_nve_early_init()

Answered on v4 for patch 4: the NVE firmware is parsed like the other IP
blocks. amdgpu_ucode_validate() only checks size_bytes, and VPE reads
its larger header the same way.

> - [Low] drm/amdgpu: coarse 1-2 ms polling sleeps in NVE firmware wait
>   helpers

Right, each wait sleeps at least 1 ms. A full wake sends a few commands,
once after each idle gate, and vcn_v4_0_start() polls with mdelay(10).
The 2 s case is a command timeout, which is already an error path.
Leaving it as is.

> - [Low] drm/amdgpu: nve_add_cmd_header() leaves stale union bytes in
>   reused cmd slots

The context BO is cleared at each cold start, so a slot holds bytes of
an earlier command only after the command queue wraps, and only past the
fields of the new command. Each command sets every field of its own
type. Leaving it as is.

> - [Low] drm/amdgpu: nve_v0_5_resume() leaves sched.ready true on
>   cold_init() failure

Right, but nve_v0_5_cold_init() fails here only when drm_dev_enter()
fails, so the device is already gone. vcn_v4_0_resume() also returns
before hw_init() when amdgpu_vcn_resume() fails. Leaving it as is.

> - [Low] drm/amdgpu: missing U32_MAX disconnect guard in
>   nve_check_cmdq_errors()

Right, an all-ones read decodes as firmware errors here. It needs a
surprise removal during a scheduler command: nve_v0_5_stop() reads
SYS_STATUS1 first, where all ones sets the fatal error bit, and then
sends no command. Leaving it as is.

> - [Low] drm/amdgpu: DSS session leak on DESTROY fail in
>   nve_v0_5_dss_ring_test_ib()

Right, but only when the DESTROY message cannot be allocated or
submitted after the CREATE completed, an -ENOMEM case, and the IB test
then fails. amdgpu_vcn_dec_ring_test_ib() also builds the destroy
message only after the create message is sent. Leaving it as is.

> - [Low] drm/amdgpu: uncached VRAM reads and mutex MMIO RMW per NVE ring
>   commit

Correct, each commit reads these two fields and does one register
read-modify-write. The scheduler fills them in at each ADD_QUEUE, which
runs again after every wake and reset, so the doorbell reads them there
and keeps no copy. The cost is small next to the job of each commit.
Leaving it as is.

> - [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
>   vinst->queues_up

Answered on v4: valid but narrow. It needs NVE 0.5.0 (its SMU and PSP
support follows this series), an IB test from debugfs and a queue reset
that has just failed. At worst that test IB times out, and
amdgpu_ib_ring_tests() marks the ring not ready, as for any ring that
fails a debugfs IB test.

> - [Low] drm/amdgpu: missing little-endian conversions in NVE v0.5 DMA
>   structs

Answered on v5: the structures shared with the NVE firmware are
host-endian, as answered for the firmware log on v4. Most VCN fw_shared
fields (sq.queue_mode, rb_setup) are host-endian too.

> - [Low] drm/amdgpu: duplicate SOC15_IH_CLIENTID_NVE alias instead of SOC
>   v2.1 ID

Both names have the value 0x0c, so the registered client ID is the same.
soc15_ih_clientid_name[] is read only by the gmc_v9_0 and gmc_v10_0
fault handlers. Leaving it as is.

Thanks,
Ruijing
