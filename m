Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D88606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 24 Dec 2026 06:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tyml6x6B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9600E10F2EB;
	Thu, 24 Dec 2026 06:19:53 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013039.outbound.protection.outlook.com
 [40.93.196.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29A9310F2EB
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 06:19:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ue99v1wCJ7wMSCisRF1mMpmFzH02sZ+igt+FQhgQMpiBLyj7mvUE5ec7a9L8RUM0pf/eWGKPmaUwZ/qwzfUOS2zI6fgnxsKzVI1hNOKW4OFKJWcxP/HXioqOjt/n4f06k4GSX/kmwXol3ToVU42So6tSM4aUobkAYmvAPuj6KPPg7HK6ye2n4gaDYv8PnLo9PLoh4JicjPLKIiM33Xx/op4C/kxw+4EJimTWm5oA1MXrNWETCi/EniSGpqD+0C1ALABk1LJboT4oB+YNI0oX/Z/xzJWsPNMvcINSn2IeWGNiJP3uZ+JKXj3j93GYe6Lx0UWv3E1TcU55kmYEEScbVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SJsrZzRSlDXXxs6HtLgwz9Maf3Lxo21MCy1ppC1Ywz4=;
 b=tdw+VpJpAgtSvgjYU6EsSyiyiyAj7w9rGNTXbcYYnqaOPTb22ySCYL/WBR1ggH5iQeKrJNHMZPCg/7PvSCiG9kjcaSiUlVBpL0MLeMZVDB/HGck5ZqckUgBXSMkFwQirO/8F4y5JydBRrKzWDW/11mug5918sBfkoAu0bmQetP/rCCMkn63Gl0pixYB9GkymmSfwpuPOg0Pdzy7ZKfIzuBKQxL6+A5NB+PuL8rvdl0okvKUUXW9vQvBvTGjLimAQ5pIBnl4PCovmRgm47uLNwd4FOeMkRyVEaWTVId0pbiNjGvkDICb5yFrF3a67FlOKTk5MikK1ZiDAzc0gvpwa5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SJsrZzRSlDXXxs6HtLgwz9Maf3Lxo21MCy1ppC1Ywz4=;
 b=tyml6x6BAn/oS2SL182gz4d4JgU/970RfdBTeMIDFugOamgsImcN6D3hEFjVgE2nzEZpW4ipeQbdzeTS3lEKbPUknSc1wRB2+UePMbdTPe+aO0UdAueLPd36vVrd7ZY5r1mj7PshTmAwj11z79UyCbsoMVyWZVA72TP5NSBorEQ=
Received: from DM6PR07CA0081.namprd07.prod.outlook.com (2603:10b6:5:337::14)
 by DS0PR12MB8786.namprd12.prod.outlook.com (2603:10b6:8:149::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 06:19:43 +0000
Received: from DS2PEPF00006E20.namprd05.prod.outlook.com
 (2603:10b6:5:337:cafe::aa) by DM6PR07CA0081.outlook.office365.com
 (2603:10b6:5:337::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 06:19:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF00006E20.mail.protection.outlook.com (10.167.23.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 06:19:43 +0000
Received: from prike-code-pc.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 00:19:40 -0600
From: Prike Liang <Prike.Liang@amd.com>
To: <amd-gfx@lists.freedesktop.org>, <Alexander.Deucher@amd.com>,
 <Christian.Koenig@amd.com>, <Shaoyun.Liu@amd.com>, <michael.chen@amd.com>
CC: <Sunil.Khatri@amd.com>, <Jesse.Zhang@amd.com>, Prike Liang
 <Prike.Liang@amd.com>
Subject: [PATCH] drm/amdgpu: Factor out the wait for fence ring space
Date: Thu, 24 Dec 2026 14:19:31 +0800
Message-ID: <20261224061931.1799853-1-Prike.Liang@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E20:EE_|DS0PR12MB8786:EE_
X-MS-Office365-Filtering-Correlation-Id: 0bf565fd-c5f6-46ec-a5be-08df6185e687
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|36860700016|376014|23010399003|1800799024|82310400026|10067099003|6133799003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|11063799006|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info: YBvH8WMCnXXrWGDaAqCnBNnTH3h49bSmO4/KY9/erScNAAMa8kmEb26yGWSe446Dh0P4dtcT7hGeg9BmRAA9RCWX1naKahuOrDXAH6y6EPL/A0IiSz7D1HdNLdwe2rJVPct8xTMEGLuTYBlmrlE6vosphp24sHw7Wmu7V/4yH0PXVSTTX6Wrh4i7jHu7EWjv0D6WbFA1e35ucYFOa1LxeIb37nE48hQ783Z+zjrsmvi5R22Y3FWVE5fFAZ9XzB2pwuOXexUojEILuE/+YbTUopwnaKfj5o7lgNLcqDCMPmhrotf0Nnm8hpxic+l0c4rNfVDO57baoK4N3BygfN/y9BIDgsXI9Nvzk587kmhie2426D4XZIlbh7nrRfUnrDSzjLDJTGde9i65MQXfXhsGDoGw1J5ERB1sLefnrEpBAPertmGJFPPRidiBRXDAwTfYlBARbWG2s5CVgZQKLQdty0uNVFSdfFtX9EGLT3ph6eN1BD3oMo2QgUF7thuJWSEPKa+KP9MDNsWW/EekPYCpnc47sQ3lhs1nPzCUnk4v2xHapIiU0tnn/SY7P0SjoHXdE46WqNLu5eKe/fhUT0msB8LDmOtmbopXoePo3UbWt0UgHDl+S5c7q50nu0oogTphkLW7UzIwduAHpjMq8rYEOZr0Dq8cXjXYg8Vfa10l/vOw2bt94MvoLVyc0D68GCBzUTBHS12M0Iq5EtbTufaKEA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(6133799003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1P/8LF5qxVenlC3BYg+HhPHfE6U4Ic/JD+7MZniVYv0u6GObNM2RK21E08lD12KsR/e7P4vIIIWzFqzD6gLTZl+osowlaXTQBxvu2fXrEPUD4TxA1ZgwhYrIzLM4Fa2GiQLvWSubU80FrYxTuOecjFUYNNmVBBoXDklINikXq9VFNgZsi9gh0vuQ87KaEjaa7CKoP+OPDevYi2V1GzJIkX7TniHSysPsvgQzkWCEn8h7qPbhP5emo7Mn/sV4IR1031Au44BLX6RmCU+d+tDef1CwsyAJScJsUvfYfji1PuUE2SDI2Bv4mHd5Gx5TVVRk3011ueaJd5Z0gm4H/uaa40fOY5ietlV7O9OGu3kfrhNi/2ku3Hs+ewS4mu2anyHU5Nz74xc0m5jWkF0Mqyyp/cF+DpZvAKqvxVKBS+CvwVgkofYIGd1SHSsrYMQ8lUcU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 06:19:43.5283 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bf565fd-c5f6-46ec-a5be-08df6185e687
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E20.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8786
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fence emission and MES submission both subtract num_fences_mask from
the new sequence number to limit the number of outstanding submissions.

Move this calculation into amdgpu_fence_wait_for_space() so callers
can distinguish waiting for space from waiting for completion of the
current submission. No functional change intended.

Signed-off-by: Prike Liang <Prike.Liang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c | 24 ++++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h  |  2 ++
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c    |  4 +---
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c    |  4 +---
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c    |  4 +---
 drivers/gpu/drm/amd/amdgpu/mes_v13_0.c    |  4 +---
 6 files changed, 27 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
index faeaa65355ea..5f502ac65329 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c
@@ -166,9 +166,7 @@ int amdgpu_fence_emit_polling(struct amdgpu_ring *ring, uint32_t *s,
 		return -EINVAL;
 
 	seq = ++ring->fence_drv.sync_seq;
-	r = amdgpu_fence_wait_polling(ring,
-				      seq - ring->fence_drv.num_fences_mask,
-				      timeout);
+	r = amdgpu_fence_wait_for_space(ring, seq, timeout);
 	if (r < 1)
 		return -ETIMEDOUT;
 
@@ -318,6 +316,26 @@ signed long amdgpu_fence_wait_polling(struct amdgpu_ring *ring,
 	}
 	return timeout > 0 ? timeout : 0;
 }
+
+/**
+ * amdgpu_fence_wait_for_space - poll for space in the fence ring
+ * @ring: ring to submit to
+ * @seq: sequence number of the new submission
+ * @timeout: polling timeout in microseconds
+ *
+ * Keep one slot free so a full ring cannot be mistaken for an empty one.
+ * This allows at most num_fences_mask outstanding submissions.
+ *
+ * Return: Remaining time in microseconds, or zero on timeout.
+ */
+signed long amdgpu_fence_wait_for_space(struct amdgpu_ring *ring, u32 seq,
+					signed long timeout)
+{
+	u32 max_pending = ring->fence_drv.num_fences_mask;
+
+	return amdgpu_fence_wait_polling(ring, seq - max_pending, timeout);
+}
+
 /**
  * amdgpu_fence_count_emitted - get the count of emitted fences
  *
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index e29eb3f65d4c..2271dc0f91da 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -179,6 +179,8 @@ int amdgpu_fence_wait_empty(struct amdgpu_ring *ring);
 signed long amdgpu_fence_wait_polling(struct amdgpu_ring *ring,
 				      uint32_t wait_seq,
 				      signed long timeout);
+signed long amdgpu_fence_wait_for_space(struct amdgpu_ring *ring, u32 seq,
+					signed long timeout);
 unsigned amdgpu_fence_count_emitted(struct amdgpu_ring *ring);
 
 void amdgpu_fence_driver_isr_toggle(struct amdgpu_device *adev, bool stop);
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
index 7d8a56859fce..6cca720f21c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v11_0.c
@@ -223,9 +223,7 @@ static int mes_v11_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 		goto error_unlock_free;
 
 	seq = ++ring->fence_drv.sync_seq;
-	r = amdgpu_fence_wait_polling(ring,
-				      seq - ring->fence_drv.num_fences_mask,
-				      timeout);
+	r = amdgpu_fence_wait_for_space(ring, seq, timeout);
 	if (r < 1) {
 		r = -ETIMEDOUT;
 		goto error_undo;
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 988e05823d2d..21504cc82ecd 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -192,9 +192,7 @@ static int mes_v12_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 		goto error_unlock_free;
 
 	seq = ++ring->fence_drv.sync_seq;
-	r = amdgpu_fence_wait_polling(ring,
-				      seq - ring->fence_drv.num_fences_mask,
-				      timeout);
+	r = amdgpu_fence_wait_for_space(ring, seq, timeout);
 	if (r < 1) {
 		r = -ETIMEDOUT;
 		goto error_undo;
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index a64dc96a01c8..3209e3d7607f 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -211,9 +211,7 @@ static int mes_v12_1_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 		goto error_unlock_free;
 
 	seq = ++ring->fence_drv.sync_seq;
-	r = amdgpu_fence_wait_polling(ring,
-				      seq - ring->fence_drv.num_fences_mask,
-				      timeout);
+	r = amdgpu_fence_wait_for_space(ring, seq, timeout);
 	if (r < 1)
 		goto error_undo;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
index 680618b32d70..267670fafe00 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v13_0.c
@@ -182,9 +182,7 @@ static int mes_v13_0_submit_pkt_and_poll_completion(struct amdgpu_mes *mes,
 		goto error_unlock_free;
 
 	seq = ++ring->fence_drv.sync_seq;
-	r = amdgpu_fence_wait_polling(ring,
-				      seq - ring->fence_drv.num_fences_mask,
-				      timeout);
+	r = amdgpu_fence_wait_for_space(ring, seq, timeout);
 	if (r < 1)
 		goto error_undo;
 
-- 
2.34.1

