Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEF9606A684
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 06:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u0Q1nPqS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 176F410E091;
	Mon, 21 Dec 2026 06:52:09 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010056.outbound.protection.outlook.com [52.101.46.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0712610E091
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 06:52:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z/rVOCGOAN1KVUTel3oGudgO0l//jqsq3I4udWl9mS2x7Jweyyp4qD2hV/Dw3X9m3nuhqKzsaMsOPYMCwX7cQ7+BULha1+sCG/Opxma6qU4MaxXmMgsCd4ZLA8ZBCktcuWdHxZ3SJNpf5jlWbv1usZszdK4Wk4uQS1rEIPy+LMMKsUH+fWc/e/L8HzV6OARSmbIEzlXGR4GPxep1tFxZrfxmw8RqZQkEQdQEoUVxSiHvM2zWrD8NM9+A6Qk66eLlnnv/YC/gXWCqpv6HwXzHgrmcCKAtq0Ys1eyxFbnFZDvAdKTRAzFpkMlY7glEdmdUA/I/ATgYP7PzylSKbZF5Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pKkiq+ngCL/8I1PHnO1O1Itm4AwGDTeI9SU5d/VckPI=;
 b=pwPTtwQ1RQLJdDnW15X9nNjW6yBZc5Yaq2dSD83c4I3l1JdCfiwivEjfvKlRN+uluI0r6swz8QW2yj230YB7Oyxtf5YRERiXr56SdAJrv5uDZYAfJuhTHlARj2vff0wepYCWiXsW/MjO6ki8Ql7EGNnSvG6UsFIwb32E9qhnIUTvcRMM1nxOTEnjreN0lyoVcs1tCmKGrmnUBlUf2O4lKWrG7QKL8G0qHB91a3IyWrROC1igp2l8i3rxMYbiDPMAvcOYC0AxxEGOc1bgNTLiHxFSgKBOLbaDR1iDTnmQMk/05rRyZhan3/p1jsvxFK7D6NInwQjOmQw5MX9coKzfGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pKkiq+ngCL/8I1PHnO1O1Itm4AwGDTeI9SU5d/VckPI=;
 b=u0Q1nPqSRdNuYxz4rwfu1fKt+86649AShV0HSGiIpyaSrYuhpIPKxhJ1hqGoiuZFLQPX/bn7lk+untUCoSmRsDEGDEOkKce9fMm6215XVb4D97yrYLiZJQTTppPtbWNw+zrd9fS/HqXkjpgRzIlt6D1PjbUwsFJvo59DLny0Vv8=
Received: from DS7PR03CA0234.namprd03.prod.outlook.com (2603:10b6:5:3ba::29)
 by BL1PR12MB5732.namprd12.prod.outlook.com (2603:10b6:208:387::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:49:47 +0000
Received: from DS2PEPF00007107.namprd05.prod.outlook.com (2603:10b6:5:3ba::4)
 by DS7PR03CA0234.outlook.office365.com (2603:10b6:5:3ba::29) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Mon, 21 Dec 2026 06:49:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00007107.mail.protection.outlook.com (10.167.23.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:49:46 +0000
Received: from amd-03.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 00:49:44 -0600
From: YiPeng Chai <YiPeng.Chai@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Hawking.Zhang@amd.com>, <Tao.Zhou1@amd.com>, <Candice.Li@amd.com>,
 <Stanley.Yang@amd.com>, <Jinzhou.Su@amd.com>, YiPeng Chai
 <YiPeng.Chai@amd.com>
Subject: [PATCH 28/30] drm/amd/ras: fix reset method selection for ras mode3
 reset
Date: Mon, 21 Dec 2026 14:48:00 +0800
Message-ID: <20261221064803.1501415-28-YiPeng.Chai@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
References: <20261221064803.1501415-1-YiPeng.Chai@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007107:EE_|BL1PR12MB5732:EE_
X-MS-Office365-Filtering-Correlation-Id: 49e361bd-2a23-46b6-b58d-08df5f2e9a1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|56012099006|11063799006|22082099003|18002099003|3023799007|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: XNNTD1m8Cl0hMxeP80p0Y/DFMgWPEyK2RUB12dtLBQlDUHFhEkvbzODyhNQCeG6sdYyw7zTMFO9DZvSBuB1tNXjKuYX+Wq0L2sHtecGii/h+dSkbBbVlgR4wxHwe/qrqM7oRm4QWpOXe+xnPBHygKUUfThB+pu1AXteatROOsLg18GhjKM/IEFLlz4r0+bNioazG9UOxLADp6JhvAJ7jUc4rPqnMOFkqzcKEQnJf/iKkvpwp37hJJMYXf93kpOvELEyhR9OLflMYm96wYHDijSKLj0YLQxraXlenjEht7wzTUMNfLTv56s/B4HTK9BFVz6CeiScebmoUxfFTKWZnhJFMCgriEkVI34fyQUG1lVv77WKBOdbcqaPr/dkWta/9ZH5I9D2rCqnzdFlkiTPsVrKIFhyT7XLgNLevUn28HZvguYCIjpqZTe5GzrUWC67/3U2EMWDl8XRQIiWyNPSrw+bHeoaNx6su4dSf8rF7jtf4b9U3Bw0dy/woBayUNCsB6/x5lv91I5kHnXaFYte2OYBUU59HnzbCLeqaG3ZxxbSy9PJ70VP0R98zjLijjggNZUFMw42gKZveeJc/wEUkK+lmSszSLqgNgR4FgnlOp+RHTy/fqQS0wOXc3piJdUwKJnIWEqp2Zxf8jeIjuMG79H2ZInYJvTvIjIgxU/jgm8MWJO0P+spD68ouMRY4+HaUW3Li1FCsiowKfpfXtqJXgQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(56012099006)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T56UpjCYDR5r5aaXXwJDOQ9ONVsGy1i1eT/r5ErSJeVzFNAfQkCeEaCFoB2iUkvwJYyntFJs6hpr9bLrIqVy5D89vNRc7erVu7vni7UGS7nEMWh3CzrbY1FwwWtLfSbAFHWTFgWedNn+WfLHrcj2sdsHc6WEE/fY2/yVP/08P4bCriChNZRUCl4n0W7dgK8TIHkFcjZhf1T615mO0iuXfuxnOEtSdQ4BUz4N4SAhicG+oC0W3KFvT3g7VSsCgc8orMbS/gDxmwuaNk6RSDRv+O5xa5eBUIWwnLvm++B2dusgyAOmxuR8PgFuXy39j2g8QOUez4LdPZmDt4Da8aWmZ+Xc0N5M+2h6JCqQsELzuineZ+Pvup5fLg1IDllL6FBopCIVx0JC3lQ1GcrHLU4ZBxQzt+R28q5jEXP/VRUY7nhTDSR40kBL2kt4BPHRonju
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:49:46.7924 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49e361bd-2a23-46b6-b58d-08df5f2e9a1e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007107.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5732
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Submit the MODE3 reset request only after the final reset method is
decided. Previously it was submitted inside the MODE3 branch, so a later
MODE2 or MODE1 override left a stale pending MODE3 request behind, which
could be picked up by an unrelated reset.

If the partition mask is empty after masking to MAX_XCP, or there is no
reset controller, there is no partition to reset. Fall back to a full
device reset instead of requesting MODE3 with an empty xcp mask or
downgrading to MODE2.

Signed-off-by: YiPeng Chai <YiPeng.Chai@amd.com>
Reviewed-by: Tao Zhou <Tao.Zhou1@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index e813f9603c86..1a1bdfcad33d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -2855,15 +2855,13 @@ static void amdgpu_ras_do_recovery(struct work_struct *work)
 
 			if (gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE3_RESET) {
 				gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE3_RESET;
-				if (adev->reset_cntl) {
+
+				bitmap_from_arr32(xcp_mask, &pmask, MAX_XCP);
+				if (adev->reset_cntl && !bitmap_empty(xcp_mask, MAX_XCP))
 					reset_context.method = AMD_RESET_METHOD_MODE3;
-					bitmap_from_arr32(xcp_mask, &pmask, MAX_XCP);
-					amdgpu_reset_request_submit(adev->reset_cntl,
-								    AMD_RESET_METHOD_MODE3,
-								    xcp_mask);
-				} else {
-					reset_context.method = AMD_RESET_METHOD_MODE2;
-				}
+				else
+					/* No valid partition: reset the whole device. */
+					gpu_reset_flags |= AMDGPU_RAS_GPU_RESET_MODE1_RESET;
 			}
 
 			if (gpu_reset_flags & AMDGPU_RAS_GPU_RESET_MODE2_RESET) {
@@ -2878,8 +2876,13 @@ static void amdgpu_ras_do_recovery(struct work_struct *work)
 				gpu_reset_flags &= ~AMDGPU_RAS_GPU_RESET_MODE1_RESET;
 				set_bit(AMDGPU_NEED_FULL_RESET, &reset_context.flags);
 
+				reset_context.method = AMD_RESET_METHOD_NONE;
 				psp_fatal_error_recovery_quirk(&adev->psp);
 			}
+
+			if (reset_context.method == AMD_RESET_METHOD_MODE3)
+				amdgpu_reset_request_submit(adev->reset_cntl,
+						AMD_RESET_METHOD_MODE3, xcp_mask);
 		}
 
 		amdgpu_device_gpu_recover(ras->adev, NULL, &reset_context);
-- 
2.43.0

