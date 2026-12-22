Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55761606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 19:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cPfAhle
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0AF810E2E0;
	Tue, 22 Dec 2026 19:28:51 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B14D10EA9F
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 17:52:17 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-3117f9b9e64so75483eec.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 09:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961936; x=1798566736; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S0NM71CWXIs7ZpXzwXZziBn4deBtlmL+S0fJONgHPI0=;
 b=0cPfAhleeJTOq21YmRPGYvAkU3QumHSUQlaC7ZU+aN5PUe2kspauNIcnpaF6u4Jyao
 af9WdtgYut7sbQfpKbz1MnV1jaTfQwgSRYhSdETs02fNnfSiuc+/LYECn3h9bDykEOHS
 iFoD/0OUK01aRtoMTSWfVzUYiobGx62FWsqcbbSaLKT4Z3XdtP8qjzXsTVMqBK4AmspK
 GyXyk6nrfT8Gur0gTvs8EJiptQtuhxLJOLxe54vO1KmKbVqNcnZN8wP2ujT7uayvzmlw
 1w8g4O4rwuDGoBeXFZhwwJz/NzOzccAIT8SSrxAMA8rf4Bvpkup3rrEb29Txu++16hpG
 AASQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961936; x=1798566736;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S0NM71CWXIs7ZpXzwXZziBn4deBtlmL+S0fJONgHPI0=;
 b=z14yd0FucA4pukO5OnZTU1PBdGKFaqLYW/zTC2dXV3cbDYyiI7C8Hpu8lZQJRtRaej
 hZPKiLRYxOpB7cuVusd52Fcvuc3yCpm7/n7QGuGL6F3BxWqP0I3yeOehQN1/758ZJckm
 jLa/iGlKf9IYWQL9vaSLegIqXsKlFBiceL0VXoZcMLh0vZNbkPV+IwoLdwY9JNjToYJs
 jj/VeGNv674m/FrSvq2BILTiPhTmDk+eQqFwY15VRKkTrrKCgm/oQXdtJcC9o9yPfLOv
 Ja+bqYKiuOMx9ejNKC971M/UON1+Cd/jnSuYQ4IgHTdFQdYmeWBruvU8NwtDudWPrKaJ
 WRLA==
X-Forwarded-Encrypted: i=1;
 AL+hErGhjNO+jujro9mSNbAwZVqa360Rqu24KPju4nr8xw+pzjbBzBtocgWYtuhQiPIWyn4vigNBV7zh@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTPZX0uHqgWFbH7PjCKBtjhXYuwOAf3dNTn93o/Sjd7oCIObXV
 xGbLKZnhzqQ7QCE1pWuJGf3ZQaMghHZro1qlzc/2if/xPRWtaCMBWwk=
X-Gm-Gg: AZFdTZcGbX2Mi5iWgmZZmWzzAanlGvVrDlo9lG2hzYRORuOV27AFJNIZb154AcWJ8qQ
 MiB29fCl+Kgjqa3FusdPg+FFXcG7Nvc7DhYklL0UeYzchqPxv0uS6WAi2BqsmeA/DWgv9e/z0Pz
 ClBu6JQBT44ca5JQDZX2SWoxXWiU+Yjgp8efoV2RE9/WpCbftTOGUxNvwlKDtDruP/Kd2adhM43
 0cUYJBsT9s7KgFRaN1WcEOgk117CNaff7Vw6D7BkKTJ0Xyx1qLbrnNvfI6/k2XrgK6zzINigSFq
 A+TlJ86Crm4RBFOcH50P4ARBNIKV1+OsnHZerDUO0arZVZMsHnLeQOuDhpf1QggtZbNIe34KsQQ
 grHLeOzIyyNZbHS1M9jvkV+0YGOW+2dOQhaC1V/DPY6aKS3n/1NhMYOaSiQeHux2vTCcMSQDH+O
 BsaveVLLFqW/cY+lxRxt5AAj6vdbofwqWLjV+BqhhbsyzPwIlNhpaL2HcF+qKJpMCuO33KCJ328
 tjgBosmvaIE2eQziwMSs1+YVPUZWzOiBsjTHpvmGf1MjOjtO5VfsVmev1vwLQ7DotSRYSPJ8dae
 fUEx8lMjYITKYSLkfwDQuhSPk/HPgCZNKyDQaOp4aPgN4aqiZI/swXLUa/KSFpw=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id
 5a478bee46e88-38b278dc188mr4136217eec.6.1797961936271; 
 Tue, 22 Dec 2026 09:52:16 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.52.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:52:15 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] drm/amd/display: Test plane,
 EDID and FRL bandwidth error paths
