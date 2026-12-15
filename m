Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FF9606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 15:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDwE4/yx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 153F0112035;
	Tue, 15 Dec 2026 15:23:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C903112035;
 Tue, 15 Dec 2026 15:23:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 549464162C;
 Tue, 15 Dec 2026 15:23:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797348191;
 b=UksjmlFz5euV7ouaCxOBcW7kwxLak4rvOyHY+ggAA4p73yosYCHA/jvAJb9KKiJnEiTN
 YQ+3cqX9UMIVoq9f9ReJAvfnv5H+awrwXAYH8SaLE61NkZHgojIjp1RmeKvLORMbjwGdy
 zl5UPAO807GJvDD0qfIQocceHrhRULsIHAU+zrx6N+eVLnY2hXG0oGp8qQZD8i7bmtBpw
 n89RXN6bxP5W/JYgPSrGxKOzmEMXZxvTD+ztABtM+S95WN7jxGKnDqPXYwybrbMgMaSYo
 gNA9XvZDq9SchnqFTCOPktezPutuzJXbpc3Uf5r4NKmZH9F0TnPkjYg+Z/TZJTb5DSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797348191;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=6hNDAvUM7PCttvNzKhEYrXS0BZVw5yvoNhNhYvNjrg4=;
 b=PNx5b1yJa2yDGSv3u8LgHYGvfqFwVQrk2EIDpydGyjfG0EtqaDwLO/eWps8VjsTENEqA
 on1mr0trLauGf7HD+V7n4D6DPJ8jNwQQuJQOaaw+3oQb4gUWgrM87abQn0qiBkebg340N
 BI+yApdWNd6m8g4mXbrLmeULhv+2j0MHD9fB0u9vNC9ujIkfIaM8WWJjgTGTrGkGEkJtz
 u/vL9/CztUIw/3MLXLYuPQ8AAgWMzaXFBr51cRGRxVaOuKCzn0EyDZAjVo24sZGbF1wh4
 GKQ1561Zbw84ZFWg2toyYZAuw5yp4qN5Bvx5nGNLYOCdiu5QeOcidQCcrRrlcreZgbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B9D4D1F01564;
 Tue, 15 Dec 2026 15:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797348191;
 bh=6hNDAvUM7PCttvNzKhEYrXS0BZVw5yvoNhNhYvNjrg4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=aDwE4/yxn2zeVnVbHv23a5Usuljbme2jlJyxZFAluDLgE3SJq5laf49UkVH2no+hW
 Iag3iPUpjeSN0gSOs1KnCiUMxLJvA/WQKsAigNUYlj4ugKVdwvkAJ7pxOp77QpF1o4
 oHt6ggwEqtwT2TD7UDd2+EknoYlq7OXf3OZO2AbgxO+AhmdPiBgxRNh7VCOQXd1Nc/
 VDgaiCN2sw4dypUADolEbWa1YSYJ8sKWv99TpfxfYpJitoQTWu6uc68f5/2yu78RnL
 lpWiAtB+6qzb2M/kM74jN6LF7pKzRG3I2aLuFcQUMZUUiF8KvSxNIIwe9sv26L93ay
 yddes74d0xUUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4A335541F9;
 Tue, 15 Dec 2026 15:23:10 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 15:23:09 +0000
Subject: [PATCH v3] drm/amdgpu: unmap GART dma pages before free
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFxbIWsC/yXMQQ6DIBBA0auYWTsJYLXRqxgXKCMdE5GANE2Id
 5e2y7f4P0OkwBRhqDIEenPkwxU0dQXLSztLyKYYlFCdVLJFvRvrE1odTkxu1x5X0XQ9PYV5tBJ
 K5wOt/Pk9x+nvmOaNlvM7guu6AQDmwwR1AAAA
X-Change-ID: 20261215-amdgpu-gart-unmap-f0369e70d451
To: alexander.deucher@amd.com, christian.koenig@amd.com
Cc: airlied@gmail.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, michail.tatas@gmail.com, simona@ffwll.ch, 
 amd-gfx@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797348189; l=2294;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=0jln8F+jG3dOKkn2PvpC1x4As6vwZrm5zyM3QydEA30=;
 b=fiS8jgPulQmwch6FQ4AJWksE/q0GuohJh63VnCWXx9xJfJKYV9/QVL4x4h9jasLoBRNFH28sU
 KRDK/k0Eyr1DgXql1nzhd5xDTgy9ejsyiRLYICDgbgwj0mkpBNj3tN8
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michail Tatas <michail.tatas@gmail.com>

amdgpu_gart_table_ram_alloc() maps the GART dma pages
and neither the error path nor amdgpu_gart_table_ram_free()
unmaps those pages before freeing them, which could leave
the device writing to freed memory.

Fix by unmapping the GART dma pages before freeing them.

Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU")
Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
[Suyuan Wang: rebased, added the Fixes tag]
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
v2 was sent on 24 September and has had no reply. I am resending it
rebased on the GART fix below, with a Fixes tag. Michail is still the
author.

This applies on top of "drm/amdgpu: Unreserve the GART BO before
freeing it on bind failure", which Alex has applied. That patch changes
the code just before the error labels here.

Changes in v3:
- Rebase on next-20261211 plus the patch above.
- Add a Fixes tag.

Changes in v2:
- Fixed a null dereference possibility based on review
  from sashiko

v2: https://lore.kernel.org/all/arVDZbkfZbzfvKO4@michalis-linux/
v1: https://lore.kernel.org/all/arKhDFCSoPDNYaxX@michalis-linux/

Compile tested on x86_64 (W=1). This code is only used when the GART
table is in system memory (gmc_v9_0 with real_vram_size == 0), and I
don't have such a system.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
index c4c21dbbbdbf..116c646b86a8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
@@ -209,6 +209,8 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device *adev)
 error_resv:
 	amdgpu_bo_unreserve(bo);
 error:
+	dma_unmap_page(&adev->pdev->dev, dma_addr, adev->gart.table_size,
+		       DMA_BIDIRECTIONAL);
 	amdgpu_bo_unref(&bo);
 	if (sg) {
 		sg_free_table(sg);
@@ -240,6 +242,8 @@ void amdgpu_gart_table_ram_free(struct amdgpu_device *adev)
 		amdgpu_bo_unreserve(adev->gart.bo);
 	}
 	amdgpu_bo_unref(&adev->gart.bo);
+	dma_unmap_page(&adev->pdev->dev, sg_dma_address(sg->sgl), adev->gart.table_size,
+		       DMA_BIDIRECTIONAL);
 	sg_free_table(sg);
 	kfree(sg);
 	p = virt_to_page(adev->gart.ptr);




