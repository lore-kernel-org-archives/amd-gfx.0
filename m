Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34900606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xL45tSuZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B993510F679;
	Mon, 14 Dec 2026 13:55:35 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16CEF10E319
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 06:09:50 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-385d8a00598so3578689eec.1
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 22:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797142189; x=1797746989; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1FW9BVbbYqrPjpfZu7lkOqRtv8RyCLmkj8sE+ie5iko=;
 b=xL45tSuZOp8KeBhYgxhTEF7FMXzqlw0f4l7JkekLAR+vqCZjiFvKyU7BgLSeMOUSwg
 99sEMGw2LqCebFLjDHC+y1+rK/C+g4vrInVWKajWGrjACJ4JEd6mGhzXNkhSW8lzHvol
 sY+qboxsqboVcIbxLqdVNG4p5IyCLfIpBt2vrCeOQZzImibW3Lrzf7EEyLTNfEQ67TsM
 eUwXXwomiSVGILKifFIE/brDUm30FmNEjF1fLBlxJzU5NNoSStLGhzn8jnuUNMOaG2s1
 QMyOVuqLH7Ka/9VhlwotQQQ0lzALEYW9VUXU02txbeTUs/lVHHmzre2VvY3mYCeBfsHt
 gpyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797142189; x=1797746989;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1FW9BVbbYqrPjpfZu7lkOqRtv8RyCLmkj8sE+ie5iko=;
 b=qOyRqORXr2K/HCt70nERF36wt0jdHuR1ldxV0oPHW6I+zKAIpnKCpsVnIHoqHJXzrv
 jCZGag/Pqq71St+NL589T7oIq44itxLPFZNNVC2yfUtTGf/sQI/xojI/a6qT+GGeACez
 xng1nJslaCuFIsjAE0RUFR7hXNgjjUhmyOJspDz6i5Q3FhuSSG0E7I+zlNSfIJE8meL+
 Dp1A7vxEOJrAILoA3hcQbgO8yjGHNWsgK78PxTn4QjlMh8ULVJuQg4ybife0iK6Ib69Z
 dOrXKhsodSU85nG2GGpNVJRgq9BrXyJx8VklHFxqtVC9HZ0BZWOFhLEt/rnO+J6v63Wi
 D8zg==
X-Gm-Message-State: AB4q+uE6KOZp3cwD0R0dPUvqWU7D/d5kIGUf+H/S8bkmxYxXvtTKQPVs
 MimmyGtfCeM89xLKrTOEQfiuF9toqgHMVlGM7TPboVM8H3gLB2eBThxe
X-Gm-Gg: AZFdTZeHY7BVO10cZ8NZYE15OxKKRzD/+smah1xYnORO3xqWd29YgU9pTC4kUfSDroQ
 y0XJkRSguC8+9loTmor74PAnxgC32edBI9mg5SXIKoHGHZhjS3ZV5yFdS6gjCqVLAC3rzsbHxjn
 WuJVcHV6aDicuDxj+iV/EkGoUlA/NnLjGEY7R5niogqmi1jGSSOEE4zr6jrNxVCTWcLPMX+xSCL
 fSrwQo2ccJ6N+8nj04Ry2EZm3hROCT1wnJLgTUD2z3p/qkjUFgKbrpUN3xXd32GvkWkPFLjVRji
 jXxkqJaDmeePmZR4/nSqI/yJbprr9lrVQItRgcL0e6yFkzyUZriWQVc4gGUynMjvr3NmmmKOq0X
 pMu91C1tG16jStVgrogeJaB4gu1JO9h/tSvqkg54ZtNLf2ViPZdzklmtZ54b5zjCKhZo7Vh6WL/
 xSxxCDAZQxs31UVsYK7hMQmYpt2dh81Ivd38bYZZBlMxjGYtCAJ+A4XZs01OtcRr3P2/WWTaZos
 GGSabccqigxTIggGA95MBVBxM0XHR6ld0jIkJBZZouJTJvU9sqZ/XVPeF4c6DlxDyQzb7HyB2wZ
 H2cp0lnvtiE4wjZScTOXjKLeOQ0U8CSvZFdVqdSfeBsnycjsPzRgLuh/9dSNjf2Iabi4KmsWmgs
 D7EW2LAAsh2NqaF2DwtUbAmMEl6M2IEKEqym/NyeOLvAN7Loekp/HDJbtgi/3b/eOjWwyGxye8B
 5L+wqBT5Nujcz6cbrK+ksFQ7vUUVzRw+Ucu2miSSGNbZ6xf2cfo1riVYIMo7M=
