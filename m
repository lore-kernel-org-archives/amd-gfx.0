Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE6E606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2ZNGjBwT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9F4110E8B9;
	Tue,  1 Dec 2026 05:32:34 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011010.outbound.protection.outlook.com [52.101.57.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C59FE10E825
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rtHglrn3IC2wN1aDJD28c22smNZG9ZYicdxi1nhwYn8GmYOkt6QUDMJxtY3/lwKYxbknIE0ytlpsrDozqzoKdcTFZdRjZpQSUpU6VwE4jheESWwGd8W8CVpmXS2cd6hqIlc4o1MGCxhaDufgFvFchACyzfpPl63H4JsXZK4qIWkp2k84/Xew488s0jMsm5KLYxkNHJ5LzKQTRSYgZg143sj183CQbNeSthEvkUCqhxolEfC8Wsx8A39OlLVSswgtWUMQoSW5+Y8F2k6xFFlIWcRKoG2Wq6DhlCkOspVAKqMrqC2lqIwiBWgD5b8tGno03h36mitoowWGP7LYW8Marw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4y0qoctyKciKTzFHEjFfeGtJ3gVzX0V4om61ezzgn/8=;
 b=A9qFz32bZJuUdmxAQqqIllsozMSJiu0GkDH/GG/w0A/MxOoTyqP3LO8vANmSCCRyOAX9ODORrx5t9sXyEBV7bqzStzrGf7yINpxS4ptIVjR8ikhxyUgF9OHpNmS2dMs7DmEMzjURFGt7M5qljx13ftfDSLqAazqyLfze5UJekIBZvpJ6EAbAQ31FQkav9Ln1l2flsvdXhjUvRCstBQj/l7huDtVJhQquRy8H746uqeaYnDPKMJzmk7Ar01unqkEs24dDpjfRK/v7wqkb4pdZgPcz8aP9Pl/98xZq536YtaIvSEc1Hxt46UvMhJCuKmMEH9aIpy/0GZac0nThYyT4mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4y0qoctyKciKTzFHEjFfeGtJ3gVzX0V4om61ezzgn/8=;
 b=2ZNGjBwTQK0wn5a+fU5WFMdeLBjP56JABlzW8piwJaR5mFviEWKMk0RL3KmschWspv7SZ7b6R7j3mxcheTmiDgTN+IjbPSz9NC8eD6BEqWfYvUJma9GzqykhitR3KjaWJbr0G+V+8B7MItdUHD+WMf83CHsZcD8oAuwIq9u1jck=
Received: from PH7PR03CA0009.namprd03.prod.outlook.com (2603:10b6:510:339::33)
 by SJ2PR12MB8808.namprd12.prod.outlook.com (2603:10b6:a03:4d0::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 05:32:13 +0000
Received: from SJ5PEPF000001EE.namprd05.prod.outlook.com
 (2603:10b6:510:339:cafe::8c) by PH7PR03CA0009.outlook.office365.com
 (2603:10b6:510:339::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 05:32:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001EE.mail.protection.outlook.com (10.167.242.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 05:32:13 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:12 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:32:12 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:32:11 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v2 04/11] drm/amdgpu: Support process-scoped WAIT_EVENT records
Date: Tue, 1 Dec 2026 13:30:47 +0800
Message-ID: <20261201053159.2550315-5-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
References: <20261201053159.2550315-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001EE:EE_|SJ2PR12MB8808:EE_
X-MS-Office365-Filtering-Correlation-Id: 55dc1dbb-693c-4ea8-cb0d-08df4f6c7401
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: 2kEktsjviMyymeFGWyLhGReEW4tCF10feG9Lv+6MSuM6/mY9+meMG93zjZL5I4MEtOiQJ3ZVV0tu2ENZak+pBJwA11+M9Iv18jN2JjnZNGdLj931Sm6LHb5UW0ndHbOP/9nYrcNCy29P24wkuPyCH/z9UULDE31+WMwzQAzGmmAy7ToiCnF13LGuUJod+nOvpSh0ajt7XdwTVcxoXrQh2JpC93EpeSG3FNlPrBUyj0VltJjYVu7gX4BQ41ySJgT4EorzYVlVYf67XhT+8IGy29VLy5NRhn63cQA6BlrVUHF0evc7Kwj4gAHnPok5aQwdB+Ct9jymjrc4X7kzEX6kNj+Ew4f2qkUgYFLx1kQXCYEktP3N1aQ9hauy+b0Y40Qs1IaFDg4apMl23IX6QrwdReC+HQ4+RtBXinhPUISNppNzsht54WF5E0KH4KCvf15lTzup8RJq0AcMcklC28kNqf9vB/aQ1oiOKb8PjeysDxKAxhvFiOqdYzTmCdBmbUqwvW81pCy4a1WLUicpi76KbbMRsdnh4bHYTVuRUaH6eI8Z0S+BdBIMfXpFs1ar9oPTkH9X3QnSzfYDpVj0PUI8ARhs+ZMkuUXn6BkqBIaJZkShaBHiX+aUZOruLtTOvq5xST81R4zfnf5Vi7Osm662MgyGut5WPiHx4yaR6Msqex0GdR0V5c4MacQ/5BV595M28iGoeoQlir4+A+8rfoUu6w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: K4qjSr3hbOf74b5l+A3D/UZEBm0nFLVnJk1vdzTozaesWbqhrzHpiu7CqWEDEP/s504e2z8c3LV6coZ9wJlVx8od7X9sfBTYOJzQCQZwh0JH28snf2lGvF0BRnMtcWjx0vraDT5QismpiA4R7pVuQ6ZiQV6Xx5a3r7/nGB5iEl4AiTgC/zwVt1fRYrX8SSkH2Z2K8QV1rMB2kYqEyVYXuw/CJuwcXGmJwUY6oyirQmqytOFpNUsbrpwSn/XpmEm9KwjJOVQtQG9xA6pQ+GnFLATiaeB8RO4VSIsB+EuqwIpkweq4YQy1R9q7CU6CAklI1n/SVFdIp3jvRdphmKfd/EP4U8BLOvrEOgz/52t03hUf09AVlsPC6d8ljkkqkxKgLjaqqsMFzq4UAhUORTsHdPmiwTVwhY4Vofpst3u5lkskVC0MOmK/vhvF0iCxho2F
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:13.0252 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 55dc1dbb-693c-4ea8-cb0d-08df4f6c7401
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001EE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8808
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
2.50.1

