Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA632606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 11:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TuTzyakJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 658DC10E0B7;
	Wed, 16 Dec 2026 11:27:06 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73B8210E2F5
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 11:26:59 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so1455122f8f.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 03:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420417; x=1798025217; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/Aqxaqtv7ZB5fuIhfi3lZQzxtHxWytGIDuYP6Y6ac0c=;
 b=TuTzyakJaGh/0eJxTtY7FdAn24LzwAcUj3R9qvmh3u4JN8jYCwwWa8G7jZxS8QCKOy
 QZn6tx8lhZCXpMeA0BKnASqR/H3ctmHn5ieJaxMnGbKK5WTfW+PBzKs0xwB7cWj+q4qv
 iDP/RmX+qeUSnKy5xmx3R/4RS+NVKmnZxY8N7oLvXit6ix04s1IpRQY02mQZ2T5a1Yct
 leYs4udeWqQdD/b6wVDsm6V+RVADJuQyJZUDu7Ns9UxeT5Wr2bfflCXZzPln66Y4TzPL
 5sBp+fBNeS0wB6Y4d/KQh8FwuHfJsfECTmISS/HUkrJYdaMeoI4QYv9c7nYF7ofP1+ac
 ZkZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420417; x=1798025217;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/Aqxaqtv7ZB5fuIhfi3lZQzxtHxWytGIDuYP6Y6ac0c=;
 b=XRrxtx2DjrFQA+BHKoq8zqVY0R5xnrlDyXi892Ea969lJmoa/5SO9RcHO+4OHMLgK0
 cAahC3YbHu5Txgp10DHFGQxNsrHXiONuubYYAyX9ObDN0HwEvLzDNKUj/9a7c//5Zn/X
 MzVJUTzTPPLm6yX+gZ00HzhVi9GDJgK6CaWb/Rt9KH8CcD0fTWh8gUST9EtC+oArINV4
 6pDLu7rfZ17vJd4KkEPP7I+mxzteBwBrQrCiVCb/Jq+hEiST1J/nyBEocKtjzK7K21k4
 F9q68Pn/YEFv0RVSfo6hqbC9BLjfH2iNQCVjZLGs0Mf+ki3LQ8Qs4OwDd3TZ0bxub1C9
 Jr1g==
X-Gm-Message-State: AB4q+uFXXMAmFW9Bkg4jEcflaA7R0afZ8uCmsPV11/+fNwUn2Twf9swj
 xoMkpiDph8cNzEHAjPY2ts+L/SC43All8lPY1M+cppXdH3l2dpqwx4a39YWt+A==
X-Gm-Gg: AZFdTZdgoCqjntCzJ4LZjhQ0mZJ6vK2SXLjzsOrseVIWjrnYYYwX/pIjygTmy7XeIGt
 iu6U4RWc7BBpApt+q2VZ5Ql9o3oBv7yH10/j02WQPdXjY0EQjp6bxLUssHpf42LfBsh4cORjGRd
 ZMMnJuAU2T9sM0xiM6Jglr4r3gSZCwfZ9oK3WjLg1UAH4VFH2tZuuCrUp1AzoIwGQr5XQFt6Sy+
 RWIASS8F7xWHgfztW8Eo/Dae/tmZfqLPjk64xkbE+RdueTEDB/2+nc55yTdfqV6o+g2Pal8iEzE
 Fd0Z7uG8nXhm9J6EMv6g2Kr9yalD3FN7qAVrjAlfCzNthCS3/a5fJVu79VEr+yYPIrtTHDPSLYR
 491AEFFRESsF6IjAZIzL+3/oNtmJ80KDdvpNYbZvdMEzLZJK3VKgUDQdC1N7uCetUcylmbT7NvX
 BGuN8hAa5CSN5LT/b5TX1JDTOyjeLwcqMyayfl6nSgNqOQsv/trSJPY7pr7Fv2d5KwC1H1qDcQB
 EQtJvonsu/UVNVV+EGMG6XBkLgC3GLLur+jS2NKR3+lU4Ubk8O9faZ0LK+Hk+Xk15RuXEp0rs4p
 bWgDFT0NMQ+f9WH0u0yPu0Vedsg16sGxTFeNlcp+
