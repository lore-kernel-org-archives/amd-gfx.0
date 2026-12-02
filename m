Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4272606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 20:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VPwuNGKI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D3EA10E3F6;
	Wed,  2 Dec 2026 20:23:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2F2210E62D;
 Wed,  2 Dec 2026 20:23:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3826D60E06;
 Wed,  2 Dec 2026 20:23:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796243005;
 b=RO4qYCyfgtureOTCcYAXMshR/ay6j7kKIYq1ewTF4u5+jjAI29SGdDdyE87zUIPZHFbL
 ksCfXVTB9Gvh7Yl0gDBXaezmOYarSTNam0SumY8JTY6lLnoutwmD33BkVYFhYdjNdtnb6
 lyG4lZztrs3L1+zQilX3qwhmFlLEgapqeWbJd2E+zc3CRyCW7k/hoioC9RCbTctHd/cUC
 4vpHuCTD7H1/yZRVHIinhfAgdb66M+AEK/RXLMjeHRoOmo9M+ah8dnO7+WhKaLqgzsEXL
 Im/pTOLmk6+TvR4FIYEw4EkTdcCiRBP92g4bwj/lbQ0eXDXucNvYTSdQ0kQtNL8WiOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796243005;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=PbfO+DBALMbgSP71bZIQq+AhQww4zKPH0YfPgFNGx2Y=;
 b=YtQIY4JtUC4g4yciBEchnB8h4SM2Q6RgM4tAH19Bpl22NJnDdvf1EI3tsEn6OtZjJvHM
 6bBEkJSPreipZun/A2Q47Lrf+lNaAqsxnypaLuywUss/L92sU7YjyWBNrU6Thm6r7BEE0
 5XaXVBlBlhFojYs8TfwSLJMDiduimE+7KkQ64HuK9uHnsyltrtBxHIcJiHWHKDjch9ii+
 /p9v51R7PrBsBgHGZA/dyEGbKpx7pCMWMbgr6Zr6R0DsUY/x1u1nkNZ+RkIGhU/GB5DTm
 3X5sWGfVrOTY8ZjlNSqywjFF8/1EqQUiqD/FAm1hQ0Zc5WMDoJOHj67BEcT459TkmlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 921D91F00A18;
 Wed,  2 Dec 2026 20:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796243005;
 bh=PbfO+DBALMbgSP71bZIQq+AhQww4zKPH0YfPgFNGx2Y=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VPwuNGKIhSuO/gVVlQvYVn9ZBtKlTRHq3n8JEpm8BFUIap0N/bapxy3ncCJG4zR9C
 cv9+MBT2Uc8c+nWtIcuA2N/Suq6puSaL2eNmpxioDCR1zeFkSstHfaL0MlmYKoCf/a
 mu6tDe/3yVxqHi9T+54ANbpgKUmCrxgxLZtTdtg3v10ZmSYPGAbMm6R88cRknoODIj
 LJcsGNcY2DN5npALxnZwS2btv/xFrWDNxT2Uh7LZGLK75ayqZ9qRbeCKYU2NNFacDG
 4CFVGLw0/djdH3VNDJgwdiYeHkyKsc4pOncGn9vWK5YjnyDrc+IfxF6gq+M3fM9jVR
 EzCUEmAnr3GMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1BFE94F65C;
 Wed,  2 Dec 2026 20:23:12 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:53:09 +0530
Subject: [PATCH v2 1/2] drm/amdgpu: unmap exported NPA ranges even if the
 importer is gone
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-1-28b6d8de7c91@tuta.io>
References: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-0-28b6d8de7c91@tuta.io>
In-Reply-To: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-0-28b6d8de7c91@tuta.io>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Mukul Joshi <mukul.joshi@amd.com>, Felix Kuehling <felix.kuehling@amd.com>, 
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796242990; l=6075;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=q8KZMDxG2ceFTmtUfvpcWVp1PoI4jV8yg61lOa8UHb0=;
 b=BU1Plehd9uMpn6kayz6AdiVpBluTn6QNm9RVCqa9jtlpX+LMB0b/YQdpRAnZ614XBdNfvvgt7
 ypbqKOxZih8AhF4Z5b4wOgm2V5lRF5UwOIOC+62+pjGbTRLZaMzPg8k
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: bobmcd@tuta.io
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bob <bobmcd@tuta.io>

amdgpu_ualink_exp_cleanup_worker() revokes an exported BO in this order:
copy the importer bitmap, set PTE.X, send TLB shootdowns, unmap the NPA
range(s) from the local NPA VM in amdgpu_ualink_unmap_all_npa_addr(),
unpin and unreference the BO, and free the NPA VA range(s) of every
importer in the copied bitmap with amdgpu_ualink_free_all_npa_va().

The unmap is skipped for importers whose connection is no longer ready,
for instance because the link dropped or the remote reconnected under a
new generation after the revoke, or because its TLB shootdown failed:
amdgpu_ualink_send_tlb_shootdown() clears their bits in
exp_xa_node->importers_bitmap, which amdgpu_ualink_unmap_all_npa_addr()
walks, and the latter also skips any importer that fails the connection
check itself. Nothing unmaps those ranges later:
amdgpu_ualink_revoke_exported_memory() already removed the importer
entries from exp_handles_list, so a connection reset no longer finds
them in amdgpu_ualink_cleanup_exp_xa_entries(). The BO is freed and its
VRAM can be reused while the NPA VM still holds valid PTEs pointing at
it. In Source-Alias mode this happens whenever no importer passes the
checks, because the shared range is unmapped at most once.

