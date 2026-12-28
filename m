Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC388606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 12:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hu7fQYBc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 359C910EE34;
	Mon, 28 Dec 2026 12:01:34 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012069.outbound.protection.outlook.com [40.107.209.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0AD810EE34
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 12:01:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Or/86uFJSKRBdG4BHxEbEsj3+MgmvjEfHIlUkSqVmzo0B3zjyzzH+rXzTiNbp9NfIZfgXXwGRmGPvCmvy7qdScSqkgXTHJEJkbJb8SkGiRvK0KzF4+0RToaz/QKKI9hM40jJtC04UaZOdwCIUhlGQi9lJqxwaEZB4MXKz731Bs+WXzjt+cHyAf0Gwke+Xjv9/vINnURKNVVfJNkjXfgtFi496g7oXVjtRcniiDaxeVYcT5ob4B3TA+66SBijAr6ClE3EtW+IXuF+BitK88xi6J+s9bdsZsR8hranuSU+FqR0YuK0TrOvYGqlTsvc+ReqWCY0VWnaADvmq5WJ+/LdHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qrl37zYXFdjEUxLQXul3vLYnc+CVzrK51rIOAh08McY=;
 b=It0nBdZB7PbTjV3Jit2rdfy1HurxQjBwgLrBW1j13ltb18Ev4C6dNq6eBG1x30oLeAIwujBqquko4AXl4wtB6YJEVUgA8oVhhPEGD/8NqOcG9FYNDYiFegnYH6nUX1Td+hSZexk2l3QW+bfY/QTJd0itCjZuqH3BFt2h3Hyq3MOJI6I39r2h7jVR4TKGc9yT897iiq+QUaxgHRhvkD8DSC+CzeCud6KFMjlPPPgLtL9GTv7ev8sZZ2QohhVyOipkC+kyvENjdsrHNO7p8pKe2JEyOgnhknUgyMX2xBnR+D0VJO+7R8tLLzWmQF5HRKkXxSFcKEXC/vaKu8CHm07Fyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qrl37zYXFdjEUxLQXul3vLYnc+CVzrK51rIOAh08McY=;
 b=Hu7fQYBceyn5ZcWRbcBlzjOBAbH1E8QPPdLx2UMq9hG3TAOHYYD+KwRysOPu4AQRSPYfF+FHtSlbB262Tk0SfdK6370EUkuRQ6RB3nM1D+EF0KlFj4AAPsnDeNTo7bQsPw+X5PkE4PnNRc0zJKj0eyu/v4KdKHmQzxoIXSBgi04=
Received: from CH5PR03CA0018.namprd03.prod.outlook.com (2603:10b6:610:1f1::18)
 by IA1PR12MB6212.namprd12.prod.outlook.com (2603:10b6:208:3e4::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:01:19 +0000
Received: from DS4PEPF000001C2.namprd21.prod.outlook.com
 (2603:10b6:610:1f1:cafe::ab) by CH5PR03CA0018.outlook.office365.com
 (2603:10b6:610:1f1::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend
 Transport; Mon, 28 Dec 2026 12:01:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001C2.mail.protection.outlook.com (10.167.23.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Mon, 28 Dec 2026 12:01:19 +0000
Received: from amberlin-dev.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 06:01:09 -0600
From: Amber Lin <amber.lin@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Gang.Ba@amd.com>, <Jay.Cornwall@amd.com>, Amber Lin <amber.lin@amd.com>
Subject: [PATCH 1/2] drm/amdkfd: Fix hqd_gfx_clean_fault in multi-xcp mode
Date: Mon, 28 Dec 2026 07:00:30 -0500
Message-ID: <20261228120032.3208755-1-amber.lin@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C2:EE_|IA1PR12MB6212:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b41ae61-8f33-401b-feb9-08df64da4882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|261223233116899003|36860700016|1800799024|23010399003|11063799006|56012099006|18002099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: csS8iEe/69oA5kuCs09QcE1Lv9A+sLnJjPubUX+92i7E8EaCBThJParrVNoSegHuR6sXKxNBFVZAPvhpGKVP9FBjxurU2Ce9+6sXWI0kZ1MLgP+o95FYByYXblAon/fDPFqX6MGEVuSfMTgpM03eTkYHlcVsRHseryAAWDj3hb3lzSd/9eqp0truU//UlQ5wPnnUueHs6yIc518RYMnU7v5grkI4ROlPn5Ho5sSoj0tZDBshwSW0/VaT/XAxBADekk3dRmWYWYIz+LhepAS2SZK6tbn6GKBsJCHBXH6Sz67pVG04PR625UEAKNRbmq9/CmKq5ZTQsEhdmamP6M3vNX4R9Q7imVRV2JXgrY2c4qZzpdoRRIbk1oAbvE5DSmnmnV0rdJ9WwlYUjYDjKYedDoju6HBJ0CcAL82ANgw414+O7CwcxEBsdbFjZXeCRwnRKuHsxsKywHl8g7OcYY6zyxgDW8WUEqsJ1mY3VXZp0TtJSp+6tamRaTSlXpOpBePHIeK+m7DuLw0Dy/qmrE8TU/HIRn1DyMvd+3Y3il+Pov1lbhrnq8bXUKss3LgLXK0X/eB939/6yv/ZbmsiGFaTxSCQDbHil0rC5UCDBNSuuhYTeEB4VDqLVNuvzP0CzrZoRvpKUgFnLRViEh5ITeyGg5FLdd3askgJh3CO60lB06S22ossHe4bU5Y/9xz4GQdYXeev1TvyU3qtpPub6prCjA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fsqOsfSzicvuNqNp6OjyqLNpHCXr8NreY+f5Qv5hP6fphMJBC8WRvWSo0wopbtHMZ/s42JGVODD0pajKDO12vgRjDN/uRZtv2Yg8l0zW4uNqTA+LBA9yIGnCYXJgFcdDtTblKjR7eC6gb+6SGewOtOeVc0uVBwAgJJFbOxC0brvah7ONeQl+mTbtWQNxgO5YKhakGA+TEXLOZIAezl5cDpNPAHiO1hMW3r9tsEZudqnjXme/BuPWnTIA16JtByDgbaSxROsYpNEjJ1NssnkF5swjgqNFZD8JFqH1ZIXrKis5g+p7iT0rvCHDSZtlstd+TSfNBU8yqLC0AZQpyTNs8zmK+9SEV57iLB3J2EEin6vlfxJoGyHP/2lCJr/8uXLSANm+DfVCSOoyl8BRBA1TFD46m9T9cJB/wK/VGX+zkca0rm+o3CMLLwuzohxIGti8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:01:19.1462 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b41ae61-8f33-401b-feb9-08df64da4882
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS4PEPF000001C2.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6212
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GFX9 fault cleaner shader is run for every XCC of the device, no
matter which KFD node (partition) took the fault. On multi-XCC ASICs
with multiple compute partitions, the fault cleaner shader should only
run on XCCs owned by the KFD node who took the fault.

Pass the node's xcc_mask through hqd_gfx_clean_fault() and clean only
those XCCs.

Fixes: a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")

Signed-off-by: Amber Lin <amber.lin@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.c     | 4 ++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.h     | 2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c               | 9 +++++----
 drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.h               | 2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c | 3 ++-
 drivers/gpu/drm/amd/include/kgd_kfd_interface.h       | 2 +-
 6 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.c
index 0bc8d31081e6..4736cc99824e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.c
@@ -1232,9 +1232,9 @@ uint32_t kgd_gfx_v9_hqd_sdma_get_doorbell(struct amdgpu_device *adev,
 	return 0;
 }
 
-void kgd_gfx_v9_clean_fault(struct amdgpu_device *adev)
+void kgd_gfx_v9_clean_fault(struct amdgpu_device *adev, uint32_t xcc_mask)
 {
-	gfx_v9_fault_cleaner(adev);
+	gfx_v9_fault_cleaner(adev, xcc_mask);
 }
 
 const struct kfd2kgd_calls gfx_v9_kfd2kgd = {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.h
index dba7ace872de..b72d3f2582a3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v9.h
@@ -115,4 +115,4 @@ uint64_t kgd_gfx_v9_hqd_reset(struct amdgpu_device *adev,
 			      unsigned int utimeout);
 uint32_t kgd_gfx_v9_hqd_sdma_get_doorbell(struct amdgpu_device *adev,
 					  int engine, int queue);
-void kgd_gfx_v9_clean_fault(struct amdgpu_device *adev);
+void kgd_gfx_v9_clean_fault(struct amdgpu_device *adev, uint32_t xcc_mask);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
index ca80804b4054..d3bcd3a3e94c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.c
@@ -716,7 +716,7 @@ static int gfx_v9_4_2_do_vgprs_init(struct amdgpu_device *adev)
 	return r;
 }
 
-static int gfx_v9_clean_shaders(struct amdgpu_device *adev)
+static int gfx_v9_clean_shaders(struct amdgpu_device *adev, uint32_t xcc_mask)
 {
 	int r = 0;
 	/* CU_ID: 0~15, SIMD_ID: 0~3, WAVE_ID: 0 ~ 9 */
@@ -749,7 +749,8 @@ static int gfx_v9_clean_shaders(struct amdgpu_device *adev)
 		break;
 	}
 
-	for_each_inst(xcc_id, adev->gfx.xcc_mask) {
+	/* Only clean the XCCs of the faulting partition */
+	for_each_inst(xcc_id, xcc_mask) {
 		ring = &adev->gfx.compute_ring[xcc_id * adev->gfx.num_compute_rings];
 
 		/* bail if the compute ring is not ready */
@@ -804,10 +805,10 @@ static int gfx_v9_clean_shaders(struct amdgpu_device *adev)
 	return r;
 }
 
-void gfx_v9_fault_cleaner(struct amdgpu_device *adev)
+void gfx_v9_fault_cleaner(struct amdgpu_device *adev, uint32_t xcc_mask)
 {
 	/* to clean MI2XX and MI3XX */
-	gfx_v9_clean_shaders(adev);
+	gfx_v9_clean_shaders(adev, xcc_mask);
 }
 
 int gfx_v9_4_2_do_edc_gpr_workarounds(struct amdgpu_device *adev)
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.h b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.h
index c4d5055f01e5..31742fef5c1a 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.h
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_4_2.h
@@ -31,7 +31,7 @@ void gfx_v9_4_2_init_golden_registers(struct amdgpu_device *adev,
 void gfx_v9_4_2_init_sq(struct amdgpu_device *adev);
 void gfx_v9_4_2_set_power_brake_sequence(struct amdgpu_device *adev);
 int gfx_v9_4_2_do_edc_gpr_workarounds(struct amdgpu_device *adev);
-void gfx_v9_fault_cleaner(struct amdgpu_device *adev);
+void gfx_v9_fault_cleaner(struct amdgpu_device *adev, uint32_t xcc_mask);
 
 extern struct amdgpu_gfx_ras gfx_v9_4_2_ras;
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
index b1c1a806deac..0c418b4bf28b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
@@ -1693,7 +1693,8 @@ static int clean_process_queues_cpsch(struct device_queue_manager *dqm,
 			    false);
 
 	if (!retval) {
-		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
+		/* Only the XCCs of this node, other partitions have their own DQM */
+		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev, dqm->dev->xcc_mask);
 		retval = map_queues_cpsch(dqm);
 	}
 	up_read(&dqm->dev->adev->reset_domain->sem);
diff --git a/drivers/gpu/drm/amd/include/kgd_kfd_interface.h b/drivers/gpu/drm/amd/include/kgd_kfd_interface.h
index d749669f8e6d..1f43bccbfeb2 100644
--- a/drivers/gpu/drm/amd/include/kgd_kfd_interface.h
+++ b/drivers/gpu/drm/amd/include/kgd_kfd_interface.h
@@ -343,7 +343,7 @@ struct kfd2kgd_calls {
 	int (*hqd_sdma_get_counter)(struct amdgpu_device *adev,
 				    void *mqd, uint32_t num_sdma_queues_per_eng,
 				    uint64_t *val);
-	void (*hqd_gfx_clean_fault)(struct amdgpu_device *adev);
+	void (*hqd_gfx_clean_fault)(struct amdgpu_device *adev, uint32_t xcc_mask);
 };
 
 #endif	/* KGD_KFD_INTERFACE_H_INCLUDED */
-- 
2.43.0

