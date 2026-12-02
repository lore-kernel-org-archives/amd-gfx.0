Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BFC606A32C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 03:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MEVjHBzh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 873DE10E152;
	Wed,  2 Dec 2026 03:09:31 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012042.outbound.protection.outlook.com [40.107.209.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84C1010E152
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 03:09:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=deAIeFTC4wqDW8UBwQFHXcxk6K+Abh4YvtCLt/3y1k4PLdZLeOVRFoWxLBFuUUhfyA6NVWt3ImLLxjJsdOl6bwC1fzxU5iPlkTH90Z542z+oSn6ZEd/ft5qGWZ+aImUEpPFZ1Uw1YWbgC8LqVuCVMIAwnxcLjf42wwlWYyHMTdm6Wk+kmgJgPPU5HURu+nJlWsqCymz8XsfwrUNvVsMDIYSKYnWlHfsuQDsFH6hmxSA1hzTZInyJ4LNAc4KxZyFhyCR3kQGrEMESPcdlOXPeO0fAlsAvy++oWeDD4DAI4nt8sDMKaQUhmR2eQCAN3yeu38APHT+4u0BMqMPHsPKkog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tpQF6RGG8hmlvt2r4kpsmdGgnpyBl4p2ioPduPiyKOk=;
 b=fQ/9gjGIDeH6oXQHftXLjunJgnd4OXeQTmtIZqrBObIKelZcAve26eO8wGBiUcMYCTzPaCOpfreUEiO2qRfpb1E5tlLJbQsviQLL7BWLqaQlyTeT3Y13Z36XZiHfXnf4CfmEbRltnfG7N9n32Y2VwAwDsjueuVksMR8/bm956VftPSbtIt8XR8dOi/xSFyATPOkEvJm2RbPolBy51ULozNY8lGkP8RmGx/iELqs+W66an7OObaEkz7RRM27H3sEggoxkyDtJEhmmhQdu+QzGa0pN9e8mO6TVGc50zuX3GAB21JNGdg2Fr+CHb4QfPbjoEgAYPAfN6aib9QAq72LTQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tpQF6RGG8hmlvt2r4kpsmdGgnpyBl4p2ioPduPiyKOk=;
 b=MEVjHBzhQsbwoC8JCVr8+y0jztHF5LKTTgINbUJ475t32Av1QOf9PSbTlLUTLieaK7nnhi6lHS13XctQxpNr7PGgOzEgADWThW0Ica/AXRORq46V0R3sAVfD3w+SdO4C7bjStH7HoXiY/fwHUxTP59sIybCPVDz1NxEZQ830obU=
Received: from CY5PR03CA0011.namprd03.prod.outlook.com (2603:10b6:930:b::23)
 by DS5PR12MB488438.namprd12.prod.outlook.com (2603:10b6:8:47c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:09:22 +0000
Received: from CY7PEPF000000F1.namprd05.prod.outlook.com
 (2603:10b6:930:b:cafe::73) by CY5PR03CA0011.outlook.office365.com
 (2603:10b6:930:b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 03:09:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F1.mail.protection.outlook.com (10.167.247.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 03:09:21 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 21:09:21 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 21:09:14 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <amd-gfx@lists.freedesktop.org>
CC: <Alexander.Deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 2/2] drm/amdgpu/userq: tear down the user queues of an
 unplugged device's file
Date: Wed, 2 Dec 2026 11:06:49 +0800
Message-ID: <20261202030907.3918643-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202030907.3918643-1-Jesse.Zhang@amd.com>
References: <20261202030907.3918643-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F1:EE_|DS5PR12MB488438:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b4a676e-cc16-4885-e26f-08df5021a98c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|56012099006|261009223327099003|261009221727099003|261009221227099003|261009223027099003|18002099003|261009220027099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: iAcVDJxAGVXlByI/I/LYQYohNQEF0QITeFNn9HFEeqoX8fqqsFIQLlLT0IeQi9/8vXBKhFtclQq6xpiX8KXobkgaZ1GQCljyxFjYQltvGxqeVasyjF8gdHNsSVUCoomNB6FPtozUrK6I2S3NALTnvU1JVoM/9doHFW3VwY/1V/NqhY/fIIZBSlWhpsj67Fx0H2b4m01V0qQnaqKwt88vg114kU4o8+y1XGfVF15JivfMESsr8Y+ESZo4I36Y1p1wjN7UHo6S9S3S2WEt7oUOjfKY4vIFRZNG/WWK9oL3BodWETP2w005V0dJ6j3nK7yszMC9LHSeH2XDVMiim1/8mfwqVbfCdIypeNF3mpw7s0o+8W0+05DBnPbBlw/4dIPZ4bEwOdG1fTcdIiIrj1jHEkYICbMKV1UJ74+BnYl0K5K8f0uDRJ/Y5E0FfLg86BgN5W51pHCcTxB+ORVRvgKzEryIHsP97SpdvRTTsHldYn/LSOAkSbPwVCz4PI1KTd2tByZpL4hxj5qFNHghRi9EGEJJ305wUr0qosyz0YA7H5leeJWrb9l45SF1r/pur7igklJtcN1Eg8vpXr5j/0pbtU7U2OACzqsU51rj/yRzsTZQpnobPglVPhy4ttckx2hnyPstsJqf+NKVnOTPuPzC9F+S2gIZcreK0EQCPwScK4ORoT77/KnK8v7wE+hcQ01MSWIlzuzESwCMoCoPdpoRaA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(56012099006)(261009223327099003)(261009221727099003)(261009221227099003)(261009223027099003)(18002099003)(261009220027099003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4UGIlaNQivEjSGrrbHu82AxxCtrY341HsoJFFfYz0wL4d4SAKXkNe1WUj+w0BMa4WoMCRUEnTToK/iV1njNgCaBcLa8p3gMngcxUVzU1PxDNcNBqvWn7ssIlW60UznKQiej1YCi9nGnfOZ2rm9i4YBXu4I1tbHlZTy8kNv5U0fU3hgHGVJFPlNF5P+x9+fu4BjSUgwR+ub69zGQCXsYh8B+7WlKCyLZw5bbhWQpSHdqo+wogde+OJBoz8+XEUnKAOG9GFiqcjvZGjvCdd09qnkwnmmYaVK9yDD7j9Akg4KiOu5/LiKn+jElyaoxSK9Miu0mn7OelKz3j++OXVTgo8UVh8zCY7E6Ki/AIfXzQVcXgpPG9aJdeWOFP1ITpcQQHv2LRdTjQQIeIgO9EXN63zybrEsg9KgqacCrkqSJE1uWIwtwt6LsL/8z4UN9aDHOO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:09:21.7771 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b4a676e-cc16-4885-e26f-08df5021a98c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY7PEPF000000F1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB488438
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

amdgpu_drm_release() skips the user queue teardown once the device is
unplugged, but drm_release() still frees the DRM file. Its queues and
resume work stay behind and use the freed file. A process with user
queues which exits after its GPU was removed hits:

  BUG: kernel NULL pointer dereference, address: 0000000000000158
  Workqueue: events amdgpu_userq_restore_worker [amdgpu]
  RIP: 0010:drm_exec_lock_obj+0x2a/0x1c0 [drm_exec]
   amdgpu_vm_lock_pd+0x26/0x30 [amdgpu]
   amdgpu_userq_vm_validate_and_restore_queue+0xd6/0xa10 [amdgpu]
   amdgpu_userq_restore_worker+0x9e/0x170 [amdgpu]

Always tear down the per-file user queue state after unplug. Attempt to
unmap the queues while the hardware is still accessible, serialize
against queue destruction with the reset domain lock, and prevent
subsequent queue mappings.

Complete outstanding user queue fences so teardown does not wait
indefinitely after unplug. Queues that fail to unmap are marked as
hung and are not mapped again.

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc:Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc:Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Fixes: c31f486bc8dd ("drm/amdgpu: add to custom amdgpu_drm_release drm_dev_enter/exit")
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c   |   7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c | 100 +++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h |   1 +
 3 files changed, 93 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 2a8614269984..dd5ef62ab934 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2575,6 +2575,7 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	amdgpu_xcp_dev_unplug(adev);
 	amdgpu_gmc_prepare_nps_mode_change(adev);
 	drm_dev_unplug(dev);
+	amdgpu_userq_unplug(adev);
 
 	if (adev->pm.rpm_mode != AMDGPU_RUNPM_NONE) {
 		pm_runtime_get_sync(dev->dev);
@@ -3004,16 +3005,14 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
 {
 	struct drm_file *file_priv = filp->private_data;
 	struct amdgpu_fpriv *fpriv = file_priv->driver_priv;
-	struct drm_device *dev = file_priv->minor->dev;
-	int idx;
 
-	if (fpriv && drm_dev_enter(dev, &idx)) {
+	/* Per-file userq state must also be cleaned up after unplug. */
+	if (fpriv) {
 		amdgpu_evf_mgr_shutdown(&fpriv->evf_mgr);
 		amdgpu_userq_mgr_cancel_resume(&fpriv->userq_mgr);
 		amdgpu_evf_mgr_flush_suspend(&fpriv->evf_mgr);
 		amdgpu_userq_mgr_fini(&fpriv->userq_mgr);
 		amdgpu_evf_mgr_fini(&fpriv->evf_mgr);
-		drm_dev_exit(idx);
 	}
 
 	return drm_release(inode, filp);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 6c5354cc7826..2bef09a866b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -103,6 +103,9 @@ static void amdgpu_userq_mgr_reset_work(struct work_struct *work)
 	if (!amdgpu_gpu_recovery)
 		return;
 
+	if (drm_dev_is_unplugged(adev_to_drm(adev)))
+		return;
+
 	memset(&reset_context, 0, sizeof(reset_context));
 
 	reset_context.method = AMD_RESET_METHOD_NONE;
@@ -139,6 +142,13 @@ static void amdgpu_userq_hang_detect_work(struct work_struct *work)
 	if (!amdgpu_gpu_recovery)
 		return;
 
+	/* Not while or after amdgpu_userq_unplug() handles the queue */
+	down_read(&adev->reset_domain->sem);
+	if (drm_dev_is_unplugged(adev_to_drm(adev))) {
+		up_read(&adev->reset_domain->sem);
+		return;
+	}
+
 	if (queue->vm && queue->vm->pasid) {
 		ti = amdgpu_vm_get_task_info_pasid(adev, queue->vm->pasid);
 		if (ti) {
@@ -166,6 +176,7 @@ static void amdgpu_userq_hang_detect_work(struct work_struct *work)
 	} else {
 		gpu_reset = true;
 	}
+	up_read(&adev->reset_domain->sem);
 	amdgpu_vm_put_task_info(ti);
 
 	/*
@@ -351,7 +362,7 @@ static int amdgpu_userq_restore_helper(struct amdgpu_usermode_queue *queue)
 	return r;
 }
 
-static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
+static int __amdgpu_userq_unmap(struct amdgpu_usermode_queue *queue)
 {
 	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
 	struct amdgpu_device *adev = uq_mgr->adev;
@@ -359,8 +370,8 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 		adev->userq_funcs[queue->queue_type];
 	int r;
 
-	/* The reset changes the queue state and the MES is unusable meanwhile */
-	guard(rwsem_read)(&adev->reset_domain->sem);
+	lockdep_assert_held(&adev->reset_domain->sem);
+
 	if ((queue->state == AMDGPU_USERQ_STATE_MAPPED) ||
 	    (queue->state == AMDGPU_USERQ_STATE_PREEMPTED)) {
 		trace_amdgpu_userq_state_start(queue);
@@ -379,6 +390,25 @@ static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
 	return 0;
 }
 
+static int amdgpu_userq_unmap_helper(struct amdgpu_usermode_queue *queue)
+{
+	struct amdgpu_device *adev = queue->userq_mgr->adev;
+
+	/* The reset changes the queue state and the MES is unusable meanwhile */
+	guard(rwsem_read)(&adev->reset_domain->sem);
+	return __amdgpu_userq_unmap(queue);
+}
+
+/* In one go, so that amdgpu_userq_unplug() can't miss a mapped queue */
+static int amdgpu_userq_detach_and_unmap(struct amdgpu_usermode_queue *queue)
+{
+	struct amdgpu_device *adev = queue->userq_mgr->adev;
+
+	guard(rwsem_read)(&adev->reset_domain->sem);
+	xa_erase_irq(&adev->userq_doorbell_xa, queue->doorbell_index);
+	return __amdgpu_userq_unmap(queue);
+}
+
 static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 {
 	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
@@ -389,6 +419,10 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 
 	/* The reset changes the queue state and the MES is unusable meanwhile */
 	guard(rwsem_read)(&adev->reset_domain->sem);
+
+	if (drm_dev_is_unplugged(adev_to_drm(adev)))
+		return -ENODEV;
+
 	if (queue->state == AMDGPU_USERQ_STATE_UNMAPPED) {
 		trace_amdgpu_userq_state_start(queue);
 
@@ -409,6 +443,7 @@ static int amdgpu_userq_map_helper(struct amdgpu_usermode_queue *queue)
 static void amdgpu_userq_wait_for_last_fence(struct amdgpu_usermode_queue *queue)
 {
 	struct amdgpu_userq_mgr *uq_mgr = queue->userq_mgr;
+	struct amdgpu_device *adev = uq_mgr->adev;
 	struct dma_fence *f;
 
 	f = rcu_dereference_protected(queue->last_fence,
@@ -416,6 +451,13 @@ static void amdgpu_userq_wait_for_last_fence(struct amdgpu_usermode_queue *queue
 	if (!f)
 		return;
 
+	/* Nothing else completes the fences of an unplugged device */
+	if (drm_dev_is_unplugged(adev_to_drm(adev)) &&
+	    (adev->no_hw_access ||
+	     (queue->state != AMDGPU_USERQ_STATE_MAPPED &&
+	      queue->state != AMDGPU_USERQ_STATE_PREEMPTED)))
+		amdgpu_userq_fence_driver_force_completion(queue);
+
 	dma_fence_wait(f, false);
 }
 
@@ -561,12 +603,11 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr, struct amdgpu_usermode_que
 	mutex_lock(&uq_mgr->userq_mutex);
 	amdgpu_userq_wait_for_last_fence(queue);
 
-	amdgpu_userq_detach_doorbell(queue);
+	r = amdgpu_userq_detach_and_unmap(queue);
 
 #if defined(CONFIG_DEBUG_FS)
 	debugfs_remove_recursive(queue->debugfs_queue);
 #endif
-	r = amdgpu_userq_unmap_helper(queue);
 	atomic_dec(&uq_mgr->userq_count[queue->queue_type]);
 	amdgpu_userq_fence_driver_free(queue);
 	queue->fence_drv = NULL;
@@ -578,7 +619,7 @@ amdgpu_userq_destroy(struct amdgpu_userq_mgr *uq_mgr, struct amdgpu_usermode_que
 	 * the next, unrelated queue submission and trigger a reset attributed
 	 * to an innocent workload.
 	 */
-	if (r)
+	if (r && !drm_dev_is_unplugged(adev_to_drm(adev)))
 		queue_work(adev->reset_domain->wq, &uq_mgr->reset_work);
 
 	uq_funcs->mqd_destroy(queue);
@@ -802,7 +843,7 @@ amdgpu_userq_create(struct drm_file *filp, union drm_amdgpu_userq *args)
 	return 0;
 
 erase_doorbell:
-	xa_erase_irq(&adev->userq_doorbell_xa, index);
+	amdgpu_userq_detach_doorbell(queue);
 clean_mqd:
 	uq_funcs->mqd_destroy(queue);
 clean_doorbell_bo:
@@ -1049,7 +1090,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 	struct amdgpu_bo *bo;
 	struct drm_exec exec;
 	struct xarray xa;
-	int ret;
+	int idx, ret;
 
 	xa_init(&xa);
 
@@ -1082,7 +1123,10 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 		 * the only place that can rebind the SPM VMID's page table
 		 * for a userqueue-held reservation.
 		 */
-		amdgpu_vm_spm_update(adev, vm);
+		if (drm_dev_enter(adev_to_drm(adev), &idx)) {
+			amdgpu_vm_spm_update(adev, vm);
+			drm_dev_exit(idx);
+		}
 
 		/* This locks and validates the remaining evicted BOs */
 		ret = amdgpu_userq_bo_validate(adev, &exec, vm);
@@ -1304,7 +1348,7 @@ amdgpu_userq_evict_all(struct amdgpu_userq_mgr *uq_mgr)
 			ret = r;
 	}
 
-	if (ret) {
+	if (ret && !drm_dev_is_unplugged(adev_to_drm(uq_mgr->adev))) {
 		drm_file_err(uq_mgr->file,
 			     "Couldn't unmap all the queues, eviction failed ret=%d\n", ret);
 		amdgpu_reset_domain_schedule(uq_mgr->adev->reset_domain,
@@ -1412,6 +1456,10 @@ int amdgpu_userq_suspend(struct amdgpu_device *adev)
 	unsigned long queue_id;
 	int r;
 
+	/* amdgpu_userq_unplug() did it, and the files can go away any time */
+	if (drm_dev_is_unplugged(adev_to_drm(adev)))
+		return 0;
+
 	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
 		uqm = queue->userq_mgr;
 		cancel_delayed_work_sync(&uqm->resume_work);
@@ -1534,6 +1582,35 @@ void amdgpu_userq_gem_va_unmap_validate(struct amdgpu_device *adev,
 			      false, MAX_SCHEDULE_TIMEOUT);
 }
 
+/**
+ * amdgpu_userq_unplug - handle the user queues of an unplugged device
+ * @adev: amdgpu device
+ *
+ * Call right after drm_dev_unplug(), while the hardware is still accessible.
+ * Tries to unmap all queues and completes their fences under the reset domain
+ * lock. A queue which the MES fails to unmap is marked as hung. No queue is
+ * mapped afterwards, and the teardown of the files, which can happen at any
+ * time, does not ask the MES for these queues again.
+ */
+void amdgpu_userq_unplug(struct amdgpu_device *adev)
+{
+	bool hw = !adev->no_hw_access && !pci_dev_is_disconnected(adev->pdev);
+	struct amdgpu_usermode_queue *queue;
+	unsigned long queue_id;
+
+	down_write(&adev->reset_domain->sem);
+	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
+		if (hw)
+			__amdgpu_userq_unmap(queue);
+		else if (queue->state == AMDGPU_USERQ_STATE_MAPPED ||
+			 queue->state == AMDGPU_USERQ_STATE_PREEMPTED)
+			queue->state = AMDGPU_USERQ_STATE_HUNG;
+		cancel_delayed_work(&queue->hang_detect_work);
+		amdgpu_userq_fence_driver_force_completion(queue);
+	}
+	up_write(&adev->reset_domain->sem);
+}
+
 void amdgpu_userq_pre_reset(struct amdgpu_device *adev)
 {
 	const struct amdgpu_userq_funcs *userq_funcs;
@@ -1573,7 +1650,8 @@ int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost)
 	int ret = 0, r;
 
 	xa_for_each(&adev->userq_doorbell_xa, queue_id, queue) {
-		if (queue->state == AMDGPU_USERQ_STATE_HUNG && !vram_lost) {
+		if (queue->state == AMDGPU_USERQ_STATE_HUNG && !vram_lost &&
+		    !drm_dev_is_unplugged(adev_to_drm(adev))) {
 			trace_amdgpu_userq_state_start(queue);
 
 			userq_funcs = adev->userq_funcs[queue->queue_type];
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 85462971dd39..1b5eb1da9578 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -180,6 +180,7 @@ int amdgpu_userq_start_sched_for_enforce_isolation(struct amdgpu_device *adev,
 						   u32 idx);
 void amdgpu_userq_reset_work(struct work_struct *work);
 void amdgpu_userq_pre_reset(struct amdgpu_device *adev);
+void amdgpu_userq_unplug(struct amdgpu_device *adev);
 int amdgpu_userq_post_reset(struct amdgpu_device *adev, bool vram_lost);
 void amdgpu_userq_start_hang_detect_work(struct amdgpu_usermode_queue *queue);
 void amdgpu_userq_process_fence_irq(struct amdgpu_device *adev, u32 doorbell);
-- 
2.50.1

