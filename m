Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF76606A327
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=srvohAmk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B97E112035;
	Wed,  2 Dec 2026 09:51:00 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010027.outbound.protection.outlook.com [52.101.85.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E2BC112044
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Popaa2ktLh69fkBi7osd1fPPGQ3muXulsOTUgwrAmwcY9IyQPlYYNKvsWPNebhzdhOIFFm4iSzs8B5IfTzoXbSOOezul3uED0nXdeZvOhbvJ685U8b6yPOqEKIE+FA0R2KbsgWOrNoA0okjaaCds89CPkb5VLWWRdr7Nm5HA9EgpUGUlWpTBv84E06gAo9IG+9xQ4OAgBf/MSsEpceQYhvO8xW8dZEx6Ck99PJN1LYoCEYYk6O01EeyOWH6XkcyuqjOOpJMt31hpQ+aEHqf3pCvzVWdA2ccS8n5TuSd4atTnHMxCmNY9YaS/Khjeb8D6KViimf7Lcr14KG/7QVUR/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hUPZ0zRFgs80UzMcN7qBjywaP6421mbmurp+D0+ZTsg=;
 b=mPG4AhkIuEbsLORsbf6kaIG9G3TklaoiyeveblrQB/hi7LvP0lLROS/4upEchSjsUBBHEKPcd4beXyQcquza7IK52uHjEtV7qVHOq4E/w//Kqb3NoCZIIkjGW2AKUl5vflAiLX+g3YDBK3K8bqxDsfy5rVc6KgBjJbvXFE9aHVU/Sods/eMoET+W0WzX6/NzVGEpDj66CHRYghQEBM+zYoka3AK/7JdUiYET5aZGfs6X3Q3SOYC7zYA1J6uiSKWTJtAjHltMrba/G+GwM972jvxqKoho+H1l9OKITiHTqYV/V+ApJHp82iaZtoB/M+DuJ+J/5lq4p9BOQHeAv1RZVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hUPZ0zRFgs80UzMcN7qBjywaP6421mbmurp+D0+ZTsg=;
 b=srvohAmk/fzcmU6fTrgJa5a32SUnW7KbLe7jLDN2xqY2wiqKlSH6TiexRreR/KTbdm9qkAV5P2QXfGQPM1WrJe3EZr3kPAyd39pXWo5ZlZtBL1otfIqfrEtLhpc3gA/k6ElqaVNdoQ+3aJloCwUtXbIEqnG7Em+Cv77GxSSHHXM=
Received: from BN9PR03CA0070.namprd03.prod.outlook.com (2603:10b6:408:fc::15)
 by DS0PR12MB999313.namprd12.prod.outlook.com (2603:10b6:8:42c::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:48 +0000
Received: from BN1PEPF0001854B.namprd05.prod.outlook.com
 (2603:10b6:408:fc:cafe::32) by BN9PR03CA0070.outlook.office365.com
 (2603:10b6:408:fc::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Wed, 2
 Dec 2026 09:50:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF0001854B.mail.protection.outlook.com (10.167.248.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:47 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:46 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:45 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH v3 10/14] drm/amdgpu: Record QUEUE_EXCEPTION WAIT_EVENT
 notifications
Date: Wed, 2 Dec 2026 17:48:58 +0800
Message-ID: <20261202095013.4175988-11-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854B:EE_|DS0PR12MB999313:EE_
X-MS-Office365-Filtering-Correlation-Id: 7671d35a-4a67-4de2-06ba-08df5059bde4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: hkQy6E0utETTOqZ2mQumQNJftsEtVgXnw9DLp7uRC5tvB8KaIVGG7e5tsygSd4n10xE8RfRfq4U8gghutjSDn66oiBImKLbgMV1PDrUNWeCnrRIItuQqSpxj01TYxY1U/mQw3Y9840mi4MVseZ65BBLMjc371msAWCJQOUR9fQHVqNeewY0tsDlyXpAL9rYZn5a9ObrftcfIxlgCyWV+fj9fLgljBRl/IM56GFLzILkQq2JAQUNeGYCn7+bixVhbbFBzwX8XSElEbRzUE7Og2/olnT7oWNIzi1gKkfJ89YJyCgHyqmmAjEEQQvmigSMUUP81Hyt+XSDFFeu36FWAopWEyXLbSYLe4/TVZZkhxOT4E4QDUWNr/BoNW2UfxW4k1z40LxPPLCFMztjaaAIkBYl+TpWDnKISkO4D8/5sBS+RAc6i3Ng1W8ffy+i6nc3heMvRbD7M6KRdoiN6OPjn4J4pMzEhCwFCnss0RbEOt8l2zPTOK//aHuOhFmhaoqaacOPf+gnsfup1fF73vjYCnri+TYV9Q+HUbk9QXypMuGbDZ4ognY3xxRhcVPrifpPcz0oN9mPZjsdvSQEOC4Ov1nEg81XWYqRKVynsHttTB0ozAGWDpc3ko5uTnQz2v3occ/b4ul08KFCEUDrOzjKSJBXJXe2j/lKYX04S1Ts/EOs4TOrBMKcCIpnEJu9mDp7SQW7dMINMeYB9m/rCfEvzFw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WZmdVRmVqIrY60g5iSlys3IYubd4952m/1Y3owXLJxtTWTEKqJDlstBnl3VQo+A4YRpCj7JgLoZrFgLrrm08eLb3YmA49KDvkCAZ1Xx631fNJJj+JB1tRIcM6FrAuraTQ1hM7T1JOT61Noyku9LvkB0WsORjIqgK5xOVNOalA2xAlEDr7lCwEBs7byWDy05yMNbUu2JUxqm1kvSDaU7ZKqak/FeMUmVEaS4Sy+D96V8ULs8ooTjoVQJLEm7mN5RHOlnJcOfi/ZhJrUjrINMiYZX5QA01TvPY5xrh9hsWiuthSL23COk9JDod5VbxuX+JdgkY2+/X8NpJ4dQaCYWsG1qv26mSpsC3oMWpATIOlPFqVQLAIJxXvigX3jsvz79GCz1hGEZyzFF0qpMT5GnDrxRnAfvcka4hyfgWnVo9xheSePQWqzZPrlXjycGvIBzh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:47.7614 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7671d35a-4a67-4de2-06ba-08df5059bde4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001854B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999313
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

Record a QUEUE_EXCEPTION WAIT_EVENT notification along with the
QUEUE_EXCEPTION EVENTFD notification of a user queue.

The record carries the exception code the trap handler put in M0 in
drm_amdgpu_wait_event_queue.status. data0 and data1 are 0.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     |  4 ++++
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.c    | 24 +++++++++++++++++++
 .../gpu/drm/amd/amdgpu/amdgpu_wait_event.h    |  6 +++++
 include/uapi/drm/amdgpu_drm.h                 |  3 +++
 4 files changed, 37 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index bf33c2582cda..c0be9ae8946f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1697,6 +1697,10 @@ bool amdgpu_userq_process_exception_irq(struct amdgpu_device *adev,
 	xa_lock_irqsave(xa, flags);
 	queue = amdgpu_userq_find_by_doorbell_id(adev, pasid, doorbell_id);
 	if (queue && !queue->events_closed) {
+		amdgpu_wait_event_add_queue_status(
+			amdgpu_userq_wait_event_mgr(queue->userq_mgr),
+			DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION, queue,
+			exception);
 		amdgpu_eventfd_signal(amdgpu_userq_eventfd_mgr(queue->userq_mgr),
 				      DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION,
 				      queue);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
index 3ae131ce6b8c..8f86b58684dc 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.c
@@ -73,6 +73,7 @@ static bool amdgpu_wait_event_valid_type(u32 event_type)
 	case DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET:
 	case DRM_AMDGPU_EVENT_TYPE_MEMORY_EXCEPTION:
 	case DRM_AMDGPU_EVENT_TYPE_GPU_RESET:
+	case DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION:
 		return true;
 	default:
 		return false;
@@ -95,6 +96,7 @@ amdgpu_wait_event_set_queue_id(struct amdgpu_wait_event_record *rec,
 
 	switch (rec->data.event_type) {
 	case DRM_AMDGPU_EVENT_TYPE_USERQ_EOP:
+	case DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION:
 		rec->data.u.queue.queue_id = queue_id;
 		break;
 	case DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET:
@@ -341,6 +343,28 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 	amdgpu_wait_event_add_record(mgr, event_type, queue, NULL);
 }
 
+/**
+ * amdgpu_wait_event_add_queue_status - record a queue event with a status
+ * @mgr: per-file WAIT_EVENT manager
+ * @event_type: queue-scoped event type which returns struct
+ *		drm_amdgpu_wait_event_queue
+ * @queue: queue which generated the event
+ * @status: value returned in &drm_amdgpu_wait_event_queue.status
+ *
+ * Can be called from interrupt context.
+ */
+void amdgpu_wait_event_add_queue_status(struct amdgpu_wait_event_mgr *mgr,
+					u32 event_type,
+					struct amdgpu_usermode_queue *queue,
+					u32 status)
+{
+	struct drm_amdgpu_wait_event_data meta = {
+		.u.queue.status = status,
+	};
+
+	amdgpu_wait_event_add_record(mgr, event_type, queue, &meta);
+}
+
 /**
  * amdgpu_wait_event_add_memory_exception - record a GPU page fault
  * @mgr: WAIT_EVENT manager of the DRM file which owns the faulting VM
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
index 75cf1c616a06..89f5dfa479ce 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_wait_event.h
@@ -79,6 +79,11 @@ void amdgpu_wait_event_add(struct amdgpu_wait_event_mgr *mgr,
 void amdgpu_wait_event_add_memory_exception(struct amdgpu_wait_event_mgr *mgr,
 					    u64 va, u32 fault_status);
 
+void amdgpu_wait_event_add_queue_status(struct amdgpu_wait_event_mgr *mgr,
+					u32 event_type,
+					struct amdgpu_usermode_queue *queue,
+					u32 status);
+
 int amdgpu_wait_event_drm_ioctl(struct drm_device *dev, void *data,
 				struct drm_file *file_priv);
 
@@ -94,6 +99,7 @@ static inline bool amdgpu_wait_event_type_is_queue_scoped(u32 event_type)
 	switch (event_type) {
 	case DRM_AMDGPU_EVENT_TYPE_USERQ_EOP:
 	case DRM_AMDGPU_EVENT_TYPE_QUEUE_RESET:
+	case DRM_AMDGPU_EVENT_TYPE_QUEUE_EXCEPTION:
 		return true;
 	default:
 		return false;
diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
index 37e1787f99c9..658683212b39 100644
--- a/include/uapi/drm/amdgpu_drm.h
+++ b/include/uapi/drm/amdgpu_drm.h
@@ -274,6 +274,9 @@ struct drm_amdgpu_eventfd {
  * @status: event-specific status or error code
  * @data0: event-specific payload
  * @data1: event-specific payload
+ *
+ * For QUEUE_EXCEPTION, @status is the exception code the trap handler of the
+ * wave reported in bits [23:10] of M0, @data0 and @data1 are 0.
  */
 struct drm_amdgpu_wait_event_queue {
 	__u32 queue_id;
-- 
2.50.1

