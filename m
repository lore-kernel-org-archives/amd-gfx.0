Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F52606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HiQzVIX7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D415710EDAF;
	Tue, 15 Dec 2026 21:34:59 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011064.outbound.protection.outlook.com [40.107.208.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A35710E2D9
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:34:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cfsgfZ+08FAF5iA81gaakwB1c1cATIRccprUduJ7KPpizw1MRPy2zm2P2usiycCRbQo97LU5dxHoBKgYgnP+3OW44oGksx6Fk936RSmsBKyyKK6ktJFGa/yRLirCNUfUBpqEzdkHw7ulQrSNRj1BG0xRjw9Awakvs/tv8f8P0/8Ffrqo49dbjKY0OjgdDbZmlp34IjLSMHo93YPRp0s9NyW7HrTzIfGp35PjhvkUEhewKoDz9JDFcMMwfdsG686WFZADIYooroQm7WLsHfZbScY2bQv4WkpvkQgneVKjDDwtY5MLrmcnZ8WPMVjujjk9CsR2wPebkR2ha4ZrFY4+qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wYNpONeig+4o53zqW5fc2pmjfpR1PHZazbw3MeCIY+8=;
 b=uvFsr0vYAvzruBIjNF+Yh0XasZrJPP6v+owh+V1bcgUQDu8H0xm+20zXBlQ4ZpnOGESMP51Z6hGpPU/fumNCh/fcIEg+tyTgtnfHCMPedtS6sigQ4+hdXZ9SgMexhie1leKln+hbLyoqfJvSyQljJzU1Myu2Z8aS0xlWdusNNghzP46isIldnsjQklVrEeY1WROwzj8HjZZQBlbLFrBu+N3cRDfTt+hup5w7zY9///xfPlLC/beOmcX8ZD7xnK2Ne/TPq1cdhHAwUgIv5cPfgyM/jRgZV9rfqFvkO50SR4rNHWK7ILUA18u8zaazMVLtdFVMSiVe3kKlZ3TNZR2QUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wYNpONeig+4o53zqW5fc2pmjfpR1PHZazbw3MeCIY+8=;
 b=HiQzVIX77dRmznLTMWLl2aO3RsE1HAUloBwWR2R7lP3c9PIA7KQcG2R828DUarf23Kgw3xRm0RygqHRHqbkPH1z9ZrW5s+oXpXuCJQh9PhQHbo3wpI1j2icOHnU9tM4Bb63ZDsm2XLmhuY4QbhI96HObYx1OAZEBiM9NSM1YUJY=
Received: from SJ0PR03CA0212.namprd03.prod.outlook.com (2603:10b6:a03:39f::7)
 by IA5PR12MB999300.namprd12.prod.outlook.com (2603:10b6:208:608::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:34:47 +0000
Received: from PH1PEPF00062F2D.namprd03.prod.outlook.com
 (2603:10b6:a03:39f:cafe::5e) by SJ0PR03CA0212.outlook.office365.com
 (2603:10b6:a03:39f::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 21:34:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F2D.mail.protection.outlook.com (10.167.243.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 21:34:46 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 15:34:46 -0600
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 15 Dec 2026 15:34:45 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Lijo Lazar
 <lijo.lazar@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v4] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Date: Tue, 15 Dec 2026 22:34:04 +0100
Message-ID: <20261215213404.26293-1-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
References: <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2D:EE_|IA5PR12MB999300:EE_
X-MS-Office365-Filtering-Correlation-Id: 24406d56-84e0-4f0f-8337-08df5af33dcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|18002099003|22082099003|261009221227099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Ssg3miDj3rUAFK+FpNr81DlUZt4ybs2A/161xvazGjKHZkiO6U4k8OZvVEwKvPfbwOMxRYCwX923h2MjS2ZXbbcgoxO+YyiQtLt/oCrAi+K1wJAMKMXMRyt5jVEx0HMYGDnlyYvwf5l16Kr3TGQZdxiQnQZ1x2YZq6llntUsoWrpRZ7D415HpsJqJRrB2FelmggIWM+5hpUozd+3zJlgWme6yCKbmRv5ottyS73GpWzWrrNzzvc2YENqaCPDbab63fswAP7YpNHqXDKgEYUozNRsPrYKTqKt6lrXrI6F74Au54xu7eW5X62kG3F++5bWf6qQFEJVgRK9dII+Kr/wbqXYLAusdrsvVSwyPVWfYQpb3D8uOU/w5yUH5pBd2otGrPG4DAaw3Z/Nu5PkRm2jEdg1/O1GacR2N8sRT4qyJVP24WLFXJ3VF1ClCCztHQZZps+rHdjJbdMrZxZgNM2+5f68dwzZvDqevLQxZe2jCfM4EH8SuqGr8o0rmbB3LfLXDeBt3BYmg6CmbXTmlDWWn6EJ/d3wrjDlER7QwrqU1rP/xeDUfJ4BBO6SGg5QCzJJ8lB5lSJM1vTiVUkPCE+iyAu34WXQwKNN6aBsb3ItWD6+jo8iHkD4sJvCnhSgbMqHAP7LITyZCJf6au+hBAOcskoCFufyKMMFcPxPpELngMNo6/olierNNeB9L3qqRfIMfaHu1dllTyd6j7PIRq2bvA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(18002099003)(22082099003)(261009221227099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MXKbBLzYxhbHYnZpZbXYD59TQvgqQ9+/mwQXrRs2MD6vgY7CpAJCDh4bxRPmf7xmYm7rcqOTCOKQ2qoNBNQkbMXUYNKfi6zsgiR55dMxfQWhIDSs5VEeoaxZ7nx0JO+1uVJ4tgenQRbD5kS0AlX9QAtyz6Sf/DADQCjVY/CmaS84/oVuRrhVyfONquW0eFV4vxGoEcK/+qyQSdl8LIhwNr8asd/ytY1MgueU9wK4/mHw4+DM6p+Sg/UdsHaORlxWe521RQlBJKbzUgQ0WEhyOU6S72pAeZGTAkiPmtyA1zLr+92Qvso2c+La/PuQ589Ikvc0b/Qtzkl53svKjjwx4I4wOUnMCQuyw2b+BsaQi0Rn35cj5JzoH2VoAfY24ypzOVEmH8BPYsNDaPpO+FvNpYdG19f7w/fNxR/37OtB+1ipGZXKgzD9L+byKcAh8UxZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:34:46.9656 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24406d56-84e0-4f0f-8337-08df5af33dcd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR12MB999300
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

[why]
amdgpu_device_pre_asic_reset() force completes all HW fences while the
engines which were not hung are still running. The memory of those jobs
can then be freed or reused while the GPU still uses it, and the running
engines can write an older seq over the force completed one. The first
submission after the reset then waits for a seq which never arrives and
the IB test times out. Seen on SR-IOV when a compute ring hangs while
gfx is busy.

[how]
Move the force completion into amdgpu_device_force_complete_fences() and
call it once the engines are stopped:
- reset handler: between perform_reset and restore_hwcontext
- default bare metal reset: after the ASIC reset
- SR-IOV: right after the FLR
- failed reset: still, so that the waiters are released

Select the rings by fence_drv.initialized, which also covers KIQ and MES.

The UVD fence is in VRAM, which isn't accessible after a full reset
until the ASIC is posted again, so signal those fences in software only
with the new amdgpu_fence_driver_force_completion_sw().

amdgpu_dpm_compute_clocks() must not block the reset by waiting for the
fences of a hung ring, so stop waiting there once a reset starts.

v2: force complete after the ASIC reset, not after the suspend
v3: handle the UVD fence in VRAM and the amdgpu_dpm_compute_clocks() wait
v4: signal the UVD fences in software, stop the DPM wait once a reset
    starts (Christian)

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
Testing:
- Bare metal (v4): mode2 reset through amdgpu_gpu_recover while FurMark
  runs. Without the patch the IB test after the reset fails.
- SR-IOV (v2, same path in v4): compute hang while FurMark runs. Without
  the patch the IB test after the FLR fails.
- UVD and legacy DPM are not tested. Timur, could you give it a try on
  an older generation?

Sashiko points not changed in the code:
- XGMI: if a hive node fails the reset, the other nodes may still be
  resetting when their fences are signaled. Before this patch they were
  signaled even earlier, and flushing all reset works can hang with BACO.
- UVD on SR-IOV: the fence memory is still written after the FLR, VRAM
  of a VF should be accessible then (not verified, Vega10 only).
- UVD saved_bo: a reset during suspend restores the old fence value, as
  it did before this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 115 ++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 102 +++++++++++++-----
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   3 +
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  13 ++-
 6 files changed, 170 insertions(+), 77 deletions(-)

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
index 20245502ccfa..a6c40249dd59 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4971,6 +4971,50 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 	return 0;
 }
 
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
+	struct dma_fence *fence = NULL;
+	int i;
+
+	if (reset_context->reset_req_dev == adev && reset_context->job)
+		fence = &reset_context->job->hw_fence->base;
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
@@ -4998,6 +5042,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	/* the VF engines only stop with the FLR done by the host */
+	amdgpu_device_force_complete_fences(adev, reset_context, true);
+
 	amdgpu_ras_clear_err_state(adev);
 	amdgpu_irq_gpu_reset_resume_helper(adev);
 
@@ -5254,62 +5301,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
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
-
 	r = amdgpu_reset_prepare_hwcontext(adev, reset_context);
 	/* If reset handler not implemented, continue; otherwise return */
 	if (r == -EOPNOTSUPP)
@@ -5547,6 +5546,10 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 		}
 	}
 
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
+		amdgpu_device_force_complete_fences(tmp_adev, reset_context,
+						    !need_full_reset);
+
 	if (!r && amdgpu_ras_intr_triggered()) {
 		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
 			amdgpu_ras_reset_error_count(tmp_adev,
@@ -5820,8 +5823,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev)) {
 
 		/* Bail out of reset early */
-		if (amdgpu_ras_is_rma(adev))
+		if (amdgpu_ras_is_rma(adev)) {
+			amdgpu_device_force_complete_fences(adev, reset_context, false);
 			return -ENODEV;
+		}
 
 		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
 			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
@@ -5834,12 +5839,22 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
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
index 83bd18f3bfac..2d690c5bdfab 100644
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
 
@@ -248,6 +241,22 @@ bool amdgpu_fence_process(struct amdgpu_ring *ring)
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
@@ -275,24 +284,41 @@ static void amdgpu_fence_fallback(struct timer_list *t)
  * Returns 0 if the fences have passed, error for all other cases.
  */
 int amdgpu_fence_wait_empty(struct amdgpu_ring *ring)
+{
+	long r = amdgpu_fence_wait_empty_timeout(ring, MAX_SCHEDULE_TIMEOUT);
+
+	return r < 0 ? r : 0;
+}
+
+/**
+ * amdgpu_fence_wait_empty_timeout - wait for all fences to signal with timeout
+ *
+ * @ring: ring index the fence is associated with
+ * @timeout: timeout in jiffies
+ *
+ * Wait for all fences on the requested ring to signal (all asics).
+ * Returns the remaining timeout if the fences have passed, 0 on timeout,
+ * error for all other cases.
+ */
+long amdgpu_fence_wait_empty_timeout(struct amdgpu_ring *ring, long timeout)
 {
 	uint64_t seq = READ_ONCE(ring->fence_drv.sync_seq);
 	struct dma_fence *fence, **ptr;
-	int r;
+	long r;
 
 	if (!seq)
-		return 0;
+		return timeout ? timeout : 1;
 
 	ptr = &ring->fence_drv.fences[seq & ring->fence_drv.num_fences_mask];
 	rcu_read_lock();
 	fence = rcu_dereference(*ptr);
 	if (!fence || !dma_fence_get_rcu(fence)) {
 		rcu_read_unlock();
-		return 0;
+		return timeout ? timeout : 1;
 	}
 	rcu_read_unlock();
 
-	r = dma_fence_wait(fence, false);
+	r = dma_fence_wait_timeout(fence, false, timeout);
 	dma_fence_put(fence);
 	return r;
 }
@@ -671,15 +697,8 @@ void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error)
 	spin_unlock_irqrestore(&drv->lock, flags);
 }
 
