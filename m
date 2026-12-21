Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D15606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 13:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NIFQsbGz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D1CB10F60E;
	Mon, 21 Dec 2026 13:25:05 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012070.outbound.protection.outlook.com [52.101.43.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CE1A10F60E
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 13:24:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f9XQEtQYTdpzIPZmrWb7mgovuui6Mj8fD8sycOaMIRR9nBUQHrYKALyI1roQLX03ilaupzrUJWotvRwhsCFd+x95qoZ13085mY1EEwSy+EQWvkcFyz8Gm6cbFzU06axtqJsTQf0EJXD4hq51kaiqJvj1xPiWdOrQV2hPWe6Is2L9dv5QzMeWfni907pmMIPkBkam3vXThcVToh1/LbOb8jxzImfjD7Glk1ETx+jzvV9DpsvpoZkVEwcRVrftaGLfc6VFEL1KGqw5qmzLWijCRA6ypgLlbrMvRxBW1LSV4pnjB2KlaaKj6TxGzoZ9qbfuL2ABVHlIvOl+fsKfvYOf1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tEMzLpTVqmsziG/wMoATPK9DkivhZ11iktOth2hfw0g=;
 b=N5t+aGsuEAQimHymOgaL33j5e2UoNhGAHZGoQIVFKEwjh9qRNZOsD7bSCK1kX3ZLaJZTjP+xR1R3IjdMJ/z8lucrs9ruFnKjqKZ0C//pbTqJZadqwvkeSISdrKXX4LTShKlVP302CEwWyN1dofNLs4FoYP+w4yQEbspMFxcCzBRMC9f1yrWf12oE0Kw6ESMfGIqkVD0jBgz5XtFPuAqiMv5UyV78Ft0j++HlM2q1KZG12QasawHzIwWycE47QpSo975klhXx07ppJZ2Nwkb1tb4fnLwc/+KCBtS89jlThgqWkgr+kxbRjGfxNEEp+bP/x28P3wY7odOaAkVE0kPMsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tEMzLpTVqmsziG/wMoATPK9DkivhZ11iktOth2hfw0g=;
 b=NIFQsbGzx6qr8tOD9JXG80sAWT4HpDy6RtklJnTUCzW3NCz4AWorwP60cnr2Tx525hUdZHT9GcqGTVlHZ3Oi4m7GFrff1Yll4y+F0JRH6jzHJf3wYISQ0XhoSd0nP71bkRMLxBH0XAw08NjK5Ri45Pmd4h5Rz7tThRBk6fw9NKg=
Received: from CH01EPF000C6BC6.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::beb) by LV1PR12MB123218.namprd12.prod.outlook.com
 (2603:10b6:408:516::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:24:55 +0000
Received: from BN5PEPF0004698C.namprd02.prod.outlook.com
 (2603:10b6:40f:fc02::1e9) by CH01EPF000C6BC6.outlook.office365.com
 (2603:10b6:61f:fc00::beb) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:24:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN5PEPF0004698C.mail.protection.outlook.com (10.167.245.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:24:55 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:24:54 -0600
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 21 Dec 2026 07:24:53 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Lijo Lazar
 <lijo.lazar@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v6 0/2] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Date: Mon, 21 Dec 2026 14:24:23 +0100
Message-ID: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
References: <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698C:EE_|LV1PR12MB123218:EE_
X-MS-Office365-Filtering-Correlation-Id: f4be52ef-8f82-435a-2b31-08df5f65cd53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|11063799006|56012099006|10067099003|22082099003|18002099003|261009221227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: el9eceHgYihd4HczP7KtCchw8+SfjEUyqiEuGrr97urk8M408StrzdbyzAqLb+S78bZRRGPGRue9eXaP7K96Xnj4QPsj3kEl8RMT5RcsgFxikZpyhuKwcTq/wHIwRE7SGqQiYdubP7RrxcWhtvvEttf//xOY7ro2eJ1wGDdaU//74N81XICUvuzH5s6FFxFPYnZ7HJv0W/JfV/9L9n3ZOtktlwVouFk4rF85m4/rBmJZirTe+6iowsEe26rNSXL0PKRYuFOx+52gs7ag4/h1QCWTQ6+5SsCz0Q2hn8aw1pXcbi/oXFd3SW1FpGYwG8hEVpd5xN5hdhpv5nnBeZCydjZ3qdDXQgXC1G2ql2rdKABQUVz3HfT3tzC/ez38NIp2ZxnZ3CGbS0Ggtf/HcjhTm0Kus0OXmYUHOPM5JrOA5zn5mas0qLE9ExYBv8NwVjbSdX1ZLFl2FbPeUuqHLbz1+FM6WV6cUxSJKwCe7OrpTMaA4MZECEzEjHqoqwM029GgKcf2LMarpqCUbHJEJJYH6hRFFaZQxtCRuS63trrWwfR1+uip+wFz2zCd9LooHJohz5OXnx2Ljo9HpHEhz1P7GbqoqXH9m3GmBxAgC25nJgCP2oNMfDJwZx9NbQliJlHiHIW/jNtaetRvk92817idl56yRZ0UylKlPRKACObuice2dHr6TTFWY2j1HxsdC2HofZcu2RWhxoXZlWtfqnkTXw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003)(261009221227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1zzsWPVNX19PJB9choqLxJpEBi4mNSwsoUjRBCzZddrrmMOXYsQHrBHZFdThraHdGBOt2JKrDQofZ10FSazFypmwdrF4WTwTFkQZlBvw1u9+EsFVK1Qk4KBaaEg1naydWNo2SyjcHLzJwCznP2JQvBihLaybJ3OilVtcpej5ZbPav+TsTTGoKmj38RpVUX9QKp4KwqdWaTTBibmRmTu0ziVDAYcr3jrw2KsWO7ZQuj/ahT4JGRL9H4MJhbqDA92i8NEIMuhboqUwORoM+0SQiwTizaVumIdhAlwIzJB81eAURYryxxRK5hejrQ9wsQoWbTMlz3iauIxYai+Y9tBR43qq0y4JwEbOVAaadqmMI9jVYDfFbpnkcocdGclLcnzRo+r77hkcSLC6czQrDFapHNGQ0acn9jukfWoVEzAuxc4EiUF5ZUCevT0nToKFvI/X
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:24:55.0574 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f4be52ef-8f82-435a-2b31-08df5f65cd53
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB123218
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a GPU reset amdgpu force completes all HW fences before the engines
are stopped. This series signals them only after the reset, and marks
them as aborted before it, as discussed with Christian and Lijo on v5.

Patch 1 removes the fence wait in amdgpu_dpm_compute_clocks(), as
suggested by Timur, so that it can't block the reset.

Patch 2 is the actual change: the fence errors are set at the start of
the reset and the fences are force completed once the engines are
stopped. The UVD fence stays in VRAM, since UVD needs it in the same
256M segment as its firmware, so it keeps the v5 handling.

Changes since v5:
- set the fence errors before the reset (Lijo, Christian)
- remove the wait in amdgpu_dpm_compute_clocks() instead of working
  around it, as a separate patch (Timur, Christian)
- split into a series (Timur)

Testing:
- Bare metal (v6): mode2 reset through amdgpu_gpu_recover while a gfx
  workload runs. Without the series the IB test after the reset fails.
- SR-IOV (v6): compute hang while a gfx workload runs. Without the
  series the IB test after the FLR fails.

Dusica Milinkovic (2):
  drm/amd/pm: don't wait for the ring fences in
    amdgpu_dpm_compute_clocks()
  drm/amdgpu: force complete HW fences only after the engines are
    stopped

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 143 ++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  91 ++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   4 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |   7 -
 6 files changed, 185 insertions(+), 74 deletions(-)

-- 
2.53.0