X-Received: by 2002:a05:7300:3b0c:b0:36c:a44c:1763 with SMTP id
 5a478bee46e88-389fc98c33dmr2712365eec.32.1797142189265; 
 Sat, 12 Dec 2026 22:09:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6fesm17088374eec.7.2026.12.12.22.09.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 22:09:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH v3 1/2] drm/amdgpu: post the card after the S3 suspend abort
 reset on soc15
Date: Sat, 12 Dec 2026 22:09:43 -0800
Message-ID: <20261213060944.3251741-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060944.3251741-1-rosenp@gmail.com>
References: <20261213060944.3251741-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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

When an S3 suspend is aborted, or run as a pm_test, the GPU keeps its
power. amdgpu_device_resume() then finds the card posted and skips
amdgpu_device_asic_init(), and soc15_common_resume() resets the ASIC
afterwards. Nothing posts the card again after the reset, so the IP
blocks come up on an unposted card. Since the reset was enabled for
dGPUs, a Radeon VII (Vega 20, MODE1 reset) shows a white screen with
flickering lines on every output after

  echo devices > /sys/power/pm_test; echo mem > /sys/power/state

Post the card after a MODE1, BACO or PCI reset, as the GPU reset path
does after a full reset. A MODE2 reset keeps the post, original Raven
skips the reset and an SR-IOV VF never posts, so leave those alone.

The UVD rings still report "Fence fallback timer expired" on this path.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 37 +++++++++++++++++++++-
 3 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 1ef0d1ef8c18..9cf56877d924 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1210,6 +1210,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 void amdgpu_device_pci_config_reset(struct amdgpu_device *adev);
 int amdgpu_device_pci_reset(struct amdgpu_device *adev);
 bool amdgpu_device_need_post(struct amdgpu_device *adev);
+int amdgpu_device_asic_init(struct amdgpu_device *adev);
 bool amdgpu_device_seamless_boot_supported(struct amdgpu_device *adev);
 bool amdgpu_device_should_use_aspm(struct amdgpu_device *adev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index b12da3d50be9..e208346efada 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -966,7 +966,7 @@ static uint32_t amdgpu_device_get_vbios_flags(struct amdgpu_device *adev)
  *
  * Does any asic specific work and then calls atom asic init.
  */
-static int amdgpu_device_asic_init(struct amdgpu_device *adev)
+int amdgpu_device_asic_init(struct amdgpu_device *adev)
 {
 	uint32_t flags;
 	bool optional;
diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index b2024d05aa5f..ddd0e9b424f1 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1313,13 +1313,48 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 	return soc15_common_hw_fini(ip_block);
 }
 
+/*
+ * Whether the reset on an aborted suspend undoes the vbios post. A MODE2
+ * reset keeps it, original Raven skips the reset and a VF never posts.
+ */
+static bool soc15_reset_needs_post(struct amdgpu_device *adev)
+{
+	if (amdgpu_sriov_vf(adev) || (adev->apu_flags & AMD_APU_IS_RAVEN))
+		return false;
+
+	switch (soc15_asic_reset_method(adev)) {
+	case AMD_RESET_METHOD_MODE1:
+	case AMD_RESET_METHOD_BACO:
+	case AMD_RESET_METHOD_PCI:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	bool need_post;
+	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
-		soc15_asic_reset(adev);
+		need_post = soc15_reset_needs_post(adev);
+		r = soc15_asic_reset(adev);
+		if (r) {
+			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
+		} else if (need_post) {
+			/*
+			 * amdgpu_device_resume() decided whether to post the
+			 * card before this reset, and the card had kept power,
+			 * so it did not. A full reset undoes the vbios init:
+			 * post again, as the GPU reset path does after one.
+			 */
+			r = amdgpu_device_asic_init(adev);
+			if (r)
+				dev_err(adev->dev, "asic init failed (%d)\n", r);
+		}
 	}
 	return soc15_common_hw_init(ip_block);
 }
-- 
2.56.1

