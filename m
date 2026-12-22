Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F9E606A697
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 14:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F35PBxCo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A55A10EFF0;
	Tue, 22 Dec 2026 14:29:29 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010020.outbound.protection.outlook.com [52.101.85.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C94810EFF0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:29:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YRCrQjkyUQtPgkUq4/oreqNIIfl/eTuGr5UKXMulOiCJOTB/CZzJrAFEpUq1gaRqZ3X2yt2odeeuQMOiNxD5n0maTuX2tt866IlP3y/A58WoPzutMY15OQVrq10VtTYAotP5jhs3XZ/RLzIJ2ftsC1HHtjvMKJxTiSr+rG7JW3n5p6rc7yxvuOXpwgIqdUrMf4WBX+iup0ktMeuPF6arfvwq9FNtotXriibsPrwmosSXbtD0bj+v09ydkKpydJXkKPx6O5t5A4Z6L0Yf4AMPIUzdVR4kK4jtWxRQKNg0K+LUC7TNK4gqAHIYyCzk2yrPtJPit2NbWDsy752aFt40OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XHVfbQDzwX5uupIGYNtDKWMd1nzdi+HwyAtglgQ6608=;
 b=ybFpBomdcF5OyqohqgQ1RMWTMw/A7KD5GvX2uR28kPdUlV7D/iZTUARRIKaWeT8Z1fNsE6Q2ufwenDy0AVEHupTDW9KtqEOp20MPj7ILBT3FOpApvSFjKs3cs/Y78l+YCNm7GpR6CMxoJhns/UpXScwXSQzt1azAhPgDz3TpG/FlJ8czMWLBwyxA5QcSq+HM3UW0VATKJpvODqAIkkpmRzPSVWgDa8azLnbinSWmB7XAw/blr8Sb2XiNDDuzd/UCyA8Gi40KUqu+13S1Njvmwnm6ZrSnDNfWKYydmOZ6tX5A6skIdrxgxGWadPe8xEyyyJyV+69Gh/iT2sd2eC9wqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XHVfbQDzwX5uupIGYNtDKWMd1nzdi+HwyAtglgQ6608=;
 b=F35PBxCo6+TU51MAhWpNE97xG6f8Nh5adPkXN7/brzrcUVwOmnqvcp1rFm0PSaau3JI2XQ04r63hahk7MHXefEFVTEtwnpNY6yAGMe5fAA9mtzODCyVg1FPD51C7wbWLqqhy7RSVyAjTxdFaHZ7XTed9rUDI79kWtiHBh6sFEYs=
Received: from DS1PR03CA0028.namprd03.prod.outlook.com (2603:10b6:8:233::12)
 by CH1PPF946CC24FA.namprd12.prod.outlook.com (2603:10b6:61f:fc00::61c) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:29:16 +0000
Received: from DS4PEPF000001BE.namprd21.prod.outlook.com
 (2603:10b6:8:233:cafe::2b) by DS1PR03CA0028.outlook.office365.com
 (2603:10b6:8:233::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 14:29:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS4PEPF000001BE.mail.protection.outlook.com (10.167.23.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 14:29:16 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 08:29:15 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 06:29:15 -0800
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 22 Dec 2026 08:29:14 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Lijo Lazar
 <lijo.lazar@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v7 0/2] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Date: Tue, 22 Dec 2026 15:28:38 +0100
Message-ID: <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
References: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BE:EE_|CH1PPF946CC24FA:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e0b9907-6aaf-4da2-d90f-08df6037f533
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|23010399003|36860700016|18002099003|22082099003|261009223027099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261009221227099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 5Jbh6rOT1CyMpG1Y/6vdxTqYw1WpQ6b9SVCcnxkpNc3Au0kNhfcAVr3cToo5E2Vff3aVYxAnmeoijh7DfT5qfEQsqo4j0oVnA+gEb8YtjPvyQGfcP5o911DleYD9j5X3iEW73i3pGXXSBm0DZt3fYkb9ZIdKUCRO8g/t2khbbQebIh0y6AeM+nDsGpUevaLB1ecV7dCDrU9AbPRstONOag+XxV+e9+qm46vE1TPTlfwpDx+/3RDOxJBoIOY3Dso87EXKotiMQo1wJG4eq0wRz2AY67HWts6YPdgI22JS9jQoYvAdgRYfqYXfEBuYUbKspWDNm6d/InrnQaadvXVloe7+fm1zy3kP6JArVVeHzP6z/KDBv9GRbXT8jvoenR8SSMd+lAD+ae7yUFkfWDrIkyMWaWo3v6OFpnV3I25CRX1hBzTrUctPjBOdNRfLHWkTKmTRpGAxFu0l8VmXGN4OYQ5H8rpdyOipt7Dzte5mOgxV+piMXzV8UNDhyqLf2u5Pz3xWjMxotEwugNmCUsrMYUg9yIluwYCENqGqmu4yUjQwiUxll/0j4/DwXhdqhZs7aBqcO+fJarPYEOcgBcdAtaYHdU8bwSDP0j47x7cVEiUMYg2ZZ5WqhN48svKb3SbDR53xmMcrGhmag4oj49yO94fiPIhLKjwiASfJHCR8EcJ9FxYhgZJAYTf7XVe71do/IJxvgYYieODQwbcObxPMbQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(23010399003)(36860700016)(18002099003)(22082099003)(261009223027099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261009221227099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XrpFZSsJsaxnuo+5Tor/tXGA8l88D2IAOmpC3NUqmtlMrtMSxsCrG/dzqgZvsEDDZh9BqaiNhF41wTMELHd+3gBjtL0HtgaJb3UGVf3j9wUvcfMtYR72R3mw0UFMjo3ig8Wp2LAj8+ldTCKyKUoJJe6+aKiJHxkCVuQhj4nFS/yHCghczJRPXVpN4eWs/nMugnb1rxC7PpZpXf+P8IqxWReZc0bobRtv7pJI0HZweVr4+zqcxd8mK9JNtD1kYKz5OXQSL+C6drwtSt/nmuP94rbumDrbQbad6fqQ+VUA94rO/cNDAVJn7J6OvZKL4zkdO20Dl7elyz1bUBPVIfnN03xzS+Wi4Gzc3NMPsLiIhu62szeMX+vUL2zdmMCqj9fLcKREwmA4Uo79pBUl4UFUapJUd2GlAloZ5pYq9s2NW121yyL7yAmJd7Gusu32jdRo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:29:16.1340 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e0b9907-6aaf-4da2-d90f-08df6037f533
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001BE.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF946CC24FA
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a GPU reset amdgpu force completes all HW fences before the engines
are stopped. This series marks them as aborted at the start of the
reset and signals them only once the engines are stopped.

Patch 1 removes the fence wait in amdgpu_dpm_compute_clocks(), so that
it can't block the reset.

Patch 2 is the actual change.

Changes since v6:
- on bare metal force complete the fences once the ASIC is posted again
  and GMC is resumed, which drops the special UVD handling (Lijo)
- stop the fallback timers when the errors are set and don't process
  fences from them during a reset (Lijo)
- read the fence slots with rcu_dereference() when setting the errors,
  since amdgpu_fence_process() clears them without the lock (Sashiko)

Open: if the reset or posting the ASIC fails, the fences are still
force completed to release the waiters. For UVD that accesses the fence
in VRAM, which may not be accessible then. v6 covered this by signaling
the UVD fences in software only. v7 drops that, since with the force
completion after posting the ASIC, as Lijo suggested, only this failure
case is left. Is that acceptable for a failed reset, or should UVD
still be skipped in that case?

Testing:
- Bare metal (v7): mode2 reset through amdgpu_gpu_recover while a gfx
  workload runs. Without the series the IB test after the reset fails.
- SR-IOV (v7): compute hang while a gfx workload runs. Without the
  series the IB test after the FLR fails.
- The bare metal full reset path (force completion after posting the
  ASIC) is not tested.


Dusica Milinkovic (2):
  drm/amd/pm: don't wait for the ring fences in
    amdgpu_dpm_compute_clocks()
  drm/amdgpu: force complete HW fences only after the engines are
    stopped

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 145 ++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  32 ++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |   9 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   2 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |   7 -
 6 files changed, 137 insertions(+), 61 deletions(-)

-- 
2.53.0

