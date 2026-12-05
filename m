Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E7E606A322
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 00:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=c9SkouIl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA98E113229;
	Sat,  5 Dec 2026 00:51:34 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D065610ED0D;
 Sat,  5 Dec 2026 00:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=fr834JASYsE+bA8JnsZ6x91hJ0UvpSXVFln4wXyGEiI=;
 t=1796431887; x=2111791887; b=c9SkouIlnjdmRFlPjvT6Q74/Q8PpxAZQ+eDNPA+LKj5vNiD
 FArnrMryjrL1l+msPVqjRbRuQSkTeesvBeSctuKYTYpalbknaDbnPbfAKof3OQwXIUIZAAUOF54CS
 5iuw7t6rfTXlRfX9c+bzqLNUoYf3NOhVbRT8lC8QjIgpxxdnVR8nsz2HcQdG0YT/uclJzkY55JQC2
 ChVxsH3a4L1nEuqzPtNF885njBNvn94JCyhmTMF6f17Na+mmj0mOGgCHq8Xn0g/3Sp9Qv+33pq3lv
 L3CejLp+2KNeMHrNgq6/MIHm1uAL6WqHvaJT4W94BSTHq+nSBNX6ITVuTniBOPBw==;
Received: from c-73-157-168-91.hsd1.or.comcast.net ([73.157.168.91]
 helo=localhost.localdomain) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <John.Harrison@Igalia.com>)
 id 1xZdzp-00000002KMl-43sP; Sat, 05 Dec 2026 01:51:26 +0100
From: John Harrison <John.Harrison@Igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	kernel-dev@igalia.com
Subject: [PATCH 1/2] drm/amd/display: Fix use-after-free in
 dm_test_vblank_control_worker_enable_increments
Date: Fri,  4 Dec 2026 16:49:50 -0800
Message-ID: <20261205004951.404627-2-John.Harrison@Igalia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205004951.404627-1-John.Harrison@Igalia.com>
References: <20261205004951.404627-1-John.Harrison@Igalia.com>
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

The test runs a worker thread and verifies that it did something.
However, the worker frees up the work item object that the 'did
something' check inspects.

The check is actually looking at data inside a different object (AMD
CRTC) but using the work item object to get there. So just save a
pointer to the desired CRTC object and use that in the test instead.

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

