Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD299606A32C
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eUaNGSFS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 593D310FF68;
	Tue, 15 Dec 2026 14:11:27 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010031.outbound.protection.outlook.com [52.101.201.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9606510FF77
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:11:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cVM9vF05uNgwCPODpbjx4z7jdWihljP8I9YqUJvoROQIbJNvG9NXQ9eueQUbjd16YJP2BGajwe0jLmocx3A7Mu6PB3IKa2tQQUieIrQ5Y7jh9DOjrZacIDMSpYW6J6CI9fK8Y8J01m5y2S2dvzYlRLy9iZKkAYdkLEuH+I4/aFv6ERk6tI42HLnyET9WUeEChUX6MzEL/u93s4Z7s/IW23nJJr3dk4deYEiMB/J6HNIcVzst7KgRhZ6F29cDho/P8J1A7DoURj0ksDubTMzr0oqTWvxiAlNA+9uKXtdhOMUy6C86HPfzGbdGzAjjfnu+pkn/kV71uLSi4bjLAEAnIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1+8a2OZn/9+6aGp4104eS8uJ3G78xliCHZ0h+52b4wQ=;
 b=GV33jdpo+CE5DYV+gFgrDDGci+e0PWoUvRUMj50N5r1YG1FcBQ2ZadAR87jLRfVEyWMUh80dW5poZeADSdYFacdZWHF+AYcv9AwYXzgNf8TdxtDV5iyLkdjJYUrq8Z4Qe/TG2rN8YnLzvXQOWuNoBknkcNv5kLHJkkanXGZcnv8cQ/wahGpjdIeKajN+ICgttg/p52BtUuuQODicaaSBQ72m77VT8vBxnPeG3tRNOWOcp1hjAA90cZTzPSSmgIqWTDSpiLOG0UDe1vb6MaHPaAuk8f83g9yDJV32WNObu0Io8y64hyr5UHoHlAFtaFuaLKAwwxsXfvnXpFtqy6xTjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1+8a2OZn/9+6aGp4104eS8uJ3G78xliCHZ0h+52b4wQ=;
 b=eUaNGSFSsQHn9tkhMrIAxFTvnUnPPJhumxjG8xIRQi6gvQ2QjQ+R5wkUOkxLYnbmvNp8V+Ju/V1RxA+GkNTuOL+5q0XIBHtoZvaYX2rDftG5c579p1opSPK8ZwFyxwpUJNFl+NJ33OMLpVWMLMYRC+BNZ0ohGGWNBnh6M0zTOsw=
Received: from CH2PR15CA0012.namprd15.prod.outlook.com (2603:10b6:610:51::22)
 by SA0PR12MB7461.namprd12.prod.outlook.com (2603:10b6:806:24b::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:11:17 +0000
Received: from CH7PEPF00000016.namprd21.prod.outlook.com
 (2603:10b6:610:51:cafe::73) by CH2PR15CA0012.outlook.office365.com
 (2603:10b6:610:51::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:11:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH7PEPF00000016.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 14:11:16 +0000
Received: from mao-Super-Server.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 08:11:14 -0600
From: YuanShang <YuanShang.Mao@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <Milan.Milicevic@amd.com>, <Nikola.Prica@amd.com>, <yuansmao@amd.com>,
 YuanShang <YuanShang.Mao@amd.com>
Subject: [PATCH] drm/amdgpu: add a reschedule point to the HMM range walk
Date: Tue, 15 Dec 2026 22:10:54 +0800
Message-ID: <20261215141054.1117685-1-YuanShang.Mao@amd.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000016:EE_|SA0PR12MB7461:EE_
X-MS-Office365-Filtering-Correlation-Id: 39ce5f5b-b47a-44a1-8393-08df5ab548ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|56012099006|5023799004|11063799006|6133799003|18002099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 69rUPC5SVoiLawGSYI8W98Hufo7jI3UXgnpOt3EeRJc2stf0Ta0u0e6lYxUcFke/la3pL2wN4lb+xVSYq4618kzguYs8xU59i75s272s28iRjIl5pVyomCS/MA2c4LfYpqylOTk18nG/3rFIvbymOuzfMC3FzyhI95IG/uKbMQ18LMo+ZeciMYAoMmiGUMflesYLa6GvQYtRcG/NW6BVNeL4F5VwQa5NmaN0J4INFbSnQRPZmDf46ffoqHq6e0Q7limPUgfc9q6TFm/ns3nCTX+6tM6AoaATUIQkCT7v5ww6kT4+3RBgih7RGHyWqX0aBlFYh7KEJDtKkNEVz0BC5wDH5zcaSFk/fM72kECdCbeyS5p+gKnhoozW+3ULexD8BzLUn5alm+XnHjShpufOopagowsRsVdesjd43wfh4aHw/fx4I+Ne9tulEfQSXoEx1x+raB08b237jirFU5Fh4QFf/RIzfNEBYb08NvHyw0rM5wWYEtVU+RIyms45Z3WGW9EttNmxo2D+sSLg9O2omumN69T5upMV3w666juHvSTfRXmwWhKfKj701CMlOXpEtSa0xQ+wBkpZPR7685QHaAJDJs+ko/hCEFwGCUVgRYl06pySlFXu2TZRk8ahcMCweUrbRR4YxJ/fI3VjqBvdSvsdUsEO4QKNQMLyV9kq8V73D43ItRXMt/RH/YMNOgGeAmNnk3OOzUOuAM69eF0AWg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(56012099006)(5023799004)(11063799006)(6133799003)(18002099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WPGWaKvTRPWbU3kcdcRdt0NCBq3Dfj5P6muYpIsQJXk02O1V9j7RkZruIw/gxYGUvRHFmYO3y/RXi98JsmHb66J1W4Zg9W9JCHIOYVFlMNmAvMr6u6mI6z0WNk3+KYzabJzzwRoSPEp/wzmfYEqW8O5tVtRqWmscOeTPcBjUEo4cZ0fVrPQ3k0BBmLLmJU9MYHUypT94gJE8/UkONg4SPFzWmQ2kTWWSuU0VRFJCxQ7O3AaiOrfDQB/Z4HLiWNKM6i5ky/pnFQxZsYvcBqsWvkdBNIOVWnJHF/CpKYOFMkepsvjGb3TsFwgTdPrQ7h9uUaZ126IQATI+TOOKq5w8orn1Yaflhr4/TMA+kfqdjg/qmlJTVUWahim0VerO6o+/Zt72QOiumt9kH1Ng06dVyxgnp8U6l7qIMVyZXrgaYXA9CHItJQ5W6zcEDsYMwnKZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:11:16.8905 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 39ce5f5b-b47a-44a1-8393-08df5ab548ff
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000016.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7461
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_hmm_range_get_pages() faults a userptr range in SZ_2G chunks
with no reschedule point between iterations. KFD does not bound the
size of a USERPTR allocation, so a 119.5 GiB userptr (95% of a 128 GB
guest) takes about 60 chunks and close to a minute in one ioctl.

On PREEMPT_NONE nothing breaks that up and the soft lockup watchdog
fires:

  watchdog: BUG: soft lockup - CPU#15 stuck for 26s! [kfdtest:2072]
   kfd_ioctl_alloc_memory_of_gpu
   amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu
   amdgpu_ttm_tt_get_user_pages
   amdgpu_hmm_range_get_pages
   hmm_range_fault

The allocation completes normally; only the reschedule point is
missing. PREEMPT_VOLUNTARY kernels do not warn because might_resched()
yields on the page allocation path there.

The loop holds only mmap_read_lock() and hmm_range_fault() may sleep,
so rescheduling between chunks is safe.

Signed-off-by: YuanShang <YuanShang.Mao@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
index a7d13e337d84..3bf189e73cd7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_hmm.c
@@ -207,6 +207,7 @@ int amdgpu_hmm_range_get_pages(struct mmu_interval_notifier *notifier,
 			break;
 		hmm_range->hmm_pfns += max_bytes >> PAGE_SHIFT;
 		hmm_range->start = hmm_range->end;
+		cond_resched();
 	} while (hmm_range->end < end);
 
 	hmm_range->start = start;
-- 
2.25.1

