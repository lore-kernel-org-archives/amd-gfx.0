Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D564606A33E
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 14:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dqr5nuL4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABE4010FB15;
	Tue, 22 Dec 2026 14:29:38 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012033.outbound.protection.outlook.com [52.101.48.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6D7A10FB15
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 14:29:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZanGq51bNC1Xy27NbwBCJo3gr2QpC+ORFmgGf/y4kxgTvebx8BRFiActketG7IWLCzrMHZenHlWZCJtdu+9+eqKQTEMAA+O28zF7xlChCYmcOXJV8VoItMHMa/VI26PzBv1YadyPWGom/KeVJIsU0T5U/qSQq62QQwPv/S+63qkC+w/AiWt1g6odGSjN+IkLjlDzLgPrWqi3nqdK0+HFiW73gDC4pYPgzy15Yux2tuhV2pIty8yNgrf8q/wEwma32E8bUAhTA2HAqdwc+zdgqrP+VYY46kpL9/WUAJPwFjKoVHjHkJ1lC+geEF/Z5iUcZp71BDu3cODFyIuk2c8acA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0z9ujEDWIacF3/BRjrnDswKLz7TX82LNfG5YBM2vgb8=;
 b=dsJpx8S6Gs4rxM22j/1SQ1acrkXG2Aw0iNkLrNEzeofVJTi4X6BmHaFQ3bi2kubpozHfGC4pvjy1pcHzsIaW6Y4csM85yQBD9xy4noCMdAuoghHyLQWvnj9fESCOBPeZEF0/R3JHsFc+2CfcZXyYKz90/VeiuWhsQ3KcJLrP9ClRY/2UQ3Wwikju+Nw7YtNemNKPV6c6D98gX+EjzK6D4MaJKB+n4uzQgYHFE3OILRAksabSsOlpNoN9cKrcro1nEVFIoCdTu267Eaqjcdxhc5d2mijUocpvCFeAKkogIw7AYyhJgTRCBP5X+yYv0zZ6ierhDyT4QAEaq1K9fldjcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0z9ujEDWIacF3/BRjrnDswKLz7TX82LNfG5YBM2vgb8=;
 b=Dqr5nuL43HJKFUJojm0Mz5BFPeRNOXs1TFnK05qkbgUAanHYQheMGdcUAph8AJjC1gieVVE3tDgm4btWb+F991yeSivwFZaqhLn0ac4V5jL2kU8wX+90UR1wv3DXTuVifaPa3T/aayLPtCFUnm1V109lIl6v5sexRMY/uzesPVc=
Received: from DS1P223CA0004.NAMP223.PROD.OUTLOOK.COM (2603:10b6:8:453::12) by
 PH8PR12MB7376.namprd12.prod.outlook.com (2603:10b6:510:214::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 14:29:24 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:8:453:cafe::24) by DS1P223CA0004.outlook.office365.com
 (2603:10b6:8:453::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend
 Transport; Tue, 22 Dec 2026 14:29:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Tue, 22 Dec 2026 14:29:24 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 08:29:23 -0600
Received: from amd-AS-4125GS-TNRT2.xilinx.com (10.180.168.240) by
 Satlexmb09.amd.com (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Tue, 22 Dec 2026 08:29:22 -0600
From: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Lijo Lazar
 <lijo.lazar@amd.com>, =?UTF-8?q?Timur=20Krist=C3=B3f?=
 <timur.kristof@gmail.com>, Jesse Zhang <Jesse.Zhang@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Dusica Milinkovic
 <Dusica.Milinkovic@amd.com>
Subject: [PATCH v7 2/2] drm/amdgpu: force complete HW fences only after the
 engines are stopped
Date: Tue, 22 Dec 2026 15:28:40 +0100
Message-ID: <20261222142840.18992-3-Dusica.Milinkovic@amd.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
References: <20261221132425.25329-1-Dusica.Milinkovic@amd.com>
 <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|PH8PR12MB7376:EE_
X-MS-Office365-Filtering-Correlation-Id: 5154deec-9170-4204-1edb-08df6037fa1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261009221227099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: iPK2g6M1m+COS/I2qI0pL1wlf8/0YAp7gjFkcPs6CEgQLZpgXOb2NWNyiKf+dg4mVfeuFvk+H977jhyWaeYPdBFn6vPPo3Jj+FkjziQ64gETEUHJ6U7eC+xI1Nm4nreIje0ItRtPGNy3ObelPBhA9Q0wqvND3PmXKmKKbdzPI6Vs+JWaG8M0QbaIljydtGodUK+kGlAT96cxFgRVy7fQ+VemTSOOcui+Lq7H4P+/TX70inWesY77yxkJZ3uddGaj+2qpOqA1oSN/4JEpoJF5TNeXoGqm1cy5EAptrZzXk6t7asAm5yFHeieH/55TESe3La2KrHXxQFTqEJgIqYjNPVKPjXIkNJslVfj3M6Ryadb9pFKKN3IwO6CM2mtQ+GLN9HZI5fNZZXAv7KSLw+Dqn6aVfeSeRVAfiV8RYj4rp8UsXZYaJinOxhnTYBqOFKJOrImex0u31T63EOwiuno3CYTy/hoo9DH+MhU/t6eM2PhQMqOTQgU+EERnWVl1DbxDqf2/7XcScn0MW1DsAekEchzPfTiWh+cRJwOYO/OQgDF90QsMd6BG6zILJXk6E0U7C+htpXcBPhn5NA2nq1iDu0jhPgt84V0Nkpl3RPk4VqJFe5iDls5qnTAVxLFBKBiISST2sn/vogn8CxHi28uWSxEkax3d68kB9MXDgcoi+CRU6snroiElebas6Ay2ibEmBHL2XBdVQuu3PgRsFD78YA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009221227099003)(261009223027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XcwJexMuxc0m9IashpTfLVfNoj5Fn2ggK2n1WONrTuAYFH2L1GvisxIFY/Jt2BhNScU/HqgZ0HmGof04KbrMnPkywewoZ0fEpwq57CKuzIx3UkSn0ZWpitwvXCTnMlzYb21NfHWj7JcGkvKcZkDDEfnBXPw8C6I3wyLBgO1LsatM9vEi+0NF14VLsOL6oE84c/CXwXQ0AeDaWsQDvD5ebsatOujXaWEDrqR+5AtM+mNkOUg+QJEmB2PF9KyHXUgiGnYSberysVOHwbaaFtpqXlU3/gZHG3EAFOvht1Nlvl3XCxk/fZC7CG008dxJg0WXimLtbN550EFyIKRxK01bJULYiZ7tbHOI47WbQrTfIeJoJbdYbMEsOR7NVwqQwHvjE1YaTz0J1oE1xgPwOznlzMTH4RL6UmvDo6grMbmFAizMIQBDWz0NNSLQg+THRq72
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:29:24.3983 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5154deec-9170-4204-1edb-08df6037fa1e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7376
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
then carry the error as well. The fallback timers are stopped and don't
process fences during a reset.

Force complete the fences in amdgpu_device_force_complete_fences() once
the engines are stopped:
- reset handler: between perform_reset and restore_hwcontext
- bare metal full reset: in amdgpu_device_reinit_after_reset() once the
  ASIC is posted and GMC is resumed, so that the UVD fence in VRAM is
  accessible again
- SR-IOV: right after the FLR
- failed reset: still, so that the waiters are released

Mode2 doesn't reset VCN/JPEG, those are completed as before. The rings
are selected by fence_drv.initialized, which also covers KIQ and MES.

v2: force complete after the ASIC reset, not after the suspend
v3: handle the UVD fence in VRAM and the amdgpu_dpm_compute_clocks() wait
v4: signal the UVD fences in software, stop the DPM wait on a reset
v5: fix the DPM wait, UVD fallback timer and fence processing races
v6: set the fence errors before the reset (Lijo, Christian), remove the
    DPM wait in a separate patch (Timur, Christian)
v7: force complete after the ASIC is posted instead of signaling the UVD
    fences in software, stop the fallback timers during a reset (Lijo),
    read the fence slots with rcu_dereference() when setting the errors

Signed-off-by: Dusica Milinkovic <Dusica.Milinkovic@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |   3 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 145 ++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  32 ++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c  |   9 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |   2 +
 5 files changed, 137 insertions(+), 54 deletions(-)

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
index 20245502ccfa..0579d3c258df 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4971,6 +4971,72 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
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
+ * They are only signaled by amdgpu_device_force_complete_fences(). The
+ * fallback timers are stopped, they don't process fences during a reset.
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
+		timer_delete_sync(&ring->fence_drv.fallback_timer);
+		amdgpu_fence_driver_set_reset_errors(ring, fence);
+	}
+}
+
+/**
+ * amdgpu_device_force_complete_fences - force complete all HW fences for a reset
+ *
+ * @adev: amdgpu_device pointer
+ * @reset_context: amdgpu reset context pointer
+ *
+ * Called once the engines are stopped, otherwise their memory can be freed
+ * while in use and they can overwrite the force completed seq. A failed
+ * reset still calls it to release the waiters.
+ *
+ * The rings are selected by fence driver, since stopping the engines clears
+ * sched.ready of some of them (KIQ, MES, VPE).
+ */
+void amdgpu_device_force_complete_fences(struct amdgpu_device *adev,
+					 struct amdgpu_reset_context *reset_context)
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
+		amdgpu_fence_driver_force_completion(ring, fence);
+	}
+
+	amdgpu_fence_driver_isr_toggle(adev, false);
+}
+
 /**
  * amdgpu_device_reset_sriov - reset ASIC for SR-IOV vf
  *
@@ -4998,6 +5064,9 @@ static int amdgpu_device_reset_sriov(struct amdgpu_device *adev,
 	if (r)
 		return r;
 
+	/* the VF engines only stop with the FLR done by the host */
+	amdgpu_device_force_complete_fences(adev, reset_context);
+
 	amdgpu_ras_clear_err_state(adev);
 	amdgpu_irq_gpu_reset_resume_helper(adev);
 
