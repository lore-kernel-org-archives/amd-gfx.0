Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D86D606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sPPfgtPs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E95E110ED28;
	Mon, 30 Nov 2026 08:30:59 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011050.outbound.protection.outlook.com
 [40.93.194.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B952610ECE4
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c80cTHAH0FM/Rox7Zw5mo0ETjwGo3tVwzkI6UB8lpYbCKqVFdcd5pRewfZCobsiGPQMHd3Ak6Hid6y0OPuMblWxzW/jujVAlSxHxJbJzSaLHwbknrqaAZYhGVRhoLeFOBuV/jnDtE338LG6jrOxrHEFaLBa3481CwRlKNug/40lF0rzfs2joxOL0C7mmzPCUHym4K1WUobIZZIVKsEFogG9TKyATd1zijF5/cjDHGt6Uc1mplqZ9LRvnAUACtrnxAGY2j706G0/WwjmYmUJVO3rpLUd7Zb1xUib5Aiqfb7YckE3+cbGQsODElF2woxqyj5kpUHZRZihWdQ7CWfNy/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hg9KaSOMFLD1OVhUACpl5tnf3p8afREuuIAoRHgqP6k=;
 b=VAB5N8YT0F7ES6cXi0HDy862DvK7xxvS/Xvf1Ioxm7RiKvAH8a3Hunz9SzQ40Dicx88BdvUvQt64rwIaHtbsyjdq+L9y7se7PgNJwcWIp8DMbnGKSD83xvB7gIrwy5a98ViK6b+lxQLU5hRwLJYlStPyWb+0UjDzJT2Why8Ra7DdHC4+oOZE3UZAiyYcn0IAuv1B6u2FWTNtgaoA3xI7qBcYZ5TI1BxBCgGkff+LKF6Zz1y8Xdep53z/DcI9AczQJc6xat23HMTN+X0BhScQz9fTgzP6ugs3Oe6IM6/SjnAnHowoskmFj1950KZGmI/yCnOQnKccTF5kxyOZSKIt3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hg9KaSOMFLD1OVhUACpl5tnf3p8afREuuIAoRHgqP6k=;
 b=sPPfgtPsCFMQysEltaJi/WTCso904Tq0VUcB5og+5kM1jz3mPkOXtB1NoB4YioT0UpDA0ragH1BuqMZfjkL/xHiS6H0QYeR0pGnh2IRMmhaz7cvzaEI+M5zZLdlegEIHCGcBB2d1gN/a4/eZHEsf/1Tc7+d+LCQHsGH1wq1BJ+0=
Received: from BN0PR04CA0009.namprd04.prod.outlook.com (2603:10b6:408:ee::14)
 by LV8PR12MB9667.namprd12.prod.outlook.com (2603:10b6:408:297::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 08:30:47 +0000
Received: from BN3PEPF00022BCB.namprd03.prod.outlook.com
 (2603:10b6:408:ee:cafe::30) by BN0PR04CA0009.outlook.office365.com
 (2603:10b6:408:ee::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 08:30:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BCB.mail.protection.outlook.com (10.167.248.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:47 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:45 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 10/11] drm/amdgpu: Wait for USERQ destructors on close
Date: Mon, 30 Nov 2026 14:00:10 +0530
Message-ID: <20261130083011.1744608-11-srinivasan.shanmugam@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
References: <20261130083011.1744608-1-srinivasan.shanmugam@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCB:EE_|LV8PR12MB9667:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c9a8ab1-15ce-4bfb-0031-08df4ebc3bfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: FAoUEOAZ1kcJUn9a6d7FZIwIKE6BVn7uFoZZ1T/vA0Mh6bYDYTSQGlSbIlc+gszfncOWVWwkKHbewCvydn3iX9ZHKbNFmSVczjjOwnihVrMzXqd0n/SJ3nmMUpDCcjq/0FXEP6ir8N/XKJXXAzkCEgsaWNEBV5IgpXbypR4OitSZ7ylku8pJd4I0FaPM1VoyX8uJYUXcXiR5oimrDw4DFZRrfdj9/rNhyqukZ95GP5xTsU14sTBDeZ0r4C2ja4l1evNslR5QoVJfce3+VHL8szxAhgfn7NRvGI63kEzogFXrTRK7MoeC2eYJBaJPo0ugL6V6ozf8ou4wwT49Fuse3vDR4nQ54lVt2W1FqJMHvtbvy8zl6vkqhEt90zEhCtDDQdmflNj0LhLS+VpvH5EEAHSys0WODT+CDFsaDQIUtN21VxtnwTfeOL84xMPjksaqAzoeKOMrQQeRyVNi3CbEmi5A46CXQazGrcVclE9p0prd29GXJwrpOV773/hBjspeGJ5/WZBX6g0TuUZ6IRyQJivx2FrVZ+13u9rtbv2rjO3IifISEnPvlh7y3Ex4seHeeJ0frEx+YZUNlCpCCw+pTrisCgU59bA2hdwkzTaUhp2xkNQCwEwTH11Y8T5uWLFqmmXgLKWvGu7NvFZ8tJ2FmCeoPq+JJZqP9/yqvroENNLGWZioG2booxkYZEMMBy0uXSJdmAHSRay36eH5/9LvrA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fUuZvKOtYtNn1F+Qs/HEsUCyYT7lW3j6Bxd2QkFmaLVKy5UnuVkNE7ygyjMMwTusxfYrfWD2j1KtnX1vyt/3E/0e4DL5VY5NBnp7wzBWSu/tNETxkckqmZ/08qvTHOb3a0qsidsh6zB+Hi0qJL10He7wh9kHWEdAXfPMp9vF1pRZX0QcTWJOxwalJHgnwyx2U865jRJO6PN8CDmfiYxDTo6MDqRA4799xgQXkBNvmlX4BSALJjVuNmEhm3PYOXfKrklw7m7/kHSi1JiZFxJSdUEaREo36wuNXkYrG9zJuV1K+AXWM1kdwU/yaT1ODKtBxf1qVxi6EqnkdM8Q+gMIhapRn9dEHRG7z7jAgo9Ucx4mzl455lIw1LYGk8+jM02V2hEizxWZwzLtbUG96gVRdZrNtCkrZfpPmAeA3VVIdPzGZjpX84Y25E434yeHzTEB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:47.6524 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c9a8ab1-15ce-4bfb-0031-08df4ebc3bfa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9667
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
index 310f254d23ce..c4b5d14da89e 100644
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
@@ -1687,7 +1691,8 @@ amdgpu_userq_evict(struct amdgpu_userq_mgr *uq_mgr)
 	amdgpu_userq_evict_all(uq_mgr);
 }
 
-int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr, struct drm_file *file_priv,
+int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr,
+			  struct drm_file *file_priv,
 			  struct amdgpu_device *adev)
 {
 	mutex_init(&userq_mgr->userq_mutex);
@@ -1696,6 +1701,8 @@ int amdgpu_userq_mgr_init(struct amdgpu_userq_mgr *userq_mgr, struct drm_file *f
 	userq_mgr->file = file_priv;
 	userq_mgr->proc_ctx_allocated = false;
 	mutex_init(&userq_mgr->proc_ctx_lock);
+	atomic_set(&userq_mgr->queue_lifetime_refs, 1);
+	init_completion(&userq_mgr->queues_gone);
 
 	INIT_DELAYED_WORK(&userq_mgr->resume_work, amdgpu_userq_restore_worker);
 	INIT_WORK(&userq_mgr->reset_work, amdgpu_userq_mgr_reset_work);
@@ -1743,6 +1750,14 @@ void amdgpu_userq_mgr_fini(struct amdgpu_userq_mgr *userq_mgr)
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
index 6fb350a83328..d0c808986b8c 100644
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
2.34.1

