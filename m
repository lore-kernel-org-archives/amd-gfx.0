Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AB6606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=k/vUBJCv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B551D112044;
	Wed,  2 Dec 2026 09:51:00 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010020.outbound.protection.outlook.com [52.101.201.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A9CC112042
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 09:50:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tvp6ovcEavJkzyFUZ3FScZqsZrprLla9RGUHoi4kVR8XnTqk4Q9SdtG1pLXEbJZudpdG6EulIB+Mhe1FahWv9SbkaUgZpYsGwlAmfZ5YEJde7LI3LGi0YBOykqeRVntkg3gY/0GUm2E5FYlxRiY/uYn69vgpXYycY7LfoDe5sFqDFiBJ6xvi6crqXDFUYlvNbu0t0CvckE3urFii1RN7478BMivwOPIpRcYj4STojGptAhz98IIqGmK2cEX3evCKW9QGEbcmvsziBbOXZ8FQ25W8H1G8cvk9KFpxCnG3RUfB1vZeK4MXtOzenItB2Do26BqFjOPvT7sC26Owod91YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LOExeRvf8586oIRw5HuecE6UgWUbFynGHxM5roGY2O8=;
 b=b750vgA2nAVthjFSbL+g4lqJQEoYlPFvAfnDwDfqAxOWkxk5uKVqoFUM23K80wFts5NRmXIKIbNa2KeSdE6sPROFHA9+Xayy+TYEahWdlzoYa5yNR71bLQYchPi0f9hj+BhZcYY4gBVOERtNV4L5XvyMG2sSkgLAYM0eSJm/WXSg8LDv1hfeSg6N7EiHo4MNKYUfkfOSLYoZ/s+rEQe5aXz25pBRxLRXT2kAvIzIIx8Nnsnsug1dtvUcxhQYk+AH4oy6ppUm8tFDj6cC4nKQclkZyUIdMIzF6pi1kkkWktEnQNe/XE4cXvnC+rpWFD/77xGVvlL/DZbz/o3HYpwiyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LOExeRvf8586oIRw5HuecE6UgWUbFynGHxM5roGY2O8=;
 b=k/vUBJCvr0GCUftiVJiOfYbMdyNL5PeJ5Cmg1EkgOh29rfJjneUVU++l3CLa/17TLOpY7tLyTN4ZGAmQ/Oi6QKYk+BVjXNNJKqHvQ0RjoBt9BYlEwCZCZAgWn2ZC4y0pI7Al+K48PjUTaqDqV+D5TGmyyBz21iVKAzhgO55NwTc=
Received: from CH5PR02CA0009.namprd02.prod.outlook.com (2603:10b6:610:1ed::10)
 by DS2PR12MB9709.namprd12.prod.outlook.com (2603:10b6:8:276::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:50:49 +0000
Received: from BN1PEPF0001854C.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::58) by CH5PR02CA0009.outlook.office365.com
 (2603:10b6:610:1ed::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 09:50:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN1PEPF0001854C.mail.protection.outlook.com (10.167.248.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:50:48 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 03:50:48 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 03:50:47 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Subject: [PATCH v3 11/14] drm/amdgpu: Clear PASID ownership before event
 manager teardown
Date: Wed, 2 Dec 2026 17:48:59 +0800
Message-ID: <20261202095013.4175988-12-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854C:EE_|DS2PR12MB9709:EE_
X-MS-Office365-Filtering-Correlation-Id: 261b33ca-0beb-49d3-7087-08df5059be6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|376014|23010399003|6133799003|22082099003|18002099003|56012099006|261022105027099003|11063799006|10067099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: GDEx/WjMZ69v5+Tqc4+pvO6WiXhQV8t5G7Kl/yHtifw1OzcDS2B4j5yClb8zOqvohm8OnoywsXPX45R3sNK5n0R9Qm4fJNnT669Cstiaow46TIHiZRati1U7EOgYEEdm+0lPNXuXX1fAeqUikmEOFs4lYMBl4GtnGh1DMiReSfEoKxZEXdMsL0fREW3mDQmko+vRkG3Ij0vzF5aqO5BrVix2GIOm0KideScjpL7xSNuA6wAOaDK7B5ZtlA2ZUFSZlWpiGbebVaU4SKTyJ/Wc1A6uAqdMoWt3XpFepMAk8qsKK4lfYP+0zf4QyZCHODOP1hpBm2KPrClQTE/CuFTg4ONmj7a20GTGNuBU4+SdRBZdhMqlrhxuqZK6UHCDntc+mpUPeUizgvT9bAraifbuY0e7gsOpacDg7LYWg313k2N/Rz6ASucq/IVQM3JMSmMQ46VQAWRQb/rB9RlOkLPrjbMb6febpqlngoUf5I+repZIv7HTxuLRFG21Dgv37Q8izt2niZexgYM+z1160cqFoHsovbpdLLA9ZxhJRoKngoXOAbBpddTSHGz3kcTDBP5hkYcxDUWyOwHe3RIjsrS69RNninVG8zNFzPbQuahxpU7HiUo11nyDgPwguZRfO8wpd40ZNUk6E1dLABvV8KMpCR1NHtGuSYJHrTpDdQW7r14b8xgxsL4RxIDqV++ECfHt28V3VS45Rktf69aWYnvVog==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(376014)(23010399003)(6133799003)(22082099003)(18002099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: srA3o2yWi0P3A6WF/4ch3g5E6z2+SFXEkaAp37hDG3+LNalWNcXVbs/Yrkre9xITaYV8PEjGzAwmsoq3Ow4Clo0BDGzJnYAyfR6vPQh+yUfZ5o3ylqAoWrLVYCAhL3OP4SbtjwQl75TeKZci0qgXlc6wn4kbhp/kV4BnN6PTkYkPOP0syRC1hVmSV9GnWsS5gI4dGCDCInF2tQI22V32G3wstAwPzmRBWiHnysIVG+EWlXfVH+Z5gYCYqFylpHyB/H/y0qlwuS00Ymjyq6mzN0UsXO1hs439kj2ey2gXlp2wQ4vQ4nnvrUpB7Fd29cz+05E2pD47ExDcgJiHnrWTOmMnVJslD+bJZeDYNeFskdU1yYAcGxaZgzYMpdjH1+JjekR5SgNz3QP6zhTOjW5uJqeBSDpj3tRGDL+IjlpYWlXpe/dm0B5id1qSNRPw9rq2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:50:48.6590 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 261b33ca-0beb-49d3-7087-08df5059be6c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001854C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9709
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

Memory-fault notifications resolve fpriv through the PASID mapping.
Postclose currently destroys the event managers before the delayed
PASID free path clears that mapping.

Expose the existing owner-clear helper and call it before manager
teardown. Its PASID lock synchronizes with active fault handlers and
prevents subsequent lookups from reaching the closing file.

Preserve delayed PASID release and its fence-based reuse protection.

Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c | 8 ++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h | 1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 3 +++
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
index 9c879ac68352..f35d47e1ea20 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
@@ -112,11 +112,11 @@ static void amdgpu_pasid_free_cb(struct dma_fence *fence,
  *
  * Replace the stored owner with NULL while keeping the PASID allocated.
  *
- * This is used by the delayed PASID free path so that future PASID
- * lookups cannot resolve a stale DRM file-private object while the PASID
- * is still waiting for outstanding fences before being released.
+ * Serialize with PASID-locked users and prevent new lookups from
+ * finding the owner. Call before tearing down per-file event managers.
+ * The PASID remains allocated until the normal free path releases it.
  */
-static void amdgpu_pasid_clear_owner(u32 pasid)
+void amdgpu_pasid_clear_owner(u32 pasid)
 {
 	unsigned long flags;
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
index c134000eecfd..af9947e7e0e2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
@@ -117,6 +117,7 @@ struct amdgpu_fpriv *amdgpu_pasid_get_fpriv_locked(u32 pasid);
 int amdgpu_pasid_drain_irq(struct amdgpu_device *adev, u32 pasid,
 			   u32 *ih_fence, unsigned long timeout);
 void amdgpu_pasid_drain_irq_done(u32 pasid);
+void amdgpu_pasid_clear_owner(u32 pasid);
 void amdgpu_pasid_free(u32 pasid);
 void amdgpu_pasid_free_delayed(struct dma_resv *resv,
 			       u32 pasid);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
index 6b950f58937e..874583b4b670 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
@@ -1828,6 +1828,9 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
 	if (!fpriv)
 		return;
 
+	/* Stop PASID-based notifications before tearing down the managers. */
+	amdgpu_pasid_clear_owner(fpriv->vm.pasid);
+
 	/* Drop eventfd subscriptions and pending wait-event records. */
 	amdgpu_eventfd_mgr_fini(&fpriv->eventfd_mgr);
 	amdgpu_wait_event_mgr_fini(&fpriv->wait_event_mgr);
-- 
2.50.1

