Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5842E606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 17:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPPjGUN9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F165910EAEF;
	Sun, 27 Dec 2026 17:58:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2D7010EAEF;
 Sun, 27 Dec 2026 17:57:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BBF7260D1E;
 Sun, 27 Dec 2026 17:57:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798394274;
 b=F+FXyCEdjKkAPlUbqU4xI3PIPWBQkWZJQ1Fp9OiKgvqfMWT9zRh+flS7l+KdqB6XwZ7v
 0BtH9YmOYDTTFbWywzHA37bHWYsIUfsawv2YjgC5wcBDvvHJoSIFKCNicDRj+ozLrG5Ew
 u18gFiILAry+8SyDbQHluEuRuFMVlfNxvLF8Aq2moXv6HgDM+L9bMOo9jwm3xJfmVplU2
 rx1ofQC044BqlpHDA/hxMr0q6Z50aEoIRCDhLOT6MzwLO0Cw4gCe9VndueKMKeTbtoF8e
 ibxpjYnycel+HsmxJGBwk5hxUnQ42Z1j1ZFE3e5KS+eFmyPFDZqEYSw0t5BFQaNasKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798394274;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=5pvx3IQqU/uJmjrZzaZrlsiviXAQsFePJjSqTfMTl4U=;
 b=Vbmc6vNsvYA12MfPcAcIPKEq/JKWEXt1CV0aO0zr0cboK+xxYN/aJjwQSeugrYrdN9j3
 BiQAbKzjvZfxAdo5AmppTcHmIbZmFvSfzDLI/BOXhmVJ1Tq2L3ivkbvTgLCrsxH8SUaX9
 Lu62+EAew1xCSz2LaEmJcgY2OOgbZPHmZOJxUxQuoWlSHSJf5UCbaKinSnq3qRNfQ3sJN
 Lt8r/4vbrxzcK4UuQAfLdhRIR/lDB6kyz2kXa/V2vTdPujuQQzEg8jDi7sIPANsTB+MEZ
 iRkv+dBuQ4dNSaB+3R9wA1yJt7T0xecaboWK2W2NeoUoIAabCjknQsOJjmef/IkhgLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 83CC31F000D9;
 Sun, 27 Dec 2026 17:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798394274;
 bh=5pvx3IQqU/uJmjrZzaZrlsiviXAQsFePJjSqTfMTl4U=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=gPPjGUN9Yc3S1TIiD3WQODH0BsPv5m6B5XRamK55EOt6fncl8niypDtkzNX1mossQ
 RZNg5k5tpF1B2yKC4isQ/GzGYJnP3W+9Za2aPsnC0ggX88oo3Va7SqOdl7a+4HXDk/
 gQaFcZV9dft7p3HkczJAc8V0FsSE2ccrd7al1oCjP2Vmx0tcaxG4QQesBW4kI7nntU
 cK23b7boUrcpY1tTJXVtjINCeNZmGe1EwFkvaWVPrQIo7VrysBGdr3f7mG1Q9FsYw6
 sAgtkm8cNQPok3p+zRXmwPlbCANuR2tsgdYrWKh68zw/G1geNrQPMt5otsPcHfbEvt
 T1Imn5V0iz8zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D36D15817B;
 Sun, 27 Dec 2026 17:57:52 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 22:57:52 +0500
Subject: [PATCH v2] drm/amd/display: Keep the cursor out of an unchanged
 color pipeline
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-cursor-pipeline-v2-1-e68ae49435ab@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7Rg7oI2uvIdhUdoRxgBtWiAaw
 t0FPIDLl7z//gyJo3CCWzZD5EmS+H4FOmRgG9PXjOJWBjrRRRFpNJ2rw4h2jMlHDBK4lZ7xyjq
 v3LPKjSNYxyHyU957+FH+OI3Vi+2w1TajkTT4+NmfJ7V5f08mhQq5OBdUOKWV0ve6M9Iere+gX
 JblC6kDVr7OAAAA
