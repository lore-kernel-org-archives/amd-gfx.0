Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33795606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gntAws6k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAE7E10E583;
	Mon, 28 Dec 2026 08:25:44 +0000 (UTC)
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A60C210E1BB
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:40 +0000 (UTC)
Received: by mail-dy2-f8.google.com with SMTP id
 5a478bee46e88-38aa1aaadeaso557472eec.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219840; x=1798824640; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i6LgglpeUVBfpPb5Bru9khqq8FFdttxma349irTzI10=;
 b=gntAws6kmfU5tvJC7rWoWzUyQ4JuhZKVmHNevOe1ZEp9KR06Fo/G2Za1FRlODW9w0f
 qaNzwcIRXA4MJRxIntnHyE9aG7c40OhVSFoZFzAuc0N6MValvjxIdrlXPzlD2yu2alDv
 2zsRGtgYRa304AoUb4SWK/E4iQNjhyYYrHPP9LrXR7MGTIUiW6WgpBZM91EKsixshztf
 N/nwgjScrfh9QtwosSN6L/8sCIaM+K3gEMmbYpiS1mnhvcxNIRVZyVpQwY/fRnG1q0pQ
 8+Adk2brTVgPLOHM5APJo+ZrFr3UzOg0KxoK19eNThJcCmHuVnDZmN1eLzgHyulXEj9B
 8lNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219840; x=1798824640;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i6LgglpeUVBfpPb5Bru9khqq8FFdttxma349irTzI10=;
 b=115bKX5Tg2vx5YYym5zpSFjTRHaFenIc/2BPi0kjy9cGjbv5Zm8bAUPFUGs3P338eL
 uwcYzFPUQx+MaZHP0uFcUek0SejO03DbBSSXvx/vEMzF/76xgqOg/t6xKTZIIXQk87uS
 2wlfLaYaTztI8idcP/DBAZbJFyAlXjcQUhkAXn/dGy/wJ0vzWhA8dFj+8zs3AavQyg7t
 5ELUz7Z4g33jwq4KlGGbYy6rw56/T/9C2Y15JICi8YDR9Z8VbS7KydcsK/RutRp7hdDi
 nxWBg5yLQiZq4PHkWDB6oC7jqbIOeQVUM2b0a5TOop0YO18bDvSZ3E03F7yawTBkLIad
 POYg==
X-Gm-Message-State: AB4q+uHSVU/QmCZVc11csrgZC2Jg8uU0DFwmccrwDZMSt/XMLkYusDL4
 6Kd4v89tVoei5kZdfM79DFzdS4qCoiygmbf3mxstFft//bUrOqANe1spzybqMKcQKj8=
X-Gm-Gg: AZFdTZe8o/oV+CahAqv+WS3GK+e06eevgn4mqYHkzrXI/NLy05Z5Nda8Gqe/JphCQWl
 PHmLlnWFBqvojiTtigd7ENo8BMspOwzCJFj+utP81mBi3BrDzLTjS2B1cPtJzUp0igOKXoFm+/8
 KXTthKHtKGtrcHCfb7xcm90n0yegJJQcoELuYMxZcviaflQvtIZwSpVA+u3VpX10PcBBQbOd9hf
 OTA//R6wQUpIJUFkH2A2rl6MeaSHR52EgyZV6G+OvnhSnMYHfFBRCq9OSfgrdXV17k9U/aR/o2q
 I2eqgaVk/XFooWxu0t0DmXd25uSbQv2Bg5bOpj6cOJxmlOH41vAKTTZtMUlXtijkZRINkLxFNlV
 7xmwWpT4CGdbfXggFb4cUU43+tdP6veNe10l7C1/UoHjYhKXNw85k/ANNlEUviYiA3sqMFO0aQO
 Tgu2JD+bH6DH1J6heNjlBolbzaTE7aVr+TQhhJ0f8PB/SDHAN0hpR8cLE1ytR18roDMfzrsyGaL
 wnLiHOim4lr2fNAd5SSq1hFDoRJ3EDEMuRydyoiMQiRIQy4altLmHSBgvgE1hvSDqSteykzdodb
 4dmbU/mzrlukoJeFPHaA5rVzHhOQqid7Thg18Ni91Zxiv0HAx7Zs
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id
 5a478bee46e88-38b2787c109mr17002663eec.8.1798219839777; 
 Fri, 25 Dec 2026 09:30:39 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:39 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 1/4] drm/amd/display: Don't reset planes for CRTC CTM and
 regamma changes
