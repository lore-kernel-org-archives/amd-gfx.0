Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA3B606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCHJ5DV5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78919112823;
	Wed, 16 Dec 2026 12:23:43 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F342A112827
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:23:37 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so6501735e9.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 04:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797423816; x=1798028616; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZkAHMGO3oXd6plx5In0pFSbSUtJH7Xc34ze8x+YQtBs=;
 b=TCHJ5DV5QnbBsZWsVOIcjnrP4CMjEX1ZWJTgqaUWbqNfjXQ9KTBRMcZkJciZmnVQtE
 XOp/gUVVVvO6F2jUeoewPmyWRI4TDcOF6bKF0FagUp4YtSbmD3zXDHODG90FCai+SNmq
 f/L3QAhEu81cMM/0JbKZnxYSxlK+O8OsXaOWMAbhf1pqV73t46JTxGkbXdPPV9n2f4HY
 4rJIHL96ys/YnxsBqTbt4nJ++6PT42FF9wLEFfokKOD1WGfAyOjhVbjcNFy7EvbUFeeN
 4N5mg/pgUiSVAEZXgMVD3i3eutFSBfqVo76E2rVHkQ9g8HjREHDy+sxbwCVyPKYQW0Ar
 67GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797423816; x=1798028616;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZkAHMGO3oXd6plx5In0pFSbSUtJH7Xc34ze8x+YQtBs=;
 b=vumT8lRZkrxWLJdBxOgOrZTYIcmhQsVPQk6yROLebp511Z3VTDSE3reS6uBgQSg60y
 xotN/ZRWxXKQIw6r+m01QRYDHuPumrtG9NL2WIDCC9T80vAYt3pBvAjPADekTMeu2otk
 98ad/pGkjF69Tgpk9zmpKOz26E2HobDPAsJeFDYCJS7GmQcVwt7kKahUFNhjf9KU6BzD
 SvEBbxoIfOTxtWDLNW/8Ubugp0bwqzcZr7+JCrY7MAStxKvGb9dZJCJTk2zB8eJY8aLw
 gBD0yMg+xdtr78yRpKS1A4cNCP5AJkM3KB3ZqnuFB8BJQwUgPL9o37S2q7MI0wKk18qQ
 LHKA==
X-Gm-Message-State: AB4q+uFANm6+AB52Utug/lAIzS0YZ9TycTFSmiIW2BwQ/1S0SGIfYiT8
 Pg8Gkd1IbVaGKjes+OaGlKc9T8oJNqQpfThVdf2Ibh8DyxeiPXM9i15VIDi9NA==
X-Gm-Gg: AZFdTZcSB1b6zxYKAICvUgMGfy8RC7xoYyDDwjryq+rbDkHoExWNIw95LVsQPOcxxTK
 O9lIVpJMgT/2/U4Vhi85jlIVTDKpvB6UFq/SEmdzYE4bhi67JZb2Z7XzCQHlLIkYhX/IZnogOG2
 4MVTw4W4Z9G9KsivO2AiGpB0Ly2F1W5JR26hi01WOk40HjpNzaXu5njh2mcidnLTrnEKsniSCLp
 yEb/byeujuKRr7V99iQYuF3/1lQbQo52KkWOGZmq7ava/EM+APIfrPTgASorsCHRLohA+8YbwE3
 p0mJ4N6LMHreuV3YBK7NWKrF/UWOtEke8fcw3/+jZ0UyPrJNki0uACwiuOf0CDq5rj8p8HgEXIX
 A0/vHXPPzYHImMm2xCQNguJr3+C9TfNdNhIX+4gA6WWpTKeKc27MMCEbf7BtQuDps8Goizi4dsu
 uoj2Y9aEfFiciZd2CPrZdPkRaaDlgWW5OssWQOUXc1nhtoDQ889z6dh50JCtBEKEcjF41FatmNu
 r6cKZ2d4vW61yf3CSIwe8fSvWH7FvuxPyzwiAmhEPBELXlQdOFCpMlek3zeIiwXFNtE4fvtOlOA
 Wh+9ax58lU4i8o+ZznF/3NQ68YQUMm67HIkl6GVv
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id
 5b1f17b1804b1-4bd92e5213fmr49497805e9.34.1797423816345; 
 Wed, 16 Dec 2026 04:23:36 -0800 (PST)
Received: from term011.lan (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm139282255e9.14.2026.12.16.04.23.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:23:35 -0800 (PST)
From: =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Zolt=C3=A1n=20B=C3=B6sz=C3=B6rm=C3=A9nyi?= <zboszor@gmail.com>
Subject: [PATCH] drm/amd/display: Disable unsupported signal scrambling on old
 DCE versions (v3)
Date: Wed, 16 Dec 2026 13:23:32 +0100
Message-ID: <20261216122332.860712-1-zboszor@gmail.com>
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
v3: Use the Fixes: commit suggested by sashiko

Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
Assisted-by: LLM
Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream LTE_340MCSC_SCRAMBLE value")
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

