Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D320606A32A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VM82xMQw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA30B10F01B;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012017.outbound.protection.outlook.com [52.101.48.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68D8310F013
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ykAbD/sSzluNdHrmUMTUQgOn7j6dyrNsjN16oaJGnS0QDdUoe/QRVmQ8G/sP7rl/7pm6ODddRLSVpHC8nB7WvOTL1/OF3DJFkwpPPuWLuuCOAqvJDfLPw0emyJkRrxWMNTHvxuHjwiC1cAgCTGw63azfgpnD07u68iD8C0ukn69mS68kOudxV9feQXZQg1QFbYgofW7BIXc5lksferXSZyZM7VHcrlE3horkiyT+WBDBu1H5sgrbczk2SNA50UeoZMHCcUsrfmi1fExNZE4a1GNVfaZvmHrVbARLgy5C/uAYnZsefq1OqtpOEc8HaXByVBaXfTteEyYxtrXLewcqww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fPiR1NULxFDGeJVj9uGWFZAoRj3lKh9yVa+vLMCS/XM=;
 b=fr8CwRcCmr6PvS9FuXGiMKp0d55luqZ81RajJTCmEdc3RQ/21YRHHSTurY5y7q/PO4udLrf3lk9q0lTKeglHUPzqiM7OOnO3BGIoqVmENyuP/A+EuiKEGtU9X8gOX/wPFwt22qj9BY0nfZtv3o1n0tFeU8HrXV2bmulGyhaGR14PcssNGsZ/3+j7V1KsvNp28rhlmBD7ywnDGvxXMKL/nWmNL8kxWvTz5omBxvqONm0XHYLp146a/yqLhFf/Dn1KsljuhFHNpgnn/aIcudm/N5Ke+CziIrtVrjKbD0xby3ES6bMV9EbAKWz13tuirMU2sWAWxvL9Ydc3f8GIro7OQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fPiR1NULxFDGeJVj9uGWFZAoRj3lKh9yVa+vLMCS/XM=;
 b=VM82xMQwL0OnfAjOCHk+fjp9B1m4JXi0bSg2ucoGc2mU7SYNNf5QtcFjul4Itj92mVlXAWZFz2w6khXHSpyYoGP/95zmbfmZTUg6tvMkP0fZDsYhbm9gcSGf36F+eTytEiM7f4XNLHKIRRTCtI+0YwrP4AyycFnu0plUD8ItL/c=
Received: from SJ0PR05CA0150.namprd05.prod.outlook.com (2603:10b6:a03:33d::35)
 by IA3PR12MB940229.namprd12.prod.outlook.com (2603:10b6:208:716::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:40 +0000
Received: from SJ5PEPF00000207.namprd05.prod.outlook.com
 (2603:10b6:a03:33d:cafe::10) by SJ0PR05CA0150.outlook.office365.com
 (2603:10b6:a03:33d::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.6 via Frontend Transport; Mon, 30
 Nov 2026 13:31:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000207.mail.protection.outlook.com (10.167.244.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:39 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:39 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 14/28] drm/amdgpu: release a file's use of profiler features
 when it is closed
Date: Mon, 30 Nov 2026 08:31:03 -0500
Message-ID: <20261130133117.3281156-15-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000207:EE_|IA3PR12MB940229:EE_
X-MS-Office365-Filtering-Correlation-Id: 9605f668-1d77-43d3-7540-08df4ee643c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: Oc4s+LS6zEfCU6OiaQJ9+q0bGHftKgygCQhle3tqoD3sfv8xJEE0FUJCO7oddthPbolUMhKBB1Ye00oLD7cGkd1jQJD0wxAVuqVLYtUKvTgpfx6EE6wpbGSV6eATnIVmYETgq16k2RrmktNvBF5nDk9MgFaCG+2lhTEA0F75faJlmUQRUFszuhawBWSieaMLkhjpyy3Vb/zr49k9KI5fBF/acnZlQS5nvlaNwPWmkrLVFHAkJuELPAX0m+gY9AMQvE5u0kmqt84UpRxDfvnYBzvmNGAlfmKOvogFpimIrfocc2khq/S5cpjS1Vh3QpSkTanyrE3TLr3/S2eI5KzbuoWmbZrGQoo+qgXKWMEVpV0VaLB33JCcTGInQBJE/pIwXCsAB5H5XfwYz8JmG/mCyJDlhJXtA973I2eQuyXmQxT0GqsO3EAySBL0xiKMuWze+iRHMg/uqk1k5cweGROYFEJ1c/gB3aCskJ8EhNmwUH5T/dadmfEtDZac5dB1DsOU0QUNOq0eKgKPf8/5H0k1xlFkChY3rB1Ps5ZO5bi9BurGahRVACsaB6gJzLrNqca3IGO7DWvjzoo/zniHD0FGv/KQnTrN1Ef7j1hq1F8/jwKrm4gsegGoH60vD37IlY8gPIwyqh96xOA73Yag1scmrV5F7jcI6FQByzqpPoCmIfB3Po/vLXj6pfRd3Wq6Ijgp2+S0W3PaUwDLeuEZvdtGBQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zvS9fYwNxbBJBoF2dUPJf9VbLNYtsgy3J2Qt14/ca3lZUiQwT1kox5tVGFV1uiSDj0Eu3NbtkRPD4pNs+JAmmJFoBeeYdntftCBRwuqEwmorqlYpIloV5qCTFToT9wYXur1OwH333mcVaRAEdl0q1Y+xICEUujQYpZraVtubPTcDxZ/Nr8rkusEjB2HhJNKTR43eiP8d99o8V4Br8V4VY8s6rdHkcJZIuFLrllDJjZ6rU3Z04x27W68DjwMXAG3svkGBqB/Fk0wsY5AJOrEeHYBxyZfxgZFJPwKqJMbY8rsy+T5dded1n/5zWvTpFEVfJVIHK3tP9V0JRF6bCEBGyEpewIu/wWVqUf/MbH+5vp/uPrJOXWeEEbcgwYSzkmXDiMugzkkcOJIohYCbTuEVzKnxD6o71JLs7hihdi0dMiqU/GVeEIxXtWqS1Ocb02/4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:39.5156 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9605f668-1d77-43d3-7540-08df4ee643c2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000207.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB940229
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

A file can be closed, or its process can die, while it still uses a
profiler feature. Nothing then stops what the file started.

Add a file_release callback and call it for each feature that is set
up on the file's XCP, first thing in amdgpu_drm_release(), while the
file's user queues, contexts and VM are still intact.

hw_accessible is false if the device is unplugged, surprise removed or
suspended; the feature then leaves its hardware marked as started for
the hw_fini that follows. Otherwise file_release is called with the
reset domain held for read, so it waits for a GPU recovery to end: one
that ends without resetting the ASIC calls no hw_fini, and the hardware
would be left running.

Document the rules for file_release, and the second lock a feature
uses for the steps of an op that must not run under its lock.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c      |  7 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 61 ++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h | 26 ++++++---
 3 files changed, 87 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index a6ee6bf1c225..1c41278dd5cf 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -3006,6 +3006,13 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
 	struct drm_device *dev = file_priv->minor->dev;
 	int idx;
 
+	/*
+	 * First, while the file's queues, contexts and VM are still intact,
+	 * and also if the device was unplugged.
+	 */
+	if (fpriv)
+		amdgpu_profiler_mgr_fini(file_priv);
+
 	if (fpriv && drm_dev_enter(dev, &idx)) {
 		amdgpu_evf_mgr_shutdown(&fpriv->evf_mgr);
 		amdgpu_userq_mgr_cancel_resume(&fpriv->userq_mgr);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index b79304d1a95f..e44bcdf45b68 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -475,3 +475,64 @@ void amdgpu_profiler_mgr_init(struct drm_file *filp)
 
 	fpriv->prof_xcp_mgr = &adev->prof_mgr.prof_xcp_mgr[fpriv->xcp_id];
 }
+
+/*
+ * Let every feature that is set up on the XCP release what @filp still uses.
+ * Called first thing in amdgpu_drm_release(), before the file's user queues,
+ * contexts and VM are torn down, also after the device was unplugged.
+ */
+void amdgpu_profiler_mgr_fini(struct drm_file *filp)
+{
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
+	struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr = fpriv->prof_xcp_mgr;
+	const struct amdgpu_profiler_funcs *funcs;
+	unsigned int i = ARRAY_SIZE(amdgpu_profiler_features);
+	struct amdgpu_device *adev;
+	unsigned long setup;
+	bool present, reachable, hw_accessible;
+	int idx;
+
+	if (!prof_xcp_mgr)
+		return;
+
+	adev = prof_xcp_mgr->adev;
+
+	/* No feature set up: nothing to release and nothing to wait for */
+	setup = amdgpu_profiler_xcp_setup_mask(prof_xcp_mgr);
+	if (!setup)
+		goto out;
+
+	present = drm_dev_enter(filp->minor->dev, &idx);
+
+	/*
+	 * Unplugged or surprise removed: the features leave the hardware
+	 * alone, and the reset domain, which may never be released again, is
+	 * not waited for.
+	 */
+	reachable = present && !pci_dev_is_disconnected(adev->pdev);
+
+	/*
+	 * Wait for a GPU recovery to end and keep the next one out: one that
+	 * ends without a reset calls no hw_fini to stop what a file released
+	 * during it would leave started.
+	 */
+	if (reachable)
+		down_read(&adev->reset_domain->sem);
+
+	/* Suspended: hw_fini has stopped the hardware or is about to */
+	hw_accessible = reachable && !READ_ONCE(adev->in_suspend);
+
+	while (i--) {
+		funcs = amdgpu_profiler_features[i];
+		if (test_bit(i, &setup) && funcs->file_release)
+			funcs->file_release(prof_xcp_mgr, filp, hw_accessible);
+	}
+
+	if (reachable)
+		up_read(&adev->reset_domain->sem);
+	if (present)
+		drm_dev_exit(idx);
+
+out:
+	fpriv->prof_xcp_mgr = NULL;
+}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 793d36a10615..785867d280f3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -66,6 +66,10 @@ enum amdgpu_profiler_feature {
  * @fini: free the per-XCP software state at device teardown. Must not touch the
  *        hardware. If @hw_fini never ran, as after a failed probe, it also
  *        stops the feature's thread and drops its runtime PM references.
+ * @file_release: @filp is being closed: drop its use of the feature and stop
+ *                the feature if no user is left. @hw_accessible is false if the
+ *                device is unplugged, surprise removed or suspended; otherwise
+ *                the reset domain is held for read.
  *
  * All callbacks are optional and only called for a feature that is set up on
  * the XCP. With @hw_accessible false a callback only updates software state.
@@ -74,7 +78,9 @@ enum amdgpu_profiler_feature {
  *
  * State
  * - Track what is started (hardware, kernel thread) separately from the files
- *   using the feature, under the feature's lock.
+ *   using the feature, under the feature's lock. @file_release without
+ *   hardware access leaves the hardware marked as started for a later
+ *   @hw_fini.
  * - Hold one runtime PM reference per thing that is started. Take it before
  *   the feature's lock and drop it with an asynchronous put.
  * - What @hw_fini cannot reset under these rules is reset by the stop op.
@@ -88,17 +94,20 @@ enum amdgpu_profiler_feature {
  *   itself.
  *
  * Locking
- * - Order: drm_dev_enter(), the setup lock, the reset domain, the feature's
- *   lock. The framework only takes the setup lock, around @init; a feature
- *   protects its state with its own lock.
+ * - Order: drm_dev_enter(), the setup lock, the feature's op lock if it has
+ *   one, the reset domain, the feature's lock. The framework takes the
+ *   setup lock around @init; a feature protects its state with its own lock.
  * - With the feature's lock or the reset domain held: no memory allocation,
  *   no BO reservation, no access to user memory, no unbounded wait for the
- *   GPU, no wait for the reset domain.
+ *   GPU, no wait for the reset domain. An op that needs one of these between
+ *   its steps serializes itself with a second lock, the op lock, taken with a
+ *   wait that can be killed. The thread, @hw_fini and @file_release never
+ *   take the op lock.
  * - The kernel thread never takes the feature's lock and never exits by
  *   itself. It is created before the lock is taken and stopped with
  *   kthread_stop() under it.
- * - Never block without bound inside drm_dev_enter(): device removal waits
- *   for it.
+ * - Inside drm_dev_enter(), which device removal waits for, wait without
+ *   bound only for a GPU reset to end.
  */
 struct amdgpu_profiler_funcs {
 	const char *name;
@@ -106,6 +115,8 @@ struct amdgpu_profiler_funcs {
 	bool (*hw_fini)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 			bool hw_accessible);
 	void (*fini)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr);
+	void (*file_release)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+			     struct drm_file *filp, bool hw_accessible);
 };
 
 struct amdgpu_profiler_xcp_mgr {
@@ -146,6 +157,7 @@ bool amdgpu_profiler_hw_enter(struct amdgpu_device *adev, int *idx);
 void amdgpu_profiler_hw_exit(struct amdgpu_device *adev, int idx);
 void amdgpu_profiler_device_fini(struct amdgpu_device *adev);
 void amdgpu_profiler_mgr_init(struct drm_file *filp);
+void amdgpu_profiler_mgr_fini(struct drm_file *filp);
 int amdgpu_profiler_feature_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 				  enum amdgpu_profiler_feature feature);
 
-- 
2.56.1

