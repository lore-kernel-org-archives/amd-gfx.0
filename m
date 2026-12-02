Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB59606A32C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 19:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJqhOelQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BF4B1124AD;
	Wed,  2 Dec 2026 19:56:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF3601124AD;
 Wed,  2 Dec 2026 19:56:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE0BA4131B;
 Wed,  2 Dec 2026 19:56:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796241386;
 b=DIbp42tUtKbtLXitChYcJLOLQF+cuopQuRiBr0JBdXQH3GBWBRBOA+4LtGHbTqWWllIi
 EfMMWlXIw2z4bRei9549bQMMQ6hVlU09IDKlXZCkfBRSPAJN4P7hjcAFQGWgjk+yMqEu2
 ej67PUYL1tPUp9Y+3wsL7WWflWAeYb2cmk3UVGoBzf/GnLpqBhOHo9Nd9zqDyanr9LcSz
 pJZKLNoGr8d+M6yENT6t1/o/URqP0oxyjhOaRhta68OALHqJdNCSHgVHi9ZK5I/qqMjDy
 wV4VO4WDku5H/Hkki5YYD/mScetZbbB+irddCUGDbQQos6M2cUHxMHVlNNcKNFZAAcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796241386;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=uFEqITnIHqXLFlOx4IxS6I/Mc9yfyaIYhnGP3z03p7c=;
 b=XtfZzg67wpGO3yxK04tQ+u6rJ0GO6bstbDIwqidLdKK4TdRw77Pp1mvKPpToHfCC8Q5W
 bXixxdybUstIJsF30q5rnCJP3DtKIDxdSghZVUdcAIf067I713qJQak0lWbXMvSOTRuyI
 w1dKjpm+vcg8UX/EqXTZOjLl80iCFa/akADvzNQWE/gM4a0moHZLx9HEwurXX2GhGQhYy
 RZoBj7oRTJuZpRdCi9wVzWxaNqrMv+JSjSBIAPdTPls6ENdx6u3FSuGwgcSc3gKHHKLvo
 y0wqIuxgKfRBcFAKkrOR1ZQGCRR11kmas7YkFUaiKCA5fmJbUgzBAQB7zVKcYK93H/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D6EF81F000C1;
 Wed,  2 Dec 2026 19:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796241386;
 bh=uFEqITnIHqXLFlOx4IxS6I/Mc9yfyaIYhnGP3z03p7c=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=HJqhOelQlgGgvkwp3HHYsV4ino6dcdrRTWdvZx96DeKs+UUQ+zoCltpmgQDphRF/a
 REwR83GNdDqB6pIH6TwaqIQDFyTHOm+3lgxjfZw0EWdY9btiE5wzV/EM1Oz6+jR/zw
 cxmtZEHLTKj6pygSlk0PYGd12z4iF7ATkSDIzWO8CQHMi0Gx/uDKzbXUx4Js16yWTT
 61vWSKnr3Mf3oPMzIxg1j+pvW5b2dNr5XkPDB6bBXFDCOxiDpbuiZETaLRekVGh8im
 dH+wHffk3ovngdH8ivIcduIXTxRSnt/d1Qtqld+LqF0f58lFwSvhZx3cwwP2nchqne
 aRslb8SaU30mA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 270C94F60A;
 Wed,  2 Dec 2026 19:56:20 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:26:19 +0530
Subject: [PATCH] drm/amdgpu: use the per-remote UALink generation count in
 Source-Alias mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v1-1-a2e17004b91c@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWNSw7CMAwFr1J5jaU0qC3lKohFSN1gPmkV1wip6
 t0xsBlpFm/eCkKFSeBYrVDoxcJTNql3FcRryImQB3Pwzre1d3sc+Y3aYHgOaVbU8OB8R2MQTJT
 jpHnBsT24ru+MTQ9WmgvZ7PdyOv9d9HKjuHzTsG0fW2zjFYcAAAA=
X-Change-ID: 20261203-fix-u5-amdgpu-ualink-alias-gencount-f68079768059
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Mukul Joshi <mukul.joshi@amd.com>, Felix Kuehling <felix.kuehling@amd.com>, 
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241379; l=7213;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=FXxghDOfQbo5Z8RRsPj9bHxDdSgcn0Lh9bNd6SD/73Q=;
 b=JHY636QSfI3T9Boe1Lz6gl54y1GR3oPCeLSovAAndKfqWLjWrVy/+wtrvlwDhvmEN3Ltqy7Mw
 OwWevBjmuGnAVFnTvsWO9QyB/kYd2nsOEJmM36b+3M1QQhAw/MJAU3k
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

The exporter keeps one importer_entry per remote accelerator, and stores
the connection generation count the remote imported the handle under in
that remote's own entry (importer_entries[remote_acc_id], see
amdgpu_ualink_process_npa_req_msg()). The revoke and timeout loops of
the cleanup worker read it from there.

In Source-Alias mode all remotes share one NPA address, which lives in
importer_entries[0], and four loops select imp_entry = &importer_entries[0]
to read npa_addr. They also pass imp_entry->generation_count to
amdgpu_ualink_check_conn_ready() and to
amdgpu_ualink_handle_connection_reset(): in
amdgpu_ualink_force_retry_rpcs(), twice in
amdgpu_ualink_send_tlb_shootdown() and in
amdgpu_ualink_unmap_all_npa_addr(). That is the generation of accelerator
0, whatever the remote is. Since a generation count of 0 means "any
generation" and a non-zero one is matched exactly, the result is wrong in
both directions:

 - if accelerator 0 did not import the handle, entry 0 holds 0 and every
   remote is accepted, including one whose connection has been
   re-established since it imported the handle;
 - if accelerator 0 imported the handle under generation G0 and another
   importer R imported it under a different generation, R fails the
   check: its bit is cleared without sending a TLB shootdown, and the
   connection reset for R is skipped or done against the wrong
   generation.

