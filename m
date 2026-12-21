Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181D8606A31A
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 13:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t89H7V68
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9465210F619;
	Mon, 21 Dec 2026 13:28:44 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012020.outbound.protection.outlook.com [52.101.48.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 694FC10F614
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 13:28:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vu6Lrb3afzbYNcXk3ERs7mS1SedwnPwY4/wuh3grUclFmtsx7Xg+jPgf8m2xy4ama8hP87ZNqCMcpQrfNORJDIKVux4ZtACQkvcLDYpX/bSbO3J5ONn/MF3BHYboG4VzCXy8A9LsgnxwQhB70T0Y+JcJMaopHhew1Sm2kpSnjTDx5IVwRe/ktqWYiZtdkwWI5NfcfK9leXeR+QAzGhwc04hSgAf9Q79WfsKwJyRC3IoAgvsbduwlkIAbFLDC+MoK/sx95cLEsmoWVXGnK1oH6zJXNXlQK1OMeqzdTYmKI2yRJoRiKvk/CCDY02MjayFIyt5tC7+3c0sEW8W+LqpoYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LoTWNtcD0fxkA6D2gfcpOkgpdbuzvjCTfC4EVyUXDQI=;
 b=zUflZtXCCpPCgCL9CRjXeZTdW2wxJSEI7WJodvl7Mo5Hf/uPg1ex06tjBeJMD4qC8cg5xOxoHnGpLKC8CHgIhJbG8dZ6qpGw8kDGFAw3PGDsgHizhMIXi9sM8CbPm06Gc8CtbRopfb6fvhQO3wJ39bxqHszv6gROS4Wn+CcfRxV2fc7soUspkk1zSDyvHnU2wxhGO43yFwNlAfVjtKId7kpgo6gYGgxbtavovV1kd+DFVIsaPnTDl+HssmKJbQcKXJ4LHY74ku49/Z2S4S2lkhCHguzv/G7Av+VKwA2/XkjBHyCqPlX43tYYcMmGlCZjPpjBmWKM4jYpcBiNfWBPYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LoTWNtcD0fxkA6D2gfcpOkgpdbuzvjCTfC4EVyUXDQI=;
 b=t89H7V681KJbshIfrQ1pOSpJfZzwNu2jXNTnJ6sNb8VvQs3A8Ix+hW0iDLxQbL9vnO4ZuB06ONMlIua7Gd9q20vtX+vCLDY/Jkr6COhvGcELKINnnDyIS6yApW7mmL9jSwEqLu7RYJCSvQQblibjVEff58fmkLX5Nd/0LR2jbE8=
Received: from SJ0P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:41b::15)
 by CY0PR12MB154213.namprd12.prod.outlook.com (2603:10b6:930:130::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:28:29 +0000
Received: from EA8PEPF0000000A.namprd05.prod.outlook.com
 (2603:10b6:a03:41b:cafe::ad) by SJ0P220CA0007.outlook.office365.com
 (2603:10b6:a03:41b::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:28:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 EA8PEPF0000000A.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:28:29 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:28:28 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 05:28:28 -0800
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 21 Dec 2026 07:28:27 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Lijo Lazar
 <lijo.lazar@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v6 2/2] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Date: Mon, 21 Dec 2026 14:24:25 +0100
Message-ID: <20261221132425.25329-3-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
References: <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
 <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000A:EE_|CY0PR12MB154213:EE_
X-MS-Office365-Filtering-Correlation-Id: e43fb12d-17c1-448e-2a55-08df5f664d17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|260925022911599003|260925021311599003|261021123027099003|261021121427099003|260925021911599003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261009221227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: wZ1VI+agbPb/dtN1skPK5LD9+eSd1P+l/D7guj1LXJlalZEciwES4qNjOz27rt4FcgkcLm+KifapK2rkjPcOqloamT31zvRGPjoO9zYjWHphIaIqxkAwViubqjMumd6u+4Y3Qe1BwbOGNeDgwAf7Yxip5xTVmAyHvIh/nNE1C9q/C1So/wd12OUv8IzTKjqA4TJNNfWQCEi/IaAsAgyU5Z5Np0SZakU/ZnaiDtd2FIbSLeNCDcb1GZPR0zBHblsfa1VzIS4c9Kpz2TCxTZ/7dhQU0N4IcCm97hdx4MhKx52csMnRVIVdBljoAVWPeqoKdQ4fmXdqnAYGHjnlRg3veoxIKGf9nIou7swIjRaBNZcrPrQrIWHkarqijzQj4H8iICzalRHSkFJ0+URj4QcqrICvklZv4Uu3+SpeXBIlMYlZwcDJezBOD2MvWM3+3haNZlQSp4LMpo7IpLSkseIsLx9Q7t/Mv3wWQLsVm9hMi3ux46izZpQe3GlxJnBY72cYWd5RQhXZd+uxl5YSXBAo/nDQ/yenAdJ9aPOioxm1Dhv1Ni75+bLjdSFnFZc8Jlj99c2MMw6rKnDcnc6YcN8AKC2WUebjOQ+UqpOx59S7ppAQOVmNfYnMQ0hp1jZeqvTYZXpRFopyCs3h8EfIwiJoigC/dedyP3yBjWc3UR5ZVX75bvKxowld9ZpDNPPxXO+f5qoK/r7pIvsuY071+VuwEA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(261021123027099003)(261021121427099003)(260925021911599003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261009221227099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b69Jm8hEl5pGDhNT385BnL58Ag5wWhaZxZFMih9EC80j4AW1s0yipswK3QFzbrF+hG7x3RDSyCX56iFmAoAm8ptOrqMzIirerUNvFvvZ3lHBBPqpSLX4qmoRm7yEysHHgbJfmx9dJWmmJR4JrB9O4qZlveUaBnAbi3t0PG+7macyXHfnVPs6sVDMemkniC63zv220Vo2xsEzm4WqDIiETIIV4J4vwOa+sADjpHk2kuU5f01keO29l2Mynw840FDpy7ksQubcoZ4sPEmnNha9V3ualEWItcITuA7k+x3o6UoLE4YFqRwaa3/BHy9Geo31i3Q3I+KwOe3k9M/3Sr05FobDLnCX43hANB+3okHv1/5Eob23MFDr/j7YVi5sHti9gDQ70YWhzTkkQIMGDnQcC2iIWqKLA9t0Lb6a5Vr8k9vyfhW4ZB8WSQDJwKYn3Tbt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:28:29.3219 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e43fb12d-17c1-448e-2a55-08df5f664d17
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF0000000A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY0PR12MB154213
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
amdgpu_device_pre_asic_reset() force completes all HW fences while the
engines which were not hung are still running. Their memory can then be
freed while still in use, and they can write an older seq over the force
completed one, so the IB test after the reset times out. Seen on SR-IOV
when a compute ring hangs while gfx is busy.

[how]
At the start of the reset only mark the pending fences as aborted:
-ETIME for the timed out job and -ECANCELED for all others, without
signaling them. Fences which the hardware completes during the reset
then carry the error as well.

Force complete the fences in amdgpu_device_force_complete_fences() once
the engines are stopped: after the reset handler's perform_reset, after
the bare metal ASIC reset, after the SR-IOV FLR, and on a failed reset to
release the waiters. Mode2 doesn't reset VCN/JPEG, those are completed
as before. The rings are selected by fence_drv.initialized, which also
covers KIQ and MES.

The UVD fence is in VRAM, which isn't accessible after a full reset
until the ASIC is posted again. Signal those fences in software only
with amdgpu_fence_driver_force_completion_sw(), and keep the fallback
timer from reading the fence memory during a reset.

v2: force complete after the ASIC reset, not after the suspend
v3: handle the UVD fence in VRAM and the amdgpu_dpm_compute_clocks() wait
v4: signal the UVD fences in software, stop the DPM wait on a reset
v5: fix the DPM wait, UVD fallback timer and fence processing races
v6: set the fence errors before the reset (Lijo, Christian), remove the
    DPM wait in a separate patch (Timur, Christian)

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 143 ++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  91 ++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   4 +
 5 files changed, 185 insertions(+), 67 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 455505cf7762..90cfe3e82f84 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1044,6 +1044,10 @@ void amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
 int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 				 struct amdgpu_reset_context *reset_context);
 
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+					 struct amdgpu_reset_context *reset_context,
+					 bool vram_accessible);
+
 int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 			 struct amdgpu_reset_context *reset_context);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 20245502ccfa..4dc4c349a0e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4971,6 +4971,78 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 	return 0;
 }
 
