Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C514606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1cz9OR/j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE74711204D;
	Wed,  2 Dec 2026 09:51:00 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012024.outbound.protection.outlook.com [40.107.209.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32C5E112040
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F82IPsqqVN/iCgBSPDD3h01aUB8g2dwnKh7t9axNrXyV+2XYVpoOw4n7RdmqaXYJiuQw2ggkqcXXnSVAzRXekVCObCFL/zaOdMXA/3MJjRsFkpnLOZzwUfAW1vApO/J9hKKXTbsikWFgeQyYC3PlZVuYDOFpQUltJR4u4htyiA5cX7wDGUzF3wc0rUIFWbP0H/Ho7N5q0CqBAZcM5kRylKeazmq3AlyJ84Y9fVe0sAutK7qAyKdustKxqss0N/AQ7eiHBhUU549G9WP7rWJA6vsasd4oIF3/4GZAytyz1WJxV772SscR8YDrxFPpgXPXv01B/7Bzldjj/LHT65AvNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R+2od0NNmAT4heAku3K86riS96zk1vN+74Awchx4S0w=;
 b=fZOn4l3lalyU6hS/XZLRf4ksU+qKdaz1ypbRPFbl2iwGzYgavnMMEY+joppUBdAW2rW6qBj+Rg3j91/Ke9RgPfXVbdYRqV5ZSfiSb8RL15guwzsTFb+x1cju8QanU2zTElMVBUgSEgxnE74COx6ie6WF/7TEDifWXr3g+fNSqcI4jiZ7XGKPKgbY4gAZWaLYrSO840sijs2UNnbeufUFo6oybylVb9duFIhnuVbe2NXaGm+myY/DzBQOntrdez7yClgs6HmkIj1EOgH0682JzDqFD3E2J9PEQriJ8Uknfe3i9f7RlLXt0ORwhmDb0QBO6vFveLEnovk/TZ8U4q0xVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+2od0NNmAT4heAku3K86riS96zk1vN+74Awchx4S0w=;
 b=1cz9OR/jKAU6rjSEYc2oPjl1a4NW4pPteXd5lL3p5R/U1LhbM7uL/Yi+Ar6U+lbysK0t6zDUZ6thck/yoyA3NP6twhzGgumscKL1CJhxbe1fIcDDehxvqhcqnZEq2xlgBzzAHaYulGDpHT1D/T0SybdHGAOAmEaOwhtXfqbbS9I=
Received: from CH2PR17CA0010.namprd17.prod.outlook.com (2603:10b6:610:53::20)
 by CY8PR12MB8196.namprd12.prod.outlook.com (2603:10b6:930:78::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:50:45 +0000
Received: from BN1PEPF00018548.namprd05.prod.outlook.com
 (2603:10b6:610:53:cafe::29) by CH2PR17CA0010.outlook.office365.com
 (2603:10b6:610:53::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:50:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF00018548.mail.protection.outlook.com (10.167.248.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:45 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:45 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:43 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH v3 09/14] drm/amdgpu: Signal QUEUE_EXCEPTION EVENTFD
 notifications
Date: Wed, 2 Dec 2026 17:48:57 +0800
Message-ID: <20261202095013.4175988-10-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018548:EE_|CY8PR12MB8196:EE_
X-MS-Office365-Filtering-Correlation-Id: 8614d4cf-957e-46ee-060d-08df5059bc93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|261026140227099003|10067099003|261022105027099003|261022113327099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: qbjalgAaWYMovEPlnbwezkfjlcIz+Scb2FpWhCWdHw5K4jPo1f8vfbZcS00GeLzDjrNZmKOeLckVBd8EAAVI4rtDKvN9T13hVd9IH4ZlqBBsEm9+ZY6dx8cIoB+Yngf9gayYXNvznQovdWIpqegt71je+7majryv6165roN5W6q5qgA2clH5oYNTEcozCdQNs4R7ZbQeuO/xF1cuRnP1w7XQ53wCpZo3bz92DKiP8xM9csdVetUCbMhy02+D4by0eeRzEQBYPtZDudx+k+hD0X2py3+vTRjpvWAlaZXfVow3IC8P04OP12fBgx8yCugQl2OsFZ3Gi6ShVrjk/bSVesAYuZX4b/4C7fNnxJkvMRHBAJq0wTdqBmCEtKjcMeU4k+GbaIn5JaxAHkIm7+C8Es6fkB5KqrM2UfoNZTvmej3ZhjmynWR4z0Ybne2NGT841MAbIYvqNX6XCEoNACBYUrNcFS/OUMB8qyzvvev1anPvL0FyPfxrM9BRWzZtrR5GXVVKELB13wCK83vbhODYYlSyBKLk25xXexYFV36U6bujPdMSX/Pw/k2+C3yX1yW8J73ZU0t1pH5Jh67mLsd87jmeLbrIR8WFu0bA77K2zJtMuM2QdabEjOJ/d7D5NK3L3oOYTS5pvi/ITMqrVlyJNGaIPsJTB1BECYq+t+iyThCB9bF/Zmsrmd+buCtCSIf3atHeGj5Y9qtHwgCr+T9XfQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(261026140227099003)(10067099003)(261022105027099003)(261022113327099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tGSy1dELRK+ABegYTfePbK68KRxQeqSgGcQA+Zny3BInm6rY0YMM0zIVB0gL3bD+8UYKmH35xiupjSBNTqtvbeuhil8k+nBmOopElYJFnwaVGTC4R4yPF3TkxwkFOp29hoJspEjRfJJqGFl1rJdxJK7i/sLI6hdADqDkTeyqXsDZuh7q4pGPq2daXHGouJLBZN+d61Oo5jpJh5EgTZfUSTsgSoFePVPo3M1KvQfLa92KPpcazq+s6C5w9EF8ZWNRgtK3adod1INA62O2eBH6AfovuiUKUV/xq0F7hZY5qqCFb1BQF6y39JzXFcSWumdSx8tTlxU1WjW7FGY3fPyKi5pjaJBD8rAaLduu/22ljrrj8hWcGr6VUODaRF90B8V9fiiSzSxtlnTzMWastirgWJzC0ELqBkYRSbcdO5LAW8HqgjtxeidB/hib6dvUHV+5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:45.5531 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8614d4cf-957e-46ee-060d-08df5059bc93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018548.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8196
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

Handle the SQ interrupt messages on GFX 11, 12 and 12.1. For a message
sent from the trap handler (PRIV set), with M0 = (exception << 10) |
doorbell_id, find the user queue of the PASID with that doorbell ID and
signal its QUEUE_EXCEPTION EVENTFD subscriptions.

The doorbell ID the trap handler gets with MSG_RTN_GET_DOORBELL is the
low 10 bits of the 64-bit doorbell index of the queue on the BAR. It
only tells the queues of a VM apart when their doorbells are within 1024
doorbells of each other, e.g. in one 8 KiB doorbell BO per process. When
several queues of the PASID have the ID, notify none of them.

The interrupt is only consumed when a user queue was notified. The
other SQ interrupts, the ones of no user queue and the ones of a queue
whose events are closed still go to KFD. Like the EOP and queue reset
producers, skip the notification once the events of the queue are
closed.

EVENTFD remains notification-only. The exception code is returned by
the corresponding WAIT_EVENT record.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c   | 38 +++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h   |  6 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 68 +++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |  3 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c    | 14 +++++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c    | 14 +++++
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c    | 14 +++++
 7 files changed, 157 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 0e86a71ef2e7..ffe65f13691b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -856,6 +856,44 @@ int amdgpu_gfx_enable_kgq(struct amdgpu_device *adev, int xcc_id)
 	return r;
 }
 
+#define AMDGPU_SQ_INT_CTXID0_DATA_MASK		0x00ffffff
+#define AMDGPU_SQ_INT_CTXID0_PRIV		BIT(26)
+#define AMDGPU_SQ_INT_CTXID1_ENCODING(ctxid1)	(((ctxid1) >> 6) & 0x3)
+#define AMDGPU_SQ_INT_ENCODING_INST		1
+#define AMDGPU_SQ_INT_EXCEPTION_SHIFT		10
+
+int amdgpu_gfx_sq_irq_set(struct amdgpu_device *adev,
+			  struct amdgpu_irq_src *src, unsigned int type,
+			  enum amdgpu_interrupt_state state)
+{
+	return 0;
+}
+
+/*
+ * A trap handler reports a wave exception with s_sendmsg(MSG_INTERRUPT),
+ * M0 = (exception << 10) | doorbell_id. Report the ones of user queues,
+ * KFD handles the other SQ interrupts.
+ */
+int amdgpu_gfx_sq_irq(struct amdgpu_device *adev,
+		      struct amdgpu_irq_src *source,
+		      struct amdgpu_iv_entry *entry)
+{
+	u32 ctxid0 = entry->src_data[0];
+	u32 ctxid1 = entry->src_data[1];
+	u32 data = ctxid0 & AMDGPU_SQ_INT_CTXID0_DATA_MASK;
+
+	if (adev->gfx.disable_uq || !entry->pasid)
+		return 0;
+
+	if (AMDGPU_SQ_INT_CTXID1_ENCODING(ctxid1) != AMDGPU_SQ_INT_ENCODING_INST ||
+	    !(ctxid0 & AMDGPU_SQ_INT_CTXID0_PRIV))
+		return 0;
+
+	return amdgpu_userq_process_exception_irq(adev, entry->pasid,
+			data & AMDGPU_CTXID0_DOORBELL_ID_MASK,
+			data >> AMDGPU_SQ_INT_EXCEPTION_SHIFT);
+}
+
 /**
  * amdgpu_gfx_handle_priv_fault - Handle privileged instruction fault
  *
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index d218a06683d2..c8338acc3047 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -658,6 +658,12 @@ bool amdgpu_gfx_is_high_priority_graphics_queue(struct amdgpu_device *adev,
 						struct amdgpu_ring *ring);
 bool amdgpu_gfx_is_me_queue_enabled(struct amdgpu_device *adev, int me,
 				    int pipe, int queue);
+int amdgpu_gfx_sq_irq_set(struct amdgpu_device *adev,
+			  struct amdgpu_irq_src *src, unsigned int type,
+			  enum amdgpu_interrupt_state state);
+int amdgpu_gfx_sq_irq(struct amdgpu_device *adev,
+		      struct amdgpu_irq_src *source,
+		      struct amdgpu_iv_entry *entry);
 void amdgpu_gfx_handle_priv_fault(struct amdgpu_device *adev,
 					struct amdgpu_iv_entry *entry,
 					u8 me_id, u8 pipe_id, u8 queue_id);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 310f254d23ce..bf33c2582cda 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1621,6 +1621,46 @@ static void amdgpu_userq_restore_worker(struct work_struct *work)
 	dma_fence_put(ev_fence);
 }
 
+/*
+ * The doorbell ID in the SQ interrupts is the low 10 bits of the 64-bit
+ * doorbell index of the queue on the BAR.
+ */
+static u32 amdgpu_userq_hw_doorbell_id(struct amdgpu_usermode_queue *queue)
+{
+	return (queue->doorbell_index >> 1) & AMDGPU_CTXID0_DOORBELL_ID_MASK;
+}
+
+/*
+ * Find the user queue of @pasid with @doorbell_id. The ID only identifies a
+ * queue if the doorbells of the VM are within 1024 doorbells of each other.
+ * When several queues match, don't pick one.
+ *
+ * Called with userq_doorbell_xa locked.
+ */
+static struct amdgpu_usermode_queue *
+amdgpu_userq_find_by_doorbell_id(struct amdgpu_device *adev, u32 pasid,
+				 u32 doorbell_id)
+{
+	struct amdgpu_usermode_queue *queue, *found = NULL;
+	unsigned long idx;
+
+	xa_for_each(&adev->userq_doorbell_xa, idx, queue) {
+		if (!queue->vm || queue->vm->pasid != pasid ||
+		    amdgpu_userq_hw_doorbell_id(queue) != doorbell_id)
+			continue;
+
+		if (found) {
+			dev_warn_ratelimited(adev->dev,
+					     "PASID %u: several user queues with doorbell ID 0x%x\n",
+					     pasid, doorbell_id);
+			return NULL;
+		}
+		found = queue;
+	}
+
+	return found;
+}
+
 void amdgpu_userq_process_reset_irq(struct amdgpu_device *adev,
 				    u32 pasid, u32 doorbell_offset)
 {
@@ -1639,6 +1679,34 @@ void amdgpu_userq_process_reset_irq(struct amdgpu_device *adev,
 	xa_unlock_irqrestore(xa, flags);
 }
 
+/*
+ * Called from interrupt context. Trap messages are rare, they are only sent
+ * for exceptions.
+ *
+ * Return: true if a user queue was notified.
+ */
+bool amdgpu_userq_process_exception_irq(struct amdgpu_device *adev,
+					u32 pasid, u32 doorbell_id,
+					u32 exception)
+{
+	struct xarray *xa = &adev->userq_doorbell_xa;
+	struct amdgpu_usermode_queue *queue;
+	unsigned long flags;
+	bool notified = false;
+
+	xa_lock_irqsave(xa, flags);
+	queue = amdgpu_userq_find_by_doorbell_id(adev, pasid, doorbell_id);
+	if (queue && !queue->events_closed) {
+		amdgpu_eventfd_signal(amdgpu_userq_eventfd_mgr(queue->userq_mgr),
+				      DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION,
+				      queue);
+		notified = true;
+	}
+	xa_unlock_irqrestore(xa, flags);
+
+	return notified;
+}
+
 static int
 amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
 {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 6fb350a83328..7d1bf3a6a07f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -214,6 +214,9 @@ void amdgpu_userq_handle_hung_queue(struct amdgpu_device *adev,
 
 void amdgpu_userq_process_reset_irq(struct amdgpu_device *adev,
 				    u32 pasid, u32 doorbell_offset);
+bool amdgpu_userq_process_exception_irq(struct amdgpu_device *adev,
+					u32 pasid, u32 doorbell_id,
+					u32 exception);
 
 int amdgpu_userq_input_va_validate(struct amdgpu_device *adev,
 				   struct amdgpu_usermode_queue *queue,
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index e05130dc80ad..97515c5de6e3 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -1850,6 +1850,12 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		return r;
 
+	r = amdgpu_irq_add_id(adev, SOC21_IH_CLIENTID_GFX,
+			      GFX_11_0_0__SRCID__SQ_INTERRUPT_ID,
+			      &adev->gfx.sq_irq);
+	if (r)
+		return r;
+
 	/* FED error */
 	r = amdgpu_irq_add_id(adev, SOC21_IH_CLIENTID_GFX,
 				  GFX_11_0_0__SRCID__RLC_GC_FED_INTERRUPT,
@@ -7163,8 +7169,16 @@ static const struct amdgpu_irq_src_funcs gfx_v11_0_rlc_gc_fed_irq_funcs = {
 	.process = gfx_v11_0_rlc_gc_fed_irq,
 };
 
+static const struct amdgpu_irq_src_funcs gfx_v11_0_sq_irq_funcs = {
+	.set = amdgpu_gfx_sq_irq_set,
+	.process = amdgpu_gfx_sq_irq,
+};
+
 static void gfx_v11_0_set_irq_funcs(struct amdgpu_device *adev)
 {
+	adev->gfx.sq_irq.num_types = 1;
+	adev->gfx.sq_irq.funcs = &gfx_v11_0_sq_irq_funcs;
+
 	adev->gfx.eop_irq.num_types = AMDGPU_CP_IRQ_LAST;
 	adev->gfx.eop_irq.funcs = &gfx_v11_0_eop_irq_funcs;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index cf7e4eb5d5f3..75768a20f226 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -1514,6 +1514,12 @@ static int gfx_v12_0_sw_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		return r;
 
+	r = amdgpu_irq_add_id(adev, SOC21_IH_CLIENTID_GFX,
+			      GFX_12_0_0__SRCID__SQ_INTERRUPT_ID,
+			      &adev->gfx.sq_irq);
+	if (r)
+		return r;
+
 	adev->gfx.gfx_current_status = AMDGPU_GFX_NORMAL_MODE;
 
 	gfx_v12_0_me_init(adev);
@@ -5491,8 +5497,16 @@ static const struct amdgpu_irq_src_funcs gfx_v12_0_priv_inst_irq_funcs = {
 	.process = gfx_v12_0_priv_inst_irq,
 };
 
+static const struct amdgpu_irq_src_funcs gfx_v12_0_sq_irq_funcs = {
+	.set = amdgpu_gfx_sq_irq_set,
+	.process = amdgpu_gfx_sq_irq,
+};
+
 static void gfx_v12_0_set_irq_funcs(struct amdgpu_device *adev)
 {
+	adev->gfx.sq_irq.num_types = 1;
+	adev->gfx.sq_irq.funcs = &gfx_v12_0_sq_irq_funcs;
+
 	adev->gfx.eop_irq.num_types = AMDGPU_CP_IRQ_LAST;
 	adev->gfx.eop_irq.funcs = &gfx_v12_0_eop_irq_funcs;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 0fa4a3cefaa3..36691c1d6a3c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -1352,6 +1352,12 @@ static int gfx_v12_1_sw_init(struct amdgpu_ip_block *ip_block)
 	if (r)
 		return r;
 
+	r = amdgpu_irq_add_id(adev, SOC_V1_0_IH_CLIENTID_GFX,
+			      GFX_12_1_0__SRCID__SQ_INTERRUPT_ID,
+			      &adev->gfx.sq_irq);
+	if (r)
+		return r;
+
 	/* RLC POISON Error */
 	r = amdgpu_irq_add_id(adev, SOC_V1_0_IH_CLIENTID_RLC,
 				GFX_12_1_0__SRCID__RLC_POISON_INTERRUPT,
@@ -3843,8 +3849,16 @@ static const struct amdgpu_irq_src_funcs gfx_v12_1_pmr_ea_irq_funcs = {
 	.process = gfx_v12_1_pmr_ea_irq,
 };
 
+static const struct amdgpu_irq_src_funcs gfx_v12_1_sq_irq_funcs = {
+	.set = amdgpu_gfx_sq_irq_set,
+	.process = amdgpu_gfx_sq_irq,
+};
+
 static void gfx_v12_1_set_irq_funcs(struct amdgpu_device *adev)
 {
+	adev->gfx.sq_irq.num_types = 1;
+	adev->gfx.sq_irq.funcs = &gfx_v12_1_sq_irq_funcs;
+
 	adev->gfx.eop_irq.num_types = AMDGPU_CP_IRQ_LAST;
 	adev->gfx.eop_irq.funcs = &gfx_v12_1_eop_irq_funcs;
 
-- 
2.50.1

