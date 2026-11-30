Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCE5606A31C
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vVDdAAuZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D085910F110;
	Mon, 30 Nov 2026 14:50:29 +0000 (UTC)
X-Greylist: delayed 2042 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 14:50:23 UTC
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2353F10F0FD;
 Mon, 30 Nov 2026 14:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796050221; bh=2aTHAFNVXappwggyRFURsknExbnqksDAkzvAzHxrM0M=;
 h=From:To:Cc:Subject:Date;
 b=vVDdAAuZK8couaUeLWaghdtfTVpqsqCLtOORjY9DERWMxx6Mj6ZnkJ1bx8W0VS+8W
 i60pHX0SNeZeEBFKrmIUQTzYwX23ivFK7p7SWuL5INUHKtej5CKh+oqadhfEind8o9
 xlBlKiDXJ4C7YaqIlqZ6TU/bg9YpyFlqGgotQ1oc=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id C92B9E72; Mon, 30 Nov 2026 22:50:18 +0800
X-QQ-mid: xmsmtpt1796050218t367g9b5s
Message-ID: <tencent_676B6B489057421A3AB8F3CC598DA5743607@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJR28V0EhYsmtm9lJCT4OT9CY0SM/LL3X2KOp6NZf2592BhZCo99
 5HSnYRHv01W/L6tlB331HGcJctpyx6LpV06uzZRd5+F+4e4TWcvL6G3tfl2D3CCofT6BrMXZWdsg
 Up05vOJhQ7nDPSjZe8RjRcztpeItlm4e3MAqeU1srkVCZ97EDU0viz21azcqPzjcMdEVBwpaZiFl
 pC1k1+K5+rKvPeGcR/AgbQ1dz8jg15Y5evtOJEDrpSjNx/KdgT8ChXuR+aLGtAlLs+nDtsQ13i6w
 Sd+0g3UfyuW3W+fCtM9RFXRpDjtbA3ap4kI1+m4c7TPthEf0mlKf5yN98hdqbDiVx7i+yhuiruX4
 sAOCaIF9ypkJ1lG3vDQ6Ev4FWgNthOdFklNauHR1+8CXE6R8jQgymd8iKpQR+b9L9sfzCK1Fm88a
 xzbfIws1c+Vk9IASxbLD4IHUfbl4dGq52yK6O07+6gO/eVZNkNejJI3D4gMGoWk+gEbpl4WjGG9O
 ZxUWlGDn4J/xiVdw6t7Jq6hC6BiZ+Ji/WKuYf8QrkiIjmXxL2jTV3iuRGbGr8QL4hR9HpaP508ey
 iu3xaVXyOYf42QfKX1qSIGxCGqE5JXdcFSXVPCfHOsOy8HoDBruN6JZt86D+H18wXLJM22/wnfRd
 TvEgQFrlDzzW/kqaN/kfaqU4oulKH+jq/yv+6aY5u3rMsdz0/tLtE+hDL37AMfdCTI69ZHY+sQS1
 n9ME7hI98WAmGk1/iqXC+UXVFQ/wkfVn8jLTi3f9ndKSdbsLpDvfftHIDaob/hN7GzUF6G57JJ7w
 yCUWCxcvINP59+gErrvPPTXX0X7p/Ob5Ef5ZuWwy8i/0kEdxxIj2FooVJFXmJvVa97UTYwl3sL9s
 m/XV0MqL4irMWA8xXzbWlQj2ATYpdig2RBcQn8r5Jjq3BTf/JLGKlw3Q2cheK0umro7JEKVdPRZ7
 hv8x4q4Mwhh3vemCfaELRO5UXK3LfkbaHOzulIZTEMzzFI4HUDDzFU9YJ2Rct2xTbGBqw/qXXejV
 8VvY/dLHSBhMOJyuLwNJ4C48KLG9xtJRgSa/stPQ5QVG4rpdMN2OB4/Agv+T39Mz5SsKxFpjPQJP
 nPhnFzMP8FadqzqB/CumLYYr5SlyuHrIYItQ3uWPlmkHb/Ezk=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lin Huiyi <xinghui79@qq.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, Philip.Yang@amd.com,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Lin Huiyi <xinghui79@qq.com>
Subject: [RESEND PATCH] drm/amdgpu: Unwind UALink peer GART mappings on
 sw_init failure
Date: Mon, 30 Nov 2026 22:50:15 +0800
X-OQ-MSGID: <20261130145015.536443-1-xinghui79@qq.com>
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

