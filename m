Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CB5606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kMsFvGB2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D648410ECD8;
	Mon, 30 Nov 2026 08:30:51 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011039.outbound.protection.outlook.com [52.101.57.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57DD310E82E
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:30:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JGTZMJo4tZ9pTIBU5u0ALM4NqLU0TincqmJ8JlVKCDh5KleTMRKoL5gU4u2FvdDYXy7QcFe+5+QkDHMtyQn1tYiPZMR1OFPXuh1Ctw8WT0dDpYmtTKRzipSiWu644KKw6ynaIjXM1IgM8XeKWl8cf8//zINETE6qMSKCztAm/fbLnw0CVbnsysazt3THlr3P4zW/CXfxDx1Z1gZnBTwUKv5QxZqn40MGD40YFQZxMD8aCxNaO+mIzLbxBrJLoxE4icYnyxjFpaGwS4bjIsBok308XsNsnU9n7z65jhBwuaLoOoBIFY9mco1M0QhQI5SthZ9/m2nxB4Fwih5JX4rYzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1z1funoLAlJupEH8LTkZzeP2G+SmG/o6tinyc+mTT6w=;
 b=bKpXfj2ULxc374N8mVY69H/gUOoAal4ftcbs1y1/wgTPaJuhAQgTYNmy8eJHVTJQvRxG9VRrM/flm3iUje36+Bg4ManTmqJBeBzaboVcga3eLssva2YJ82dvZ/XscMQRMfkLADnSvk0zIA1dkcYGuw9gS10s+brcy2Ub6FfbWCI18ZgJN26JU4gIyiqaa0gfn6m0wugd7kCXJrsWplqpnBQlhmb9tYx+Rz23V5UcqmV0jcsXEHtZUugRyjY3UH+o4jorjKM25kvCAN5cTyXEJd4FJ+wBmprF9rUvOdfQnI7YOyh/IKRtZXtmmGVrEz0ZIJwddjuot08OgBzVedSW8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1z1funoLAlJupEH8LTkZzeP2G+SmG/o6tinyc+mTT6w=;
 b=kMsFvGB2ZWAEW+zCXIj5j0JgAlFKQMCpx0hHwqzIl9klqdWKPAzidIofW73DAEHu8dveSi4aIpwgC7wrIoaf5m3cB7YoQLLXyjGJ0pBrHanOQ4DS1TjBqOX7JGQT+dwzABN94Q5+iatmzZt9icvygt5kxF7zB7LQbEpZXHDkmnU=
Received: from BN9PR03CA0610.namprd03.prod.outlook.com (2603:10b6:408:106::15)
 by LV3PR12MB9096.namprd12.prod.outlook.com (2603:10b6:408:198::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:30:36 +0000
Received: from BN3PEPF00022BCD.namprd03.prod.outlook.com
 (2603:10b6:408:106:cafe::1b) by BN9PR03CA0610.outlook.office365.com
 (2603:10b6:408:106::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 08:30:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BCD.mail.protection.outlook.com (10.167.248.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 08:30:36 +0000
Received: from srishanm-Cloudripper.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:30:34 -0600
From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, "Alex
 Deucher" <alexander.deucher@amd.com>
CC: <amd-gfx@lists.freedesktop.org>, Srinivasan Shanmugam
 <srinivasan.shanmugam@amd.com>
Subject: [PATCH 04/11] drm/amdgpu: Support process-scoped WAIT_EVENT records
Date: Mon, 30 Nov 2026 14:00:04 +0530
Message-ID: <20261130083011.1744608-5-srinivasan.shanmugam@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCD:EE_|LV3PR12MB9096:EE_
X-MS-Office365-Filtering-Correlation-Id: 38af21a3-8f92-48cf-9d39-08df4ebc352a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 7cnwpiB6DCkrojHFSuvzJN2VsktbyFTNS95iZygjO9YFVGMkfflziwxN2/AU/YnkGl0x673X9P1Fch3n76dBkWn260F/GferaM2LK+tratZ9U5d1FLHG5PE2RotBeC7eZwVRkt+CG4Hocqf+Oxw0VhNvJjQp+JL2YOWJheWcnhtv6Lg7nmp2DfpEzLhvsrS5dpJYo9T+udwTYRO3nXYOuQoew13PMVYmkSYf1v4R+zmXszPNb6uMrnw04W0R7wEIRgy+9UgTzlwkE4ldyB74ho7GlMcyjzGfxvRKlKXkejC0mJlLGQ0dmq5REKaPEwKpBdsiMX697En9x/6G+UiBipdt3F+aQ4HURWYzPCT0oyUqcrHwhRi5gsJ4ztoTW6TLJsgjaBwAIw/40xKvyy5B3QFEDetPNbSldNvAFK2336SIcfoo3PPNbtNxZVUTRhtJLzK8xjh1rU9EBE2Nal4jGqPB2wl/886muGBeU0KKPI6d98UskBEXWMsXyiyFrhJy/Csf3a66F7yFsiunZJWpqtglq4n4gQwXIiDkLMmVnBB59AEzSsxtHDPjvTT6OGFYyt2+4nJjcuPn6fsP75W4MvvG+EUa1U8DCtaXxzd+eQbG0t6x860uS82qqXMezUgtEmGirivTgOgvmsXRPMrUatVKG7X65PmErsFQykoVoKj9ww8splOjzRLLrQlx+aTq5QaU6zCImVw6ujnNriqNVA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: qe57y3tzn/YXC2hwzdO40C76ZoUD7Dl7b6m0NM6yK4dhKza3QI73xNd3O62rs10rC9rkCFOgEtPhHXAWzSgtiXuMHm8fto0OB9uLO6W7pu/++uNPGF57gguVk1cJl/vERVAvJUJR98voT7aHHEUd4DunxJvVFTm53I4TfYz+8PtCG5QA52pvrxlLD9his3CPk/eFM5zmOGoF+FkmznZEPe3Bu7i6l9beetZEjevC46MUHaXjBTpU/YcnRogOGwYv4gAdgWbvPlghRD/wyUW/vLBDi9XInIB4zEAE4Lq2yoS/qwsAXkwQ25xJ4epAI0c9Rvzb1rMgkbmG8528d1Ayp9JucHzg62tWR72L1kGwdDV9cAeMq/9s1hS73sRozXqxAOnyfRMdXlHYJFWiq7lR0VDHc7/dwwF5YQcbDuaiMYHl4kVIcHzlZdrHl2LX36mQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:30:36.2290 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 38af21a3-8f92-48cf-9d39-08df4ebc352a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCD.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9096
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

WAIT_EVENT currently assumes that every event is associated with a
userspace queue. This is true for USERQ_EOP, QUEUE_RESET and SCRATCH,
but not for process-scoped events such as MEMORY_EXCEPTION.

Allow amdgpu_wait_event_add() to accept a NULL queue. Take and release a
queue reference only when the event carries a queue object.

This prepares the WAIT_EVENT manager to record process-scoped events
without manufacturing a queue association.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.c    | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
index 5558446128f7..ca9ae06e1d3c 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -109,7 +109,8 @@ amdgpu_wait_event_set_queue_id(struct amdgpu_wait_event_record *rec,
  * amdgpu_wait_event_record_free - release a pending event record
  * @rec: record to release
  *
- * Drop the queue reference owned by the record and free the record.
+ * Drop the queue reference owned by a queue-scoped record and free the
+ * record.
  */
 static void
 amdgpu_wait_event_record_free(struct amdgpu_wait_event_record *rec)
@@ -117,7 +118,9 @@ amdgpu_wait_event_record_free(struct amdgpu_wait_event_record *rec)
 	if (!rec)
 		return;
 
-	amdgpu_userq_put(rec->queue);
+	if (rec->queue)
+		amdgpu_userq_put(rec->queue);
+
 	kfree(rec);
 }
 
@@ -277,17 +280,17 @@ void amdgpu_wait_event_mgr_init(struct amdgpu_wait_event_mgr *mgr)
 }
 
 /**
- * amdgpu_wait_event_add - append a queue-scoped WAIT_EVENT record
+ * amdgpu_wait_event_add - append a WAIT_EVENT record
  * @mgr: per-file WAIT_EVENT manager
  * @event_type: kernel-defined AMDGPU event type
- * @queue: queue which generated the event
+ * @queue: queue which generated a queue-scoped event, or NULL
  *
  * This helper can be called from interrupt context. Allocate the record
- * with GFP_ATOMIC and take a queue reference before publishing it on the
- * manager's pending list.
+ * with GFP_ATOMIC and take a queue reference for queue-scoped events before
+ * publishing it on the manager's pending list.
  *
- * The queue pointer is retained as the internal routing key. queue_id is
- * copied from the producing queue only as metadata returned to userspace.
+ * Queue-scoped records retain the queue pointer as the internal routing
+ * key. Process-scoped records store a NULL queue.
  */
 void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 			   u32 event_type,
@@ -300,7 +303,8 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 	if (!rec)
 		return;
 
-	kref_get(&queue->refcount);
+	if (queue)
+		kref_get(&queue->refcount);
 	rec->queue = queue;
 	rec->data.event_type = event_type;
 	rec->data.seqno = atomic64_inc_return(&mgr->seqno);
-- 
2.34.1

