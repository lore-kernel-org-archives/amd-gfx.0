Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC1E606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 14:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eYJ5F05k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1143F10E97A;
	Fri, 11 Dec 2026 14:13:52 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013061.outbound.protection.outlook.com
 [40.93.196.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B35E910E97A
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 14:13:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qqIjiZAfDuQ480naloxRZbWc2O4DxHqyOO3GJL/yyzmVJmzL0dbUFIHHC/P7cqalTteRV6PktVcoIbqMbV7XJqPdQvg4Serb4adYi7q+evbW190KRf3o4tWYt+SZDx65X8kVG9lGJTaiDpLzg0anmZMKt+L/iS3WmJXxEf/ELxV+pwjs/PnXRZDC9mXarqRkDx+rkpgRdOV5g9CzOXzd4DKu1SvnRb8pEleLfgCHo1n6o1jt0ne90+iMV4v2xrhaVj/fnKm/FEEU60XoTQn/Yzubw+VL3kmv5JVv2G5WMxuVrhG6HP4KZZ7BnKgWNEP+pCjItDBRM1BW2r5LSpI/Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8zuYuuUfQpcsvbx+nSz523YqfV6sGZakqTdCNr3uWjw=;
 b=Y2hBope3beJOUSUmGpkccaTHiKhN2CSEpspHEtt13C06O5sWxN2/PWFwOWBgO780SiunSE0toNJl6JHKtBn0vnercX77HxjYmHJP52FIEyH+MHVEE1DpRSY+2b9dyQg+ZXYBS2hLSbJYkzJJYK9/XbZ+Nhr9/iILZXvTa0H0y96S9TU46OSP5JhyJSSPXJICIr92kyC1vEiyiuceDYCueSxfRgABbFT+jmqTyDBhha/cR0COFA7SlHxM5/ytqfyzwK+ouWwhHq9prutRKUegCV1UDhJi4GHlpA2ggWifsIND8BwPYtkxrUSuQ1PkPFAYCK5pGCLaE5z3xM3PsVsPXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8zuYuuUfQpcsvbx+nSz523YqfV6sGZakqTdCNr3uWjw=;
 b=eYJ5F05kQtGTNGYupq6jTlTUC9iMSyqgkWvuprj4iKGn+QBPxu2uU+q4+nvsPFRJ/v3RrYVAMkELZJGX+NsjnUqms5KYmHyOtSUro1xQCRhbmCfEkBv9xOrro0brRr28HRVXu+C5qQNT1VluoyxG922ntcdIwiaG+Y0PszCFHN4=
Received: from CY5PR15CA0185.namprd15.prod.outlook.com (2603:10b6:930:81::24)
 by LV3PR12MB9330.namprd12.prod.outlook.com (2603:10b6:408:217::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 14:13:38 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:930:81:cafe::a) by CY5PR15CA0185.outlook.office365.com
 (2603:10b6:930:81::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 14:13:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:13:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 08:13:36 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 08:13:36 -0600
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 satlexmb08.amd.com (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Fri, 11 Dec 2026 08:13:35 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH] drm/amdgpu: force complete HW fences only after the engines
 are stopped
Date: Fri, 11 Dec 2026 15:12:41 +0100
Message-ID: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|LV3PR12MB9330:EE_
X-MS-Office365-Filtering-Correlation-Id: 43d069a2-718b-46d6-3434-08df5790f33b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|261009221227099003|6133799003|18002099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: V3zm/fFMOeOrkoqGolLtOJhsknsEf5SCyXflWJhGdnuV9QEOXK/3njwyn3xHOBzzu9QtoQP2QJNEfEOI4i5nsMSWi4VUZ85pgc9FuBnMFN4fy34ZCpSawyZjXuVhxXSGjMjYYv2Q7xN3qYRGJ3nKhpKu2to46IC4Q4xi35VHalXh4y/YV1JTa/s9KAxUxzs8fUhIyXctoMp6PSUTo2y3fm3BF3Fi7s6wPwCUR8nwWmiMq9h0dxLuyMPFnf1Aqla2qFvSjC+2G0cx0YfTAgZICut72wzpihx58i+BUG4O+rgoPdAUbauEqE0iQAqueNPFO8EPTleY8TXtDN/8NxYDvmwrQNPKpY4juZZ7O8vadrkKipqZ6p2Op3JPkgAXoW/xe06stExgV5Ez15Y2koSxfyl+ZwzoRkLmmBqKmmZCtnckGb/io9UCBpzBrkJf4qPn+K2K4O42SPULwsTkcLgQdWvksoopDYlk8921IThdZY1hBaRSPafBWyuIhwp04Jzc2AeUXBuIijXlx3nCbbuRE1sTAD+KI0FwDlYVLq9dZ7Pzh+oNDGevw0LCezgzMRLdH9jimRr9cxSfNmm7CwUiEtDl9fdQN2QjRa7kVQ08k6k+TYpd9AnHTeV2VHX+i8jeDDpDxEBN7/+CA6D0DZ96SLv14gteDE01xvy86st8bgrM06mRb3FeuRKkcESzrfiTGg7fM+W1HTQG6jd/FvncYQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(261009221227099003)(6133799003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ymXhqfI8bcfx+mbRd9itx/t+0qqtEo2CJXuICHap1xeotFR0NpFOz8POx5bSB+66mtU8DROrbTk6SQG5bZEmTWBIcjnyzRlgT90eKKM3GqL3cTTWHrhZeG3srbfNAF71680RKPxMLM9pYz+4FFBsWR17tUXfvAkHErHIOQw3FTZjhc1be1Ay8QssGQybWTS0yR7LaRwBygz9yXicQpSgiKKy5FvBkj4wrwNBw+mR4ZlMrKoPADTZMfklheB5i/LiRSPKDJacfK1UbSb2tdd1gsRPDHNOfHNBlh1CUTVgVBuhJVRnLVYoFWQFC8OeEr+wDDeyFE/1JE6qGH4uosdTpdmNhYhUFi8m1CoR7HGqGmDB7uTkxqGoexfRqDvAtEB5RPo2F7wdxhkKKZHFcenC2xJECL4oVz7dO6Slo+3XYRz3uDVcz8rORTvQEaieJybi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:13:37.6189 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 43d069a2-718b-46d6-3434-08df5790f33b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9330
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[why]
amdgpu_device_pre_asic_reset() force completes all HW fences before the
engines are stopped. Engines which were not hung keep executing until
amdgpu_device_ip_suspend() (bare metal) or until the FLR done by the host
(SR-IOV). This has two consequences:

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
call it only once the engines are stopped:

- bare metal: at the end of amdgpu_device_pre_asic_reset(), after the reset
  handler prepare_hwcontext or amdgpu_device_ip_suspend().
- SR-IOV: in amdgpu_device_reset_sriov(), right after the FLR.

Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE), so
the rings are selected by fence_drv.initialized like
amdgpu_fence_driver_hw_fini() does. That single loop over adev->rings also
covers the MES and KIQ rings, so their separate loops are dropped.

If the SR-IOV reset gives up (RMA or no FLR after the retries) the fences
are still force completed so that the waiters are released.

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 105 +++++++++++----------
 1 file changed, 54 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 20245502ccfa..98afaa641d75 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4971,6 +4971,44 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 	return 0;
 }
 
+/**
+ * amdgpu_device_force_complete_fences - force complete all HW fences for a reset
+ *
+ * @adev: amdgpu_device pointer
+ * @reset_context: amdgpu reset context pointer
+ *
+ * Must only be called once the engines are stopped. Signaling a fence while
+ * the engine is still executing lets the memory it uses be freed or reused,
+ * and the engine can still write an older seq over the force completed one.
+ *
+ * Stopping the engines clears sched.ready of some rings (KIQ, MES, VPE...), so
+ * select them by fence driver like amdgpu_fence_driver_hw_fini() does. This
+ * also covers the MES and KIQ rings, which have no drm scheduler but use the
+ * fence for polling.
+ */
+static void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+						struct amdgpu_reset_context *reset_context)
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
+		amdgpu_fence_driver_force_completion(ring, fence);
+	}
+
+	amdgpu_fence_driver_isr_toggle(adev, false);
+}
+
 /**
  * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
  *
@@ -4998,6 +5036,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	/* the VF engines only stop with the FLR done by the host */
+	amdgpu_device_force_complete_fences(adev, reset_context);
+
 	amdgpu_ras_clear_err_state(adev);
 	amdgpu_irq_gpu_reset_resume_helper(adev);
 
