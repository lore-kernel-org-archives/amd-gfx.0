Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2944606A68F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=rggYCaUO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44A8010FD2F;
	Tue, 15 Dec 2026 21:00:37 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8E6510E229;
 Tue, 15 Dec 2026 21:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=RLkhFCQ0+XABzndPi326MiPoY3oF/sgvr1Fg1wcWKYM=;
 t=1797368402; x=2112728402; b=rggYCaUOXZ+BcVBxn1oyW1E5zP1B7/IHW4dvVV9TbBTlIR+
 RLfcXdlM5G61RlX+k6lqsZgUAgc782PlhFd2seFPM02pld0Ao33RI7LpoE4jjH+HtFwBykkRpqB6H
 8fiGYqj4RR+rKWroal/cAfo2zqZaR2MfkJxQrYsfU8jdF5Y9Kr2k2qyiSeIA2X/dQe+edaxl0zLHn
 jUTEE3UIB64jVWhHyTlcUChEkUM3Q3LP1HU9or5cm6IRB8tGcmHVg6TEVyROOOVCa3mXc2Nks1IEW
 PyfrgavMYsT40B92Kh/6yXr5V8Z4nB67LYD6JuobZJXEqjDevIXu7YwAchg+YmBQ==;
Received: from c-73-157-168-91.hsd1.or.comcast.net ([73.157.168.91]
 helo=localhost.localdomain) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <John.Harrison@Igalia.com>)
 id 1xdZcu-00000006YU3-1uE4; Tue, 15 Dec 2026 22:00:00 +0100
From: John Harrison <John.Harrison@Igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 Wayne Lin <Wayne.Lin@amd.com>, Sun peng Li <sunpeng.li@amd.com>,
 George Zhang <george.zhang@amd.com>, James Lin <pinglei.lin@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>,
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>, Roman Li <roman.li@amd.com>,
 Tom Chung <chiahsuan.chung@amd.com>, Kees Cook <kees+treewide@kernel.org>,
 Albert Esteve <aesteve@redhat.com>, Ray Wu <ray.wu@amd.com>
Subject: [PATCH v2 1/2] drm/amd/display: Fix use-after-free in
 dm_test_vblank_control_worker_enable_increments
Date: Tue, 15 Dec 2026 12:58:56 -0800
Message-ID: <20261215205857.2548254-2-John.Harrison@Igalia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215205857.2548254-1-John.Harrison@Igalia.com>
References: <20261215205857.2548254-1-John.Harrison@Igalia.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The test runs a worker thread and verifies that it did something.
However, the worker frees up the work item object that the 'did
something' check inspects.

The check is actually looking at data inside a different object (AMD
CRTC) but using the work item object to get there. So just save a
pointer to the desired CRTC object and use that in the test instead.

Fixes: 6455792e51db ("drm/amd/display: Fix KUnit tests for vblank control rework")
Cc: Wayne Lin <Wayne.Lin@amd.com>
Cc: Sun peng Li <sunpeng.li@amd.com>
Cc: George Zhang <george.zhang@amd.com>
Cc: James Lin <pinglei.lin@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>
Cc: Roman Li <roman.li@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>
Cc: Leo Li <sunpeng.li@amd.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: John Harrison <John.Harrison@Igalia.com>
Cc: Albert Esteve <aesteve@redhat.com>
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: John Harrison <John.Harrison@Igalia.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crtc_test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crtc_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crtc_test.c
index 88f4e9281c4e..fd6fde434ae0 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crtc_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_crtc_test.c
@@ -2019,14 +2019,16 @@ static void dm_test_vblank_control_worker_enable_increments(struct kunit *test)
 {
 	struct vblank_control_work *work;
 	struct amdgpu_display_manager *dm;
+	struct amdgpu_crtc *acrtc;
 
 	work = dm_test_vblank_control_worker_setup(test, true, 0);
 	dm = work->dm;
+	acrtc = work->acrtc;
 
 	amdgpu_dm_crtc_vblank_control_worker(&work->work);
 
 	KUNIT_EXPECT_EQ(test, dm->active_vblank_irq_count, 1);
-	KUNIT_EXPECT_TRUE(test, work->acrtc->dm_irq_params.vblank_irq_programmed);
+	KUNIT_EXPECT_TRUE(test, acrtc->dm_irq_params.vblank_irq_programmed);
 }
 
 /**
-- 
2.43.0

