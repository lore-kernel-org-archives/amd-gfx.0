Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E431E606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 16:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJUi+CRk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BBD410E7B5;
	Sun, 20 Dec 2026 16:39:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B6AC10E076;
 Sun, 20 Dec 2026 16:39:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ADE3A4055E;
 Sun, 20 Dec 2026 16:39:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E61691F000DB;
 Sun, 20 Dec 2026 16:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797784762;
 bh=io7Oz3ORh3IyV3kPhYQ3MsdDKz9DLjMPMCOTvovE6wM=;
 h=From:To:Cc:Subject:Date;
 b=VJUi+CRkMr9ZVjBF344Udo8uLKrMH7E8nJVaOGQn7f3hOOe6R2Hz4g8BAP1s4u31o
 bukY60+lIKMS/WOne1pdZzWNpExtXB8lVQeLxUXP/YRIFhvnBnmOJqzfZzGO/Yj/sv
 V4Ph+O8b6bj2fG9N9klsPl+0BylegvQxWTQ7SuW9JOrwhO51OC+E4U18eaFPdVYPWM
 E2tUqiMiwsQbf/lcAJhHGPVbsvR/p9vDVUXRBTMBpC12QUZb3rCo1McR9le0Px71Eg
 HH+fQBkGdZvbQuHqYhduKGbLWDvPqceo/zAX6QyB1OCyMeTnKNa8pGKS66EbIjXrnJ
 d6/m0R/Oyp4kQ==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH 1/2] drm/amdgpu: link a single device into the reset list
 under the reset lock
Date: Sun, 20 Dec 2026 11:39:19 -0500
Message-ID: <20261220163920.3069286-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A GPU reset requested while PCIe error recovery runs on a GPU outside an
XGMI hive, by a job timeout, a RAS error or a KFD or user queue reset,
can crash or hang the PCI recovery thread or the reset worker in a walk
of the reset device list.

Outside a hive, the reset domain lock is the only lock that orders the
PCI error callbacks against the reset worker, and slot_reset() and
resume() link adev->reset_list under it. amdgpu_device_gpu_recover()
links the node before taking it and walks its list before and after
holding it, and amdgpu_pci_error_detected() links it before locking, so
a walk can continue into another thread's stack.

Without a hive, run the health check and the RAS reset hooks of
amdgpu_device_gpu_recover() on adev alone, passing the hooks a NULL
list, and link the node only after taking adev->reset_domain. Take the
lock before linking in amdgpu_pci_error_detected() as well, and drop
amdgpu_device_recovery_get_reset_lock(), which has no user left.

Found while reviewing a fix for a report from slockdep.

Fixes: 7ac71382e90a ("drm/amdgpu: Trim amdgpu_pci_slot_reset by reusing code.")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on amd-staging-drm-next e7b61e848adb; also applies to mainline 741be8d29b7e and next-20261218.
It does not depend on any other pending patch, and 2/2 also applies on its own.

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 30 ++++++++--------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c    | 12 +++++++++
 2 files changed, 23 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7764a..9f3f9ac402875 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5620,18 +5620,6 @@ static void amdgpu_device_recovery_prepare(struct amdgpu_device *adev,
 	}
 }
 
-static void amdgpu_device_recovery_get_reset_lock(struct amdgpu_device *adev,
-						  struct list_head *device_list)
-{
-	struct amdgpu_device *tmp_adev = NULL;
-
-	if (list_empty(device_list))
-		return;
-	tmp_adev =
-		list_first_entry(device_list, struct amdgpu_device, reset_list);
-	amdgpu_device_lock_reset_domain(tmp_adev->reset_domain);
-}
-
 static void amdgpu_device_recovery_put_reset_lock(struct amdgpu_device *adev,
 						  struct list_head *device_list)
 {
@@ -5914,19 +5902,23 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	reset_context->hive = hive;
 	INIT_LIST_HEAD(&device_list);
 
-	amdgpu_device_recovery_prepare(adev, &device_list, hive);
+	if (hive)
+		amdgpu_device_recovery_prepare(adev, &device_list, hive);
 
 	if (!amdgpu_sriov_vf(adev)) {
-		r = amdgpu_device_health_check(&device_list);
+		r = hive ? amdgpu_device_health_check(&device_list) :
+			   amdgpu_device_bus_status_check(adev);
 		if (r)
 			goto end_reset;
 	}
 
 	/* Cannot be called after locking reset domain */
-	amdgpu_ras_pre_reset(adev, &device_list);
+	amdgpu_ras_pre_reset(adev, hive ? &device_list : NULL);
 
 	/* We need to lock reset domain only once both for XGMI and single device */
-	amdgpu_device_recovery_get_reset_lock(adev, &device_list);
+	amdgpu_device_lock_reset_domain(adev->reset_domain);
+	if (!hive)
+		amdgpu_device_recovery_prepare(adev, &device_list, NULL);
 
 	/* unmap all the mappings of doorbell and framebuffer to prevent user space from
 	 * accessing them
@@ -5961,8 +5953,8 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
-	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
-	amdgpu_ras_post_reset(adev, &device_list);
+	amdgpu_device_unlock_reset_domain(adev->reset_domain);
+	amdgpu_ras_post_reset(adev, hive ? &device_list : NULL);
 end_reset:
 	if (hive) {
 		mutex_unlock(&hive->hive_lock);
@@ -6373,8 +6365,8 @@ pci_ers_result_t amdgpu_pci_error_detected(struct pci_dev *pdev, pci_channel_sta
 		memset(&reset_context, 0, sizeof(reset_context));
 		INIT_LIST_HEAD(&device_list);
 
+		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		amdgpu_device_recovery_prepare(adev, &device_list, hive);
-		amdgpu_device_recovery_get_reset_lock(adev, &device_list);
 		amdgpu_device_halt_activities(adev, NULL, &reset_context, &device_list,
 					      hive, false);
 		adev->pcie_reset_ctx.reset_prepared = true;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index cf608eea6ffe7..7485bb245c79e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -5026,6 +5026,12 @@ void amdgpu_ras_pre_reset(struct amdgpu_device *adev,
 {
 	struct amdgpu_device *tmp_adev = NULL;
 
+	if (!device_list) {
+		if (amdgpu_uniras_enabled(adev))
+			amdgpu_ras_mgr_pre_reset(adev);
+		return;
+	}
+
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
 		if (amdgpu_uniras_enabled(tmp_adev))
 			amdgpu_ras_mgr_pre_reset(tmp_adev);
@@ -5037,6 +5043,12 @@ void amdgpu_ras_post_reset(struct amdgpu_device *adev,
 {
 	struct amdgpu_device *tmp_adev = NULL;
 
+	if (!device_list) {
+		if (amdgpu_uniras_enabled(adev))
+			amdgpu_ras_mgr_post_reset(adev);
+		return;
+	}
+
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
 		if (amdgpu_uniras_enabled(tmp_adev))
 			amdgpu_ras_mgr_post_reset(tmp_adev);
-- 
2.53.0

