Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E16606A6A3
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqcuhebK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A1D510F16F;
	Fri, 18 Dec 2026 01:10:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 026B510EAD5;
 Fri, 18 Dec 2026 01:10:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B71261445;
 Fri, 18 Dec 2026 01:10:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2721F000DD;
 Fri, 18 Dec 2026 01:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797556229;
 bh=5eIG9Kke2N2m0bwfhCj5M40qMrYvcGdoUXAkDxcC2h4=;
 h=From:To:Cc:Subject:Date;
 b=AqcuhebKmZJM5Ilqsq8UwdgDE8n7sd0rvPuSMqOTPa4K7kcdAvH3vz0SWdhFEW2+K
 ZFHa1BtpGG0oBBb0BF1VZCBg8qCcbcAka3KWys5PcMorVRKoB07QRzNXp96n7pwYBc
 wn+LVs7MWtKmELiKWQhcq4m0tRsZdoxEZZx1tKgLRNTZo6TmQyyG2bGXLAdnDDryET
 qD0IJvcHC3OETb3wFkkGRuGNzKrrfDnyr4n421X+zSIQkJFLEIoaG665jhGcUpcUea
 eg8LPiQ3a3i1C1GvFTS+DPqwDdqY/LtDlJl7kvoTm7Q02ZVuZPQQO5HpubOwO9zaDd
 nn7hPisfv0pOw==
From: Sasha Levin <sashal@kernel.org>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Rodrigo Siqueira <siqueira@igalia.com>, Alan Liu <HaoPing.Liu@amd.com>
Subject: [PATCH] drm/amd/display: Embed the DP test timing in the connector
Date: Thu, 17 Dec 2026 20:10:27 -0500
Message-ID: <20261218011027.1679037-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a DP automated test request changes the colour depth or pixel
encoding, dm_helpers_dp_handle_test_pattern_request() sets
aconnector->timing_changed and copies the new timing to
aconnector->timing_requested. While timing_changed is set,
create_stream_for_sink() replaces the timing of every stream it builds
for the connector with *timing_requested.

timing_requested is allocated when the connector adopts a sink and freed
in amdgpu_dm_update_connector_after_detect() when the sink goes away,
but timing_changed is cleared only by the HPD long pulse handler,
handle_hpd_irq_helper(). When the sink goes away another way, as in the
HPD RX handler after a branch device reports that its downstream sink
was unplugged, or through the trigger_hotplug debugfs file, the flag
stays set over a NULL pointer. The next time a stream is built for the
connector, for instance when user space sets a mode on it,
create_stream_for_sink() dereferences that NULL pointer. If such a path
detects a sink again before that, a zeroed buffer is allocated, and
until the next long pulse or the next test request that changes the
timing, every stream built for the new sink gets an all-zero timing in
place of the timing of its mode. A failed allocation leads to the same
NULL dereference, as the helper sets timing_changed whether or not the
buffer exists.

The buffer is written under dc_lock, but the HPD RX handler frees it
after dropping dc_lock, so the offload work handling a test request can
find the pointer set and then write to the buffer after it was freed.
amdgpu_dm_connector_destroy() does not free the buffer either, so it
leaks for every connector that still holds one when the driver is
unbound.

Embed the timing in struct amdgpu_dm_connector, so that it needs no
allocation and lives as long as the connector, and clear timing_changed
where the timing used to be freed. Adapt the KUnit tests to the embedded
timing and drop the one for a missing buffer, which can no longer occur.

Found while reviewing a fix for a report from slockdep.

Fixes: 028c4ccfb812 ("drm/amd/display: force connector state when bpc changes during compliance")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  2 +-
 .../display/amdgpu_dm/amdgpu_dm_connector.c   | 15 ++------
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  6 +---
 .../tests/amdgpu_dm_connector_test.c          | 19 +++--------
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  | 34 ++-----------------
 5 files changed, 11 insertions(+), 65 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index a86806abcfe6c..ec62aa5617333 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -963,7 +963,7 @@ struct amdgpu_dm_connector {
 
 	/* Automated testing */
 	bool timing_changed;
-	struct dc_crtc_timing *timing_requested;
+	struct dc_crtc_timing timing_requested;
 
 	/* Adaptive Sync */
 	bool pack_sdp_v1_3;
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 14de70c5b6a58..a77436c6029ef 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -669,14 +669,6 @@ void amdgpu_dm_update_connector_after_detect(
 						  connector->display_info.source_physical_address);
 		}
 
-		if (!aconnector->timing_requested) {
-			aconnector->timing_requested =
-				kzalloc_obj(struct dc_crtc_timing);
-			if (!aconnector->timing_requested)
-				drm_err(dev,
-					"failed to create aconnector->requested_timing\n");
-		}
-
 		amdgpu_dm_update_freesync_caps(connector, aconnector->drm_edid, true);
 		amdgpu_dm_update_connector_ext_caps(aconnector);
 		amdgpu_dm_set_panel_type(aconnector);
