Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35204606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 08:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hfUD/IAK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C19C110E1A3;
	Mon, 14 Dec 2026 08:02:46 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012061.outbound.protection.outlook.com [52.101.53.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB68010E9C7
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:02:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O08HUGmV1HkvL9BEEpt+9EFZhW6U2GN1vxWWqJPqdiDkOM8WKTosA0xWkK9raLum8oe9O9vVrUL1S+nDHOMHGFAZ0Bz2MPyENxpKv09ltRw1kd1M4p5lOPuTia4/kEkayj2b9UsT6WEbyyVWrAW0qRHV3jS/L3futflJePjewBKFU8QeK28CnlOdY+HLGUIZRfeWkC8JmymbqUGS0KXwpjzNGpAoRbfmsuahfSvLYzWdyx38jjZO110K2IM7qcLj/heKF2bFBHZUPhkteEz+YefN2ciOYBhmG8uJdI3ODbKNkDaMGxLvTsWvGHeWzmC8PHOIf0QEBlautJj2AVdycQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+BlYfv6AhAoV0vozo8R6szDXnUqkf/0MXYVpSD/T1Lk=;
 b=NR/Or/uW7DHbOKjV8aXillv87yP2nH2dTqiOWCr3nVDGb1xAYVsdBWFzSI/MTBPsX3Xv/7BA7LbyH5pZHkiKr2DdLhyFTOqGuyhZSGVYKbEdJYycahfs+DsAHVbItljMqQLka9UxK5rxMXhsNQKGwCJP8PhjBmo/69A9XIchHaF7q6VExkjALaoE7+1I2N4O+WopMwpZo4hvMJTVXFOWP4z8s+IP9hlDKiY3F3u+9Oyz7B6kfnAG94dZzceISS+VSeytsTJt3O4Du47jha7eWpP2hd6dKshxK8tjBZXGcGkWCOs/Mx/gplrmaVelCIUM7t8Ztje8qh0A/ezenZRi8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+BlYfv6AhAoV0vozo8R6szDXnUqkf/0MXYVpSD/T1Lk=;
 b=hfUD/IAKMEkMg+XI5Q2OjckSHSXUqykVgpkFK34druRF2bNGu5y63o6c8iZNIE3jBbGNwKaV9bdSfWC4wcKGKyGVF7zzIb/nGsZfkA5WyrH/qsY6eZdoNlGBGhiBQsFwB1JdwKFUot6Tm9RJ4VQUuFk2WAlHGacnbTGGb3FejXs=
Received: from SJ0PR05CA0185.namprd05.prod.outlook.com (2603:10b6:a03:330::10)
 by SJ2PR12MB9209.namprd12.prod.outlook.com (2603:10b6:a03:558::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:02:34 +0000
Received: from PH7PEPF00000012.namprd21.prod.outlook.com
 (2603:10b6:a03:330:cafe::17) by SJ0PR05CA0185.outlook.office365.com
 (2603:10b6:a03:330::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 14
 Dec 2026 08:02:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF00000012.mail.protection.outlook.com (10.167.243.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 08:02:33 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 02:02:33 -0600
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Mon, 14 Dec 2026 02:02:32 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <jesse.zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v2] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Date: Mon, 14 Dec 2026 09:01:58 +0100
Message-ID: <20261214080158.260301-1-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
References: <20261211141241.23975-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000012:EE_|SJ2PR12MB9209:EE_
X-MS-Office365-Filtering-Correlation-Id: 30b1d65d-f524-46cb-c911-08df59b89c22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|261009221227099003|6133799003|22082099003|18002099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: qluD8GarZGzFr3kkFV1T/Ql3D/kugEmJojsYkcRK/pmPd1wduIXxJqWDWtfmFvvHVTTvfgbWk7U0hh/h/EbOx5w+ooAJQ9mLlEhRGdEiPNcWgy3Dg3ZGrIgoOi/S/u8Dz11m80RMyz0Z2zlj1G6dItKaUNURf9cHpMGpj4dWQPTStS3cdtW737wyusOmCJar+OACoKv2rO7RTc9yw6vPk58w2yLh8XBzuSfhux8AFtb32qCqfW+O+aAYr22Q2Vv68c5VhSLGGbcKaFZp73H1IsOmwsx8w+I5G00igHXVbV452jHWP5V4/4kD+mpGZ3XNe5Sqxfwbc8BFet4hTVE5+EMjfcm2bMSeV4evajxr0WdySfbs/lwuiumE7dHybNZDHF/F4rsz+Lz7KqmIkj8UARq+ZXmlzWX/ETvSID9uLdEE2ownA6dzN67lZIMaeu4v0byz5FR2ZiyA0LTZpkjFDgajAQFiU3hJv3OIS80c4BEIQg+XL1ijjITwrgXRMvBFgQ3JP3knaPSfYJoGWK6TeeQfHVqyqB8BRuW2Ie6tzpn1L0vp3Q/acGWZGxsujWScNKToNy3OPzJvpW81InaC7mFjSKqNUwM4lNfuR3rZRkNkIBOozUUDyuzEef0/80H1ARHo28FclK41T+6H0ylyEmU5fGAm1ntw7B9M5Gan/Bs=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(261009221227099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ln/pUEOvtrTyS1T4x6RiSDpCJ8w9xlHVpyuRDzbTY/rRwUEhAG63m3oLuG4VXlpjsv8BVEkL78lO08JnBcAoHP/MQXy96QGhlwWOJJexw/pQppAqxWKUPFCPflyieddqkYtN/vxX9DxA2QL9IEySFSElT44hs6bXodc+HI0977O4JdlLOJxl5Pvvs5Egzj+UEUz51gjONpS3HMkq59WGUzE0xYI4uqlj2YrCyEpaM7fuTa30P0iBiTmR0nzra6FcCjcGATJpuUOVLiuDCwQP6gZGvgZFc5Ien/GQCrO33XnogmjNpsVHdnx8kTxRdxp4xgR5f7O/iCMaXPUTLH+NrpQykdndcTHbRF3cn91yInGcB8cDs6AWhmGG6GouyIdBNQkvnIC6GpO2mXjzYLpRBRBOGWTMW7XDd8yUSi3+1YbFifM2QPyR3dZ9JxA6NHmG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:02:33.7575 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 30b1d65d-f524-46cb-c911-08df59b89c22
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000012.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9209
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

If the reset gives up (SR-IOV RMA, no FLR after the retries, or a failed
bare metal reset) the fences are still force completed so that the
waiters are released.

v2: on bare metal force complete after the actual ASIC reset instead of
    at the end of amdgpu_device_pre_asic_reset(). The mode2
    prepare_hwcontext handlers don't stop all engines and a failed
    amdgpu_device_ip_suspend() leaves them running.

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

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 106 +++++++++++----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |   9 ++
 3 files changed, 68 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 455505cf7762..0cb9af89c692 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1044,6 +1044,9 @@ void amdgpu_device_set_sriov_virtual_display(struct amdgpu_device *adev);
 int amdgpu_device_pre_asic_reset(struct amdgpu_device *adev,
 				 struct amdgpu_reset_context *reset_context);
 
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+					 struct amdgpu_reset_context *reset_context);
+
 int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 			 struct amdgpu_reset_context *reset_context);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 20245502ccfa..d0b46fb336a5 100644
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
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+					 struct amdgpu_reset_context *reset_context)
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
 
@@ -5254,62 +5295,14 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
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
@@ -5547,6 +5540,9 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 		}
 	}
 
