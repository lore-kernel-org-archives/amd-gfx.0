Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEF1606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QV8Nwx19
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C5BA10F63A;
	Mon, 14 Dec 2026 13:35:04 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010071.outbound.protection.outlook.com [52.101.201.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17D2110F63A
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:34:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QO8G5fVlcRtT9kzneQtFft02/i80o9yPEwom+qTIqwRtCCMlcdT1u7TCmdbFo4ay4IC32Ia+s2WdvrtjXjKr6NLW5jJ8aM6xWQMARtwZ0xAKsshlAk9KZzWY4ZA0n4KieBy/savjOOj5O1T19Nl1TABrbozv/DN+fhrx5pA/MXz37/mPmncmOOi5B/JglKohgzZuFGgfJNnWUGRUIkeTQFBct2kgV7xAOzlbo1hwCafJmm331OA4vVCJ66gOrZl7ZgrjJWKDy2f1o79zsO2rIVzRrSUt5Bqw2dXXXGTRA9812L5R/yAdV2OEvhDyr8OOR6emUhzjGiyt3tbhFKTZ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+rKQDvEFr5b8X6QmCahaxEfQE9iQmWcy2R83Iqtobss=;
 b=kQmL2s6cjmTaT8kcA4quGmrGdQbd6ceuZDfWQ3K5HdwaOGavv0KERphYCycA9SKlqRmebnsmjVaIbYU6z2Wf7y8ZrwoPtizsiVe5L1xLdPV3KME8Vqq4fFQIIrgy6qef9A1ClleogEJzSEsa8+yV3ePaiKVwxHbIg0MBqS1a/ACLt6gx9kRdMFn/3FPgzEIuPJV+M53CFG/ZKW8gWMYdswSliVQr2nq5TbpfEirQEVmtYgkoZAguNb4czLrlgeWMaAGBpOco7MkGv191SRaw4GoUkq8mV7Em8MOnHKFAndGWwJqZ2AlVQ7+bwmFSxGeUcIvuLjqQWBLDuYeNvfslyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+rKQDvEFr5b8X6QmCahaxEfQE9iQmWcy2R83Iqtobss=;
 b=QV8Nwx19T7pqI+yXrWYjBIOBuQRiRurMR8j7x+BMM+G46d/jChL2IUzg4v9jzEB2JgRsifmMws7Te/E4eB9IjNrddR8GPHz2oWwfyPQUdFKxie2EyldrFUxhlT4lAuJ6EPdlxBMTASLfGT46GQU1JlmIYX8c9cmgt2gVF3TjxHU=
Received: from CH2PR08CA0010.namprd08.prod.outlook.com (2603:10b6:610:5a::20)
 by BY5PR12MB4321.namprd12.prod.outlook.com (2603:10b6:a03:204::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 13:34:49 +0000
Received: from DSM2EPF0000000F.namprd02.prod.outlook.com
 (2603:10b6:610:5a:cafe::67) by CH2PR08CA0010.outlook.office365.com
 (2603:10b6:610:5a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 13:34:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DSM2EPF0000000F.mail.protection.outlook.com (10.167.23.9) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 13:34:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 07:34:48 -0600
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 14 Dec 2026 07:34:47 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <jesse.zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v3] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Date: Mon, 14 Dec 2026 14:34:15 +0100
Message-ID: <20261214133415.34718-1-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000F:EE_|BY5PR12MB4321:EE_
X-MS-Office365-Filtering-Correlation-Id: fe4361bf-e770-4844-5062-08df59e7066f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|36860700016|82310400026|1800799024|11063799006|6133799003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261009221227099003|261022105027099003|261026121527099003|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: gg1H7XgYSHBHe/HhBB9nn9wex/ezK4WyXgissoneK0Rw1PLXVpIgMuxMcxPmbRAd4w3RemAsSFn3F6xlLMMQn9lP49lzDSnjixzJt8IY4mPbTq1Sh5q60VAx6gYRDBg1VaK0cooBOLuVuZ19KY2MfUy8ep687SebIklvomz8GgZIxl5sAFBIPQnNID3W2vKMjdKMBJJcW/3fOZenCe8jtHYLdYBBEyyVy9eRNXARoah4gS5Ssd7+0vMCFuiuI11+5cfZIpQkgK4g87StTS0ZNc45Hej656mFgh/wTL+4cAEuSWEusviGKPnKgBeSckp+FmZ7o0q2gAgo4OIkCk/bhqSBMFbbmIZbOIiF/C7+6IxHCjXwNlM9MP+cZ7hynUf4y+NE2pDEVpakteOu0b/wFgzOjJI+t+0KWenROU7uLIV4czuYw3m6uUuotNOyqy+J7IqbB+KkwB9QL+pABVCqf8SPEEIMO502U/KPRTyCqT/Sxj6ZH5Ile/0/pq8aNWfE7EwrtJ+TpB0k6T0CTszgfucfNwAc+/4g0A3ccCF0HAm9eJXA69B9O7WAUl9SSxtgqLrrjbpU8GbroQcoXsybRFtLscIAquzZFB49sQ6OC71+4EY+L2HaoH23iDRnZj7LWNv0r5u42/0MOY7/JW899Op5v9onk7VUyYz3JACwaj9aJnjO6h4LX243xpXVTrDMlaKfYUz3K+0SrtbSJNnCLA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(36860700016)(82310400026)(1800799024)(11063799006)(6133799003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009221227099003)(261022105027099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ksecyP2N2WsfbvhdT8xGbaNrgGJ/aTNXmiE/cjlGP9/y55czuWCFIeqGg4kj1wH5rrK6Hobc3jaNxzZXXP0aI3uoP0kBftMFPd7Jo/rHLwiTaLRBQz2KPdk4ZGs51WQ43kN5D0FQPd02fPIhjprwrMaeV/E7jW3SfAbGeWe4fNB2TSjcL3CoSd3+bTAC3k4Fzix8WzskPIOI0WuUfG4PO9LiNH7mNXN2xCVDoWzQGrPrakVUTSP1bi3vp2RKM0394MO/mgouF1ZQpU3dOhxX+Sx/MGd59UxXkxPT5xfpngT0q8ph/9SniGXSan1IW6/cgU1Z72nH82VD/85nMkSI3xOUry+M/7NrPy8j8AzXiXsFXlzpKQW1nTApTCBoqQr+N/awkXHQ/jKbC1bI4StrtgW3sSejw+xSNWD06UAiY9pdT4DDRpBk4aoEB6VVLExj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:34:48.9819 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe4361bf-e770-4844-5062-08df59e7066f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4321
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[why]
amdgpu_device_pre_asic_reset() force completes all HW fences before the
engines are stopped. Engines which were not hung keep executing until
the ASIC reset (bare metal) or until the FLR done by the host (SR-IOV).
This has two consequences:

- the fences are signaled while the engines can still access the memory of
  those jobs, so it can be freed or reused while the GPU still uses it.
- the still running engines write an older seq over the force completed
  one. After the reset the first submission emits a pipeline sync waiting
  for sync_seq, which never arrives, the IB test times out and the reset
  fails.

The second one is seen on an SR-IOV VF where a compute ring hangs while
a gfx workload is running: the IB test after the VF FLR fails with
-ETIMEDOUT, accel_working stays false and the reset only succeeds on the
retry.

[how]
Move the force completion into amdgpu_device_force_complete_fences() and
call it only once the engines are stopped and before anything is
reinitialized:

- bare metal, reset handler: in amdgpu_reset_perform_reset() between
  perform_reset and restore_hwcontext, since prepare_hwcontext doesn't
  stop all engines.
- bare metal, default method: in amdgpu_do_asic_reset() after the ASIC
  reset and before amdgpu_device_reinit_after_reset().
- SR-IOV: in amdgpu_device_reset_sriov(), right after the FLR.

Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE), so
the rings are selected by fence_drv.initialized like
amdgpu_fence_driver_hw_fini() does. That single loop over adev->rings also
covers the MES and KIQ rings, so their separate loops are dropped.

The UVD fence is in VRAM, which can't be accessed after a full ASIC reset
until the ASIC is posted again. Skip it after a full reset in
amdgpu_do_asic_reset(), amdgpu_uvd_resume() force completes it during the
resume.

amdgpu_dpm_compute_clocks() waits for the fences of all rings. It's called
from the display and SI UVD/VCE suspend, which now runs before the fences
are force completed, so skip that wait during a reset. It never waited for
anything during a reset before, since all fences were already signaled.

If the reset gives up (SR-IOV RMA, no FLR after the retries, or a failed
bare metal reset) the fences are still force completed so that the
waiters are released.

v2: on bare metal force complete after the actual ASIC reset instead of
    at the end of amdgpu_device_pre_asic_reset(). The mode2
    prepare_hwcontext handlers don't stop all engines and a failed
    amdgpu_device_ip_suspend() leaves them running.
v3: don't touch the UVD fence in VRAM before the ASIC is posted again,
    don't wait for the fences in amdgpu_dpm_compute_clocks() during a
    reset.

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
Testing:
- SR-IOV VF: compute queue hang while gfx workload is running. Without the
  patch the IB test after the VF FLR fails with -ETIMEDOUT and the reset
  only succeeds on the retry. With the patch the first reset succeeds
  and FurMark can be started again.
- Bare metal: mode2 reset (amdgpu.reset_method=3) triggered through
  amdgpu_gpu_recover in debugfs while FurMark is running. Without the
  patch the IB test after the reset fails, with the patch the reset
  succeeds.
- The v3 changes only affect ASICs with UVD or with legacy DPM/powerplay,
  they are not tested.

XGMI (Sashiko): when a hive node fails the ASIC reset, the flush loop in
amdgpu_do_asic_reset() stops at that node and the fences of the other
nodes are force completed while their reset work may still run. That's
the "reset gave up" case, before this patch the fences were signaled even
earlier, before anything was stopped. Flushing all reset works there
isn't safe either: with BACO a node failing amdgpu_device_baco_enter()
never reaches task_barrier_exit(), so the other workers never finish.

UVD on SR-IOV (Sashiko): the UVD fence is still force completed right
after the FLR in amdgpu_device_reset_sriov(). The VF reinit calls hw_init
and not resume for UVD, so amdgpu_uvd_resume() doesn't run and skipping
it there would leave the UVD fences unsignaled. The memory controller of
a VF is owned by the host, which has already reinitialized it when the
FLR completes, so VRAM should be accessible at that point. I haven't
verified that, UVD with SR-IOV only exists on Vega10 VFs.

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 118 ++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |  10 ++
 drivers/gpu/drm/amd/pm/amdgpu_dpm.c        |  15 ++-
 4 files changed, 93 insertions(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 455505cf7762..3bc5df440b64 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1044,6 +1044,10 @@ void amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
 int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 				 struct amdgpu_reset_context *reset_context);
 
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+					 struct amdgpu_reset_context *reset_context,
+					 bool skip_vram_fences);
+
 int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 			 struct amdgpu_reset_context *reset_context);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 20245502ccfa..413f00add950 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4971,6 +4971,53 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 	return 0;
 }
 
