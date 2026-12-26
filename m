Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0250E606A31A
	for <amd-gfx@archiver.kernel.org>; Sat, 26 Dec 2026 17:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6hynTU8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77B7B10E52E;
	Sat, 26 Dec 2026 17:04:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BF3F10E3A9;
 Sat, 26 Dec 2026 17:03:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1EC960F3D;
 Sat, 26 Dec 2026 17:03:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798304637;
 b=ChOavXUr4AC9d6gWxHv5Dfp2XHtHP6UMXgCD1g9T6TeqOohg2wyjQFeyBBH2AmsZ7Lq3
 9rKTc/KVZs82WD/XAHlu4MTCrgXcWWqHMWn+B2zaQru7ukrle9XyH2uowHFCpKnSc1S+2
 K6oZ7JPNva78cCPVcEfJdY/lEgFQzS06BzmaMBGpBEFi6/ZmvfDot6zrXWw8f3Ioyc2AS
 MMxoSDlTr55CqfRSrYxve2qounQU0v/SWCfrX3qrogmWh0VEvMbfZEFwdvTnHnEfr2egb
 4+BQxrY8qkErAUvBh0Yl5RP/wT/U0g3mX3YCxsSXZxeWPa75Go5SNlc2WNes+Hr3TKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798304637;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=fru0XrQ1kwuRgp2nAyxxhnohHG8rZVErsdyLGJZFWm4=;
 b=KQN7bOXxNn0RV42xFSGFjFq9grdZ9zO1JOkHNvoPAU04kb/tpyYJZnTuZvqCRqzFaBrh
 wezWYm0qnH8fXDQG4JIGmCKYMjKA5B2cGShIoKNStqdj1Rf6ccF45tzx7B0qAVJoWK6Zr
 wSi4w9i0aU1l9u3rlrWuSEZTUWVAl5BKPPKtqSb9KDJPtsxNIg4XNphw4q7U8n7fLuCPq
 Jp2gQcZrUBQgtrpwctQTFu+lIDdja1s1/9ckwc1hXHQaCPH4CYlcscAUzRazQ7Gz1nAoP
 dwGAYQR63nHZQrSwZt7vP0HOUVNb8AjSJHgOeS1Pyk2xCqtUSJXw1k6YjkkAe2JnLrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B7F201F000DD;
 Sat, 26 Dec 2026 17:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798304637;
 bh=fru0XrQ1kwuRgp2nAyxxhnohHG8rZVErsdyLGJZFWm4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=e6hynTU850SJzg0zc5zR9isNE2oBKcJWVQ8MghqHOz2SrSGrf4K6KC5/VpmGxuEFP
 v69hIfKO4pPszBk2DLT6R8wXnYIdSaHlFM9X+NEEkNFD0TSiKG7g/jEX4FOdE+w49n
 TzTvwwuX+mBE/OquFEo5OKY25Ax0vxB0WunGu5nzSTnlnFnH8At2A3Xivt0hAUEWh1
 fViSa9R2YvL7/ZOL9jkll4zIizaQarOwtlFmYoMAzhPjjKSWoyXL/xV8MgeKzV6Ght
 CXVNHMzOLEEXVDHrp4Aw0+9kyEhYjzuISjKRlbEJfpb41Ykp1o0iAvdBO5cItfcTpE
 bAp5M4b/RSS4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 414B557D75;
 Sat, 26 Dec 2026 17:03:56 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 22:03:55 +0500
Subject: [PATCH 1/2] drm/amd/display: Restore flip throttling with VRR on DCN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-amdgpu-vrr-flips-v1-1-7e801f9b0810@gmail.com>
References: <20261226-amdgpu-vrr-flips-v1-0-7e801f9b0810@gmail.com>
In-Reply-To: <20261226-amdgpu-vrr-flips-v1-0-7e801f9b0810@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798304635; l=4744;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=iDYfjo9Yu1k1I94mFvcSOxorbeL0ZwOqXn1E3j/VYV0=;
 b=g4rS4cq/6ciAIrA3fAZ095VvJu5MkOYj256d3xerGtIgE2Z1lZX80yUru2/BJGiXkXqypeZcf
 3v0aahu013jCXgr/+JV+xjUigJytazBm5vOjBapSvxm6TlQUrOaCS1r
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: desmitry@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

With VRR, a flip that is programmed after VUPDATE but still in the same
vblank does not end the front porch of the next frame early. It is shown
only after the longest frame of the display: after 33 ms instead of 8 ms
on a 30-120 Hz panel.

amdgpu_dm_commit_planes() knows this and waits for the end of the vblank
in last_flip_vblank. dm_pflip_high_irq() used to record that vblank, but
since the commit below it isn't registered on DCN any more. The value
stays 0, and the driver never waits.