X-Change-ID: 20261227-amdgpu-cursor-pipeline-9e73bdfb3ad2
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Hung <alex.hung@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798394271; l=14750;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=cgykZnXuyuBC9zNe1o2lytbruyHpDq0NQ1Q3ey347kA=;
 b=R6Qq9l82/0TXbZV3gBkmI4bVk+BvwOxs4uWGZednztAaCGnPsz2kNgCZtHcJVTDPTLeu3jAfx
 QWiUAMhBYSaDJfHT04UaDinWfbYEdJut37h0g8VyWcGr2JE4kmwj4R0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

A cursor in native mode goes through the color pipeline of the plane below
it. amdgpu_dm_crtc_get_cursor_mode() therefore picks overlay mode while a
pipeline is active. But dm_plane_color_pipeline_active() only looks at the
colorops in the commit, and userspace doesn't have to add those that it
doesn't change.

So when a hidden cursor is enabled again over such a plane, the mode is
picked anew, the pipeline looks inactive, and the cursor ends up in native
mode. Its colors are wrong until the next commit that touches the pipeline:
with a pipeline that decodes, converts and encodes, its dark parts become
light. The same happens when a plane gets a pipeline that has been set up
before.

Walk the pipeline that the plane state points to, and take the current
state of the colorops that aren't in the commit. The lock of a plane in the
commit is held, and it protects its colorops, too. Colorops of a pipeline
that the plane doesn't use no longer count.

Fixes: d3a549f4df78 ("drm/amd/display: Use overlay cursor when color pipeline is active")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
Tested on a Lenovo XiaoXin Pro 14 (83LR, Radeon 880M, DCN 3.5, eDP) with
7.4.0. A compositor scans out a fullscreen window with a color pipeline,
and the cursor is hidden and shown again eight times. The CRC of the CRTC
with the cursor was the same all eight times. Without the change I only saw
the light cursor by eye and have no CRC of it.

Only the cursor over the primary plane was tested, not with overlay planes
or on other generations of DCN. That a plane gets a pipeline that has been
set up before is only tested with KUnit.

KUnit tests of amdgpu_dm on a79543c10b2: the new ones pass, the others pass
and fail as without the change.

Investigated and written with the help of Claude Code (Claude Opus 5.6).
---
Changes in v2, both found by sashiko-bot:
- Walk the pipeline of the plane state instead of adding all colorops to
  the commit. This also covers a pipeline that is attached or detached
  without a change of its colorops, and allocates nothing.
- Change the KUnit tests accordingly and add two.
- Link to v1: https://patch.msgid.link/20261227-amdgpu-cursor-pipeline-v1-1-e45424d17117@gmail.com
---
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c   |  25 ++---
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.h   |   2 +-
 .../amdgpu_dm/tests/amdgpu_dm_cursor_test.c        | 111 ++++++++++++---------
 3 files changed, 80 insertions(+), 58 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
