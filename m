Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC0C606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 09:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M5LSK9Ds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9828C10E9F7;
	Tue, 22 Dec 2026 09:06:53 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012028.outbound.protection.outlook.com [52.101.48.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72EB010E0A0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:06:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QhQADpBYlMDiA9VYQE4Vp3DJDo6dsF/MJyu41kAoAEfTEEubNK6qRWbqb///i8Se2NEOZyKRMarsw0iQK8FDXacVX4H+zaAtdv8sf2T3Bd6FSRb1W6LO+TmEt/07ydq7HeV9u+MtxCeZQXQ1zw9RwwoEKwuwsD0d3Xe08o3qbCcdhJtZXjbwxDT8MFtLoUBo1JrJWJ4GReu967KxZdSwLPp6uBICw7ht5ORvCw8LBrsRvotaGPcy+DvOXqL7SsAAjJ0xfqJ3i6l6LdYQ7rWyk3EfAFnfLx3K7moYte/WnjAncGzP570JihDfKC+gDx3n2MH5M7pCm+8gocz4T+Jg0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IFwVN3aOkMk0+JWzKoaFvkJ/hwXcWRLet6wzNnPlebU=;
 b=th3984VYE6PyTmdmQ/Oc0C1n1gNZ+8H/fBobzr68A5thWvLtiubHIp9ZfrEdEv9pTwkRkLl6BomJHVcGMuyFZ6V78YWvQywFrgOxalFG7fEFmnN9Gqu0z801D3ip8qTPQ56O91cJl+qFg05+Qz8j6uskl8mMjkeQPYQeA7f2AUx9S6YxmQxH1Y4Vk36hxabYb+WNbkQaiEpvNZle0gyXj2yaXwIQgzElAYwZYulmFWhSsCCZcfH1JReHgsWPrRPPLKiL7DqTS1B37DCl7cQTwzmPRaq2cj/OPx/Q6o7wGzhrnmBw3vngJYXeRGUNrqIX3JqGor17V4kjvgReHLhCKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IFwVN3aOkMk0+JWzKoaFvkJ/hwXcWRLet6wzNnPlebU=;
 b=M5LSK9DsXXkon3xO4y7wcvn/kNtoBn6Bi5t9yIWnlePTSBG1lCPeAnGe7Ms6ua/eJZqpb66/q0eFpYpMgEZWXx1QzHvIV5pH6KnpuPdDqSqnbbnoTd3JdIkjdd8UhLfhQLjwdgK2nhGGPsjcCiWX6FZwPs/5SlHapdf1ePqBbIg=
Received: from BL1PR13CA0223.namprd13.prod.outlook.com (2603:10b6:208:2bf::18)
 by AT6PR12MB025998.namprd12.prod.outlook.com (2603:10b6:170:116::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 09:06:43 +0000
Received: from BN3PEPF00022BBC.namprd04.prod.outlook.com
 (2603:10b6:208:2bf:cafe::5) by BL1PR13CA0223.outlook.office365.com
 (2603:10b6:208:2bf::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Tue,
 22 Dec 2026 09:06:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BBC.mail.protection.outlook.com (10.167.248.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 09:06:43 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 03:06:42 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 03:06:41 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 <timur.kristof@gmail.com>, <Lijo.Lazar@amd.com>, Jesse Zhang
 <Jesse.Zhang@amd.com>
Subject: [PATCH 04/11] drm/amdgpu: pass the unmap action to
 amdgpu_gfx_disable_kgq()
Date: Tue, 22 Dec 2026 17:05:32 +0800
Message-ID: <20261222090629.653594-4-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222090629.653594-1-Jesse.Zhang@amd.com>
References: <20261222090629.653594-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBC:EE_|AT6PR12MB025998:EE_
X-MS-Office365-Filtering-Correlation-Id: ccefe9d3-319f-4082-01fd-08df600ae5d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|11063799006|56012099006|10067099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: AR2xBv1J+SXIczavSViIAel0BCSYaTjhcQxklsRYwyJIgh5mmHFXWIeoAeZd3YBQyXD8esKNOqkaGH9i6z7kKUp3/6eWcf/eXjt5ZFW4kIjEuTDv5weMrkrfIYDpEZdbHzOgFTArHcN5WSXi/8uwlM0wDQVC0RWVrgCmdrB6yjDIGtMntdK/HJwE2HGTD+o4btFizGLZcUgY7mVgPbWC2Oo+eZGgMuylMzPuZatrQ6/cWQXnh1mtsGt7AsZE4rYDlpV36v852lzIBHOf44mELMsgQUhJQZOkOh/u/ftswqGKzoiQ7TwzEvl+UToDFJg6SrjVbM0/p2nckgfzgMlwjZTPgzr88i3RupNf5O/HRM/vfh9tPT8GM6thgLd6bthy1xskA3ctyTCjMVxW1wxFxZ7Hj/9ER9Zeomu4uw1h5CZnTqI0xbmkLiPkl/OoS3L6BWNFRoMbyEB9KObpclvhj8nuCqDFcctY2qlHsJzexYzOEsACZ80uBYN+OZq7sBkX8iaOGnpNgku5z0soJMXhaurTskcHpCaaSz6GKLJao15KPQxRKBpQRcKZzYcoK0XjtCt6+gYDQHMGwQR6zxtTMK7RJ9+FWRNC1FSzR9ON1Iyl131CS4SfNxaFwTHHAJnVR+2UO8lphofzRHr7/9v8bimMaHEe/D8VVGDQ3WT2PWve7qF60F89JBs+DikfnHbe
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SNyi6pwdzetfTDP0qpbkxoV2VH7aU6I70jYnaxL43J99qY/Qpeq8WykqNdRwcV1v2hhTvQti9zLfCvGwzvNx7XRYDuYRgdh4BhydqCI7t7cKQcLwDNG7RTE+He9VA4XIGYJ5hGqIeIyixv3C/+414Vey6cowvId1AxwkroSFd4gtmdn8gBrUU1DrWctW2pJuBKsVGpiU9tHx9k0SsOZHfN+BkAHGZ2U4j3cQINqNkYtMRfdp0atBkYhmDNN6GpSBD09zcAlLpsc90aP2aZTSgZ5g0l2bsT5M2G4rHY84vCYFYZnRNJjTN16ZunvDlsv+tRHwoEeWSChfnPznSuVjf06rMPKNTiAVc0v1b5W88IFCDv+X+yaEMJLc4TdWmqzc/el2+EkZXzEtNyEpgx6edz6RiTn3p4AOqdm+zKI4ewJ+ulRoUdSbL0RromKX2li3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:06:43.1244 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccefe9d3-319f-4082-01fd-08df600ae5d3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBC.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB025998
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

Pass the caller's unmap action through to MES and KIQ. Existing callers
use PREEMPT_QUEUES. This lets engine reset request RESET_QUEUES after
the hardware has cleared the graphics HQDs.

Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 7 ++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h | 3 ++-
 drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c  | 4 ++--
 drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c  | 2 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c  | 2 +-
 6 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index b355ff7fdf7f..aa40c1a2d57b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -628,7 +628,8 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	return r;
 }
 
-int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
+int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id,
+			   enum amdgpu_unmap_queues_action action)
 {
 	struct amdgpu_kiq *kiq = &adev->gfx.kiq[xcc_id];
 	struct amdgpu_ring *kiq_ring = &kiq->ring;
@@ -641,7 +642,7 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 				j = i + xcc_id * adev->gfx.num_gfx_rings;
 				amdgpu_mes_unmap_legacy_queue(adev,
 						      &adev->gfx.gfx_ring[j],
-						      PREEMPT_QUEUES, 0, 0, xcc_id);
+						      action, 0, 0, xcc_id);
 			}
 		}
 		return 0;
