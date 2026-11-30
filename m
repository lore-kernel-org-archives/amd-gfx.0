Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89D5606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=aDtpKf1j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EE6F10F19D;
	Mon, 30 Nov 2026 15:15:37 +0000 (UTC)
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com
 [203.205.221.239])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C617B10F17D;
 Mon, 30 Nov 2026 15:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796051713; bh=U8jFdvC39k8n/+xuP4zNzyHsjRzZu3y3I/CmywWpERo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aDtpKf1j3GmtyfVnRbPAv34PxvNMxOTkG86a+AZN2R1hWsbVsUK9nlQA6QDa8alvn
 0pnOW8L7m+hQdh6ZWT7ho1bh0ED1cKl4bZ9irGb0tUM1H8dqPuKAW4fz+jnMGvQv8x
 oUiIWylgdQEkFwGOelZ4BLTHlzpeq1/m6LNEFi+I=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 3CB154BB; Mon, 30 Nov 2026 23:15:11 +0800
X-QQ-mid: xmsmtpt1796051711tp4xp4vfk
Message-ID: <tencent_319A1A51E953D6309045AF2534E170B19908@qq.com>
X-QQ-XMAILINFO: Nd44/NwdEDGN1FNRYvXXnpwMh5MYkhXFk7TqRSkUJlDZoGv92QU/XrhkOlo+1V
 tiE27S9UiM8cHbKK0BRCrLDMqxJ4pM/hkcKf9Wcnv3UrtR5qOSx1QC9JieH00TdMgPwVwflcXbIb
 XtY8TQrzYdUJqRoyr8Eg9tThr4x71Ln257Ek5b9I7ONZm5l1OWEiCQKWAANaHl4PX+3EYLR7S1sg
 LOqC9EnTHT4weFrLxh13s5iSaRJxQ8Pjj5MEvhqdnjaJ3kCQ94Ecbxqtmm7ht5OObtHadHE9u1ML
 ZiNL5u1wOdWHdw8R8tZpN3eIsEl7NohcjrU5X8Bn7oZU1y9EKRR4AYIPHcPo91351S4qYBV+k6sK
 4jP7QGuwJT8IPyOAFMNwyblQslZtuIs/ry+ZJE823TrOnwTue2BUUjViRJbFo+Ri5W2lw5c3KANB
 /g7FqbtrttTzi1QxwVZmafMbTebkFRh9wg7QyUbDcBwHwKvyZbXnTmVI35ojUaSvK3AiP+SHsOxx
 szS2bfdgu3b/UPdnDF3ARYsEeLFe1hl0VRBkeXaHkaw2dZ8x6W57ATW5qUJ4MDoZwNa9ms86ymkL
 +CFqumfIMob6joUctgaRy/Uqk/BHyfUV3GLBb64T8uNbLGbPnPBEXfR99nMmiQ7WbOhYHhckBVmr
 kqdEvRowafy3Ds+vuYapoROeoL/o80mAF/JbFt1hHC/ze0cSkEYh9qF4p7qb95HSskMH2dXxAYYL
 +h9d+DqsYpY5quFvC+mJA+zlpKjzxUMjfTIVFlk4denuIwVyuGiJHe5sQa8ItACHD9nNb6b1JlDV
 3FBjGw3G5fXJbpJlxfGH9cjaGUXrSw0fAWCsPLcTH3zrlgxwY/srzlvRB9RD0iBcgxp+c51C19Ch
 KiVFsxLC2A0cimLR8y9CyjezHii39EcwmJ9+pbyJtAhyZaBJwmSHb+0AcYo9f5vDSioRFNvfLNtD
 kynX4/n3GWHUfb5Af/rEBCyAuDSEdSfkXFxdpmVyxxa+/hUsGP9uS5MQQsEOCBkt9VL+Ya5Sq9Dj
 VmXQuWdwqxgqnjjpio0JzkLqERmjybEmTqnvokpKTG26+R9kYLSmbFduCP0Ggfm/S7qT0Y343b6+
 lbwJuvPwYkbAzK1j/s/Ocj1YhN1+Zckq7PsZ0B
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Lin Huiyi <xinghui79@qq.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, Philip.Yang@amd.com,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v3] drm/amdgpu: Unwind UALink peer GART mappings on sw_init
 failure
Date: Mon, 30 Nov 2026 23:15:07 +0800
X-OQ-MSGID: <20261130151507.562520-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <eaa4b394-aaaf-474e-b763-b8be1ae60a79@amd.com>
References: <eaa4b394-aaaf-474e-b763-b8be1ae60a79@amd.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_ualink_peer_remote_init() maps a set of GART ranges for every
remote peer. If one of the amdgpu_ualink_gart_map() calls fails, it
breaks out of the loop and returns an error, but the mappings created
for the peers processed so far are left behind.

amdgpu_ualink_sw_init() then takes the out_sdma_entities_fini path, which
only tears down the SDMA entities and frees the remote structure without
calling amdgpu_ualink_peer_remote_fini(). The already-allocated
drm_mm_nodes stay registered in the shared GTT manager after the memory
that tracked them is gone, corrupting the drm_mm state and leaking GART
space on every failed activation.

Fix this by calling amdgpu_ualink_peer_remote_fini() on the error path.
This is safe even for peers whose mappings were not created yet, since
gart_unmap() ignores unallocated nodes and mutex_destroy() copes with a
zero-initialized mutex.

Fixes: 6e3834ceaf2f ("drm/amdgpu: Add UALink cross-GPU TLB shootdown and remote interrupt")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
v3: drop the mutex_init loop and keep the per-peer mutex_init as
    before, since mutex_destroy() is safe on a zero-initialized mutex,
    so the loop was unnecessary. Pointed out by Philip Yang.
v2: rename the existing out_sdma_entities_fini label to
    out_peer_remote_fini instead of adding a second label, to avoid
    -Wunused-label (Sashiko).
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index b4fac5ecab..df716e2370 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -6353,12 +6353,13 @@ int amdgpu_ualink_sw_init(struct amdgpu_device *adev)
 
 	r = amdgpu_ualink_peer_remote_init(adev);
 	if (r)
-		goto out_sdma_entities_fini;
+		goto out_peer_remote_fini;
 
 	dev_dbg(adev->dev, "ualink sw init succeed\n");
 	return 0;
 
-out_sdma_entities_fini:
+out_peer_remote_fini:
+	amdgpu_ualink_peer_remote_fini(adev);
 	amdgpu_ualink_sdma_entities_fini(adev);
 out_npa_unmap:
 	amdgpu_ualink_metadata_npa_unmapping(adev);
-- 
2.56.1

