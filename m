Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78A4606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SZI1SfZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE20310FC1F;
	Tue, 15 Dec 2026 08:05:24 +0000 (UTC)
Received: from mail-proxy25229.mail.163.com (mail-proxy25229.mail.163.com
 [103.129.252.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B591610E68F
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 03:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ei
 Se+iWmuP+dpKo5M2w7gV9X0DpO1g7G5Cz2iv1fuVc=; b=SZI1SfZTFfMwkD/Xcb
 opN69dcRD73Ex8ax4GtBuAKKQN7ScEs7/WCcUu3nOTnq4OB6O5b+AkTiLACwoDqZ
 luOjmg6WCS8CLT1oPpuvuwXK1sieh/viomCDWjL/hnY93z0/yfG96ZvTtxgCoDKY
 LN4uGj1kwyZFSId1G9OYlhO8M=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3X9gMryBr2kW5Pw--.26894S3; 
 Tue, 15 Dec 2026 11:07:58 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amdgpu: cancel SR-IOV bad-page works in fini_hw
 before teardown
Date: Tue, 15 Dec 2026 11:07:55 +0800
Message-ID: <20261215030755.276310-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215030755.276310-1-zihengw03@163.com>
References: <20261215030755.276310-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X9gMryBr2kW5Pw--.26894S3
X-Coremail-Antispam: 1Uf129KBjvAXoW3Kr1DGr1fXrW3tFWkWF47twb_yoW8CryDWo
 W3Wry3X3Z5tFyxJ34UArWDGFyY9w4qy395Jr1rJFZ8ZayDXryYv3ZrCr17Ja4YgF4ftFW0
 y3WFyr93JFy7K34fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUq8hLUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q7RImsgrw7HTwAA3y
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
during teardown or suspend, so either worker can run concurrently with
the FINI/suspend mailbox handshake or survive into amdgpu_ras_pre_fini(),
amdgpu_device_ip_fini_early(), ttm_device_clear_dma_mappings(),
amdgpu_device_unmap_mmio(), or amdgpu_virt_release_ras_err_handler_data(),
causing use-after-free, unmapped MMIO access, or re-arming of
vf2pf_work after teardown or suspend.

Consolidate both identical work handlers into amdgpu_virt.c and
initialize vf2pf_work, req_bad_pages_work, and handle_bad_pages_work
once in amdgpu_virt_init() when a VF is detected, rather than
re-initializing them in mailbox IRQ setup. Guard mailbox IRQ scheduling
with READ_ONCE(adev->shutdown), guard the bad-page workers with
READ_ONCE(adev->shutdown) and pci_dev_is_disconnected(adev->pdev),
defer bad-page notifications and work arriving while
READ_ONCE(adev->in_suspend) is set into pending flags and replay them
once in_suspend clears, make amdgpu_virt_xchg_stop_work()
unconditionally cancel vf2pf_work on VFs, and drain both bad-page works
along with vf2pf_work before amdgpu_virt_request_full_gpu(adev, false)
in both amdgpu_device_fini_hw() and amdgpu_device_suspend(), as well as
again after amdgpu_irq_fini_hw().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 5da3d8820dd3 ("drm/amdgpu: Implement Runtime Bad Page query for VFs")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Rebased onto amd-staging-drm-next (amdgpu_virt_xchg_{start,stop}_work()).
- Consolidated bad-page workers into amdgpu_virt.c and initialized them
  once in amdgpu_virt_init() instead of probing work.func internals.
- Moved synchronous work cancellation before amdgpu_virt_request_full_gpu()
  in both amdgpu_device_fini_hw() and amdgpu_device_suspend(), and again
  after amdgpu_irq_fini_hw(), instead of inside
  amdgpu_virt_release_ras_err_handler_data() behind adev->virt.ras_init_done.
- Added READ_ONCE(adev->shutdown), pci_dev_is_disconnected(), and
  in_suspend defer/replay guards and made amdgpu_virt_xchg_stop_work()
  unconditionally cancel vf2pf_work on VFs.

v1: https://lore.kernel.org/r/20261214132647.227888-1-zihengw03@163.com
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c    | 34 +++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c      | 72 ++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h      |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_virt_xchg.c | 17 +++--
 drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c         | 51 ++++---------
 drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c         | 51 ++++---------
 6 files changed, 136 insertions(+), 91 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 557292ea2..bdef55f7b 100644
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
 
@@ -4664,11 +4672,13 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
 
 	amdgpu_vm_flush_entities(adev);
 
-	adev->in_suspend = true;
+	WRITE_ONCE(adev->in_suspend, true);
 
 	if (amdgpu_sriov_vf(adev)) {
 		if (!adev->in_runpm)
 			amdgpu_amdkfd_suspend_process(adev);
+		cancel_work_sync(&adev->virt.req_bad_pages_work);
+		cancel_work_sync(&adev->virt.handle_bad_pages_work);
 		amdgpu_virt_xchg_stop_work(adev);
 		r = amdgpu_virt_request_full_gpu(adev, false);
 		if (r)
@@ -4768,7 +4778,15 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
 		}
 	}
 
-	adev->in_suspend = adev->in_s0ix = adev->in_s3 = false;
+	WRITE_ONCE(adev->in_suspend, false);
+	if (amdgpu_sriov_vf(adev) && !READ_ONCE(adev->shutdown)) {
+		if (xchg(&adev->virt.req_bad_pages_pending, false))
+			schedule_work(&adev->virt.req_bad_pages_work);
+		if (xchg(&adev->virt.handle_bad_pages_pending, false))
+			schedule_work(&adev->virt.handle_bad_pages_work);
+	}
+	adev->in_s0ix = false;
+	adev->in_s3 = false;
 
 	return r;
 }
