Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE6F606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 00:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMN1aObS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 571E810E4EE;
	Sun, 13 Dec 2026 00:34:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92FBC10E4EE;
 Sun, 13 Dec 2026 00:34:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 660AD6022E;
 Sun, 13 Dec 2026 00:34:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797122052;
 b=VlK1axzV1Jm2nONdfeIbagZQ8VOylHHoeLqFMbv5XgP7seTpyhGQLt4Nga2+XnRxZihl
 HgBT+LMWir9t63+Iv5AZBWZ5MLs4WTBCOvWHmXW5rEzpE9R/8L/5L/aXbBocw+Ljjm2qw
 2J+DaWBcvFgUY1pZn19RNMwIaAd+KIli4TvBUza20VIo9rANePOOJKpefk7v8ZY0+CDRr
 r6r7ZCgb7rNV64Zcs9ugjx2AcejjGHrJVhSPBNq5PMfmDa+GCOlOJ0O0u2QeiHFT8dz4n
 n/mNZeXL2zVTCR6eyE62LUaftAa8aDTE+VQ5EXtt+/xmDOPwfutmJAfAQXQ1wRD77wA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797122052;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=onEaNn6LdlbsWEE5Wr6sCOr+jvgBhUlDbRHB00vXjtw=;
 b=ii8JiB4yWvq8MIvH56nfStdcecKX+Cpd6VEDIcfrEwq/cazye4VyHlFNqiBNRnQEemeQ
 ffo1ozYmqLQalG4lQ0LMtLq/nhjF1BG36oCM3M2pQIsPzKfZH5uq8PSDP5fbpypxyyN44
 aBa3GPPp75Qs8M1t5y9P5d/ZV8cgmvYluWZ+LbTIL22BJuDyieFFxiyQUPL0qL7NKhZNx
 U5HIvxEKXGdxSPSvYDqi+wyMK1pVv5+4nym04XB6eEQYM0LMS8tkrxz2O3xEv8uZKBzHm
 OYfGdNs2UBbIVz/i3gt+BSzvXqMgbQ1XGsABkATsGm7p7GJ1WQusM2K8JPJUk4gtSEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7D2DF1F00936;
 Sun, 13 Dec 2026 00:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797122052;
 bh=onEaNn6LdlbsWEE5Wr6sCOr+jvgBhUlDbRHB00vXjtw=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=AMN1aObSFv78ItQ30oma1lrUNVk+5EC3Qb7gF63uZQLDYatdusyjOyW3vRyamB2bp
 vlrOE91VlEC9Ftpo94ra0WbZR5XrCNwHgOO1L/6rUi/wdfSN3Zuq38A5Y+YrkGir4s
 I5BJdoQy3OFKSwE49hfX4LM2q9X5kvN5P1dN1lVAuyRF4BbaY+Z5mv7vQ1uO7usa3w
 QsMZYCAzvZtKaZ0BdI5RIHzSr6tL/3aTLxfrUO0Ayii8U3Y9hAfvPehpRGiHDUTGNg
 7RUYVoybpFQvvxRoIa57YIbL3mn8tM6rL8hAQ+R0fjUgLPlKyHofzXwlrbmv/wt5ZD
 qGMPXkxs57V3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D1B0153136;
 Sun, 13 Dec 2026 00:34:10 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Sat, 12 Dec 2026 19:34:03 -0500
Subject: [PATCH] drm/amd/display: fix XRGB16161616F scanout on DCE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dce-argb16161616f-v1-1-f52667a5f09c@etsu.edu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRQROuIhbVDsYCaRFJ07sr8
 lbf4v0BPDkmD20WwNHFnrc1QeYZmFmvEwm2yYAFKokShTUktJsGqf6NQpWNNnWDVUka0m93NPL
 9Nbv+tz+HhczxhiDGB55AlcN1AAAA
X-Change-ID: 20261212-dce-argb16161616f-639ac59243ea
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797122050; l=5244;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=bV8RF6+eW+tTrbKCgne0xckPMd7xvKCk/zH+H059zFA=;
 b=yfG6kltVhAS26PHXbMWN3XTMtlsZaKuKD6erGn8PJBErXsNo+h6SdN5Z2oBkS/eWl/QbPuBfx
 9CxiDaPyGCOBn7AxHoGHHrB0e2dFJi6QYM0NQyX/siJGHVEvo1UzOfb
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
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
Reply-To: hornejd@etsu.edu
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

