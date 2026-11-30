Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9475C606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X8as9E7P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26AB510F604;
	Tue,  1 Dec 2026 08:00:09 +0000 (UTC)
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com
 [203.205.221.221])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FA6A10F0A8;
 Mon, 30 Nov 2026 14:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796048547; bh=2aTHAFNVXappwggyRFURsknExbnqksDAkzvAzHxrM0M=;
 h=From:To:Cc:Subject:Date;
 b=X8as9E7PDKXzCELeWUuIMme2ApBxxubqMdPSXb8MoWlhaRd8mcFB0R6hzjTy6UcIR
 pwiGKpD2XmvxqX8I9ln72bt5aWKBtProykudgfm17xdYa2yNc7MHNKgAdoUxzj8U0u
 ufd2GvJOBqfejbuAx0ykziQ55TNm+hATCpwVRgXc=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 3CB1C059; Mon, 30 Nov 2026 22:15:11 +0800
X-QQ-mid: xmsmtpt1796048111tug4vqnvg
Message-ID: <tencent_68AD21355F7D6938E09033A5356ED3E9AC09@qq.com>
X-QQ-XMAILINFO: NsK9ue+BZQY//4KuqxnuZzKuem8pNkWNtCOIWq90a+iPQXl+0nwY2yy+hx0rEH
 dVfuPcOLTF7dTiL4vEkZJwIsxFixxrlotoDlYM7RgxONUth8HWDsCgeWwwzQq9bAJjF18reQkUev
 p/APxtfbFaPW9033Q5uAySqjl8FCMGptGs93XSA29Al/cGtx7nmqD5NlXvBSK1CkHQZIsKAwELPT
 dLS3+WsfnGv2/DQdXlquZSXERyIcC0SINQ0Ni1bMm2BJ9fqe+Vhe3XPfGlmrlmWAYhOBCYvpmXx/
 eFnhRRSr+LHvNz04FcB0ve8Mv0a7E0swX8YPdtY+X8GxdLJ5IJnx8hacGA1NoeWvwxbdxvzUoLZ5
 D+yLBh4njbHnPA3uwG6Z5yRUSjKrl7FS7/hAJ3Zigxw3tOfk/Azk6y8ZnoerVGs70oGsgr3RrOgm
 Ye5jaWCa+JJdnQxsMf8ZtVElWlJefqCtVLcO0FRi1SWFSNAcZp5w+MxbUbKe1FSZ2El1z+pko+yb
 64Tbsj0naPrGciaw1FOR4hBRnUQrFrhGWdrGMOCYb340zOmcjc6vinSjmiSSZdd0pgtpCl4Hlxmp
 MzrmLhx0alwo5WZma8pTEAlVo7QqWmKGu7W9wAy77NPlOX0ogf5cwG9dYLoyerkYA6nqLGMKT7V7
 WRQOLe8SMSLtOMD2uDWP3JwmH2kfL8pUzXNHQ5o1rdYpcyXrSanz7XSDHCIfN9jy0xWlGff/PClB
 HwLwAGmBxhqrwpk2zNHf5ViEIs1LMJr+5rNgSmshSrWUn9atjviZz34aZcD2c5SmBh71gN69zEY+
 3D6iboBu57+rXTKt5qPhOfZAMsLRlYYbOKJVhjjsZ3gpVAjS8VikSR0YB93pw3BxbvVaWcXaeBOJ
 JAmL52ZFbKxuOCrkw5VFYw5OKD09VReQ5ZS4TeVLOenauzLxjlmpgYfEkcr7B2bwZrfX+8J1yIE0
 ATVppzXcxP6+WVN8KVirIKSpAgehcj8sKY9u+sOIauqREVP1bNuRBZJgaeMeTiXadN2937/8mLtH
 yTE/HpWUXhM54cqZK32H0rFjWuVqjj5zOwc3SBUSLRBC0hcKxWt6iLXp3etLRIt+nQe5ADTUyE/R
 dIDBaF
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Lin Huiyi <xinghui79@qq.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, Philip.Yang@amd.com,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] drm/amdgpu: Unwind UALink peer GART mappings on sw_init
 failure
Date: Mon, 30 Nov 2026 22:15:07 +0800
X-OQ-MSGID: <20261130141507.499034-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:58 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index b4fac5ecab..74c9e72727 100644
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
@@ -6353,11 +6358,13 @@ int amdgpu_ualink_sw_init(struct amdgpu_device *adev)
 
 	r = amdgpu_ualink_peer_remote_init(adev);
 	if (r)
-		goto out_sdma_entities_fini;
+		goto out_peer_remote_fini;
 
 	dev_dbg(adev->dev, "ualink sw init succeed\n");
 	return 0;
 
+out_peer_remote_fini:
+	amdgpu_ualink_peer_remote_fini(adev);
 out_sdma_entities_fini:
 	amdgpu_ualink_sdma_entities_fini(adev);
 out_npa_unmap:
-- 
2.56.1