@@ -5254,68 +5295,20 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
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
 		r = 0;
 	else
-		return r;
+		goto out;
 
 	/* Don't suspend on bare metal if we are not going to HW reset the ASIC */
 	if (!amdgpu_sriov_vf(adev)) {
@@ -5340,6 +5333,11 @@ int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 				  &reset_context->flags);
 	}
 
+out:
+	/* a VF only stops executing with the FLR, see amdgpu_device_reset_sriov() */
+	if (!amdgpu_sriov_vf(adev))
+		amdgpu_device_force_complete_fences(adev, reset_context);
+
 	return r;
 }
 
@@ -5820,8 +5818,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev)) {
 
 		/* Bail out of reset early */
-		if (amdgpu_ras_is_rma(adev))
+		if (amdgpu_ras_is_rma(adev)) {
+			amdgpu_device_force_complete_fences(adev, reset_context);
 			return -ENODEV;
+		}
 
 		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
 			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
@@ -5834,8 +5834,11 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 			amdgpu_virt_release_full_gpu(adev, true);
 			goto retry;
 		}
-		if (r)
+		if (r) {
+			/* the FLR may have never happened, still release the waiters */
+			amdgpu_device_force_complete_fences(adev, reset_context);
 			adev->asic_reset_res = r;
+		}
 	} else {
 		r = amdgpu_do_asic_reset(device_list, reset_context);
 		if (r && r == -EAGAIN)
-- 
2.53.0

