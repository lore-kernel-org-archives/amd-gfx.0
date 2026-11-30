Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C566F606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TqJWpmXr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1787910F029;
	Mon, 30 Nov 2026 13:32:11 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012037.outbound.protection.outlook.com [40.107.209.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A671010EFDD
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gVfRghldTpVZzKXJ8qIN3ZMk3U+CZtQVrN0nzXYIsCdD8JGvEUI0f9gW7xsnlQ+aY15KSgxPQwEX3CCHEkD9oE0zM8h2wSjgEyMt39Pi25wALapGJYfT7KrhVwUL7TwBlIxtj1fsgO1mWRd/ZePqwlDwRIbmDCUlF/75mNuvPVBbn5bbIqP/P9IZwmYVkz+2ND9AZ2ukFlbtcm403/xPkQrFWdoMipaC44M5D9MQSbmhd/BfdQj2AV3hmRIvy9AUCxtkBN915OlWy1IHPVNCpcDfkpF44tjapgmzwKqvoBqBUKijEUU7Ev44TqF6ujsL6LBoMFNuvb9iYAiM+KXV6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vHaV75ADPwxGVNCCx0JBo6tnO4TC65XEsTxsTH22/ec=;
 b=mpMSCa+axf+BEttx06tQtfcB/LZtjqHSITd8T8nV3ik8MBAuEI3mY+flqynHCkr1TawckUUoPkSLIsLb8uJYeTZ5U1UM1a+Tjkn0XiV+k/bxEmymowIv2EajaRulzEbePRTdrQHBPQlpVpMUwvy2HCgoQnbIFDX7PvWlThOV0M7ZQNSxIKFA+Mh/MUQHBjc+qIQ9yLWYKHzcvJqmPHmYrKzYHrOs6QHxd+/wVDKzbPAq8WGGz+FIlcpwbKgOhjUe8OpqW8Mjc2DZIQ1l0mPouewfVyaLQiPj/hG5PClggsi2EMya7nv76sdz9a6KhHGONjyb6Ys0vWbw1bgK/PdWtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vHaV75ADPwxGVNCCx0JBo6tnO4TC65XEsTxsTH22/ec=;
 b=TqJWpmXrEOl2Rmm+x2SzUHX8Rnl1Gc4rtELFYp+/06FsilsDjHTQscw07OAsWe7CIr9SMPSJmuoQLlC8003LwAJ4MP7/2QeoDTc1BwoUHmIuopedGHVb1mgUXG4NH7Vc6mRsgrXl5XRxr7tv1DTynmz+HrSvDWd9DfId6QPg7vs=
Received: from PH7P220CA0147.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::21)
 by PH7PR12MB7891.namprd12.prod.outlook.com (2603:10b6:510:27a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:43 +0000
Received: from SJ5PEPF00000208.namprd05.prod.outlook.com
 (2603:10b6:510:327:cafe::5c) by PH7P220CA0147.outlook.office365.com
 (2603:10b6:510:327::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000208.mail.protection.outlook.com (10.167.244.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:43 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:42 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 23/28] drm/amdgpu: start and stop PC sampling sessions
Date: Mon, 30 Nov 2026 08:31:12 -0500
Message-ID: <20261130133117.3281156-24-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000208:EE_|PH7PR12MB7891:EE_
X-MS-Office365-Filtering-Correlation-Id: e8f9f255-7260-44dc-c011-08df4ee645fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|5023799004|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 88TfJiqivCnqZZIqPijD0p0erBzNIL38sdoSFCgRyLTccTlkJN5aBG7X3lOTLb9bNffqQVTdBhARClGlsxxIhFTli4bqTnsL9JpL6bVbBOgHYU0ituFM8r/mQWxLa2iL6Fd+iikd/h8GIJHod0M3eR9/skGtyFXatOqf6jAHkXRYVehQXeQwa+95094wdVf1VmDdkEQ7rSm1i5pxuotmE+/CvPaV4J0QM8793LYzEnFqZ700uoFPc2JXaRfpNSP2s6syFm1NVUBUf4I7fO0SrFVKumJNi4cN44uLqDgt+6CNvKi6NGSZVP1rj7zNVch2oLCiJtsYNoF6MYVk2wtIHQ7i1mIgbGahRSfOT3sakpBdnfUcUbSAbMgFekZJ/07nrIwLQ06zql/+BOUW0VFEnFl7yj8ON5Xt/cPG+A49h5A5gOeQeMUBw76R/P2XpkeK6HEcNQnMnqD3sOV3LCqVZppICM2bB7Jq1PoDJLFZ4s9P9a7vhP+kyQ3bc3W/G3B1FtZwh6eTy0Vg0n7Tqv6qihmLHjyHgA5iUnAocSCVocZpeYEp38+mpDhRKFXge90R2khzDMLCLd15x2G+wYTK51N4h8eZGOhNEyQ+DCqnmKfxV8gqJ94PO9Jk2i/Sr5bFm2UxVqt54O4hpdpp85tUYkD+9TWmgdmlxsWz/YVIz6k4ZMf3Q/EZ0ltbqiiHUwgba9OdYfmoVpJ4o3MxEDWMkQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(5023799004)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XWKGns3oz7t4agrj1PebyfhvbXQZKsvMm3oTb/QbB4Z7DqA1btQw/tZe6vBWe8mfKmwGl/UfM2xugSznw2LAO2irX0YeR7eZNGa3io5LApZnpfEq46vDxV9/k4KIithvbvk0q/7KoaCsZKfiTp6MRCWLjEh9mpgMDcJA9S+TSyrmyfB0ixjD33SLoE9kpAKZfrrmCrMyme52aTsk2Tk9VjWitiWarrQDmVYVyHTqZusXyn9tf5OIxLOfdzKZD0lbk4uSywlYGgYtf1nCtlGsEc70XXc8cSRn+qMRAXTmZnVtNqz+eF4oVWa+E60yCdY8dOxxt4GSe8WGrFfAb3a90nBwBUV+v7rZVyZoeluFiM8BQ3ZqNvHLMI69BUWAGfEURLYRC729+Y9OzgXYX5ZGnxqLx0UCOpNUmZxyRVvjxCxIYkfQHp+GbRQd1K20U0fr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:43.2011 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e8f9f255-7260-44dc-c011-08df4ee645fa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000208.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7891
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

Implement AMDGPU_PCS_OP_START and AMDGPU_PCS_OP_STOP as far as they do
not depend on the sampling method. No method is implemented yet, so
START fails with -EOPNOTSUPP before any of the steps below; the next
patch removes that.

The trap handler only records the PC if the PC sampling flag of the
method is set in the first-level TMA of the file's GPUVM. START sets
the flag. It is per file while a file can have several sessions: a
STOP, or a START that fails, clears it when the file is left without a
started session of the method and, if it was set, remaps the compute
user queues of the file so that none of their waves is still in the PC
sampling part of the trap handler. Nothing is remapped on a device
without compute user queues.

These steps cannot run under the feature's lock, so START and STOP are
serialized on the XCP by a second lock, op_lock, as the profiler
callbacks describe it.

START fails with -EALREADY for a started session and with -EBUSY
during a GPU reset or while the device is suspended. DESTROY of a
started session fails with -EBUSY. file_release stops the started
sessions of a file.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c   | 284 +++++++++++++++++-
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h   |   6 +
 2 files changed, 284 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
index 2bd764c119d6..ecd081ed22ab 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
@@ -25,6 +25,7 @@
 #include <linux/errno.h>
 #include <linux/limits.h>
 #include <linux/mutex.h>
+#include <linux/pm_runtime.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/xarray.h>
@@ -48,6 +49,8 @@ struct amdgpu_pcs_session {
 	struct drm_file *filp;
 	/* enum amdgpu_pcs_method */
 	u32 method;
+	/* started and not stopped since; under amdgpu_pcs_mgr.lock */
+	bool started;
 };
 
 /* A sampling method a GFX IP version supports, with its interval limits */
@@ -352,22 +355,282 @@ static int amdgpu_pcs_destroy(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 {
 	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
 	struct amdgpu_pcs_session *session;
+	int ret = 0;
 
 	if (args->flags)
 		return -EINVAL;
 
 	mutex_lock(&pcs_mgr->lock);
 	session = amdgpu_pcs_find_session(pcs_mgr, filp, args->trace_id);
-	if (session)
+	if (!session) {
+		ret = -EINVAL;
+	} else if (session->started) {
+		/* Still in use: not freed below */
+		session = NULL;
+		ret = -EBUSY;
+	} else {
 		amdgpu_pcs_remove_session(pcs_mgr, args->trace_id, session);
+	}
 	mutex_unlock(&pcs_mgr->lock);
 
-	if (!session)
+	kfree(session);
+
+	return ret;
+}
+
+/*
+ * Set or clear the PC sampling flag of a method in the first-level TMA of
+ * the file's GPUVM; the trap handler only records the PC with the flag set.
+ * Reserves the VM root: called without the lock and the reset domain.
+ *
+ * The flag is per file. START sets it; STOP, or a START that fails, clears
+ * it when the file is left without a started session of the method, both
+ * under amdgpu_pcs_mgr.op_lock.
+ */
+static int amdgpu_pcs_set_trap_flag(struct amdgpu_device *adev,
+				    struct drm_file *filp, u32 method,
+				    bool enable, bool *changed)
+{
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
+	u64 mask;
+
+	switch (method) {
+	case AMDGPU_PCS_METHOD_HOSTTRAP:
+		mask = AMDGPU_TRAP_FLAG_PCS_HOSTTRAP;
+		break;
+	default:
 		return -EINVAL;
+	}
 
-	kfree(session);
+	/* The file has no trap handler, so nothing would be recorded */
+	if (!fpriv->vm.trap_obj)
+		return -EOPNOTSUPP;
 
-	return 0;
+	return amdgpu_trap_set_flags(adev, &fpriv->vm, fpriv->vm.trap_obj,
+				     mask, enable, changed);
+}
+
+/*
+ * Clear the flag; returns true if it was set. A failure only leaves the
+ * file's waves being recorded.
+ */
+static bool amdgpu_pcs_clear_trap_flag(struct amdgpu_device *adev,
+				       struct drm_file *filp, u32 method)
+{
+	bool changed = false;
+	int ret;
+
+	ret = amdgpu_pcs_set_trap_flag(adev, filp, method, false, &changed);
+	if (ret)
+		dev_dbg(adev->dev,
+			"Failed to clear the PC sampling flag of method %u, ret=%d\n",
+			method, ret);
+
+	return changed;
+}
+
+/*
+ * Whether @filp has a started session of @method on the XCP, and so needs
+ * its PC sampling flag. Called with the lock held.
+ */
+static bool amdgpu_pcs_file_started(struct amdgpu_pcs_mgr *pcs_mgr,
+				    struct drm_file *filp, u32 method)
+{
+	struct amdgpu_pcs_session *session;
+	unsigned long trace_id;
+
+	lockdep_assert_held(&pcs_mgr->lock);
+
+	xa_for_each(&pcs_mgr->sessions, trace_id, session)
+		if (session->filp == filp && session->method == method &&
+		    session->started)
+			return true;
+
+	return false;
+}
+
+/*
+ * Remap the file's compute user queues after its flag was cleared, so that
+ * none of their waves is still in the PC sampling part of the trap handler.
+ * Waits for the reset domain: called without the lock.
+ */
+static void amdgpu_pcs_remap_queues(struct amdgpu_device *adev,
+				    struct drm_file *filp)
+{
+	struct amdgpu_fpriv *fpriv = filp->driver_priv;
+
+	/* No compute user queues on this device: nothing to remap */
+	if (!adev->userq_funcs[AMDGPU_HW_IP_COMPUTE])
+		return;
+
+	/* The helper reports a failure, which does not undo the stop */
+	amdgpu_userq_remap_queues(&fpriv->userq_mgr);
+}
+
+/*
+ * Stop a session that is started. No method can be started yet. Called with
+ * the lock held.
+ */
+static void amdgpu_pcs_stop_session(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				    struct amdgpu_pcs_session *session)
+{
+	lockdep_assert_held(&prof_xcp_mgr->pcs_mgr.lock);
+
+	switch (session->method) {
+	default:
+		WARN_ON_ONCE(1);
+		break;
+	}
+}
+
+static int amdgpu_pcs_start(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+			    struct drm_file *filp,
+			    struct drm_amdgpu_pcs_args *args)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_device *adev = prof_xcp_mgr->adev;
+	struct device *dev = adev_to_drm(adev)->dev;
+	struct amdgpu_pcs_session *session;
+	bool keep_flag;
+	u32 method = 0;
+	int ret;
+
+	if (args->flags)
+		return -EINVAL;
+
+	/* It may be held by an op that waits for a GPU reset */
+	ret = mutex_lock_killable(&pcs_mgr->op_lock);
+	if (ret)
+		return ret;
+
+	mutex_lock(&pcs_mgr->lock);
+	session = amdgpu_pcs_find_session(pcs_mgr, filp, args->trace_id);
+	if (session)
+		method = session->method;
+	mutex_unlock(&pcs_mgr->lock);
+	if (!session) {
+		ret = -EINVAL;
+		goto out_op;
+	}
+
+	/* No sampling method can be started yet */
+	ret = -EOPNOTSUPP;
+	goto out_op;
+
+	/* Flag first, without the lock: nothing is recorded until it is set */
+	ret = amdgpu_pcs_set_trap_flag(adev, filp, method, true, NULL);
+	if (ret)
+		goto out_op;
+
+	/* Prepared before the lock is taken again; dropped if not needed */
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		goto out_flag;
+
+	mutex_lock(&pcs_mgr->lock);
+
+	session = amdgpu_pcs_find_session(pcs_mgr, filp, args->trace_id);
+	if (!session) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+	if (session->started) {
+		ret = -EALREADY;
+		goto out_unlock;
+	}
+	if (session->method != method) {
+		/* destroyed and created again in the meantime */
+		ret = -EINVAL;
+		goto out_unlock;
+	}
+
+	/* No start during a GPU reset or while the device is suspended */
+	if (!amdgpu_profiler_hw_trylock(adev)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	switch (method) {
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	amdgpu_profiler_hw_unlock(adev);
+out_unlock:
+	mutex_unlock(&pcs_mgr->lock);
+
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+
+out_flag:
+	/*
+	 * Nothing was started: take the flag back, unless the file has a
+	 * started session of the method, and remap as a STOP does.
+	 */
+	if (ret) {
+		mutex_lock(&pcs_mgr->lock);
+		keep_flag = amdgpu_pcs_file_started(pcs_mgr, filp, method);
+		mutex_unlock(&pcs_mgr->lock);
+
+		if (!keep_flag &&
+		    amdgpu_pcs_clear_trap_flag(adev, filp, method))
+			amdgpu_pcs_remap_queues(adev, filp);
+	}
+
+out_op:
+	mutex_unlock(&pcs_mgr->op_lock);
+
+	return ret;
+}
+
+static int amdgpu_pcs_stop(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+			   struct drm_file *filp,
+			   struct drm_amdgpu_pcs_args *args)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_device *adev = prof_xcp_mgr->adev;
+	struct amdgpu_pcs_session *session;
+	bool clear_flag = false;
+	u32 method = 0;
+	int ret;
+
+	if (args->flags)
+		return -EINVAL;
+
+	/* It may be held by an op that waits for a GPU reset */
+	ret = mutex_lock_killable(&pcs_mgr->op_lock);
+	if (ret)
+		return ret;
+
+	mutex_lock(&pcs_mgr->lock);
+	session = amdgpu_pcs_find_session(pcs_mgr, filp, args->trace_id);
+	if (!session) {
+		ret = -EINVAL;
+	} else {
+		method = session->method;
+
+		if (session->started)
+			amdgpu_pcs_stop_session(prof_xcp_mgr, session);
+		else
+			ret = -EALREADY;
+
+		/* Another started session of the file needs the flag */
+		clear_flag = !amdgpu_pcs_file_started(pcs_mgr, filp, method);
+	}
+	mutex_unlock(&pcs_mgr->lock);
+
+	if (!clear_flag)
+		goto out_op;
+
+	/* The session is stopped whether or not these succeed */
+	if (amdgpu_pcs_clear_trap_flag(adev, filp, method))
+		amdgpu_pcs_remap_queues(adev, filp);
+
+out_op:
+	mutex_unlock(&pcs_mgr->op_lock);
+
+	return ret;
 }
 
 /**
@@ -408,8 +671,10 @@ int amdgpu_pcs_ioctl(struct drm_file *filp, struct drm_amdgpu_pcs_args *args)
 		return amdgpu_pcs_destroy(prof_xcp_mgr, filp, args);
 
 	case AMDGPU_PCS_OP_START:
+		return amdgpu_pcs_start(prof_xcp_mgr, filp, args);
+
 	case AMDGPU_PCS_OP_STOP:
-		return -EOPNOTSUPP;
+		return amdgpu_pcs_stop(prof_xcp_mgr, filp, args);
 
 	default:
 		dev_dbg(prof_xcp_mgr->adev->dev, "Invalid PC sampling op: %u\n",
@@ -434,6 +699,7 @@ static int amdgpu_pcs_init(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 		return ret;
 
 	mutex_init(&pcs_mgr->lock);
+	mutex_init(&pcs_mgr->op_lock);
 	/* trace_id 0 is not used */
 	xa_init_flags(&pcs_mgr->sessions, XA_FLAGS_ALLOC1 | XA_FLAGS_ACCOUNT);
 	pcs_mgr->next_trace_id = 0;
@@ -453,10 +719,14 @@ static void amdgpu_pcs_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 		kfree(session);
 	xa_destroy(&pcs_mgr->sessions);
 
+	mutex_destroy(&pcs_mgr->op_lock);
 	mutex_destroy(&pcs_mgr->lock);
 }
 
-/* Destroy the sessions @filp still has */
+/*
+ * Stop and destroy the sessions @filp still has. Its PC sampling flag and
+ * queues are left alone: the GPUVM and the queues go away right after.
+ */
 static void amdgpu_pcs_file_release(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 				    struct drm_file *filp, bool hw_accessible)
 {
@@ -469,6 +739,8 @@ static void amdgpu_pcs_file_release(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr
 		if (session->filp != filp)
 			continue;
 
+		if (session->started)
+			amdgpu_pcs_stop_session(prof_xcp_mgr, session);
 		amdgpu_pcs_remove_session(pcs_mgr, trace_id, session);
 		kfree(session);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
index f351ff42af4a..d501db308300 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
@@ -50,6 +50,12 @@ struct amdgpu_pcs_hosttrap {
 struct amdgpu_pcs_mgr {
 	/* protects the PC sampling state of the XCP */
 	struct mutex lock;
+	/*
+	 * Serializes START and STOP on the XCP, which change the PC sampling
+	 * flag of a file and remap its queues without @lock. Taken before the
+	 * reset domain and @lock, with a wait that can be killed.
+	 */
+	struct mutex op_lock;
 	/*
 	 * The sessions, struct amdgpu_pcs_session, by trace_id. CREATE reserves
 	 * a trace_id without @lock; a session is stored, looked up and removed
-- 
2.56.1

