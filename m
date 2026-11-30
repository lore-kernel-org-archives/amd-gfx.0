Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DE1606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AdFpQbsq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9DF710F01A;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011020.outbound.protection.outlook.com [52.101.57.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAAC010F014
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qTOqf9wYFXNZ6DkBlKb3gqSqaMUTmC3JsX89KYXizCrz3BAO1DRl2mrsQKn5+hKWcBZZfbI9OYBpoMREnODExymgIOfK958PXXQwgG5JFR8TD2BKR52dchp71MIOw6w1L5rGeDHdOI1aIfO3pEXImNaf29l7drNLoyfG+QnTXcYHlB5wf5/6gj3LssXJDfX8teAZ1Uf3EZRR+XOZZeRlmRDw1cwGq2o26oOch38mRWbMV0/EKjojlE7d38pYbwOoSU+Qglnvt6T9Sv6zeeVwT2atqKfEPiNnszmGRbuCL8Dwthe91qYEawksX0+vCVurhtXIt/Dt+zP87P2RT23mVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T+s/7TT5sEjZyCsanJXThLXC3MmYzRboxyverzLh34o=;
 b=IWwm23yvkc/Cviil7ibzJrADpeZTVFqVTdSgM1DPUS5svKoUMDbBsE6H4772WGQHDDUywjyqyOCA16tRBrD9bwr1KeNgF/UVYU2ol3YDzRd5Zm+33S9zAyTrej1lL8aU3p080nfyWkHU6sBViljc5c3SAJLqvSEet2oCaugsAYzU8gnr/a61B3w3pRHHoedMo7ZlZm0GfttKuPKmMjggLwLRny7naqhOanyrVg1KYLwvM0+zuaKcUEb1Wxy/erI0iqnS7XI3noal4QwfMOQ88l5ZE0+Bmdlzai0sZCemYQdSamYLQrkWw0cSzEHjpZ1SvpD1Ft6/EO3sLq6doJZGTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T+s/7TT5sEjZyCsanJXThLXC3MmYzRboxyverzLh34o=;
 b=AdFpQbsqRJUMTaHWNcYZ0BYQFxjNmvbTTcbcgvnlHKIOGlK11xyOnXpEq3bTXSje9d5l576D+u134PTfAcBSUrns6dpeUuVZYf2Bm/zw6qF4FCHxc4DdFE65jizz8SaJ/0Z3OqwjY2d7IXgkSX5whQodBeZ72hMIRi9Xj+ZAtQI=
Received: from BY5PR16CA0014.namprd16.prod.outlook.com (2603:10b6:a03:1a0::41)
 by DS7PR12MB5718.namprd12.prod.outlook.com (2603:10b6:8:71::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:31:38 +0000
Received: from SJ5PEPF00000205.namprd05.prod.outlook.com
 (2603:10b6:a03:1a0:cafe::2f) by BY5PR16CA0014.outlook.office365.com
 (2603:10b6:a03:1a0::41) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF00000205.mail.protection.outlook.com (10.167.244.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:37 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:37 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 10/28] drm/amdgpu: add per-XCP profiler features with
 on-demand setup
Date: Mon, 30 Nov 2026 08:30:59 -0500
Message-ID: <20261130133117.3281156-11-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000205:EE_|DS7PR12MB5718:EE_
X-MS-Office365-Filtering-Correlation-Id: 17836c74-325e-4539-2fab-08df4ee642c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|18002099003|22082099003|10067099003|11063799006|5023799004|56012099006|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 76a8Egoo1QEUCIVeJgwAZ6AyJe7hq+qvjbXmsh7gatxyBLeqXC6ME9V4WYyzlryFnApRcsopAeTXNMa++JwyEp0vIaO6PTJvJfjW+uZod9FQZZTUH3SA2St2h4+53VLbDUyDVXs8v1fW4yHdQhFIqP81i1BmpzWjf+6tpbPqAyihPtYDM5dK/Ule4ja+kQes/5YBUhFuveSklSQ7xg8Nk2VZgg5oOGWYOnJHnXUZlv4EG5RI+u67H/+Mf4n+NJQlmOn+amSSegZljvLzqjMiUJE9+/8uGMTVPfn7G7sQ4tOa9DI58gB2zarznqx5UaUG1xkU1O3xH8Qac+gCH/xG1Y4+sKY2AY/oK2dkIewNfytRUVBzzFkXq20kfj5dzZHUN/w8Z3iEtsmXup7xy71GuiKJH0oHJ324BMEPI1jJBQQDLhGVDwUzWd1euSQym2t/wTT4M2wCbpdsoJOU9yqdTwuYgI3BQPkNctdCNC+t4PYMI3MoU9MbViSAFTTFpU01UVqkjix52/qasdtwUxGH/8gahsnQxRHwvCn43LCt5BvCwo4W24BVNuVmTTHkDkVo9tQzotkn9v9a26DbB569mY+uTmT9rqVj0ZuqogRITpLhrKtQYMmPFIUGF2g9TLglscEfTbYiFbmuxaWnZurfICiRpMhswSWPrq2EiJmzN54g4gk6T4qbUohud2y+ocL8kp8IIVdo5VRF33ztS/+Sxg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(11063799006)(5023799004)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oevcxwfM8EUSBE/xOWTbjoCYhVzAv/bKja/If0CZdrbfo5CK3HthCCJhR7Akm2qj0TqMaGLjbERY9Qw8IaTp7DQ858lWykrSoMfBNZF3nu5rvsAh2gdcZjEGfFvs0wh9FB6HakABX/KU8yVJJM9lSaMGsIZK5NlKSyuhLPa1SUUzbcVTDRf0y49QMN6PcWXwmFjk3f0OTvQFhmT2kRldvru0rIBMYyQ4WGUHR22NAtN4UP2dvSzKXptaYTEAX5pXbrpV8qcEFedKpmgu6h+yAt0DvYR4QxAbxqScW2wO7jHORa6OfpFHFGLzk3vChNrXut737SDOXfCG5bdxiAgxmVL4YAx8f+XjRrlNg8mjaNGSLhyfpzy8TnPPeQhj8k4xREH5YaZbaDIyP47T23euVVGgANT/QuAP9RxLFKvm7vOvYitwQSuenanzLElDd2l1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:37.8223 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17836c74-325e-4539-2fab-08df4ee642c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000205.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5718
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

Partition-scoped profiler features such as PC sampling have one set of
hardware per XCP, so their state belongs to the XCP, not to the files
using them.

Add struct amdgpu_profiler_funcs with an init and a fini callback, and
a table of the features, indexed by enum amdgpu_profiler_feature. The
table is empty for now.

A feature is set up on an XCP on its first use there: its ioctl ops
call amdgpu_profiler_feature_setup(), which runs init under a per-XCP
setup lock and then sets the feature's bit in a per-XCP bitmask. A
failed init is retried on the next use. A file that is not bound to a
partition gets -EACCES. fini is called first thing in
amdgpu_device_fini_sw().

Everything else is up to the feature: its ops start and stop it and
protect its state with its own lock.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c   |  6 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c | 99 ++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h | 55 +++++++++++
 3 files changed, 160 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index a1f214cef102..3d5c11cd58ee 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4426,6 +4426,12 @@ void amdgpu_device_fini_sw(struct amdgpu_device *adev)
 	int i;
 	bool px;
 
+	/*
+	 * First, while the IP blocks and the memory manager the profiler
+	 * features were set up with still exist.
+	 */
+	amdgpu_profiler_device_fini(adev);
+
 	amdgpu_device_ip_fini(adev);
 	amdgpu_fence_driver_sw_fini(adev);
 	amdgpu_ucode_release(&adev->firmware.gpu_info_fw);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
index f746bae1dbf7..4a1f0c57133a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.c
@@ -204,6 +204,77 @@ int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *f
 	return ret;
 }
 
+/* The per-XCP features, indexed by enum amdgpu_profiler_feature */
+static const struct amdgpu_profiler_funcs *const
+amdgpu_profiler_features[AMDGPU_PROFILER_FEATURE_COUNT] = {
+	/* no features yet */
+};
+
+/*
+ * The features that are set up on the XCP. Read without the setup lock, so
+ * that a feature that is already set up costs no lock.
+ */
+static unsigned long
+amdgpu_profiler_xcp_setup_mask(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
+{
+	/* pairs with smp_store_release() in amdgpu_profiler_feature_setup() */
+	return smp_load_acquire(&prof_xcp_mgr->setup);
+}
+
+/**
+ * amdgpu_profiler_feature_setup - set up a feature on an XCP on first use
+ * @prof_xcp_mgr: the calling file's fpriv->prof_xcp_mgr; NULL if the file is
+ *                not bound to a partition
+ * @feature: the feature
+ *
+ * Called by a feature at the start of its ioctl, inside the profiler ioctl's
+ * drm_dev_enter() section and before it takes its own lock. Runs the
+ * feature's init callback unless the feature is already set up on the XCP.
+ *
+ * Return: 0 if the feature is set up, -EACCES if the file is not bound to a
+ * partition, -EINVAL for an unknown feature, or the error from init.
+ */
+int amdgpu_profiler_feature_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				  enum amdgpu_profiler_feature feature)
+{
+	const struct amdgpu_profiler_funcs *funcs;
+	unsigned int i = feature;
+	int ret = 0;
+
+	BUILD_BUG_ON(AMDGPU_PROFILER_FEATURE_COUNT > BITS_PER_LONG);
+
+	if (!prof_xcp_mgr)
+		return -EACCES;
+
+	if (WARN_ON_ONCE(i >= ARRAY_SIZE(amdgpu_profiler_features)))
+		return -EINVAL;
+
+	funcs = amdgpu_profiler_features[i];
+	if (WARN_ON_ONCE(!funcs))
+		return -EINVAL;
+
+	/* Already set up: the common case, no lock needed */
+	if (amdgpu_profiler_xcp_setup_mask(prof_xcp_mgr) & BIT(i))
+		return 0;
+
+	mutex_lock(&prof_xcp_mgr->setup_lock);
+	if (!(prof_xcp_mgr->setup & BIT(i))) {
+		ret = funcs->init ? funcs->init(prof_xcp_mgr) : 0;
+		if (!ret) {
+			/* publish only after init has set everything up */
+			smp_store_release(&prof_xcp_mgr->setup,
+					  prof_xcp_mgr->setup | BIT(i));
+		} else if (ret != -EOPNOTSUPP) {
+			dev_dbg(prof_xcp_mgr->adev->dev,
+				"Failed to init profiler %s on xcp %u (%d)\n",
+				funcs->name, prof_xcp_mgr->xcp_id, ret);
+		}
+	}
+	mutex_unlock(&prof_xcp_mgr->setup_lock);
+
+	return ret;
+}
+
 /* Called once from amdgpu_device_init(), before any file can be opened */
 void amdgpu_profiler_device_init(struct amdgpu_device *adev)
 {
@@ -212,7 +283,35 @@ void amdgpu_profiler_device_init(struct amdgpu_device *adev)
 
 	for (xcp_id = 0; xcp_id < MAX_XCP; xcp_id++) {
 		prof_xcp_mgr = &adev->prof_mgr.prof_xcp_mgr[xcp_id];
+		prof_xcp_mgr->adev = adev;
 		prof_xcp_mgr->xcp_id = xcp_id;
+		mutex_init(&prof_xcp_mgr->setup_lock);
+		prof_xcp_mgr->setup = 0;
+	}
+}
+
+/*
+ * Called first thing in amdgpu_device_fini_sw(), after all files are closed
+ * and before the IP blocks and the memory manager are torn down.
+ */
+void amdgpu_profiler_device_fini(struct amdgpu_device *adev)
+{
+	struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr;
+	const struct amdgpu_profiler_funcs *funcs;
+	unsigned int i;
+	u32 xcp_id;
+
+	for (xcp_id = 0; xcp_id < MAX_XCP; xcp_id++) {
+		prof_xcp_mgr = &adev->prof_mgr.prof_xcp_mgr[xcp_id];
+		i = ARRAY_SIZE(amdgpu_profiler_features);
+
+		while (i--) {
+			funcs = amdgpu_profiler_features[i];
+			if (test_bit(i, &prof_xcp_mgr->setup) && funcs->fini)
+				funcs->fini(prof_xcp_mgr);
+		}
+		prof_xcp_mgr->setup = 0;
+		mutex_destroy(&prof_xcp_mgr->setup_lock);
 	}
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
index 39de18100431..2098f32a0c3e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_profiler.h
@@ -25,6 +25,7 @@
 #ifndef __AMDGPU_PROFILER_H__
 #define __AMDGPU_PROFILER_H__
 
+#include <linux/mutex.h>
 #include <linux/types.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
@@ -33,8 +34,59 @@
 
 struct amdgpu_device;
 
+struct amdgpu_profiler_xcp_mgr;
+
+/*
+ * The per-XCP profiler features the driver can support: the index of a
+ * feature in amdgpu_profiler_features[] and its bit in
+ * amdgpu_profiler_xcp_mgr.setup.
+ */
+enum amdgpu_profiler_feature {
+	/* no features yet */
+	AMDGPU_PROFILER_FEATURE_COUNT
+};
+
+/**
+ * struct amdgpu_profiler_funcs - per-XCP profiler feature callbacks
+ * @name: feature name, for log messages
+ * @init: set up the per-XCP software state on the first use of the feature on
+ *        an XCP. Must not start the hardware. On error nothing is left set up
+ *        and @init is called again on the next use; -EOPNOTSUPP if the device
+ *        does not support the feature.
+ * @fini: free the per-XCP software state at device teardown. Must not touch the
+ *        hardware.
+ *
+ * All callbacks are optional and only called for a feature that is set up on
+ * the XCP.
+ *
+ * Locking:
+ * - Order: drm_dev_enter(), the setup lock, the feature's lock. The framework
+ *   only takes the setup lock, around @init; a feature protects its state
+ *   with its own lock.
+ */
+struct amdgpu_profiler_funcs {
+	const char *name;
+	int (*init)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr);
+	void (*fini)(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr);
+};
+
 struct amdgpu_profiler_xcp_mgr {
+	struct amdgpu_device           *adev;
 	u32                            xcp_id;
+	/*
+	 * Held while a feature's init runs, to serialize it. Owned by the
+	 * framework: a feature must not take it, it uses its own lock.
+	 */
+	struct mutex                   setup_lock;
+	/*
+	 * One bit per feature: set once the feature is set up on this XCP,
+	 * see amdgpu_profiler_feature_setup(), and not cleared again before
+	 * the device goes away. Set under @setup_lock, read without it.
+	 * Owned by the framework as well.
+	 */
+	unsigned long                  setup;
+
+	/* the per-XCP state of each feature goes here */
 };
 
 struct amdgpu_profiler_mgr {
@@ -46,6 +98,9 @@ int amdgpu_profiler_set_perfcount(struct amdgpu_device *adev, struct drm_file *f
 int amdgpu_profiler_release_device(struct amdgpu_device *adev, struct drm_file *filp);
 int amdgpu_profiler_ioctl(struct drm_device *dev, void *data, struct drm_file *filp);
 void amdgpu_profiler_device_init(struct amdgpu_device *adev);
+void amdgpu_profiler_device_fini(struct amdgpu_device *adev);
 void amdgpu_profiler_mgr_init(struct drm_file *filp);
+int amdgpu_profiler_feature_setup(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				  enum amdgpu_profiler_feature feature);
 
 #endif /* __AMDGPU_PROFILER_H__ */
-- 
2.56.1

