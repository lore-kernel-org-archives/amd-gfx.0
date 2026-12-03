Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE22606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 02:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iY5zqcpK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04D32112740;
	Thu,  3 Dec 2026 02:06:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9AB4112727;
 Thu,  3 Dec 2026 02:06:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AD0CF44EE1;
 Thu,  3 Dec 2026 02:06:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796263590;
 b=qgaGAv3RWSwukpUkdO//uMf/F4qk7FAEUKeGXXjyiWSIxATWAWaHKczZxIYB5x7aHmWf
 WdyVhEKEC0qC9wDC+b5l7WZ0sevZZKdwfQ7XydbNeiItTgXenm06dvB1fGzd3yN3Va3PB
 uaX1SNVh4sOxhgVQDzOGwtbSg4MnOLnCGBez0NhU2T4o8s/JRQ/Ea1D0LETLMjTFYNnfz
 Mikff9pIqIBjEqLmeTfTcs2lTNL6+5igPG59FZWQSBa5LJ5dN3r0HhPV8WQAViQeli/54
 9hdvt880X5wFp/z+bS6f6njN7JQgRNfGFw5PZq3Izd5wAMTKOVRS3iBsGLRlHwVuR5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796263590;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=RwcUOg3jl9U96wCaxtplzGObf5M/eH3JpObtljhKgX8=;
 b=xDCAtMC4iYzI0+EGcBPDX8C7CskJ1HYnH2P+mjRgNbTlj/QWrra1iJmbQeJQxCRvLUAQ
 Zd8s8mrDYFDpPS4oAS0zIMFfjj/ucjSeXUjcdiS/OhwNSIP+4zrMF3wIA3ZFfXEaCq7t5
 X+i0iD16WYlXpIBw9BUw75hoyh+S/aoszMCjYcs/BbP8nJm5/ftf7lUCvyifvNDhhhjhZ
 67M64y51RVdAWZyODshpyV44YCZESX5aKqTr0m3gAGSCHAkxvScovCYhRocq+GbjTFRTm
 HX4rJ2N+HD5qLwFjNpwV3n5hrqZs4jNl73FHxORLAemyppmZ2q0quZHkO7TdbPm/CwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C919B1F00898;
 Thu,  3 Dec 2026 02:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796263590;
 bh=RwcUOg3jl9U96wCaxtplzGObf5M/eH3JpObtljhKgX8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=iY5zqcpKCD7SBWN3LQCKYfo1VlLR8aqJxeUpnmalJF+mapOXfhQDc2J3nA7d/q9gR
 othXL2CVp3aBc0phEBUq0L/SFYVQmCP04Iwt+pRLne4vIdC/LDVrsiLuOkiii9DDdA
 yXwpnOvXyBwQC+iSldwe729ozRZQY5fi73sxCgP59k7MhHzkhYei+4j8XbmbyBcnQq
 wPeKdh1mJSrKp8MM+e1aVDbNjz3cj1IyugFNqQJbv58rbZezZeiBrh2tURPJ8fz5lq
 +Tl3ipVxDuVneNYJO6RJQmhBJt3L3RTClKbg65vysODoAvjXIAqT7oRsYc8XlbpCN9
 0fU0J9xwBgzQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5630B4F73E;
 Thu,  3 Dec 2026 02:06:29 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:06:26 +0300
Subject: [PATCH 2/2] drm/amdgpu/gfx9: count both wave limit writes in the
 compute frame size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-gfx9-wave-limit-v1-2-8575fdbae19b@protonmail.com>
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
In-Reply-To: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nirmoy Das <nirmoyd@nvidia.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796263587; l=3165;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=Jiz1AJAx7sZpCDXAvKmJtcbTHpKiMfDCuMs3zSv6o8Q=;
 b=B7ZHXUW7/gY3EGsJBDFLip7VTJcLK3CYnIZXQYsBK7dG2Rlu2+7Df65BN0UtrhX14pPzG4klG
 ElF9yXrbVYpDMvYBIansxK/AcR8NbFAMoVAws3HFbBrKUxBdGl0Xdnk
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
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
Reply-To: erenozen@protonmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eren Özen <erenozen@protonmail.com>

gfx9 has the same single count as gfx8: on a high-priority compute
ring, amdgpu_ib_schedule() calls emit_wave_limit() twice per
submission, and each call writes SPI_WCL_PIPE_PERCENT_GFX and three
SPI_WCL_PIPE_PERCENT_CS registers, 4 * 5 = 20 dwords, but the compute
emit_frame_size counts only one call.

Here the shortfall is hidden today because the TLB flush is reserved
generously: SOC15_FLUSH_GPU_TLB_NUM_WREG * 5 +
SOC15_FLUSH_GPU_TLB_NUM_REG_WAIT * 7 = 51 dwords, while the TLB flush
and the PASID mapping write emit at most 22 + 5 = 27 on the GFXHUB used
by the compute rings (17 + 5 with MEC firmware that supports
write-and-wait). That leaves 24 spare dwords, which cover the missing
20. Count both calls anyway, so the frame size does not depend on that
margin.

The worst case becomes 170 + 125 * 7 = 1045 dwords, 1280 after
alignment, below the compute max_dw of 2048, so the ring size does not
change. This needs that max_dw of 2048 from "drm/amdgpu/gfx9: make room
for the SPM VMID write in the compute rings": with a max_dw of 1024,
amdgpu_ring_init() would hit WARN_ON(max_ibs_dw > max_dw) for every
compute ring. Because the TLB flush reserve covers the missing dwords,
nothing visible is broken today, so this patch has no Fixes: tag;
backported without that commit it would also trigger the WARN.

Tested on a Ryzen 7 5800H (Cezanne, GC 9.3.0) with a debug print of the
dwords each submission wrote. The test sent 250 high-priority compute
jobs of 1 to 125 IBs from two contexts in turn, with a GDS buffer in
every other job, a page table update before each job, a user fence and
AMDGPU_IB_FLAG_EMIT_MEM_SYNC. Besides the IBs (4 dwords each) they wrote
102 to 127 dwords. By the code, 40 of these are the two wave limit
calls, and the counts imply a VM flush in every job and a GDS switch in
almost every job of up to 102 IBs. All jobs completed and stayed at
least 74 dwords below the old 256-dword-aligned reservation. No WARNs at
boot, the compute rings are still 16 KiB, and the IB tests in debugfs
amdgpu_test_ib pass.

Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
index 68282c8a2035..b1c9a9e29bd2 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
@@ -7736,8 +7736,8 @@ static const struct amdgpu_ring_funcs gfx_v9_0_ring_funcs_compute = {
 		SOC15_FLUSH_GPU_TLB_NUM_REG_WAIT * 7 +
 		8 + 8 + 8 + /* gfx_v9_0_ring_emit_fence x3 for user fence, vm fence */
 		7 + /* gfx_v9_0_emit_mem_sync */
-		5 + /* gfx_v9_0_emit_wave_limit for updating mmSPI_WCL_PIPE_PERCENT_GFX register */
-		15 + /* for updating 3 mmSPI_WCL_PIPE_PERCENT_CS registers */
+		2 * 5 + /* gfx_v9_0_emit_wave_limit x2: mmSPI_WCL_PIPE_PERCENT_GFX */
+		2 * 15 + /* x2: 3 mmSPI_WCL_PIPE_PERCENT_CS registers */
 		2, /* gfx_v9_0_ring_emit_cleaner_shader */
 	.emit_ib_size =	7, /* gfx_v9_0_ring_emit_ib_compute */
 	.emit_ib = gfx_v9_0_ring_emit_ib_compute,

-- 
2.56.1


