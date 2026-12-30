Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC4F606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 03:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f+lQ8P7I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CFF610E09B;
	Wed, 30 Dec 2026 03:50:54 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013063.outbound.protection.outlook.com
 [40.93.196.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96F9410E09B
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 03:50:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ECFofsgINC+uAVzr6DVniuZDQz4eQPNS28qxkrOYgJ62WIWWsGQYc5JrtaDa7S1HQdvKdr+FeTOrqjy3KDamsMJDiyONRzY/mI82UT9bW0Xbom+iYKS5N7uQzucTl2vcsQcUawi2gnKcKiv1IBowN9aEp5LHw81TTymlCls+ZFJdytM6Bt4CuPnS9KjadtsfTlMWSBwp07iIC/ScRfTcK23BIgCr/xeSsBR52Dk3xjAZE5RdAXaXUi2lJYTTSHq68GkesZ76Bl0x1evrMjDrY/iCvT+VMY4V7Dy2f/XGeBpgDJzfBpC1YK1V2GRQ+KQrEacfTWG1tZZ0k+0Z5EYqeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1+DU0N/9VstgjXV4+4xesSEn/RPs4Q6bk59oKaEXUnk=;
 b=ywzefjsWGCf1IJKIPY+qZzQitwvOceevk08RqRMqGEqN89abrnjzE22Z6CwpaGXdtz9LXnibaOx29mqPhhlrgjWFveQfqUD7QBTXmKFsP3oz5YCGTvQD2QGFxkKZeOEos7iV37IJcrUGAMMOhPzSqUDk9QBgpj56RekoosWGcrFxrkbC7mvJnBQsfY3QOAeOt5LgIRMY7pPIqBiW1ADleVZAnfbhoDhIQGg7XfNaD8uPQyK0AwNXs7kKjTK9v/1NhTjLzSiRZpGaUr/6tk+3OJx8eyMaNv8tDnHTugmVWovj9WYIhKik1zziD2gKAX+xxB6uDb9vwOZj8wAtY4By6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1+DU0N/9VstgjXV4+4xesSEn/RPs4Q6bk59oKaEXUnk=;
 b=f+lQ8P7I5ZLXufvwGcF2TNrlbuzBqpCqkHGT/X4gk6cDZnUs4P7hnv+a7hCxG01MT2sE8I2/XwUJfrtXHgTLCOw3a501osvQkYk+WleqJSDO6rg/NC7S2o2pjPVY7YD1Q4dxKncjVaznEeu4PNjXYrjxo9DxrWmHN9qNrapnIWQ=
Received: from DS7PR05CA0043.namprd05.prod.outlook.com (2603:10b6:8:2f::22) by
 CH3PR12MB8511.namprd12.prod.outlook.com (2603:10b6:610:15c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 03:50:42 +0000
Received: from CY7PEPF000000F3.namprd05.prod.outlook.com
 (2603:10b6:8:2f:cafe::43) by DS7PR05CA0043.outlook.office365.com
 (2603:10b6:8:2f::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 03:50:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000F3.mail.protection.outlook.com (10.167.247.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 03:50:42 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 21:50:39 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Lijo.Lazar@amd.com>
CC: <Sunil.Khatri@amd.com>, <jie1zhan@amd.com>, <Vitaly.Prosyak@amd.com>,
 Prike Liang <Prike.Liang@amd.com>
Subject: [PATCH 5/5] drm/amdgpu: Avoid blocking on the reset semaphore during
 USERQ eviction
Date: Wed, 30 Dec 2026 11:50:26 +0800
Message-ID: <20261230035026.1916646-1-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F3:EE_|CH3PR12MB8511:EE_
X-MS-Office365-Filtering-Correlation-Id: 8642c898-43f2-40f5-8c7b-08df66281388
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|18002099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: AZze4ezPvpbXxVRss+UIn6xtAXjg6ynuu38fwEQi3BDk390Iw4MCbxGn42UMQJ1caTT5jtqewvOZhGU3Kk/ov8eciu/cHLRIoQPEweNbQenuFKlPgnTvWfVZb2guRWp6UmcaN2srq3w82yIAjfHSNDWzUYdHgxsQURN8rBjI3v+HZRl3ghk2KAKBnP0QgnUAlrZe9SYVSxmFdYXIPHh9NaoS4/LzQLvgc25V+D4gPNkTfgAyP1PxR1+AdHIUupfvtGiOsvUAQVsx3iosVYmICxPfl2i4MtoT0A4SnbfPU6qdFr8Qm1v3rDt8FnKr8YMqqzWCU6NHUPOyf8S+NdoqDbG9lFg5QP2wX14wDDR611NSBxWVDxnJtpR5RaanJGPiAgFmBu5JM6vtyl1N/me8RqU3S0TqIUgpbrwkQVSkJ0SWzs+H1iI5OyeapKK2bkJy1E1zeDUcfNSeDolBC0map9PlMUN3rzsyAQZRxQ1Ci2NcLNtWAR3NLKDsUoOSV5p+dDKGddqNOuGewoQvDY93dSVk/gGMlxS+3Jiv+M2ImDlkS1KsS208jUrJqU1+N3aCLllpnTFp1apAwO/NBX22QsKhPiE+zlNvHaLJeEbya1rL8kslhacCcIXNrfLjlk0qYM9b3ykwtIx8S1QKcw1RHgi6ojRE4YCigH9NhPckvSJORdh6v0PsR/gddMv1AJFKUVYzainssuI03IRWDXOc1A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3x+Jkh1huF/zDdnBaWI4r2iiwystzs7GeWqN0l8v2sMELGd659nbcYSeD8AIxZwpXylkDDmXsMYQT8H3g8D9gehNlAEz8aLO4HgxPyHiRNvLJ4B7U2GWyDpj5V7uoAUo9YvsYZKdw7CPPbLwWcSmj/thL49GiKHxZeydF1KAEd3xKs2vfGTD+/0w49VtXmZGuQm31BMA0rR5WLcRmPyk9eIig7xRTm/NHnOu9iCYDtQ27Qn+aPQ8ilQeOwfx8ZV1qh1WPlx84zZ6zQ/evetAS+ILsp+dhrW/+YknbyTUno18Qi6oU8gdJC23nV8Ol0HREK30+qNkJYoKNcsaHKDpw/sGuzvKW8y3KoryCZV5CWjBe6SKfY3ImPPiXNpX1xGVsGd37DLUfAYamUbgNcCXdUFfgHFjm6Nxogkjp7JiOw0UmD4h0eR83n7cNnH0rf5c
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:50:42.1458 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8642c898-43f2-40f5-8c7b-08df66281388
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8511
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USERQ eviction can block on the reset semaphore while signalling
a DMA fence. GPU recovery holds the semaphore for writing while
waiting for an SDMA IB fence, creating a lockdep cycle.

Try to acquire the read lock once for all queues. If it is busy,
complete eviction only if recovery has successfully unmapped every
queue. Otherwise retry after pre-reset unmapping or reset unlock.

Sample the notification sequence before each attempt to avoid
missing a wakeup. Retry after 100 ms as well because debugfs can
release the semaphore without waking evictors.

Progress still depends on recovery reaching the unmap or unlock
without waiting for the same eviction.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c |  4 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 59 ++++++++++++++++++-----
 3 files changed, 54 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index c8016fa55a92..ab917d8d0e35 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -304,6 +304,8 @@ struct amdgpu_reset_domain *amdgpu_reset_create_reset_domain(enum amdgpu_reset_d
 	atomic_set(&reset_domain->in_gpu_reset, 0);
 	atomic_set(&reset_domain->reset_res, 0);
 	init_rwsem(&reset_domain->sem);
+	init_waitqueue_head(&reset_domain->userq_wait);
+	atomic_set(&reset_domain->userq_seq, 0);
 
 	return reset_domain;
 }
@@ -319,6 +321,8 @@ void amdgpu_device_unlock_reset_domain(struct amdgpu_reset_domain *reset_domain)
 {
 	atomic_set(&reset_domain->in_gpu_reset, 0);
 	up_write(&reset_domain->sem);
+	atomic_inc(&reset_domain->userq_seq);
+	wake_up_all(&reset_domain->userq_wait);
 }
 
 void amdgpu_reset_get_desc(struct amdgpu_reset_context *rst_ctxt, char *buf,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
index c9f23a8e8db8..63b00fe5d844 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.h
@@ -138,6 +138,8 @@ struct amdgpu_reset_domain {
 	struct workqueue_struct *wq;
 	enum amdgpu_reset_domain_type type;
 	struct rw_semaphore sem;
+	wait_queue_head_t userq_wait;
+	atomic_t userq_seq;
 	atomic_t in_gpu_reset;
 	atomic_t reset_res;
 };
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index bc3308a91786..9ab09c49dba1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -375,7 +375,7 @@ static int amdgpu_userq_restore_helper(struct amdgpu_usermode_queue *queue)
 	return r;
 }
 
-static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
+static int amdgpu_userq_unmap_locked(struct amdgpu_usermode_queue *queue)
 {
 	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
 	struct amdgpu_device *adev = uq_mgr->adev;
@@ -383,8 +383,7 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 		adev->userq_funcs[queue->queue_type];
 	int r;
 
-	/* The reset changes the queue state and the MES is unusable meanwhile */
-	guard(rwsem_read)(&adev->reset_domain->sem);
+	lockdep_assert_held(&adev->reset_domain->sem);
 	if ((queue->state == AMDGPU_USERQ_STATE_MAPPED) ||
 	    (queue->state == AMDGPU_USERQ_STATE_PREEMPTED)) {
 		trace_amdgpu_userq_state_start(queue);
@@ -403,6 +402,12 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 	return 0;
 }
 
+static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
+{
+	guard(rwsem_read)(&queue->userq_mgr->adev->reset_domain->sem);
+	return amdgpu_userq_unmap_locked(queue);
+}
+
 static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 {
 	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
@@ -1364,20 +1369,50 @@ static bool amdgpu_userq_claim_reset_unmap(struct amdgpu_usermode_queue *queue)
 	return true;
 }
 
-static int
-amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
+static bool amdgpu_userq_try_evict(struct amdgpu_userq_mgr *uq_mgr, int *ret)
 {
+	struct rw_semaphore *sem = &uq_mgr->adev->reset_domain->sem;
 	struct amdgpu_usermode_queue *queue;
 	unsigned long queue_id;
-	int ret = 0, r;
+	int r;
+
+	/*
+	 * Recovery waits for IB fences under the write lock. Never queue a
+	 * blocking reader from eviction fence signalling. While excluded,
+	 * only consume unmaps that recovery has confirmed to be complete.
+	 */
+	if (!down_read_trylock(sem)) {
+		xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
+			if (!amdgpu_userq_claim_reset_unmap(queue))
+				return false;
+		}
+		return true;
+	}
 
-	/* Try to unmap all the queues in this process ctx */
 	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
-		if (amdgpu_userq_claim_reset_unmap(queue))
-			continue;
-		r = amdgpu_userq_unmap_helper(queue);
+		r = amdgpu_userq_unmap_locked(queue);
 		if (r)
-			ret = r;
+			*ret = r;
+	}
+	up_read(sem);
+	return true;
+}
+
+static int
+amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
+{
+	struct amdgpu_reset_domain *domain = uq_mgr->adev->reset_domain;
+	int seq, ret = 0;
+
+	for (;;) {
+		seq = atomic_read(&domain->userq_seq);
+		if (amdgpu_userq_try_evict(uq_mgr, &ret))
+			break;
+
+		/* Debugfs can release the semaphore without a reset notification. */
+		wait_event_timeout(domain->userq_wait,
+				   atomic_read(&domain->userq_seq) != seq,
+				   msecs_to_jiffies(100));
 	}
 
 	if (ret) {
@@ -1665,6 +1700,8 @@ void amdgpu_userq_pre_reset(struct amdgpu_device *adev)
 		 */
 		amdgpu_userq_fence_driver_force_completion(queue);
 	}
+	atomic_inc(&adev->reset_domain->userq_seq);
+	wake_up_all(&adev->reset_domain->userq_wait);
 }
 
 int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost)
-- 
2.34.1

