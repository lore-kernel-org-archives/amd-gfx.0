Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BF1606A31F
	for <amd-gfx@archiver.kernel.org>; Thu, 31 Dec 2026 17:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=353GC8D4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83F3E10F478;
	Thu, 31 Dec 2026 17:00:16 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012005.outbound.protection.outlook.com
 [40.93.195.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3FAF10F478
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 17:00:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mwTHugPRxnBT4TKWXjpNy9zmlH2xhBEOgwV+AEGMqwyAngTVlTfsyb7GpUGcajXbJE8tW80J3ldGwYm7GFWmp7ST11YPKR9rJt3gwn5rt6idyy9ouuf0hLz/o4KxQiSHl0jyvt2dSXOBKfxt4oC3DQyEn54+244k8DYjzDIFP8nxcemq6VWlk155OYffpmw9ksdkh9X9duLHdyQyr7arUd4H3sA1zowsZI3PVjeWcrHYRBXvza/WJlO3PnadvI9/jE/Ji1riP94EXLbfP21bMq3XTAK38VqM/d/dX/fOVbyNw3bTaQ36gN0xWk70kzho3Mdg+Qg1O7YVxhn7B79kGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LzZnTmC3qZKym5ekkCSw08wuOSZryi0QYpZ7UVTA6KU=;
 b=wAzER14Y5dDmtowRz5SsU9f8NVBBDOfLWsMMZotsA2I1CVmBRkXp+/VQb5URcqX7NIBnWnqOn8w8DowXqXQGSU348SXNaOQ7xRW/uKYEjUtDvvozF139eUVNRf2f85TvMxEIsv07GBmgDSnaBAYyreXVqsmW1LnwHgbGHPURxq896g71sLLQqjlhpZUcGL3d3jlHhP4hh4/aZlVci4BRFD9rcZWAMDCmO7r+zgpsHiwJ9N8gWGqoCnjnWiEJoDBIRVQbV/9AIz4JZpPTqUMZ4Fl1D+WH6zZ4kfZMOMhED9X/uTBlajA6ZuKlcAM2oMrNBwbTKuHOS1OBOIGDYl/rcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LzZnTmC3qZKym5ekkCSw08wuOSZryi0QYpZ7UVTA6KU=;
 b=353GC8D4A881tkNYHir70EH81FA7EDJFFYhSvkVFH/Av9bwAPjJRQI51boAj4dfaXDHz508WL50tCw9RYNBYEK15zAtmd/8FVIwojAx0Go4nbZi1acaVhG3t1GN7oVd6LIO8lMa43alulqHtZTHQAVmokHMZ/wTl+iEgwjbMk8E=
Received: from SJ0PR13CA0086.namprd13.prod.outlook.com (2603:10b6:a03:2c4::31)
 by PH7PR12MB6468.namprd12.prod.outlook.com (2603:10b6:510:1f4::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Thu, 31 Dec
 2026 17:00:00 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::6c) by SJ0PR13CA0086.outlook.office365.com
 (2603:10b6:a03:2c4::31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend
 Transport; Thu, 31 Dec 2026 16:59:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 16:59:59 +0000
Received: from MKMANAATHAN01.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 10:59:58 -0600
From: Abishek Naathan <anaathan@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Alexander Deucher <alexander.deucher@amd.com>, Mario Limonciello
 <mario.limonciello@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 Maharshii Patel <Maharshii.Patel@amd.com>
Subject: [PATCH v2 0/3] drm/amdgpu: use BACO/BOCO/PX for dGPUs in s2idle
Date: Thu, 31 Dec 2026 11:59:21 -0500
Message-ID: <20261231165924.2082-1-anaathan@amd.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|PH7PR12MB6468:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f4b7ab6-1caa-49cb-6c38-08df675f8119
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|261223233116899003|23010399003|376014|1800799024|36860700016|56012099006|5023799004|11063799006|261009223027099003|3023799007|18002099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: Txwl5dx40qYaz2Ro/Qa4CA/B7SGSOX88ntohl5R4hJZYcIg2AZwbMYqRiehLMoBr8SoTi2pNcAQCeFuR6cdROjuUoz2GG7pHneGbV+X02KdCZeUncjubfFc4YipnXgw6CYkkSnlTtaScxTXFaka6ocWkWlh2rnedCs7i5OAz1WmQrtYleAD9rxTMs4FIDEJN9OlmCeKBEgg7o7X6ioAV6JiPYjsJwQJAOISvZBjH2VCBw2mZ3DZcFnpsKXnzPq3TyY42ISESBtaerFePEIF210TyzE0aN3xWi2M6sieJiUv9LfziZovJXe++cDot2ePZ6ogbxVUu2azsvJl9xICphBXUO6ow9cmyQsz8Txufv/29SSUZbMRrhKTfxZXravjxW0l/Sh7hoxxWOQIjMBKURCUtZySDnLRSRt42vWHElltY1s+hQHtrYk/sjWC2sgm9PhYug5+BwKfc/XaPJnV3LafPQmlcV9XGtaP9TO+LdsmBqa5L8C/fuUSMuAukMbycACiumllWtzAayAiaKbWySPRogd5ReB+8XiY1shD4HKhv+TnDQAJGHtThgKxiZLWOg7xDPo1zCrz8uB2FCmTDvf1eShZOxpSA3kaqsmkalZ6osmYwzTI5XmPbZAXsks3b7VGTa2XtVtq1ERU/QcqG8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(261223233116899003)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(5023799004)(11063799006)(261009223027099003)(3023799007)(18002099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WS28elZNnxTVtKTqfiWpVEBX300AMHHx27Lc35xoikjycqKSC2BU9Kv1JGWYsdEVs0Kei57S60tNyaIC1t4X5YuQvRmDa8OcSCMCrvEpUlogqI53YGaDj0NRZf5Rvh4Zl89nMm3PwFwbREDQY4phlhbFYT2IqJ9liVsbxI4/6+IACGGmKpODrLjbQ5R3PwnLQ83uvN9+7iopXZfAxrFLtM9MZc8ZJ62lDAdpmIxNcducQeG/mcdeq3rzCd4ss9miCpLBT5/TGKVxS6KsrN3aM/tMRaitAAuz/KZHpL99+y3MfKkDDC6QKLh3ch/gxW+0dkDkFM1c8rUKy74UButoa6We6d0y3o8059IWGedP2NVmXiCV4UAHbwcrRV+FI5Qy3krbILlG6WYPUgOsGbchjDaLzkrBXggjCqNbBh6n5g1Cwgg94WKW2LyWczUWM0DJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 16:59:59.4046 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f4b7ab6-1caa-49cb-6c38-08df675f8119
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6468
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On desktop systems that keep the GPU powered in s2idle, the dGPU takes
the S3 path and is left powered on with the SMU turned off for the
whole sleep. On an RX 9070 the junction temperature rises roughly 13 C
over 60s and the fan ramps until the system wakes. On wake, the driver
logs "S3 suspend aborted, resetting...". Reported in
https://github.com/ROCm/TheRock/issues/9344 (and related #9296).

The dgpu_s0i3 branch doesn't take effect on these GPUs. in_s3 is set
for every dGPU on every system suspend, even when the system is really
doing s2idle. amdgpu_dpm_is_baco_supported() returns 0 while in_s3
because of the "no BACO in S3" rule, so amdgpu_bxcx_supported() is
false. Since the suspend is labelled S3, the dgpu_s0i3 part of the code
gets skipped.

This set instead sends dGPUs through the runtime PM path in s2idle,
before in_s3 is decided, using Alex's BXCX helpers so BACO/BAMACO/BOCO/PX
all go through the same code.

1/3: allow the data fabric to sleep (DF cstates) again on resume. The
     driver disallows it while suspending. After S3 the SMU is
     reloaded on wake, which clears that, but in BACO the SMU stays
     alive and the disallow sticks.
2/3: Alex's patch splitting BACO/BOCO/PX entry and exit into helpers,
     unchanged.
3/3: use the helpers on s2idle suspend and resume for dGPUs.

Changes after v1
(https://lists.freedesktop.org/archives/amd-gfx/2026-December/160579.html):
- Based on Alex's dgpu_s0i3 helper split (now 2/3) and cover all of
  BACO/BAMACO/BOCO/PX through it, instead of just the BACO case.
- Dropped the in_s2idle_baco flag. The s2idle path now checks in_runpm
  and the suspend target state.
- Squashed the old 3/3 patch into the s2idle patch. BACO is entered in
  suspend_noirq and left in resume_noirq, so the chip is out of BACO
  before the GPU's HDMI audio (HDA) function restores its state.
- KFD processes are suspended and resumed in the s2idle path, as
  in_runpm makes amdgpu_device_suspend() skip them.
- DF cstates are re-allowed on every resume, not only after runtime PM,
  to match the disallow on every suspend. Added the Fixes tag.
- If suspend fails, the state is put back to its original.

Tested on amd-staging-drm-next e7b61e848, RX 9070, Ryzen 9 5900X.

s2idle via rtcwake -m freeze, 60 s per cycle, headless:
- with the patches: 3/3 cycles, no suspend-abort reset. Idle: 49 -> 46 C,
  fan 0 RPM. After a compute load: 65-72 C -> 56-59 C, fan 0 RPM
- without: 52 -> 65 C, fan 535 -> 1168 RPM, "S3 suspend aborted,
  resetting..."
- a ROCm compute job running through the sleeps keeps running with
  correct results
- HDMI audio plays on all outputs after resume, no CORB errors
- idle power 9 W before and after resume

Runtime PM (display off, GPU woken via power/control):
- without 1/3: 8 W -> 14 W after one BACO cycle
- with 1/3: stays at 8 W after every BACO cycle

S3 via rtcwake -m mem: 3/3 cycles with a compute job running through
them, audio works after, normal MODE1 reset at suspend.

With a display attached (DP-3) on the RX 9070: 3/3 cycles, no
suspend-abort reset, fan 0 RPM after wake, display still enabled.
Without: 51 -> 61 C, fan 534 -> 1095 RPM, "S3 suspend aborted,
resetting..."

Also tested s2idle (same tree, 3/3 cycles) on two Ryzen 9000 (Granite
Ridge) desktops with an iGPU and a dGPU, a Navi 33 (Ryzen 9 9950X3D) and
a Navi 44 (Ryzen 7 9700X):
- with the patches: no suspend-abort reset, fan 0 RPM, edge stays at
  36-37 C, dGPU HDMI audio plays on all outputs after resume
- without: Navi 33 35 -> 47 C, fan 0 -> 1615 RPM; Navi 44 36 -> 51 C,
  fan 0 -> 1581 RPM; both "S3 suspend aborted, resetting..."
- on the Navi 33 system the iGPU's own audio function (not the dGPU's)
  logs "CORB reset timeout" on every sleep, with and without the patches

1/3 also runs on APUs, so I checked a Strix Point system (Ryzen AI 9 HX
370, no dGPU) with it off and on: 3/3 s2idle cycles each, last_hw_sleep
59.7 s out of 60 s both ways, same amdgpu log, no errors.

BOCO/PX (and BAMACO) are not yet tested, as I have no hardware for them
at the moment. I also don't have an APU + dGPU system that reports
last_hw_sleep yet, so I can't answer Mario's question about
last_hw_sleep and the dGPU removed. last_hw_sleep is not available on
the desktops above (no amd_pmc).
