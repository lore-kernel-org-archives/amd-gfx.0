Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3599E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 06:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2//BF2VS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFDA010E815;
	Thu, 17 Dec 2026 06:34:24 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012010.outbound.protection.outlook.com
 [40.107.200.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64EF410E815
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 06:34:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E4/Rt7KZrZxiNjGZ22HzZJ6gVBCoSK+4V8y4mAf2Vk0c5Jv9CijBjKLLlf63zlIsE0XrTWdnJDxecopdM7agJot6vUxTckVRMK4SpufkRLodAdvRaR0Okir5FYg1Q+bQwrbS//U7E63Hx7HkvDKYW4ePXpFeqGsnKb602pEiQJoB07DUUb37FOBodK24dZJEXDBFdN9SMKXwYMsJwJbidU7+iKekxav5kx6N/6itMCPozSEdd6Me+L0ITshdBdjdvZ1uWdJYO9QETv9MnvsSQZTBPo7HqbHgDRKzNX4EMA+8l6l/wgRpOMvJiJ0j3Ou0IGREy9Cf7GYkirMSXfw8Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hoi3Ev8AXDV/HlDkWb/q9rdsZ2zrJkCVljEXq5YNw0I=;
 b=R6YOc83L5/6Zq2lTCCPQ6KBrl+JBf19/1//5yzRLvYdFsWKbGryD+zTPtmyu+98M4RLoSBKQP/1Qu/k90t1i9wldjKXg9rWtkhc2N+3WGKA3IDYS4idXz0sJzUelgRk07Gz6hwYShEKsUrGKIjYg1vmuq1itr97z/HAlGHCP5AmScPqGUtNb4idDeqo+e69tp4qw8XxZur80NZuI7cMJpI6pSvgWhXrcg8z6b0AtDW9mBTzQBbmmYiAfqd9kFZBfgRZ18KvwWAlOC3Obj2uRTCBLPxzzGmBmE/VKu6fcHiOq+1+Osi1ab++NPaWpfQUcGNljrGHBHpXCHCnZ6hqN6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hoi3Ev8AXDV/HlDkWb/q9rdsZ2zrJkCVljEXq5YNw0I=;
 b=2//BF2VSc+slyGgtB1jz7ARi+AicaZu2SMs+B4hVeWgMNWrjOHBjPHYTVYICjE+btQqWw8MKZAKD+r3eaJKluKmjJLEzoAarjyqItp+9H+ygkyXGQ5Cqf5IHUS5drX6bwu1GtKKgkLtrgrK03hin/ZPLxp4358tvWYUksu/pi9g=
Received: from CH3P221CA0014.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::34)
 by LV1PR12MB999330.namprd12.prod.outlook.com (2603:10b6:408:3f8::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 06:34:14 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:1e7:cafe::8f) by CH3P221CA0014.outlook.office365.com
 (2603:10b6:610:1e7::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 06:34:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:34:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 00:34:13 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 00:34:12 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <lijo.lazar@amd.com>, <mnovales@amd.com>, "Jesse
 Zhang" <Jesse.Zhang@amd.com>
Subject: [PATCH v7 03/14] drm/amdgpu: add an engine scope to the IP block soft
 reset
Date: Thu, 17 Dec 2026 14:32:53 +0800
Message-ID: <20261217063402.2388301-3-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|LV1PR12MB999330:EE_
X-MS-Office365-Filtering-Correlation-Id: ec9b7c7b-e985-424d-9902-08df5c07c482
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261022075727099003|261022115727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: FuSvZGbFdEgJKOcJD8irTNLAR1MYx70MIShnKtAtXXYP+LDulEoIzxdd02OAwrXWLnt7yQJfD02Z/ODg/ybF0RZSSXLyCpasspghJeB5D9ML5Jz1RieUbXoNAkYJKO/uunOGgPh6QrBtVHRjeJ9Qe/XYBceOBnU9n0Z7yqHHAzDBr/xqPjZquf5R+GxZCnxpGyXsk1pp/qonApiexO31UI/oycrbhOpsIp8H8qLaeOnQ5IrL3VIvdl3b6+3Z5yFebwAyVzyaD1hHT7GppV3iivJrIl6O0tg2JKWsvoY8fcinuYUiyM+hC17eLZMH78MmhMX4Lekv5XmBmr4MeFXCSyvIn/jXzgK39qRYGKQI2Qu9FZSX1hd7iDWAtcQpy52GuLpC2GT17ERMEKOPnIw+X5db75OBw1Du2j4sNrcxCMrsxIg9uP3FIYB9bRYisqx+fbrB1HIU2z5tLNJGMjWYh7lkoMsT0lX6r+EvnXupr/wxmqbWTETOh8i6jymRA6QcggpPLlyukGV3Mu0JH3U2qYjtMTq/TulNUnqIA828q7U3TnNO8nH16LkcbNpGsbVxDa+HnzM4DahL5jhMZCA5VOev9hQ+8xCRIbG5xlTqpP4H6IuapgNg9e1JIRw+acGXZRUrwl0+IPoojgCf1d4UrKBDNpBAMGBm56uYcidYJ+cVH34/Xa22gHmzj0ZkHtPMNjN6TzKejMk4oBLJxeyfMw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261022115727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gYErp9o5/HV4IG0AbLjUvSCXLanNA8CuAlRuXHm7eqiivHBU01GqWGomrcc+5G/TTxf/nyZvRXGli8UrIfWEDdB9htN4wKVDcXP8EJXKNgpVEySKqx/+32g86KJF5vzZBWb4EMDFcjAf0bHl3AMK5s7NKHDYw6oJ9Gk2QuzlXDzdnr46TE8VWhTIF9hgkRaIYAml40jIOy+7wz6/T3lO4zWE8grWOvUDRG/z3U4xZKR3PdZg1EJqFVrQh28vzfsVubRPp4BC8sp4TuJcxf9TpPSA7BSaLWG2rvdnUzcP7jwDXSm4RKHafPhJc6pBfyhzvfSmHI2V5NCA4ghfNy4VEzqjw2OJeGWdSA1z37pQoNCkbRtHfEZczP/XEl4MF0+CBhRJ68QXRCA6DHQpWoPny3H5B43gzBrraWFETkARkE2XFwy/85fapSxSKkpUqzk9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:14.1011 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec9b7c7b-e985-424d-9902-08df5c07c482
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999330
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some IP blocks have engines the hardware can reset on their own, eg.
the graphics and compute engines of the GFX IP. Add an optional
soft_reset_engine() callback, which resets the engine of a ring type and
recovers its user queues. amdgpu_device_ip_soft_reset() uses it instead
of soft_reset(), and then only stops and replays the rings of that type,
holding the reset domain for read: KFD can still add and remove queues
on the other engines.

Derive the device and engine type from the timed-out kernel ring. Pass
the XCC for gfx and compute rings, or ring->me for other ring types.

v3: New patch, replaces the separate engine reset type and helper
    (Timur).
v4: Fold the engine reset into amdgpu_device_ip_soft_reset(), and take
    the ring type instead of a new engine enum (Timur).
    Pass the instance of the engine, needed for the user queues (Lijo).

Suggested-by: Timur Kristóf <timur.kristof@gmail.com>
Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c   | 50 ++++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ip.h   |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c  | 15 ++++++-
 drivers/gpu/drm/amd/include/amd_shared.h |  5 +++
 4 files changed, 53 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ip.c
index d0b0d3eaffc5..b92fda439d56 100644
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
@@ -430,55 +431,70 @@ static u32 amdgpu_ring_mask_from_ip(const enum amd_ip_block_type ip_type)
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
 	u32 ring_type_mask;
+	bool engine;
 	int r;
 
-	ip_type = amdgpu_ip_from_ring(guilty_ring->funcs->type);
+	ip_type = amdgpu_ip_from_ring(ring_type);
 	ip_block = amdgpu_device_ip_get_ip_block(adev, ip_type);
 
 	if (unlikely(!ip_block)) {
-		dev_warn(adev->dev, "IP block not found for ring %s\n",
-			 guilty_ring->name);
+		dev_warn(adev->dev, "IP block not found for ring type %d\n",
+			 ring_type);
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
-
-	ring_type_mask = amdgpu_ring_mask_from_ip(ip_type);
+	dev_err(adev->dev, "Starting %s IP block soft reset\n", funcs->name);
 
-	amdgpu_device_lock_reset_domain(adev->reset_domain);
+	/* An engine reset leaves the others running: let KFD add/remove queues. */
+	if (engine) {
+		ring_type_mask = BIT(ring_type);
+		down_read(&adev->reset_domain->sem);
+	} else {
+		ring_type_mask = amdgpu_ring_mask_from_ip(ip_type);
+		amdgpu_device_lock_reset_domain(adev->reset_domain);
+	}
 	amdgpu_multi_ring_reset_helper_begin(adev, ring_type_mask, guilty_ring, guilty_fence);
 
-	r = ip_block->version->funcs->soft_reset(ip_block);
+	r = engine ? funcs->soft_reset_engine(ip_block, ring_type, inst) :
+		     funcs->soft_reset(ip_block);
 
 	r = amdgpu_multi_ring_reset_helper_end(adev, ring_type_mask, guilty_ring, r);
-	amdgpu_device_unlock_reset_domain(adev->reset_domain);
+	if (engine)
+		up_read(&adev->reset_domain->sem);
+	else
+		amdgpu_device_unlock_reset_domain(adev->reset_domain);
 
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
index 8689a3c933b2..1e4be2d5bc82 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -85,6 +85,18 @@ static void amdgpu_job_core_dump(struct amdgpu_device *adev,
 	}
 }
 
+/* The instance of the IP block engine the ring runs on. */
+static u32 amdgpu_job_ring_inst(struct amdgpu_ring *ring)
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
 static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 {
 	struct amdgpu_ring *ring = to_amdgpu_ring(s_job->sched);
@@ -154,7 +166,8 @@ static enum drm_gpu_sched_stat amdgpu_job_timedout(struct drm_sched_job *s_job)
 	/* Attempt an IP block soft reset, if supported. */
 	if (amdgpu_gpu_recovery &&
 	    amdgpu_ring_is_reset_type_supported(ring, AMDGPU_RESET_TYPE_IP_BLOCK_SOFT_RESET)) {
-		r = amdgpu_device_ip_soft_reset(ring, job->hw_fence);
+		r = amdgpu_device_ip_soft_reset(ring, job->hw_fence,
+						amdgpu_job_ring_inst(ring));
 		if (!r) {
 			atomic_inc(&ring->adev->gpu_reset_counter);
 			drm_dev_wedged_event(adev_to_drm(adev), DRM_WEDGE_RECOVERY_NONE, info);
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

