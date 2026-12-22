Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4E4606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3VoJrrfc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E9E110E9F6;
	Tue, 22 Dec 2026 09:06:53 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB61910E327
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:06:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M4uTQS67rATfzY+MA+AVlxfGQbHA2dRSPVxhJ752X/1qB6geWZagD6oYOjq4z+P+CORg6BP3NjMqVO7cZPhlK8mCYqHeghI2wmk9PlyGxKpENjYC41lLkpYijI2U+egCCMEXbe/7EXgYMvoCd0knUYPTLZo1rMNbVGjyN7kQ5LLPWIekibz4yF50UtP1TJAJ0FUDM1E+oYM5zJFFLPW/DUXjyyyQ0KvcEMPAsOacdcDNevfSMuixfYd9587jupOKTcr2OxfNxH+9CNlO2dJxoohvW5My4gAqVP9zyOCoaXGs3K1QzZ6RIaWEBwnEddAV/T8DIafy8w38mW04x4a3iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sRtDSrHawGAA+AVCQe9WKiVVC3WEu4UwryHzcrAbY1M=;
 b=dTU/9gKdbjYLmU3jp9UcWfeWIe3k5ioFq+KT+Lb0HcfHxLej6qCpGM7gem9s3klxk3BI182CwlPFOa4XOg2Zw0yZITfIo7EIbt3brrYNZzOYdZmVzExCru+rF95hi/LgNO+mxi4Fi6OVsgKZtT8Y3zS1q6MkiRo/PxzNjfa2msWzsdvgx1DhWsbW5sMJNz4elgFJqdjw8uwS+EB2aUBPZIuZdy42VoUmSQXz85rH2OHvmTqmRezVD+9iabETeSQYQGl2dqNe4le3YpZ9uSio0RjeDVJzEXubfdkmYr3cUmFGELzz/OxNZMgZ8tmwj5vbEmZc4WJVxqBmH6FSbp6kTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sRtDSrHawGAA+AVCQe9WKiVVC3WEu4UwryHzcrAbY1M=;
 b=3VoJrrfcWv1eB0/cHxCt4sehRZJmUHkzHevrHeJVJHuWYMII6cnzFmb/CrsYheTRYT9PN7sE6cleRyee+JYBLwcb8JS3NhJqi4UnyKSf4JCz+un9+k011vv7wC2Rxr7FbHWeO9/tvWhtQM9qU2WxWyEtZWA7ExHwmqe1H/7XVGc=
