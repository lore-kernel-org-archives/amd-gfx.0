Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D181F606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sBSYjnsa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7420911202D;
	Wed,  2 Dec 2026 09:50:40 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010010.outbound.protection.outlook.com [52.101.46.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60EFA112023
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fSjXg9mFOzZsY7WZmb4aEx4lqp5Olx0n/amw16c1bRBPoK0yFdHmbY1Z31SvMP9zMfHSRbK+8c3LAduULYGzBGZdl+o/X4I2IvAmq1wQcaxRZqHxeDBbW90bQF+xV3hixSQnWXD/KUgUt/i10p16oaRjKC9NIVVKojK5aIR5kPvnDwnaZ1mgeHaYvPKDklW/s5RFfmHiDT99XOGuzIN7MIldW+9BXhjTYOp4Rai2GBiaL+9kh6sR84H52ZAfLdsmd88rlNF8P1wytV65l6KzBJc/DTp1r8pleFYc5fMPjtHIKDyvRWqzpwZkoqMNOpcptm8DXpPDC67oW5ZgwDIHQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uST28lQje22pxcv6GXG46hWNQQBfpv+Mu83CcC2vjkM=;
 b=c6tkRZ/nksqZ8reXkuQ3SKw5xZ0M3UzsSqeBFwMSNa17QCSo26ay4UkUqrEPpCryes1SmdLmINAs9sc5nNAwLACMtogbFZwcZeYj16S7RtZOZFfIw8VWpEhe/guILNcgXyAhjebRBtRpISnP6hvyO5UMGwR55xPOOTpmFs0NkvqCxfz64HVGe+tgP0tMB8O6vz0C85L8xFfD+s3K1YniJXLhtCJ+npoRS1d5VdKQqCDy2cP+8vn2134PZ0vz2A7DPqj/Dus0YJBfNKCsZhZ1QbEXQ6bvnruJuIC7L9nmGSfNqu6kjoSTziWnxXJXOeUupA2zVDskh1J19nGPSpWkCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uST28lQje22pxcv6GXG46hWNQQBfpv+Mu83CcC2vjkM=;
 b=sBSYjnsaAo7h6+cEFSU3s5LMIUMk6+boxHteiUJbPrWR04hVP5caoJTFUXiHtcV0+GiZNdXt00TwkgNqzxXCUwVF/woUKWyI8q01i3rNhE0dNHT8JmOW+lojff6XXrPSh4DD3qYRq48xwohNTq6+Q8a/lP6T7bbA/vGbqpluUzs=
Received: from CH0P221CA0010.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11c::15)
 by SA3PR12MB465449.namprd12.prod.outlook.com (2603:10b6:806:53a::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:29 +0000
Received: from BN1PEPF0001854A.namprd05.prod.outlook.com
 (2603:10b6:610:11c:cafe::19) by CH0P221CA0010.outlook.office365.com
 (2603:10b6:610:11c::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:50:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF0001854A.mail.protection.outlook.com (10.167.248.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:29 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:28 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:28 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:27 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v3 02/14] drm/amdgpu: Stop queue notifications before event
 cleanup
Date: Wed, 2 Dec 2026 17:48:50 +0800
Message-ID: <20261202095013.4175988-3-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854A:EE_|SA3PR12MB465449:EE_
X-MS-Office365-Filtering-Correlation-Id: 51c2f510-1e14-4159-5701-08df5059b2c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|22082099003|56012099006|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: gXGAOMVB+iHsRX9/QMcKoQN35z8eS9BgFknwbepcv/gbl4cQvgZJV1ca/yn5buPt9Zj+QWdZDOd+VhhHIuo3RO4f6D7kCH9oI6rEgAaPfYB+M0ojF7GK6J7gaY6bXo6WUb/gjRFam2NDg3jYt4+C7tLM9BuEGZ4+PEhCUKZH59Niq245i2MhgWbhxWzLl0klwWatD6uGRtYv1KVz0RoKlGLgbjsp/xz0BiLz1CbowrpNPG1eEE10WBI6jDmHuNnz0kPfb9+AiEvT4Jd9xyF/qw8C98hoRx4zbInr7LalIFDEV1+0Sgp3qkyzdIWL2wNRAJOEtHjfkNrvCpdRqxo3D6BEglVmL1nGlJV9Y+LJeaR5Hz1AXqypQ+sc7MEsSZu8xmMRJD0TcEAFnyv513JuPF8JonTTmPTH0myxc6ioGQ3G044iHY/9Kdm+TGKrE6Q4g1mD7GuGmzCTC9lVc3GQjLTN3MMM88FQarUauR03C2EtqeSTnoY/gEXLfuDHOyiE/mveWVUf4KoASbiJheSsrv4Y5/aw48M1oRlWCMvm6T0evHiL9/R2v2CcHQ6JyIP6wP+0MztuAsNyjQA/tNrqS1GLeXkSXfnfxZh198vPW1DU3uGsSbus1p3M3J0E5lQU73ks8CXEsvUwsNkZO6LQcFHkDFRplNJ6Z/JOmjxxwiQOdL8cqvD71Rr/lr5S4RYnWnqAEtwoAcvV6dwwBw56ZA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(22082099003)(56012099006)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Za2D7a4h+KZ2NwIF2u/Fz4E8LOO3yYtaVDl2levhP5lNq2CSh9xLfSJ2tmsj2BnMePrmQpiejST+68shiGAgQ+kON44ikOPJhDF1t4Ncm5Yix/IwvNzjPQ+apDBwN3R8POF7pAgB2HYJLIdLCsSSroWQg0FHETyMobRaD5bxo55endyMGK8V2vD8dMuOyynDB93d3y0MyUVtXubXk3mooO5uJMnsVPkcoHXkyzKBeWMFVWX0jgF7HsHC8BfjQ7rJL/KQxtooxVNwdssd4vM1+B223OGPHzJsTwAYpilqFRHqvHF5oRN5dHAYjyaAJRk+8+vOhxqYPsnK6rLQQy6fBLrlvGPSmvjRThw0vlOJUVC45faoK5PpJLotigrux3gFvd6DrstnxT6Ytz8wcLJYS7gN3MgFIdO8f8POEsNj4oKGGJEQGvL1/q4cOxE0fvUQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:29.0734 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 51c2f510-1e14-4159-5701-08df5059b2c0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001854A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB465449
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

Queue interrupts can publish WAIT_EVENT records after cleanup has
removed existing records, potentially acquiring a queue reference
after its reference count has reached zero.

Close queue notifications under the existing doorbell and EVENTFD
locks before removing subscriptions and pending records. Check this
state in the EOP and queue-reset producers while preserving fence
completion.

Use the common cleanup helper for queue deletion, file teardown and
creation failures after doorbell publication.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_eventfd.c   | 12 +++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 50 +++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h     |  6 +++
 .../drm/amd/amdgpu/amdgpu_userq_internal.h    |  2 +
 4 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_eventfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_eventfd.c
index 4288ee6b5409..9a60b5a73fe3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_eventfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_eventfd.c
@@ -272,10 +272,15 @@ int amdgpu_eventfd_bind(struct amdgpu_eventfd_mgr *mgr,
 	e->queue = queue;
 
 	/*
-	 * Re-check duplicate under lock to close the race with another bind()
-	 * for the same (event_type, queue, ctx).
+	 * Serialize subscription insertion with queue cleanup and competing
+	 * binds for the same (event_type, queue, ctx).
 	 */
 	xa_lock_irqsave(&mgr->ids, flags);
+	if (queue && amdgpu_userq_events_closed(queue)) {
+		xa_unlock_irqrestore(&mgr->ids, flags);
+		r = -ENOENT;
+		goto out_free_entry;
+	}
 	hlist_for_each_entry(it, &id->entries, hnode) {
 		if (it->ctx == ctx && it->queue == queue) {
 			dup = true;
@@ -385,7 +390,8 @@ int amdgpu_eventfd_unbind(struct amdgpu_eventfd_mgr *mgr,
  * @mgr: eventfd manager
  * @queue: queue being destroyed/released
  *
- * Remove all subscriptions that hold a reference to @queue.
+ * Remove all subscriptions referencing @queue. The caller must first
+ * stop new binds for this queue.
  * This is called when the queue id is released so EVENTFD can drop
  * its queue references before the queue is finally destroyed.
  */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 1aa638fb4578..f60a9b437cff 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -57,6 +57,11 @@ amdgpu_userq_eventfd_mgr(struct amdgpu_userq_mgr *userq_mgr)
 	return &fpriv->eventfd_mgr;
 }
 
+bool amdgpu_userq_events_closed(struct amdgpu_usermode_queue *queue)
+{
+	return READ_ONCE(queue->events_closed);
+}
+
 /*
  * Get the per-file wait-event manager associated with this userq manager.
  */
@@ -75,6 +80,30 @@ amdgpu_userq_wait_event_mgr(struct amdgpu_userq_mgr *userq_mgr)
 	return &fpriv->wait_event_mgr;
 }
 
+/*
+ * Stop notification producers before removing their subscriptions and records.
+ * The caller holds a queue reference and keeps its DRM file alive.
+ */
+static void amdgpu_userq_stop_events(struct amdgpu_usermode_queue *queue)
+{
+	struct amdgpu_userq_mgr *userq_mgr = queue->userq_mgr;
+	struct amdgpu_eventfd_mgr *eventfd_mgr =
+		amdgpu_userq_eventfd_mgr(userq_mgr);
+	struct xarray *xa = &userq_mgr->adev->userq_doorbell_xa;
+	unsigned long flags;
+
+	/* Match the IRQ producer's lock order. */
+	xa_lock_irqsave(xa, flags);
+	xa_lock(&eventfd_mgr->ids);
+	queue->events_closed = true;
+	xa_unlock(&eventfd_mgr->ids);
+	xa_unlock_irqrestore(xa, flags);
+
+	amdgpu_eventfd_remove_queue(eventfd_mgr, queue);
+	amdgpu_wait_event_remove_queue(amdgpu_userq_wait_event_mgr(userq_mgr),
+				       queue);
+}
+
 u32 amdgpu_userq_get_supported_ip_mask(struct amdgpu_device *adev)
 {
 	int i;
@@ -186,7 +215,7 @@ amdgpu_userq_handle_hung_queue(struct amdgpu_device *adev,
 	xa_lock_irqsave(xa, flags);
 
 	lookup = xa_load(xa, queue->doorbell_index);
-	if (lookup != queue)
+	if (lookup != queue || queue->events_closed)
 		goto out_unlock;
 
 	wait_event_mgr = amdgpu_userq_wait_event_mgr(queue->userq_mgr);
@@ -321,6 +350,9 @@ void amdgpu_userq_process_fence_irq(struct amdgpu_device *adev, u32 doorbell)
 		if (r == 1)
 			amdgpu_userq_start_hang_detect_work(queue);
 
+		if (queue->events_closed)
+			goto out_unlock;
+
 		wait_event_mgr = amdgpu_userq_wait_event_mgr(queue->userq_mgr);
 		amdgpu_wait_event_add(wait_event_mgr,
 				      DRM_AMDGPU_EVENT_TYPE_USERQ_EOP,
@@ -331,6 +363,7 @@ void amdgpu_userq_process_fence_irq(struct amdgpu_device *adev, u32 doorbell)
 				      DRM_AMDGPU_EVENT_TYPE_USERQ_EOP,
 				      queue);
 	}
+out_unlock:
 	xa_unlock_irqrestore(xa, flags);
 }
 
@@ -1015,9 +1048,9 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 		     XA_LIMIT(1, AMDGPU_MAX_USERQ_COUNT),
 		     GFP_KERNEL);
 	if (r) {
+		amdgpu_userq_stop_events(queue);
 		/*
-		 * This drops the last reference which should take care of
-		 * all cleanup.
+		 * Drop the creator's reference after removing event references.
 		 */
 		trace_amdgpu_userq_create_end(queue, r);
 		amdgpu_userq_put(queue);
@@ -1030,6 +1063,7 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	return 0;
 
 erase_doorbell:
+	amdgpu_userq_stop_events(queue);
 	if (queue->queue_type == AMDGPU_HW_IP_GFX ||
 	    queue->queue_type == AMDGPU_HW_IP_COMPUTE) {
 		if (queue->is_xnack_plus)
@@ -1244,8 +1278,7 @@ int amdgpu_userq_ioctl(struct drm_device *dev, void *data,
 		if (!queue)
 			return -ENOENT;
 
-		amdgpu_eventfd_remove_queue(&fpriv->eventfd_mgr, queue);
-		amdgpu_wait_event_remove_queue(&fpriv->wait_event_mgr, queue);
+		amdgpu_userq_stop_events(queue);
 
 		amdgpu_userq_put(queue);
 		break;
@@ -1705,12 +1738,7 @@ void amdgpu_userq_mgr_fini(struct amdgpu_userq_mgr *userq_mgr)
 		if (!queue)
 			break;
 
-		amdgpu_eventfd_remove_queue(amdgpu_userq_eventfd_mgr(userq_mgr),
-					    queue);
-
-		amdgpu_wait_event_remove_queue(
-				amdgpu_userq_wait_event_mgr(userq_mgr),
-				queue);
+		amdgpu_userq_stop_events(queue);
 
 		amdgpu_userq_put(queue);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 3cd0c97698a8..f2788f1eb2f1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -101,6 +101,12 @@ struct amdgpu_usermode_queue {
 	struct delayed_work	hang_detect_work;
 	struct kref		refcount;
 
+	/*
+	 * Readers hold userq_doorbell_xa or the EVENTFD manager's ids lock.
+	 * Writers hold both, in that order.
+	 */
+	bool			events_closed;
+
 	union {
 		struct {
 			u64 queue_rb;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_internal.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_internal.h
index 4279b1470b3c..5d7634bd745f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_internal.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_internal.h
@@ -35,4 +35,6 @@ amdgpu_userq_get(struct amdgpu_userq_mgr *userq_mgr, u32 queue_id);
 
 void amdgpu_userq_put(struct amdgpu_usermode_queue *queue);
 
+bool amdgpu_userq_events_closed(struct amdgpu_usermode_queue *queue);
+
 #endif /* __AMDGPU_USERQ_INTERNAL_H__ */
-- 
2.50.1