Date: Tue, 22 Dec 2026 23:19:27 +0530
Message-ID: <20261222175049.1212607-5-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 19:28:51 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KUnit tests for the paths fixed in this series:

- dm_helpers_read_local_edid() rejects an EDID that is larger than the
  raw_edid buffer. The leak itself only shows up with kmemleak.
- amdgpu_dm_plane_init() removes the plane from the device when the
  color pipeline cannot be created. This fails without the fix.
- get_conv_frl_bw() does not report values left over from a previous
  stream. This fails without the fix.

Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  | 47 +++++++++++++++++++
 .../tests/amdgpu_dm_mst_types_test.c          | 22 +++++++++
 .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    | 39 +++++++++++++++
 3 files changed, 108 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index d45397b5b2483..bd32a8e9d244f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -4888,6 +4888,52 @@ static void dm_test_read_local_edid_corrupt_checksum(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, fixture.aconnector->base.edid_corrupt);
 }
 
+/**
+ * dm_test_read_local_edid_too_long - Test rejecting an EDID that does not fit
+ * @test: The KUnit test context
+ *
+ * An EDID with more blocks than the sink's raw_edid buffer can hold is rejected
+ * and not copied. The test passes even if the EDID is leaked on that path; use
+ * kmemleak to check for that.
+ */
+static void dm_test_read_local_edid_too_long(struct kunit *test)
+{
+	struct dm_test_local_edid fixture = dm_test_setup_local_edid(test);
+	size_t size = sizeof(fixture.sink->dc_edid.raw_edid) + EDID_LENGTH;
+	u8 extensions = size / EDID_LENGTH - 1;
+	struct dm_test_vbios_edid *vbios;
+	u8 *raw;
+
+	vbios = kunit_kzalloc(test, sizeof(*vbios), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vbios);
+	raw = kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, raw);
+
+	/* All-zero extension blocks have a valid checksum. */
+	memcpy(raw, fixture.aux->edid, EDID_LENGTH);
+	raw[126] = extensions;
+	raw[127] -= extensions;
+
+	vbios->bios.funcs = &dm_test_vbios_edid_funcs;
+	vbios->result = BP_RESULT_OK;
+	vbios->fake_edid = raw;
+	vbios->fake_edid_size = size;
+
+	fixture.ctx->dc_bios = &vbios->bios;
+	fixture.link->ctx = fixture.ctx;
+	fixture.link->aux_mode = false;
+	fixture.link->ddc_hw_inst = GPIO_DDC_LINE_UNKNOWN;
+	fixture.link->connector_signal = SIGNAL_TYPE_EDP;
+
+	KUNIT_EXPECT_EQ(test,
+			dm_helpers_read_local_edid(fixture.ctx, fixture.link, fixture.sink),
+			EDID_BAD_INPUT);
+	/* Make sure it was the size check, not the missing blob check. */
+	KUNIT_ASSERT_NOT_NULL(test, fixture.aconnector->base.edid_blob_ptr);
+	KUNIT_EXPECT_EQ(test, fixture.aconnector->base.edid_blob_ptr->length, size);
+	KUNIT_EXPECT_EQ(test, fixture.sink->dc_edid.length, 0U);
+}
+
 static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	/* edid_extract_panel_id */
 	KUNIT_CASE(dm_test_edid_extract_panel_id_basic),
@@ -5104,6 +5150,7 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_read_local_edid_i2c_no_response),
 	KUNIT_CASE(dm_test_read_local_edid_vbios_embedded),
 	KUNIT_CASE(dm_test_read_local_edid_corrupt_checksum),
+	KUNIT_CASE(dm_test_read_local_edid_too_long),
 	{}
 };
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
index 60647d0224539..5f68f19e2a6d1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
@@ -3122,6 +3122,27 @@ static void dm_mst_test_conv_frl_bw_bottleneck(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, dsc_bw_in_kbps, 6000U);
 }
 
