Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFDC606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 13:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5YMQXpAV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49AF310ED88;
	Mon, 21 Dec 2026 13:28:39 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013059.outbound.protection.outlook.com
 [40.93.196.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E97E10ED88
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 13:28:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZUI2RjvOUpgHA8Ilep1mc0ZD/3+coNpUQJOd01mLWc1DxcfrQDeZ9cti5GkdS+PtCkUGT2nf1rqqMz3MP7FRfxI3p/PQFe7jzphgOPzG6uFSUZJhbC3k+tg0A6Z0hJWTOR2GbHWHG6/nMEXbeyLcMWzgSV5ByusuEq3FK5Rfcf+k3OIonaP8he8svIY3Kv7g6JEzJgPKBwJ1FJYteCfMM0lZ1Ytu0Yjtlc2xAm97ebdu2uyMz+wY5U8x5VR2isfywaYi/83L9E5zKBrtdVOD3oXAjbSPc7x73+m3wI33NHLZFOWRSZbBJNjCgcqerGSo1ZzQfODX4HGuLUykko0LDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d2VsXNp49WcsCL9niNLMQqRASLoIBPBVhp4B8Y9lFZA=;
 b=pYGcnqCQGXxsOaHIbJkvkuFXK8EEeLWjkaQ1rIyMXf3pOJMfEoESAkfY3o6FjHBRcKXPi/7ClTjGtEUW6Yp2NTw3mAWp32IkO7EnRFHRhsH/wj9lM9ultkSQ2VcUpdeCdIu19+bjcxPtFsfq24psgvtRbAjhlEoAveJ2mHdvoELtvbXbX78jR84QSltBbeqhvrofE1H89SUPjjT2JF05YqXq4RyFPIpova9FxCwtUbrKK+dgYxyNnE2NbCfiJ0dvoFZAXddRCf9NVCp4wj0M81RsfTk3+U2YVuZ5UtzpxQiHP2+yJH5ekFw/8+tBV1EDxPidB2/3ufmcmFgICSMZcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d2VsXNp49WcsCL9niNLMQqRASLoIBPBVhp4B8Y9lFZA=;
 b=5YMQXpAVJ0raQ3T6rQTffbyV63zJEIodtlhF/tToa+iPOR0ra9ElO5Lo49RdENBslmfI5e/5iogBe31uV1alvNXc5ZbgjPxyKTDopBV4xEGSf+kMTgma1NDePRips7E6t/Bg7yt9p5LMgwI42I0DUgXZ+kr8rPqwrSFMEDKh7EQ=
Received: from BY3PR10CA0006.namprd10.prod.outlook.com (2603:10b6:a03:255::11)
 by CYXPR12MB9339.namprd12.prod.outlook.com (2603:10b6:930:d5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:28:27 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:a03:255:cafe::36) by BY3PR10CA0006.outlook.office365.com
 (2603:10b6:a03:255::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:28:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:28:26 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:28:25 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 05:28:25 -0800
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 21 Dec 2026 07:28:24 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Lijo Lazar
 <lijo.lazar@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v6 1/2] drm/amd/pm: don't wait for the ring fences in
 amdgpu_dpm_compute_clocks()
Date: Mon, 21 Dec 2026 14:24:24 +0100
Message-ID: <20261221132425.25329-2-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
References: <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
 <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|CYXPR12MB9339:EE_
X-MS-Office365-Filtering-Correlation-Id: f3c6e719-c33d-48ae-bb75-08df5f664b6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|261028144727099003|10067099003|261021121427099003|261021123027099003|261009220027099003|261009223327099003|261022075727099003|261022105027099003|261009221227099003|261009221727099003|261009223027099003|261026121527099003|261026140227099003|261102123227099003|11063799006|56012099006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: 5ozk1qWc/mBHdPwGTQrKiF4XDfhGH9AKITu8yE260LYKSP+GZ/9wcQ42sYYWZj9VXgQ7KQ6JFqCvmykoINV5XinzugAiyZhcy1y21bTyCqQe0ruJFAaWjLbno/rc7boCqGGpHiDeGF5x4DXhxkVKjwzQOM3Y5UDR9xr5Lo6exj0lymGMnOvaytPX4IQ+CaBzfBYENJ0d7vUN9dtwXTZj4LkRY9XgpCcJJ2kh9LjMgtMAo9o4j9d+qhOH68b0AGdz9lWCfmXJO1aszpPrTMU0mF4XAo9s+192MBx5uKkDdQhTVss/M9dsE3SYksNdT2bsBAE5SC5vBx446k8c8vaYO4BYCXDAOWV3/9Qvf2ZBWMu2PYtQJlQo1VWZYbPC9WL2r1Zj2QP7D7itOh3oue0XH5uNPlqEbFrt/oH8EL2P6X/19C+lTspOLljkEc7rDF7KRjl1Gm/GOuGIJsE1a4AzkEssknTgSHrMfw+UYdh9NhuPva4n11Ai7OQ988HD3JwbpeyTb38MLyzgTY4VHkPvgqWQt1muV41DiINSh5PheWSHJ22x1jb39U0aWLchmX3aUBsAlmi9w+IvKSAyy5vxhfDMEmDTVQpOYY4OuesF2Sa9sxzbrfckeJdQna2S4VCMBeOSAEtDt5TIbIqMSQv24WggGvdj+/8eSoTks6IkYwfkKRoOlAxOpH/h1gj4nNIK57JYuUnMb0k/xwvSRGvyog==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261009220027099003)(261009223327099003)(261022075727099003)(261022105027099003)(261009221227099003)(261009221727099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(5023799004)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /jPhPWTxRQ0oNExgI5cW1XuHRFTPh4WMpgvQDbShie2x7u3uLJuQh98m+FhhnC2yswawldv+MwH0BIRQW4fb/UkfawnD4E6hsvc4IG7blVl1mWsl2L4v6W/SK/YMVkfs4Mgdy4gN8H1zRiJ/68+sf3qWcEcOcOlj9/1saWK8W+vg+QqND1//YUT0EuhQPlcMC+d+h+aDrSaMJ06TYMqhXY1E+OH6qHjmJgJ+NS7kU5brzwVHsMMF8dL/kpOFq8LsbE5ZUTBNC3+H0mW8aZ1L9TgO03SJzMgFe/HYPS5mDzveuN+ISl5Q/D8W5wn8Q4Ud2dCtIA42CPcVZneWNhJv255cr9hSEtC7oJeC7ZpMOfvL7tQuGOl7WLCb92fvycO6o48ypfkwwiyCApG8VcbyHqPkFR0MVBk/9mr/vl3+C6uYvbpxNOhcRF5iTNwHMGXR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:28:26.5192 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3c6e719-c33d-48ae-bb75-08df5f664b6b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9339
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

[why]
amdgpu_dpm_compute_clocks() waits for the last fence of every ring
without a timeout before it reprograms the clocks. That doesn't keep the
GPU idle while the clocks change, since nothing blocks new submissions
meanwhile. But with a hung ring it blocks its callers, the display
commit and the SI UVD/VCE idle work, which a GPU reset has to wait for
when it suspends those blocks.

[how]
Remove the wait.

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
index 50ab2b690e7d..35bd3fbc272d 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
@@ -578,7 +578,6 @@ int amdgpu_dpm_set_apu_thermal_limit(struct amdgpu_device *adev, uint32_t limit)
 void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
 {
 	const struct amd_pm_funcs *pp_funcs = adev->powerplay.pp_funcs;
-	int i;
 
 	if (!adev->pm.dpm_enabled)
 		return;
@@ -589,12 +588,6 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
 	if (adev->mode_info.num_crtc)
 		amdgpu_display_bandwidth_update(adev);
 
-	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
-		struct amdgpu_ring *ring = adev->rings[i];
-		if (ring && ring->sched.ready)
-			amdgpu_fence_wait_empty(ring);
-	}
-
 	mutex_lock(&adev->pm.mutex);
 	pp_funcs->pm_compute_clocks(adev->powerplay.pp_handle);
 	mutex_unlock(&adev->pm.mutex);
-- 
2.53.0

