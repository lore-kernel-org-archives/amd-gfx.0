Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2661F606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 20:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IsIkrxAX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCA1A10FCFB;
	Tue,  1 Dec 2026 20:29:11 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011068.outbound.protection.outlook.com [40.107.208.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 941E810FCC6
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vXLW/xc4AR/vhcHtlBQYN6HhRTDElBl+8m51h0uenHmAE94hKHhY+BL5dvwWNlVoM+7MCuuPnWVNKzaFvYS1ASkYaBFWQ330JGwb12BAVSgBgWUfsVKXlUy/5pgzPN6ERaDjzvFOQPlL/wtlyzYLbk1mu7rs+RtSjX1Qa5Ccv6XRQ/6t6PN4IZGZLShngUir3xsdMMtATXKOsT6syDfKdnMLrSQyM7zPoABZLn+vHy2+h3IdApRlPuMbaI5qw920iWVZQL62W2T1FHH+rKmY8J1dUGGQGLmadZOprWngU36fBYJJSgevVLgj1A+CDj7MVz1pB3+kiI/+BpQxKluJ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l8ZDiC+P7wQaJZXtrzdMDA6Mynec80eGW1FOAbdZbbM=;
 b=Eo7+9+y/DJAN1qRq6GAfamWfsJt5NwnvOwrhfKEuFSSiENhInEfmCiIZBpepFQ6oMyHqnUb9gwlL36DJEHuT1oA7mR0Wh5NUCmV6V8nffidkK5yHbDccQDiUKymyAuM/tXXyJqtoGkbCQYwo3AxA4xJiXKd2Lgd39NYdQc4mnY0lZ/z9HfhjZuBTJzy8TNI6apJUM4Dz7uOIw11qZf1uQw9EO4569Gcr0ZFvts4yVANjEtA1xDM2OKlSEHXJWrULzVmaWkdRZHLhW4YYFEDBrLSd9J3Hju8QErEN7AlRD7KYVJ0bHGcKI+GjBEyKOxPYUfMfsV1JjPSS06K55XNHtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l8ZDiC+P7wQaJZXtrzdMDA6Mynec80eGW1FOAbdZbbM=;
 b=IsIkrxAXXbywbBhSy8R6HnbnWfAg8Ta/qJE5xaxiQ5mInRj+O/Kn7HB9je/gVst3bGTuiZTPuerKwq4xGJAmHzQWJknWCnDCyHvKs0vnR4N/9nQEEpBCVUhp8SHd1c0A1vlfONlXMmOeuVYbZT4d9RgzubT7Rf8PNC3/iHKG58E=
Received: from DS1PR06CA0021.namprd06.prod.outlook.com (2603:10b6:8:23e::6) by
 BL3PR12MB6642.namprd12.prod.outlook.com (2603:10b6:208:38e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 20:26:28 +0000
Received: from CH7PEPF0000001C.namprd21.prod.outlook.com
 (2603:10b6:8:23e:cafe::a) by DS1PR06CA0021.outlook.office365.com
 (2603:10b6:8:23e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 20:26:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH7PEPF0000001C.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Tue, 1 Dec 2026 20:26:28 +0000
Received: from georzhanmkm.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 14:26:22 -0600
From: George Zhang <george.zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Aurabindo Pillai <aurabindo.pillai@amd.com>, Roman Li <roman.li@amd.com>,
 Wayne Lin <wayne.lin@amd.com>, Tom Chung <chiahsuan.chung@amd.com>, "Fangzhi
 Zuo" <jerry.zuo@amd.com>, Dan Wheeler <daniel.wheeler@amd.com>, Ray Wu
 <Ray.Wu@amd.com>, Ivan Lipski <ivan.lipski@amd.com>, Alex Hung
 <alex.hung@amd.com>, James Lin <PingLei.Lin@amd.com>, Chenyu Chen
 <Chen-Yu.Chen@amd.com>, Ray Wu <ray.wu@amd.com>, George Zhang
 <george.zhang@amd.com>
Subject: [PATCH v2 04/30] drm/amd/display: keep the DPCD read result signed in
 the MST ISR
Date: Tue, 1 Dec 2026 15:22:38 -0500
Message-ID: <20261201202451.463794-6-george.zhang@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201202451.463794-2-george.zhang@amd.com>
References: <20261201202451.463794-2-george.zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001C:EE_|BL3PR12MB6642:EE_
X-MS-Office365-Filtering-Correlation-Id: 7082cc21-ff00-4c13-254e-08df4fe96134
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 4HKJ/TgMPkJtwXarputj8Yw0T2vLfV0qI51jxLIeonsVISmoS4cq7YVBx1GHYDdp+xjdsKZm281LOZ6Z9blrMuWDak8HvGTW4xQLlIBa0FZpQdRVjhI8Ll5N0mau1fRM17Sy/BHRf01St0VeD5aGa4N0D3C6aNCDhkRUtoAPuUJqBHF5HM7r7+lOXV9HawA/BfMOf7xr4aCs5yxLnWwemgFDXi7//BbtpLZjEi5g3Hh6KXoJhGR9M0EqjB44y0jBW7ARN1tCxlOzyPcNA1B9dwfiO+EGFUFKVLRvJP65X37zVofg6KUdIG8lxMaeNig8vGsM7F5RE2YJvCIxVB7AaSAOKIsu2By6gdshBEkFPDRAIND3TuqQCKp0se51V9sac4wbp6ek6kNpDkPvflgLZpwFrf48FpHoEkTNMirGA/7/1NrKmWEIZGCd7XIWiS7Q7KCxTSgaayFBNUx4xtCxw1J5jy8OTSn3tljvCjUFSWurNEugrcKdPL4bi54rMR4YAGk/uRQbahxTpTMdHRZEhfyejj8M+WWyFD3it7XYOllSZ0L/GpikqtYocR18TE3PPCAP9Rk8mmYpR+7NkoZfcE4oq0D3X7o3BKb3WjM2/vEkmeFKaAhENr9iz0VwakdvvM9QY9SAFlvkGRgGv0b9wNTpzELEV/lhRMLmXhrmJlE=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DrqiFh7taDqsJKb6WRBjkdjafix5Nl0uPubkJvNlAklypThdzljsSmwZCS7Z6Jc+I4mP/Yie3fI5AY+KNTRVnsxD5lHF9eLnvi8aYH4kGs8pk/rETP+zqGEuXeI8pgfdopz1fZw3I9uWEd5WrmePKzlnWa1E41akLuqrEbm7Gz/elFonkw+k6Y8mFbn1Msjms89yzRtLgVIoUjTzse8yl6VZK0mxpCUgSOS263Eo9gmgx+ACcjTpWj+v9aF1FzFdXGzOg2pXW+17gwfOAWncrPvTutumP/+4GTzBMUyC9qq5VOGQWzYxMgztdFA3AbRjzveoKLrxS7deU9kjYvjZRS6oGc8qEVOIlHk05lZiwiQowyetzetRpSdVEg54iUstjqwif0cnZwr2Ahnf2wTwBZpAhjJk/hVsUtU5QE/z3gg4A7HDAB/rasVugPhr/JGL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 20:26:28.6132 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7082cc21-ff00-4c13-254e-08df4fe96134
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF0000001C.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6642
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tom Chung <chiahsuan.chung@amd.com>

[why]
dm_handle_mst_sideband_msg_ready_event() stores the ssize_t return of
drm_dp_dpcd_read() in a uint8_t, so -errno becomes 256 - errno. No
errno happens to equal the expected 2 or 4 bytes, so the loop still
breaks on error, but the type is wrong; the matching write result a
few lines below is already ssize_t.

[how]
Declare dret as ssize_t so a negative return compares unequal with
dpcd_bytes_to_read.

Found by CodeQL (CERT-C INT31-C).

Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 5697645ef7cc..68b53cd3c15f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -789,7 +789,7 @@ void dm_handle_mst_sideband_msg_ready_event(
 	enum mst_msg_ready_type msg_rdy_type)
 {
 	uint8_t esi[DP_PSR_ERROR_STATUS - DP_SINK_COUNT_ESI] = { 0 };
-	uint8_t dret;
+	ssize_t dret;
 	bool new_irq_handled = false;
 	int dpcd_addr;
 	uint8_t dpcd_bytes_to_read;
-- 
2.56.1

