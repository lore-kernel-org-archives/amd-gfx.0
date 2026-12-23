Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5AF606A333
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XMLWjiOG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE4C410E9BD;
	Wed, 23 Dec 2026 08:07:59 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010026.outbound.protection.outlook.com [52.101.201.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 123E210E9BD
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:07:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zNYuhFUecAhKnwraO4YH2zRY613/u3s/ybtJUeXzzpfXELToC6fX9Y/IW1h10+KWiGa3ESECDof/6A0DIl820rflDhnZaobl3GdgcB8y1pV8kPBBtyXmSvS5ZJVDFFgm5x2lLazwFYKiT+VYVZWI9jDMKGl+RqqDj4miOp4QV9qOzHfSljV7roX8nft+tiZK0LwuASC+thAHFF9Lbd90gAemy8YbqinRi9XHWRXzOTvZBb0TkpPRMeeWDOl5Z2Ysd1X9ekRvviPV122huRBUwX37dPQTsxYLG7x7xI3r8Urac2dCuTcJmbThrLOMD3fSkNd2hVpSyxISqbZZCltpBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QXTBrtxmVj658Qgh5p4kOrxHKqErC1tkYN+QqtjgrSE=;
 b=XWo2Tw8H0t+m40je+TA2/UJ0P1WLpU9jBxiXSQxBaFgvWVmCJpu2yz8F/Xi929/zQmppCFP7IcS2dT1D4loYCM8H/001R6IGi4Hw6eR/5oUUiEaO8AfLJAKqaPwKFwGJ3/bMSQWgltsT9jzMGrk/+ofSjbJmpukxtXrg5/3MLXAEqEqSpFGCNoA6JwOuipbeX0KieMLqaBseFjY4EzQPElBZuxXPZvjVpJ2ID2EWGJrdUC6WAfiTuVLNnlJXUmWSz+PlVeViy4OGAjUeUum5+/05QA+UT6v74LPxNS8ICXjzJimaAJNYaS2KGz7KTz9cTTLyzfx8hA5ifOTAeCGtnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QXTBrtxmVj658Qgh5p4kOrxHKqErC1tkYN+QqtjgrSE=;
 b=XMLWjiOGCPpGqDquWNXw/UpxfDcW2LJQ7I4OCHNjxqobQQZ7rMpCbua1fJbBQj/JVVYdOfIlYPRxKYTSniFRjErH88r7PInzK+XZAgB+rtuTmcnbcRhDeKvml7wxwU2OkvfqWtIiuxteHSFEC+f+bZiFDI5XJCaXyANR8sxHzqM=
Received: from BN8PR04CA0047.namprd04.prod.outlook.com (2603:10b6:408:d4::21)
 by CH3PR12MB9344.namprd12.prod.outlook.com (2603:10b6:610:1c8::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 08:07:50 +0000
Received: from BN1PEPF00018549.namprd05.prod.outlook.com
 (2603:10b6:408:d4:cafe::ac) by BN8PR04CA0047.outlook.office365.com
 (2603:10b6:408:d4::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 08:07:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN1PEPF00018549.mail.protection.outlook.com (10.167.248.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:07:50 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 02:07:50 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 00:07:49 -0800
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 02:07:48 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH 2/2] drm/amdgpu/userq: avoid deadlock with GPU reset on queue
 map
Date: Wed, 23 Dec 2026 16:07:26 +0800
Message-ID: <20261223080741.1001806-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
References: <20261223080741.1001806-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018549:EE_|CH3PR12MB9344:EE_
X-MS-Office365-Filtering-Correlation-Id: e4001b98-0117-45dc-d26d-08df60cbd6a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|36860700016|1800799024|56012099006|11063799006|22082099003|18002099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: QKkmaOZcmwjbBxfzW6VCDWFhr39Qd5nUrSMX1NAFiG1c+0NYgb3R7mHeuwEFBi6lO45R7VGghAXJcvRf8vEMfLLCqhgcVSLMkHBHNqDpXIQPxp44SWZJ04SMHYMaCw8LASNRNDxV1Z67cmsZW7Hzg38YabjFm6qEdyaJuhQ69VRHxTBw7fKJpVfmFcpDfOgIIM5JSggkd4WBvKaPki+++Mh7oRlNczgDwGgusZ/2QW5TTvL1PJD1SEN/aijEw40PjiwJVXQZ4WPG45ICmXz1FF4hIW7rJWzBgkDBPxOMtQ54LmmEELwP4mAVDkACIMWImi8R5GMkWlakmv3SUz3kjZnqos735cBGTiBvYtHCjwjyNU50lDjkcknfRPNp2ITg/fYIfviI53ctHbpbTvMvOUIBGB8/nQkd/oRRrL73WvbNVBiJ0tFHeIYQgfmk7dGW61UjgE4KiTkqms4EEsLc5UFCk/WmoSjiQ6Y+ZmxwsisHDy6BXbPgT3h57LTx16ywUsR/R2dBeYkLsYIWG7Sanju7a8o0E1LboZUyvFCjzG1NP2Clxum4BTxtPoH0/LIWtQWd9zXeVvGgK20vR7jmNuvZmxJ3j7nvadC1SJNDu4cnPvpq0OfrG6PXV9ssRCwxFXz4UCDPkjgrmDGYIhtj+GKhBVhctlxFdgpgE8ELH18x7wv1qcNJrFeo66h1Gf1l6UHCwmIW43AUFc/qlvJOqw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(36860700016)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wL36Uj2MIatNN7whZCEz98Rvei+t7OI984oQuZD9N8o5ezeJDkn6H0Lmfd7OjwquIABh+WhJ/Nwx/tO+Lx7tLnBsCTzNNqai6YyDtqVy3GscDbK9IXKqXaAKRrqzSeMhMmhJ/P1YbuUJfRTDfHRb1Fbert1/9EwcOJ71/Ca/lNNiAJ7SyLkZWSizTT44NMBan/wIcU2SBpSJkweZapTEd/3+SYhbSPtaMlPxiDcMazIZ1XeyMGzoJ4fdY/Mku8+RfqceYt+hpOKZkijcR6mRKXKYxzV8SU8zdEQofA58jbthyYPPGmwWeSfFiB4QJYVLCPPdWNpVlb433pnUHwFYDdDKW4lFX8L6+Ti4IcyFib+Mh6B9nrWu4hU0gqO47XZzLZ2JWgRKaOFY/xCNx0+XwMjaRDiLiVoIGr4B7wZEydLBE3aS8QiwrieKUGqwp45T
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:07:50.5327 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4001b98-0117-45dc-d26d-08df60cbd6a5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018549.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9344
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

Queue map can deadlock with GPU recovery through userq_mutex and
the reset-domain semaphore when isolation is enabled.

Use down_read_trylock() in map callers. Return -EAGAIN from CREATE,
retry eviction restore through its fence worker, and wait outside
userq_mutex before retrying resume.

CC:Prike Liang <Prike.Liang@amd.com>
CC:Vitaly Prosyak <vitaly.prosyak@amd.com>
CC:Alex Deucher <alexander.deucher@amd.com>
CC:Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 48 +++++++++++++++++------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 927c0ba74826..382f535a45e5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -410,8 +410,7 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 		adev->userq_funcs[queue->queue_type];
 	int r;
 
-	/* The reset changes the queue state and the MES is unusable meanwhile */
-	guard(rwsem_read)(&adev->reset_domain->sem);
+	lockdep_assert_held_read(&adev->reset_domain->sem);
 	if (queue->state == AMDGPU_USERQ_STATE_UNMAPPED) {
 		trace_amdgpu_userq_state_start(queue);
 
@@ -779,12 +778,17 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	/* Update VM owner at userq submit-time for page-fault attribution. */
 	amdgpu_vm_set_task_info(&fpriv->vm);
 
+	amdgpu_userq_ensure_ev_fence(&fpriv->userq_mgr, &fpriv->evf_mgr);
+	if (!down_read_trylock(&adev->reset_domain->sem)) {
+		mutex_unlock(&uq_mgr->userq_mutex);
+		r = -EAGAIN;
+		goto clean_mqd;
+	}
+
 	r = xa_insert_irq(&adev->userq_doorbell_xa, index, queue,
 			  GFP_KERNEL);
 	if (r)
-		goto clean_mqd;
-
-	amdgpu_userq_ensure_ev_fence(&fpriv->userq_mgr, &fpriv->evf_mgr);
+		goto unlock_reset;
 
 	/* don't map the queue if scheduling is halted */
 	if (!adev->userq_halt_for_enforce_isolation ||
@@ -794,11 +798,12 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 		if (r) {
 			drm_file_err(uq_mgr->file, "Failed to map Queue\n");
 			trace_amdgpu_userq_create_end(queue, r);
-			mutex_unlock(&uq_mgr->userq_mutex);
-			goto erase_doorbell;
+			xa_erase_irq(&adev->userq_doorbell_xa, index);
+			goto unlock_reset;
 		}
 	}
 
+	up_read(&adev->reset_domain->sem);
 	atomic_inc(&uq_mgr->userq_count[queue->queue_type]);
 	mutex_unlock(&uq_mgr->userq_mutex);
 
@@ -820,8 +825,9 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	args->out.queue_id = qid;
 	return 0;
 
-erase_doorbell:
-	xa_erase_irq(&adev->userq_doorbell_xa, index);
+unlock_reset:
+	up_read(&adev->reset_domain->sem);
+	mutex_unlock(&uq_mgr->userq_mutex);
 clean_mqd:
 	uq_funcs->mqd_destroy(queue);
 clean_doorbell_bo:
@@ -1014,6 +1020,15 @@ amdgpu_userq_restore_all(struct amdgpu_userq_mgr *uq_mgr)
 	int ret = 0, r;
 
 	mutex_lock(&uq_mgr->userq_mutex);
+	if (!down_read_trylock(&uq_mgr->adev->reset_domain->sem)) {
+		struct dma_fence *f = amdgpu_evf_mgr_get_fence(&uq_mgr_to_fpriv(uq_mgr)->evf_mgr);
+
+		mutex_unlock(&uq_mgr->userq_mutex);
+		/* Rearm already installed this fence. Its eviction will retry restore. */
+		dma_fence_enable_signaling(f);
+		dma_fence_put(f);
+		return -EAGAIN;
+	}
 	/* Resume all the queues for this process */
 	xa_for_each(&uq_mgr->userq_xa, queue_id, queue) {
 		if (!amdgpu_userq_buffer_vas_mapped(queue)) {
@@ -1028,6 +1043,7 @@ amdgpu_userq_restore_all(struct amdgpu_userq_mgr *uq_mgr)
 		if (r)
 			ret = r;
 	}
+	up_read(&uq_mgr->adev->reset_domain->sem);
 	mutex_unlock(&uq_mgr->userq_mutex);
 
 	if (ret)
@@ -1512,18 +1528,28 @@ int amdgpu_userq_resume(struct amdgpu_device *adev)
 	unsigned long queue_id;
 	int r;
 
+retry:
 	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
 		uqm = queue->userq_mgr;
 		guard(mutex)(&uqm->userq_mutex);
-		if (adev->in_s0ix)
+		if (adev->in_s0ix) {
 			r = amdgpu_userq_restore_helper(queue);
-		else
+		} else {
+			if (!down_read_trylock(&adev->reset_domain->sem))
+				goto wait_for_reset;
 			r = amdgpu_userq_map_helper(queue);
+			up_read(&adev->reset_domain->sem);
+		}
 		if (r)
 			return r;
 	}
 
 	return 0;
+
+wait_for_reset:
+	down_read(&adev->reset_domain->sem);
+	up_read(&adev->reset_domain->sem);
+	goto retry;
 }
 
 int amdgpu_userq_stop_sched_for_enforce_isolation(struct amdgpu_device *adev,
-- 
2.50.1