@@ -665,7 +666,7 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 			j = i + xcc_id * adev->gfx.num_gfx_rings;
 			kiq->pmf->kiq_unmap_queues(kiq_ring,
 						   &adev->gfx.gfx_ring[j],
-						   PREEMPT_QUEUES, 0, 0);
+						   action, 0, 0);
 		}
 		/* Submit unmap queue packet */
 		amdgpu_ring_commit(kiq_ring);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
index f941a7308990..f7377a66bb07 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.h
@@ -634,7 +634,8 @@ void amdgpu_gfx_mqd_symmetrically_map_cu_mask(struct amdgpu_device *adev, const
 					      uint32_t cu_mask_count, uint32_t *se_mask);
 int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id);
 int amdgpu_gfx_enable_kcq(struct amdgpu_device *adev, int xcc_id);
-int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id);
+int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id,
+			   enum amdgpu_unmap_queues_action action);
 int amdgpu_gfx_enable_kgq(struct amdgpu_device *adev, int xcc_id);
 
 void amdgpu_gfx_compute_queue_acquire(struct amdgpu_device *adev);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
index fb87fd059b3f..2c67dfa5a54c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v10_0.c
@@ -7444,7 +7444,7 @@ static int gfx_v10_0_hw_fini(struct amdgpu_ip_block *ip_block)
 		gfx_v10_0_set_powergating_state(ip_block, AMD_PG_STATE_UNGATE);
 
 	if (!adev->no_hw_access) {
-		if (amdgpu_gfx_disable_kgq(adev, 0))
+		if (amdgpu_gfx_disable_kgq(adev, 0, PREEMPT_QUEUES))
 			DRM_ERROR("KGQ disable failed\n");
 
 		if (amdgpu_gfx_disable_kcq(adev, 0))
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index a84c84786da1..a7a8f6bd05ae 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -4670,7 +4670,7 @@ static int gfx_v11_0_cp_resume(struct amdgpu_device *adev)
 			if (r)
 				return r;
 		}
