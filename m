Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1586B606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 18:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EFvzsRkg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0F1010E9FF;
	Tue,  1 Dec 2026 18:52:03 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010009.outbound.protection.outlook.com [52.101.46.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B9A410E9FF
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 18:51:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hn1yJ90hSxoHUf77Sbymv6945vGSO4HytsOJ9UIiuvo7JVPPRsqXsihTRfwY/3vUpAW9IGGSpWsex0jIWjUOcLhA27x2v9FDxbOCHxBaPFf5yCnLCLza28JmM+5qj+xVLkPBzfhjHQXMwuEaew6CGWErLIaFplmM2YLBMSpjN410qW6C8zBQcZ1u5sPzwIKPKPkSufxcnuv/ADjAK7qaRu60luaf/3Q3FR/3fWir9XvNzIIA1Sn3H+Qt+zVCL4IILz8shoQ+sR+WxKIMwnLm46v9ZcnkAmimqpk1XLPANDqBEnP3m5JeMbcp5A0BmbRnpuxU4HBHj07Qz305iHQaTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4nqKUOuS8AUg/MH496s8JdzWr5UNkod0WKr1uHJE9rw=;
 b=c3QRzgPKjYYQ9/hd+XuW03OJItclaO3HKNzntILlSS28L25Q17xFiqeBZqUOszcgVInr+LMggsYtJDj4u8tnlDR9LPwd+rAn8/6oBysyrLV1zdjmoNstt77PJZjVRmyhWND436Ym2q+Q0UXkHcE8Es5ghPSsxW8p+GnCbvk7yGgvI7EU0snGtkYahaGhFVG74REgRrfYtufy4q3VsgiuhEI0bfM78XJVkbYHnasfJt3ierEQ1m3immNNv0RfvIdpMy7IX26wufMPL3TrdINvHNIe8kZFUsBTw7+mJM2Rvv8LA2GkJOVLeGUl8DtFfVfv8v1Hc/x59A3bEcZRvsWPlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4nqKUOuS8AUg/MH496s8JdzWr5UNkod0WKr1uHJE9rw=;
 b=EFvzsRkgx9WSbnPZ4bRrFBuBB8qyQrDbODUp8VVnEKfC5ErtEfdeDq4HDt6v2E1a0O1N4vUPFPQ/quL5OdU9sYbRau1rFUEPa4WPQ6hO7MPELv3zj1gw2ydkkQ+wG9eUVfpV7DrhjaPzZo99owrM6/tQmkRBoCv507PlCy+lblw=
Received: from MN0PR02CA0009.namprd02.prod.outlook.com (2603:10b6:208:530::12)
 by CY3PR12MB9606.namprd12.prod.outlook.com (2603:10b6:930:102::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 18:51:52 +0000
Received: from BN7PEPF0000009D.namprd04.prod.outlook.com
 (2603:10b6:208:530:cafe::55) by MN0PR02CA0009.outlook.office365.com
 (2603:10b6:208:530::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 18:51:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN7PEPF0000009D.mail.protection.outlook.com (10.167.248.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 18:51:51 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 12:51:51 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 12:51:51 -0600
Received: from work-495456.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 12:51:50 -0600
From: James Zhu <James.Zhu@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <alexander.deucher@amd.com>, <christian.koenig@amd.com>,
 <vladimir.indic@amd.com>, <jamesz@amd.com>
Subject: [PATCH libdrm 1/2] amdgpu: sync amdgpu_drm.h with the kernel profiler
 and PC sampling uAPI
Date: Tue, 1 Dec 2026 13:51:44 -0500
Message-ID: <20261201185145.3239569-1-James.Zhu@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009D:EE_|CY3PR12MB9606:EE_
X-MS-Office365-Filtering-Correlation-Id: a8496a98-15d2-40d6-2397-08df4fdc2978
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|3023799007|10067099003|56012099006|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: NJvtaaPkLkcaTEID8J6Vf4nEVJBOK/Zcsw0jnETR7PGH1We9NYH+tNVZYgmX6ODnbVwYxSN+2DYRNOuWWI1Oz3SWE0JrQCPdzciq/6NPOAHWIuEfj3Fsg0Ka+Iksusant3N9puI4o1J2wApKzsUVLlRTKnP8jWtPsU8pryKIcOQCYpNpQl8xjJ/iIkPRH+6ZWiEG4jtPIrB+4gijB5nxSqFvvvJinLIRHq8AI+ikMLI89RQGxbHJX0WLOIv4/njel4/iF7okb5sDSzzxGxQua4l9m9mw4z+fCr9MufrtsH2wQbIabNbT1lyeXsYP3fYiePOQ2fe3A9GUpKglTauamh7qtpKuOVBZAFaqYsEzFPcLNj/CvGsGIoR1fHYTuro2kwy3blK1rhV+dZAGxhkAPUPqSfKLfwsXiQcUB+lXSkVqC8aU99e7rmwTfFW9zAKULMCt0Iq1XEkrBfJlqkjqlDA0EsYSSXBEeCXYkFDFL9QV4EyvVr+h9d3FgSk8G8w4NU6qAtfa2JCpr29wtWcn/5Dx94DjkOoBid0MSlig+rkbG74qS1gUqldgC/nWEPSxarCZ1iU2pIJFX1HdMDQ5USavteA9PQIoN16Hiu7bs4Lq/tDwhqaJAzUmsVM3Ay8MorqpkC9LXf1kyeCTVClfP1lTAKOgClVPH8Y5Kg8QO9VxhvKGGRkwbeDIPjuXwTzXuY5GKfleYVB6a+Oq5igThw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qL/6KxA9ifgsK3TArMMlxjefgY6pSvIojcc18kykBDUczKyy1qy8ZTJ3m6ATRBNe61/5gu99hwEpVB+pbfbQe+np1E0aQXmztNra1diMUcoSEi83im2xdfcW44TYY/F7WV0mg9m9X1zzAPQHx7tHqepahlie0UE84/O8y0iZD6SNJGUcQLnuztXynlSxHcgj82hMzHFQsV4SvI9cN5tlpPrm3Q8BS5czWt7RJIlufjoMQczhPimnZDukZk1oOq7AbA8PNxwmIPYg26ktB1qABkH8nzqJ1dF+QK5toUdjTL5YbSW9yc1IHE3d7W5FrOXUMdoWDQ4klizTS6NrQd/UnC1v/sJEX0xmOLW3zprTeWB1T2snh+pugXTgMK/kwlIHwXSZgCMusAgMUn1xXwpA8ERgRPkI7eP66gB4p/9+LvHxF/7Uag7gMH+pIaMBqN2Y
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:51:51.6611 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8496a98-15d2-40d6-2397-08df4fdc2978
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF0000009D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9606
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

Sync with the kernel patches "drm/amdgpu/uapi: add the PC sampling
interface to the profiler" and "drm/amdgpu/uapi: bump the profiler
version for PC sampling": add DRM_AMDGPU_PROFILER (0x1C) with
drm_amdgpu_profiler_args, the profiler ops and the PC sampling ops,
methods, types and argument structs.

The definitions are copied unchanged from the kernel header. The other
ioctls the kernel has between 0x19 and 0x1E are not synced here.

Assisted-by: Claude Fable 5.2 <noreply@anthropic.com>
Signed-off-by: James Zhu <James.Zhu@amd.com>
---
 include/drm/amdgpu_drm.h | 173 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 173 insertions(+)

diff --git a/include/drm/amdgpu_drm.h b/include/drm/amdgpu_drm.h
index b9c2777b..0f534f75 100644
--- a/include/drm/amdgpu_drm.h
+++ b/include/drm/amdgpu_drm.h
@@ -58,6 +58,7 @@ extern "C" {
 #define DRM_AMDGPU_USERQ_SIGNAL		0x17
 #define DRM_AMDGPU_USERQ_WAIT		0x18
 #define DRM_AMDGPU_TRAP			0x1B
+#define DRM_AMDGPU_PROFILER		0x1C
 
 #define DRM_IOCTL_AMDGPU_GEM_CREATE	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_CREATE, union drm_amdgpu_gem_create)
 #define DRM_IOCTL_AMDGPU_GEM_MMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_MMAP, union drm_amdgpu_gem_mmap)
@@ -79,6 +80,7 @@ extern "C" {
 #define DRM_IOCTL_AMDGPU_USERQ_SIGNAL	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_USERQ_SIGNAL, struct drm_amdgpu_userq_signal)
 #define DRM_IOCTL_AMDGPU_USERQ_WAIT	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_USERQ_WAIT, struct drm_amdgpu_userq_wait)
 #define DRM_IOCTL_AMDGPU_TRAP		DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_TRAP, union drm_amdgpu_trap)
+#define DRM_IOCTL_AMDGPU_PROFILER	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_PROFILER, struct drm_amdgpu_profiler_args)
 
 /**
  * DOC: memory domains
@@ -1796,6 +1798,177 @@ struct drm_amdgpu_info_gpuvm_fault {
 #define AMDGPU_FAMILY_GC_11_5_0			150 /* GC 11.5.0 */
 #define AMDGPU_FAMILY_GC_12_0_0			152 /* GC 12.0.0 */
 
+#define AMDGPU_PROFILER_VERSION_NUM	2
+
+enum amdgpu_profiler_ops {
+	AMDGPU_PROFILER_OP_VERSION = 1,
+	AMDGPU_PROFILER_OP_RESERVE = 2,
+	AMDGPU_PROFILER_OP_PMC = 3,
+	/* PC sampling, since version 2 */
+	AMDGPU_PROFILER_OP_PCS = 4,
+};
+
+enum amdgpu_profiler_reserve_ops {
+	/* release the device reservation, only the reservation owner do this */
+	AMDGPU_PROFILER_RELEASE = 0,
+	/* reserve the device profiler */
+	AMDGPU_PROFILER_RESERVE = 1,
+	/* Clear the device profiler reservation, in case the reservation
+	 * owner can no longer release the reservation(e.g., it crashes),
+	 * This operation does not take the reservation nor touch profiler state
+	 */
+	AMDGPU_PROFILER_CLEAR_RESERVATION = 2,
+};
+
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
+struct drm_amdgpu_profiler_args {
+	/* enum amdgpu_profiler_ops */
+	__u8 op;
+	/* must be zero; pads the header to 64 bits */
+	__u8 pad[7];
+	/*
+	 * The arguments of the op, at a 64-bit aligned offset on every ABI.
+	 * The argument struct of a new profiler feature is added here and
+	 * must be 64-bit aligned, which means: no implicit padding,
+	 * __aligned_u64 for its 64-bit members, and a size that is a multiple
+	 * of 8 bytes.
+	 */
+	union {
+		/* AMDGPU_PROFILER_OP_RESERVE: enum amdgpu_profiler_reserve_ops */
+		__u8 reserve;
+		/* AMDGPU_PROFILER_OP_PMC: 1 enable PMC, 0 disable PMC */
+		__u8 perfcount_enable;
+		/* AMDGPU_PROFILER_OP_VERSION: AMDGPU_PROFILER_VERSION_NUM */
+		__u32 version;
+		/* AMDGPU_PROFILER_OP_PCS */
+		struct drm_amdgpu_pcs_args pcs;
+	};
+};
+
 #if defined(__cplusplus)
 }
 #endif
-- 
2.56.1