X-Received: by 2002:a05:6000:2012:b0:4b5:fdc3:33ca with SMTP id
 ffacd0b85a97d-4ea5c32773cmr3950969f8f.32.1797420416859; 
 Wed, 16 Dec 2026 03:26:56 -0800 (PST)
Received: from term011.lan (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f2722sm4776874f8f.50.2026.12.16.03.26.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:26:56 -0800 (PST)
From: =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
Subject: [PATCH] drm/amd/display: Disable unsupported signal scrambling on DCE
 8.3
Date: Wed, 16 Dec 2026 12:26:52 +0100
Message-ID: <20261216112652.636430-1-zboszor@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When connected to a TV with this capability:

  Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
    ...
    Supports scrambling for <= 340 Mcsc
    ...

DC only took the TV's capabilities for programming
LTE_340MCSC_SCRAMBLE = 1.

However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
NANO AQ01), such TV cannot show a stable picture, even when
using a low-ish resolution.

In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
low after ~7.5 seconds, then pulling it up after ~1.3 seconds,
resulting in the AMDGPU driver to tear down and re-program the
HDMI signal, which in turn resulted in constant loss of signal,
with the TV finally announcing "no signal".

On the other hand, with kernel 7.3.x and using amdgpu.dc=0,
the picture was stable at the TV's highest resolution, in this
case, 4096x2160.

The same TV in another mode (depending on its "Input Signal Plus"
setting being on or off) does not announce the vendor-specific
data block, and the highest resolution in this case is 3840x2160.
Both DC and and amdgpu.dc=0 generated stable picture when this
setting was off.

Apparently, DCE 8.3 cannot scramble low-rate HDMI data.
dc=0 never programmed LTE_340MCSC_SCRAMBLE = 1.

Add a capability flag (bool no_scrambling) in struct resource_caps,
and consider it when initializing low-rate scrambling for a stream.

Set the flag for DCE 8.3.

Other old DCE generations may also need the same flag, but I only
have access to this AMD Kabini based system.

Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
Co-authored-by: Copilot
Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c   | 4 +++-
 drivers/gpu/drm/amd/display/dc/inc/resource.h                 | 1 +
 .../gpu/drm/amd/display/dc/resource/dce80/dce80_resource.c    | 1 +
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 362a3c6ce7e3..2f0f8fd0bf59 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -31,6 +31,7 @@
 #include "dc/dc_state.h"
 #include "dc/dc_stream.h"
 #include "dc/inc/core_types.h"
+#include "dc/inc/resource.h"
 #include "link_enc_cfg.h"
 #include "link/protocols/link_dpcd.h"
 #include "link_service_types.h"
@@ -1617,7 +1618,8 @@ create_stream_for_sink(struct drm_connector *connector,
 	stream->dm_stream_context = aconnector;
 
 	stream->timing.flags.LTE_340MCSC_SCRAMBLE =
-		connector->display_info.hdmi.scdc.scrambling.low_rates;
+		connector->display_info.hdmi.scdc.scrambling.low_rates &&
+		!stream->ctx->dc->res_pool->res_cap->no_scrambling;
 
 	list_for_each_entry(connector_mode, &connector->modes, head) {
 		/* Search for preferred mode */
diff --git a/drivers/gpu/drm/amd/display/dc/inc/resource.h b/drivers/gpu/drm/amd/display/dc/inc/resource.h
index 5dc6173b3948..75917f027389 100644
--- a/drivers/gpu/drm/amd/display/dc/inc/resource.h
+++ b/drivers/gpu/drm/amd/display/dc/inc/resource.h
@@ -64,6 +64,7 @@ struct resource_caps {
 	int num_mpc;
 	int num_rmcm;
 	int num_aux;
+	bool no_scrambling;
 };
 
 struct resource_straps {
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dce80/dce80_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dce80/dce80_resource.c
index 2f4de697ec4b..98bce82f6979 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dce80/dce80_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dce80/dce80_resource.c
@@ -401,6 +401,7 @@ static const struct resource_caps res_cap_83 = {
 		.num_stream_encoder = 6,
 		.num_pll = 2,
 		.num_ddc = 2,
+		.no_scrambling = true,
 };
 
 static const struct dc_plane_cap plane_cap = {
-- 
2.56.1