@@ -4909,7 +4927,13 @@ int amdgpu_device_resume(struct drm_device *dev, bool notify_clients)
 	}
 
 	amdgpu_vram_mgr_clear_reset_blocks(adev);
-	adev->in_suspend = false;
+	WRITE_ONCE(adev->in_suspend, false);
+	if (amdgpu_sriov_vf(adev) && !READ_ONCE(adev->shutdown)) {
+		if (xchg(&adev->virt.req_bad_pages_pending, false))
+			schedule_work(&adev->virt.req_bad_pages_work);
+		if (xchg(&adev->virt.handle_bad_pages_pending, false))
+			schedule_work(&adev->virt.handle_bad_pages_work);
+	}
 
 	if (amdgpu_acpi_smart_shift_update(adev, AMDGPU_SS_DEV_D0))
 		dev_warn(adev->dev, "smart shift update failed\n");
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
index 0af34b036..4f9bc9c70 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.c
@@ -602,24 +602,80 @@ static void amdgpu_virt_init_ras(struct amdgpu_device *adev)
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
+		if (READ_ONCE(adev->shutdown) ||
+		    pci_dev_is_disconnected(adev->pdev))
+			goto out_unlock;
+		if (READ_ONCE(adev->in_suspend)) {
+			WRITE_ONCE(virt->req_bad_pages_pending, true);
+			smp_mb(); /* Order pending store before in_suspend re-check */
+			if (READ_ONCE(adev->in_suspend) ||
+			    !xchg(&virt->req_bad_pages_pending, false))
+				goto out_unlock;
+		}
+		amdgpu_virt_xchg_stop_work(adev);
+		amdgpu_virt_request_bad_pages(adev);
+out_unlock:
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
+		if (READ_ONCE(adev->shutdown) ||
+		    pci_dev_is_disconnected(adev->pdev))
+			goto out_unlock;
+		if (READ_ONCE(adev->in_suspend)) {
+			WRITE_ONCE(virt->handle_bad_pages_pending, true);
+			smp_mb(); /* Order pending store before in_suspend re-check */
+			if (READ_ONCE(adev->in_suspend) ||
+			    !xchg(&virt->handle_bad_pages_pending, false))
+				goto out_unlock;
+		}
+		amdgpu_virt_xchg_stop_work(adev);
+		amdgpu_virt_xchg_start_work(adev);
+out_unlock:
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
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
index 7b0066758..942f094bb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_virt.h
@@ -319,6 +319,8 @@ struct amdgpu_virt {
 	struct work_struct		flr_work;
 	struct work_struct		req_bad_pages_work;
 	struct work_struct		handle_bad_pages_work;
+	bool				req_bad_pages_pending;
+	bool				handle_bad_pages_pending;
 
 	struct amdgpu_mm_table		mm_table;
 	const struct amdgpu_virt_ops	*ops;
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
index 77c911965..fd5cb4875 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_ai.c
@@ -316,37 +316,6 @@ static void xgpu_ai_mailbox_flr_work(struct work_struct *work)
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
@@ -370,13 +339,23 @@ static int xgpu_ai_mailbox_rcv_irq(struct amdgpu_device *adev,
 	switch (event) {
 	case IDH_RAS_BAD_PAGES_READY:
 		xgpu_ai_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
-			schedule_work(&adev->virt.handle_bad_pages_work);
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
+			WRITE_ONCE(adev->virt.handle_bad_pages_pending, true);
+			smp_mb(); /* Order pending store before in_suspend re-check */
+			if (!READ_ONCE(adev->in_suspend) &&
+			    xchg(&adev->virt.handle_bad_pages_pending, false))
+				schedule_work(&adev->virt.handle_bad_pages_work);
+		}
 		break;
 	case IDH_RAS_BAD_PAGES_NOTIFICATION:
 		xgpu_ai_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
-			schedule_work(&adev->virt.req_bad_pages_work);
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
+			WRITE_ONCE(adev->virt.req_bad_pages_pending, true);
+			smp_mb(); /* Order pending store before in_suspend re-check */
+			if (!READ_ONCE(adev->in_suspend) &&
+			    xchg(&adev->virt.req_bad_pages_pending, false))
+				schedule_work(&adev->virt.req_bad_pages_work);
+		}
 		break;
 	case IDH_UNRECOV_ERR_NOTIFICATION:
 		xgpu_ai_mailbox_send_ack(adev);
@@ -461,8 +440,6 @@ int xgpu_ai_mailbox_get_irq(struct amdgpu_device *adev)
 	}
 
 	INIT_WORK(&adev->virt.flr_work, xgpu_ai_mailbox_flr_work);
