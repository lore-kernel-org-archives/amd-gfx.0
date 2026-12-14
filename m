Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B74D606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xXpQ20Q0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA65710F343;
	Mon, 14 Dec 2026 08:51:56 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010071.outbound.protection.outlook.com
 [40.93.198.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09DDA10F343
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:51:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fj0dZ0z1dpJ+nTNeLHxIn4ikEBwgzb6J+YBEC2EzN+5s4D/6SLMRJm9Gl4l9v1KvEJrHkijN6nYGytijmlRHf6Oh0vuWCpXcJUYMAsm0YoCKUwoSInH2BIFon/YhJ4TuO46Ya3bnjg45EX1p5Lux2HxG5b2KIZo/TmmSPgjkpVfOQp+0dHvCxsFJ6+a0GsF0UGKWWkyAJHZrgPJBlbzcForlU0dHBNqqFqznIZduCmSEOInnQ42nXvqvvimaFOHOf3DaWRMrzFP1gv2OZsFaVxlCuBqC7C7n1vTtgzltVN8dUX2vipVkjZcPHON8I/P6L6J1V9syfbcgexzS5eW//g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H5z4Ca0awqBAcvq+X286HRfivHp5WpK4HbVZSaHAsHw=;
 b=g0Q4m2Ucsmh3OSqsmL3f9TRoELGY2rPtpboIyo4UCov5d7v4ES/dczavuzfYtasa1Vq9v7h/yxMOjHuXcjvsCAcuoO1js68+7mtspbF7Y0SlJnysuEdDYXtWaWwBHseHbeDx8FTV1OoiQ3jL/x/3bqTkIj9MnjFaA3JXxl4AIpaNuSGRDn8R2XMPVPOn4VyWMEOBp7H93k/BsVGpHj8b+H78cgz81BrB0y/xbpqnilWWyUHyJ4vhbdfEu4n9DL35rnvR/JGZf49yZV2jiWjOWsEviprqko8H3LnwvbYeTAaY/6jcSYxDUEUPWlRX0RxqtLA3wXjr730AzGBVxyzGOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H5z4Ca0awqBAcvq+X286HRfivHp5WpK4HbVZSaHAsHw=;
 b=xXpQ20Q0M1/pJc5NMGKx/BnFWVo5ukGjU2I1wVHNkKzshSgi3OIYl9HH+icSEn4NFCHVVJxCEchtT6Tau2c53Mk1LT6b4yrhEQei+4iMnYH8LfjLXva58sziFbM5sOzWD3shJw04Q8aRitbgC8uw0aXBRcC4C+NkYnOBFdCEI3Q=
Received: from BN9PR03CA0633.namprd03.prod.outlook.com (2603:10b6:408:13b::8)
 by PH8PR12MB6916.namprd12.prod.outlook.com (2603:10b6:510:1bd::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 08:51:46 +0000
Received: from BN3PEPF00022BD8.namprd03.prod.outlook.com
 (2603:10b6:408:13b:cafe::26) by BN9PR03CA0633.outlook.office365.com
 (2603:10b6:408:13b::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 08:51:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BD8.mail.protection.outlook.com (10.167.248.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 08:51:46 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 02:51:44 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Pierre-eric.Pelloux-prayer@amd.com>, Prike Liang <Prike.Liang@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, =?UTF-8?q?Christian=20K=C3=B6nig?=
 <christian.koenig@amd.com>, Sunil Khatri <sunil.khatri@amd.com>
Subject: [PATCH 1/2] drm/amdgpu: add UAPI to query user queue status
Date: Mon, 14 Dec 2026 16:51:21 +0800
Message-ID: <20261214085122.1146437-1-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD8:EE_|PH8PR12MB6916:EE_
X-MS-Office365-Filtering-Correlation-Id: d5b6cce3-58b1-4a45-54db-08df59bf7be1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|6133799003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: brokhVvvhBiJn9tGiiMbiwkgIsXIdysCcvwndjwZj/xCd8Ww8ZS/lyXPGgPd6luj2zugv+nX9Oykl9ju6tHcx6QMc88byn90qOcwVgxcLie/0izOv88JG+V6VuTZWIhO7iF5qkAYtTe/gkGmCU8dbde55YcACRG4Pza2u/3furWNZSd0GxdxwuDOZudr3qimqCNL4l3ejweHWIA2byy4Ejtl7WAvJhyJwHb6RdikuxOt9dsR0GPheqIfXWVD8nHoa0pbPxw18p5DfzAlSGZZskEPgrWUP4/FVtMVRPMZd2PefgjCsiLcCtXa8G+4C/VEoj8RRXdcGm56ToxuPegCEkegEVQuF3qBSwGPOjsjMo91GeW1/ZKnPSxS+it7+nUUPr1o/hSeaW7hgyUWCYIN5R5bEgzMXE5Fruv77e3K25jgCLg/ksGaa109LEhG539qaZEvZCGRYf/9LKBMoOD2s1JNlHmVS9Yy8qrGcadmuaWhX/GV/k9I56r1OjJtdL5dlPdOf5Rk4okOgCMTrohRXPGl6Zq4NhVDf8d25qNHJzAi8tx7n4k8gtIi3/U0SCmvDtqKUsn9Wt9htsLl5+KtfwIgBWeMWdbgct4aSPVOROpcCDLDXTiuaFAAXL7SYE9M+ET9S88V04xMycQ496aMlg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(6133799003)(11063799006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /5bpR3lkRURbPvX+0Frw8Xv0ixvAGskDZa751Ea9gxXEuloOkxeZDj9xt6oBlqfgxrOwcAGGttagbewSSZPcAm6QNGYS/AHnyuKvRDfKRTsAYiP4+nJqK47GWZfRQUQUXXZzXfdwccR2/GANSg+cvTiQCXa75X/bjQ7AE282jl+JyPV3AQcUtMXhrx+cONBPV5bJTUGWxgoRXGKUemtDD49y46e+uMM2ycicdKkGWbBWmHW4FBZzCAb9sRILfEI0kOkeA9j3A00r/58eRF6XtO6aoaFPj4UKt198QUDfeXWq01zuvR/BWIMl3bv31sPpsfADUNtEVb9i7YM/GPDMRoPGnlwgkHTd+Q5Iil4rfGwRDSKpPnB+jAoFU7qZSLIvVIDN39RR9RJkGgK9Ne7OXLZIdCGBFQ3hDtjz6Jy1YPbMupAYpuYCBdiUNNwM7bl/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:51:46.1467 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5b6cce3-58b1-4a45-54db-08df59bf7be1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6916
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

Userspace needs to know whether a queue is still usable after a GPU
reset and when recovery has finished so it can create a replacement.

Add AMDGPU_USERQ_OP_QUERY_STATUS to the user queue ioctl. Callers set
the operation and queue ID and zero the remaining input fields. Return
BROKEN for a hung queue, an invalid queue VA, or lost VRAM. Report
RESET_IN_PROGRESS independently so both bits can be set during recovery.

Link: https://lists.freedesktop.org/archives/amd-gfx/2026-September/153422.html # Mesa design discussion
Link: https://gitlab.freedesktop.org/mesa/libdrm/-/merge_requests/487
Link: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47411
Co-developed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Reviewed-by: Sunil Khatri <sunil.khatri@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 include/uapi/drm/amdgpu_drm.h | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index cd1bcea85688..1504c82a78b0 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -340,6 +340,7 @@ union drm_amdgpu_ctx {
 /* user queue IOCTL operations */
 #define AMDGPU_USERQ_OP_CREATE	1
 #define AMDGPU_USERQ_OP_FREE	2
+#define AMDGPU_USERQ_OP_QUERY_STATUS	3
 
 /* queue priority levels */
 /* low < normal low < normal high < high */
@@ -352,18 +353,23 @@ union drm_amdgpu_ctx {
 /* for queues that need access to protected content */
 #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_SECURE  (1 << 2)
 
+/* the queue is broken because it is hung, has an invalid VA, or VRAM was lost */
+#define AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN  (1 << 0)
+/* indicate that a GPU reset has not completed yet */
+#define AMDGPU_USERQ_QUERY_STATUS_FLAGS_RESET_IN_PROGRESS (1 << 1)
+
 /*
  * This structure is a container to pass input configuration
  * info for all supported userqueue related operations.
  * For operation AMDGPU_USERQ_OP_CREATE: user is expected
  *  to set all fields, excep the parameter 'queue_id'.
- * For operation AMDGPU_USERQ_OP_FREE: the only input parameter expected
- *  to be set is 'queue_id', eveything else is ignored.
+ * For operations AMDGPU_USERQ_OP_FREE and AMDGPU_USERQ_OP_QUERY_STATUS:
+ *  only 'op' and 'queue_id' should be set; all other fields must be zero.
  */
 struct drm_amdgpu_userq_in {
 	/** AMDGPU_USERQ_OP_* */
 	__u32	op;
-	/** Queue id passed for operation USERQ_OP_FREE */
+	/** Queue id passed for operations USERQ_OP_FREE and USERQ_OP_QUERY_STATUS */
 	__u32	queue_id;
 	/** the target GPU engine to execute workload (AMDGPU_HW_IP_*) */
 	__u32   ip_type;
@@ -433,9 +439,16 @@ struct drm_amdgpu_userq_out {
 	__u32 _pad;
 };
 
+/* The structure to carry output of userqueue ops */
+struct drm_amdgpu_userq_out_query_state {
+	__u32 flags;
+	__u32 _pad;
+};
+
 union drm_amdgpu_userq {
 	struct drm_amdgpu_userq_in in;
 	struct drm_amdgpu_userq_out out;
+	struct drm_amdgpu_userq_out_query_state out_qs;
 };
 
 /* GFX V11 IP specific MQD parameters */
-- 
2.34.1