+static struct dma_fence *
+amdgpu_device_timedout_fence(struct amdgpu_device *adev,
+			     struct amdgpu_reset_context *reset_context)
+{
+	if (reset_context->reset_req_dev == adev && reset_context->job)
+		return &reset_context->job->hw_fence->base;
+
+	return NULL;
+}
+
+/*
+ * Mark the pending fences as aborted before the reset, so that fences which
+ * the hardware still completes during the reset carry the error as well.
+ * They are only signaled by amdgpu_device_force_complete_fences().
+ */
+static void amdgpu_device_set_fence_reset_errors(struct amdgpu_device *adev,
+						 struct amdgpu_reset_context *reset_context)
+{
+	struct dma_fence *fence = amdgpu_device_timedout_fence(adev, reset_context);
+	int i;
+
+	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+		struct amdgpu_ring *ring = adev->rings[i];
+
+		if (!ring || !ring->fence_drv.initialized)
+			continue;
+
+		amdgpu_fence_driver_set_reset_errors(ring, fence);
+	}
+}
+
+/**
+ * amdgpu_device_force_complete_fences - force complete all HW fences for a reset
+ *
+ * @adev: amdgpu_device pointer
+ * @reset_context: amdgpu reset context pointer
+ * @vram_accessible: whether the fence memory in VRAM (UVD) can be accessed
+ *
+ * Called once the engines are stopped, otherwise their memory can be freed
+ * while in use and they can overwrite the force completed seq. A failed
+ * reset still calls it to release the waiters.
+ *
+ * The rings are selected by fence driver, since stopping the engines clears
+ * sched.ready of some of them (KIQ, MES, VPE).
+ *
+ * When VRAM may not be accessible (full or failed reset), the fences in VRAM
+ * (UVD) are only signaled in software.
+ */
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+					 struct amdgpu_reset_context *reset_context,
+					 bool vram_accessible)
+{
+	struct dma_fence *fence = amdgpu_device_timedout_fence(adev, reset_context);
+	int i;
+
+	amdgpu_fence_driver_isr_toggle(adev, true);
+
+	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
+		struct amdgpu_ring *ring = adev->rings[i];
+
+		if (!ring || !ring->fence_drv.initialized)
+			continue;
+
+		if (!vram_accessible && ring->funcs->type == AMDGPU_RING_TYPE_UVD)
+			amdgpu_fence_driver_force_completion_sw(ring, fence);
+		else
+			amdgpu_fence_driver_force_completion(ring, fence);
+	}
+
+	amdgpu_fence_driver_isr_toggle(adev, false);
+}
+
 /**
  * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
  *
@@ -4998,6 +5070,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	/* the VF engines only stop with the FLR done by the host */
+	amdgpu_device_force_complete_fences(adev, reset_context, true);
+
 	amdgpu_ras_clear_err_state(adev);
 	amdgpu_irq_gpu_reset_resume_helper(adev);
 
