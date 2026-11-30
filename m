Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86851606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SEJX54Aw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1265710F013;
	Mon, 30 Nov 2026 13:31:59 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A55C010F01A
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 13:31:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/Bl5XPOIzkXa04CWOkGqS078cqIYzIlZCwVwR0QglPKU/EOD0/102/19+7Pl/qH9ezW9o8cOdThXV7hpvsJMB6sBOsT2RSLpF+TgAT/4JRlJtLYYPqUl9lFm+fDOAiqub391ShFZRHdjQh+VNZOInOtzId+7WWeBzJO9fWJ9brXq5V09J6PvgakXcPuHjFD8n1t0EyDAio7pFuRIiWl0auCgLuz9tP2CPpDw9OXa+yT+AZ5AdI/+FHBVNXOusJsoqJGSaS+ek6hEn8q8Du7cISrqDGuA5gLmWokxYdT70kyzOqAo5hRUv1xsr9qA6MjHLmr4Z8hjwiuqnQtJbe7Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u9xYWCfcJSWMKQgz9s8dJkYzGR/EtMrjng15896eE9U=;
 b=Z3lcUJ8+doY4amkAjUZaS5yQUF2tCi/WVdjUzH8UJ54l2jW19rbl8ESO8q4xvb2ICss1Qb21IcIRDtZPleZAuK3p3ODbtc9/h6rmUU9Bb1KXaYFIAsr9j4PRRRTPNjmX7h3lqW3flJWFijZac2P6ecdwdacI4cf5bHkwlxKIJcvzwSe+jrXDJeIt7U2fy6noZxWCckg9A2iXVqd2B5TtJs8/Sq3dkmrQLAUE7sajOBgPecSoVXVLYeCxdu5BxJMciM+vcBP3ijhWNsv8r3BjtvLqmZBW+w6CDUNtNNDFOM1h9OW4zjkBqhgPa3s7u194CwdxeT6BrNlksWnNJVZ91Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u9xYWCfcJSWMKQgz9s8dJkYzGR/EtMrjng15896eE9U=;
 b=SEJX54AwG9fEOjLBp2IjmSG0CexhoCaGtuM0YwWM8FN8nZXVTuurFJUV/nAHYTMBDCYIYnORLUixmdPrD4ybva4qDjDwOhq7asD/H8wWy3HdM9GlMIb7K0bhBtNd7zSY1PyDPAcIxZYUsVfxMVqS59SKmOO7ETXT1hS1D56fZbI=
Received: from PH7P220CA0149.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::19)
 by CH1PPF4CBE7339A.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::60e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 13:31:41 +0000
Received: from SJ5PEPF00000208.namprd05.prod.outlook.com
 (2603:10b6:510:327:cafe::23) by PH7P220CA0149.outlook.office365.com
 (2603:10b6:510:327::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:31:41 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 13:31:41 +0000
Received: from jz-tester2.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 07:31:40 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH 17/28] drm/amdgpu/uapi: add the PC sampling interface to the
 profiler
Date: Mon, 30 Nov 2026 08:31:06 -0500
Message-ID: <20261130133117.3281156-18-James.Zhu@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000208:EE_|CH1PPF4CBE7339A:EE_
X-MS-Office365-Filtering-Correlation-Id: f4256c14-5406-4831-1b79-08df4ee644be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: QHNooQN3JxlN/547zWxmnmG/V757XyadcUnzqfhG+mctESl+CepEFlRRpu2v5QuZP9+LWtk5IiVfxpcFE4JLyMjPgJz+nArngba7IDBJ2uPkJiT1jwui3kUK3UDeEQq0WOXz46/r1wsT+I92APGrY32zZTJJWRLUMCI/gccEdcvmxnNOgjmJ+dIj2d6iq9rbU7pbcN1+SWyyerYntp2FFdIN9xapApcxI1keurcHXuY5qp9xRFnUdDjYyNFfRBKz5m/nJ/udUrcBVjstDpAFqU+myVPEVRP7feP9zkZrOnenAhc81fiPp/5CDNZBiDbNQOIxg42mhzHf00dPD9yb+yx7CqwASy2udkJ9RHJBdmn5G917K235wiZpPY4wJXpZnI2ibLU75Hw+NL8ZLs9xJ3HM2cqj5i/GH0sL3c1ybe8gCmJPrVyF5++GMRbfmbMOKQLbp68HsAd1Du65/T5yuAMvqF9H4jwrY0yynTBQYmw6mZQowhzRgKfBfjj1HAl0ak3NjMzU1Ehv1VQRek2UbiBG2hAkePJU/MkQhhClXp7lP1jzJ4OmFkITENNaIYc1WvzQ88fn7XJzG9zMV6989Bm1PKe/usYky6b1lYfiU04hEo+hVvQ4tIv82KPszoLIW2pt94noJ2yGzDW+whxIleT1ebIOOMr4SMP3ZqcvgNtaKtU4gY1lYMFksxRHIGt5NEfsaHUZoJDfIXzx3qTLhg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Nj3MgEcfKVPJRVA1fzZftDZJ8NT4BM2IA3YZd8TGJIoyeUjenVv90DWOoM/sNnSaz6ayb4gCys/gHsO9dpLkXLxHMmFWpDzmjODuF7/n+W7PMobDTI08kM1STPtD2MLEKPzOCVHd01S+4mhCMjkv/cXZzUPE6x+uaz/o7qLGhl78N8VcolxSTGIUZ7b7ozbwD6xgYrdymQQ0R0hYrDxxP2m7z6+Lkt0Mj9rCHjgZ3+su8zT3xXqDMeUZPVzBNITyev3I6wi5ydTbyv1Xv/I0U3K+vxLX3CaBNc13yOlrD3loSAxqA29LTPQ+/jXTzp78lC7EzzGegeo6LtasQJufKzM3MLyv/fhA3uOJO3NDeAFAFlHegzUtHqsfbqb3TNc6Ti+U5BjK6DGDWr/XP13vQkO7aQ+Or57MrsdmbHX+tIiJdkwE5QGTQqoyK4dl3+zP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:31:41.1411 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f4256c14-5406-4831-1b79-08df4ee644be
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF00000208.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF4CBE7339A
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

