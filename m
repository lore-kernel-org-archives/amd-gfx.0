Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0571C606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=00gNq2dx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F2D9112052;
	Wed,  2 Dec 2026 09:51:11 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012000.outbound.protection.outlook.com
 [40.107.200.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADB1C11204A
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mOwcq4gewGl0an/7lXU2MUP9kraonC/dSnIZzm90DyxeVlfIJfUZb/5GD2nxwseu5p6M312RPm5l89d+oKtI26FaDpT3kQGOQ/MMk0dKQRAEX/EXjoH9WL66ycWGcvwlHDKnaECYzEjGmL23DtizRfe2HE/QrWWw57yP91VXdI3X8obntWoflRqeWEJd4Y5xUbgPYpVkKK8H4tl8aJaAdahwJoMGKAIjcFFXvhHQQ4hAXZPTSQBW2wFNUdhDUPV2IUCrtJmADag+GoudtJhBMVXdyUm6Dd0l8A1tP/SUw9TW+B7L00t4yWk0B9Caf+YcgM9evkaAYCVQEYN6ecNL5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/1bocL6i/WPgtCr8KTsMO2hgxK3kGMEEONQAFc4JHG8=;
 b=RgpfXP9cxmoluS9GU0WsfdC2IqNZ8SErjnkXwL3Rw4d3ejQSEUawSzEokqvvsmRVr2H7dyk5np7TAAzqelkvTZz//TRM6Bi3PdYzsLtrt2Ghwc63GjCCKhoPFqVJu8oyWPA6FjgTC9Jo7LmJaYMkE4LZoDJpiJT++GMP6TvGUkBW1+BWfS6t7raTrvnpkr1zEWnv/ODCjSQwpNLi4Hn8LEBx1HkO0l/jxBCSgmBMBPj3XTbvF62PUc75Uf2WR8vu8g4zQcrIde35Alj/Mo4CLygUM4kGVVB5B5k4W0nRu7inEqBsgvzn8lLB/TtSBxDCOm+E/j4fgsLvKwqH8IHNxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/1bocL6i/WPgtCr8KTsMO2hgxK3kGMEEONQAFc4JHG8=;
 b=00gNq2dxKXnZxsT1h0w2v9GaIpt2l9IZ9mcjUwU0ugOGxQyEvYf4jVH90hkmtQLQ4gR79eNQdLuwNZBv/wFJ3N5RZggMXIkMsMSiZQXWf8cyWMV4e9HwR27uBcE3ltV5sobs0cEruWrraNqRc1hJ97N9pzR15ziZj21BWGax0uQ=
Received: from SJ0PR03CA0349.namprd03.prod.outlook.com (2603:10b6:a03:39c::24)
 by DM4PR12MB7672.namprd12.prod.outlook.com (2603:10b6:8:103::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:53 +0000
Received: from MW3PEPF00001659.namprd21.prod.outlook.com
 (2603:10b6:a03:39c:cafe::49) by SJ0PR03CA0349.outlook.office365.com
 (2603:10b6:a03:39c::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW3PEPF00001659.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:50:52 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:51 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:51 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:50 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v3 13/14] drm/amdgpu: Wait for USERQ destructors on close
Date: Wed, 2 Dec 2026 17:49:01 +0800
Message-ID: <20261202095013.4175988-14-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001659:EE_|DM4PR12MB7672:EE_
X-MS-Office365-Filtering-Correlation-Id: 50dac2ae-f483-44d1-42b8-08df5059c0c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: NjCgN2mcGDKy0Uy06Z65ExHjxunKOjfOphnv7dsLIoRt9fWHjfGavgXf3hbjWOIBbuqiTqEj2zWrU7a201bWjh6CGGCR+syim8J0FsEAFJZsjpw6hQFotfLWrAwJsmRpUoWPFyXXVO+ISOo8I6Pn2J9SXZcJ0jqAqoNSkehmWqTiEqp8Y61QtQCamQdG85lbTXuPj+guuF6OZvTMlG/JnZIz5DgMwu6nLqPWJkfQXcTqKbWuNTByMNGPU+vpiXEFh3YJ734CFwwxchRb6bGJYvilnQGeH3w1zj5VyO1iDVS7DyObGu9/8x8mxGcPlCsJFCGFqWyGphZ7jCWRJkIx7/znEDMirYACUBTNULhVc5uB7YyGqZVrLZrPysrVA/YHIR9/Pl3ifmmGQq8ebWCv10LU83ybIywXsDM04hKKY5Jekq/JOxRJlcbvutoocY0TtNhsJ+BNN9YXEp+fdKIl6k+2FeMCQ9/mRy+QfCOHYiJvAmW4KgXOzIjJmNqR//X9XT9zL2ecdlzzEB4uRxOGUT8inGeXYw7Fa0p6dop2uauBhJjJFHcr2P5N7fMnPOIwG+Di5rzgLPKVvThKz08LRoM4RW2bhJBmiCG2MQci7KfH+u7r9oq4eBH4J3U8HFFGfqs+FPYnc8hYmwJ/ICPnltiOi4TKO0v/r5rhhbOIpA2BUCzswe86NB0T5RmsalCdlx2t1iDHZVmjAo3RAFjuZA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cgFxf88A+DR9B9kvg65P14uPg+ln7GBqOzFq92v0vgbFgP6d+frFPjdgvfHEvdr3OTMOSge2npiNYCj7R98LouOo9fHxekwxzk4iQ+pRpcKSs31CG13MLPTsEVOLpkcEMxvdIDEUyjkOErk0dXwkUV1E6+lMq184fFGNIbeHEf9us/quXE2YSCaryaV1A44xlPM8JTbJ8Kt8q46bmbmcbGGingSNbPFEhaeIRKIbqfKJhi+Ar8avR8X4tX0LEeOKc8M+EZcIKwqOensYKW9p/OtHIQ92Llr+F13aPFckTygTVmOL0tG2nJBBanq6CNcGg7QE86kn3/9YPiId+Vl0YbFX6Zpo+Abh+9qrn3b/+htdDs75vrfh+BpXG9sytBlwI8+9eyz/z2HhbgYo1GjyXcfmGYXvCvGjgXobz2ovKBHCKeN+2S061IaLQY5kHbZT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:52.4701 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 50dac2ae-f483-44d1-42b8-08df5059c0c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001659.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7672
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

From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

A reset can retain a queue reference after file close removes the queue
from the per-file xarray. Its final put could then run the destructor
after the queue manager and fpriv have been freed.

Track a lifetime reference for each created queue. During file close,
wait for all queue destructors to finish before destroying the manager.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 17 ++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  7 ++++++-
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index c0be9ae8946f..d214ba2c35a3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -773,6 +773,9 @@ static void amdgpu_userq_kref_destroy(struct kref *kref)
 	r = amdgpu_userq_destroy(uq_mgr, queue);
 	if (r)
 		drm_file_err(uq_mgr->file, "Failed to destroy usermode queue %d\n", r);
+
+	if (atomic_dec_and_test(&uq_mgr->queue_lifetime_refs))
+		complete_all(&uq_mgr->queues_gone);
 }
 
 struct amdgpu_usermode_queue *amdgpu_userq_get(struct amdgpu_userq_mgr *uq_mgr, u32 qid)
@@ -1042,6 +1045,7 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	}
 
 	atomic_inc(&uq_mgr->userq_count[queue->queue_type]);
