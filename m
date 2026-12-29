Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18289606A335
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=polit.no header.i=@polit.no header.a=rsa-sha256 header.s=dkim header.b=DusJLeNU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C80610E6A6;
	Wed, 30 Dec 2026 10:08:58 +0000 (UTC)
X-Greylist: delayed 477 seconds by postgrey-1.36 at gabe;
 Tue, 29 Dec 2026 16:22:52 UTC
Received: from mx.antonionapolitano.net (unknown [185.8.197.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4321A10F49F;
 Tue, 29 Dec 2026 16:22:52 +0000 (UTC)
From: Antonio Napolitano <anton@polit.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=polit.no; s=dkim;
 t=1798560891;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=lr+W1WvR0SkTG1pGmBub+mw4pQHlyadEbeDiVPhJpK4=;
 b=DusJLeNUzXkB3xtinDMkgbq/PWn4lKw1ffOxTwb+KzQQBVDlH6evbP2b9BjO1wa8uHj+J/
 dq9n17piHLBLkzmxjJv4cTjtPhBEifzMWN1aG/bTFVC5W+iLKSHmRXGLMBC3bCbRrrXu1Q
 UJAiU1eH/g1oZJQYGliEBMIyCzdU8B3bhSlVmtea6kq0MI7C9GBFzvYhzYFI0sjRNzXtA0
 D3pD0Xm6SIM6b7LN3CCpk7fw/kAZCF2w2DTVvxa2t+MRSij9uqYsu7zhrPQUpudwCqeMOS
 8KQx0CUy/SHnHiRRZ09rLVQLGTWUdxBNHKBj9S2x0kxjYVpqWoOHFEhi5xstvQ==
Authentication-Results: mx.antonionapolitano.net;
 auth=pass smtp.mailfrom=anton@polit.no
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/amd/display: Serialize I2C transfers on the shared engine
Date: Tue, 29 Dec 2026 17:10:03 +0100
Message-ID: <20261229161030.68914-1-anton@polit.no>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spamd-Bar: --
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:50 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every connector has its own i2c_adapter, and with it its own bus lock, but
all of them share one hardware I2C engine. The only guard between them is
resource_pool.i2c_hw_buffer_in_use, a plain bool that
acquire_i2c_hw_engine() tests and later sets without a lock, and that
dce_i2c_submit_command_hw() clears before release_engine() has finished
with the registers. The engine's own arbitration does not help, because
acquire_engine() accepts an engine that is already USED_BY_SW.

Two transfers on different connectors, for example ddcutil on one and the
driver reading EDID or SCDC on another, can therefore program the engine
together. One of them can then run on the DDC lines selected by the other
and return data from the wrong monitor, or have the engine reset under it
by the other's release_engine().

Freezes have been reported when user space reads several DDC buses in
parallel.

Take one mutex per device around the submission. All DC I2C transfers go
through amdgpu_dm_i2c_xfer(). A transfer that finds the engine busy with
another connector now waits instead of falling back to software I2C.

Fixes: c85e6e546edd ("drm/amd/display: Create new i2c resource")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/3672
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/5841
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6375
Signed-off-by: Antonio Napolitano <anton@polit.no>
---
I found this while looking into two hangs of my Navi 31 on 7.4. Both times
the card stopped answering register reads 0.2 to 0.3 s after "ddcutil
detect" had started, while the driver was setting up a display again. I
have not shown that this race caused them, or the freezes in the linked
issues, so I left out Closes:. Please drop the stable tag if you think this
does not belong there.

With the lock held, i2c_hw_buffer_in_use is always false when it is tested.
I left it in to keep the fix small. A separate cleanup can remove it.

I tested it with a KUnit test that runs the driver's I2C code on two
connectors at once against a fake register file, on this base with
PREEMPT_RT and lockdep. In 5 seconds, with both connectors reading in a
tight loop:

                                    unpatched (3 runs)    patched (6 runs)
  both in the engine at once        5867 to 6265 times    0
  sent on the other's DDC lines     5576 to 5994          0

The engine reset during the other's transfer showed up only once, in three
earlier runs on 7.4. The test is not part of this patch, but I can send it.

The existing amdgpu_dm KUnit suites give the same results with and without
the patch. On real hardware I have only run it for about 20 hours, on 7.4.

sashiko-bot pointed at the same unlocked flag in August:
https://lore.kernel.org/all/20260826172156.AE0231F000E9@smtp.kernel.org/

An LLM found the race and wrote the patch and the test. I have gone through
all of it myself.

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  |    2 ++
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |    8 ++++++++
 .../amd/display/amdgpu_dm/amdgpu_dm_connector.c    |    5 +++++
 .../amdgpu_dm/tests/amdgpu_dm_connector_test.c     |    5 +++++
 4 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a15c6..2ada7c44b2d6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -592,6 +592,7 @@ static int amdgpu_dm_init(struct amdgpu_device *adev)
 
 	mutex_init(&adev->dm.dpia_aux_lock);
 	mutex_init(&adev->dm.dc_lock);
+	mutex_init(&adev->dm.i2c_lock);
 	mutex_init(&adev->dm.audio_lock);
 
 	spin_lock_init(&adev->dm.dmub_lock);
@@ -1081,6 +1082,7 @@ static void amdgpu_dm_fini(struct amdgpu_device *adev)
 		adev->dm.power_module = NULL;
 	}
 	mutex_destroy(&adev->dm.audio_lock);
+	mutex_destroy(&adev->dm.i2c_lock);
 	mutex_destroy(&adev->dm.dc_lock);
 	mutex_destroy(&adev->dm.dpia_aux_lock);
 }
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc45a..fdcfa91c9712 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -489,6 +489,14 @@ struct amdgpu_display_manager {
 	 */
 	struct mutex dc_lock;
 
+	/**
+	 * @i2c_lock:
+	 *
+	 * Serializes I2C transfers on all connectors. Each connector has its
+	 * own i2c_adapter and bus lock, but they share one hardware engine.
+	 */
+	struct mutex i2c_lock;
+
 	/**
 	 * @sw_counter_lock:
 	 *
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 362a3c6ce7e3..79eec061a51b 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3511,6 +3511,7 @@ STATIC_IFN_KUNIT int amdgpu_dm_i2c_xfer(struct i2c_adapter *i2c_adap,
 {
 	struct amdgpu_i2c_adapter *i2c = i2c_get_adapdata(i2c_adap);
 	struct ddc_service *ddc_service = i2c->ddc_service;
+	struct amdgpu_device *adev;
 	struct i2c_command cmd;
 	int i;
 	int result = -EIO;
@@ -3556,6 +3557,9 @@ STATIC_IFN_KUNIT int amdgpu_dm_i2c_xfer(struct i2c_adapter *i2c_adap,
 		cmd.payloads[i].data = msgs[i].buf;
 	}
 
+	adev = ddc_service->ctx->driver_context;
+
+	mutex_lock(&adev->dm.i2c_lock);
 	if (i2c->oem) {
 		if (dc_submit_i2c_oem(
 			    ddc_service->ctx->dc,
@@ -3568,6 +3572,7 @@ STATIC_IFN_KUNIT int amdgpu_dm_i2c_xfer(struct i2c_adapter *i2c_adap,
 			    &cmd))
 			result = num;
 	}
+	mutex_unlock(&adev->dm.i2c_lock);
 
 out:
 	kfree(cmd.payloads);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
index 5b0f41d0d5e3..accdd8d69939 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_connector_test.c
@@ -6499,6 +6499,7 @@ static void dm_test_i2c_xfer_no_ddc_pin(struct kunit *test)
 
 /* Fake i2c adapter chain used by the amdgpu_dm_i2c_xfer() tests. */
 struct dm_test_i2c_ctx {
+	struct amdgpu_device *adev;
 	struct amdgpu_i2c_adapter *i2c;
 	struct ddc_service *ddc;
 	struct dc_context *dc_ctx;
@@ -6520,6 +6521,8 @@ static struct dm_test_i2c_ctx *dm_test_i2c_setup(struct kunit *test)
 
 	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->adev = kunit_kzalloc(test, sizeof(*ctx->adev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->adev);
 	ctx->i2c = kunit_kzalloc(test, sizeof(*ctx->i2c), GFP_KERNEL);
 	KUNIT_ASSERT_NOT_NULL(test, ctx->i2c);
 	ctx->ddc = kunit_kzalloc(test, sizeof(*ctx->ddc), GFP_KERNEL);
@@ -6539,6 +6542,8 @@ static struct dm_test_i2c_ctx *dm_test_i2c_setup(struct kunit *test)
 	ctx->ddc->ctx = ctx->dc_ctx;
 	ctx->ddc->link = ctx->link;
 	ctx->dc_ctx->dc = ctx->dc;
+	ctx->dc_ctx->driver_context = ctx->adev;
+	mutex_init(&ctx->adev->dm.i2c_lock);
 	ctx->link->link_index = 0;
 	ctx->link->ddc = link_ddc;
 	ctx->dc->links[0] = ctx->link;

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
