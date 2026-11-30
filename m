Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D4D606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 15:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NUnDdBey
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90C2B10E1DC;
	Mon, 30 Nov 2026 15:07:28 +0000 (UTC)
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com
 [203.205.221.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 755D910E1DC;
 Mon, 30 Nov 2026 15:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796051240; bh=dLH1n5ZNyiUZCQXOrZ2Bk2oOS/t/6B62rcsP3G5zmrY=;
 h=From:To:Cc:Subject:Date;
 b=NUnDdBeyxNGooSZ1cUmjVDYyl5D3kC5dfpNPDAFGI/wx70PlhgOdBcJN+CNFLrdQ+
 ckPGWvdTf80fMuKPZwxBOoMQSm/qge+W4Q3F8uKDl/X7s/bPH2MLOg6bNTNn6aVkd1
 OKvbjtN/+g4MZBJjAOkpJYsBl91nqID0wfIvFn8s=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 188152C9; Mon, 30 Nov 2026 23:06:08 +0800
X-QQ-mid: xmsmtpt1796051168t0keew623
Message-ID: <tencent_A99010AF3A341E70C299491A29E935D65B08@qq.com>
X-QQ-XMAILINFO: NMGzQWUSIfvTZhrHH68wtLf85Bt06XLkitibglpVy3nHSgB++N39GMTdkLrnJI
 v1erZAUTmhTDDKaJpBpJApIIP6z/Jsean0l2MNCAJDo34Re4RT8OlMFsb8aYC94s9hrHZAe1JYPC
 b0mvQnKtt0aQc0eXC1N4YsQ9oxTVxc5YN7ySxv4uC24Dg5egx2av6jG2wpAc51qRPMqG4s9ULtmf
 lxEqFcUYmWmDMOi77kVJCD8kQ+34Y2E/XH1cTD6RVV740g25wzSGlKB36jBOCweXtqDNXJTy7UZe
 bQuGD8dtGNyr8XzEIG1aRzfPpuLi2y3iHVtGGgZyxapenOWlvsGFlRU/K9gDHoKMDD/IWDfc5Ksx
 74NDyJc/4zLRAor/MraXe/4G5DPEd0FV2sPe0kwM7czKvcfcKa7XyjqBkKJblSOGc+w78uEAPLCI
 JoLK+X+V9LpjS+IL2snrnSuajjDQ8XmhRQe/cAzdNAQGgC//xPEsGaaHJIzYnUJafxVa/316H7cY
 6Q5M3VRkuHS3goLdUVAEfhA2r5d1ov87z2ljJaMNJ79/UhHdfNYpVym+CZw4vYsEENt3z5C3rBd5
 /EseapTeQaeaPOZVplXvBsPeTVOkVuu6yGYxe9SayDHSP08cZN3M4Y+PupayUIYoNK6CGVDJdaqc
 KKZXU1MnUzUB/9TFfHP8efH23NyDYwCsI+3ERcSr7nOwR0e0MmsorGJ+n339qVY9+EDpY4iK2arj
 GXG0i/lpUvZRvfloa5UGowu2C12eZjaYNnH0fHt0s5yRKZin97paLwUeNlJRlkfTKETov7DxoW74
 wNFJXmvbzGMg4IKMzqVMEEbPnr6JUWudhhuDQziqfD+EISp4o4GNiPxSbXp6ysaP6Bz9nIHFrr4S
 AHooFvLdjVMGToVUwLisztwWZHdiFeqMXTZ67p34JwR9a6uhZ3D/jT59uO9/4JMJ21GXFzwxXJ2b
 Aeri7xe609pN+CFQ9YaLQGKkljUMvRDCNVVuoZujt/WZmMMyIRZ4uXtx6+mZGSRy0ZM8GIbHmBg6
 U5aUO+j6VEUrmWG8DH+COKaGss3TvIlGIcPyYBSLzJ3/GV2iSs0oYS35gLC9K+naV7gDGz70ZOM2
 +dvaUsnb4q2dvEwqMnt+lv0ToQjFeDAPVvYyMezXYnL3nR8IMmQ+RHZwdJUonruhoM3/Ii
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Lin Huiyi <xinghui79@qq.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, Philip.Yang@amd.com,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v2] drm/amdgpu: Unwind UALink peer GART mappings on sw_init
 failure
Date: Mon, 30 Nov 2026 23:06:04 +0800
X-OQ-MSGID: <20261130150604.552813-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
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
Move the peer mutex initialization ahead of the fallible mappings so that
fini can safely destroy the locks even when only some peers were mapped;
gart_unmap() already ignores unallocated nodes.

Fixes: 6e3834ceaf2f ("drm/amdgpu: Add UALink cross-GPU TLB shootdown and remote interrupt")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
v2: rename the existing out_sdma_entities_fini label to
    out_peer_remote_fini instead of adding a second label. v1 added a new
    label and left the old one without any goto, which triggers
    -Wunused-label (caught by Sashiko review). No functional change.

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index b4fac5ecab..140f8141b7 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -6186,6 +6186,12 @@ static int amdgpu_ualink_peer_remote_init(struct amdgpu_device *adev)
 	dev_dbg(adev->dev, "src_accel_id %u gart mapping flags 0x%llx\n",
 		src_accel_id, flags);
 
+	/* Initialize all locks before any fallible mapping so fini can unwind. */
+	for_each_set_bit(dst_accel_id, remote->active_accel_bits, AMDGPU_UALINK_ACCEL_MAX) {
+		if (dst_accel_id != src_accel_id)
+			mutex_init(&remote->peer[dst_accel_id].lock);
+	}
+
 	for_each_set_bit(dst_accel_id, remote->active_accel_bits, AMDGPU_UALINK_ACCEL_MAX) {
 		if (dst_accel_id == src_accel_id)
 			continue;
@@ -6193,7 +6199,6 @@ static int amdgpu_ualink_peer_remote_init(struct amdgpu_device *adev)
 		dev_dbg(adev->dev, "peer_remote to dst_accel_id %u\n", dst_accel_id);
 
 		peer = &remote->peer[dst_accel_id];
-		mutex_init(&peer->lock);
 
 		interrupt = &peer->interrupt;
 		shootdown = &peer->shootdown;
@@ -6353,12 +6358,13 @@ int amdgpu_ualink_sw_init(struct amdgpu_device *adev)
 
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

