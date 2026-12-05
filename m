Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CC3606A332
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 00:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=YJ/7D+gd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB7B9113226;
	Sat,  5 Dec 2026 00:51:32 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8805011322E;
 Sat,  5 Dec 2026 00:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=+Z1+H+6NG1AHIAV0Ta8whdHb3Dkm45Y9yjpTgVrQXz4=;
 t=1796431886; x=2111791886; b=YJ/7D+gdKLDeNB2gqCJNnLaGPrAqMMBxvUtBJy3PtJbPjIO
 3DTUrCTqmAwdDETXSBJQpoViq1M8lXM06ZbPjUShRxB4XFsmaP/kyEAdJkWCeYwG02ctP7ZF/hLpm
 jjYR6BpE1L0JUnr6fnN98ZNwOrxrRkw8KuP7WSSWw1BZTxpw7IGIjlgXh/nBi+7MBnqwd7KYfrd6g
 a3nEK8/ekE2HGM9+I71+jAsAlSdLPjjq8204VX1E/dXoua8UGczApX7j4klmwm6so04yt1H8bzhPP
 qwc/1ragVuP3tTa+tSzvzOFV0kMTiPvaDksk9tUqWsg+fnK9s7XPQbqvV61icBDA==;
Received: from c-73-157-168-91.hsd1.or.comcast.net ([73.157.168.91]
 helo=localhost.localdomain) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <John.Harrison@Igalia.com>)
 id 1xZdzo-00000002KMl-2W6n; Sat, 05 Dec 2026 01:51:24 +0100
From: John Harrison <John.Harrison@Igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	kernel-dev@igalia.com
Subject: [PATCH 0/2] drm/amd/display: Fix a couple of test failures
Date: Fri,  4 Dec 2026 16:49:49 -0800
Message-ID: <20261205004951.404627-1-John.Harrison@Igalia.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Running the KUNIT tests with KASAN enabled hits a couple of memory
splats. So let's fix them.

Signed-off-by: John Harrison <John.Harrison@Igalia.com>

John Harrison (2):
  drm/amd/display: Fix use-after-free in
    dm_test_vblank_control_worker_enable_increments
  drm/amd/display: Fix null pointer deref during
    dm_test_i2c_xfer_no_ddc_pin

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c   | 2 +-
 .../gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crtc_test.c | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

-- 
2.43.0

