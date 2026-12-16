Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D49606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 07:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qv1Z4+GG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0492A112468;
	Wed, 16 Dec 2026 07:27:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73F08112465;
 Wed, 16 Dec 2026 07:27:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55C86429FF;
 Wed, 16 Dec 2026 07:27:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797406061;
 b=EcplQ/4gHUyikDn3U00WwcbMhwROY1XC1y1f5Jljcetp0+e4Ec66XLzdhgr3to5x5Ias
 NSLNgDfboFMSL0KXQDvhjnEeicbvSg77ANxNXynzvSNl5/feYGjY2fVdCbMNg8IY4mS7B
 MPdyxXKzgNO8ud+AgPpBTx+nDc1LU2r4WDz/DFwdXknEOm316tgp0/Mf/UnCZSlTRV401
 WeVo3Xltoc5a+f289jNOpHAA9uzgqHdPTCCnhkyNB12/PHfj+7T+wvnImASi7N5Ppri+K
 q/k+thqiTu1eskhRddD+9JAI2ba9XMrLK9QNYL9LioWSD7gG3hqZXxKOMyXutlZNy+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797406061;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=z/XAcLle0ljvqEfG/28gc9Z3znq3ghHRbGMJpVJvU38=;
 b=VMnYIKc+d5nrHZ2rxpF1jOUv3cIBgdRks4HAZnA+kzjarzn2SIT/GE9arWgafw4c0PH0
 mW2rjlIY+yLig7P5rWdgsfxtaOTjMXC48pX4pfjoGvi4uPl0M14Kc1Id3eNSUIeL3OKlv
 +MSIzdSYVIausLSvXmI2qO8vnVwIGbLh5IX+tigvkj+DfDVbUZXQpaQKviaGBN9GpakWe
 zczqynb6kuWcE0R/HI0YQ4vRqqg0E8d3//jWp8p+kQpGKZpy8hZE+NqD2W7iaS2F548Zy
 EQQhUBr6A0WO28qLT9CCkUMo6d0+YHfXZ/Jcs4CvZ0DIZwt1sNH6/u+x/QUdkzOjCCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9948A1F0156A;
 Wed, 16 Dec 2026 07:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406061;
 bh=z/XAcLle0ljvqEfG/28gc9Z3znq3ghHRbGMJpVJvU38=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Qv1Z4+GGmtZyu3IUUPalGVe1Oo4XLMVm/N+yPDsNvW999MH7cIxDrcKvq9uUFeV4i
 BHYsPSjnr5f275POvB0ZCnxZkWlNkMeL+O70Mx6B/HZYR7HNZHaJczVPcm842ZwlB+
 e64lYh79S7/7LjtY8X9TPO225ux9rD9udGRm22C3Ps2tyFBmbbIT568hdzX/U3CGt1
 f4Fucx9lIkE6k2a1twMnbl/A83ppqFGh6f36FM8K2dfbTl3l2YJ5t/xz0z0F250iom
 mMToe2GZjTB+1DMZuZ3vDIrG3rcBI6aputQQoQV3hFmNvlC1XBhDX7xmV3cD3jXLWI
 lnK1LA+mhp/2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2AB4A5454F;
 Wed, 16 Dec 2026 07:27:40 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 10:26:54 +0300
Subject: [PATCH v3 3/3] drm/amd/display: Test connector init with FRL
 status polling pending
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-frl-polling-wq-teardown-v3-3-b874cd1bc668@protonmail.com>
References: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
In-Reply-To: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Fangzhi Zuo <Jerry.Zuo@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>, 
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>, 
 Alex Hung <alex.hung@amd.com>
Cc: Wayne Lin <Wayne.Lin@amd.com>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797406057; l=3445;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=0HlNBuhkkdRYrqLwwsBvDpTvW/JCEvHgETdYzdI/gdw=;
 b=8ZUrNK8o1gwvOWSoxhKPvQTZ+hP28xGCdGP1IWrMnKkJ5ec6Q8q6DtYdhSyuVvDt+CmNkwXZb
 plYWa7AK7g4Dh4nOT+IU/4vaYsXFIt7Rn3XeMQNlEGm5lIRjc5BDBpl
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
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
Reply-To: erenozen@protonmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eren Özen <erenozen@protonmail.com>

