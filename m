Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B8C606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 02:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4dCDgea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9D3510E638;
	Mon, 28 Dec 2026 02:34:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8043E10E638;
 Mon, 28 Dec 2026 02:34:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 233EC60D83;
 Mon, 28 Dec 2026 02:34:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798425289;
 b=SZH4aF3kG5ZQuNIo2bKStEkBXo0NLSb67WrgVwaDYLuUktXCA4Ot+/ktOMJAx9IOFnlv
 9xouuElULx0rsOkHjMcTLI8757zw77sQYIk96yMkbsyVA2jZVftF28UwmKlLxaxk4CvG3
 frcxE4jRvwaxCc4WKdMHyNDnaqqArMjjDZNnOUrcI7e47deqKZ1uV1eXwEUg+oc9cNsgq
 tRdDVayD4XJvbZdnus9/hLtbgzl+GU5pYlxCNySNqgM63HApmtMGJ7pv2/PtoGfzk68gW
 WELm9csXLykNtWa0QYFodjtnH/arKZpHBAXM0aW6RYWFo1V5AK9TzBFfKMv0P0uJ1aw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798425289;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=GWdHEm9iTLM5cYdrNJ4m8VpykXz37L7I1D1B8Yt8bQU=;
 b=tERmeB1Vwh1ZAmuUmNMsJ+VOtUwVABaoqoBQOzVwzCjOgKlcwzSLqp+ghll1o6Z2hJ/T
 21T4ZG/KLhLrFhmccN32q3XMUDHRICcsJvVvMcVEmTFwiC2lTbAWuRGOjQNaGQv4wyVdF
 /7lrSQ/jZqkRsFJi2Iqi6giQgyjtfJgF4XO+taVvDqICmbmOs/Ns64Ss8jVVxk4oAJ22i
 2uvucDxw898tnTSpGB4dtHq2AgxuUb7MS3Oproj2YEqpy+xFmFdRgTSpv5ngL72cSw3Cg
 XX2dRfv1f+FbjTl0NmJ9NSu0ppYFqg0ZaXTuaKm/7BiTSO3BC/ewTmlGsjgjxZN2hcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 52E061F000D9;
 Mon, 28 Dec 2026 02:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798425289;
 bh=GWdHEm9iTLM5cYdrNJ4m8VpykXz37L7I1D1B8Yt8bQU=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=G4dCDgeazgGYYeVfcuQ+BPC+HSDsQGkDFijlUFtfnj+HXgBnrMFrKZlCr7nJsF6LG
 +L0BnSmCyAz3W9LRpBgA29082+h7WhLrx3JwfSanTgVsJaAr25LeLTDT1cRwvdYW6z
 4NcrFJEO6M1S3HKkmWVI3XTK2jm5tLle5CQGmNwwp8uDM8OUJcRJJTztxeQIFp0NjF
 WQAYtblXKNuxuui++ZEhx9mNz9lBQwKIixkjxn/PZ+fvBqBJDv6DaRyMvUdzyAYTE5
 s2Oj28FcaSPE+TsofKbenyLhwD8xp+VyNXoOiK8cQXpc1WHHpSyhQE8lKb58fZiJXq
 ULrW234vwQQWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AB61C5824A;
 Mon, 28 Dec 2026 02:34:48 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 02:34:47 +0000
Subject: [PATCH] drm/amdkfd: Zero the system pages when migrating from VRAM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-amdkfd-zero-page-v1-1-a301bb9bb386@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMbKMWsC/yXMyw5AMBCF4VeRWWuiTYl6FbFodTDEJS0ixLsrl
 l9Ozn+BR0fooYgucLiTp3kK4HEEdaenFhnZYBCJyLgQOdOjHRrLTnQzW3TYJc+MTpUyVioIt8V
 hQ8eXLKvffjM91uvbgft+AAirZ850AAAA
X-Change-ID: 20261228-amdkfd-zero-page-416ba599bd49
To: alexander.deucher@amd.com, Felix.Kuehling@amd.com
Cc: dri-devel@lists.freedesktop.org, simona@ffwll.ch, 
 christian.koenig@amd.com, airlied@gmail.com, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798425287; l=2770;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Ftq8sioxm62POFj93wl6BDONy+KaQdwkHdahg41+fhY=;
 b=k4NNF8N1bwHzIrjXN4EU223zp92U3OkPJt9TsRqIPLLSKx14GttUaiQdGJI5/h/TrPuseawzr
 /RL2lEYAkAJABABsj6AUAIaZt6e2Bf0AuTIuK9isvz3BdvigMZv0G92
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: shyckless@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

svm_migrate_get_sys_page() allocates the destination pages for a VRAM to
RAM migration with GFP_HIGHUSER, so they still hold their old contents
until the SDMA copy has overwritten them.

The copy can fail. When a GPU reset cancels the SDMA job, its fence is
signalled with an error. svm_migrate_copy_done() only calls
dma_fence_wait(), which returns 0 in this case as well, and
svm_migrate_vma_to_ram() ignores the return value anyway. The page is
then mapped into the process with whatever data it held before, which
may belong to another process or to the kernel, unless init_on_alloc is
enabled.

Allocate the pages with __GFP_ZERO, so that any part of a page that the
copy did not overwrite contains zeroes instead of stale data. This does
not recover the data that a failed copy loses. Commit 835745a377a4
("nouveau/dmem: Fix vulnerability in migrate_to_ram upon copy error")
fixed the same problem in nouveau this way.

Found with a static analysis tool and checked by hand.

Fixes: 48ff079b28d8 ("drm/amdkfd: HMM migrate vram to ram")
Cc: stable@vger.kernel.org
Reported-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Not tested on a real GPU, as I don't have the hardware. I also have not
measured the performance impact of zeroing the destination pages.

I tested kfd_migrate.c with and without this patch in QEMU, with stubs
for the amdgpu and kfd functions it calls, by migrating 2048 pages to
VRAM and back:

                          before               after
  copy done               data correct         data correct
  copy skipped (stub)     1019 pages with      all pages zero
                          stale data from
                          another process

The test code is available to the maintainers on request.

I chose __GFP_ZERO over checking the fence because migrate_vma_pages()
has already run when svm_migrate_copy_done() is called, and because only
the fence of the last chunk is kept when the copy is split.
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 3c994f2b380b..1ad4928c5b81 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -254,7 +254,11 @@ svm_migrate_get_sys_page(struct vm_area_struct *vma, unsigned long addr)
 {
 	struct page *page;
 
-	page = alloc_page_vma(GFP_HIGHUSER, vma, addr);
+	/*
+	 * Zero the destination page so that a failed SDMA copy cannot
+	 * expose its previous contents.
+	 */
+	page = alloc_page_vma(GFP_HIGHUSER | __GFP_ZERO, vma, addr);
 	if (page)
 		lock_page(page);
 