DRM_FORMAT_XRGB16161616F and DRM_FORMAT_ARGB16161616F map to
SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F, which the DCE code handles only
in part:

- dce110_prescale_params() has no case for it, so the prescale scale
  stays 0 while prescale is enabled, and every channel is multiplied by
  0. On Carrizo (DCE 11.0) the screen stays black and the per-channel
  CRTC CRCs are 0.
- program_grph_pixel_format() selects float prescale and signed channels
  only for ABGR16161616F, so ARGB16161616F is prescaled as unsigned
  fixed point.
- populate_initial_data() counts 4 bytes per pixel for it instead of 8,
  so the bandwidth calculation of DCE 11 and 12 assumes half the memory
  traffic of the plane.

Handle ARGB16161616F as ABGR16161616F in all three places. The two
formats differ only in channel order, which program_grph_pixel_format()
sets through the crossbar.

DC advertises the fp16 formats on every DCE version except DCE 6.

Fixes: 4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)")
Fixes: 492548dcb045 ("drm/amd/display: Support FP16 pixel format")
Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
Sashiko pointed out the missing prescale case [2] in its review of the
DCE 11.0 64 bpp series [1]; the other two places came up while checking
where DC handles ABGR16161616F but not ARGB16161616F.

I could only test on Carrizo (DCE 11.0), where fp16 does not scan out
correctly for any channel order, so the series in [1] stops advertising
it there. On an A10-8700P (ASUS X555DA) with an eDP panel, on v7.4-rc3
with only this patch applied, XRGB16161616F and ARGB16161616F now show
the same kind of wrong colors as XBGR16161616F instead of a black
screen (their per-channel CRTC CRCs go from 0 to the R and B values of
XBGR16161616F), on display pipes 0 and 1, and XBGR16161616F and
XRGB8888 give the same CRCs as before. The run had KASAN and lockdep
enabled and showed no reports.

fp16 scanout is reported to work on DCE 8 and DCE 11.2 (4b6b7437b19d,
fa63ed81705a). I have no DCE 8, 10, 11.2 or 12 hardware, so a test of
XRGB16161616F on one of them would be welcome.

I used an AI coding assistant (Claude Code) for this patch. It wrote
the code, the commit message and a draft of these notes, and wrote and
ran the test scripts on my hardware. I reviewed the patch and the test
results, and I am responsible for it.

[1] https://lore.kernel.org/amd-gfx/20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu/
[2] https://lore.kernel.org/amd-gfx/sashiko-outbox-265804@kernel.org/
---
 drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c         | 2 ++
 drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c        | 2 +-
 drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c | 1 +
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c b/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c
index 1ff1a6c23c65..0ae2a471eb5c 100644
--- a/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c
+++ b/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c
@@ -2863,6 +2863,7 @@ static void populate_initial_data(
 			break;
 		case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
 		case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
+		case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
 		case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
 			data->bytes_per_pixel[num_displays + 4] = 8;
 			break;
@@ -2968,6 +2969,7 @@ static void populate_initial_data(
 				break;
 			case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
 			case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
+			case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
 			case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
 				data->bytes_per_pixel[num_displays + 4] = 8;
 				break;
diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
index 4f1b8b2750d9..290ffc8f0d37 100644
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
@@ -618,11 +618,11 @@ static void program_grph_pixel_format(
 		grph_depth = 2;
 		grph_format = 1;
 		break;
+	case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
 	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
 		sign = 1;
 		floating = 1;
 		fallthrough;
-	case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F: /* shouldn't this get float too? */
 	case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
 	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
 		grph_depth = 3;
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
index 3db6a408129d..9d88aad44f81 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
@@ -280,6 +280,7 @@ static void dce110_prescale_params(struct ipp_prescale_params *prescale_params,
 		break;
 	case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
 	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
+	case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
 	case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
 		prescale_params->scale = 0x2000;
 		break;

---
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
change-id: 20261212-dce-argb16161616f-639ac59243ea


