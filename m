Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10D1606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tPHOphyM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC2BE10F00C;
	Mon, 30 Nov 2026 13:31:53 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011057.outbound.protection.outlook.com [52.101.57.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0F3710F01B
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=waJ+Ml/ZCSnYxSE69J8IB9fZYHGR+9vDu3Xcez09Mzcb7qlj4MO5sCjgoj2zpJmQalsgwfPfW3NU1Lp7zt7mFgN4H+3zT697C8Nebcc/HY22grjcS1Rw3pkelV+cSjFhz2uorSOAnH0JVAeky3Pqe1Q+/FLbOhQLUenHUo1DJUEHaErLMHYDzKNnV7VyjbB337oLRnfkL/ltDddywag6C6haUzOgdqOPUd7MC7+KIL6k/JvmepeprPOY3XQdOyrwKmAcSy+XXAJ2mVPzlNNlSrYAfS9btj6VEjmZZlA7YgdZa0V7nB1WFr/cGRSrunkUe4cyN09cLHee0OTjtZx8MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PYndftUyPjFxPVuWy/FNutXw8PMXzkC+ZZoVfI993kU=;
 b=aHcWbp9CM9WwyYasI+IL7S/mUPw0ux2eH69oVndd9gUqZv9ethBwMdI4qUzzZofuYIXRCHPjUmI3678ZonGKQTT0FQ5nNwPtaJVsnlsFewFYkkNQhgvkjR6lqMtQXuogJqfRlGFli1eVCaGAnatSV44InaDnXoSXWn8F8dv6t+TMgQtrUfWelL5XTmu97jCieEoWwMbotNr8dnVkkt784riMYOCMmdzgfH+exWFWDb2IRqARkpYelDii8FXS/U5x9+SWy5My/tqTPV7q5SWDsHXPIB2maMroEN8v8JTnzCJb5DkeGzRInlmijnIvpEnvS4AM+WOv550H5zFiUTwpOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PYndftUyPjFxPVuWy/FNutXw8PMXzkC+ZZoVfI993kU=;
 b=tPHOphyMo9+a7UUtWkEsIuVjXsgt4e/NSO+jaXuyjFEvVAk3BTVqSnpU/3dmM8HRUr5/nG2jF9V2npjEC1x7CRfvH6Q7CSjN3nFZjimO1F0FLB01HYjjbVdEHaSW+TP+eIQzrnwGRtMr/1KpoN/TAnTkO+3UxcrmlJue3FIwNX8=
Received: from SJ0PR03CA0349.namprd03.prod.outlook.com (2603:10b6:a03:39c::24)
 by BN7PPF28614436A.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6c9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:40 +0000
Received: from SJ5PEPF00000209.namprd05.prod.outlook.com
 (2603:10b6:a03:39c:cafe::4c) by SJ0PR03CA0349.outlook.office365.com
 (2603:10b6:a03:39c::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000209.mail.protection.outlook.com (10.167.244.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:38 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:37 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 11/28] drm/amdgpu: stop profiler features on device removal
 and suspend
Date: Mon, 30 Nov 2026 08:31:00 -0500
Message-ID: <20261130133117.3281156-12-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130133117.3281156-1-James.Zhu@amd.com>
References: <20261130133117.3281156-1-James.Zhu@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000209:EE_|BN7PPF28614436A:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d8b8ac1-1c53-4bb6-90a3-08df4ee64309
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: xl9N4w3/e1tBHH9Gdf23rRyoZYLJ3LWEgA1t7ffjeM41bTbpqs+sxgWCghHq0gx9VSbIBqk6kkWzWOnnubwUJdCJStSpEhLbsYZYw5WqxIgXZHKMPKxS2UXjKwDftQnwp3iz/IBxFyLIriAYMh59TPvOaBnFkeSCQmg0EFKFX9CpdyQ6QxrfQvskgozJGrLO9+dsfmc8Rj6fqiILeZRhHnvcEGWrTol8fXQjDbfdRM4VnWThowyKs239sz5U8vSe+Y090E6kvbi0kk1H4o+M1t/k8eaa2UdybMwbfdsy8bzC+dy2MK0WVHg9VQ7JqyHga8X6LfNq4L6+yCB6nV9Y355PaaxaWWKOn4i7VcYzQfE0WvYfKYn4YlYJWQdI0+oVFWSscnVabA2KmlxEbaX2ZEotgoupvIBI/FCWfI4QeZozo2r1/CGzjdrqNemdcLOpLABSDnzjpCp/Y71PfunvbZN8q8SWlQpp64V1jnmuJ6WTeBpxOshQM7IxiV36QOxJIkDYioTOCvjzEAcirb4FKkCMJhLZ6ekoCK0MDBLXOgQwBo4Mka/kzC0qfV8Yf4/mmtOaoP5DyRjdisG26+hbYXH0vGF05QXXUDFdhCop5BGYLsoZ2VgVOCDbcdne+B1N9AOAEvibGrPy+QgOhUvI6ArcCE/MOJ8f4dvRa3oJ9luIOxbkmaO7hpot+sGmgOVpT9N7fOqL3lnNo2TqIx02sg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eOzXl8YGqgSvMHk5tZk1Ut4D3SR4RoVhKChH7WTMj+9Ozubln9UTvXV20pFVlxMzwF3JSDjrktZ1TGzw7i0STyQnLXATLXMIaZ+bnAjtKTZRdPyW+VePBIsBK8Qup/DOn0UZsavWxekIQZ79dgGClVslxsw/nuOAzq3eWLuMmdronjdXSgiruaBb1FBA98Krz8tH30t0Ah8569mLDeTlHDVAxPLpdgTX8GAurx9Tiel+EHgCfOWlM1fVL3Ko60NRtxWBdJO1FG+OMO8JyBL5mlhk/Y0hxTywXW9sPUQZG9eDwuPeT7eSlxu6DcvbXa8uiPSVH0s8o1Mv0ebIWu8X8i45GCEGPYxY8LaQ/I9Zlg64/oOXgy1xxmtttxHLP+eyrP19/Ue3uxxUQpyO7Y4WpXoS1vnd8z2/fMrHBrhTdHbknO3L4Gu1K+kjX6O3hIEc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:38.3392 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d8b8ac1-1c53-4bb6-90a3-08df4ee64309
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000209.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF28614436A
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

A running profiler feature has to be stopped before the device goes
away or is suspended.

Add an hw_fini callback that stops a feature for all files using it,
and call it from amdgpu_device_fini_hw() and amdgpu_device_suspend().
Its hw_accessible argument is false after a surprise removal: the
feature then only updates its software state. A feature is not
restarted on resume; the framework logs one that was running.

Document what a feature has to do so that its ops and its kernel
thread neither race nor deadlock with hw_fini.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c   | 10 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 50 +++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h | 33 +++++++++++--
 3 files changed, 89 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 3d5c11cd58ee..5d086ac46113 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4360,6 +4360,9 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
 		cancel_delayed_work_sync(&adev->gfx.xnack_userq_rr_work[i].work);
 	}
 
+	/* Stop the profiler features before the IP blocks are torn down */
+	amdgpu_profiler_device_fini_hw(adev);
+
 	if (adev->mman.initialized)
 		drain_workqueue(adev->mman.bdev.wq);
 
@@ -4635,6 +4638,13 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
 
 	adev->in_suspend = true;
 
+	/*
+	 * Also on runtime suspend. Nothing should be running then, since a
+	 * running profiler feature has to hold a runtime PM reference, but
+	 * do not rely on in_runpm to tell.
+	 */
+	amdgpu_profiler_suspend(adev);
+
 	if (amdgpu_sriov_vf(adev)) {
 		if (!adev->in_runpm)
 			amdgpu_amdkfd_suspend_process(adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index 4a1f0c57133a..28b74fc54199 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -212,7 +212,7 @@ amdgpu_profiler_features[AMDGPU_PROFILER_FEATURE_COUNT] = {
 
 /*
  * The features that are set up on the XCP. Read without the setup lock, so
- * that a feature that is already set up costs no lock.
+ * that stopping the features never waits for an init that is still running.
  */
 static unsigned long
 amdgpu_profiler_xcp_setup_mask(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
@@ -290,6 +290,54 @@ void amdgpu_profiler_device_init(struct amdgpu_device *adev)
 	}
 }
 
+/* Stop every feature that is set up, on every XCP. Nothing restarts them. */
+static void amdgpu_profiler_stop_features(struct amdgpu_device *adev,
+					  bool hw_accessible,
+					  const char *reason)
+{
+	struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr;
+	const struct amdgpu_profiler_funcs *funcs;
+	unsigned long setup;
+	unsigned int i;
+	u32 xcp_id;
+
+	for (xcp_id = 0; xcp_id < MAX_XCP; xcp_id++) {
+		prof_xcp_mgr = &adev->prof_mgr.prof_xcp_mgr[xcp_id];
+		setup = amdgpu_profiler_xcp_setup_mask(prof_xcp_mgr);
+		i = ARRAY_SIZE(amdgpu_profiler_features);
+
+		while (i--) {
+			funcs = amdgpu_profiler_features[i];
+			if (!test_bit(i, &setup) || !funcs->hw_fini)
+				continue;
+
+			/* Nothing restarts it: say why it stopped */
+			if (funcs->hw_fini(prof_xcp_mgr, hw_accessible))
+				dev_info(adev->dev,
+					 "Profiler feature %s on xcp %u stopped for %s\n",
+					 funcs->name, xcp_id, reason);
+		}
+	}
+}
+
+/*
+ * Called from amdgpu_device_fini_hw(), on device removal after
+ * drm_dev_unplug(). After a surprise removal the features must leave the
+ * hardware alone.
+ */
+void amdgpu_profiler_device_fini_hw(struct amdgpu_device *adev)
+{
+	amdgpu_profiler_stop_features(adev,
+				      !pci_dev_is_disconnected(adev->pdev),
+				      "device removal");
+}
+
+/* Called before the device is suspended, runtime suspend included */
+void amdgpu_profiler_suspend(struct amdgpu_device *adev)
+{
+	amdgpu_profiler_stop_features(adev, true, "suspend");
+}
+
 /*
  * Called first thing in amdgpu_device_fini_sw(), after all files are closed
  * and before the IP blocks and the memory manager are torn down.
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 2098f32a0c3e..9c9e1ef59fe9 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -53,20 +53,45 @@ enum amdgpu_profiler_feature {
  *        an XCP. Must not start the hardware. On error nothing is left set up
  *        and @init is called again on the next use; -EOPNOTSUPP if the device
  *        does not support the feature.
+ * @hw_fini: stop the feature on the XCP for all files. Nothing is restarted
+ *           later. Called on device removal and suspend (@hw_accessible true
+ *           unless the device was surprise removed). Can be called repeatedly,
+ *           and concurrently with itself and with the feature's ops. Returns
+ *           true if something was running; the framework logs that.
  * @fini: free the per-XCP software state at device teardown. Must not touch the
- *        hardware.
+ *        hardware. If @hw_fini never ran, as after a failed probe, it also
+ *        stops the feature's thread and drops its runtime PM references.
  *
  * All callbacks are optional and only called for a feature that is set up on
- * the XCP.
+ * the XCP. With @hw_accessible false a callback only updates software state.
  *
- * Locking:
+ * Rules for a feature:
+ *
+ * State
+ * - Track what is started (hardware, kernel thread) separately from the files
+ *   using the feature, under the feature's lock.
+ * - Hold one runtime PM reference per thing that is started. Take it before
+ *   the feature's lock and drop it with an asynchronous put.
+ *
+ * Hardware access
+ * - An op that starts or uses the hardware checks adev->in_suspend under the
+ *   feature's lock, and fails if it is set.
+ *
+ * Locking
  * - Order: drm_dev_enter(), the setup lock, the feature's lock. The framework
  *   only takes the setup lock, around @init; a feature protects its state
  *   with its own lock.
+ * - The kernel thread never takes the feature's lock and never exits by
+ *   itself. It is created before the lock is taken and stopped with
+ *   kthread_stop() under it.
+ * - Never block without bound inside drm_dev_enter(): device removal waits
+ *   for it.
  */
 struct amdgpu_profiler_funcs {
 	const char *name;
 	int (*init)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr);
+	bool (*hw_fini)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+			bool hw_accessible);
 	void (*fini)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr);
 };
 
@@ -98,6 +123,8 @@ int amdgpu_profiler_set_perfcount(struct amdgpu_device *adev, struct drm_file *f
 int amdgpu_profiler_release_device(struct amdgpu_device *adev, struct drm_file *filp);
 int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *filp);
 void amdgpu_profiler_device_init(struct amdgpu_device *adev);
+void amdgpu_profiler_device_fini_hw(struct amdgpu_device *adev);
+void amdgpu_profiler_suspend(struct amdgpu_device *adev);
 void amdgpu_profiler_device_fini(struct amdgpu_device *adev);
 void amdgpu_profiler_mgr_init(struct drm_file *filp);
 int amdgpu_profiler_feature_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
-- 
2.56.1

