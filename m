Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E687606A68E
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 14:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYCe8VpM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF0CA10E3CC;
	Wed, 30 Dec 2026 14:48:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44C0A10E26B;
 Wed, 30 Dec 2026 14:48:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E06CB41794;
 Wed, 30 Dec 2026 14:48:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798642084;
 b=L3dL0nJ4yI03tORAaex3mNUM/QF/qxeFMy6v8Uo8nvC3TvzwvZJbjfCmSXaAuGKHfYTf
 XBUuJ5wjPXrTgmD+yecYqXl2epuqLGr9TtMpkbRfybvBlGe/sjBVeCZj8IL56uXgWpzq7
 T3c5CYjPTSSdQ8z7/2SdWGeTfvsaGa4HRjTnXtodnQwd0vFbNestt46cznAgV3YduTSlZ
 M/sAQY1YJHplyswuMc6fHQpjOk5A+4jO09V6aVGD4luwfEut2Hrnd/0ZESlamG8JmsBU5
 RbUxIWX7x/ThONuF9PUL38OTHfX4X5AzSNRi1S1Ja3zdApNL+kfIjyIAU5ibulxME0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798642084;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=F0AXXoJSMjt8zEUrR6c7r7WNDHrXC18fFbjbIxhwPzs=;
 b=sX/9mnTFkukQr/uaU7MUfCLujeEBZ/cTwyHS7fCKuQV6CZQC/2d6a7Z0LidpBGRdvgY7
 dm+1JOeQdMChiRFzouf5Zv3GjxfZi1y9AILYP+/wsvpX5dSVIk8vcaYMMzY1o+os8Cn1f
 BPutEChXtbjE+rcwk37kHVTm6WIXeE2DYA4hNZImDPC7aR1w+hZowTUjBPRbDRXQh3hf9
 zug+NmdxXvJsi5acKt6tFzo7ovVbMfGpjtnO/WboyhEBvutPT7IypW5DUgG/dVljIQD/X
 0ljs7E6kVE6O81Yx652fK9r3a1si//6bdwEngZjjX+Ywnsvc/N1eNiCaYgwc4VJJ9hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3D3AB1F000DD;
 Wed, 30 Dec 2026 14:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798642084;
 bh=F0AXXoJSMjt8zEUrR6c7r7WNDHrXC18fFbjbIxhwPzs=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=HYCe8VpMul/Y5AZZtJ5XfDnFgSTfs7gB0HNSyjAOKr0wGYStp38cM2q3fylpkLfON
 OtRDSRdgRFeJ/hjbkxdG77EoSYyuArC5480BNKR7nhAmWA9J47zSZDXYFbRv79XE3T
 u2k4Yj/7KyEZNHKetcBSUcWi0D9yJ8UNbS1wYIaR05op1vDLjCLi2cCbpyjlrHdOql
 z6qKpT2EqF/7L0sJTxRjjYFirWqJTorVTphqAniURB6AcVqfzveO4J8jCqW+Eug3oZ
 GesEF+8c5Y/wkbTOVL+u495mckQzxZhfGqkL4STYr5LDVEjakIIRzhxbsZegtqSSJb
 bYLo6v9T2StHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BE56358B64;
 Wed, 30 Dec 2026 14:48:03 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:48:03 +0200
Subject: [PATCH v2] drm/radeon: fix UVD decode target min size calculation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-p-11-v2-1-829fa9ae5f68@akamai.com>
X-B4-Tracking: v=1; b=H4sIAKIZNWsC/zWNQQ6CMBBFr0JmbQ0zAQRX3sOwKO0go4GSFomGc
 HcpxOVL3n9/gcBeOMA1WcDzLEHcsAGdEjCdHh6sxG4MlFKBRKUaFaIqbNakJZlWYw6bOnpu5bN
 n7vXB4d082UxxG41OwuT8d/+ZMXr/ZHUkZ1SoMm4rtKa8UJPf9Ev3Ws7G9VCv6/oDILEn7qsAA
 AA=
