Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965D5606A32E
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ynfKjLOO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C185610F020;
	Mon, 30 Nov 2026 13:32:05 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010048.outbound.protection.outlook.com [52.101.46.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4094710F012
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HQi2zmJeb8SkX+62HFRqpWnMHj7W0OleoQblQXOY+mFleK4jnCNnCYFsHiBa5hoMDLVULbkYhoJ4c24rxaeX4393PcCNTQkKmYiSIPTAJ9sp4+qd4S9+p2i6Nvi3BTlZRcHM9V1gydKZf+f52GdSPfOHeGy1C5OGIJsGDy+w2SgY/44ojsWGcGp8g97xNhCN/SVKfmM0geHCW4+t/UXu2FLkqCkx+OoVDL31FYfOK2mhWm64tPfmoZ5/jZGmbmwkUKVvx/X+eozg+Wd/A02JHk5o6l3qzn8s0PDhBNmzrhr1XDJXUHn1RJNoLGMbsmsnOR9v9uX+wOlplOcQWibBPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m4wm3jeYWzSjJf3p8Lr9n5iMi2JB+JIPlpJBobYpAGA=;
 b=waOe1/5XnhkzEx3O3EFW8/cI4PxJfzcYBFZ74MCIcRAomQUmvWgXpABoa/O4mRohEuBAawDsp4zdbpkbj975eyiLjVVdd4POaZPqIyQBgidQVilt1kgTYqZ1Af/N7v1eu1HlXoq7Q4Knpa2+K/GJXzb655olGULC1nI+maAL1svgccRpmOGE/o+0Y3ovPL/l/+f4s89a/SXO18AbFQUwC2GukepkZ++IOVXPIZx/nBCfR3FUNoIey9HsHAIlAsWu9oKaSkTDS4qgxgEGvYWt99fAoPEyzISkz5vw2zC0qbFvXzza5ql71liRXZu9Y5lcZX+PaBBYdFCdoI3M8koygA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m4wm3jeYWzSjJf3p8Lr9n5iMi2JB+JIPlpJBobYpAGA=;
 b=ynfKjLOONgys+I2KBquNK0R8YNNxqtdiiOtsNBtj/yVvFBpy8aJ+QDVEwu9iv2k8G7mpfWYM2UyW/4+VTjEcdrTjNzG1OateAscOCYsATLe0iO6LtUmE4WEDN9zwOySpMDMn5yKxSuro4Ti9SU55BgtvPQwhi9tW9c7lAiHSFZc=
Received: from SJ0PR05CA0150.namprd05.prod.outlook.com (2603:10b6:a03:33d::35)
 by CH3PR12MB7619.namprd12.prod.outlook.com (2603:10b6:610:14b::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:31:44 +0000
Received: from SJ5PEPF00000207.namprd05.prod.outlook.com
 (2603:10b6:a03:33d:cafe::43) by SJ0PR05CA0150.outlook.office365.com
 (2603:10b6:a03:33d::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.6 via Frontend Transport; Mon, 30
 Nov 2026 13:31:42 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:42 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:42 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 22/28] drm/amdgpu: add PC sampling sessions
Date: Mon, 30 Nov 2026 08:31:11 -0500
Message-ID: <20261130133117.3281156-23-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000207:EE_|CH3PR12MB7619:EE_
X-MS-Office365-Filtering-Correlation-Id: 330366e2-847d-4163-9eca-08df4ee645af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|6133799003|18002099003|22082099003|10067099003|5023799004|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: EKI5KxNK7Ml7vjpNsLy33bk4hCq5u7O4BMkKkYRZ28TWeI/QtT0yNABRW5A7+uztUWwogrpEg7asNweTQdgpeD3suafwjyxANSsSW7OUvNyq+36+S+qtGmxdlVKHdJtSCbtFecCllHTGPUV+OuU6LOtHs2NpBNB0vt4P379K1uatmXcKjmD06iql1Pr3frku/oHBm50qDGS5QKLe30q7Zh++KTi14Z7a3rQgoazhc6o/Zpn5H7e9R2yt9Xo8F8NCltBNizHpQDSC2kDEOwT3pUJoWk/bumNwcfIuRpXzCc8PTTJJU6Osnl91fdnq8vqV2GtDtlLKFNmea/YcOV0Mv5Ndpq5xtfWH/N7KDejPRUPuokAHCCLHH/KjOZU3gGPgNq1s4JH1WxpPO88V44rEFxXIU3Z7qLzF2YcNnbDeLfLPARvDAdCCwRn9NaT237IZzsA9BUyw/Q2tr+epVDpuVDCmhoQKeX96WI+dX64FYz6ABp710rCqi+deyJJyfay/gIytsFbOhXE8PrAO7iSLuAynxPH2uNJdE8rEyTxu9r2YOZVdKEBmRf584hUgGSxai8pK0uzO4qISU4U6tLUKAeM1rK0VK4cTr7I4JVfa8g1GrA8R8oiuaMq3HW7VDd7O0fgpLkucdbsjBHbehjMOrTyE4MlEG7MWbSem2+pRyGi1kstP09dMTg08zK9hMHGjBOUr7ysYLdJ0o8lQ6conzw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(6133799003)(18002099003)(22082099003)(10067099003)(5023799004)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3FatTFeESyAJcj3Ga8Loux2YiT7xPgw6fNGAyzIzG09X2s7Tnkm/AUZWAYDwRQQMrys60zCMoH0WfPf3EQXzoOp1NMwxxNPIwm8RSL+NLicJpr1ySQHyU/oqjHQWpP3QYY84J9e6gAwxJ93zRXR+Hs0NzeQAirREvKi3sA4jQT6kPs7Kns1I2JJo1pH3sHmxjwtqc2ujJhXkVsHzCqpnaVp1UoMbLshuxQOyWmtVvKvZNAKlUvR20EXujvd9mT2XxYMZg1BI6vPK1tsjk/fi8tGqo0NQr1m4x6k/RC7GIICXLcb3TdfVAYWcv6jBRJ+rU3GMQ9fA2SIzqAEodBjMFyApmNGZCyOmK6KklwXtZjwxFWS7NHnwWOkkTngrD6hF3eboSbmc6njEo1HOg265yb3KqaKujvtdVb5DDimArQdJ/CqxLaiuayCGORJrWHnB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:42.7484 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 330366e2-847d-4163-9eca-08df4ee645af
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000207.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7619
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

Implement AMDGPU_PCS_OP_CREATE and AMDGPU_PCS_OP_DESTROY. A session is
what a file creates before it can start sampling; it is identified by
a trace_id that is unique on the XCP and belongs to the file that
created it. file_release destroys the sessions a file leaves behind.

CREATE takes a format: method, unit and interval. A method or unit the
device does not support fails with -EOPNOTSUPP, an interval out of
range with -EINVAL. All the sessions of a method on an XCP share one
format: the first session sets it, and a CREATE that asks for another
one fails with -EEXIST and returns the format in use.

A file can create any number of sessions; their memory is charged to
the memory cgroup of the caller.

While there are sessions, QUERY_CAPABILITIES without
AMDGPU_PCS_QUERY_TYPE_FULL only returns the formats in use.

Starting and stopping a session is added by a later patch.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c   | 266 ++++++++++++++++++
 .../gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h   |  23 ++
 2 files changed, 289 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
index 45bfa7ad7d60..2bd764c119d6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.c
@@ -25,7 +25,9 @@
 #include <linux/errno.h>
 #include <linux/limits.h>
 #include <linux/mutex.h>
+#include <linux/slab.h>
 #include <linux/uaccess.h>
+#include <linux/xarray.h>
 #include <drm/amdgpu_drm.h>
 #include "amdgpu.h"
 #include "amdgpu_pc_sampling.h"
@@ -40,6 +42,14 @@
 #define AMDGPU_IOCTL_PCS_MAJOR_VERSION	1
 #define AMDGPU_IOCTL_PCS_MINOR_VERSION	0
 
+/* A sampling session, created by AMDGPU_PCS_OP_CREATE */
+struct amdgpu_pcs_session {
+	/* the file that created the session and the only one that may use it */
+	struct drm_file *filp;
+	/* enum amdgpu_pcs_method */
+	u32 method;
+};
+
 /* A sampling method a GFX IP version supports, with its interval limits */
 struct amdgpu_pcs_format {
 	u32 ip_version;
@@ -102,11 +112,93 @@ static u32 amdgpu_pcs_num_formats(struct amdgpu_device *adev)
 	return num;
 }
 
+/*
+ * The format the device supports for the method, unit and interval in @info.
+ * ERR_PTR(-EOPNOTSUPP) if it does not support the method with that unit,
+ * ERR_PTR(-EINVAL) if only the interval is out of range.
+ */
+static const struct drm_amdgpu_pcs_sample_info *
+amdgpu_pcs_find_format(struct amdgpu_device *adev,
+		       const struct drm_amdgpu_pcs_sample_info *info)
+{
+	bool supported = false;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(amdgpu_pcs_formats); i++) {
+		const struct amdgpu_pcs_format *format = &amdgpu_pcs_formats[i];
+
+		if (!amdgpu_pcs_format_supported(adev, format) ||
+		    info->method != format->info->method ||
+		    info->type != format->info->type)
+			continue;
+
+		if (info->interval >= format->info->interval_min &&
+		    info->interval <= format->info->interval_max)
+			return format->info;
+
+		supported = true;
+	}
+
+	return ERR_PTR(supported ? -EINVAL : -EOPNOTSUPP);
+}
+
+static struct amdgpu_pcs_method_state *
+amdgpu_pcs_method_state(struct amdgpu_pcs_mgr *pcs_mgr, u32 method)
+{
+	switch (method) {
+	case AMDGPU_PCS_METHOD_HOSTTRAP:
+		return &pcs_mgr->hosttrap.base;
+	default:
+		return NULL;
+	}
+}
+
+/* The sampling methods, in the order QUERY reports the formats in use */
+static const u32 amdgpu_pcs_methods[] = {
+	AMDGPU_PCS_METHOD_HOSTTRAP,
+};
+
+/* The session @trace_id if @filp created it. Called with the lock held. */
+static struct amdgpu_pcs_session *
+amdgpu_pcs_find_session(struct amdgpu_pcs_mgr *pcs_mgr, struct drm_file *filp,
+			u32 trace_id)
+{
+	struct amdgpu_pcs_session *session;
+
+	lockdep_assert_held(&pcs_mgr->lock);
+
+	session = xa_load(&pcs_mgr->sessions, trace_id);
+	if (!session || session->filp != filp)
+		return NULL;
+
+	return session;
+}
+
+/*
+ * Take a session out of the XCP's state. Called with the lock held; the
+ * caller frees the session.
+ */
+static void amdgpu_pcs_remove_session(struct amdgpu_pcs_mgr *pcs_mgr,
+				      u32 trace_id,
+				      struct amdgpu_pcs_session *session)
+{
+	struct amdgpu_pcs_method_state *state =
+		amdgpu_pcs_method_state(pcs_mgr, session->method);
+
+	lockdep_assert_held(&pcs_mgr->lock);
+
+	xa_erase(&pcs_mgr->sessions, trace_id);
+
+	if (!--state->use_count)
+		memset(&state->info, 0, sizeof(state->info));
+}
+
 static int amdgpu_pcs_query_cap(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 				struct drm_amdgpu_pcs_args *args)
 {
 	struct drm_amdgpu_pcs_sample_info __user *user_info =
 		u64_to_user_ptr(args->sample_info_ptr);
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
 	struct amdgpu_device *adev = prof_xcp_mgr->adev;
 	u32 user_num = args->num_sample_info;
 	unsigned int i;
@@ -116,6 +208,36 @@ static int amdgpu_pcs_query_cap(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 
 	args->version = AMDGPU_IOCTL_PCS_MAJOR_VERSION << 16 |
 			AMDGPU_IOCTL_PCS_MINOR_VERSION;
+
+	/* While there are sessions, only report the formats they use */
+	if (!(args->flags & AMDGPU_PCS_QUERY_TYPE_FULL)) {
+		struct drm_amdgpu_pcs_sample_info info[ARRAY_SIZE(amdgpu_pcs_methods)];
+		u32 num = 0;
+
+		mutex_lock(&pcs_mgr->lock);
+		for (i = 0; i < ARRAY_SIZE(amdgpu_pcs_methods); i++) {
+			const struct amdgpu_pcs_method_state *state =
+				amdgpu_pcs_method_state(pcs_mgr,
+							amdgpu_pcs_methods[i]);
+
+			if (state && state->use_count)
+				info[num++] = state->info;
+		}
+		mutex_unlock(&pcs_mgr->lock);
+
+		if (num) {
+			args->num_sample_info = num;
+			/* Like the full list below: no truncated list */
+			if (!user_info || !user_num)
+				return 0;
+			if (user_num < num)
+				return -ENOSPC;
+			if (copy_to_user(user_info, info, num * sizeof(info[0])))
+				return -EFAULT;
+			return 0;
+		}
+	}
+
 	args->num_sample_info = amdgpu_pcs_num_formats(adev);
 
 	/* The caller only asks how many entries it has to make room for */
@@ -139,6 +261,115 @@ static int amdgpu_pcs_query_cap(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
 	return 0;
 }
 
+static int amdgpu_pcs_create(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+			     struct drm_file *filp,
+			     struct drm_amdgpu_pcs_args *args)
+{
+	struct drm_amdgpu_pcs_sample_info __user *user_info =
+		u64_to_user_ptr(args->sample_info_ptr);
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	const struct drm_amdgpu_pcs_sample_info *format;
+	struct drm_amdgpu_pcs_sample_info info, in_use;
+	struct amdgpu_pcs_method_state *state;
+	struct amdgpu_pcs_session *session;
+	bool conflict = false;
+	u32 trace_id;
+	u64 interval;
+	int ret;
+
+	if (args->flags || args->num_sample_info != 1)
+		return -EINVAL;
+
+	if (copy_from_user(&info, user_info, sizeof(info)))
+		return -EFAULT;
+
+	format = amdgpu_pcs_find_format(prof_xcp_mgr->adev, &info);
+	if (IS_ERR(format))
+		return PTR_ERR(format);
+
+	interval = info.interval;
+	if ((format->flags & AMDGPU_PCS_FLAG_POWER_OF_2) &&
+	    (interval & (interval - 1)))
+		return -EINVAL;
+
+	/* What the session uses: the format with the caller's interval */
+	info = *format;
+	info.interval = interval;
+
+	state = amdgpu_pcs_method_state(pcs_mgr, info.method);
+	if (!state)
+		return -EOPNOTSUPP;
+
+	session = kzalloc_obj(*session, GFP_KERNEL_ACCOUNT);
+	if (!session)
+		return -ENOMEM;
+
+	session->filp = filp;
+	session->method = info.method;
+
+	/* Only reserves the trace_id: no session can be found under it yet */
+	ret = xa_alloc_cyclic(&pcs_mgr->sessions, &trace_id, NULL,
+			      XA_LIMIT(1, INT_MAX), &pcs_mgr->next_trace_id,
+			      GFP_KERNEL);
+	if (ret < 0) {
+		kfree(session);
+		return ret;
+	}
+
+	mutex_lock(&pcs_mgr->lock);
+	if (state->use_count && (state->info.type != info.type ||
+				 state->info.interval != info.interval)) {
+		/* All the sessions of a method on an XCP share one format */
+		in_use = state->info;
+		conflict = true;
+	} else {
+		if (!state->use_count)
+			state->info = info;
+		state->use_count++;
+		/* Stored in the reserved slot, so this allocates nothing */
+		WARN_ON(xa_is_err(xa_store(&pcs_mgr->sessions, trace_id,
+					   session, GFP_NOWAIT)));
+	}
+	mutex_unlock(&pcs_mgr->lock);
+
+	if (conflict) {
+		xa_erase(&pcs_mgr->sessions, trace_id);
+		kfree(session);
+		/* Tell the caller which format it can join */
+		if (copy_to_user(user_info, &in_use, sizeof(in_use)))
+			return -EFAULT;
+		return -EEXIST;
+	}
+
+	args->trace_id = trace_id;
+
+	return 0;
+}
+
+static int amdgpu_pcs_destroy(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+			      struct drm_file *filp,
+			      struct drm_amdgpu_pcs_args *args)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_pcs_session *session;
+
+	if (args->flags)
+		return -EINVAL;
+
+	mutex_lock(&pcs_mgr->lock);
+	session = amdgpu_pcs_find_session(pcs_mgr, filp, args->trace_id);
+	if (session)
+		amdgpu_pcs_remove_session(pcs_mgr, args->trace_id, session);
+	mutex_unlock(&pcs_mgr->lock);
+
+	if (!session)
+		return -EINVAL;
+
+	kfree(session);
+
+	return 0;
+}
+
 /**
  * amdgpu_pcs_ioctl - handle AMDGPU_PROFILER_OP_PCS
  * @filp: the file the ioctl is called on
@@ -171,7 +402,11 @@ int amdgpu_pcs_ioctl(struct drm_file *filp, struct drm_amdgpu_pcs_args *args)
 		return amdgpu_pcs_query_cap(prof_xcp_mgr, args);
 
 	case AMDGPU_PCS_OP_CREATE:
+		return amdgpu_pcs_create(prof_xcp_mgr, filp, args);
+
 	case AMDGPU_PCS_OP_DESTROY:
+		return amdgpu_pcs_destroy(prof_xcp_mgr, filp, args);
+
 	case AMDGPU_PCS_OP_START:
 	case AMDGPU_PCS_OP_STOP:
 		return -EOPNOTSUPP;
@@ -199,6 +434,10 @@ static int amdgpu_pcs_init(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 		return ret;
 
 	mutex_init(&pcs_mgr->lock);
+	/* trace_id 0 is not used */
+	xa_init_flags(&pcs_mgr->sessions, XA_FLAGS_ALLOC1 | XA_FLAGS_ACCOUNT);
+	pcs_mgr->next_trace_id = 0;
+	memset(&pcs_mgr->hosttrap, 0, sizeof(pcs_mgr->hosttrap));
 
 	return 0;
 }
@@ -206,12 +445,39 @@ static int amdgpu_pcs_init(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 static void amdgpu_pcs_fini(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr)
 {
 	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_pcs_session *session;
+	unsigned long trace_id;
+
+	/* file_release has destroyed the sessions: only guards against a leak */
+	xa_for_each(&pcs_mgr->sessions, trace_id, session)
+		kfree(session);
+	xa_destroy(&pcs_mgr->sessions);
 
 	mutex_destroy(&pcs_mgr->lock);
 }
 
+/* Destroy the sessions @filp still has */
+static void amdgpu_pcs_file_release(struct amdgpu_profiler_xcp_mgr *prof_xcp_mgr,
+				    struct drm_file *filp, bool hw_accessible)
+{
+	struct amdgpu_pcs_mgr *pcs_mgr = &prof_xcp_mgr->pcs_mgr;
+	struct amdgpu_pcs_session *session;
+	unsigned long trace_id;
+
+	mutex_lock(&pcs_mgr->lock);
+	xa_for_each(&pcs_mgr->sessions, trace_id, session) {
+		if (session->filp != filp)
+			continue;
+
+		amdgpu_pcs_remove_session(pcs_mgr, trace_id, session);
+		kfree(session);
+	}
+	mutex_unlock(&pcs_mgr->lock);
+}
+
 const struct amdgpu_profiler_funcs amdgpu_pcs_profiler_funcs = {
 	.name = "PC sampling",
 	.init = amdgpu_pcs_init,
 	.fini = amdgpu_pcs_fini,
+	.file_release = amdgpu_pcs_file_release,
 };
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
index 77839dfa10e3..f351ff42af4a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_pc_sampling.h
@@ -27,15 +27,38 @@
 
 #include <linux/mutex.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 #include <drm/amdgpu_drm.h>
 
 struct drm_file;
 struct amdgpu_profiler_funcs;
 
+/* What the sessions of one method share on an XCP; under amdgpu_pcs_mgr.lock */
+struct amdgpu_pcs_method_state {
+	/* the number of sessions */
+	u32 use_count;
+	/* the format of the sessions; all zero while there is no session */
+	struct drm_amdgpu_pcs_sample_info info;
+};
+
+/* Host trap sampling on an XCP: a kernel thread sends the host traps */
+struct amdgpu_pcs_hosttrap {
+	struct amdgpu_pcs_method_state base;
+};
+
 /* The PC sampling state of one XCP */
 struct amdgpu_pcs_mgr {
 	/* protects the PC sampling state of the XCP */
 	struct mutex lock;
+	/*
+	 * The sessions, struct amdgpu_pcs_session, by trace_id. CREATE reserves
+	 * a trace_id without @lock; a session is stored, looked up and removed
+	 * under it.
+	 */
+	struct xarray sessions;
+	/* where the search for the next free trace_id starts */
+	u32 next_trace_id;
+	struct amdgpu_pcs_hosttrap hosttrap;
 };
 
 extern const struct amdgpu_profiler_funcs amdgpu_pcs_profiler_funcs;
-- 
2.56.1