@@ -5254,61 +5329,15 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
 int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 				 struct amdgpu_reset_context *reset_context)
 {
-	struct amdgpu_job *job = NULL;
-	struct dma_fence *fence = NULL;
 	struct amdgpu_device *tmp_adev = reset_context->reset_req_dev;
 	bool need_full_reset =
 		test_bit(AMDGPU_NEED_FULL_RESET, &reset_context->flags);
 	int i, r;
 
-	if (reset_context->reset_req_dev == adev)
-		job = reset_context->job;
-
 	if (amdgpu_sriov_vf(adev))
 		amdgpu_virt_pre_reset(adev);
 
-	amdgpu_fence_driver_isr_toggle(adev, true);
-
-	if (job)
-		fence = &job->hw_fence->base;
-
-	/* block all schedulers and reset given job's ring */
-	for (i = 0; i < AMDGPU_MAX_RINGS; ++i) {
-		struct amdgpu_ring *ring = adev->rings[i];
-
-		if (!amdgpu_ring_sched_ready(ring))
-			continue;
-
-		/* after all hw jobs are reset, hw fence is meaningless, so force_completion */
-		amdgpu_fence_driver_force_completion(ring, fence);
-	}
-
-	/*
-	 * MES scheduler rings have no drm scheduler, so they are missed by the
-	 * loop above. Realign their polling fence too (one per XCC), otherwise the
-	 * first post-reset submission polls forever on a stale seq. sched.ready is
-	 * only set while the driver owns the ring.
-	 */
-	for (i = 0; i < AMDGPU_MAX_MES_INST_PIPES; i++) {
-		struct amdgpu_ring *mes_ring = &adev->mes.ring[i];
-
-		if (mes_ring->fence_drv.initialized && mes_ring->sched.ready)
-			amdgpu_fence_driver_force_completion(mes_ring, fence);
-	}
-
-	/*
-	 * KIQ rings are polling-fence/no_scheduler like MES, so realign their
-	 * fence too (one ring per XCC), otherwise the first post-reset KIQ
-	 * submission polls forever on a stale seq.
-	 */
-	for (i = 0; i < AMDGPU_MAX_GC_INSTANCES; i++) {
-		struct amdgpu_ring *kiq_ring = &adev->gfx.kiq[i].ring;
-
-		if (kiq_ring->fence_drv.initialized && kiq_ring->sched.ready)
-			amdgpu_fence_driver_force_completion(kiq_ring, fence);
-	}
-
-	amdgpu_fence_driver_isr_toggle(adev, false);
+	amdgpu_device_set_fence_reset_errors(adev, reset_context);
 
 	r = amdgpu_reset_prepare_hwcontext(adev, reset_context);
 	/* If reset handler not implemented, continue; otherwise return */
@@ -5547,6 +5576,10 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 		}
 	}
 
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
+		amdgpu_device_force_complete_fences(tmp_adev, reset_context,
+						    !need_full_reset);
+
 	if (!r && amdgpu_ras_intr_triggered()) {
 		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
 			amdgpu_ras_reset_error_count(tmp_adev,
@@ -5820,8 +5853,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev)) {
 
 		/* Bail out of reset early */
-		if (amdgpu_ras_is_rma(adev))
+		if (amdgpu_ras_is_rma(adev)) {
+			amdgpu_device_force_complete_fences(adev, reset_context, false);
 			return -ENODEV;
+		}
 
 		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
 			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
@@ -5834,12 +5869,22 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 			amdgpu_virt_release_full_gpu(adev, true);
 			goto retry;
 		}