@@ -5254,61 +5323,15 @@ int amdgpu_device_link_reset(struct amdgpu_device *adev)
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
@@ -5383,6 +5406,14 @@ int amdgpu_device_reinit_after_reset(struct amdgpu_reset_context *reset_context)
 				if (r)
 					goto out;
 
+				/*
+				 * The engines are stopped and VRAM, where the
+				 * UVD fence is, is accessible again.
+				 */
+				if (reset_context->method != AMD_RESET_METHOD_ON_INIT)
+					amdgpu_device_force_complete_fences(tmp_adev,
+									    reset_context);
+
 				vram_lost = amdgpu_device_check_vram_lost(tmp_adev);
 
 				if (!test_bit(AMDGPU_SKIP_COREDUMP, &reset_context->flags))
@@ -5547,6 +5578,11 @@ int amdgpu_do_asic_reset(struct list_head *device_list_handle,
 		}
 	}
 
+	/* after a full reset amdgpu_device_reinit_after_reset() does that */
+	if (!need_full_reset)
+		list_for_each_entry(tmp_adev, device_list_handle, reset_list)
+			amdgpu_device_force_complete_fences(tmp_adev, reset_context);
+
 	if (!r && amdgpu_ras_intr_triggered()) {
 		list_for_each_entry(tmp_adev, device_list_handle, reset_list) {
 			amdgpu_ras_reset_error_count(tmp_adev,
@@ -5820,8 +5856,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev)) {
 
 		/* Bail out of reset early */
-		if (amdgpu_ras_is_rma(adev))
+		if (amdgpu_ras_is_rma(adev)) {
+			amdgpu_device_force_complete_fences(adev, reset_context);
 			return -ENODEV;
+		}
 
 		if (amdgpu_ras_get_fed_status(adev) || amdgpu_virt_rcvd_ras_interrupt(adev)) {
 			dev_dbg(adev->dev, "Detected RAS error, wait for FLR completion\n");
@@ -5834,12 +5872,21 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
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
+				amdgpu_device_force_complete_fences(tmp_adev,
+								    reset_context);
+		}
 	}
 
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index 83bd18f3bfac..414d3f3f71c9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -260,6 +260,12 @@ static void amdgpu_fence_fallback(struct timer_list *t)
 	struct amdgpu_ring *ring = timer_container_of(ring, t,
 						      fence_drv.fallback_timer);
 
+	/* don't touch the fence memory during a reset, check again later */
+	if (amdgpu_in_reset(ring->adev)) {
+		amdgpu_fence_schedule_fallback(ring);
+		return;
+	}
+
 	if (amdgpu_fence_process(ring))
 		dev_warn(ring->adev->dev,
 			 "Fence fallback timer expired on ring %s\n",
@@ -672,13 +678,15 @@ void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error)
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
@@ -688,17 +696,31 @@ void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 	for (unsigned int i = 0; i <= drv->num_fences_mask; ++i) {
 		struct dma_fence *fence;
 
-		fence = rcu_dereference_protected(drv->fences[i],
-						  lockdep_is_held(&drv->lock));
+		/* amdgpu_fence_process() clears the slots without the lock */
+		rcu_read_lock();
+		fence = rcu_dereference(drv->fences[i]);
 		if (fence && !dma_fence_is_signaled_locked(fence)) {
 			if (fence == timedout_fence)
 				dma_fence_set_error(fence, -ETIME);
 			else
 				dma_fence_set_error(fence, -ECANCELED);
 		}
+		rcu_read_unlock();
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
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 107f4a1e64b2..0a71cc941de9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -157,6 +157,8 @@ struct amdgpu_fence {
 extern const struct drm_sched_backend_ops amdgpu_sched_ops;
 
 void amdgpu_fence_driver_set_error(struct amdgpu_ring *ring, int error);
+void amdgpu_fence_driver_set_reset_errors(struct amdgpu_ring *ring,
+					  struct dma_fence *timedout_fence);
 void amdgpu_fence_driver_force_completion(struct amdgpu_ring *ring,
 					  struct dma_fence *timedout_fence);
 void amdgpu_ring_set_fence_errors_and_reemit(struct amdgpu_ring *ring,
-- 
2.53.0

