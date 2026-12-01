Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A31606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wzUVkdw4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FD9A10EBDB;
	Tue,  1 Dec 2026 05:32:42 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013011.outbound.protection.outlook.com
 [40.93.201.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F99210E945
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YP83mbul9zXS/ZOxJMT64BGfL+65QgXScTVUPWLf+WidOBzI2oOaJQGk37HTDYGMdedra7keZnS6IgvU7mo4rN3hNTq0S/s2+yxy7UaFnRkazMutkLF2lYPm9Vlwbar+WprF4+8i2P87aeP9rP99Qx3KHNKCJ4hUnZIRhWjcOa/6A2C61948bi7SQWcfnWerA1vRQW5vGOwSai+p7cYook+ibDeXBm2YiWyGVQXgtJ40zg+xfbVU5wvGNAp17s9Y7bj8a8hLMlWSb0OHd7BPzuKy5w8Cu8KyYX747yXEcj6b02aUzXf2mWWpRwTTWeG+YWagatUyUs7XVMJ4Ni6zSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n6R5sSTEIXj1l58coDTI6zbuCb6TR8vB1zcPHyjIdAY=;
 b=bWRQLYpWDygVFJgEJaQknCgulc0hVhBbjq/oxliAjZLZF1L5597tWY/+YznZKTndDEMsT+R5q7zGuuQIF9zcwUpADaOjDtdbtOAIKhu+bD5qbjXrZ6JAl1djZ6KuM7jtFu5A6nmpggRgsRb6Z0aSiP0FNwiJED3IG7lhsRYB7J68NyIAB0J3oJf0ohbYJgjC9/TYumot2Rcq/1aEGbwu8+yocResmdC2cZHAJDijl6IywNWdrX5ERr5DOSM5bPRHVQw7n/jj6zpAiLyLsOXIE+a7d+16TujaMWL8AcWOhAaQoTkgyN3bt99qH8CZf6AEiGVDvi7vYLn6MFub6OXOHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n6R5sSTEIXj1l58coDTI6zbuCb6TR8vB1zcPHyjIdAY=;
 b=wzUVkdw4HzsK8C6KLrUm2OypCLOyDoMfUMgBw2QlORk2Kk8VjO5Em3Iqbd55J73vnEq6QCn9iY3CJfsaUqm7Js580sIEXjHnKlHf9/sRIoawfzpvPLBcg6CmclxMguTzvUD1WPXGTOEH1w0snbTYL6xMcDKpwfR22EHZcb4i1f4=
Received: from PH8PR05CA0009.namprd05.prod.outlook.com (2603:10b6:510:2cc::26)
 by BN7PPFA42F4F89B.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6dd) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 05:32:32 +0000
Received: from SJ5PEPF000001EF.namprd05.prod.outlook.com
 (2603:10b6:510:2cc:cafe::a0) by PH8PR05CA0009.outlook.office365.com
 (2603:10b6:510:2cc::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:32:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EF.mail.protection.outlook.com (10.167.242.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:32:31 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:27 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:27 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:32:26 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v2 10/11] drm/amdgpu: Wait for USERQ destructors on close
Date: Tue, 1 Dec 2026 13:30:53 +0800
Message-ID: <20261201053159.2550315-11-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
References: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EF:EE_|BN7PPFA42F4F89B:EE_
X-MS-Office365-Filtering-Correlation-Id: b3b20010-5dee-476d-5502-08df4f6c7f31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|261026140227099003|10067099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: g10jYqK0QNwdtWdgfCNOhFizEReq79Nd3wN8hWoe9C/tsBQxBHGfAbXu867op8CTqjsJG8+qcleLYXb94214oh/kZMsT+pYiF1X0hmTL/WEpMaTa/N7AWjP9bLLOY6ZSUp18/tXP7vJlfSyCNcCtpkW2Meb9eXoUICl+jqz18WzVvCdERSpvVqIh3y8ge+bGD6c3OOr7bDkpWhjRJMY0Dn1RXVE/tcL+X8BTgjtp/7locr1TSdsmXJAtVPz2P980Sf4h2GXRUHgYvu+zKwY58i8JkwYEriGfSXCigcOhtNQY9d/0/IP0dNaLtGqUxscuGWoazsdHRCrfAsPbEzRF6HM2PcEX8EoYzBnx/K3b0DL1Tw/MpuRXDcdU9HrgE161wFsiDk1npRjGiojRiklRFdNLD3mli7PxufYEAHzgXc4CudQJF0phju1I7toCFdaS+Q7y2K6kWZB3ytfF1v4rHKCVatPTQvXZcW58450BlMG2pVRVcv8jZRaWZ6EqwB5V7TxPGFdmn4VFTEsfemuiEU+VQ6L2kbiWUgi3KKxAy80bZ5Uj3y9vQ9wbQor7Dfo8NDE22Y+LTBK6jG7GQxsWDaXzwRGvnSKLLYUvf7Htbh0j/LhtYBshAdDJftyNUGPlIY686BZGT4f6gVRBHM7gHApEBaiSnS+FuVnlUuELJNMNgIwPvC5jUYiKLDkrWBh5QiBcXKdqnwC4WsP6L5jTNQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AzdWiWxjpWAHOdQQl1nBvOO95JwKAf4BEUp0fA3P750QsOzIc4IrHp8ostiLTA8rO7YO4bZkeap3ReVm//J2gUJ0rBvazLx1uv7khbZQMp3ZzzUpIQauajYz5vUc61sYnmnDWikKCVb1OtVgCM+1kvIgJYeTGDSQ7B2oJRbvJrHa7WLYGNRDzQTVPB6U4Ab0QcsywUcaFTGAsWfyqfNUYz3/tbvxPwlsp7oV7CLEqzWtiUaXtcWMHC0E6WbBKATETLOD5jgurY66whC/agF4klvOOR0iFG5xQqNmSZbkqFqhvLGcqwZMGqikwcNdJHFrYA3tSGqFKa+mfK/8SfpJSU+SYapxt4nEyxv4My/FfdGhYFtvpm9zzf6V3ToXuzmz+kmI4uUdnx27WPRCCtrlh4rUqBBZ1xNGpgHFPB+K5F4dTpBD+tUwhlRO3VOVkgm7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:31.7860 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b3b20010-5dee-476d-5502-08df4f6c7f31
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFA42F4F89B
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
2.50.1

