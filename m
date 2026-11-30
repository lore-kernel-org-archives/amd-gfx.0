Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E152606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hcQX6u1E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F40A210ED41;
	Mon, 30 Nov 2026 08:31:03 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013029.outbound.protection.outlook.com
 [40.93.201.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA86410E82E
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B40QE3/u8bhkULBss1b0owJmYLjFhEokUNoWxhp8NsNrFmYOD8K3mj0oGkjJEHpbYoaOCM4/ckgxn1AUDNehmhncqLiB80RZYHF0tNtxqSXSVGtxf+xSIW0tnxsaMz0dKgd13Fw/63hRYONqvpjj/59Su7Id/tQxbhlOQSC4xJHny2R34XueOa7NJyNzkMrnkdT1bobp32Pfc2sZgCaXlYCSLedduTy5i5+KxFkrP1lT2DqiyWRw49/hVtUXNJIAQLK/fPP3zm4/LvxZdZxJ7oCzhHrQxiuGPcMGL3gBIi9a7PCy2D4cUw2GgACKj4gofnaXlI3dh6aeG4h1Si85kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PUh4szZ03AbvIeJ2+djvAcisGgiLx7zH1WlosgF6cxc=;
 b=PABFsrgW4UuNTYzz0E+aWWDzpwuacdjg8N36Kl2JI0WJU25Wt0RL1ybw5HpTmFiDoh6mPczY3d0L8dl0nBMecsLy0LF0PCDmJbiOjDS2leE3UmEn/NjfGdIqG86F+wR1UujtN0wkB+/ATR4Nr/tXNFS8Klgo20nxy/aF5Js1k8Glym9RUOfOpru+t3oDLUsgWV9CwXGr8LbkhbTZs6DK7U3KiMFwaPIqkGjEVz28itfhKYijNsKCUnrRlAwMsuA2cZOE3IZl4q71scNZP0ZUk4J/TmfGoUaBoLhKsc4na9meWjhTYEAJQkAlpGvZZFhSRyjYsSN4HkNlzXu7/0RfiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PUh4szZ03AbvIeJ2+djvAcisGgiLx7zH1WlosgF6cxc=;
 b=hcQX6u1EXu2F9mrZt3Utqv+L5BXA4I/cyPxl86cUnhUs5rqpOfW0V8BvI/MGNHjH7oUHHGS9tEy1xXMuPv1hPtkHfd73I6gScvs8BSqZ1+jqV9aTHgKfCxdGVhS0RJJ03wG+20a8tU+eH30jeilgT3b9FUdsRKPay62HnZVWjLg=
Received: from BN0PR04CA0017.namprd04.prod.outlook.com (2603:10b6:408:ee::22)
 by DS7PR12MB8372.namprd12.prod.outlook.com (2603:10b6:8:eb::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 08:30:50 +0000
Received: from BN3PEPF00022BCB.namprd03.prod.outlook.com
 (2603:10b6:408:ee:cafe::98) by BN0PR04CA0017.outlook.office365.com
 (2603:10b6:408:ee::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 08:30:50 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:49 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:47 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 11/11] drm/amdgpu: Bound WAIT_EVENT records and report event
 loss
Date: Mon, 30 Nov 2026 14:00:11 +0530
Message-ID: <20261130083011.1744608-12-srinivasan.shanmugam@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCB:EE_|DS7PR12MB8372:EE_
X-MS-Office365-Filtering-Correlation-Id: e85a96e3-6dab-41c8-3517-08df4ebc3d5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: Z4zXTvpBvv5iuQKt0UZK7wCouRfJ2Nw/hojrn4rIezlHwiHtj4q48Ic7MfOf8DMuVjE9zPc1KJd5RQbr55aNPfixU8JALzW3/o6tqa7INR1yKAeP4FcLwoEpXw95TSrdWbJQV1B2j8/hyX42+0ro1CrhFrUJelKlRPNxlKKGWV3v6lNsDi8AYikqtkiPNL4A/tEBfZoVHy6HUPsABKMqEYXGzBecfzR31aMJVR11ZUZ/m/v0M/0kXvRvAWJ53MornF4RnuMezAynkA5lPtGHO5QbBC5hS4B6SNuqpuZ1mzMRS7Y4cWLtrvfc4BhgRx7bg7fOSVGxAkVuB7unRdaRLZkISNT4jrpTOz2uSiLQa52kAYR+YtTO2FmHAcTBLNdHflmGttMoNXO1IGfd7Pc2wGUrcBNEyOk0aE+9aK7eoTojea9ziKvBQ66mPS4ULu7Vf8NVomNkoteJpjKqpQ4QXwZwv+mMF3HnVH8AFc5W3O/m9H69iedbLWNgV89SKAPjgApD4ok6gIIXjKWo9MfbCkeiRs31A3VxsAzJDqC8QsWnlc9CC5eVaOgVkvBH/vCZTsuyQzJcEokoJq2WEqzTnSt8V1PciSyYIJlKw7D5mxe3sDcUT5VarAL7xWkIupuxAPBsMtCX5BimUDw32w2cf9fsC+IIQkMTfnHJgmAVbLvVC6LZMDajic8ILd/x3MIOh5DkNCMV3KDK2F/P2SRZbw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fu6YJdmipY7ojj4fpjPgA8uLIsdi0jsg+pNN0l3EeJRsImFvio9smKQBmaTcdBB2zEqdn5wEzJKMQtmLttoS1HYcLFMHpmfidlZM55MIZNekFr6h+wQOdIO1OLs4v86lQN37mPIdAqcejBp4mvJmTZcz4xmCGvlC1aW7uNNu0GzEPrO2BZ0gACNuesZCOHv7MxoMySyO7qBmhfwH8yBI1C0ggiHb2Wwa1H9hg7YSSmn3KV0EFS7Y5pwgU1F8XvEK5RGsdYr2eRHrws/hRnHIP4ZS9y/tSTNW9eGHGKV7F3u3fEeB9r3Wy/31ZIQe5oVjgFlLpNNMcZNxthRl8V16B0sz2qT2cOKu+6xVv3gd3Kq9y2l6tkF3FGLeSLLrnylAyOzsNFp18N6s2zpVk27+XrRYlS7fQh0jeLJd2TcDDNpIIMcztbKhsdKRM6LU7eOx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:49.9686 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e85a96e3-6dab-41c8-3517-08df4ebc3d5b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8372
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

Limit pending WAIT_EVENT records to 1024 per DRM file so an undrained
event stream cannot grow the record list without bound.

When the limit is reached or allocation fails, preserve existing
records and set a file-wide loss indication. Return -EOVERFLOW to one
WAIT_EVENT caller when no matching record is pending.

Publish the record or loss indication before signalling EVENTFD,
including for SPM stalls. Document that an EVENTFD wakeup may have
no matching metadata record.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.c    | 70 +++++++++++++------
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.h    |  8 ++-
 include/uapi/drm/amdgpu_drm.h                 | 11 +++
 3 files changed, 67 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
index 99d1b3006c6c..5f7c18ed4be7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -27,12 +27,15 @@
 #include <linux/slab.h>
 #include <linux/timekeeping.h>
 #include <linux/uaccess.h>
+#include <linux/err.h>
 #include <drm/drm_drv.h>
 
 #include "amdgpu.h"
 #include "amdgpu_userq_internal.h"
 #include "amdgpu_wait_event.h"
 
+#define AMDGPU_WAIT_EVENT_MAX_PENDING 1024
+
 /**
  * amdgpu_wait_event_deadline_to_jiffies - calculate remaining wait time
  * @deadline_ns: absolute CLOCK_MONOTONIC deadline in nanoseconds
@@ -156,16 +159,16 @@ amdgpu_wait_event_match(const struct drm_amdgpu_wait_event *args,
 }
 
 /**
- * amdgpu_wait_event_has_match - check for a matching pending record
+ * amdgpu_wait_event_has_match - check for a pending record or loss indication
  * @mgr: per-file WAIT_EVENT manager
  * @args: WAIT_EVENT request
  * @queue: resolved queue for a queue-scoped request, or NULL
  *
- * This helper is used as the waitqueue condition. It does not remove the
- * matching record.
+ * This helper is used as the waitqueue condition. It does not remove a
+ * matching record or consume the file-wide loss indication.
  *
  * Return:
- * True when a matching record is pending.
+ * True when a matching record or a file-wide loss indication is pending.
  */
 static bool
 amdgpu_wait_event_has_match(struct amdgpu_wait_event_mgr *mgr,
@@ -177,28 +180,36 @@ amdgpu_wait_event_has_match(struct amdgpu_wait_event_mgr *mgr,
 	bool found = false;
 
 	spin_lock_irqsave(&mgr->lock, flags);
+	if (mgr->overflow) {
+		found = true;
+		goto unlock;
+	}
+
 	list_for_each_entry(rec, &mgr->pending, node) {
 		if (amdgpu_wait_event_match(args, queue, rec)) {
 			found = true;
 			break;
 		}
 	}
+unlock:
 	spin_unlock_irqrestore(&mgr->lock, flags);
 
 	return found;
 }
 
 /**
- * amdgpu_wait_event_pop_match - remove the first matching record
+ * amdgpu_wait_event_pop_match - consume the first matching record or loss
  * @mgr: per-file WAIT_EVENT manager
  * @args: WAIT_EVENT request
  * @queue: resolved queue for a queue-scoped request, or NULL
  *
- * Remove and return the first pending record matching the requested event.
- * Removal provides single-consumer delivery.
+ * Remove and return the first pending record matching the request. If none
+ * matches, consume a pending file-wide loss indication. A record or loss
+ * indication is consumed by only one waiter.
  *
  * Return:
- * Matching record, or NULL when no matching record is pending.
+ * Matching record, ERR_PTR(-EOVERFLOW) when a loss indication is consumed,
+ * or NULL when neither is pending.
  */
 static struct amdgpu_wait_event_record *
 amdgpu_wait_event_pop_match(struct amdgpu_wait_event_mgr *mgr,
@@ -214,9 +225,15 @@ amdgpu_wait_event_pop_match(struct amdgpu_wait_event_mgr *mgr,
 			continue;
 
 		list_del(&rec->node);
+		mgr->pending_count--;
 		found = rec;
 		break;
 	}
+
+	if (!found && mgr->overflow) {
+		mgr->overflow = false;
+		found = ERR_PTR(-EOVERFLOW);
+	}
 	spin_unlock_irqrestore(&mgr->lock, flags);
 
 	return found;
@@ -276,7 +293,9 @@ void amdgpu_wait_event_mgr_init(struct amdgpu_wait_event_mgr *mgr)
 	spin_lock_init(&mgr->lock);
 	init_waitqueue_head(&mgr->wq);
 	INIT_LIST_HEAD(&mgr->pending);
+	mgr->pending_count = 0;
 	atomic64_set(&mgr->seqno, 0);
+	mgr->overflow = false;
 	mgr->dead = false;
 }
 
@@ -300,9 +319,18 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 	struct amdgpu_wait_event_record *rec;
 	unsigned long flags;
 
+	spin_lock_irqsave(&mgr->lock, flags);
+	if (mgr->dead) {
+		spin_unlock_irqrestore(&mgr->lock, flags);
+		return;
+	}
+
+	if (mgr->pending_count >= AMDGPU_WAIT_EVENT_MAX_PENDING)
+		goto overflow;
+
 	rec = kzalloc_obj(*rec, GFP_ATOMIC);
 	if (!rec)
-		return;
+		goto overflow;
 
 	if (queue)
 		kref_get(&queue->refcount);
@@ -310,14 +338,13 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 	rec->data.event_type = event_type;
 	rec->data.seqno = atomic64_inc_return(&mgr->seqno);
 
-	spin_lock_irqsave(&mgr->lock, flags);
-	if (mgr->dead) {
-		spin_unlock_irqrestore(&mgr->lock, flags);
-		amdgpu_wait_event_record_free(rec);
-		return;
-	}
-
 	list_add_tail(&rec->node, &mgr->pending);
+	mgr->pending_count++;
+	goto unlock;
+
+overflow:
+	mgr->overflow = true;
+unlock:
 	spin_unlock_irqrestore(&mgr->lock, flags);
 
 	wake_up_interruptible(&mgr->wq);
@@ -342,13 +369,11 @@ void amdgpu_wait_event_mgr_fini(struct amdgpu_wait_event_mgr *mgr)
 	unsigned long flags;
 	LIST_HEAD(removed);
 
-	/*
-	 * Prevent new records from being published before detaching pending
-	 * records and waking blocked waiters.
-	 */
 	spin_lock_irqsave(&mgr->lock, flags);
 	mgr->dead = true;
 	list_splice_init(&mgr->pending, &removed);
+	mgr->pending_count = 0;
+	mgr->overflow = false;
 	spin_unlock_irqrestore(&mgr->lock, flags);
 
 	list_for_each_entry_safe(rec, tmp, &removed, node) {
@@ -383,6 +408,7 @@ void amdgpu_wait_event_remove_queue(struct amdgpu_wait_event_mgr *mgr,
 			continue;
 
 		list_move_tail(&rec->node, &removed);
+		mgr->pending_count--;
 	}
 	spin_unlock_irqrestore(&mgr->lock, flags);
 
@@ -470,6 +496,10 @@ int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 		}
 
 		rec = amdgpu_wait_event_pop_match(mgr, args, queue);
+		if (IS_ERR(rec)) {
+			ret = PTR_ERR(rec);
+			goto out_put_queue;
+		}
 		if (rec)
 			break;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
index ad7ee19f3947..5a5a1206b92e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
@@ -51,18 +51,22 @@ struct amdgpu_wait_event_record {
 
 /**
  * struct amdgpu_wait_event_mgr - per-file WAIT_EVENT manager
- * @lock: protects @pending and @dead
+ * @lock: protects @pending, @pending_count, @overflow and @dead
  * @wq: waitqueue used by blocked WAIT_EVENT ioctls
  * @pending: pending event records
+ * @pending_count: number of records on @pending
  * @seqno: per-file monotonically increasing event sequence number
+ * @overflow: one or more records were dropped; awaiting loss reporting
  * @dead: prevents new records from being queued during teardown
  */
 struct amdgpu_wait_event_mgr {
-	/* Protects @pending and @dead. */
+	/* Protects @pending, @pending_count, @overflow and @dead. */
 	spinlock_t lock;
 	wait_queue_head_t wq;
 	struct list_head pending;
+	u32 pending_count;
 	atomic64_t seqno;
+	bool overflow;
 	bool dead;
 };
 
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 6bb2a75bf7fa..39c0a3d0615d 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -346,6 +346,17 @@ struct drm_amdgpu_wait_event_data {
  * event record to userspace. Matching records are consumed by a single
  * waiter.
  *
+ * Pending storage is bounded per DRM file. When a new record cannot be
+ * stored because the limit is reached or allocation fails, existing
+ * records are preserved and a file-wide loss indication is set.
+ * If no matching record is pending, WAIT_EVENT consumes that indication
+ * and returns -EOVERFLOW without writing event metadata. The indication
+ * is consumed by one waiter, regardless of event type or queue filter.
+ * It reports that one or more records were lost, not which events or
+ * how many. Userspace may continue draining records after -EOVERFLOW.
+ * Matching EVENTFD subscribers are notified when loss is recorded; an
+ * eventfd wakeup does not guarantee a matching metadata record.
+ *
  * Removing the selected queue cancels a queue-scoped wait with -ENOENT
  * when no matching record is available. A wait that obtains a record
  * concurrently with removal may still succeed.
-- 
2.34.1

