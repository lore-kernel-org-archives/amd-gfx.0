Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75EF606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=GRd/TE7+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C6D110F0A4;
	Wed, 23 Dec 2026 08:46:21 +0000 (UTC)
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EA4B10EB23
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 08:16:26 +0000 (UTC)
X-Envelope-To: amd-gfx@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=vxPTyW9rmZ/c6RjE7HBAtDKq0o9/3r/GDng6mIKZ6SQ=; 
 c=simple/simple; d=cwooper.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798013784; v=1; x=1798618584;
 b=GRd/TE7+8zGXGnXTSgR6LzZSTxZTNu9vO2L/qrCq1iOrcnPpjXl0SWII7qQE0v4zX+geYIjl
 sSVciIqgiKhzAVUruhRy+6eQt4JEYCLht4DN3ZLUWy8Cz/4kaR0LJuOdUjRHlOa3VaIC1oRHTHT
 UdTItq+OQul4Fk9By0lToOnNKiwFpu3eTnJW8/L+NG6yl2JGncWG/fWfH/NnTVMPVLTxapfEI/3
 iaMCPSMTn89NvEphu3HD/hBf1TN3mikXNH4M7501OYM83EzeW7ylTLE/AE3XEZUV3rg17osoP5X
 O3ZQJIA6nISIJkdBa/YktS7Vc86EJojhNgBCy3yXmMPjQ==
X-Envelope-To: amd-gfx@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id e10d9fc6f9064b7b;
 Wed, 23 Dec 2026 08:16:24 +0000
X-Mizu-Trace-ID: e10d9fc6f9064b7b
X-Migadu-Flow: FLOW_OUT
From: Cooper Morgan <ext-github@cwooper.dev>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Wayne Lin <wayne.lin@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 Jun Lei <jun.lei@amd.com>, Dillon Varone <dillon.varone@amd.com>,
 Nicolas da Luz Duque <nicolas@daluzduque.be>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amd/display: Remove phantom streams that have no plane
Date: Wed, 23 Dec 2026 00:16:12 -0800
Message-ID: <20261223081613.3010603-1-ext-github@cwooper.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:46:20 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the phantom plane allocation fails in
dml21_handle_phantom_streams_planes(), the phantom stream has already
been added to the state and stays there without a plane.
dc_state_remove_phantom_streams_and_planes() skips pipes that have no
plane, so it never removes that stream. The next validation maps it as an
ordinary stream, and dml21_program_dc_pipe() then copies from its phantom
pipe_regs, which are NULL:

  amdgpu 0000:03:00.0: [drm] *ERROR* Failed to allocate phantom plane.
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:memcpy+0xc/0x30
  Call Trace:
   dml21_program_dc_pipe+0x1e6/0x300 [amdgpu]
   dml21_calculate_rq_and_dlg_params.isra.0+0x1f2/0x8e0 [amdgpu]
   dml21_mode_check_and_programming+0x206/0x270 [amdgpu]
   dcn401_validate_bandwidth+0xca/0x230 [amdgpu]

This became common in 7.3.9, where commit 693c2e04e3f1 ("mm: kvmalloc:
Bail if called with soft or hard IRQs disabled") stops the 336 KiB
allocation from falling back to vmalloc inside DC_FP_START().

Drop the plane check, so that phantom streams are removed whether or not
they have a plane.

Tested on an RX 9070 XT by splitting every free order-7 block so that the
allocation fails, then switching the refresh rate. 7.3.9 panics on the
first switch. With this change it kept running through 24 failed
allocations in a minute.

Fixes: 012a04b1d6af ("drm/amd/display: Refactor phantom resource allocation")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6307
Suggested-by: Nicolas da Luz Duque <nicolas@daluzduque.be>
Cc: stable@vger.kernel.org
Signed-off-by: Cooper Morgan <ext-github@cwooper.dev>
---

Notes:
    I used Claude to help track this down, and to write the patch and the
    module that forces the failure. I ran all the tests on my own RX 9070 XT.
    The module is attached to the issue above if you want to reproduce it.

 drivers/gpu/drm/amd/display/dc/core/dc_state.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_state.c b/drivers/gpu/drm/amd/display/dc/core/dc_state.c
index 7eadf802c3e9..f045667aa7de 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_state.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_state.c
@@ -1002,7 +1002,7 @@ bool dc_state_remove_phantom_streams_and_planes(
 	for (i = 0; i < dc->res_pool->pipe_count; i++) {
 		struct pipe_ctx *pipe = &state->res_ctx.pipe_ctx[i];
 
-		if (pipe->plane_state && pipe->stream && dc_state_get_pipe_subvp_type(state, pipe) == SUBVP_PHANTOM) {
+		if (pipe->stream && dc_state_get_pipe_subvp_type(state, pipe) == SUBVP_PHANTOM) {
 			phantom_stream = pipe->stream;
 
 			dc_state_rem_all_phantom_planes_for_stream(dc, phantom_stream, state, false);
-- 
2.56.1

