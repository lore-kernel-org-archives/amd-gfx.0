Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DBB606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TzyhoSw4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FD0E10F290;
	Sun, 13 Dec 2026 21:44:05 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012050.outbound.protection.outlook.com [52.101.48.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B992810F28F
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 21:43:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WL2448xAOl/eggdMB1kotvX0t/Mzmyrbic4DfjNm+TL3HeV0QSDY/H61/m1wzjtkb4gdX0yY1S6ZfkBMitX5Gv0P+5laM0dDgVggbDQ5Z7QQXxMrkYpqox/XaU7oZlnKFUWwao0rUbI3N4Kq+28pt/nyEDM2ryklmXJiv0gBG0t74Q5Yq6toEFLX7qzZnmVUGowW7NvrCjSe5GFPKwSqYtprUHrc2gVupk83PeOQAEicr5OUFu1oN0SBdRWyQ0OKw1N003dlPoD6Pb5joxEQ7xTMZVDc8p5s/nVFExcMkX9rC+jvVtWtQOhGfMDDTNyRCfQlndGiMj92rvqRoJIuEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ixLGXd0iy1YC6g69i9jIoJRSo0i9q5rWabR60URhfY8=;
 b=H/lIjISOY0dqAkkZvz0Ay3e8WYx5Ur2Mj++gRcpTJaMiH2AxZUsT3d9WJYmcXmqgp9KHO7HnW8aIpKNSEPos1TaZZglmZwY6ZsEvUtdcSZq7zRcM+fn/9iNnIguk33qDvbB4bi+NMqRRToLaNpg8pnSuUUD4+youMy/LaiEtJK3ROn4DB9tzSTa/rVL3O8b/sBZi1qYqBPmswDo+zo9XyFQ03T0lbnPNIBWZOiLNnNt0DqkwD877i2i0XU8nTHyXAf3/++Rol5Wtx7dOhLcwct9HTDf4RyEhscVyfWOUL2LLjbHK6ss9i4PrkyZDj1ufjoV0pQ3juYxmn2TsuD7gzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ixLGXd0iy1YC6g69i9jIoJRSo0i9q5rWabR60URhfY8=;
 b=TzyhoSw4Y/1sovHTnN5XvN80GJ/2mDIXDqF9H0URMG9YfI9a6/8BGg7W2Q1qs9HigkrZlPIDxB6m7uhsAP0fwE2qf5uF+50Xfagke5bgaRfLD5w/sMPvUmYvRDP08ciRmvf7174TBoOi1LckmW72nEOf8pPIvrzhAm6d5j+asPs=
Received: from MW4PR03CA0166.namprd03.prod.outlook.com (2603:10b6:303:8d::21)
 by PH7PR12MB5595.namprd12.prod.outlook.com (2603:10b6:510:135::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 21:43:54 +0000
Received: from MWH0EPF000DD30A.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::3b) by MW4PR03CA0166.outlook.office365.com
 (2603:10b6:303:8d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 21:43:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MWH0EPF000DD30A.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 21:43:54 +0000
Received: from ruijing-dev0.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 13 Dec
 2026 15:43:51 -0600
From: Ruijing Dong <ruijing.dong@amd.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <amd-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v5 6/9] drm/amdgpu: add NVE v0.5 IP block
Date: Sun, 13 Dec 2026 16:43:35 -0500
Message-ID: <20261213214338.67562-4-ruijing.dong@amd.com>
X-Mailer: git-send-email 2.55.0.193.g27ea71069a
In-Reply-To: <sashiko-outbox-267235@kernel.org>
References: <20261213202243.2872267-1-ruijing.dong@amd.com>
 <20261213202243.2872267-7-ruijing.dong@amd.com>
 <sashiko-outbox-267235@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD30A:EE_|PH7PR12MB5595:EE_
X-MS-Office365-Filtering-Correlation-Id: cd09af7b-6ce8-4cc9-5416-08df59622f32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|376014|23010399003|1800799024|11063799006|5023799004|4143699003|56012099006|18002099003|22082099003|6133799003|3023799007|10067099003|261022105027099003|261022075727099003|261022115727099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: oVuNMKD3q2onwhulbPP36m57hf+CEoGeu1w6h/mWXcwj52sOEBDusz8J2DdlUi7DFOOQzpK619YqJK7S+18cp7fksBbgC69fSP2pJyPmNt7NI5LxwO2O5VCuC6a2hmfr2qodsNpvoI9dq0R6xMcd+63SVYG+dS2y5Ld8DPmXGvoNl5HAsm+q8cLalJ4mvDJE5RQUvcgRBtT04nMQBKBoiBT+xoaO0QwKqW1t0vrAb51We4k2+mZAlmsT+u8Sn/ufq4srQC/XhnLrKF2SLNcXg7ptF9dSrGZkpxsDPIgq6JJNyxHT268OwkKSkhVyh+XG3FfW9ujkIL4G5+7A/jZfuVJTQj5KlIT83lwreINWJ60tikr6TBEzm1lcK7f2kgG1uSEHScFQwrYwX3HzFSyCiESjCRhoNblMT+LJS2Z7CgknDKX3wQ1rlVxj+4h8YdGyN3WK3bAAXt/KyaZjUYdrNZU5BGr9140bBkDZQFfQsCtV3RXqK361vccesHmCPn90AMYO9v1xfKIes5qmNiCtY2oaGIi8ttBuYS2R8IpsMPkELqJsorcPoosc6PRQrFH18ry34JUQoWk42xaXsIClMqUp7BFZY/UYIeGldaVbcEnvpw1IKEPeDyJ4BqcYksQLLfQ+nf1sTUqrCbbG5nQlNwVivChkXKubv4GeKN1SP+dxJbCHUdkApr7veytNgMOopUlPhSlUZzCZQ5dSa3JXdw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(376014)(23010399003)(1800799024)(11063799006)(5023799004)(4143699003)(56012099006)(18002099003)(22082099003)(6133799003)(3023799007)(10067099003)(261022105027099003)(261022075727099003)(261022115727099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LvEkKRyjbqEuI2DD+60izoogoi4C/7LbsUbtBA0XWSJYTZ5fKS483hUXn/9DCJacr8lFzGGi4WQ8vurJyAhYgtSk0CzmvfK5VueTaovD7ZAVt7/l7gK9yl6R8UtW4Rwu4Dw+3/tkiWwTISboGBeIcGOL1XyAjdHzPo1TI+PWb/cLn/t1wmhtfaBlOAc3uMs5VGMy0vr9E4RjQ12DdH03RwSbM9k/j/R8odf1+y7X1JW65zUyd+F5jxrr413SnwwiOu+Mfm7jx+DbZ1gNVbJ8tg/ARRVIOCRakZ4YAXdH7TFLoI+a5GlaU5uQPHcpsyn5/VEfagzUBR/3lpP9Mkh0m16LnypZqo4tgK0H2gtHromclXyO/x0E4EeJKwEVvfXQlVePZpZAbPNL8x47fOQq0Xo4qIa7n/9ABw418gH46y2QfXx/fjsPNTyt7z7smf49
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 21:43:54.2043 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd09af7b-6ce8-4cc9-5416-08df59622f32
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000DD30A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5595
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 20:43:49 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] drm/amdgpu: sleep in atomic context in nve_v0_5_ring_doorbell()

Answered on v4: SR-IOV VF is not part of this series.

> - [Medium] drm/amdgpu: nve_v0_5_full_gate() runs stop with released
>   slices off

Answered on v4: queue removal only updates the scheduler's own state, so
it does not need the released slice. Only the log disable does, and it
is sent only when the nvefw_log debug parameter is set. If its wait
times out, the other stop commands are skipped, but the instance is then
set offline and powered off, so the next wake starts cold.

> - [Medium] drm/amdgpu: nve_v0_5_stop_all() ignores slice power-on
>   failure

On the return value: the failure is logged where it happens. The return
value only goes to hw_fini(), whose caller only logs it with dev_dbg(),
and suspend ignores a stop error on purpose, so that it does not fail a
suspend or a GPU reset.

> - [Medium] drm/amdgpu: nve_v0_5_stop_all() ignores slice power-on
>   failure before stop

Answered on v4: on NVE 0.5.0 this cannot fail in this series, because
its slice control is not part of it. On NVE 0.5.1 the base slice is on
whenever subsys_up is set, so a failure only leaves a released DEC/ENC
slice off, the full_gate case above.

> - [Medium] drm/amdgpu: double-free and WB slot 0 corruption on ring init
>   fail in nve_v0_5_sw_init()

Answered on v4: the double free is in amdgpu_ring_init(). Its ring BO
error path frees ring_backup without clearing the pointer, so any later
amdgpu_ring_fini() of that ring frees it again. Its fix is on the list
as a separate patch,
"drm/amdgpu: clear ring backup pointer on init failure". The WB case
needs amdgpu_wb_get() to fail at probe, and amdgpu_ring_fini() frees the
offsets the same way for any ring. The ucode entry is not used after a
failed sw_init(), as for amdgpu_vcn_sw_fini().

> - [Medium] drm/amdgpu: NVE resets race with direct IB tests and PCI
>   error recovery

Answered on v4: not NVE specific. amdgpu_job_timedout() runs every
per-queue reset without reset_domain->sem, and amdgpu_vcn_ring_reset()
stops, tests and restarts the rings of a VCN instance the same way.
vcn_v4_0_resume() and vcn_v5_0_0_resume() do not take the VCN reset lock
either. A ring that failed its boot IB test keeps sched.ready false
after the restart, so amdgpu_ib_schedule() rejects its jobs.

> - [Medium] drm/amdgpu: missing HDP read invalidation before doorbell
>   read in nve_v0_5_ring_doorbell()

Right, v4 did not add the HDP invalidate for these two fields, which the
scheduler fills in at ADD_QUEUE. There is no effect on the parts with
NVE, where amdgpu_device_invalidate_hdp() does nothing. Leaving it as
is.

> - [Medium] drm/amdgpu: nve_v0_5_cold_init() races with peer ring emit
>   after ungate failure

Answered on v4: valid, but only after a failed power-on, which is
already an error path; on the normal path no ring is written while
nve_v0_5_cold_init() runs. The damage stays in that queue's ring, and
the timeout reset rebuilds it. VCN has the same window.

> - [Low] drm/amdgpu: missing little-endian conversions in NVE DMA
>   firmware structures

The structures shared with the NVE firmware are host-endian, as answered
for the firmware log on v4. Most VCN fw_shared fields (sq.queue_mode,
rb_setup) are host-endian too. The v5 change only made the encode and
VPP IB tests use cpu_to_le32() like the decode test, which already did.

> - [Low] drm/amdgpu: nve_v0_5_set_pg_state_clk_only() skips checking
>   vinst->queues_up

Answered on v4: valid but narrow. It needs NVE 0.5.0 (its SMU and PSP
support follows this series), an IB test from debugfs and a queue reset
that has just failed. At worst that test IB times out, and the instance
reset then adds all queues.

> - [Low] drm/amdgpu: nve_v0_5_start_boot_sequence() keeps polling after
>   -ETIMEDOUT

Answered on v4: valid, fault path only. It needs a hung scheduler at
boot, resume or reset; each further sub-system then adds one more
command timeout before the same abort.

> - [Low] drm/amdgpu: data race on ring wptr/wptr_old in
>   nve_v0_5_init_ring_ctx()

Answered on v4: only ring->wptr_old is written before begin_use(), and
no NVE path reads it. Every other ring access starts after begin_use()
returns.

Thanks,
Ruijing