Date: Fri, 25 Dec 2026 23:00:10 +0530
Message-ID: <20261225173013.11377-2-x0rzavi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225173013.11377-1-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Any CRTC color management change currently recreates all planes of the
CRTC, so the commit isn't a fast update and the atomic check has to run
full validation. Compositors that animate the color temperature change
the CTM and GAMMA_LUT many times per second. On a Raven APU, KWin's main
thread is blocked for 15-22 ms per change and drops frames.

Only the CRTC degamma is applied on the DC plane. That is the DEGAMMA_LUT
itself, or the sRGB degamma that a legacy-size GAMMA_LUT implies. The CTM
and regamma are part of the stream, and amdgpu_dm already passes them to
DC as stream updates.

Only reset the planes if their degamma changes.

Tested with the whole series on an HP 15s-gr0009au (Raven, DCN 1.0) with
one eDP display, both with and without pipe splitting.

Assisted-by: Claude Code
Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 16 ++++-
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 70 +++++++++++++++++++
 2 files changed, 84 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 139fcdf68..e5dafc543 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -6113,6 +6113,12 @@ STATIC_IFN_KUNIT int dm_update_crtc_state(struct amdgpu_display_manager *dm,
 }
 EXPORT_IF_KUNIT(dm_update_crtc_state);
 
+static bool is_legacy_gamma(const struct drm_crtc_state *crtc_state)
+{
+	return crtc_state->gamma_lut &&
+	       drm_color_lut_size(crtc_state->gamma_lut) == MAX_COLOR_LEGACY_LUT_ENTRIES;
+}
+
 STATIC_IFN_KUNIT bool should_reset_plane(struct drm_atomic_commit *state,
 					 struct drm_plane *plane,
 					 struct drm_plane_state *old_plane_state,
@@ -6175,8 +6181,14 @@ STATIC_IFN_KUNIT bool should_reset_plane(struct drm_atomic_commit *state,
 		return true;
 	}
 
-	/* CRTC Degamma changes currently require us to recreate planes. */
-	if (new_crtc_state->color_mgmt_changed)
+	/*
+	 * Only CRTC degamma, and the sRGB degamma implied by a legacy-size
+	 * gamma LUT, are applied on the DC plane. CRTC CTM and regamma live
+	 * on the stream and are programmed through the fast update path.
+	 */
+	if (new_crtc_state->color_mgmt_changed &&
+	    (old_crtc_state->degamma_lut != new_crtc_state->degamma_lut ||
+	     is_legacy_gamma(old_crtc_state) != is_legacy_gamma(new_crtc_state)))
 		return true;
 
 	/* Plane color pipeline or its colorop changes. */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
index 28ea2f8fb..0a5fecdbf 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
@@ -2616,6 +2616,22 @@ static void dm_test_reset_plane_cursor_mode_changed(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, dm_test_should_reset_plane(ctx));
 }
 
