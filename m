Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9834F606A335
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 06:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0Sr84cp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AF4610E576;
	Wed, 30 Dec 2026 06:23:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8579910E556;
 Wed, 30 Dec 2026 06:23:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6102241453;
 Wed, 30 Dec 2026 06:23:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798611789;
 b=znkx557wEjyDfblxlVtDuadpDk034eNbHhKR124yGWCY7V+Nx9bg0RanSt71PSswDyX+
 iFwiTyahWCSHYitLphD69b3eZEJojRG6aZ6AkNaoxNMaFFhjijpkl7uWvOB7DXzwDD4bK
 oHmhm8iPOw5vkioH8EygIfrI3mVg8j5NsN5S/pbRLuusgdZYZS8Xh46yOvC9beBR+4ZMG
 oq3SYMNYni8v5ZXcNhfW07vn+KdvhPoWo5XBSLtpjeQfTuwE/s5jEmtV3qo2otAFYJuzi
 HlWeh6zWVfG/8Nr6mLqrT/srCO5RcGo1LNXIlpU96mo9XJGNZc/68iuF29Qsmk7XpDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798611789;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Rjh30NIboeGeAOKZpyi1iR46uz2TyqNd0GU6QLbyFco=;
 b=b9wYYmckSMDiN7cYBD2L4RopGeKGZczhIO7dke/JaM519drbYvwHscaXgzCDgyM/ux0D
 /+MIvHV2vAdSSG3eK6x1vTCZ6lCyWqnoSrqH+fU9tz531yZoPC3PkzVQYQg1ymJPvwRsd
 49L86fPMdjccYpubi5VmqZZOzsTmvc+NI5+n7gCJzge6oibz/p5w7vbSCpHbv/g2sG6Gg
 7qy2G8Cdo1aan8SSIan4oSYuDFxM8ZSEG03ZSPcaa6khqBcZXKt/r1nZTTesvv3CWLows
 OGV9G5TrxKQ4pb3htkr5EMlKlDv/n3Uxn2lIoXcz01BdcjEcymCmL/amc5qqvQDKyaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 761841F000DE;
 Wed, 30 Dec 2026 06:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798611789;
 bh=Rjh30NIboeGeAOKZpyi1iR46uz2TyqNd0GU6QLbyFco=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=A0Sr84cp9XP7X8h9iArIckeRDJ+BU6iedJ9979I5l8tBQdwVR1lUkuocL6oY2zsgv
 Y6JaqLEof3IRptUh8dh491uVkE88E9O0JxMEuNf9mExElij5UPLpnQGiYshwiulr0s
 SonsByeDbebjxuDuiXiT2mPYqMg1Tv6RNi93QlpNAhWnuFNIoV1OK9DGGLnzfAxAkR
 ievGIg3JhRzCrANvIKQmWrwTvRsx8cTtFAlsBTdERAMaU1XL1dHaEJ7CeageSBS8FS
 yarAvlny8Vo3AjdrKJbl+Irl4mvBfjnP4TtIEoADEv8Hv6cRSPIVJGD523ZZGo8KT4
 4i7WgC/8y4X3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 04869589FC;
 Wed, 30 Dec 2026 06:23:08 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 11:23:08 +0500
Subject: [PATCH v7 3/3] drm/amd/display: Let a flip end a BTR frame early
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-amdgpu-vrr-flips-v7-3-6fc6881b138c@gmail.com>
References: <20261230-amdgpu-vrr-flips-v7-0-6fc6881b138c@gmail.com>
In-Reply-To: <20261230-amdgpu-vrr-flips-v7-0-6fc6881b138c@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611785; l=7628;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=xy465c8w4TefQiWExlmGzEion0SvY2/y2meqGvXOilA=;
 b=9Hm1racEKBUVlbxyGWk1a2RsLzxrYH+Gir4p0RNc/HIg5ID9Vw6M8/mvqhFM61N12tszT7QJN
 8H+L+SqWfVvD4mAvEpjYkLqI5mCa0/fCun+YI3rfXwvfIX1XmbxvrW3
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

When flips come less often than the lowest refresh rate of the display,
BTR repeats the last frame. v_total_min and v_total_max of a repeated
frame are both set to its length, so a new flip waits until it is over,
although the display could take the new frame earlier. A key pressed on an
idle desktop shows it: the latency goes up to the longest frame.

