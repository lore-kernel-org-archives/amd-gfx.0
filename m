Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1D2606A323
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y3nfZ4xW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E6B3112024;
	Wed,  2 Dec 2026 09:50:42 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010071.outbound.protection.outlook.com [52.101.46.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC9E4112024
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ed/1ov0XRBAmWHj7NhiuxHBXN7e9fyirMfu1UJkUNIPa9+nTDiuPcACSbcn0me+hCWJMMRllDPoYdn1MJZIuSSyfpPIwcoR45mIklWj6TYLh53b+K+7vBvx8Tc8lWc1TaWNlepcGX5ehU9uN5yRqUVm9dxrYyCytwEfa7KDACymWaBP/wbKuS8HjPp4QsSUstnsWB7GbHUNEWVEOjaRVoW9b343ZNXmEWKACoUFj86VrD2kLV4gY93JiGixgkxURF0G2pc13SFB6J1JTCBcs/A1Lr770zKzciY0z0YmIx3PnucF0CQZUVbQ/1RSkbnanPYX1ySJcKPK/ja3tBxbgLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4y0qoctyKciKTzFHEjFfeGtJ3gVzX0V4om61ezzgn/8=;
 b=tz5xy2IedGrsQO/5mBeyZChi+kYUyrZP9gvPTBfzK7lD4GN5sas2UKJ1vwcGO7FBSmcQsG3EpYGdcQ4/N6+VOTjRAaceDj3oTOWZl1ZWMDwYLlvRnlrnqW0Uw6LEsohjYFW+2WXHQFRWpB4/LOgIHmrbkG+g4rYbFS/48V4N4ywwu9YgYTSzuZxwKREMFrGLxUGUMnuD8Ag8Pa11tGn0vJWqzVxKkjfU267hA9kiBMooGoXeMUjlcOTSENc4R43v5+jMrW/qFzT+tpo11Nhhiwvux79OFpZSTtCWksxVTwxyYlgo4+eVpgjdZWoCKHVUtW3X36ARUpG4Vabw9rk9aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4y0qoctyKciKTzFHEjFfeGtJ3gVzX0V4om61ezzgn/8=;
 b=Y3nfZ4xWwshlDCYfUVaaTyvLdIk5tyl/SW1TItNWcG2KfzjIxdysLIHvsV1sf03F/JzAgBiancwp/x7rfPrQmXmy45cFZA74L6Z7hSNwMijNx2LQa6kO9oa507OtqaObPkYdPzrcVY/Li2QZzORcSYVSKoKGMdRRI1gsdTJsets=
Received: from PH8PR02CA0034.namprd02.prod.outlook.com (2603:10b6:510:2da::13)
 by CHBPR12MB497579.namprd12.prod.outlook.com (2603:10b6:610:33d::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:33 +0000
Received: from MW3PEPF00001657.namprd21.prod.outlook.com
 (2603:10b6:510:2da:cafe::84) by PH8PR02CA0034.outlook.office365.com
 (2603:10b6:510:2da::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MW3PEPF00001657.mail.protection.outlook.com (10.167.249.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 09:50:32 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:31 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:30 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v3 04/14] drm/amdgpu: Support process-scoped WAIT_EVENT records
Date: Wed, 2 Dec 2026 17:48:52 +0800
Message-ID: <20261202095013.4175988-5-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001657:EE_|CHBPR12MB497579:EE_
X-MS-Office365-Filtering-Correlation-Id: 34ed2d22-a4f5-4143-fa8e-08df5059b4cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: pf2bjT5Mba/xBfDqS4aW2f9487vNb1KbrMoVVjztJiaZC71fI9I6+xE3tMAsujc9K8Gv89XUwZigyK3SnwEsUGB7SQ7KlgCzGxcPrZyd1cXm3JE0nAc+zIlV3ePPru2q/Yf5V9DZICCzlKcuW14fbl/ywE8fFq/yCkDSnj4D0pppRcdIuGl2kGEnSB5KpUB0WCvhec/pebxGBBgO+9t46fXv0iRHV3YzFw7593CqQlsRVb3WO/64l0lFdGxDYIzs+uqY8SmT5eRt2a8E0mCgJAfPAqGRqgmHKICZvG20Y8aE6d2ByAJ1gb8kxTqKlavv34dhnvj3GPACE2bzY63KsXxGLow7n639MGesRvQ41XyirgO1s3bET5cozw0tKTLgEEUqPg+mqg5C2yI9tg75q2EM9DLUxgJc1wPiLehsRhgmxDETtDzyQfdjHryLGvlEesC4JsIx4cJI1bXVvhzLFn507+7rTKEeS+9GvozjQmsBseWFzrdsOJw8dEefTtTN1Cb7wiTnUK8X1M470eQW6gPyfqje1vQt3hgTfZidE2/bzf0EAg2BZ99OyvYsnu8FIygzizZkNTL6UpjpkbwNZOS1doFc/4VuaFnP5iP6XiEYYbAabaObXdVKL+tTUhmiOHbRXwv4K3n7SQdoq6v7yOerQ4m2hj4oU1csN244pKieW5F7vPcncBWU0eNzL4jdSY3YWczS/rUVQTYosJQUvQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5MIOGxUzKMCa1TXIZlKrUlNcbSDtYiduDj1ROyXyhpLHRfth+PbdYkMmFSOoOQe7ypQgaWAPRN0Q64K81BE3ivfOmfVv4sECuBkcJQVATkA9jWxvVNPbxVlmOdhB+e24+IzbLrDplTACdIBwjw3zrTw27o9zqGfiZw7vzsmUWLjxey7N3rDDlgdXoaTzVA3ZBEU9K4vmu3mTD0pbZyUHuS1WJJZ9RUb5qenfxY2ZyWLsOU8kO6ovcwWBflUO+jmWeK/8aBPSNnKygSPOenKn5ecMJal4pvYMZu0ncW/W6zbw2opgRQ39SwGytmt6rAhDwESR9LWKvfuw41OhFZFtKfxA4FMhBGOCqnwxTVoh2HmifNvzHNJE0SUNj132wj+A1ZjTmeeVfi6IQvuvEZfo1ludlCihhfJmQFWWwwLBBSUTFtag0Bg9CAwVmb1gHlYH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:32.4397 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34ed2d22-a4f5-4143-fa8e-08df5059b4cf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001657.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB497579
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