+/**
+ * amdgpu_device_force_complete_fences - force complete all HW fences for a reset
+ *
+ * @adev: amdgpu_device pointer
+ * @reset_context: amdgpu reset context pointer
+ * @skip_vram_fences: skip the rings with the fence in VRAM (UVD)
+ *
+ * Must only be called once the engines are stopped. Signaling a fence while
+ * the engine is still executing lets the memory it uses be freed or reused,
+ * and the engine can still write an older seq over the force completed one.
+ *
+ * Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE...), so
+ * select them by fence driver like amdgpu_fence_driver_hw_fini() does. This
+ * also covers the MES and KIQ rings, which have no drm scheduler but use the
+ * fence for polling.
+ *
+ * After a full ASIC reset VRAM can't be accessed before the ASIC is posted
+ * again, so @skip_vram_fences must be set there. amdgpu_uvd_resume() then
+ * force completes the UVD fence once VRAM is accessible.
+ */
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+					 struct amdgpu_reset_context *reset_context,
+					 bool skip_vram_fences)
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
+		if (skip_vram_fences && ring->funcs->type == AMDGPU_RING_TYPE_UVD)
+			continue;
+
+		amdgpu_fence_driver_force_completion(ring, fence);
+	}
+
+	amdgpu_fence_driver_isr_toggle(adev, false);
+}
+
 /**
  * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
  *
@@ -4998,6 +5045,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	/* the VF engines only stop with the FLR done by the host */
+	amdgpu_device_force_complete_fences(adev, reset_context, false);
+
 	amdgpu_ras_clear_err_state(adev);
 	amdgpu_irq_gpu_reset_resume_helper(adev);
 