-/**
- * amdgpu_fence_driver_force_completion - force signal latest fence of ring
- *
- * @ring: fence of the ring to signal
- * @timedout_fence: fence of the timedout job
- *
- */
-void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
-					  struct dma_fence *timedout_fence)
+static void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
+						 struct dma_fence *timedout_fence)
 {
 	struct amdgpu_fence_driver *drv = &ring->fence_drv;
 	unsigned long flags;
@@ -698,11 +717,44 @@ void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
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
index 107f4a1e64b2..c15eb8d8010e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -159,6 +159,8 @@ extern const struct drm_sched_backend_ops amdgpu_sched_ops;
 void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error);
 void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 					  struct dma_fence *timedout_fence);
+void amdgpu_fence_driver_force_completion_sw(struct amdgpu_ring *ring,
+					     struct dma_fence *timedout_fence);
 void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
 					     struct amdgpu_fence *guilty_fence);
 
@@ -176,6 +178,7 @@ int amdgpu_fence_emit_polling(struct amdgpu_ring *ring, uint32_t *s,
 			      uint32_t timeout);
 bool amdgpu_fence_process(struct amdgpu_ring *ring);
 int amdgpu_fence_wait_empty(struct amdgpu_ring *ring);
+long amdgpu_fence_wait_empty_timeout(struct amdgpu_ring *ring, long timeout);
 signed long amdgpu_fence_wait_polling(struct amdgpu_ring *ring,
 				      uint32_t wait_seq,
 				      signed long timeout);
diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
index 50ab2b690e7d..9e62dfc77a76 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
@@ -591,8 +591,17 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
 
 	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
 		struct amdgpu_ring *ring = adev->rings[i];
-		if (ring && ring->sched.ready)
-			amdgpu_fence_wait_empty(ring);
+
+		if (!ring || !ring->sched.ready)
+			continue;
+
+		/*
+		 * Don't block a reset, the fences of a hung ring are only force
+		 * completed after the ASIC reset.
+		 */
+		while (!amdgpu_in_reset(adev) &&
+		       !amdgpu_fence_wait_empty_timeout(ring, msecs_to_jiffies(10)))
+			;
 	}
 
 	mutex_lock(&adev->pm.mutex);
-- 
2.53.0

