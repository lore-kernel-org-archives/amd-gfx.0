Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF13606A335
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 09:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UlNiamW3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA01B10E032;
	Wed, 30 Dec 2026 09:52:12 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012054.outbound.protection.outlook.com [52.101.48.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A08010E032
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 09:52:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X/yNq4BdXQY94d0i+56L3QvcdH63TE5LcqmkR6Qp5fRX/kU02MhD99qbTnQ0570UJNayl2/tPgEDU8zuYTNL596BMPe0D8FAOB3sry2UyUpT//TugOgalLbaTB7fOta4I5DZvRTBy2EDGiUIAyVyMPP388PejXq9Hfm0gU+3vXyCYlzbVujOlzPY0kngNAHTkfpLQaIa6q5zHkDXfOtDEraDZKD6Kz68fCWya+4GIOHUyhaFW/MRtQIs2TJF4YodlVYluwua16bSE23pn1P34t3pwV+9wGBQ7vFY1oPkeX7aw5u3MD4QCuaQ1MjdyfxpxJOfOx9AFop6iqUPptZk/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZPR65Z9HJrKJ7OKycNBnEgoKUkftgI0R5MCfafn0VJk=;
 b=rd5nxr3fun+iUrNzMaNhCGhlnz3l43GFFA8TKtTkIGFnGOthykqKcXpZbY1OVfZIxTs3rpkm8rBA8QRCxSeViIAorOBfYm/a3e6D/fEjqeWfF2WyqBi9IIgX9oXsjPVdCPdpWN+iz8Kizt60jDme74s0OhJgoeeR7/BMwXeZaBEhF2dTRHXSSqhd7r3PXHRSgQpPvQDGiqAYo4tlBrfObKRiv9llO3yEkMzqPrPNDmW8YV9zM9AEdafWqKv+wbe+uG3hZtZWgaSn8pGvdfz1LGmPaGYw4AS5MhHs7P8LBRTYKpbNzTTge0wPNfTOhfi1R/6PfmXz7GBwswSdtuonBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZPR65Z9HJrKJ7OKycNBnEgoKUkftgI0R5MCfafn0VJk=;
 b=UlNiamW3LlQ/rCAs+qI2bvsfS3uFRnXEm1h8A9I8luosvqqcN6xnQ7YYUNETO2cWDe9cEUSCYqIBUzW2Rp2fLmHwR/oKCEGDtU3BdjZ+jA3eYyyk1zWCPbCyABtt7lZA6MW6AZJD/O7rMT7GEFaYZOJYq+kkjdMUvxhCT4AADHM=
Received: from BN9PR03CA0390.namprd03.prod.outlook.com (2603:10b6:408:f7::35)
 by DS7PR12MB9550.namprd12.prod.outlook.com (2603:10b6:8:24e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Wed, 30 Dec
 2026 09:52:01 +0000
Received: from BN3PEPF00022BDA.namprd03.prod.outlook.com
 (2603:10b6:408:f7:cafe::71) by BN9PR03CA0390.outlook.office365.com
 (2603:10b6:408:f7::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 09:52:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BDA.mail.protection.outlook.com (10.167.248.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 09:52:00 +0000
Received: from amberlin-dev.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 30 Dec
 2026 03:52:00 -0600
From: Amber Lin <amber.lin@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Gang.Ba@amd.com>, <jay.cornwall@amd.com>, <alexander.deucher@amd.com>,
 Amber Lin <amber.lin@amd.com>
Subject: [PATCH v2 1/2] drm/amdkfd: Fix hqd_gfx_clean_fault in multi-xcp mode
Date: Wed, 30 Dec 2026 04:51:30 -0500
Message-ID: <20261230095131.3790766-1-amber.lin@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDA:EE_|DS7PR12MB9550:EE_
X-MS-Office365-Filtering-Correlation-Id: 68d35ab2-aa3c-4190-bbbd-08df665a8d19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|261223233116899003|376014|82310400026|18002099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: E9rlEEefJ6EdS286RL1SJz1ndnu6hDSvxyJF5aEq5BGZEn+Ir/EDnB0y+4anCjfCu7Jpne5Rbe0k7T+aWGqGM2RQ9QzVthYI063UEI7Ax9qP5C43+mQJ5nRI0Uk/OGsyBTPi2L1q20E4vQmC5ScNWVvu2XAjqazx2PBrYXnP9xqYcKCu4Wty/K5Fvm4lu/GbZLPycDnLXEZNbUFcrCjbFzt4m0TZnTCB+eRzml2uTVGYOkxWzlsKTAGtUTVvPvTjbUm0kTxlXC4fute5/AG8MalGWl079s2QsexrIKaXpSN91u6QsS2xk3WEgZhLZkaVmJadYCpCXuUEoFlL749EYUCHDBwiKl/sn1B+d5rRGJF4tNRuecWiIiSByivyLshSBjIj6pXpYBJuwlxDaoF/93gKzsVyZqwKpi8gpf1XrRSpT6vaRi5IiY6sqkeqWDpE1UcurOmWz7d1VpiOnINd+q0WTmKAuYEDdG4yDK3ptGJF3jalMYVk+bb8rx0GeHCHc/Sw4p4x0NmLGcaui3TjpJibRMqZvPnmAJqpFQxsPmUk3EIOz+JEYKpMluqgH+lwXa/SzB15vagB5tBz9JNT01jP09j3oRvaN6a8lOHHY6K8lmj7lcNfv1RW85uBDfsUFkRV+jbci/7SnexUGzx+V+do0RhWe5aNg5ds5bB9BKBaPfauqucTteac72NN/pNwg8mR6H7DDhngwPYvam5+8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(261223233116899003)(376014)(82310400026)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /l552qf9VmlWgZ7TeQNB7ZUq0F/MhwkFHl3xkjKMYszOIyXAbLWU0/2POnldRYj1mCy/YOU5jYbBnAvSLnE1DD8Ge5zQHwWkppaaf7Ngf51dHK0sASrFX/Hr4zEBiwURK0tyW7toYgIMPbo9sMBTClYO5qEWMbYN2lx3fFgsY3cySYCxXptmk26nKxpJjXAcdqXDphI3Nf+ys/6l84IHXcz9dVZUeoZgNYgtKtkZDB1u2kF38Q1V/F16w9Hs3730A1kb0hun88VqKRKFMxKqDwP8Ie21lHN22E34fNjci9VwuMQMBlijvR9mbSSitfzS5UkwICQXh1rqL2taPyQrqnyJujd1lmSlSQN8dMRoUbkz+AoPF4xyrUJWK7aVOJ6LYsBdxXjXlGyWLWR8JLs4xjtuDn/gUdXxzB0o5g8ULwSm9z7AWKLy+o3+mGlQTnze
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:52:00.9819 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 68d35ab2-aa3c-4190-bbbd-08df665a8d19
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BDA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9550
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

The GFX9 fault cleaner shader is run for every XCC of the device, no
matter which KFD node (partition) took the fault. On multi-XCC ASICs
with multiple compute partitions, the fault cleaner shader should only
run on XCCs owned by the KFD node who took the fault.

Pass the node's xcc_mask through hqd_gfx_clean_fault() and clean only
those XCCs.

Fixes: eb5fa6f22cdb ("drm/amdgpu: Run shader cleaner on all XCCs on faults")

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

