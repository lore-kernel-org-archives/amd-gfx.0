Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E272606A339
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ZDy+3Omi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F392710E21C;
	Tue, 15 Dec 2026 21:00:03 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B33DC10E21C;
 Tue, 15 Dec 2026 20:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=SwT7uUgM4w3Mmr5QRwsaVHvR/l6lePeG6gQqiKa+vtw=;
 t=1797368398; x=2112728398; b=ZDy+3OmiY45vIJJKJVljVhfDw1/762G2rEDApw3nJU8MwIn
 DYKhGMFxwPTT/UlcTx92R97obg+4wi/jVVY9tcwnYBGNm+JUsA5cHDozXCSIjefUi1whT1koDqz7L
 TNPldGJmUL+xfRGdQgBMEFcrqu/KbgqsDiPiEQjghB7j1Rd1x7nfv8WrcjB57ZpwJihJEbUsz/Vz0
 6WMSOh6cEQWcLd/T+ff9atugyt8Un4YSZl+JV3vuV+U7Pm1GL5asgbrCs+BtRHSxWpgJC8S8tskYS
 fwhsZKQxkgWW7kkAYy4T6aX+e9a43NZRceG4eOscFT7NZme2tYVCMFSx0YygZk5g==;
Received: from c-73-157-168-91.hsd1.or.comcast.net ([73.157.168.91]
 helo=localhost.localdomain) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <John.Harrison@Igalia.com>)
 id 1xdZcq-00000006YU3-3KiL; Tue, 15 Dec 2026 21:59:57 +0100
From: John Harrison <John.Harrison@Igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	kernel-dev@igalia.com
Subject: [PATCH v2 0/2] drm/amd/display: Fix a couple of test failures
Date: Tue, 15 Dec 2026 12:58:55 -0800
Message-ID: <20261215205857.2548254-1-John.Harrison@Igalia.com>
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

v2: Add Fixes tag to first patch.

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