In Source-Alias mode the unmap of the shared NPA address is still done
once, for the first remote that passes the check. This patch does not
change that policy.

Use the generation count of the remote's own entry in the four places, and
keep imp_entry for the shared NPA address. In Source-Ident mode imp_entry
already is the remote's entry, so nothing changes there.

This issue was found by manual code review with the help of an AI coding
assistant (Claude Opus 5.5), which also drafted this patch. It has been
compile-tested with W=1 and smatch on x86_64 allmodconfig (no new
warnings; the only warnings are four pre-existing ones in this file). It
has not been runtime-tested: it needs UALink hardware and several nodes,
and no reproducer was built.

Fixes: 8ad8d0cdb4c3 ("drm/amdgpu: Cleanup exported UALink handles")
Fixes: 003da01f2022 ("drm/amdgpu: Send TLB shootdown on exported memory unmap")
Fixes: e6b969fe8d28 ("drm/amdgpu: Reset UALink connection on failed TLB-shootdown send")
Signed-off-by: bob <bobmcd@tuta.io>
---
Note for the amdgpu maintainers (not part of the commit message):

This patch only fixes which generation count is used. It deliberately
leaves the Source-Alias unmap policy alone, and I am not sure it is
right: amdgpu_ualink_unmap_all_npa_addr() and
amdgpu_ualink_force_retry_rpcs() act once on the shared NPA address,
gated on the first set-bit remote whose connection check passes. If no
importer passes, the shared NPA range is still freed
(amdgpu_ualink_free_all_npa_va()) without the unmap. Should the
alias-mode PTE.X and unmap of the shared NPA range run unconditionally,
since they do not depend on the remote?

Also note the check becomes stricter in one case: when entry 0's
generation_count is 0 it used to match any remote, and now each remote
is compared exactly. An importer whose bit survived a reconnect can
therefore cause the only unmap to be skipped.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index d025b4183b29..1546c5d5c675 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -2614,7 +2614,7 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
 	struct dma_fence *fence = NULL;
 	struct amdgpu_bo *bo;
 	struct drm_exec exec;
-	u32 remote_acc_id;
+	u32 remote_acc_id, gen_count;
 	int r;
 
 	bo = exp_xa_node->bo;
@@ -2633,6 +2633,10 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
 		else
 			imp_entry = &exp_xa_node->importer_entries[remote_acc_id];
 		npa_addr = imp_entry->npa_addr;
+		/* The generation count is per remote, also in Source-Alias
+		 * mode where imp_entry is the shared importer_entries[0].
+		 */
+		gen_count = exp_xa_node->importer_entries[remote_acc_id].generation_count;
 
 		/* If the connection state changed while we are freeing
 		 * the BO, then ignore this importer. We will unmap this
@@ -2641,7 +2645,7 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
 		 * the importer_bitmap in the same function.
 		 */
 		if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
-					imp_entry->generation_count))
+					gen_count))
 			continue;
 
 		/* Set PTE.X = 1 */
@@ -2695,7 +2699,7 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
 	u32 accel_id = adev->ualink.info->ppod.accel_id;
 	struct amdgpu_ualink_importer_entry *imp_entry;
 	u64 npa_addr, size;
-	u32 remote_acc_id;
+	u32 remote_acc_id, gen_count;
 	int r;
 
 	size = amdgpu_bo_ngpu_pages(exp_xa_node->bo);
@@ -2712,9 +2716,13 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
 
 		npa_addr = STRIP_NPA(imp_entry->npa_addr);
 		npa_addr = GENERATE_NPA(npa_addr, accel_id);
+		/* The generation count is per remote, also in Source-Alias
+		 * mode where imp_entry is the shared importer_entries[0].
+		 */
+		gen_count = exp_xa_node->importer_entries[remote_acc_id].generation_count;
 
 		if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
-					imp_entry->generation_count)) {
+					gen_count)) {
 			clear_bit(remote_acc_id,
 				  exp_xa_node->importers_bitmap);
 			continue;
@@ -2737,7 +2745,7 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
 			 */
 			amdgpu_ualink_handle_connection_reset(adev, remote_acc_id,
 						AMDGPU_UALINK_CONN_NOT_READY,
-						imp_entry->generation_count);
+						gen_count);
 		}
 	}
 }
@@ -2755,7 +2763,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
 	struct dma_fence *fence = NULL;
 	struct drm_exec exec;
 	u64 npa_addr, size;
-	u32 remote_acc_id;
+	u32 remote_acc_id, gen_count;
 	int r;
 
 	size = amdgpu_bo_ngpu_pages(exp_xa_node->bo);
@@ -2774,9 +2782,13 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
 		else
 			imp_entry = &exp_xa_node->importer_entries[remote_acc_id];
 		npa_addr = imp_entry->npa_addr;
+		/* The generation count is per remote, also in Source-Alias
+		 * mode where imp_entry is the shared importer_entries[0].
+		 */
+		gen_count = exp_xa_node->importer_entries[remote_acc_id].generation_count;
 
 		if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
-					imp_entry->generation_count)) {
+					gen_count)) {
 			clear_bit(remote_acc_id,
 				  exp_xa_node->importers_bitmap);
 			continue;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-u5-amdgpu-ualink-alias-gencount-f68079768059

Best regards,
--  
bob <bobmcd@tuta.io>