The NPA VM is local to this device, so unmapping it does not depend on
the remote. Pass amdgpu_ualink_unmap_all_npa_addr() the caller's copy of
the bitmap, the same one used to free the VA ranges, and unmap every
range in it: once per importer in Source-Ident mode, once for the shared
range in Source-Alias mode. Importers that are not ready still get their
bit cleared. A connection reset that ran before the cleanup worker has already
cleared its importer's bit, unmapped and freed that range under a
reference that keeps the cleanup worker from running, so no range is
unmapped after its VA was freed. The other caller,
amdgpu_ualink_teardown_exp_xa_node(), passes the bitmap it frees the
VA ranges with.

Reported by the Sashiko AI review on v1 of the generation count fix.
This patch was drafted with the help of an AI coding assistant (Claude
Opus 5.5) from manual review of the code. It has been compile-tested
with W=1 on x86_64 allmodconfig. It has not been runtime-tested: it
needs UALink hardware and several nodes.

Fixes: 8ad8d0cdb4c3 ("drm/amdgpu: Cleanup exported UALink handles")
Signed-off-by: bob <bobmcd@tuta.io>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index d025b4183b29..f23dfed0c92e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -2746,7 +2746,8 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
  * only in Source Identification mode.
  */
 static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
-				struct amdgpu_ualink_exp_xa_node *exp_xa_node)
+				struct amdgpu_ualink_exp_xa_node *exp_xa_node,
+				const unsigned long *importers_bitmap)
 {
 	struct amdgpu_vm *vm = &adev->ualink.npa_vm;
 	u32 addr_mode = adev->ualink.info->vpod.addr_mode;
@@ -2755,6 +2756,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
 	struct dma_fence *fence = NULL;
 	struct drm_exec exec;
 	u64 npa_addr, size;
+	bool unmapped = false;
 	u32 remote_acc_id;
 	int r;
 
@@ -2767,7 +2769,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
 		return;
 	}
 
-	for_each_set_bit(remote_acc_id, exp_xa_node->importers_bitmap,
+	for_each_set_bit(remote_acc_id, importers_bitmap,
 			 AMDGPU_UALINK_ACCEL_MAX) {
 		if (addr_mode == AMDGPU_UALINK_ADDR_MODE_SOURCE_ALIAS)
 			imp_entry = &exp_xa_node->importer_entries[0];
@@ -2776,11 +2778,18 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
 		npa_addr = imp_entry->npa_addr;
 
 		if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
-					imp_entry->generation_count)) {
+					imp_entry->generation_count))
 			clear_bit(remote_acc_id,
 				  exp_xa_node->importers_bitmap);
+
+		/* Unmap even if the importer's connection is gone, and walk
+		 * the caller's copy of the bitmap since the TLB shootdown has
+		 * already cleared the bits of such importers: the NPA VM is
+		 * local, and the BO and the NPA VA range(s) of every importer
+		 * in that copy are freed right after this.
+		 */
+		if (addr_mode == AMDGPU_UALINK_ADDR_MODE_SOURCE_ALIAS && unmapped)
 			continue;
-		}
 
 		dev_dbg(adev->dev,
 			"UNMAP-NPA: Unmapping NPA:%llx, handle:%llx:%llx remote:%u pte:0x%llx\n",
@@ -2798,8 +2807,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
 				npa_addr, exp_xa_node->handle.handle_hi,
 				exp_xa_node->handle.handle_lo, remote_acc_id);
 
-		if (addr_mode == AMDGPU_UALINK_ADDR_MODE_SOURCE_ALIAS)
-			break;
+		unmapped = true;
 	}
 
 	r = amdgpu_vm_update_pdes(adev, vm, false);
@@ -2915,7 +2923,8 @@ static void amdgpu_ualink_exp_cleanup_worker(struct work_struct *work)
 	amdgpu_ualink_send_tlb_shootdown(adev, exp_xa_node);
 
 	/* Unmap all NPA addresses for this BO from NPA VM */
-	amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node);
+	amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node,
+					 orig_importers_bitmap);
 
 	dev_dbg(adev->dev, "EXP-CLEANUP: handle:%llx:%llx Unpin BO, pin_count:%u, importers:%u\n",
 		handle.handle_hi, handle.handle_lo, bo->tbo.pin_count,
@@ -4243,7 +4252,8 @@ static void amdgpu_ualink_teardown_exp_xa_node(struct amdgpu_device *adev,
 		AMDGPU_UALINK_ACCEL_MAX, importers_bitmap);
 
 	if (!bitmap_empty(importers_bitmap, AMDGPU_UALINK_ACCEL_MAX)) {
-		amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node);
+		amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node,
+						 importers_bitmap);
 
 		/* Unlink importers and unpin the BO once per importer. */
 		if (likely(!amdgpu_bo_reserve(bo, true))) {

-- 
2.56.1