+/*
+ * Build a bare LUT blob of @entries entries. should_reset_plane() only
+ * compares blob pointers and reads the length, so no data is needed.
+ */
+static struct drm_property_blob *
+dm_test_reset_plane_lut_blob(struct kunit *test, unsigned int entries)
+{
+	struct drm_property_blob *blob;
+
+	blob = kunit_kzalloc(test, sizeof(*blob), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, blob);
+	blob->length = entries * sizeof(struct drm_color_lut);
+
+	return blob;
+}
+
 /**
  * dm_test_reset_plane_color_mgmt_changed - Test a degamma change resets the plane
  * @test: The KUnit test context
@@ -2625,6 +2641,57 @@ static void dm_test_reset_plane_color_mgmt_changed(struct kunit *test)
 	struct dm_test_reset_plane_ctx *ctx = dm_test_reset_plane_ctx_alloc(test);
 
 	ctx->new_crtc_state->base.color_mgmt_changed = true;
+	ctx->new_crtc_state->base.degamma_lut =
+		dm_test_reset_plane_lut_blob(test, MAX_COLOR_LUT_ENTRIES);
+
+	KUNIT_EXPECT_TRUE(test, dm_test_should_reset_plane(ctx));
+}
+
+/**
+ * dm_test_reset_plane_ctm_changed - Test a CRTC CTM change keeps the plane
+ * @test: The KUnit test context
+ */
+static void dm_test_reset_plane_ctm_changed(struct kunit *test)
+{
+	struct dm_test_reset_plane_ctx *ctx = dm_test_reset_plane_ctx_alloc(test);
+
+	ctx->new_crtc_state->base.color_mgmt_changed = true;
+	ctx->new_crtc_state->base.ctm = kunit_kzalloc(test,
+						      sizeof(*ctx->new_crtc_state->base.ctm),
+						      GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->new_crtc_state->base.ctm);
+
+	KUNIT_EXPECT_FALSE(test, dm_test_should_reset_plane(ctx));
+}
+
+/**
+ * dm_test_reset_plane_regamma_changed - Test a CRTC regamma change keeps the plane
+ * @test: The KUnit test context
+ */
+static void dm_test_reset_plane_regamma_changed(struct kunit *test)
+{
+	struct dm_test_reset_plane_ctx *ctx = dm_test_reset_plane_ctx_alloc(test);
+
+	ctx->old_crtc_state->base.gamma_lut =
+		dm_test_reset_plane_lut_blob(test, MAX_COLOR_LUT_ENTRIES);
+	ctx->new_crtc_state->base.color_mgmt_changed = true;
+	ctx->new_crtc_state->base.gamma_lut =
+		dm_test_reset_plane_lut_blob(test, MAX_COLOR_LUT_ENTRIES);
+
+	KUNIT_EXPECT_FALSE(test, dm_test_should_reset_plane(ctx));
+}
+
+/**
+ * dm_test_reset_plane_legacy_gamma_changed - Test switching to a legacy gamma LUT resets the plane
+ * @test: The KUnit test context
+ */
+static void dm_test_reset_plane_legacy_gamma_changed(struct kunit *test)
+{
+	struct dm_test_reset_plane_ctx *ctx = dm_test_reset_plane_ctx_alloc(test);
+
+	ctx->new_crtc_state->base.color_mgmt_changed = true;
+	ctx->new_crtc_state->base.gamma_lut =
+		dm_test_reset_plane_lut_blob(test, MAX_COLOR_LEGACY_LUT_ENTRIES);
 
 	KUNIT_EXPECT_TRUE(test, dm_test_should_reset_plane(ctx));
 }
@@ -5583,6 +5650,9 @@ static struct kunit_case amdgpu_dm_tests[] = {
 	KUNIT_CASE(dm_test_reset_plane_no_new_crtc_state),
 	KUNIT_CASE(dm_test_reset_plane_cursor_mode_changed),
 	KUNIT_CASE(dm_test_reset_plane_color_mgmt_changed),
+	KUNIT_CASE(dm_test_reset_plane_ctm_changed),
+	KUNIT_CASE(dm_test_reset_plane_regamma_changed),
+	KUNIT_CASE(dm_test_reset_plane_legacy_gamma_changed),
 	KUNIT_CASE(dm_test_reset_plane_zpos_changed),
 	KUNIT_CASE(dm_test_reset_plane_modeset),
 	KUNIT_CASE(dm_test_reset_plane_fast_update),
-- 
2.98.0

