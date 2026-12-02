Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AAF606A335
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 18:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YB0HOBgZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E811210E0A1;
	Wed,  2 Dec 2026 18:34:15 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011053.outbound.protection.outlook.com
 [40.93.194.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6F3610E607
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 18:34:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFT8wKHJifUITTHEFdF6h7dE0E6/LNZK8yr0hoi4kwy8ttrD4vyJ0hkbGZ+/jQnjhcOHp5CI9sbmisSy/9H8u1jSddTrb+rMxYqK9bCKkNMEF2/7JFHB4HBefuW07OMxvnIvUpItnteqhXVmG/EgOw4fho1es4/Q4pwt2ZcIcr2Paf/jnWHHZMhip8dPr/03BpvrZEoeAn7XPFvVFOUtCPzJX5bDcHYe/kdlzLsT6X2MI7+JEhYDeNECtL3CBMC7+13HeckD6sVCcFVq3dkT6RsAimf95m/vuIX3g983I2Y1uqwnxyEu4eLzHm7qMqWrrcVI/8NKLzgprcGrcEbdjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9G54gQifV0mWymu1nXs2GQh6Nmt3BWkt7oNi7yjj8Bs=;
 b=FA7LD3atrxAco+Woa1a9axzH9e4ObiHZJYfOson057iePpyziwsjpYMryrBjWISLNpFRLh5/Jv6xWpK33w95WYvGFlyxCWNBl/AAsNfwsLgXSqMF1CLZzOMMbbBKJIslCTdQAChKb0xLwGmxA94uIfYcmfYbIqqfxGtLloe/OVv9SiaH+5ZoLCk+U9pEQ4nSN0iV1fxfefiw9sfhevJOkH3PcsKURYoRXsmiNCTuwyITT22IiQq8mJ8CHO2VZE9rrXrUakUNetZ5vGTKzaJnDw+kE/Zkrv6b6WtnUxLaR/D3XUSgQT1kAQw/6SNurbKeve++8sL57Sl8XORqBjChbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9G54gQifV0mWymu1nXs2GQh6Nmt3BWkt7oNi7yjj8Bs=;
 b=YB0HOBgZ0srnRpINxrydVHPxUh4VyJsa7RKpKu4zePP0FfOfQbYB9cAkNMESCjwJwrm1uumbV+qbuyvXGuyiIAZ0Qq/JGl6jG/GqVnmXFJzsknoNrfuKTw8JMrMKpQz51Z3rv2d2BsWPjG/52OUId+UsZFp9W9ZXDhv6HhBoeTw=
Received: from BN9PR03CA0087.namprd03.prod.outlook.com (2603:10b6:408:fc::32)
 by IA1PR12MB8468.namprd12.prod.outlook.com (2603:10b6:208:445::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:33:54 +0000
Received: from BN2PEPF0000A994.namprd04.prod.outlook.com
 (2603:10b6:408:fc:cafe::27) by BN9PR03CA0087.outlook.office365.com
 (2603:10b6:408:fc::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Wed, 2
 Dec 2026 18:33:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN2PEPF0000A994.mail.protection.outlook.com (10.167.248.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 18:33:53 +0000
Received: from eric-hp-elitebook-845-g7.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:33:51 -0600
From: Eric Huang <jinhuieric.huang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Harish.Kasiviswanathan@amd.com>, Eric Huang <jinhuieric.huang@amd.com>
Subject: [PATCH v2] drm/amdkfd: load-balance SDMA_BY_ENG_ID queue allocation
 across engines
Date: Wed, 2 Dec 2026 13:33:09 -0500
Message-ID: <20261202183309.49983-1-jinhuieric.huang@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261102154823.20736-1-jinhuieric.huang@amd.com>
References: <20261102154823.20736-1-jinhuieric.huang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A994:EE_|IA1PR12MB8468:EE_
X-MS-Office365-Filtering-Correlation-Id: 895e4b5a-7584-45f8-70ac-08df50a2d174
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: pV6/GxrPQpWaH/pvsTAn76Wb9Ebj9YF8Ha9l0On0ZN8dP3WSjk2HDczsT/+2W+7amu6afH9pAAAHwK/Gk7AJmvBZ+5j/BuC2qiwkySmZzsQwCyQW64q8n01xfrQ9M/ISPd49YQVdxBFXAgJ+S8FpyIF8XBZQAUsOLg5ZYssihejMvX3LObcMDA87HqTPaJrNEB5MsgVJajWZRzAHygrQN5g0RvMisbEle2kFWUfzIhRr/OoEogMEnp8kzBUrac0dS9wPkYjGeeihVpEFGzmDYxc2sRpkvjxjPElrOPSFs6VzXDLN0QsyMRE68oXm8aziuDHZxLyLwz0JFi5UIbOCni530x8s6jlrniphMJGV/jxwfINRkxXJ/c6ar4p6orPJWSXOSSfXm/qOb/SwLHDY0CuXUCcGnZjagq6Sk/CXqXdrkf4kMRUeIzzex1cwHtRR6komReRqxloaD3PHVlgtxOYkdkhi/MdDo52+hD+3QlmcrPjva6WXjTKtPVM6IWjXS9jhJ7KBYq5qlb5NVQGBu/D6EAUGeXZ7m2dQWDQ3Fo0EbTMqJ5tfaOEsi3pEXUEa3vUCCi7RmQClbGoPuc12H6Ax6P6Hkplwp4Hq5i26X8yuBBs/gbrYwq7fFb2/iHWutNlFROPOFH0vz22keFICNQv8tmZK+XO0uJOxVaAn6ECCbQg5CRJe7f0ab/1CcgOYD2mhdQJY5uxoUJEcdr2T6A==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bj2BNBMwV2+e5VhUKTbPO944HzRob0kMkJrQWAt4ZGRBADQbx5WkcnFzgJBa8tc5pwHsfdhQA+akZ9/UF5u9VkztyS8gMEe+Iqe4v6eHDc8mv8lPFH3W7zQHi95uzABl3tYS/hxHELIx0M+KZ75QLSrDCgY9ZG6GB2kuRcsI1CyhVQczOy+MUkPV+bWInXmCneeWn9tCIR76TJPAXBkbm7ZQJWb7IWbJULR7KIp5CVHgUV0771tqRNNJBuRqgYeD0CuVVZtkAs4+QYbcn8iFFJeVGU5S6Z2IDIRxBZjF+h05NDLSlrCUEPa85gg5kR4c2BruQyc6UNblWBh51x7yQ0tnysZqIJhJDIOKQFyuOpXNAVD8tzD/1JzO0NClGhiVbGEc39YKq6SX+YliBcp8XD5rlc2+GYElljN6Xk7q4sbe+934OKE9r9Y2f9dBJE59
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:33:53.8457 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 895e4b5a-7584-45f8-70ac-08df50a2d174
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A994.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8468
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

ROCr picks a P2P SDMA engine independently per process, so many
processes sharing a GPU can converge on the same engine while sibling
engines idle. Use the existing per-engine sdma_bitmap/xgmi_sdma_bitmap
occupancy, already tracked across all processes, to redirect queue
creation to a less contended sibling engine when the requested one is
shared with another process or full. Prefers (in order): a fully idle
sibling, a sibling used only by this process, the requested engine if
it still has room, then any sibling with room.

No uAPI change: KFD never reports the allocated sdma_engine_id back to
userspace, so this redirect is fully transparent to existing callers.

v2: consider reserved sdma queues per engine (Harish)

Signed-off-by: Eric Huang <jinhuieric.huang@amd.com>
---
 .../drm/amd/amdkfd/kfd_device_queue_manager.c | 154 +++++++++++++++++-
 1 file changed, 147 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index 58c7da5997529..71c3918bb926a 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -72,7 +72,8 @@ static inline void deallocate_hqd(struct device_queue_manager *dqm,
 				struct queue *q);
 static int allocate_hqd(struct device_queue_manager *dqm, struct queue *q);
 static int allocate_sdma_queue(struct device_queue_manager *dqm,
-				struct queue *q, const uint32_t *restore_sdma_id);
+				struct queue *q, struct qcm_process_device *qpd,
+				const uint32_t *restore_sdma_id);
 
 static int reset_queues_on_hws_hang(struct device_queue_manager *dqm, bool is_sdma);
 static struct queue *find_queue_by_doorbell_offset(struct device_queue_manager *dqm,
@@ -804,7 +805,7 @@ static int create_queue_nocpsch(struct device_queue_manager *dqm,
 			q->pipe, q->queue);
 	} else if (q->properties.type == KFD_QUEUE_TYPE_SDMA ||
 		q->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI) {
-		retval = allocate_sdma_queue(dqm, q, qd ? &qd->sdma_id : NULL);
+		retval = allocate_sdma_queue(dqm, q, qpd, qd ? &qd->sdma_id : NULL);
 		if (retval)
 			goto deallocate_vmid;
 		dqm->asic_ops.init_sdma_vm(dqm, q, qpd);
@@ -1954,8 +1955,131 @@ static int stop_nocpsch(struct device_queue_manager *dqm)
 	return 0;
 }
 
+/*
+ * Count how many of one physical SDMA engine's queue slots are already
+ * claimed by a queue, by any process sharing this device. Per-engine slots
+ * are interleaved in the bitmap with a stride of num_engines, i.e. engine
+ * "engine" owns bits {engine, engine + num_engines, engine + 2*num_engines, ...}.
+ */
+static uint32_t sdma_engine_busy_slots(unsigned long *bitmap, uint32_t num_engines,
+					uint32_t num_queues, uint32_t engine)
+{
+	uint32_t slot, busy = 0;
+
+	for (slot = engine; slot < num_queues; slot += num_engines)
+		if (!test_bit(slot, bitmap))
+			busy++;
+
+	return busy;
+}
+
+/*
+ * Count how many of this engine's busy slots (per sdma_engine_busy_slots())
+ * are already owned by the calling process itself, by walking its own
+ * (typically short) queue list rather than every queue on the device.
+ */
+static uint32_t sdma_engine_own_slots(struct qcm_process_device *qpd, uint32_t num_engines,
+				       bool is_xgmi, uint32_t engine)
+{
+	struct queue *cur;
+	uint32_t count = 0;
+
+	list_for_each_entry(cur, &qpd->queues_list, list) {
+		bool cur_is_xgmi = cur->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI;
+
+		if (cur->properties.type != KFD_QUEUE_TYPE_SDMA &&
+		    cur->properties.type != KFD_QUEUE_TYPE_SDMA_XGMI)
+			continue;
+		if (cur_is_xgmi != is_xgmi)
+			continue;
+		if ((cur->sdma_id % num_engines) == engine)
+			count++;
+	}
+
+	return count;
+}
+
+/*
+ * KFD_QUEUE_TYPE_SDMA_BY_ENG_ID callers (ROCr in particular) always ask for
+ * one concrete engine id, picked with no visibility into what other
+ * processes sharing this GPU have already claimed. When several independent
+ * processes make the same locally-reasonable choice -- e.g. each one's
+ * round-robin or recommended-engine logic lands on "the first XGMI peer I
+ * ever talked to" -- they collide on one physical SDMA engine while sibling
+ * engines sit completely idle, splitting that one engine's bandwidth across
+ * every colliding process instead of spreading the traffic out.
+ *
+ * dqm->sdma_bitmap / xgmi_sdma_bitmap already record per-engine slot
+ * occupancy across every process on this device. Reuse that existing,
+ * cross-process-shared state with redirecting preferred oder: requested
+ * engine not foreign-shared and still has room, a fully idle sibling,
+ * a sibling used only by this process, the requested engine if it still
+ * has room, then any sibling with room.
+ */
+static uint32_t pick_sdma_engine(struct qcm_process_device *qpd, unsigned long *bitmap,
+				  uint32_t num_engines, uint32_t num_queues, uint32_t reserved,
+				  bool is_xgmi, uint32_t requested_engine)
+{
+	uint32_t eng, user_busy, own, user_slots = num_queues / num_engines - reserved;
+	bool requested_has_room;
+	int fallback_own_eng = -1, fallback_any_eng = -1;
+
+	/*
+	 * Reserved slots are permanently cleared in the bitmap but belong to
+	 * no process, so exclude them before the idle and owner checks.
+	 */
+	user_busy = sdma_engine_busy_slots(bitmap, num_engines, num_queues,
+					   requested_engine) - reserved;
+	if (user_busy == 0)
+		return requested_engine;
+
+	requested_has_room = user_busy < user_slots;
+	own = sdma_engine_own_slots(qpd, num_engines, is_xgmi, requested_engine);
+	if (own == user_busy && requested_has_room)
+		return requested_engine;
+
+	/*
+	 * Single pass over sibling engines: return an idle one immediately.
+	 * Otherwise remember the first sibling with room, split into a
+	 * same-process-only candidate and a general one, so a fallback that
+	 * is merely shared with ourselves outranks one shared with another
+	 * process.
+	 */
+	for (eng = 0; eng < num_engines; eng++) {
+		uint32_t eng_busy, eng_own;
+
+		if (eng == requested_engine)
+			continue;
+
+		eng_busy = sdma_engine_busy_slots(bitmap, num_engines, num_queues, eng) -
+			   reserved;
+		if (eng_busy == 0)
+			return eng;
+		if (eng_busy >= user_slots)
+			continue;
+
+		if (fallback_any_eng < 0)
+			fallback_any_eng = eng;
+
+		if (fallback_own_eng < 0) {
+			eng_own = sdma_engine_own_slots(qpd, num_engines, is_xgmi, eng);
+			if (eng_own == eng_busy)
+				fallback_own_eng = eng;
+		}
+	}
+
+	if (fallback_own_eng >= 0)
+		return (uint32_t)fallback_own_eng;
+
+	if (requested_has_room)
+		return requested_engine;
+
+	return fallback_any_eng >= 0 ? (uint32_t)fallback_any_eng : requested_engine;
+}
+
 static int allocate_sdma_queue(struct device_queue_manager *dqm,
-				struct queue *q, const uint32_t *restore_sdma_id)
+				struct queue *q, struct qcm_process_device *qpd,
+				const uint32_t *restore_sdma_id)
 {
 	struct device *dev = dqm->dev->adev->dev;
 	int bit;
@@ -2026,7 +2150,9 @@ static int allocate_sdma_queue(struct device_queue_manager *dqm,
 			kfd_get_num_xgmi_sdma_engines(dqm->dev);
 	} else if (q->properties.type == KFD_QUEUE_TYPE_SDMA_BY_ENG_ID) {
 		int i, num_queues, num_engines, eng_offset = 0, start_engine;
+		uint32_t requested_engine;
 		bool free_bit_found = false, is_xgmi = false;
+		unsigned long *engine_bitmap;
 
 		if (q->properties.sdma_engine_id < kfd_get_num_sdma_engines(dqm->dev)) {
 			num_queues = get_num_sdma_queues(dqm);
@@ -2039,16 +2165,30 @@ static int allocate_sdma_queue(struct device_queue_manager *dqm,
 			q->properties.type = KFD_QUEUE_TYPE_SDMA_XGMI;
 			is_xgmi = true;
 		}
+		engine_bitmap = is_xgmi ? dqm->xgmi_sdma_bitmap : dqm->sdma_bitmap;
+
+		/*
+		 * Treat the caller's engine id as a preference, not a mandate:
+		 * redirect onto an idle sibling engine if the requested one is
+		 * already shared by another queue. See pick_sdma_engine().
+		 */
+		requested_engine = q->properties.sdma_engine_id - eng_offset;
+		start_engine = pick_sdma_engine(qpd, engine_bitmap, num_engines, num_queues,
+						dqm->dev->kfd->device_info.num_reserved_sdma_queues_per_engine,
+						is_xgmi, requested_engine);
+		if (start_engine != requested_engine)
+			pr_debug("SDMA engine %u busy, redirecting queue to idle engine %u\n",
+				 requested_engine + eng_offset, start_engine + eng_offset);
 
 		/* Scan available bit based on target engine ID. */
-		start_engine = q->properties.sdma_engine_id - eng_offset;
 		for (i = start_engine; i < num_queues; i += num_engines) {
 
-			if (!test_bit(i, is_xgmi ? dqm->xgmi_sdma_bitmap : dqm->sdma_bitmap))
+			if (!test_bit(i, engine_bitmap))
 				continue;
 
-			clear_bit(i, is_xgmi ? dqm->xgmi_sdma_bitmap : dqm->sdma_bitmap);
+			clear_bit(i, engine_bitmap);
 			q->sdma_id = i;
+			q->properties.sdma_engine_id = start_engine + eng_offset;
 			q->properties.sdma_queue_id = q->sdma_id / num_engines;
 			free_bit_found = true;
 			break;
@@ -2423,7 +2563,7 @@ static int create_queue_cpsch(struct device_queue_manager *dqm, struct queue *q,
 		q->properties.type == KFD_QUEUE_TYPE_SDMA_XGMI ||
 		q->properties.type == KFD_QUEUE_TYPE_SDMA_BY_ENG_ID) {
 		dqm_lock(dqm);
-		retval = allocate_sdma_queue(dqm, q, qd ? &qd->sdma_id : NULL);
+		retval = allocate_sdma_queue(dqm, q, qpd, qd ? &qd->sdma_id : NULL);
 		dqm_unlock(dqm);
 		if (retval)
 			goto out;
-- 
2.43.0