-	INIT_WORK(&adev->virt.req_bad_pages_work, xgpu_ai_mailbox_req_bad_pages_work);
-	INIT_WORK(&adev->virt.handle_bad_pages_work, xgpu_ai_mailbox_handle_bad_pages_work);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
index f1db943db..0cdca2ff5 100644
--- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
+++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
@@ -462,37 +462,6 @@ static void xgpu_nv_mailbox_flr_work(struct work_struct *work)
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
@@ -519,13 +488,23 @@ static int xgpu_nv_mailbox_rcv_irq(struct amdgpu_device *adev,
 	switch (event) {
 	case IDH_RAS_BAD_PAGES_READY:
 		xgpu_nv_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
-			schedule_work(&adev->virt.handle_bad_pages_work);
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
+			WRITE_ONCE(adev->virt.handle_bad_pages_pending, true);
+			smp_mb(); /* Order pending store before in_suspend re-check */
+			if (!READ_ONCE(adev->in_suspend) &&
+			    xchg(&adev->virt.handle_bad_pages_pending, false))
+				schedule_work(&adev->virt.handle_bad_pages_work);
+		}
 		break;
 	case IDH_RAS_BAD_PAGES_NOTIFICATION:
 		xgpu_nv_mailbox_send_ack(adev);
-		if (amdgpu_sriov_runtime(adev))
-			schedule_work(&adev->virt.req_bad_pages_work);
+		if (amdgpu_sriov_runtime(adev) && !READ_ONCE(adev->shutdown)) {
+			WRITE_ONCE(adev->virt.req_bad_pages_pending, true);
+			smp_mb(); /* Order pending store before in_suspend re-check */
+			if (!READ_ONCE(adev->in_suspend) &&
+			    xchg(&adev->virt.req_bad_pages_pending, false))
+				schedule_work(&adev->virt.req_bad_pages_work);
+		}
 		break;
 	case IDH_UNRECOV_ERR_NOTIFICATION:
 		xgpu_nv_mailbox_send_ack(adev);
@@ -607,8 +586,6 @@ int xgpu_nv_mailbox_get_irq(struct amdgpu_device *adev)
 	}
 
 	INIT_WORK(&adev->virt.flr_work, xgpu_nv_mailbox_flr_work);
-	INIT_WORK(&adev->virt.req_bad_pages_work, xgpu_nv_mailbox_req_bad_pages_work);
-	INIT_WORK(&adev->virt.handle_bad_pages_work, xgpu_nv_mailbox_handle_bad_pages_work);
 
 	return 0;
 }
-- 
2.43.0