X-Change-ID: 20261228-p-11-6d4b082cfa15
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798642083; l=3571;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=CCKi/81LkKSAjlz48IkZSutQdzJa59ehBCiwry3kVR4=;
 b=Xdt+zZaO70u4wWM8Xo8RLCT6fycGSuX265RFbyaAH3QpBBhhFopYdsQAWg8Z04za3c4EUnGKg
 2DgdrdPIUwgCOFBgburrCqnNLv5Yxp7mjZpr3A1Bztd8yMlelItcyPR
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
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
Reply-To: smorag@akamai.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shahak Morag <smorag@akamai.com>

radeon_uvd_cs_msg_decode() computes the minimum size of the decode
target as width * height * 3 / 2, but the decoder writes the target with
the pitch from the message, which only has to be at least the width. A
pitch larger than the width therefore passes the check with a buffer
that is too small for what the decoder writes. Width and height are
also not bounded, so the size calculations can overflow 32 bits.

Commit b41c8cb12e20 ("drm/amdgpu: Fix UVD decode image min size
calculation") and commit 05e1387d151f ("drm/amdgpu: Reject UVD message
with dimensions above 4096") fixed this in amdgpu_uvd_cs_msg_decode(),
but not in the radeon copy of the function.

Port both fixes: reject a width or height above 4096 and a pitch above
4096, and compute the minimum decode target size from the pitch.

Also reject a width or height below 16, like amdgpu, but not for VC-1:
for simple and main profile streams Mesa sends the size in macroblocks,
so a 320x240 clip arrives as 20x15.

Found with an AI-assisted code review (Claude Code), not reproduced.
The fix and this message were written with AI assistance.
Compile-tested only; not tested on UVD hardware.

Fixes: f2ba57b5eab8 ("drm/radeon: UVD bringup v8")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
The VC-1 case is from ruvd_end_frame() in Mesa (radeon_uvd.c). The
minimum sizes for simple and main profile are still calculated from the
macroblock counts and stay too small, as before and as in amdgpu. This
patch does not change that.

Changes in v2:
- reject a width or height below 16, except for VC-1 (Sashiko)
- keep rounding the minimum target size up to 1024 bytes (Sashiko)
- Link to v1: https://patch.msgid.link/20261229-p-11-v1-1-4ef91dc872b5@akamai.com
---
 drivers/gpu/drm/radeon/radeon_uvd.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_uvd.c b/drivers/gpu/drm/radeon/radeon_uvd.c
index ded5747a58d1..c42df559354a 100644
--- a/drivers/gpu/drm/radeon/radeon_uvd.c
+++ b/drivers/gpu/drm/radeon/radeon_uvd.c
@@ -365,6 +365,17 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, unsigned buf_sizes[])
 
 	unsigned image_size, tmp, min_dpb_size;
 
+	/* VC-1 simple and main profile streams give the size in macroblocks */
+	unsigned int min_dim = stream_type == 1 ? 1 : 16;
+
+	/* Reject invalid dimensions */
+	if (width < min_dim || height < min_dim ||
+	    width > 4096 || height > 4096) {
+		DRM_ERROR("Invalid UVD decoding dimensions (%ux%u)!\n",
+			  width, height);
+		return -EINVAL;
+	}
+
 	image_size = width * height;
 	image_size += image_size / 2;
 	image_size = ALIGN(image_size, 1024);
@@ -424,7 +435,7 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, unsigned buf_sizes[])
 		return -EINVAL;
 	}
 
-	if (width > pitch) {
+	if (width > pitch || pitch > 4096) {
 		DRM_ERROR("Invalid UVD decoding target pitch!\n");
 		return -EINVAL;
 	}
@@ -436,7 +447,8 @@ static int radeon_uvd_cs_msg_decode(uint32_t *msg, unsigned buf_sizes[])
 	}
 
 	buf_sizes[0x1] = dpb_size;
-	buf_sizes[0x2] = image_size;
+	/* the decoder writes the target with the pitch, not the width */
+	buf_sizes[0x2] = ALIGN((pitch * height) * 3 / 2, 1024);
 	return 0;
 }
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-11-6d4b082cfa15

Best regards,
--  
Shahak Morag <smorag@akamai.com>