PC sampling samples the program counter of the shaders a file runs on
a partition. Add its interface as a new op of the profiler ioctl,
AMDGPU_PROFILER_OP_PCS, with struct drm_amdgpu_pcs_args as its
arguments:
- AMDGPU_PCS_OP_QUERY_CAPABILITIES returns the sampling formats the
  device supports and the version of the PC sampling interface;
- AMDGPU_PCS_OP_CREATE and AMDGPU_PCS_OP_DESTROY create and destroy a
  sampling session, identified by a trace_id;
- AMDGPU_PCS_OP_START and AMDGPU_PCS_OP_STOP start and stop taking
  samples for a session.

The header describes the ownership of a session, the error codes, and
that the kernel stops the sessions on suspend, GPU reset and device
removal.

The new structs are 64-bit aligned as the profiler arguments require.
struct drm_amdgpu_profiler_args grows from 12 to 40 bytes.

The op is implemented by later patches and is rejected with -EINVAL
until then. AMDGPU_PROFILER_VERSION_NUM is raised by the last of them.

Signed-off-by: James Zhu <James.Zhu@amd.com>
Assisted-by: Claude:claude-fable-5-2 checkpatch
---
 include/uapi/drm/amdgpu_drm.h | 129 ++++++++++++++++++++++++++++++++++
 1 file changed, 129 insertions(+)

diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 94affcd5930f..9425be8612d2 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -2053,6 +2053,8 @@ enum amdgpu_profiler_ops {
 	AMDGPU_PROFILER_OP_VERSION = 1,
 	AMDGPU_PROFILER_OP_RESERVE = 2,
 	AMDGPU_PROFILER_OP_PMC = 3,
+	/* PC sampling, since version 2 */
+	AMDGPU_PROFILER_OP_PCS = 4,
 };
 
 enum amdgpu_profiler_reserve_ops {
@@ -2067,6 +2069,131 @@ enum amdgpu_profiler_reserve_ops {
 	AMDGPU_PROFILER_CLEAR_RESERVATION = 2,
 };
 
+/*
+ * PC sampling: sample the program counter of the calling file's shaders on
+ * the partition the file is opened on.
+ *
+ * A session belongs to the file that created it and is destroyed when the
+ * file is closed. All the sessions of a method on a partition share one
+ * format: CREATE with another unit or interval fails with EEXIST and returns
+ * the format in use in *sample_info_ptr. START fails with EALREADY for a
+ * started session, with EBUSY during a GPU reset or while the device is
+ * suspended and with ENODEV if the partition has no GFX instance. DESTROY
+ * fails with EBUSY for a started session.
+ *
+ * The kernel stops all the sessions on suspend, on a GPU reset and on device
+ * removal, and reports that in the kernel log only. They stay created and
+ * can be started again. STOP fails with EALREADY for them, but should still
+ * be called, and before DESTROY: until the file has stopped such a session,
+ * started one again or is closed, its shaders are sampled whenever another
+ * file samples on the partition.
+ *
+ * Every op fails with EACCES on a file that is not opened on a render node,
+ * and with EOPNOTSUPP if the device does not support PC sampling; CREATE
+ * also if it does not support the method with the unit that is asked for.
+ * EINVAL is returned for an interval the format does not allow, for a
+ * trace_id the file did not create, and for a field that must be zero and
+ * is not.
+ */
+enum amdgpu_pcs_ops {
+	/* query the sampling methods the device supports */
+	AMDGPU_PCS_OP_QUERY_CAPABILITIES = 0,
+	/* create a sampling session, returns its trace_id */
+	AMDGPU_PCS_OP_CREATE = 1,
+	/* destroy the sampling session trace_id */
+	AMDGPU_PCS_OP_DESTROY = 2,
+	/* start taking samples for the sampling session trace_id */
+	AMDGPU_PCS_OP_START = 3,
+	/* stop taking samples for the sampling session trace_id */
+	AMDGPU_PCS_OP_STOP = 4,
+};
+
+enum amdgpu_pcs_method {
+	AMDGPU_PCS_METHOD_HOSTTRAP = 1,
+	AMDGPU_PCS_METHOD_STOCHASTIC = 2,
+};
+
+/* the unit of the sampling interval */
+enum amdgpu_pcs_type {
+	/* microseconds */
+	AMDGPU_PCS_TYPE_TIME_US = 0,
+	/* graphics core clock cycles */
+	AMDGPU_PCS_TYPE_CLOCK_CYCLES = 1,
+	/* instructions issued by the compute units */
+	AMDGPU_PCS_TYPE_INSTRUCTIONS = 2,
+};
+
+/* drm_amdgpu_pcs_sample_info.flags: the interval has to be a power of 2 */
+#define AMDGPU_PCS_FLAG_POWER_OF_2	(1ULL << 0)
+
+struct drm_amdgpu_pcs_sample_info {
+	/*
+	 * [in] for AMDGPU_PCS_OP_CREATE: the sampling interval, in the unit
+	 * given by type. [out] the interval in use where the format in use is
+	 * returned, 0 in a format the device supports.
+	 */
+	__aligned_u64 interval;
+	/* [out] smallest supported interval; ignored by AMDGPU_PCS_OP_CREATE */
+	__aligned_u64 interval_min;
+	/* [out] largest supported interval; ignored by AMDGPU_PCS_OP_CREATE */
+	__aligned_u64 interval_max;
+	/*
+	 * [out] AMDGPU_PCS_FLAG_*, restrictions on the interval; ignored by
+	 * AMDGPU_PCS_OP_CREATE
+	 */
+	__aligned_u64 flags;
+	/* [in/out] enum amdgpu_pcs_method */
+	__u32 method;
+	/* [in/out] enum amdgpu_pcs_type */
+	__u32 type;
+};
+
+/*
+ * drm_amdgpu_pcs_args.flags for AMDGPU_PCS_OP_QUERY_CAPABILITIES: return
+ * all the formats the device supports. If not set and there are sampling
+ * sessions on the partition, return only the formats they use.
+ */
+#define AMDGPU_PCS_QUERY_TYPE_FULL	(1 << 0)
+
+struct drm_amdgpu_pcs_args {
+	/*
+	 * [in] pointer to an array of struct drm_amdgpu_pcs_sample_info, which
+	 * AMDGPU_PCS_OP_QUERY_CAPABILITIES fills in. AMDGPU_PCS_OP_CREATE reads
+	 * it, with exactly one entry, and writes it when it fails with EEXIST.
+	 * The other ops ignore it and num_sample_info.
+	 */
+	__aligned_u64 sample_info_ptr;
+	/*
+	 * [in/out] number of entries in the array. On return from
+	 * AMDGPU_PCS_OP_QUERY_CAPABILITIES it is the number of formats there
+	 * are to return. With sample_info_ptr or num_sample_info zero, only
+	 * that number is returned. With an array that is too small for all
+	 * of them, the query fails with ENOSPC and returns no format.
+	 */
+	__u32 num_sample_info;
+	/* enum amdgpu_pcs_ops */
+	__u32 op;
+	/*
+	 * The sampling session: [out] for AMDGPU_PCS_OP_CREATE, never 0;
+	 * [in] for AMDGPU_PCS_OP_DESTROY, AMDGPU_PCS_OP_START and
+	 * AMDGPU_PCS_OP_STOP. Ignored by AMDGPU_PCS_OP_QUERY_CAPABILITIES.
+	 */
+	__u32 trace_id;
+	/*
+	 * [in] AMDGPU_PCS_QUERY_* for AMDGPU_PCS_OP_QUERY_CAPABILITIES, with
+	 * the unused bits zero; must be zero for the other ops
+	 */
+	__u32 flags;
+	/*
+	 * [out] version of the PC sampling interface, returned by
+	 * AMDGPU_PCS_OP_QUERY_CAPABILITIES: major version in the upper 16
+	 * bits, minor version in the lower 16 bits. Ignored on input.
+	 */
+	__u32 version;
+	/* must be zero */
+	__u32 pad;
+};
+
 struct drm_amdgpu_profiler_args {
 	/* enum amdgpu_profiler_ops */
 	__u8 op;
@@ -2086,6 +2213,8 @@ struct drm_amdgpu_profiler_args {
 		__u8 perfcount_enable;
 		/* AMDGPU_PROFILER_OP_VERSION: AMDGPU_PROFILER_VERSION_NUM */
 		__u32 version;
+		/* AMDGPU_PROFILER_OP_PCS */
+		struct drm_amdgpu_pcs_args pcs;
 	};
 };
 
-- 
2.56.1