-		if (r)
+		if (r) {
+			/* the FLR may have never happened, still release the waiters */
+			amdgpu_device_force_complete_fences(adev, reset_context, false);
 			adev->asic_reset_res = r;
+		}
 	} else {
 		r = amdgpu_do_asic_reset(device_list, reset_context);
 		if (r && r == -EAGAIN)
 			goto retry;
+		if (r) {
+			/* the ASIC may have never been reset, still release the waiters */
+			list_for_each_entry(tmp_adev, device_list, reset_list)
+				amdgpu_device_force_complete_fences(tmp_adev,
+								    reset_context,
+								    false);
+		}
 	}
 
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index 83bd18f3bfac..e92093f7a489 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -193,18 +193,11 @@ static void amdgpu_fence_schedule_fallback(struct amdgpu_ring *ring)
 		  jiffies + AMDGPU_FENCE_JIFFIES_TIMEOUT);
 }
 
-/**
- * amdgpu_fence_process - check for fence activity
- *
- * @ring: pointer to struct amdgpu_ring
- *
- * Checks the current fence value and calculates the last
- * signalled fence value. Wakes the fence queue if the
- * sequence number has increased.
- *
- * Returns true if fence was processed
+/*
+ * Signal the fences up to the value in the fence memory, or up to the last
+ * emitted fence when the fence memory can't be accessed.
  */
-bool amdgpu_fence_process(struct amdgpu_ring *ring)
+static bool amdgpu_fence_process_seq(struct amdgpu_ring *ring, bool read_mem)
 {
 	struct amdgpu_fence_driver *drv = &ring->fence_drv;
 	struct amdgpu_device *adev = ring->adev;
@@ -212,7 +205,7 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
 
 	do {
 		last_seq = atomic_read(&ring->fence_drv.last_seq);
-		seq = amdgpu_fence_read(ring);
+		seq = read_mem ? amdgpu_fence_read(ring) : drv->sync_seq;
 
 	} while (atomic_cmpxchg(&drv->last_seq, last_seq, seq) != last_seq);
 
@@ -233,9 +226,12 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
 		last_seq &= drv->num_fences_mask;
 		ptr = &drv->fences[last_seq];
 
-		/* There is always exactly one thread signaling this fence slot */
-		fence = rcu_dereference_protected(*ptr, 1);
-		RCU_INIT_POINTER(*ptr, NULL);
+		/*
+		 * amdgpu_fence_driver_force_completion_sw() doesn't update the
+		 * fence memory, so a concurrent caller reading it can move
+		 * last_seq back and walk the same slots.
+		 */
+		fence = xchg(ptr, NULL);
 
 		if (!fence)
 			continue;
@@ -248,6 +244,22 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
 	return true;
 }
 