@@ -695,8 +687,7 @@ void amdgpu_dm_update_connector_after_detect(
 		aconnector->dc_sink = NULL;
 		drm_edid_free(aconnector->drm_edid);
 		aconnector->drm_edid = NULL;
-		kfree(aconnector->timing_requested);
-		aconnector->timing_requested = NULL;
+		aconnector->timing_changed = false;
 		/* Set CP to DESIRED if it was ENABLED, so we can re-enable it again on hotplug */
 		if (connector->state->content_protection == DRM_MODE_CONTENT_PROTECTION_ENABLED)
 			connector->state->content_protection = DRM_MODE_CONTENT_PROTECTION_DESIRED;
@@ -1732,8 +1723,8 @@ create_stream_for_sink(struct drm_connector *connector,
 		drm_dbg(aconnector->base.dev,
 			"overriding timing for automated test, bpc %d, changing to %d\n",
 			stream->timing.display_color_depth,
-			aconnector->timing_requested->display_color_depth);
-		stream->timing = *aconnector->timing_requested;
+			aconnector->timing_requested.display_color_depth);
+		stream->timing = aconnector->timing_requested;
 	}
 
 #if defined(CONFIG_DRM_AMD_DC_FP)
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd0bc9..dabc42a3f40b9 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -1701,11 +1701,7 @@ bool dm_helpers_dp_handle_test_pattern_request(
 
 		aconnector->timing_changed = true;
 		/* store current timing */
-		if (aconnector->timing_requested)
-			*aconnector->timing_requested = pipe_ctx->stream->timing;
-		else
-			drm_err(dev, "timing storage failed\n");
-
+		aconnector->timing_requested = pipe_ctx->stream->timing;
 	}
 
 	pipe_ctx->stream->test_pattern.type = test_pattern;
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
index 98a6940c0d32e..35b88e303670f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
@@ -4538,17 +4538,14 @@ static void dm_test_create_stream_scaled_keeps_refresh(struct kunit *test)
 static void dm_test_create_stream_timing_override(struct kunit *test)
 {
 	struct dm_test_stream_ctx *ctx = dm_test_stream_ctx_alloc(test);
-	struct dc_crtc_timing *timing;
+	struct dc_crtc_timing *timing = &ctx->aconnector->timing_requested;
 	struct dc_stream_state *stream;
 
-	timing = kunit_kzalloc(test, sizeof(*timing), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, timing);
 	timing->h_addressable = 1280;
 	timing->v_addressable = 720;
 	timing->display_color_depth = COLOR_DEPTH_101010;
 
 	ctx->aconnector->timing_changed = true;
-	ctx->aconnector->timing_requested = timing;
 
 	stream = create_stream_for_sink(&ctx->aconnector->base, ctx->mode,
 					ctx->dm_state, NULL, 8,
@@ -8280,7 +8277,7 @@ static void dm_test_update_after_detect_mst_sink(struct kunit *test)
  * @test: The KUnit test context
  *
  * A freshly detected DisplayPort sink carrying EDID is adopted: the connector
- * takes the sink, allocates a drm_edid and a requested-timing structure.
+ * takes the sink and allocates a drm_edid.
  */
 static void dm_test_update_after_detect_connect_edid(struct kunit *test)
 {
@@ -8298,12 +8295,9 @@ static void dm_test_update_after_detect_connect_edid(struct kunit *test)
 	amdgpu_dm_update_connector_after_detect(ctx->aconnector);
 
 	KUNIT_EXPECT_PTR_EQ(test, ctx->aconnector->dc_sink, sink);
-	KUNIT_EXPECT_NOT_NULL(test, ctx->aconnector->timing_requested);
 
 	drm_edid_free(ctx->aconnector->drm_edid);
 	ctx->aconnector->drm_edid = NULL;
-	kfree(ctx->aconnector->timing_requested);
-	ctx->aconnector->timing_requested = NULL;
 }
 
 /**
@@ -8336,9 +8330,6 @@ static void dm_test_update_after_detect_replace_no_edid(struct kunit *test)
 	KUNIT_EXPECT_PTR_EQ(test, ctx->aconnector->dc_sink, new_sink);
 	KUNIT_EXPECT_EQ(test, (int)new_sink->sink_signal,
 			(int)SIGNAL_TYPE_HDMI_FRL);
-
-	kfree(ctx->aconnector->timing_requested);
-	ctx->aconnector->timing_requested = NULL;
 }
 
 /**
@@ -8353,15 +8344,13 @@ static void dm_test_update_after_detect_disconnect(struct kunit *test)
 	struct dm_test_uad_ctx *ctx =
 		dm_test_uad_ctx_alloc(test, DRM_MODE_CONNECTOR_HDMIA);
 	struct dc_sink *old_sink = dm_test_uad_owned_sink();
-	struct dc_crtc_timing *timing = kzalloc_obj(*timing);
 	struct drm_connector_state *conn_state;
 
 	KUNIT_ASSERT_NOT_NULL(test, old_sink);
-	KUNIT_ASSERT_NOT_NULL(test, timing);
 
 	mutex_init(&ctx->adev->dm.audio_lock);
 	ctx->aconnector->dc_sink = old_sink;
-	ctx->aconnector->timing_requested = timing;
+	ctx->aconnector->timing_changed = true;
 	ctx->aconnector->num_modes = 3;
 	ctx->aconnector->audio_inst = 5;
 	ctx->link->local_sink = NULL;
@@ -8376,7 +8365,7 @@ static void dm_test_update_after_detect_disconnect(struct kunit *test)
 	amdgpu_dm_update_connector_after_detect(ctx->aconnector);
 
 	KUNIT_EXPECT_NULL(test, ctx->aconnector->dc_sink);
-	KUNIT_EXPECT_NULL(test, ctx->aconnector->timing_requested);
+	KUNIT_EXPECT_FALSE(test, ctx->aconnector->timing_changed);
 	KUNIT_EXPECT_EQ(test, ctx->aconnector->num_modes, 0);
 	KUNIT_EXPECT_EQ(test, ctx->aconnector->audio_inst, -1);
 	KUNIT_EXPECT_EQ(test,
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index eb41a33a552ce..3f0d217c4e4bc 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -4747,11 +4747,8 @@ static void dm_test_dp_handle_test_pattern_timing_change(struct kunit *test)
 		{ 3, 2, COLOR_DEPTH_121212, PIXEL_ENCODING_YCBCR444 },
 	};
 	struct dm_test_pattern_fixture fixture = dm_test_setup_pattern(test);
-	struct dc_crtc_timing requested = {0};
 	unsigned int i;
 
-	fixture.aconnector->timing_requested = &requested;
-
 	for (i = 0; i < ARRAY_SIZE(cases); i++) {
 		union link_test_pattern test_pattern = {0};
 		union test_misc test_params = {0};
@@ -4771,38 +4768,12 @@ static void dm_test_dp_handle_test_pattern_timing_change(struct kunit *test)
 				    (int)cases[i].encoding, "format %u", cases[i].clr_format);
 		KUNIT_EXPECT_EQ(test, dm_test_pattern.dsc_config_calls, 1U);
 		KUNIT_EXPECT_TRUE(test, fixture.aconnector->timing_changed);
-		KUNIT_EXPECT_EQ(test, (int)requested.display_color_depth,
+		KUNIT_EXPECT_EQ(test,
+				(int)fixture.aconnector->timing_requested.display_color_depth,
 				(int)cases[i].depth);
 	}
 }
 
-/**
- * dm_test_dp_handle_test_pattern_no_timing_storage - Test the missing storage path
- * @test: The KUnit test context
- *
- * Without a timing_requested buffer the helper still reprograms the timing but
- * reports that it could not store it.
- */
-static void dm_test_dp_handle_test_pattern_no_timing_storage(struct kunit *test)
-{
-	struct dm_test_pattern_fixture fixture = dm_test_setup_pattern(test);
-	union link_test_pattern test_pattern = {0};
-	union test_misc test_params = {0};
-
-	fixture.aconnector->timing_requested = NULL;
-	fixture.stream->timing.display_color_depth = COLOR_DEPTH_888;
-
-	/* 6 bpc differs from the current 8 bpc timing */
-	test_params.bits.BPC = 0;
-
-	dm_helpers_dp_handle_test_pattern_request(fixture.ctx, fixture.link,
-						  test_pattern, test_params);
-
-	KUNIT_EXPECT_EQ(test, (int)fixture.stream->timing.display_color_depth,
-			(int)COLOR_DEPTH_666);
-	KUNIT_EXPECT_TRUE(test, fixture.aconnector->timing_changed);
-}
-
 /**
  * dm_test_read_local_edid_i2c_no_response - Test the I2C DDC path with no sink
  * @test: The KUnit test context
@@ -5089,7 +5060,6 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_dp_handle_test_pattern_patterns),
 	KUNIT_CASE(dm_test_dp_handle_test_pattern_color_spaces),
 	KUNIT_CASE(dm_test_dp_handle_test_pattern_timing_change),
-	KUNIT_CASE(dm_test_dp_handle_test_pattern_no_timing_storage),
 	/* dm_helpers_submit_i2c_over_aux */
 	KUNIT_CASE(dm_test_submit_i2c_over_aux_unimplemented),
 	/* dm_helpers_allocate_gpu_mem / dm_helpers_free_gpu_mem */
-- 
2.53.0

