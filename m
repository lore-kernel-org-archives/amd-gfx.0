Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D680B606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 20:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GG/3fvBe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 787A710F8C5;
	Tue, 29 Dec 2026 20:34:03 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010001.outbound.protection.outlook.com
 [40.93.198.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1838510F481;
 Tue, 29 Dec 2026 20:33:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WN0OInQxnMW+S8JHlsoaeHFrkwTLy/AJF6NW2E5it/RPLXvFqqFYZqi8lcOehNn3yc+UTOZXbkZjE4koAfYd98AVbU3FPPYx1pYgQYHCLY2hsik2qAWyP6Q8ypWmw5aegT9i7k6pYN1kb/sYP+OEIgGeJs7IGKap9U3kLdQ8ZK5iiQRyYfaFipgSiUgBx04KURuy/X3vNOPEw0g5jHxEc7M41v4+Vj7w1UAAtBb681RbkQPDWy5cWULWITvQq3lOvPY3/sxKMjaU3086Ksq5qUvq1bV3MiU0b9XMIAGHFvLxPZ6mUUkAjHNhfKnAnk7kpZvnjS0L/4VgFtEuf4Od9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P9x6v1YPMfFSLf8Cg4qpYMRKzoBT+9bFoMldBQiTLy8=;
 b=uHsYNCazMmFS1JKUQ7bFzg4GoElLHu5PuA/WWqoiEO5FCZX4G6q4cx50AkNbr8E9OgwCk+6uoTGeR4ryEn8+ZsP/3SF/iNc6WFsWJucOeLCQBgfqlSg/qyHErg7IEGs7iCd5rPxJYXtsL5LqX6yrnb7bKyb5mqTN6gWTp8b2OxyS/7/1cohNnO99PDgO20UWeXPRoYbyFQs7MokNZPTRUaSz8kK74SDk66iSP2GMD1tLnQdvOfjqlf8gtkzHLIE4r2v9ZR4JaaKxj3Ek79Y1yvRtRlQZnv6In0IhD0uvIBG1vRybaJzz7MG1ZQMrDT99VhjxHKxOhDP3lQYEubYEWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P9x6v1YPMfFSLf8Cg4qpYMRKzoBT+9bFoMldBQiTLy8=;
 b=GG/3fvBexHvpWxGtEoXHPgeTfztwdIjAPBhTqpGsR8csYub3t6o495e+j5EAGbmrIuodeJ/WFKxsRHy46KXLOBtTOoa+oGfCoQDvYEOEhmS3MD0jCPdInihmYJjbCbtqmxVuwg26GU3eOztYhM+2gZuRxOih+N8LCy56xPSF/U8=
Received: from PH7P220CA0121.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::10)
 by CY5PR12MB6108.namprd12.prod.outlook.com (2603:10b6:930:27::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 20:33:50 +0000
Received: from PH1PEPF00062F29.namprd02.prod.outlook.com
 (2603:10b6:510:327:cafe::d) by PH7P220CA0121.outlook.office365.com
 (2603:10b6:510:327::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Tue, 29
 Dec 2026 20:33:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH1PEPF00062F29.mail.protection.outlook.com (10.167.243.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 20:33:50 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 14:33:50 -0600
Received: from flamewok (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport;
 Tue, 29 Dec 2026 14:33:49 -0600
From: <sunpeng.li@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: <amd-gfx@lists.freedesktop.org>, Harry Wentland <harry.wentland@amd.com>, 
 Alex Hung <alex.hung@amd.com>, Vitaly Prosyak <vitaly.prosyak@amd.com>,
 "Prike Liang" <Prike.Liang@amd.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, Leo Li <sunpeng.li@amd.com>
Subject: [PATCH i-g-t 1/3] lib/igt_amd: add igt_amd_gpu_recover()
Date: Tue, 29 Dec 2026 15:33:33 -0500
Message-ID: <20261229203335.58356-2-sunpeng.li@amd.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229203335.58356-1-sunpeng.li@amd.com>
References: <20261229203335.58356-1-sunpeng.li@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F29:EE_|CY5PR12MB6108:EE_
X-MS-Office365-Filtering-Correlation-Id: 69c6bfc6-7d33-4b39-ad3a-08df65eb0c23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: uIxaoiTvTB0y7mevE5CduR1sstfyMIK/GJqA/4g5Vqm3bzYPmiqtdQagwfbbYFJxrjvRHwYDnbSAAv4pRCA0WWdYcaulKaZVcNteccouGWxpmNwLLpCDjqOrJQdC0n32G51E6pw4hHhdlJuZS6WThHJByXSB2dqJc7bO/MH+ZgcHxKVRIrUsYkQnMCJjXtpxD3i4RRLwZiswRncxN1M7tUNzrHrT0ZXm7PhieMqT0EctqhaHOwh/WoyRjgaorlhpZDJW4M+VLYJvG6Qu4Lie5ACz3lwDsI1KSp/geQpBjW5aMh+DGHJHZtfEpRCZxcyBBNfrCZ5+dNtCRFG+1Vq+SjJOQXJtXEN38NjR6BDofVDVMNXihTiMYakY/i5J64uR/rUx9SzY2JVRWVm2FSlc77hui3ohWCJ/tz5PD2LHhOEVPwX8hH+Q0XvMkYGsd5s96tJuy4DadAcZUKlfOC6qJSRgLIjoVK7iL2xQ13OA1apVx+0hzHd/vdWUs4oGN8WNoRhw+hANhQojm1QTLRWVuAJuDT9E5SueHa+X5s00IXS5PwEmB8aw14cxjC4wNfXsJsgwcQ4PFOoOZ50z5l89QRnFB7UxMdFd+WCxqzQ7mRDpRQOFDGY46vtbAhH6KzWEZUTYGiNQb/a4CJ5gvJOd1KNY9c/amGHRp029wRq4bevtTMmO1iT8axbq4XI/EFNsZ2Jay6YzwtTynnsubo5JHw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: phQoEMlIT6gfiHJWyqsaRIvWJQlkxZGU8XiEtq2orZZ/tsoYUH7ehU+gq9mxzn7R9vbAYi/0O4KBmGTgc/cxL+/GrVH+hnLe4ex5GbZ0CrWPnzEYY25f87YE+CVxxaxivi4CQ6vJF9qvMw0nNkBiTE2vfVSt7RKM+zoGce1kdAuRcqZ4lgnrszwWxzuEAYRCxFP6hZX2M/s3f1qXT/h13IT447sFeMbW93craDblolPmHhajXbqn4yDbGVZR8nbNLdh3Um0aEdvwNT3ki77H7wkC4qzcGSBDmPfVMn5svurT9RWs/MuT2qFg5roEstq+uSp7DbDwz4XcbL5iiKZLhp4H7DEiu9wnc5Uu8nknR3CXOEGvIkbOA1KZ2WvM7fesKIaTU2WqPfdsvdLUvd+7S57Y6VLgX48h0obJdZswdDL3bXXsokiXJWIM6r0GEt+K
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:33:50.4236 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 69c6bfc6-7d33-4b39-ad3a-08df65eb0c23
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F29.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6108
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leo Li <sunpeng.li@amd.com>

Move the code that triggers a GPU reset through the amdgpu_gpu_recover
debugfs file out of amd_dispatch and into a helper, so that other tests
can use it.

No functional change intended. The only difference in amd_dispatch is that
the debugfs file is closed before the context's reset state is queried,
instead of after.

Signed-off-by: Leo Li <sunpeng.li@amd.com>
---
 lib/igt_amd.c               | 27 +++++++++++++++++++++++++++
 lib/igt_amd.h               |  3 +++
 tests/amdgpu/amd_dispatch.c | 19 +++----------------
 3 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/lib/igt_amd.c b/lib/igt_amd.c
index ba1cfabcf..b443c0afb 100644
--- a/lib/igt_amd.c
+++ b/lib/igt_amd.c
@@ -22,6 +22,7 @@
 
 #include <fcntl.h>
 #include <sys/stat.h>
+#include <sys/sysmacros.h>
 
 #include "igt_amd.h"
 #include "igt.h"
@@ -819,6 +820,32 @@ int igt_amd_trigger_hotplug(int drm_fd, char *connector_name)
         return 0;
 }
 
+/**
+ * igt_amd_gpu_recover: Triggers a GPU reset through debugfs
+ * @drm_fd: DRM file descriptor
+ *
+ * Reads the amdgpu_gpu_recover debugfs file, which resets the GPU. Returns once
+ * the reset is done. Signals cannot interrupt the wait.
+ */
+void igt_amd_gpu_recover(int drm_fd)
+{
+	char debugfs_path[256], tmp[10];
+	struct stat sbuf;
+	int r, fd;
+
+	r = fstat(drm_fd, &sbuf);
+	igt_assert_eq(r, 0);
+
+	sprintf(debugfs_path, "/sys/kernel/debug/dri/%d/amdgpu_gpu_recover", minor(sbuf.st_rdev));
+	fd = open(debugfs_path, O_RDONLY);
+	igt_assert_fd(fd);
+
+	r = read(fd, tmp, ARRAY_SIZE(tmp));
+	igt_assert_lt(0, r);
+
+	close(fd);
+}
+
 /*
  * igt_amd_read_link_settings:
  * @drm_fd: DRM file descriptor
diff --git a/lib/igt_amd.h b/lib/igt_amd.h
index 27a06f6f3..a22bb4869 100644
--- a/lib/igt_amd.h
+++ b/lib/igt_amd.h
@@ -209,6 +209,9 @@ int igt_amd_read_dsc_param_slice_bpg(int drm_fd, char *connector_name);
 void igt_amd_require_hpd(igt_display_t *display, int drm_fd);
 int igt_amd_trigger_hotplug(int drm_fd, char *connector_name);
 
+/* IGT GPU reset helper function */
+void igt_amd_gpu_recover(int drm_fd);
+
 /* IGT link helper functions */
 void igt_amd_read_link_settings(
 	int drm_fd, const char *connector_name, int *lane_count, int *link_rate, int *link_spread);
diff --git a/tests/amdgpu/amd_dispatch.c b/tests/amdgpu/amd_dispatch.c
index f87c66c76..4b7700619 100644
--- a/tests/amdgpu/amd_dispatch.c
+++ b/tests/amdgpu/amd_dispatch.c
@@ -5,9 +5,7 @@
  * Copyright 2023 Advanced Micro Devices, Inc.
  */
 
-#include <fcntl.h>
-#include <sys/stat.h>
-#include <sys/sysmacros.h>
+#include "lib/igt_amd.h"
 #include "lib/amdgpu/amd_memory.h"
 #include "lib/amdgpu/amd_command_submission.h"
 #include "lib/amdgpu/compute_utils/amd_dispatch_helpers.h"
@@ -48,29 +46,18 @@ amdgpu_gpu_reset_test(amdgpu_device_handle device_handle, int drm_amdgpu,
 		const struct pci_addr *pci)
 {
 	amdgpu_context_handle context_handle;
-	char debugfs_path[256], tmp[10];
 	uint32_t hang_state, hangs;
-	struct stat sbuf;
-	int r, fd;
+	int r;
 
 	r = amdgpu_cs_ctx_create(device_handle, &context_handle);
 	igt_assert_eq(r, 0);
 
-	r = fstat(drm_amdgpu, &sbuf);
-	igt_assert_eq(r, 0);
-
-	sprintf(debugfs_path, "/sys/kernel/debug/dri/%d/amdgpu_gpu_recover", minor(sbuf.st_rdev));
-	fd = open(debugfs_path, O_RDONLY);
-	igt_assert_fd(fd);
-
-	r = read(fd, tmp, ARRAY_SIZE(tmp));
-	igt_assert_lt(0, r);
+	igt_amd_gpu_recover(drm_amdgpu);
 
 	r = amdgpu_cs_query_reset_state(context_handle, &hang_state, &hangs);
 	igt_assert_eq(r, 0);
 	igt_assert_eq(hang_state, AMDGPU_CTX_UNKNOWN_RESET);
 
-	close(fd);
 	r = amdgpu_cs_ctx_free(context_handle);
 	igt_assert_eq(r, 0);
 
-- 
2.98.0