@@ -5254,62 +5304,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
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
@@ -5547,6 +5549,10 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 		}
 	}
 
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
+		amdgpu_device_force_complete_fences(tmp_adev, reset_context,
+						    need_full_reset);
+
 	if (!r && amdgpu_ras_intr_triggered()) {
 		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
 			amdgpu_ras_reset_error_count(tmp_adev,
@@ -5820,8 +5826,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev)) {
 
 		/* Bail out of reset early */
-		if (amdgpu_ras_is_rma(adev))
+		if (amdgpu_ras_is_rma(adev)) {
+			amdgpu_device_force_complete_fences(adev, reset_context, false);
 			return -ENODEV;
+		}
 
 		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
 			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
@@ -5834,12 +5842,22 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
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
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index 8b8cd8f905e1..85960b49abc1 100644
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
+							    false);
+	}
+
 	return reset_handler->restore_hwcontext(adev->reset_cntl,
 						reset_context);
 }
diff --git a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
index 50ab2b690e7d..a563f88566bf 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_dpm.c
@@ -589,10 +589,17 @@ void amdgpu_dpm_compute_clocks(struct amdgpu_device *adev)
 	if (adev->mode_info.num_crtc)
 		amdgpu_display_bandwidth_update(adev);
 
-	for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
-		struct amdgpu_ring *ring = adev->rings[i];
-		if (ring && ring->sched.ready)
-			amdgpu_fence_wait_empty(ring);
+	/*
+	 * During a reset the fences of a hung ring are only force completed
+	 * after the ASIC reset, waiting for them here would never return.
+	 */
+	if (!amdgpu_in_reset(adev)) {
+		for (i = 0; i < AMDGPU_MAX_RINGS; i++) {
+			struct amdgpu_ring *ring = adev->rings[i];
+
+			if (ring && ring->sched.ready)
+				amdgpu_fence_wait_empty(ring);
+		}
 	}
 
 	mutex_lock(&adev->pm.mutex);
-- 
2.53.0