Keep v_total_min at the highest refresh rate. A repeated frame that is not
interrupted still takes the inserted duration. On DP and eDP that one is
rounded down to whole lines, and v_total_min up, so make sure that the
shortest repeated frame doesn't get a v_total_max below v_total_min.

Export the functions that the new test calls, for KUnit tests built as
modules.

Flips on a Radeon 880M (DCN 3.5) with a 30-120 Hz eDP panel, each at a
random moment 40 to 100 ms after the one before, from the ioctl to the
first line on the panel. "Before" is a version of the previous patch that
recorded only the vblanks of flips (700 flips), "after" is both patches
(1400 flips):

            mean   median   90%    95%    99%    worst
  before     3.9      0.7   12.3   15.9   22.1   33.8 ms
  after      2.0      0.5    6.4    7.6   16.6   24.5 ms

14 of the 1400 still took more than 9.5 ms. 6 of them came in the last
0.6 ms of the longest frame, the others probably as close to the end of a
repeated one.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
 .../amd/display/amdgpu_dm/tests/amdgpu_dm_test.c   | 58 ++++++++++++++++++++++
 .../drm/amd/display/modules/freesync/freesync.c    | 18 +++++--
 2 files changed, 72 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
index 92c83456a5..a90a8eec6f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_test.c
@@ -3460,6 +3460,63 @@ static void dm_test_flip_time_btr_no_history(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, dm_test_flip_time_btr_active(test, ctx));
 }
 
+/**
+ * dm_test_btr_flip_ends_inserted_frame - Test the range of an inserted frame
+ * @test: The KUnit test context
+ *
+ * A frame that BTR inserts has to end by itself after the inserted duration,
+ * but a new flip has to be able to end it as early as at the highest refresh
+ * rate.
+ */
+static void dm_test_btr_flip_ends_inserted_frame(struct kunit *test)
+{
+	struct mod_freesync_config config = {
+		.state = VRR_STATE_ACTIVE_VARIABLE,
+		.min_refresh_in_uhz = 70000000,
+		.max_refresh_in_uhz = 144000000,
+		.btr = true,
+	};
+	struct dc *dc = dm_kunit_alloc_dc_with_ctx(test);
+	struct dc_stream_state *stream = dm_kunit_alloc_stream(test, NULL);
+	struct dc_plane_state *plane;
+	struct mod_freesync *mod;
+	struct mod_vrr_params *vrr;
+	u32 v_total_min;
+
+	plane = kunit_kzalloc(test, sizeof(*plane), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, plane);
+	vrr = kunit_kzalloc(test, sizeof(*vrr), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vrr);
+	mod = mod_freesync_create(dc);
+	KUNIT_ASSERT_NOT_NULL(test, mod);
+
+	/* 144 Hz nominal, 3352 pixels in 10 us */
+	stream->ctx = dc->ctx;
+	stream->timing.pix_clk_100hz = 3352000;
+	stream->timing.h_total = 2080;
+	stream->timing.v_total = 1119;
+	mod_freesync_build_vrr_params(mod, stream, &config, vrr);
+	v_total_min = vrr->adjust.v_total_min;
+
+	/* 100 ms after the last flip, so the frame is repeated */
+	mod_freesync_handle_preflip(mod, plane, stream, 100000, vrr);
+	KUNIT_EXPECT_TRUE(test, vrr->btr.btr_active);
+	mod_freesync_handle_v_update(mod, stream, vrr);
+	KUNIT_EXPECT_EQ(test, vrr->adjust.v_total_min, v_total_min);
+	KUNIT_EXPECT_EQ(test, vrr->adjust.v_total_max,
+			vrr->btr.inserted_duration_in_us * 3352 / 10 / 2080);
+
+	/* Frames of the shortest duration, rounded down below v_total_min */
+	mod_freesync_handle_preflip(mod, plane, stream,
+				    2 * vrr->min_duration_in_us, vrr);
+	KUNIT_EXPECT_TRUE(test, vrr->btr.btr_active);
+	mod_freesync_handle_v_update(mod, stream, vrr);
+	KUNIT_EXPECT_EQ(test, vrr->adjust.v_total_min, v_total_min);
+	KUNIT_EXPECT_EQ(test, vrr->adjust.v_total_max, v_total_min);
+
+	mod_freesync_destroy(mod);
+}
+
 /**
  * dm_test_mod_power_update_streams_empty - Test an empty commit updates no streams
  * @test: The KUnit test context
@@ -5624,6 +5681,7 @@ static struct kunit_case amdgpu_dm_tests[] = {
 	KUNIT_CASE(dm_test_flip_time_no_old_dc_state),
 	KUNIT_CASE(dm_test_flip_time_btr_inherited),
 	KUNIT_CASE(dm_test_flip_time_btr_no_history),
+	KUNIT_CASE(dm_test_btr_flip_ends_inserted_frame),
 	KUNIT_CASE(dm_test_mod_power_update_streams_empty),
 	KUNIT_CASE(dm_test_mod_power_update_streams_no_modeset),
 	KUNIT_CASE(dm_test_mod_power_update_streams_enable),
diff --git a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
index e918a186cf..d90e8e9540 100644
--- a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
+++ b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
@@ -24,6 +24,7 @@
  */
 
 #include "dm_services.h"
