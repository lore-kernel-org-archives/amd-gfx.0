Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA83606A32A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 03:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rtYqj21n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 775D210E482;
	Wed,  2 Dec 2026 03:09:26 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011010.outbound.protection.outlook.com [52.101.57.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10E7C10E257
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 03:09:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g1oI5RQjGf169ifYgDiBIqxrOLRnXzs2ltzX84GbEdJ42cIq4RLTxiU3MYjMnZbAjUp4HcDJ6XYq7bBnuc+G209s8y1InQ6U10/6mTGv3jf9nujzGMImbTS36UWYgMSLpev/Qxyq0HvSWhfLa1+CMVjh+w3Bm86Xh7zlidyg8koQ5iplyODW2Spnt24KW8RUIbnkapBBhv/2GICpivDzUoAqQGJiOFj2bB/Ulq6VE7kFrT1q/+HN5cNoCSF3BYm4UWyyziKjN/QwgMlwKmVV++jUAj8IF+xXT1jgCmD2x0fWn/SNSXwU4fYDnnYDxBG/Nz1P2t9k3DekugrfTCZfyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=82i83WU3zkds9GPX5o2ynxMH2ix6+IPxLiPKhf362bI=;
 b=StBv6GbZcNvtjTIT/A0O48MPy+JoEEBJoJOEVB5zdw0sX4VgyG0tmepQVssczfOgFVdQA17unmwA1MCNtb9CGRLrSSJxCEitDZhAkVdSOusDkNEtwzs02W+Cda8C9RAaGwgP1o03lp97Du2uoMF7xRwqcZMSs859Hal8gUIRSI994LgFmRXhMOxdtn28OPDUgPLxq5IKXV5xxCW4GfoFS8bF+g0hmFHXYdr/0p+R66rbhayA/gYdBX9/9zhNN2wb7Grnrzt3fQvBIH9YHtPY7q5YE7OjLgRRYmBgde6wh2bm5TDqXui2Td4bHamR9xkQzuJRO6p0a/3M/bPKcpuXzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=82i83WU3zkds9GPX5o2ynxMH2ix6+IPxLiPKhf362bI=;
 b=rtYqj21nOYSo+qbx/uDfEHEXBO298LT/TNEeAXXaWn8/YA3FV2fejDJlWRo/1JWIKr7fj/c6bLnkU1fxdKFvwh62Q5l2Uh9Q5iRwa4wCH5xMy4laNK/Pv0bt3NqrR0vQii7gfPkeajNh3tl+rq0Si+H/yFMUo+0IMc+LYXDcx6s=
Received: from CY8PR19CA0022.namprd19.prod.outlook.com (2603:10b6:930:44::6)
 by MW4PR12MB6950.namprd12.prod.outlook.com (2603:10b6:303:207::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:09:15 +0000
Received: from CY7PEPF000000F2.namprd05.prod.outlook.com
 (2603:10b6:930:44:cafe::49) by CY8PR19CA0022.outlook.office365.com
 (2603:10b6:930:44::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 03:09:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F2.mail.protection.outlook.com (10.167.247.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 03:09:15 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 21:09:14 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 21:09:14 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 21:09:13 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH 1/2] drm/amdgpu/userq: protect last_fence of a user queue with
 RCU
Date: Wed, 2 Dec 2026 11:06:48 +0800
Message-ID: <20261202030907.3918643-1-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F2:EE_|MW4PR12MB6950:EE_
X-MS-Office365-Filtering-Correlation-Id: a49ef05b-791c-4138-977d-08df5021a58f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|1800799024|23010399003|261009223027099003|261009221227099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|11063799006|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: edxgyUDW02WKsWeGj7Ddmu4k6n36mfNUIshCWm9EpfKSOCHgAYX7VlftOR1WO9u/gmGTezaIqg8Dl1q67ueyJXqdWa0MCtdjlMWARhNAdp3anX1ACsQwJ7i9ETVUlsikFTBzCHz71/DKGlYdAtpKKW8kIWIV8ys8GQX8JBkJrX+XpEpV2rPEjxGUc26IovT7SDkz87EE9ZLYQoASbVUSkgJiFdKO97JiFLRIiLZWRprT/4TXS2AiSBaRRs0rnG8OzwaPjT9dX9aUdFnXQLXceiszI4AklFbKz5SEyg8DFDZm32KxZZYuLSsxQUBhoSkoTCnb9/SaGpR9V5b24cN0aV54dys9xGizjMxJmGnWbTdOyfUVqZAXDKCry4a9Dhba/AQmq+M9WFux4zfALabHAj4amn44E8wByz+Iv5MJClIYI55LtdUgDH8qIxHN3EY6DWIIsmw8UiVOvZ47Si4eTMyVAIA3RNvpGzMZluq8s3cV/fn9FzIMRKaRP1KvVqEhPqXhTaQW0ACBLn1cCxXGnewzv8066TEHbU47lm8OfeYBFueePRc1z2GK97UFBJIEhwnUxGQ5nZtH5Sh4a1hIB1zzsvpU32Elj9ndgDuf1C4WaBbFu5UBzpQyQgGG7Kwn7pjVygEkJ7e7ppibD28nadsbzyq8lKbH+x4R5gtgiPcnLZZlHJRklfxUu6JOK6bw7Qc9uc2zFzvr/zV/QhDc8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(1800799024)(23010399003)(261009223027099003)(261009221227099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: X4Jybd9Q9ujJK9tHZqGAJcBGTsvmKwqOBnmmkVlrXzTKyLosgtwJdOEewCwPc9wrGjAxj9Jy3CyWuPSPI4t4TehvkddbLDufNE4Wnxji7rjxcxZHuUT8Xyk7DJ9OfZJ4Jx6rX0I/yNqsO4TdDFAS6CG5KxIBQD2xsE/HmIG3KJaDsFhbjwVZhtcQWk7XjnAo0Ylrr1uXLX9G9BG3EVIvBeTTNYTDa+amD9fTb9+S2SUfvD8GZmWVh9tQT9/PdjgMxu1E3MaxqQBhwpf6fj4yWNNNJe6PJsMQA7QTWeTL0UPDvK0O+aF2oCvhP9km6oqlDc7XvGoAUpx83ShKFxVsvLeg9OK+dwZf1G+/3CfCqyzh+2bs+kUMzR1w5/zbQeNhumIj6f/wkZfR1Nhaw012P84d0Rgvmq5dJnIKA7C2/2lWsHKeAuCQg3X4ps803+Xe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:09:15.0807 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a49ef05b-791c-4138-977d-08df5021a58f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6950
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

amdgpu_userq_fence_driver_force_completion() reads the last_fence of a
queue from the GPU reset and the hang detection, without the mutex
which the signal ioctl holds while it replaces that fence. The fence
can be freed under the reader.

Make last_fence an RCU pointer: publish the new fence before the old
one is put, and take a reference in the reader.

Fixes: 276e8beb2a0c ("drm/amdgpu/userq: add force completion helpers")
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c      | 15 ++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h      |  2 +-
 .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c    | 18 +++++++++++++-----
 3 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index ed6f3b67e872..6c5354cc7826 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -408,8 +408,11 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 
 static void amdgpu_userq_wait_for_last_fence(struct amdgpu_usermode_queue *queue)
 {
-	struct dma_fence *f = queue->last_fence;
+	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
+	struct dma_fence *f;
 
+	f = rcu_dereference_protected(queue->last_fence,
+				      lockdep_is_held(&uq_mgr->userq_mutex));
 	if (!f)
 		return;
 
@@ -1317,14 +1320,8 @@ amdgpu_userq_wait_for_signal(struct amdgpu_userq_mgr *uq_mgr)
 	struct amdgpu_usermode_queue *queue;
 	unsigned long queue_id;
 
-	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
-		struct dma_fence *f = queue->last_fence;
-
-		if (!f)
-			continue;
-
-		dma_fence_wait(f, false);
-	}
+	xa_for_each(&uq_mgr->userq_xa, queue_id, queue)
+		amdgpu_userq_wait_for_last_fence(queue);
 }
 
 void
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 488dc21d7c81..85462971dd39 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -76,7 +76,7 @@ struct amdgpu_usermode_queue {
 	 */
 	struct xarray		fence_drv_xa;
 	struct amdgpu_userq_fence_driver *fence_drv;
-	struct dma_fence	*last_fence;
+	struct dma_fence __rcu	*last_fence;
 	u32			xcp_id;
 	int			priority;
 	struct dentry		*debugfs_queue;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
index dd976a50e053..48ae3d9ce52c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
@@ -117,8 +117,7 @@ static void amdgpu_userq_walk_and_drop_fence_drv(struct xarray *xa)
 void
 amdgpu_userq_fence_driver_free(struct amdgpu_usermode_queue *userq)
 {
-	dma_fence_put(userq->last_fence);
-	userq->last_fence = NULL;
+	dma_fence_put(rcu_replace_pointer(userq->last_fence, NULL, true));
 	amdgpu_userq_walk_and_drop_fence_drv(&userq->fence_drv_xa);
 	xa_destroy(&userq->fence_drv_xa);
 	mutex_destroy(&userq->fence_drv_lock);
@@ -274,6 +273,7 @@ static void amdgpu_userq_fence_init(struct amdgpu_usermode_queue *userq,
 				    u64 seq)
 {
 	struct amdgpu_userq_fence_driver *fence_drv = userq->fence_drv;
+	struct dma_fence *old;
 	unsigned long flags;
 	bool signaled = false;
 
@@ -282,8 +282,10 @@ static void amdgpu_userq_fence_init(struct amdgpu_usermode_queue *userq,
 			 fence_drv->context, seq);
 
 	/* Make sure the fence is visible to the hang detect worker */
-	dma_fence_put(userq->last_fence);
-	userq->last_fence = dma_fence_get(&fence->base);
+	old = rcu_replace_pointer(userq->last_fence,
+				  dma_fence_get(&fence->base),
+				  lockdep_is_held(&userq->userq_mgr->userq_mutex));
+	dma_fence_put(old);
 
 	/* Check if hardware has already processed the fence */
 	spin_lock_irqsave(&fence_drv->fence_list_lock, flags);
@@ -447,7 +449,12 @@ amdgpu_userq_fence_driver_set_error(struct amdgpu_userq_fence *fence,
 void
 amdgpu_userq_fence_driver_force_completion(struct amdgpu_usermode_queue *userq)
 {
-	struct dma_fence *f = userq->last_fence;
+	struct dma_fence *f;
+
+	/* The callers don't hold the mutex which protects last_fence */
+	rcu_read_lock();
+	f = dma_fence_get_rcu_safe(&userq->last_fence);
+	rcu_read_unlock();
 
 	if (f) {
 		struct amdgpu_userq_fence *fence = to_amdgpu_userq_fence(f);
@@ -457,6 +464,7 @@ amdgpu_userq_fence_driver_force_completion(struct amdgpu_usermode_queue *userq)
 		amdgpu_userq_fence_driver_set_error(fence, -ECANCELED);
 		amdgpu_userq_fence_write(fence_drv, wptr);
 		amdgpu_userq_fence_driver_process(fence_drv);
+		dma_fence_put(f);
 	}
 }
 
-- 
2.50.1