Add a KUnit test for the problem fixed by "drm/amd/display: Initialize
FRL status polling work once at DM init". When an MST branch device is
plugged in, amdgpu_dm_connector_init_helper() runs for each new
connector while the display manager's FRL status polling work may be
pending, and it must not re-initialize that work.

The test queues the work with a long delay, runs the helper for a
DisplayPort connector below an MST root, and checks that the work and
its timer are still pending and that the polling delay is unchanged.

Without that fix the test fails: the helper re-initializes the work,
which drops its pending bit and its timer while the timer is still
queued, and with CONFIG_DEBUG_OBJECTS_TIMERS the kernel reports
"ODEBUG: init active ... object type: timer_list".

Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 .../amdgpu_dm/tests/amdgpu_dm_connector_test.c     | 34 ++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
index 5b0f41d0d5e3..ac589186b653 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
@@ -9849,6 +9849,39 @@ static void dm_test_init_helper_hpd_debounce_disabled(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ctx->aconnector->hdmi_hpd_debounce_delay_ms, 0);
 }
 
+/**
+ * dm_test_init_helper_keeps_pending_frl_poll - Test a new connector leaves FRL polling alone
+ * @test: The KUnit test context
+ *
+ * The FRL status polling work belongs to the display manager and may be
+ * pending when an MST branch device is plugged in and a new connector is set
+ * up at runtime. Setting up that connector must not re-initialize the pending
+ * work or change its polling delay.
+ */
+static void dm_test_init_helper_keeps_pending_frl_poll(struct kunit *test)
+{
+	struct dm_test_init_helper_ctx *ctx =
+		dm_test_init_helper_ctx_alloc(test, DRM_MODE_CONNECTOR_DisplayPort);
+	struct delayed_work *dwork = &ctx->dm->hdmi_frl_status_polling_work;
+
+	INIT_DELAYED_WORK(dwork, hdmi_frl_status_polling_work);
+	ctx->dm->hdmi_frl_status_polling_delay_ms = 100000;
+	ctx->aconnector->mst_root = ctx->aconnector;
+
+	/* Long delay: the work must stay pending and never run in this test. */
+	KUNIT_ASSERT_TRUE(test, queue_delayed_work(system_percpu_wq, dwork,
+						   msecs_to_jiffies(100000)));
+
+	amdgpu_dm_connector_init_helper(ctx->dm, ctx->aconnector,
+					DRM_MODE_CONNECTOR_DisplayPort, ctx->link, 0);
+
+	KUNIT_EXPECT_TRUE(test, delayed_work_pending(dwork));
+	KUNIT_EXPECT_TRUE(test, timer_pending(&dwork->timer));
+	KUNIT_EXPECT_EQ(test, ctx->dm->hdmi_frl_status_polling_delay_ms, 100000);
+
+	KUNIT_EXPECT_TRUE(test, cancel_delayed_work_sync(dwork));
+}
+
 /* Tests for amdgpu_dm_initialize_hdmi_connector() */
 
 /**
@@ -11309,6 +11342,7 @@ static struct kunit_case amdgpu_dm_connector_tests[] = {
 	KUNIT_CASE(dm_test_init_helper_edp),
 	KUNIT_CASE(dm_test_init_helper_hdcp_property),
 	KUNIT_CASE(dm_test_init_helper_hpd_debounce_disabled),
+	KUNIT_CASE(dm_test_init_helper_keeps_pending_frl_poll),
 	/* amdgpu_dm_initialize_hdmi_connector */
 	KUNIT_CASE(dm_test_initialize_hdmi_cec_registers),
 	/* amdgpu_dm_update_freesync_caps */

-- 
2.56.1