+/**
+ * dm_mst_test_conv_frl_bw_stale_output - leftover output values are not reported
+ * @test: KUnit test context
+ *
+ * The caller reuses the same output variables for every stream on the link, so
+ * the values from an FRL sink must not leak into the next, non-FRL one.
+ */
+static void dm_mst_test_conv_frl_bw_stale_output(struct kunit *test)
+{
+	struct amdgpu_dm_connector *aconnector;
+	uint32_t bw_in_kbps = 9000;
+	uint32_t dsc_bw_in_kbps = 6000;
+
+	aconnector = dm_mst_test_alloc_frl_connector(test, true, DOWN_STREAM_DETAILED_HDMI,
+						     3, 0, 2);
+
+	KUNIT_EXPECT_FALSE(test, get_conv_frl_bw(aconnector, &bw_in_kbps, &dsc_bw_in_kbps));
+	KUNIT_EXPECT_EQ(test, bw_in_kbps, 0U);
+	KUNIT_EXPECT_EQ(test, dsc_bw_in_kbps, 0U);
+}
+
 /* Tests for log_dsc_params */
 
 /**
@@ -4210,6 +4231,7 @@ static struct kunit_case dm_mst_types_test_cases[] = {
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_not_hdmi_port),
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_sink_without_frl),
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_bottleneck),
+	KUNIT_CASE(dm_mst_test_conv_frl_bw_stale_output),
 	/* log_dsc_params tests */
 	KUNIT_CASE(dm_mst_test_log_dsc_params),
 	/* find_crtc_index_in_state_by_stream tests */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
index 0a8bebed0c665..58b9308c73a3a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
@@ -10,6 +10,7 @@
 #include <drm/drm_blend.h>
 #include "link_enc_cfg.h"
 #include "amdgpu_dm_plane.h"
+#include "amdgpu_dm_colorop.h"
 #include "amdgpu_dm_kunit_test_helpers.h"
 #include "amdgpu_rlc.h"
 #include "gc/gc_11_0_0_offset.h"
@@ -3246,6 +3247,43 @@ static void dm_test_plane_init_creates_color_pipeline(struct kunit *test)
 	KUNIT_EXPECT_NOT_NULL(test, plane->color_pipeline_property);
 }
 
+static struct drm_colorop *dm_test_colorop_alloc_fail(void)
+{
+	return NULL;
+}
+
+/* The first allocation fails, so none of the init hooks are reached. */
+static const struct amdgpu_dm_colorop_kunit_ops dm_test_colorop_alloc_fail_ops = {
+	.colorop_kzalloc_obj = dm_test_colorop_alloc_fail,
+};
+
+/**
+ * dm_test_plane_init_color_pipeline_fail() - Verify cleanup on pipeline failure.
+ * @test: KUnit test context.
+ *
+ * Verify if a plane whose color pipeline cannot be created is removed from the
+ * device again, because the caller frees it.
+ */
+static void dm_test_plane_init_color_pipeline_fail(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct drm_plane *plane;
+	int ret;
+
+	plane = dm_test_alloc_init_plane(test, &adev);
+	adev->dm.dc->ctx->dce_version = DCN_VERSION_3_0;
+
+	amdgpu_dm_colorop_kunit_set_ops(&dm_test_colorop_alloc_fail_ops);
+	ret = amdgpu_dm_plane_init(&adev->dm, plane, 1, NULL);
+	amdgpu_dm_colorop_kunit_set_ops(NULL);
+
+	KUNIT_EXPECT_EQ(test, ret, -ENOMEM);
+	/* If this fails, DRM still owns the plane and frees it on teardown. */
+	KUNIT_ASSERT_TRUE(test, list_empty(&adev->ddev.mode_config.plane_list));
+
+	kfree(plane);
+}
+
 static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_is_video_format() */
 	KUNIT_CASE(dm_test_plane_is_video_format_known_video),
@@ -3351,6 +3389,7 @@ static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_init() */
 	KUNIT_CASE(dm_test_plane_init_creates_optional_properties),
 	KUNIT_CASE(dm_test_plane_init_creates_color_pipeline),
+	KUNIT_CASE(dm_test_plane_init_color_pipeline_fail),
 	{}
 };
 
-- 
2.43.0

