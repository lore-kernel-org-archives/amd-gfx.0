Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234DB606A329
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O7rph7Yf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FBA011265F;
	Wed, 16 Dec 2026 09:39:34 +0000 (UTC)
X-Greylist: delayed 153919 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 08:12:22 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 062F81124D0;
 Wed, 16 Dec 2026 08:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=gp
 NqcMrdOTc5z3oJlJnxL5CAwjP0S6gkOkCouMNk0J4=; b=O7rph7YfNkO4skuUt8
 QmqkRz9DF9DGchvB4VXhEzbaht7ANhKNStqmgi2HZwWkOUP0HopBTMHA4xccWc8G
 7vhY4ZH1FOgxl0bM40j6wt5pj6iVQvJZL/Iv/KzN7BdCXwGrBryTjwJPrWxqvlMl
 Auj3SF1IiBwdWfKqp64QcD7M8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD33x3RRyJriTJhPA--.61231S3; 
 Wed, 16 Dec 2026 16:12:04 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Emily Deng <Emily.Deng@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v3 2/2] drm/amdgpu: cancel SR-IOV bad-page works in fini_hw
 before teardown
Date: Wed, 16 Dec 2026 16:11:59 +0800
Message-ID: <20261216081159.412983-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216081159.412983-1-zihengw03@163.com>
References: <20261216081159.412983-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD33x3RRyJriTJhPA--.61231S3
X-Coremail-Antispam: 1Uf129KBjvAXoW3Kr1DGr1fXrWUCw1kWFWDCFg_yoW8Gry3Jo
 W5ury3XF1rtFyxJ3yUtr9rGFyYvw4qy395Jr1rJFZ8Z398Xryjv3Zruw1xAa4Ygr4fKFW8
 A3WFy3s3JFy7K34fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUx-BMDUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hRqumsiR9TdcQAA3c
X-Mailman-Approved-At: Wed, 16 Dec 2026 09:39:08 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SR-IOV VFs, mailbox interrupt handlers schedule
virt->req_bad_pages_work and virt->handle_bad_pages_work onto the global
system workqueue. Those workers stop vf2pf_work, access mailbox MMIO,
read PF2VF exchange tables, update virt->virt_eh_data, reserve retired
VRAM via TTM, and re-arm virt->vf2pf_work through
amdgpu_virt_xchg_start_work(). Neither bad-page work item is canceled
during amdgpu_device_fini_hw(), so either worker can run concurrently with
the FINI mailbox handshake or survive into amdgpu_ras_pre_fini(),
amdgpu_device_ip_fini_early(), ttm_device_clear_dma_mappings(),
amdgpu_device_unmap_mmio(), or amdgpu_virt_release_ras_err_handler_data(),
causing use-after-free, unmapped MMIO access, or re-arming of
vf2pf_work after teardown.

Consolidate both identical work handlers into amdgpu_virt.c and
initialize vf2pf_work, req_bad_pages_work, and handle_bad_pages_work
once in amdgpu_virt_init() when a VF is detected, rather than
re-initializing them in mailbox IRQ setup. Guard mailbox IRQ scheduling
with READ_ONCE(adev->shutdown), guard the bad-page workers with
READ_ONCE(adev->shutdown) and pci_dev_is_disconnected(adev->pdev), make
amdgpu_virt_xchg_stop_work() unconditionally cancel vf2pf_work on VFs,
and drain both bad-page works along with vf2pf_work before
amdgpu_virt_request_full_gpu(adev, false) and again after
amdgpu_irq_fini_hw() in amdgpu_device_fini_hw().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 5da3d8820dd3 ("drm/amdgpu: Implement Runtime Bad Page query for VFs")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Restrict this fix strictly to amdgpu_device_fini_hw() teardown; drop
  the suspend/resume defer-and-replay pending flags and xchg(bool) so no
  interleaved-handshake race or cross-arch xchg() build failure is
  introduced (Emily Deng).

