Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D072606A32C
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 20:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HMVNI7BK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9FEB112BF0;
	Thu,  3 Dec 2026 20:55:40 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012039.outbound.protection.outlook.com
 [40.93.195.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BB90112BF7
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 20:55:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AHCOiIdZ7ltoFKfbdh29QHRzjUkTCnJC5IelzcN4rAhalk7P7VT25b5ldandQd+OODdvBc2wkkMfhNn946wivuj+RPwPrYFICdvAMSA9FggCVsfVKVxwnp58GIZwF2dwqqjt6IwR6KBdQ6X1Z7ySI6XEJXbyJIn3pZLKAnkLK4XcTxF0cGTstVpytMjz2ikdmZRoy69DHxFRZkAHPWPV0f2tdWEMHSGbGpeQNbmnJpvN4RcJtxlrzckzKTVfx6vYa1LYI3y4AXtHidr2M3hZHIGF2KrbNz+6oNsQgXMHPkezMULqXV8sbxYeRG25ODdhNfzefk2dvJKy1uwB/BzdPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m0P9kaMdEU3VDwSYBstvMi7k1E4rmcXHSHAs1/Fl0/M=;
 b=ecKVC26USsxyVITaDbtuYEYCpEfS+QLdR2lvrlkVr7u5I/exOJhKVoZUX/r15DEQvSiPOfieXiA2h7KDqjfdIEvxfJYbExCqJwnDAi46oItax0dQN3yG86uh3oag4h7WO/PWQvGe3CuaBH/nXFO5+E8TL0hq5mnweqLDK3CzKzBIAbclwIpkuQtqHq0LSHV0aBNXWks6EgLrudQFV9NLo8DD3u5meuLUSxwYdrlm+NZuC+K4N4v45EZfcNnYb+aEOvhtNonF67hp4b7a9iyEbLCbOuSlnQSPJRQCPUuWZdMSL9osNSRcyYP/V2/ybQ/2vWPgTZmaI5fP2EYoXiRSZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m0P9kaMdEU3VDwSYBstvMi7k1E4rmcXHSHAs1/Fl0/M=;
 b=HMVNI7BKCQixT/kqLmPRsUaDt7CPNvf6kPYY3/U/XPqNkSicNkqrUpZLbHBleTIejNYqwcgaCeGjEV7ohW2n/BGkPzIggIbd88PD6I4APi2Hy7M5qy46m2X7un0Au8jKk2Wc5W9laoCSu875N3sYMd0VVGUk7+jIQChf8muV8os=
Received: from BL1PR13CA0170.namprd13.prod.outlook.com (2603:10b6:208:2bd::25)
 by DM4PR12MB6157.namprd12.prod.outlook.com (2603:10b6:8:ac::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:55:28 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:208:2bd:cafe::6d) by BL1PR13CA0170.outlook.office365.com
 (2603:10b6:208:2bd::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Thu, 3
 Dec 2026 20:55:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 20:55:27 +0000
Received: from 0yonsun-linux-dev.amd.com (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 14:55:26 -0600
From: Yongqiang Sun <Yongqiang.Sun@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: Yongqiang Sun <Yongqiang.Sun@amd.com>
Subject: [PATCH 2/2] drm/amdkfd: drop process lock in kunmap signal BO
Date: Thu, 3 Dec 2026 15:55:13 -0500
Message-ID: <20261203205513.62261-1-Yongqiang.Sun@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|DM4PR12MB6157:EE_
X-MS-Office365-Filtering-Correlation-Id: bbe2b3f8-dea1-474e-45ba-08df517fc268
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|18002099003|10067099003|261026140227099003|11063799006|261028144727099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|56012099006|261022105027099003;
X-Microsoft-Antispam-Message-Info: acNyNBFIAYLkwiJ9x9R+kVkTvQBVmp7Dkw2PQiWZ6o0At4EqTyy5V6EDsYfl4eOcOHm5aL/fDhhg5O+jVAynJaRS0wS68X5LUvW+HHjhVKMqgNqu6E8NBmfixTsvRkvJ0WVdXnExekjlziyCq2zpFOw3egmkfG+UWQqqK+HJB2OVIY900KUL2uwMNHpQuOH5D2mXi3cUkWpNo0oCC9ydA71jx7+h5JL74JtPAdLxThdW7ntThxvQ9ZViJTtL0BkS3b2g3p5Bi31F+CL7IH5KLpNv3RRTxDjqnPhMIgwS6yLtzDBPSPNKeKGh0b1n0Id7+wyAvITgex5zl/Tfa1yJsxdSdfh1VWPS4dVThpn2jcG4He/7kcgjjT3ZM5Xnmz3ypxn7iEJs1ryzzif7zu0aWtJbavGFs4+8nNeLDR9rTmsojwDQUsXfcjRjcThKtOErD8cxqx3s0qE7wOlgK5g9CKN4/LcvtERrdfC3GlYWigv2iW+49zN8anrZ0GYTlGVrT+Gh6U+AYUmRevfPGl8nbl1o5QVM9t0VmmlFWXU6wM2DoofelezcI0dY04du45PSTx6aH94WEQcvXrTtZM5nBQgTUz//wrgUUFMKT5D22eWSnWWwtuvQ4NP5wGeVKJ1rBrsR+1w1vy26OhiY0gdVxnicPsIjdRrAv1fI215zPkaliPnWmEdjfTU0RkeiC4kp8GRCv9inLV880p5fVUzGcw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(18002099003)(10067099003)(261026140227099003)(11063799006)(261028144727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(56012099006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Sr5V0eSbE91f177pCrxuToOamQuxOLIVvzgF2GLY2aViGYYt+S70OdSOkj10UMKopFS3P/CX2/IlNLTc+xJrAkwlsgUN5SPZcmsi63kjTxEay6MdbzTp7NphdYJbfRkobGObAEoBRBmuohMNIWMWP9RdVoWbHfgvcURhHmHGG1b+DOaI1CeBePtBPxvy/AY4zS57oPXe5kYbAWx3tCHrvfsWFFGNdnWZNUSeE2/Z8OW5+s7DdFJGRITF9/SS16qS5UpMHvM3Hl7RBjat40hgfqD5IsiZaLT1lgEVODuoSvuUZ9D/LqX7O+7vB8xbfg7wd4K7JRINoir2MkK1eLNI0nJf/rzkxg95PZLzmf64ZW1Su22TGhkxtbtdX6dYtHJCV2FE8dqeTi/LapSR4zrBb8C2wq/JyZZFrruSVUIGbpFJzmxcOeS551AWCzvqiVGh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:55:27.3844 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bbe2b3f8-dea1-474e-45ba-08df517fc268
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6157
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

kfd_process_kunmap_signal_bo() is only called from
kfd_process_wq_release(), after the last reference to the process has
been dropped, so no other task can reach the process. The caller
already states that no process locking is needed. Holding p->mutex
here means a task that died while holding it would block the release
worker forever, so remove the lock.

kfd_process_device_free_bos() ignored failures from
amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu() and
amdgpu_amdkfd_gpuvm_free_memory_of_gpu(). Log those failures so a BO
that cannot be freed is visible. The handle is still removed as
before. A failed free leaves the GPU VA mapping in the VM, so this
change does not fix the stale VM pointer that can follow.

Signed-off-by: Yongqiang Sun <Yongqiang.Sun@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 0a76ae0768074..aabefc092441e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1114,6 +1114,7 @@ static void kfd_process_device_free_bos(struct kfd_process_device *pdd)
 	void *mem;
 	int id;
 	int i;
+	int ret;
 
 	/*
 	 * Remove all handles from idr and release appropriate
@@ -1126,12 +1127,23 @@ static void kfd_process_device_free_bos(struct kfd_process_device *pdd)
 
 			if (!peer_pdd->drm_priv)
 				continue;
-			amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
+			ret = amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu(
 				peer_pdd->dev->adev, mem, peer_pdd->drm_priv);
+			if (ret)
+				pr_warn("pid %d: unmap handle %d from GPU 0x%x failed: %d\n",
+					p->lead_thread->pid, id, peer_pdd->dev->id, ret);
 		}
 
-		amdgpu_amdkfd_gpuvm_free_memory_of_gpu(pdd->dev->adev, mem,
-						       pdd->drm_priv, NULL);
+		/*
+		 * On failure the BO is not freed and its GPU VA mapping stays
+		 * in the VM. The handle is removed anyway, so the BO can no
+		 * longer be reached from this process.
+		 */
+		ret = amdgpu_amdkfd_gpuvm_free_memory_of_gpu(pdd->dev->adev, mem,
+							     pdd->drm_priv, NULL);
+		if (ret)
+			pr_warn("pid %d: free handle %d on GPU 0x%x failed: %d, BO not freed\n",
+				p->lead_thread->pid, id, pdd->dev->id, ret);
 		kfd_process_device_remove_obj_handle(pdd, id);
 	}
 }
@@ -1146,25 +1158,21 @@ static void kfd_process_kunmap_signal_bo(struct kfd_process *p)
 	struct kfd_node *kdev;
 	void *mem;
 
+	/* Called from kfd_process_wq_release(), no process lock needed */
 	kdev = kfd_device_by_id(GET_GPU_ID(p->signal_handle));
 	if (!kdev)
 		return;
 
-	mutex_lock(&p->mutex);
-
 	pdd = kfd_get_process_device_data(kdev, p);
 	if (!pdd)
-		goto out;
+		return;
 
 	mem = kfd_process_device_translate_handle(
 		pdd, GET_IDR_HANDLE(p->signal_handle));
 	if (!mem)
-		goto out;
+		return;
 
 	amdgpu_amdkfd_gpuvm_unmap_bo_from_kernel(mem);
-
-out:
-	mutex_unlock(&p->mutex);
 }
 
 static void kfd_process_free_outstanding_kfd_bos(struct kfd_process *p)
-- 
2.43.0

