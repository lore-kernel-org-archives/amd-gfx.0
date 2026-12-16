Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43728606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmE/Ydan
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB09B10E90E;
	Wed, 16 Dec 2026 12:09:21 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95C1410E90E
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:09:15 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so9732415e9.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797422954; x=1798027754; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PQBI47e0zqYGGSBTVuTrlodFNxNll6Whj/vUIqWVhpI=;
 b=PmE/Ydan3calRISf5XQSLXnTCgk8K0buW3H/XulGV/S9QDby3uP6cEcHWLu6kFyA9e
 VBl2X9ItE8FcKAsRr5OXUrooJFTLoVolpEh5azjmGU6reEqlcKJtMD1aJ/2hp8rqgp64
 iMBti+xrRaPbAgV9U9E27A0d7nBzf5CvjsKZZ7RZZMuCJl6d6JW8yAfsD8LjkK6tOPLZ
 b0Stu2Jf1M9CfBZL1uKu465nUqss7CkG5ExB8SJAFUtnveQWe0s4HYjCnDbcbLSIbFE1
 Gd4pOm6N7U8tZRH+3/V0WAhX3fPJcez5BONb3ERDiGekVNC/ktGeoaybi5Ku7WanunGF
 bjIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797422954; x=1798027754;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PQBI47e0zqYGGSBTVuTrlodFNxNll6Whj/vUIqWVhpI=;
 b=hucvPtDgOvA4rcKWmvSO/XGafovzIXX+DhtEVp0fzFhLvhC6tCSsZu5fuqZYw/9EY5
 /ujqk+CMeg8hamksxiJTA0V7Vx4ei2/UDTaGyi2NbXu3Q5FE7tSxn8ILotxBTXnylDkD
 lzAA2pxWt8hBdXAZnNYFDaJ29CLNF02vp4TDCvNpCvhzaco4wt/Y6n7FL517RJDeEdgj
 5Ubolijd/e2ZZy73/1dh73pQQKY+QbpLYvXuXtKjWoqtM+l8RD6CkZewSiXQC8jW/xxQ
 TztJvbtYi8KflV+NDek+zCBfIIJrUMCWkKsqeoaj07+vPbkf6qkDGRZwJF2NnJ83+4Yw
 Cpow==
X-Gm-Message-State: AB4q+uHKmi6ehCJLvnCLFy/PaMqbCP4nZ85vDq4SYrwqg9jtX46EVnj9
 j3lBeVrW7Uf6qEojIOScvyDMCx/VtoZzet9wZmyjvVQc20xjVt4jycq4kDhjnw==
X-Gm-Gg: AZFdTZdca9KEamjOFFmxXiw81zzgMWa5b9nu1w//5EMhMjuVsZMQXJ5Gp/UkiOlunJL
 6MYP7JkxE6JR+uwk+WrGPu/Xd84Isyn9TrFhk/YKXMrMOEVUBz2HGgKkNkP3FwKhW6Qz0n0OHwe
 A2rJBQqrpNAI/kWPhTdr6sjTuxWz+V93KVPk/FsPne3zTqbWhCh5indmI+k4IWvQXdlY1lJpDRD
 VDaf8Bg06MDUGqYhhjKmfSMQDrCkX/ldyKaojue2BoDHqQ97fqTM26+z/Vm/UsX2sN8cBtr8QKV
 DmjwuRua0+HIzdlB3QrnIJ7LNttnVcI4loFJi76EP/xuoD/fJXkaZ/Yech1F6UaAt0lXPMuOK+C
 O291YSOb9egau+JO86BVCzp53b8Ya3r3VuwHYHzlaYcmbYN8uza+snno+YTPpuBUPrn5OoNMB7Q
 BDaQREIXEeCBeo5FC1sARBet3sM76pmUe/ibAe5l/hmNEi1e24YiZlfmbVj1M86U6gZs5A8q5ii
 1XP5DCyJavhlEv+ZntdYUjUrRtw1qhBkpGC7HfEIY3oGK9s3v5nvD1WEFa0BJ91zjsFX6fkSs9C
 um+ZXdvTXDUkie87bUqLPOxd8a/4ksPvCZb/OxRx05CKk+QBeuZqx9/Sq2O7ng==
X-Received: by 2002:a05:600c:3b83:b0:4bd:8fea:5795 with SMTP id
 5b1f17b1804b1-4bd92cb3470mr44920045e9.4.1797422953830; 
 Wed, 16 Dec 2026 04:09:13 -0800 (PST)
Received: from term011.lan (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e60bsm5204162f8f.11.2026.12.16.04.09.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:09:13 -0800 (PST)
From: =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
Subject: [PATCH] drm/amd/display: Disable unsupported signal scrambling on old
 DCE versions (v2)
Date: Wed, 16 Dec 2026 13:09:05 +0100
Message-ID: <20261216120905.751095-1-zboszor@gmail.com>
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
low after ~7.5 seconds, then pulled it up after ~1.3 seconds,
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
"Input Signal Plus" setting was off.

As pointed out by Timur Kristóf, a TODO comment in dce_stream_encoder.c
says that LTE_340MCSC_SCRAMBLE is a new feature for DCE 11+ but
it was programmed unconditionally for every DCE generation.
On the other hand, dc=0 never programmed it.

Change LTE_340MCSC_SCRAMBLE programming to do it only for
DCE 11.0 or newer.

v1: Narrowed down testing on DCE 8.3.
v2: Cover DCE 6/8/10.

Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
Assisted-by: LLM
Fixes: 4562236b3b ("drm/amd/dc: Add dc display driver (v2)")
Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 362a3c6ce7e3..2d4c2c0c98ba 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -1617,7 +1617,8 @@ create_stream_for_sink(struct drm_connector *connector,
 	stream->dm_stream_context = aconnector;
 
 	stream->timing.flags.LTE_340MCSC_SCRAMBLE =
-		connector->display_info.hdmi.scdc.scrambling.low_rates;
+		connector->display_info.hdmi.scdc.scrambling.low_rates &&
+		sink->ctx->dce_version >= DCE_VERSION_11_0;
 
 	list_for_each_entry(connector_mode, &connector->modes, head) {
 		/* Search for preferred mode */
-- 
2.56.1