Record the vblank in dm_crtc_high_irq_handler(), which completes the flips
on DCN now. Do it at every VUPDATE and not only for a flip: one that comes
right after the display has repeated a frame by itself gets stuck in the
same way.

On a Radeon 880M (DCN 3.5) with a 30-120 Hz eDP panel, flips queued by a
test program 0 and 50 us after the flip event, stuck ones before: 60 and
47 of 140. After: 1 of 3640 with thirteen delays from 0 to 4 ms, no more
than without VRR, where it is 2 of 3640.

Fixes: 8382cd234981 ("drm/amd/display: consolidate DCN vblank/flip handling onto vupdate_no_lock")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c  | 11 +++++++
 .../display/amdgpu_dm/tests/amdgpu_dm_irq_test.c   | 34 ++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 58470dd5a0..00d77f3603 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -2056,6 +2056,17 @@ static void dm_crtc_high_irq_handler(struct amdgpu_device *adev,
 
 	spin_lock_irqsave(&adev_to_drm(adev)->event_lock, flags);
 
+	/*
+	 * With VRR, a flip that is programmed after VUPDATE but in the same
+	 * vblank does not end the front porch of the next frame early, and is
+	 * shown only after the longest frame of the display. Let
+	 * amdgpu_dm_commit_planes() wait for the end of this vblank, also when
+	 * it belongs to a repeated frame.
+	 */
+	if (is_dcn)
+		acrtc->dm_irq_params.last_flip_vblank =
+			amdgpu_get_vblank_counter_kms(&acrtc->base);
+
 	if (acrtc->dm_irq_params.stream &&
 		acrtc->dm_irq_params.vrr_params.supported) {
 		bool replay_en = acrtc->dm_irq_params.stream->link->replay_settings.replay_feature_enabled;
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
index 3123c6d7b3..f9f7cb1f74 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_irq_test.c
@@ -4040,6 +4040,39 @@ static void dm_test_vupdate_high_irq_dcn_no_active_planes(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, acrtc->pflip_status, AMDGPU_FLIP_NONE);
 }
 
+/**
+ * dm_test_vupdate_high_irq_dcn_records_vblank - Test DCN vupdate records its vblank
+ * @test: The KUnit test context
+ *
+ * amdgpu_dm_commit_planes() holds a VRR flip back until the vblank in
+ * last_flip_vblank is over, so the handler must record every vblank, also one
+ * without a flip.
+ */
+static void dm_test_vupdate_high_irq_dcn_records_vblank(struct kunit *test)
+{
+	struct common_irq_params params = { 0 };
+	struct amdgpu_device *adev;
+	struct amdgpu_crtc *acrtc;
+
+	adev = dm_kunit_alloc_adev(test);
+	KUNIT_ASSERT_EQ(test, drm_vblank_init(&adev->ddev, 1), 0);
+
+	adev->ip_versions[DCE_HWIP][0] = IP_VERSION(3, 0, 0);
+	/* AI+ family so the handler does not return before the vblank is recorded. */
+	adev->family = AMDGPU_FAMILY_AI;
+
+	acrtc = dm_test_add_crtc(test, adev);
+	acrtc->dm_irq_params.last_flip_vblank = U32_MAX;
+
+	params.adev = adev;
+	params.irq_src = (enum dc_irq_source)IRQ_TYPE_VUPDATE;
+
+	dm_vupdate_high_irq(&params);
+
+	KUNIT_EXPECT_EQ(test, acrtc->dm_irq_params.last_flip_vblank,
+			amdgpu_get_vblank_counter_kms(&acrtc->base));
+}
+
 /*
  * Build a CRTC with an active VRR stream on a device whose vmin/vmax updates
  * are offloaded to adev->dm.vmin_vmax_wq, seeded with the given timing adjust.
@@ -5277,6 +5310,7 @@ static struct kunit_case amdgpu_dm_irq_tests[] = {
 	KUNIT_CASE(dm_test_vupdate_high_irq_no_crtc),
 	KUNIT_CASE(dm_test_vupdate_high_irq_dcn_completes_flip),
 	KUNIT_CASE(dm_test_vupdate_high_irq_dcn_no_active_planes),
+	KUNIT_CASE(dm_test_vupdate_high_irq_dcn_records_vblank),
 	KUNIT_CASE(dm_test_vupdate_high_irq_dce_vrr_btr),
 	KUNIT_CASE(dm_test_crtc_high_irq_no_crtc),
 	KUNIT_CASE(dm_test_crtc_high_irq_vrr_pre_ai),

-- 
2.56.1