+#include "dm_helpers.h"
 #include "dc.h"
 #include "mod_freesync.h"
 #include "core_types.h"
@@ -78,6 +79,7 @@ struct mod_freesync *mod_freesync_create(struct dc *dc)
 fail_alloc_context:
 	return NULL;
 }
+EXPORT_IF_KUNIT(mod_freesync_create);
 
 void mod_freesync_destroy(struct mod_freesync *mod_freesync)
 {
@@ -88,6 +90,7 @@ void mod_freesync_destroy(struct mod_freesync *mod_freesync)
 	core_freesync = MOD_FREESYNC_TO_CORE(mod_freesync);
 	kfree(core_freesync);
 }
+EXPORT_IF_KUNIT(mod_freesync_destroy);
 
 #if 0 /* Unused currently */
 static unsigned int calc_refresh_in_uhz_from_duration(
@@ -1147,6 +1150,7 @@ void mod_freesync_build_vrr_params(struct mod_freesync *mod_freesync,
 
 	in_out_vrr->adjust.allow_otg_v_count_halt = (in_config->state == VRR_STATE_ACTIVE_FIXED) ? true : false;
 }
+EXPORT_IF_KUNIT(mod_freesync_build_vrr_params);
 
 void mod_freesync_handle_preflip(struct mod_freesync *mod_freesync,
 		const struct dc_plane_state *plane,
@@ -1185,6 +1189,7 @@ void mod_freesync_handle_preflip(struct mod_freesync *mod_freesync,
 
 	}
 }
+EXPORT_IF_KUNIT(mod_freesync_handle_preflip);
 
 void mod_freesync_handle_v_update(struct mod_freesync *mod_freesync,
 		const struct dc_stream_state *stream,
@@ -1246,12 +1251,16 @@ void mod_freesync_handle_v_update(struct mod_freesync *mod_freesync,
 		 */
 		if (in_out_vrr->btr.frames_to_insert ==
 				in_out_vrr->btr.frame_counter) {
+			/* A new flip may end an inserted frame early */
 			in_out_vrr->adjust.v_total_min =
-				calc_v_total_from_duration(stream,
-				in_out_vrr,
-				in_out_vrr->btr.inserted_duration_in_us);
+				mod_freesync_calc_v_total_from_refresh(stream,
+				in_out_vrr->max_refresh_in_uhz);
+			/* The duration may get rounded below v_total_min */
 			in_out_vrr->adjust.v_total_max =
-				in_out_vrr->adjust.v_total_min;
+				max(in_out_vrr->adjust.v_total_min,
+				    calc_v_total_from_duration(stream,
+				    in_out_vrr,
+				    in_out_vrr->btr.inserted_duration_in_us));
 		}
 
 		if (in_out_vrr->btr.frame_counter > 0)
@@ -1292,6 +1301,7 @@ void mod_freesync_handle_v_update(struct mod_freesync *mod_freesync,
 		return;
 	}
 }
+EXPORT_IF_KUNIT(mod_freesync_handle_v_update);
 
 unsigned long long mod_freesync_calc_nominal_field_rate(
 			const struct dc_stream_state *stream)

-- 
2.56.1