+	atomic_inc(&uq_mgr->queue_lifetime_refs);
 	mutex_unlock(&uq_mgr->userq_mutex);
 
 	r = xa_alloc(&uq_mgr->userq_xa, &qid, queue,
@@ -1759,7 +1763,8 @@ amdgpu_userq_evict(struct amdgpu_userq_mgr *uq_mgr)
 	amdgpu_userq_evict_all(uq_mgr);
 }
 
-int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr, struct drm_file *file_priv,
+int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr,
+			  struct drm_file *file_priv,
 			  struct amdgpu_device *adev)
 {
 	mutex_init(&userq_mgr->userq_mutex);
@@ -1768,6 +1773,8 @@ int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr, struct drm_file *f
 	userq_mgr->file = file_priv;
 	userq_mgr->proc_ctx_allocated = false;
 	mutex_init(&userq_mgr->proc_ctx_lock);
+	atomic_set(&userq_mgr->queue_lifetime_refs, 1);
+	init_completion(&userq_mgr->queues_gone);
 
 	INIT_DELAYED_WORK(&userq_mgr->resume_work, amdgpu_userq_restore_worker);
 	INIT_WORK(&userq_mgr->reset_work, amdgpu_userq_mgr_reset_work);
@@ -1815,6 +1822,14 @@ void amdgpu_userq_mgr_fini(struct amdgpu_userq_mgr *userq_mgr)
 		amdgpu_userq_put(queue);
 	}
 
+	/*
+	 * Reset may still hold a queue after its xarray entry is removed.
+	 * Keep the manager alive until the final destructor completes.
+	 */
+	if (atomic_dec_and_test(&userq_mgr->queue_lifetime_refs))
+		complete_all(&userq_mgr->queues_gone);
+	wait_for_completion(&userq_mgr->queues_gone);
+
 	xa_destroy(&userq_mgr->userq_xa);
 
 	/*
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 7d1bf3a6a07f..0f89e59f7002 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -24,6 +24,9 @@
 
 #ifndef AMDGPU_USERQ_H_
 #define AMDGPU_USERQ_H_
+
+#include <linux/completion.h>
+
 #include "amdgpu_eviction_fence.h"
 
 #define AMDGPU_MAX_USERQ_COUNT 512
@@ -160,7 +163,9 @@ struct amdgpu_userq_mgr {
 	 * Reset work which is used when eviction fails.
 	 */
 	struct work_struct		reset_work;
-	atomic_t                        userq_count[AMDGPU_RING_TYPE_MAX];
+	atomic_t			userq_count[AMDGPU_RING_TYPE_MAX];
+	atomic_t			queue_lifetime_refs;
+	struct completion		queues_gone;
 };
 
 struct amdgpu_db_info {
-- 
2.50.1