+	list_for_each_entry(tmp_adev, device_list_handle, reset_list)
+		amdgpu_device_force_complete_fences(tmp_adev, reset_context);
+
 	if (!r && amdgpu_ras_intr_triggered()) {
 		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
 			amdgpu_ras_reset_error_count(tmp_adev,
@@ -5820,8 +5816,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev)) {
 
 		/* Bail out of reset early */
-		if (amdgpu_ras_is_rma(adev))
+		if (amdgpu_ras_is_rma(adev)) {
+			amdgpu_device_force_complete_fences(adev, reset_context);
 			return -ENODEV;
+		}
 
 		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
 			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
@@ -5834,12 +5832,20 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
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
 			goto retry;
+		if (r) {
+			/* the ASIC may have never been reset, still release the waiters */
+			list_for_each_entry(tmp_adev, device_list, reset_list)
+				amdgpu_device_force_complete_fences(tmp_adev, reset_context);
+		}
 	}
 
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index 8b8cd8f905e1..007eae9499a3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -259,6 +259,7 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
 {
 	int ret;
 	struct amdgpu_reset_handler *reset_handler = NULL;
+	struct amdgpu_device *tmp_adev;
 
 	if (adev->reset_cntl)
 		reset_handler = adev->reset_cntl->get_reset_handler(
@@ -270,6 +271,14 @@ int amdgpu_reset_perform_reset(struct amdgpu_device *adev,
 	if (ret)
 		return ret;
 
+	/* prepare_hwcontext doesn't stop all engines, only the reset does */
+	if (reset_context->method != AMD_RESET_METHOD_ON_INIT &&
+	    reset_context->reset_device_list) {
+		list_for_each_entry(tmp_adev, reset_context->reset_device_list,
+				    reset_list)
+			amdgpu_device_force_complete_fences(tmp_adev, reset_context);
+	}
+
 	return reset_handler->restore_hwcontext(adev->reset_cntl,
 						reset_context);
 }
-- 
2.53.0