index 7c66aef3c8..19c28bcc12 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.c
@@ -224,7 +224,7 @@ EXPORT_IF_KUNIT(dm_get_plane_scale);
 /**
  * dm_plane_color_pipeline_active() - Check if a plane's color pipeline active.
  * @state: DRM atomic state
- * @plane: DRM plane to check
+ * @plane_state: old or new state of the plane to check
  * @use_old: if true, inspect the old colorop states; otherwise the new ones
  *
  * A color pipeline may be selected (color_pipeline != NULL) but still is
@@ -235,19 +235,20 @@ EXPORT_IF_KUNIT(dm_get_plane_scale);
  * Return: true if the pipeline modifies pixels, false otherwise.
  */
 STATIC_IFN_KUNIT bool dm_plane_color_pipeline_active(struct drm_atomic_commit *state,
-						     struct drm_plane *plane,
+						     struct drm_plane_state *plane_state,
 						     bool use_old)
 {
 	struct drm_colorop *colorop;
-	struct drm_colorop_state *old_colorop_state, *new_colorop_state;
-	int i;
 
-	for_each_oldnew_colorop_in_state(state, colorop, old_colorop_state, new_colorop_state, i) {
-		struct drm_colorop_state *cstate = use_old ? old_colorop_state : new_colorop_state;
+	for (colorop = plane_state->color_pipeline; colorop; colorop = colorop->next) {
+		struct drm_colorop_state *cstate;
 
-		if (cstate->colorop->plane != plane)
-			continue;
-		if (!cstate->bypass)
+		cstate = use_old ? drm_atomic_get_old_colorop_state(state, colorop) :
+				   drm_atomic_get_new_colorop_state(state, colorop);
+		/* A colorop that isn't in the commit keeps its state */
+		if (!cstate)
+			cstate = colorop->state;
+		if (cstate && !cstate->bypass)
 			return true;
 	}
 	return false;
@@ -374,8 +375,8 @@ int amdgpu_dm_crtc_get_cursor_mode(struct amdgpu_device *adev,
 			break;
 		}
 
-		if (dm_plane_color_pipeline_active(state, plane, true) !=
-		    dm_plane_color_pipeline_active(state, plane, false)) {
+		if (dm_plane_color_pipeline_active(state, old_plane_state, true) !=
+		    dm_plane_color_pipeline_active(state, plane_state, false)) {
 			consider_mode_change = true;
 			break;
 		}
@@ -422,7 +423,7 @@ int amdgpu_dm_crtc_get_cursor_mode(struct amdgpu_device *adev,
 
 		/* Underlying plane has an active color pipeline - cursor would be transformed */
 		if (!skip_fmt_scale_restrictions &&
-		    dm_plane_color_pipeline_active(state, plane, false)) {
+		    dm_plane_color_pipeline_active(state, plane_state, false)) {
 			*cursor_mode = DM_CURSOR_OVERLAY_MODE;
 			return 0;
 		}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.h
index cda6d73e9b..13e9235133 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_cursor.h
@@ -47,7 +47,7 @@ int dm_check_cursor_fb(struct amdgpu_crtc *new_acrtc,
 		       struct drm_plane_state *new_plane_state,
 		       struct drm_framebuffer *fb);
 bool dm_plane_color_pipeline_active(struct drm_atomic_commit *state,
-				    struct drm_plane *plane,
+				    struct drm_plane_state *plane_state,
 				    bool use_old);
 void dm_get_oriented_plane_size(struct drm_plane_state *plane_state,
 				int *src_w, int *src_h);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_cursor_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_cursor_test.c
index 2212451043..dc0d3a93f5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_cursor_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_cursor_test.c
@@ -180,6 +180,8 @@ static void dm_test_add_cursor_mode_colorop(struct kunit *test,
 	fixture->state->colorops[0].old_state = old_colorop_state;
 	fixture->state->colorops[0].new_state = new_colorop_state;
 	colorop->plane = fixture->primary;
+	fixture->old_primary_state->color_pipeline = colorop;
+	fixture->primary_state->color_pipeline = colorop;
 	old_colorop_state->colorop = colorop;
 	old_colorop_state->bypass = old_bypass;
 	new_colorop_state->colorop = colorop;
@@ -424,81 +426,80 @@ static void dm_test_check_native_cursor_state_checks_fb(struct kunit *test)
 
 /* Tests for dm_plane_color_pipeline_active() */
 
+static struct drm_colorop *dm_test_alloc_colorop(struct kunit *test, unsigned int index,
+						 bool bypass)
+{
+	struct drm_colorop *colorop;
+
+	colorop = kunit_kzalloc(test, sizeof(*colorop), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, colorop);
+	colorop->state = kunit_kzalloc(test, sizeof(*colorop->state), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, colorop->state);
+
+	colorop->index = index;
+	colorop->state->colorop = colorop;
+	colorop->state->bypass = bypass;
+
+	return colorop;
+}
+
 /**
  * dm_test_plane_color_pipeline_active - Test old and new colorop activity
  * @test: The KUnit test context
  */
 static void dm_test_plane_color_pipeline_active(struct kunit *test)
 {
-	struct amdgpu_device *adev = dm_kunit_alloc_adev(test);
+	struct drm_plane_state plane_state = {};
+	struct drm_colorop_state *new_colorop_state;
 	struct drm_atomic_commit *state;
 	struct drm_colorop *colorop;
-	struct drm_colorop_state *old_colorop_state;
-	struct drm_colorop_state *new_colorop_state;
-	struct drm_plane *plane;
 
 	state = kunit_kzalloc(test, sizeof(*state), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, state);
-	colorop = kunit_kzalloc(test, sizeof(*colorop), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, colorop);
-	old_colorop_state = kunit_kzalloc(test, sizeof(*old_colorop_state), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, old_colorop_state);
+	state->colorops = kunit_kcalloc(test, 2, sizeof(*state->colorops), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, state->colorops);
 	new_colorop_state = kunit_kzalloc(test, sizeof(*new_colorop_state), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, new_colorop_state);
-	plane = kunit_kzalloc(test, sizeof(*plane), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, plane);
-	state->colorops = kunit_kzalloc(test, sizeof(*state->colorops), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, state->colorops);
 
-	adev->ddev.mode_config.num_colorop = 1;
-	state->dev = &adev->ddev;
-	state->colorops[0].ptr = colorop;
-	state->colorops[0].old_state = old_colorop_state;
-	state->colorops[0].new_state = new_colorop_state;
-	colorop->plane = plane;
-	old_colorop_state->colorop = colorop;
-	old_colorop_state->bypass = true;
+	/* The second colorop of the pipeline is switched on */
+	plane_state.color_pipeline = dm_test_alloc_colorop(test, 0, true);
+	colorop = dm_test_alloc_colorop(test, 1, true);
+	plane_state.color_pipeline->next = colorop;
 	new_colorop_state->colorop = colorop;
 	new_colorop_state->bypass = false;
+	state->colorops[1].ptr = colorop;
+	state->colorops[1].old_state = colorop->state;
+	state->colorops[1].new_state = new_colorop_state;
 
-	KUNIT_EXPECT_FALSE(test, dm_plane_color_pipeline_active(state, plane, true));
-	KUNIT_EXPECT_TRUE(test, dm_plane_color_pipeline_active(state, plane, false));
+	KUNIT_EXPECT_FALSE(test, dm_plane_color_pipeline_active(state, &plane_state, true));
+	KUNIT_EXPECT_TRUE(test, dm_plane_color_pipeline_active(state, &plane_state, false));
+
+	/* The colorops only count while the plane uses them */
+	plane_state.color_pipeline = NULL;
+	KUNIT_EXPECT_FALSE(test, dm_plane_color_pipeline_active(state, &plane_state, false));
 }
 
 /**
- * dm_test_plane_color_pipeline_ignores_other_plane - Test unrelated colorops are ignored
+ * dm_test_plane_color_pipeline_not_in_commit - Test colorops that the commit doesn't contain
  * @test: The KUnit test context
  */
-static void dm_test_plane_color_pipeline_ignores_other_plane(struct kunit *test)
+static void dm_test_plane_color_pipeline_not_in_commit(struct kunit *test)
 {
-	struct amdgpu_device *adev = dm_kunit_alloc_adev(test);
+	struct drm_plane_state plane_state = {};
 	struct drm_atomic_commit *state;
-	struct drm_colorop *colorop;
-	struct drm_colorop_state *colorop_state;
-	struct drm_plane *colorop_plane;
-	struct drm_plane *other_plane;
 
 	state = kunit_kzalloc(test, sizeof(*state), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, state);
-	colorop = kunit_kzalloc(test, sizeof(*colorop), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, colorop);
-	colorop_state = kunit_kzalloc(test, sizeof(*colorop_state), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, colorop_state);
-	colorop_plane = kunit_kzalloc(test, sizeof(*colorop_plane), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, colorop_plane);
-	other_plane = kunit_kzalloc(test, sizeof(*other_plane), GFP_KERNEL);
-	KUNIT_ASSERT_NOT_NULL(test, other_plane);
 	state->colorops = kunit_kzalloc(test, sizeof(*state->colorops), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, state->colorops);
 
-	adev->ddev.mode_config.num_colorop = 1;
-	state->dev = &adev->ddev;
-	state->colorops[0].ptr = colorop;
-	state->colorops[0].new_state = colorop_state;
-	colorop->plane = colorop_plane;
-	colorop_state->colorop = colorop;
+	plane_state.color_pipeline = dm_test_alloc_colorop(test, 0, false);
+	KUNIT_EXPECT_TRUE(test, dm_plane_color_pipeline_active(state, &plane_state, true));
+	KUNIT_EXPECT_TRUE(test, dm_plane_color_pipeline_active(state, &plane_state, false));
 
-	KUNIT_EXPECT_FALSE(test, dm_plane_color_pipeline_active(state, other_plane, false));
+	plane_state.color_pipeline->state->bypass = true;
+	KUNIT_EXPECT_FALSE(test, dm_plane_color_pipeline_active(state, &plane_state, true));
+	KUNIT_EXPECT_FALSE(test, dm_plane_color_pipeline_active(state, &plane_state, false));
 }
 
 /* Tests for amdgpu_dm_crtc_get_cursor_mode() */
@@ -722,6 +723,25 @@ static void dm_test_crtc_get_cursor_mode_color_pipeline(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, cursor_mode, DM_CURSOR_OVERLAY_MODE);
 }
 
+/**
+ * dm_test_crtc_get_cursor_mode_color_pipeline_attached - Test attaching a configured pipeline
+ * @test: The KUnit test context
+ */
+static void dm_test_crtc_get_cursor_mode_color_pipeline_attached(struct kunit *test)
+{
+	struct dm_cursor_mode_fixture fixture = dm_test_alloc_cursor_mode_fixture(test);
+	enum amdgpu_dm_cursor_mode cursor_mode = DM_CURSOR_NATIVE_MODE;
+
+	/* The colorop isn't in the commit, only the plane state points to it */
+	fixture.state->colorops =
+		kunit_kzalloc(test, sizeof(*fixture.state->colorops), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fixture.state->colorops);
+	fixture.primary_state->color_pipeline = dm_test_alloc_colorop(test, 0, false);
+
+	KUNIT_EXPECT_EQ(test, dm_test_get_cursor_mode(&fixture, &cursor_mode), 0);
+	KUNIT_EXPECT_EQ(test, cursor_mode, DM_CURSOR_OVERLAY_MODE);
+}
+
 /* Tests for amdgpu_dm_should_update_native_cursor() */
 
 /**
@@ -961,7 +981,7 @@ static struct kunit_case amdgpu_dm_cursor_tests[] = {
 	KUNIT_CASE(dm_test_check_native_cursor_state_checks_fb),
 	/* dm_plane_color_pipeline_active */
 	KUNIT_CASE(dm_test_plane_color_pipeline_active),
-	KUNIT_CASE(dm_test_plane_color_pipeline_ignores_other_plane),
+	KUNIT_CASE(dm_test_plane_color_pipeline_not_in_commit),
 	/* amdgpu_dm_crtc_get_cursor_mode */
 	KUNIT_CASE(dm_test_crtc_get_cursor_mode_disabled_crtc),
 	KUNIT_CASE(dm_test_crtc_get_cursor_mode_new_hardware),
@@ -976,6 +996,7 @@ static struct kunit_case amdgpu_dm_cursor_tests[] = {
 	KUNIT_CASE(dm_test_crtc_get_cursor_mode_scale_changed),
 	KUNIT_CASE(dm_test_crtc_get_cursor_mode_position_changed),
 	KUNIT_CASE(dm_test_crtc_get_cursor_mode_color_pipeline),
+	KUNIT_CASE(dm_test_crtc_get_cursor_mode_color_pipeline_attached),
 	/* amdgpu_dm_should_update_native_cursor */
 	KUNIT_CASE(dm_test_should_update_native_cursor_without_crtc),
 	KUNIT_CASE(dm_test_should_update_native_cursor_disable_native),

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-amdgpu-cursor-pipeline-9e73bdfb3ad2

Best regards,
--  
Dmitry Bakhmatov <desmitry@gmail.com>