v2: https://lore.kernel.org/r/20261215030755.276310-2-zihengw03@163.com
v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 12 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 56 ++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c | 17 ++++--
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c         | 37 +-----------
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c         | 37 +-----------
 5 files changed, 75 insertions(+), 84 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 557292ea2..5dcd5e140 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4367,7 +4367,7 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
 	if (adev->mman.initialized)
 		drain_workqueue(adev->mman.bdev.wq);
 
-	adev->shutdown = true;
+	WRITE_ONCE(adev->shutdown, true);
 
 	unregister_pm_notifier(&adev->pm_nb);
 
@@ -4375,8 +4375,10 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
 	 * to avoid preemption on IB test
 	 */
 	if (amdgpu_sriov_vf(adev)) {
-		amdgpu_virt_request_full_gpu(adev, false);
+		cancel_work_sync(&adev->virt.req_bad_pages_work);
+		cancel_work_sync(&adev->virt.handle_bad_pages_work);
 		amdgpu_virt_xchg_stop_work(adev);
+		amdgpu_virt_request_full_gpu(adev, false);
 	}
 
 	amdgpu_device_set_pg_state(adev, AMD_PG_STATE_UNGATE);
@@ -4415,6 +4417,12 @@ void amdgpu_device_fini_hw(struct amdgpu_device *adev)
 
 	amdgpu_irq_fini_hw(adev);
 
+	if (amdgpu_sriov_vf(adev)) {
+		cancel_work_sync(&adev->virt.req_bad_pages_work);
+		cancel_work_sync(&adev->virt.handle_bad_pages_work);
+		amdgpu_virt_xchg_stop_work(adev);
+	}
+
 	if (adev->mman.initialized)
 		ttm_device_clear_dma_mappings(&adev->mman.bdev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 0af34b036..49dbb01db 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -602,24 +602,64 @@ static void amdgpu_virt_init_ras(struct amdgpu_device *adev)
 	adev->virt.ras.cper_rptr = 0;
 }
 