-		amdgpu_gfx_disable_kgq(adev, 0);
+		amdgpu_gfx_disable_kgq(adev, 0, PREEMPT_QUEUES);
 	} else {
 		for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 			ring = &adev->gfx.gfx_ring[i];
@@ -4994,7 +4994,7 @@ static int gfx_v11_0_hw_fini(struct amdgpu_ip_block *ip_block)
 
 	if (!adev->no_hw_access) {
 		if (!adev->gfx.disable_kq) {
-			if (amdgpu_gfx_disable_kgq(adev, 0))
+			if (amdgpu_gfx_disable_kgq(adev, 0, PREEMPT_QUEUES))
 				DRM_ERROR("KGQ disable failed\n");
 		}
 
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index bba1b3493c6e..6ecb0dd4c674 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -3826,7 +3826,7 @@ static int gfx_v12_0_hw_fini(struct amdgpu_ip_block *ip_block)
 	amdgpu_irq_put(adev, &adev->gfx.priv_reg_irq, 0);
 
 	if (!adev->no_hw_access) {
-		if (amdgpu_gfx_disable_kgq(adev, 0))
+		if (amdgpu_gfx_disable_kgq(adev, 0, PREEMPT_QUEUES))
 			DRM_ERROR("KGQ disable failed\n");
 
 		if (amdgpu_gfx_disable_kcq(adev, 0))
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 5eacf1416e83..25f8e654221f 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -3747,7 +3747,7 @@ static int gfx_v13_0_hw_fini(struct amdgpu_ip_block *ip_block)
 	gfx_v13_0_set_userq_eop_interrupts(adev, false);
 
 	if (!adev->no_hw_access) {
-		if (amdgpu_gfx_disable_kgq(adev, 0))
+		if (amdgpu_gfx_disable_kgq(adev, 0, PREEMPT_QUEUES))
 			DRM_ERROR("KGQ disable failed\n");
 
 		if (amdgpu_gfx_disable_kcq(adev, 0))
-- 
2.50.1