+/**
+ * amdgpu_fence_process - check for fence activity
+ *
+ * @ring: pointer to struct amdgpu_ring
+ *
+ * Checks the current fence value and calculates the last
+ * signalled fence value. Wakes the fence queue if the
+ * sequence number has increased.
+ *
+ * Returns true if fence was processed
+ */
+bool amdgpu_fence_process(struct amdgpu_ring *ring)
+{
+	return amdgpu_fence_process_seq(ring, true);
+}
+
 /**
  * amdgpu_fence_fallback - fallback for hardware interrupts
  *
@@ -260,6 +272,11 @@ static void amdgpu_fence_fallback(struct timer_list *t)
 	struct amdgpu_ring *ring = timer_container_of(ring, t,
 						      fence_drv.fallback_timer);
 
+	/* the UVD fence is in VRAM, which may not be accessible during a reset */
+	if (ring->funcs->type == AMDGPU_RING_TYPE_UVD &&
+	    amdgpu_in_reset(ring->adev))
+		return;
+
 	if (amdgpu_fence_process(ring))
 		dev_warn(ring->adev->dev,
 			 "Fence fallback timer expired on ring %s\n",
@@ -672,13 +689,15 @@ void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error)
 }
 
 /**
- * amdgpu_fence_driver_force_completion - force signal latest fence of ring
+ * amdgpu_fence_driver_set_reset_errors - mark the pending fences as aborted
  *
- * @ring: fence of the ring to signal
+ * @ring: ring which contains the fences
  * @timedout_fence: fence of the timedout job
  *
+ * Set -ETIME on the timedout fence and -ECANCELED on all other pending fences
+ * of the ring, without signaling them.
  */
-void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
+void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
 					  struct dma_fence *timedout_fence)
 {
 	struct amdgpu_fence_driver *drv = &ring->fence_drv;
@@ -698,11 +717,47 @@ void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 		}
 	}
 	spin_unlock_irqrestore(&drv->lock, flags);
+}
 
+/**
+ * amdgpu_fence_driver_force_completion - force signal latest fence of ring
+ *
+ * @ring: fence of the ring to signal
+ * @timedout_fence: fence of the timedout job
+ *
+ */
+void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
+					  struct dma_fence *timedout_fence)
+{
+	amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
 	amdgpu_fence_write(ring, ring->fence_drv.sync_seq);
 	amdgpu_fence_process(ring);
 }
 
+/**
+ * amdgpu_fence_driver_force_completion_sw - force signal all fences of ring
+ * without accessing the fence memory
+ *
+ * @ring: fence of the ring to signal
+ * @timedout_fence: fence of the timedout job
+ *
+ * For when the fence memory can't be accessed, e.g. the UVD fence in VRAM
+ * after a full ASIC reset. The fence memory must be written again before the
+ * ring is used.
+ */
+void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
+					     struct dma_fence *timedout_fence)
+{
+	/* the fallback timer reads the fence memory */
+	timer_delete_sync(&ring->fence_drv.fallback_timer);
+
+	amdgpu_fence_driver_set_reset_errors(ring, timedout_fence);
+	amdgpu_fence_process_seq(ring, false);
+
+	/* a waiter can have armed it again before its fence was signaled */
+	timer_delete_sync(&ring->fence_drv.fallback_timer);
+}
+
 /*
  * Kernel queue reset handling
  *
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index 8b8cd8f905e1..890c59f38f03 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
 {
 	int ret;
 	struct amdgpu_reset_handler *reset_handler = NULL;
+	struct amdgpu_device *tmp_adev;
 
 	if (adev->reset_cntl)
 		reset_handler = adev->reset_cntl->get_reset_handler(
@@ -270,6 +271,15 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
 	if (ret)
 		return ret;
 
+	/* prepare_hwcontext doesn't stop all engines, only the reset does */
+	if (reset_context->method != AMD_RESET_METHOD_ON_INIT &&
+	    reset_context->reset_device_list) {
+		list_for_each_entry(tmp_adev, reset_context->reset_device_list,
+				    reset_list)
+			amdgpu_device_force_complete_fences(tmp_adev, reset_context,
+							    true);
+	}
+
 	return reset_handler->restore_hwcontext(adev->reset_cntl,
 						reset_context);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 107f4a1e64b2..2379542738ab 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -157,8 +157,12 @@ struct amdgpu_fence {
 extern const struct drm_sched_backend_ops amdgpu_sched_ops;
 
 void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error);
+void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
+					  struct dma_fence *timedout_fence);
 void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 					  struct dma_fence *timedout_fence);
+void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
+					     struct dma_fence *timedout_fence);
 void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
 					     struct amdgpu_fence *guilty_fence);
 
-- 
2.53.0