+static void amdgpu_virt_req_bad_pages_work(struct work_struct *work)
+{
+	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt,
+						req_bad_pages_work);
+	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device,
+						  virt);
+
+	if (down_read_trylock(&adev->reset_domain->sem)) {
+		if (!READ_ONCE(adev->shutdown) &&
+		    !pci_dev_is_disconnected(adev->pdev)) {
+			amdgpu_virt_xchg_stop_work(adev);
+			amdgpu_virt_request_bad_pages(adev);
+		}
+		up_read(&adev->reset_domain->sem);
+	}
+}
+
+static void amdgpu_virt_handle_bad_pages_work(struct work_struct *work)
+{
+	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt,
+						handle_bad_pages_work);
+	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device,
+						  virt);
+
+	if (down_read_trylock(&adev->reset_domain->sem)) {
+		if (!READ_ONCE(adev->shutdown) &&
+		    !pci_dev_is_disconnected(adev->pdev)) {
+			amdgpu_virt_xchg_stop_work(adev);
+			amdgpu_virt_xchg_start_work(adev);
+		}
+		up_read(&adev->reset_domain->sem);
+	}
+}
+
 void amdgpu_virt_init(struct amdgpu_device *adev)
 {
 	bool is_sriov = false;
 	uint32_t reg = amdgpu_virt_init_detect_asic(adev);
 
+	/*
+	 * Initialize SR-IOV exchange and bad-page work items once when a VF is
+	 * detected, before early init or IRQ setup, so teardown can safely
+	 * cancel them on any failure or unload path.
+	 */
+	if (amdgpu_sriov_vf(adev)) {
+		INIT_DELAYED_WORK(&adev->virt.vf2pf_work,
+				  amdgpu_virt_update_vf2pf_work_item);
+		INIT_WORK(&adev->virt.req_bad_pages_work,
+			  amdgpu_virt_req_bad_pages_work);
+		INIT_WORK(&adev->virt.handle_bad_pages_work,
+			  amdgpu_virt_handle_bad_pages_work);
+	}
+
 	is_sriov = amdgpu_virt_init_req_data(adev, reg);
 
 	if (is_sriov) {
 		amdgpu_virt_xchg_notify_region(adev);
 		amdgpu_virt_init_ras(adev);
-
-		/*
-		 * Initialize the vf2pf work here, before early init writes
-		 * vf2pf_update_interval_ms, so a teardown after a failed init
-		 * can cancel the work safely.
-		 */
-		INIT_DELAYED_WORK(&adev->virt.vf2pf_work,
-				  amdgpu_virt_update_vf2pf_work_item);
 	}
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
index 26e6b1597..1f353ecd4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c
@@ -273,6 +273,9 @@ void amdgpu_virt_update_vf2pf_work_item(struct work_struct *work)
 	struct amdgpu_device *adev = container_of(work, struct amdgpu_device, virt.vf2pf_work.work);
 	int ret;
 
+	if (READ_ONCE(adev->shutdown) || pci_dev_is_disconnected(adev->pdev))
+		return;
+
 	ret = amdgpu_virt_read_pf2vf_data(adev);
 	if (ret) {
 		adev->virt.vf2pf_update_retry_cnt++;
@@ -382,11 +385,14 @@ void amdgpu_virt_read_pf2vf_data_early(struct amdgpu_device *adev)
 
 void amdgpu_virt_xchg_stop_work(struct amdgpu_device *adev)
 {
-	if (adev->virt.vf2pf_update_interval_ms != 0) {
+	if (!amdgpu_sriov_vf(adev))
+		return;
+
+	if (adev->virt.vf2pf_update_interval_ms != 0)
 		dev_info(adev->dev, "clean up the vf2pf work item\n");
-		cancel_delayed_work_sync(&adev->virt.vf2pf_work);
-		adev->virt.vf2pf_update_interval_ms = 0;
-	}
+
+	cancel_delayed_work_sync(&adev->virt.vf2pf_work);
+	adev->virt.vf2pf_update_interval_ms = 0;
 }
 
 static int amdgpu_virt_xchg_set_data_table_va(struct amdgpu_device *adev)
@@ -468,6 +474,9 @@ int amdgpu_virt_xchg_start_work(struct amdgpu_device *adev)
 {
 	int r;
 
+	if (READ_ONCE(adev->shutdown) || pci_dev_is_disconnected(adev->pdev))
+		return 0;
+
 	r = amdgpu_virt_exchange_data(adev);
 	if (r)
 		return r;
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
index fe36e1f52..de41ff79f 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
@@ -337,37 +337,6 @@ static void xgpu_ai_mailbox_flr_work(struct work_struct *work)
 	}
 }
 
-static void xgpu_ai_mailbox_req_bad_pages_work(struct work_struct *work)
-{
-	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, req_bad_pages_work);
-	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
-
-	if (down_read_trylock(&adev->reset_domain->sem)) {
-		amdgpu_virt_xchg_stop_work(adev);
-		amdgpu_virt_request_bad_pages(adev);
-		up_read(&adev->reset_domain->sem);
-	}
-}
-
-/**
- * xgpu_ai_mailbox_handle_bad_pages_work - Reinitialize the data exchange region to get fresh bad page information
- * @work: pointer to the work_struct
- *
- * This work handler is triggered when bad pages are ready, and it reinitializes
- * the data exchange region to retrieve updated bad page information from the host.
- */
-static void xgpu_ai_mailbox_handle_bad_pages_work(struct work_struct *work)
-{
-	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, handle_bad_pages_work);
-	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
-
-	if (down_read_trylock(&adev->reset_domain->sem)) {
-		amdgpu_virt_xchg_stop_work(adev);
-		amdgpu_virt_xchg_start_work(adev);
-		up_read(&adev->reset_domain->sem);
-	}
-}
-
 static int xgpu_ai_set_mailbox_rcv_irq(struct amdgpu_device *adev,
 				       struct amdgpu_irq_src *src,
 				       unsigned type,
@@ -391,12 +360,12 @@ static int xgpu_ai_mailbox_rcv_irq(struct amdgpu_device *adev,
 	switch (event) {
 	case IDH_RAS_BAD_PAGES_READY:
 		xgpu_ai_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown))
 			schedule_work(&adev->virt.handle_bad_pages_work);
 		break;
 	case IDH_RAS_BAD_PAGES_NOTIFICATION:
 		xgpu_ai_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown))
 			schedule_work(&adev->virt.req_bad_pages_work);
 		break;
 	case IDH_UNRECOV_ERR_NOTIFICATION:
@@ -482,8 +451,6 @@ int xgpu_ai_mailbox_get_irq(struct amdgpu_device *adev)
 	}
 
 	INIT_WORK(&adev->virt.flr_work, xgpu_ai_mailbox_flr_work);
-	INIT_WORK(&adev->virt.req_bad_pages_work, xgpu_ai_mailbox_req_bad_pages_work);
-	INIT_WORK(&adev->virt.handle_bad_pages_work, xgpu_ai_mailbox_handle_bad_pages_work);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index cd0d71737..9d89e4425 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -483,37 +483,6 @@ static void xgpu_nv_mailbox_flr_work(struct work_struct *work)
 	}
 }
 
-static void xgpu_nv_mailbox_req_bad_pages_work(struct work_struct *work)
-{
-	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, req_bad_pages_work);
-	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
-
-	if (down_read_trylock(&adev->reset_domain->sem)) {
-		amdgpu_virt_xchg_stop_work(adev);
-		amdgpu_virt_request_bad_pages(adev);
-		up_read(&adev->reset_domain->sem);
-	}
-}
-
-/**
- * xgpu_nv_mailbox_handle_bad_pages_work - Reinitialize the data exchange region to get fresh bad page information
- * @work: pointer to the work_struct
- *
- * This work handler is triggered when bad pages are ready, and it reinitializes
- * the data exchange region to retrieve updated bad page information from the host.
- */
-static void xgpu_nv_mailbox_handle_bad_pages_work(struct work_struct *work)
-{
-	struct amdgpu_virt *virt = container_of(work, struct amdgpu_virt, handle_bad_pages_work);
-	struct amdgpu_device *adev = container_of(virt, struct amdgpu_device, virt);
-
-	if (down_read_trylock(&adev->reset_domain->sem)) {
-		amdgpu_virt_xchg_stop_work(adev);
-		amdgpu_virt_xchg_start_work(adev);
-		up_read(&adev->reset_domain->sem);
-	}
-}
-
 static int xgpu_nv_set_mailbox_rcv_irq(struct amdgpu_device *adev,
 				       struct amdgpu_irq_src *src,
 				       unsigned type,
@@ -540,12 +509,12 @@ static int xgpu_nv_mailbox_rcv_irq(struct amdgpu_device *adev,
 	switch (event) {
 	case IDH_RAS_BAD_PAGES_READY:
 		xgpu_nv_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown))
 			schedule_work(&adev->virt.handle_bad_pages_work);
 		break;
 	case IDH_RAS_BAD_PAGES_NOTIFICATION:
 		xgpu_nv_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown))
 			schedule_work(&adev->virt.req_bad_pages_work);
 		break;
 	case IDH_UNRECOV_ERR_NOTIFICATION:
@@ -628,8 +597,6 @@ int xgpu_nv_mailbox_get_irq(struct amdgpu_device *adev)
 	}
 
 	INIT_WORK(&adev->virt.flr_work, xgpu_nv_mailbox_flr_work);
-	INIT_WORK(&adev->virt.req_bad_pages_work, xgpu_nv_mailbox_req_bad_pages_work);
-	INIT_WORK(&adev->virt.handle_bad_pages_work, xgpu_nv_mailbox_handle_bad_pages_work);
 
 	return 0;
 }
-- 
2.43.0