Received: from MN2PR22CA0030.namprd22.prod.outlook.com (2603:10b6:208:238::35)
 by MW4PR12MB5667.namprd12.prod.outlook.com (2603:10b6:303:18a::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:06:42 +0000
Received: from BN3PEPF00022BC1.namprd04.prod.outlook.com
 (2603:10b6:208:238:cafe::91) by MN2PR22CA0030.outlook.office365.com
 (2603:10b6:208:238::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:06:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BC1.mail.protection.outlook.com (10.167.248.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:06:41 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:40 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:39 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 03/11] drm/amdgpu: add an engine scope to the IP block soft
 reset
Date: Tue, 22 Dec 2026 17:05:31 +0800
Message-ID: <20261222090629.653594-3-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC1:EE_|MW4PR12MB5667:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b09dc83-6eef-4ba2-a7f7-08df600ae4a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|82310400026|36860700016|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261026121527099003|261022115727099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: fzC/2Z5DJwyI1Cf2Z5QcdQvPKZrJx/jAXf1lEjBQgLWQRhdF4QjsRaGPoWXE1ukJ/9KBeBhjyYYE88hX9IlXKU59TaxXuYzoiLCeHZMNaflZJ9H4HmbvU3+7oHYYCOC2Ir8fYGdxcCmlR61RbbCmwEcAnVDVYxAUxyAGxsX6zwS6iglsZEwqH782c7ivjBKrWWv4B3YbQFb+TxHv91duaCw0edioAe/GcLZfJtqZXxeBd1EGbnTtQQwI18DXBkGFW4wK5XpCfXlPwo9MO9unA/XGjUk7gYz7mXcWAOtpN1eWUmKG/f8ZJ297PoiWwEV7Hz40ufR+wYnKMk120BPH4WR8uD7ShbCWQND5XGDO1ulgiKKJA3j18627lcrq4oSS+sJMobysUot14I9BNyNMgLUQOhcXD2rHvzA8VmonoznOmDiIALlHCpZsn+fApG44JaxXhlqD5qFQPyriOAWXQ8yygof+iK6uwM2e3xxhDuVzRLt1sqxx0hZw5fKoOT8s6XMtpHgzaYnZGyRqUr8onuY2qTbtW3CurV18PnKez4Vd4WIsw5k5fnxMYOeQ2X2BnbP7+hb6nFiYLlmEFY4qNzdqX+ZtcKfP41nglm8lWpGzf5vhQjVeG6qkhlDPZiDp8VpoyoMppEyeHH5xBc20x68la8LjFhuychL586whtQKssQ7WSqhsP7yNUJflxqwoWRSInmMWLl+VLM2wzoX4Fg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(82310400026)(36860700016)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022115727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6xERa/sfe4JOTixoyK1FvwBG0/14XY/hqThNq4KiOxt1Hg5/77fMQ+aaCOBSLHmrq9XXgBaxrFaKHC9IvJnbd3g0C48ffKao84ry6eXE7KkOw0a4B3hEv1fO46dfqI8kGngplKDAW/uU4B3FZ6dS7zqpGfySCUUaPptDoueLtegr5tvOo0WxlzzIXWmxxdWExk5CwQjTpADRA4oOxX1jt/GJtBDRxF4bd+viNa8FdFx05wvcFf4PMpFJq3+o0BPWqhi/9hqfdwfNTjBRRndClpLXjnE6sMnbfUwctVXGfwFhTWgmPaMZK10hCqEcimzoADa7iy6hpHEo5ZxboazqRKX9AVavjE0bcBceqFCwKeOjC2tyB8nnZ+XHf0NqrjxO9WL6K0b7SJTqvGCRMOprCEy6j7Mq5rpHk+raAXN6Bt4k7SJ82nc7NacSMW6wkOOU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:41.1728 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b09dc83-6eef-4ba2-a7f7-08df600ae4a9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5667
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

Some IP blocks have engines the hardware can reset on their own, eg.
the graphics and compute engines of the GFX IP. Add an optional
soft_reset_engine() callback, which resets the engine of a ring type and
recovers its user queues. amdgpu_device_ip_soft_reset() uses it instead
of soft_reset(), and only stops and replays the rings of that type.

Derive the device and engine type from the timed-out kernel ring. Pass
the XCC for gfx and compute rings, or ring->me for other ring types.
Pass the engine instance to the ring reset helpers so they stop and
replay only rings on the affected instance.

v3: New patch, replaces the separate engine reset type and helper
    (Timur).
v4: Fold the engine reset into amdgpu_device_ip_soft_reset(), and take
    the ring type instead of a new engine enum (Timur).
    Pass the instance of the engine, needed for the user queues (Lijo).
v8: Fix races with user queue operations during GFX engine reset and
    with compute reset during GFX engine reset (Sashiko).

Suggested-by: Timur Kristóf <timur.kristof@gmail.com>
Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c   | 54 +++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h   |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c  |  3 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.h  | 12 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 24 +++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h |  4 +-
 drivers/gpu/drm/amd/include/amd_shared.h |  5 +++
 7 files changed, 76 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
index 3aa7b5ae2852..0fdd1108fb7e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
@@ -422,7 +422,8 @@ static u32 amdgpu_ring_mask_from_ip(const enum amd_ip_block_type ip_type)
  * amdgpu_device_ip_soft_reset() - Perform a graceful soft reset on an IP block.
  *
  * @guilty_ring: The ring which is guilty of causing a reset.
- * @guilty_fence: The fence which didn't signal.
+ * @guilty_fence: The fence which didn't signal on @guilty_ring.
+ * @inst: The instance of the engine that hung, eg. the XCC or SDMA instance.
  *
  * IP block soft reset is used when attempting to recover
  * from a GPU hang in a situation where a more fine grained
@@ -430,21 +431,28 @@ static u32 amdgpu_ring_mask_from_ip(const enum amd_ip_block_type ip_type)
  * resets all rings that belong to the same device IP block
  * and re-initializes the device IP block.
  *
+ * IP blocks implementing soft_reset_engine() only reset the engine of
+ * the guilty ring on instance @inst and its rings, and recover its user queues.
+ *
  * The reset is handled gracefully, meaning that we try to
  * minimize collateral damage (ie. avoid rejecting non-guilty jobs)
  * as well as back up and restore the contents of all rings
  * so that the system can move on from the hang.
  */
 int amdgpu_device_ip_soft_reset(struct amdgpu_ring *guilty_ring,
-				struct amdgpu_fence *guilty_fence)
+				struct amdgpu_fence *guilty_fence, u32 inst)
 {
 	struct amdgpu_device *adev = guilty_ring->adev;
+	enum amdgpu_ring_type ring_type = guilty_ring->funcs->type;
+	const struct amd_ip_funcs *funcs;
 	struct amdgpu_ip_block *ip_block;
 	enum amd_ip_block_type ip_type;
+	const u32 *reset_inst;
 	u32 ring_type_mask;
+	bool engine, gfx_engine, mec_locked = false;
 	int r;
 
-	ip_type = amdgpu_ip_from_ring(guilty_ring->funcs->type);
+	ip_type = amdgpu_ip_from_ring(ring_type);
 	ip_block = amdgpu_device_ip_get_ip_block(adev, ip_type);
 
 	if (unlikely(!ip_block)) {
@@ -453,32 +461,46 @@ int amdgpu_device_ip_soft_reset(struct amdgpu_ring *guilty_ring,
 		return -EOPNOTSUPP;
 	}
 
-	if (!ip_block->version->funcs->soft_reset) {
+	funcs = ip_block->version->funcs;
+	engine = funcs->soft_reset_engine;
+	if (!engine && !funcs->soft_reset) {
 		dev_warn(adev->dev, "IP block soft reset not supported on %s\n",
-			 ip_block->version->funcs->name);
+			 funcs->name);
 		return -EOPNOTSUPP;
 	}
 
-	dev_err(adev->dev, "Starting %s IP block soft reset\n",
-		ip_block->version->funcs->name);
+	dev_err(adev->dev, "Starting %s IP block soft reset\n", funcs->name);
 
-	ring_type_mask = amdgpu_ring_mask_from_ip(ip_type);
+	reset_inst = engine ? &inst : NULL;
+	ring_type_mask = engine ? BIT(ring_type) : amdgpu_ring_mask_from_ip(ip_type);
 
+	gfx_engine = engine && ring_type == AMDGPU_RING_TYPE_GFX;
 	amdgpu_device_lock_reset_domain(adev->reset_domain);
-	amdgpu_multi_ring_reset_helper_begin(adev, ring_type_mask, guilty_ring, guilty_fence);
-
-	r = ip_block->version->funcs->soft_reset(ip_block);
-
-	r = amdgpu_multi_ring_reset_helper_end(adev, ring_type_mask, r);
+	amdgpu_multi_ring_reset_helper_begin(adev, ring_type_mask, reset_inst,
+					     guilty_ring, guilty_fence);
+
+	/* Compute recovery can wait indirectly for a reset-domain reader. */
+	if (gfx_engine)
+		mec_locked = mutex_trylock(&adev->gfx.mec.reset_mutex);
+
+	if (gfx_engine && !mec_locked)
+		r = -EBUSY;
+	else if (engine)
+		r = funcs->soft_reset_engine(ip_block, ring_type, inst);
+	else
+		r = funcs->soft_reset(ip_block);
+
+	r = amdgpu_multi_ring_reset_helper_end(adev, ring_type_mask, reset_inst, r);
+	if (mec_locked)
+		mutex_unlock(&adev->gfx.mec.reset_mutex);
 	amdgpu_device_unlock_reset_domain(adev->reset_domain);
 
 	if (r) {
 		dev_err(adev->dev, "Failed %s IP block soft reset: %d\n",
-			ip_block->version->funcs->name, r);
+			funcs->name, r);
 		return r;
 	}
 
-	dev_err(adev->dev, "Successful %s IP block soft reset\n",
-		ip_block->version->funcs->name);
+	dev_err(adev->dev, "Successful %s IP block soft reset\n", funcs->name);
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h
index 5dd6273982c4..cccdc304d1aa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h
@@ -159,6 +159,6 @@ int amdgpu_device_ip_wait_for_idle(struct amdgpu_device *adev,
 bool amdgpu_device_ip_is_valid(struct amdgpu_device *adev,
 			       enum amd_ip_block_type block_type);
 int amdgpu_device_ip_soft_reset(struct amdgpu_ring *guilty_ring,
-				struct amdgpu_fence *guilty_fence);
+				struct amdgpu_fence *guilty_fence, u32 inst);
 
 #endif /* __AMDGPU_IP_H__ */
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 8689a3c933b2..18979ff84c62 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -154,7 +154,8 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	/* Attempt an IP block soft reset, if supported. */
 	if (amdgpu_gpu_recovery &&
 	    amdgpu_ring_is_reset_type_supported(ring, AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET)) {
-		r = amdgpu_device_ip_soft_reset(ring, job->hw_fence);
+		r = amdgpu_device_ip_soft_reset(ring, job->hw_fence,
+						amdgpu_job_ring_inst(ring));
 		if (!r) {
 			atomic_inc(&ring->adev->gpu_reset_counter);
 			drm_dev_wedged_event(adev_to_drm(adev), DRM_WEDGE_RECOVERY_NONE, info);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
index 18e788f0e790..b427e6930c8a 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
@@ -109,6 +109,18 @@ static inline struct amdgpu_ring *amdgpu_job_ring(struct amdgpu_job *job)
 	return to_amdgpu_ring(job->base.entity->rq->sched);
 }
 
+/* The instance of the IP block engine the ring runs on. */
+static inline u32 amdgpu_job_ring_inst(const struct amdgpu_ring *ring)
+{
+	switch (ring->funcs->type) {
+	case AMDGPU_RING_TYPE_GFX:
+	case AMDGPU_RING_TYPE_COMPUTE:
+		return ring->xcc_id;
+	default:
+		return ring->me;
+	}
+}
+
 int amdgpu_job_alloc(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 		     struct drm_sched_entity *entity, void *owner,
 		     unsigned int num_ibs, u64 drm_client_id,
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index b276d13fa0a2..ce5ae053da82 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -938,6 +938,7 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
  *
  * @adev: amdgpu device
  * @ring_type_mask: Bitmask of affected ring types
+ * @inst: Engine instance, or NULL to include all instances.
  * @guilty_ring: The ring which is guilty of causing a reset, or NULL.
  * @guilty_fence: The fence which didn't signal on the guilty ring.
  *
@@ -957,7 +958,7 @@ int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
  * amdgpu_multi_ring_reset_helper_end() to restore the rings.
  */
 void amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
-					  const u32 ring_type_mask,
+					  const u32 ring_type_mask, const u32 *inst,
 					  struct amdgpu_ring *guilty_ring,
 					  struct amdgpu_fence *guilty_fence)
 {
@@ -970,7 +971,8 @@ void amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
 	for (i = 0; i < adev->num_rings; ++i) {
 		ring = adev->rings[i];
 
-		if (!(BIT(ring->funcs->type) & ring_type_mask))
+		if (!(BIT(ring->funcs->type) & ring_type_mask) ||
+		    (inst && amdgpu_job_ring_inst(ring) != *inst))
 			continue;
 
 		/* Don't accept new submissions on the ring. */
@@ -1007,7 +1009,8 @@ void amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
 		for (i = 0; i < adev->num_rings; ++i) {
 			ring = adev->rings[i];
 
-			if (!(BIT(ring->funcs->type) & ring_type_mask))
+			if (!(BIT(ring->funcs->type) & ring_type_mask) ||
+			    (inst && amdgpu_job_ring_inst(ring) != *inst))
 				continue;
 
 			if (ring == guilty_ring)
@@ -1027,7 +1030,8 @@ void amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
 	for (i = 0; i < adev->num_rings; ++i) {
 		ring = adev->rings[i];
 
-		if (!(BIT(ring->funcs->type) & ring_type_mask))
+		if (!(BIT(ring->funcs->type) & ring_type_mask) ||
+		    (inst && amdgpu_job_ring_inst(ring) != *inst))
 			continue;
 
 		/*
@@ -1054,6 +1058,7 @@ void amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
  *
  * @adev: amdgpu device
  * @ring_type_mask: Bitmask of affected ring types
+ * @inst: Engine instance, or NULL to include all instances.
  * @ret: Return code from the reset function.
  *
  * After calling amdgpu_multi_ring_reset_helper_begin()
@@ -1065,7 +1070,7 @@ void amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
  * fully restore the ring contents.
  */
 int amdgpu_multi_ring_reset_helper_end(struct amdgpu_device *adev,
-				       const u32 ring_type_mask, int ret)
+				       const u32 ring_type_mask, const u32 *inst, int ret)
 {
 	struct amdgpu_ring *ring;
 	int i, r;
@@ -1074,7 +1079,8 @@ int amdgpu_multi_ring_reset_helper_end(struct amdgpu_device *adev,
 	for (i = 0; i < adev->num_rings; ++i) {
 		ring = adev->rings[i];
 
-		if (!(BIT(ring->funcs->type) & ring_type_mask))
+		if (!(BIT(ring->funcs->type) & ring_type_mask) ||
+		    (inst && amdgpu_job_ring_inst(ring) != *inst))
 			continue;
 
 		if (ring->funcs->init_cond_exec)
@@ -1092,7 +1098,8 @@ int amdgpu_multi_ring_reset_helper_end(struct amdgpu_device *adev,
 	for (i = 0; i < adev->num_rings; ++i) {
 		ring = adev->rings[i];
 
-		if (!(BIT(ring->funcs->type) & ring_type_mask))
+		if (!(BIT(ring->funcs->type) & ring_type_mask) ||
+		    (inst && amdgpu_job_ring_inst(ring) != *inst))
 			continue;
 
 		/* Restore contents of the ring */
@@ -1109,7 +1116,8 @@ int amdgpu_multi_ring_reset_helper_end(struct amdgpu_device *adev,
 	for (i = 0; i < adev->num_rings; ++i) {
 		ring = adev->rings[i];
 
-		if (!(BIT(ring->funcs->type) & ring_type_mask))
+		if (!(BIT(ring->funcs->type) & ring_type_mask) ||
+		    (inst && amdgpu_job_ring_inst(ring) != *inst))
 			continue;
 
 		if (!amdgpu_ring_sched_ready(ring))
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
index 0c82e8303258..d663c251dfaf 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h
@@ -641,11 +641,11 @@ void amdgpu_ring_reset_helper_begin(struct amdgpu_ring *ring,
 int amdgpu_ring_reset_helper_end(struct amdgpu_ring *ring,
 				 struct amdgpu_fence *guilty_fence);
 void amdgpu_multi_ring_reset_helper_begin(struct amdgpu_device *adev,
-					  const u32 ring_type_mask,
+					  const u32 ring_type_mask, const u32 *inst,
 					  struct amdgpu_ring *guilty_ring,
 					  struct amdgpu_fence *guilty_fence);
 int amdgpu_multi_ring_reset_helper_end(struct amdgpu_device *adev,
-				       const u32 ring_type_mask, int ret);
+				       const u32 ring_type_mask, const u32 *inst, int ret);
 bool amdgpu_ring_is_reset_type_supported(struct amdgpu_ring *ring,
 					 u32 reset_type);
 #endif
diff --git a/drivers/gpu/drm/amd/include/amd_shared.h b/drivers/gpu/drm/amd/include/amd_shared.h
index db24bacb8e0e..4afcf17f4610 100644
--- a/drivers/gpu/drm/amd/include/amd_shared.h
+++ b/drivers/gpu/drm/amd/include/amd_shared.h
@@ -421,6 +421,7 @@ enum DC_DEBUG_MASK {
 };
 
 enum amd_dpm_forced_level;
+enum amdgpu_ring_type;
 
 /**
  * struct amd_ip_funcs - general hooks for managing amdgpu IP Blocks
@@ -441,6 +442,8 @@ enum amd_dpm_forced_level;
  * @complete: handles IP specific changes after resume
  * @wait_for_idle: poll for idle
  * @soft_reset: soft reset the IP block
+ * @soft_reset_engine: soft reset one instance of the engine of a ring type and
+ *                     its user queues
  * @set_clockgating_state: enable/disable cg for the IP block
  * @set_powergating_state: enable/disable pg for the IP block
  * @get_clockgating_state: get current clockgating status
@@ -472,6 +475,8 @@ struct amd_ip_funcs {
 	void (*complete)(struct amdgpu_ip_block *ip_block);
 	int (*wait_for_idle)(struct amdgpu_ip_block *ip_block);
 	int (*soft_reset)(struct amdgpu_ip_block *ip_block);
+	int (*soft_reset_engine)(struct amdgpu_ip_block *ip_block,
+				 enum amdgpu_ring_type ring_type, u32 inst);
 	int (*set_clockgating_state)(struct amdgpu_ip_block *ip_block,
 				     enum amd_clockgating_state state);
 	int (*set_powergating_state)(struct amdgpu_ip_block *ip_block,
-- 
2.50.1

