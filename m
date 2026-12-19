Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE684606A32F
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 17:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=napSULW5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5FDE10F363;
	Sat, 19 Dec 2026 17:56:14 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A0BA10F363
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 17:56:08 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c56ac34384bso423467066b.0
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 09:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797702967; x=1798307767; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=napSULW5+9eZcah3FbTP2HPUN00yil7yslX6FZr/5XCQQbgr2M36uW0BVcP0QDclaJ
 zT7dy1rfMTOzA+MdQYpJJVYuo8D55dBlzps2c+98KgqVKWlWny/lBCTJgqyc9JnXBqHe
 gVp2C95q0OpWv3JYKLq5vwgeGYgZK9+ujft77YirXM2Ts05TagiAgpiOgOK8HOSyyUF7
 1lcm8UHOTuoBw57pzLR2yNOBo9V8KXU0c0eznArHuVu1f4739tuv5CWrq0FylICbFmyv
 L7uGzBrtLJ4DLSp/Xsh5eIMUCm07tDz+oig/TFINJQFNL0c0U8cHMptVdufvM3oG2vLY
 aVLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797702967; x=1798307767;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=xEOS4Bre/5Gl5QuGsNc9dYqca+7XW36Wy1WdCpGbNra4Sce+h3Nn0VkGj3ML7JOCMZ
 U8SeLe3wrGjNE3lsZgehe6jNUxbZCncu7Ko41xejpotOnWCo5ACsyF+go6Gjk04kqWA6
 zLS/14T9wBPqpZFX2ausqP5yL4c5RAIvjimztHlbRNuTC6pLZYL8kzFmndM/yrf3KuIK
 LF0l5uLB1mJW+GZZYbvYEvYayOgsSphgVKOHHW/dxKvtZwrj6KVlBgzZDDSvEy2/Bcdn
 TYQVYMWF0rrtvqbCh/H1EEFW/ZlvITYI7qvAAjtj12GE4l/l0OnyRu2dJIe9u44L7LcF
 22ZQ==
X-Gm-Message-State: AB4q+uHoJbt++v1xlkhjRIlVcU5EENEvSqZW+1tDDIjmMG8N9Up3I7N9
 RSzWAOYdt/IdQrE6BAONjMUbco8F3+6TpsfsM8BI3uCFFRvmF0+MULQO1oamCS3UOY8=
X-Gm-Gg: AZFdTZdMyfG8sGeygv/AQBxWaAN6i6dSKdIf+GGOFksySwDKgQ868ZWCBU7EKTdwOjr
 GlPDbXrnjuLP7NsiJ0oizaKhpeHl1ETjeRF1mzIjkZnkns9aflS2CU24Bkz71KuQ31i4lvtSiOE
 jcBoIxo38A4MnmlTY4KdK6eEZjZ3TzAfcaKEuBy92qJbXfH8cDdplPigvJ/j4X5m819VJSz8pR8
 qmUhm6lQVa6FGBR8ntAlgeWF3Xr40ewO4dJc7iV1k0pb1KIUI7pCMmVFh5aeWeHmtDVq5pMlREE
 CJ++D0b2/Mpee9yA8SuodnBZQFz6bP3qDqX2c2dDPV+PBIgjGqgaqs4sghNj2I1sN2sGvG78x4d
 fp3fjR3ToWqFA+yaOb4dR4gqwALJOvuEN1hOvIrSa7elBXnuRec8vmJLx9pIWC191yyNHgkpvp0
 J8QMvVIZmWxdvMoqJU0kA9lihphhIkw+eRhqlHH6YHUO6pFqCUm7Eh/YffhvBwvUje62yds8a7+
 RaqmgZVoIGG/2nfnFneuAOR7kn7viJrYEKn3JGubsT9ImWam5a8c5O2i15um2VFM/ztABgNzszP
 yVLcHuqf4ilUdtryS2bhw7sKo48GmmlKy+/4fBZjACRKxPDDDBwO1vtUFV8uf3bUgKuEjesoJ0D
 QtBzNROs0xkS1b1sYRoHqdLh/Hus5ig==
X-Received: by 2002:a17:907:a289:b0:c56:40cf:dbf0 with SMTP id
 a640c23a62f3a-c599c20dddamr121833666b.7.1797702966929; 
 Sat, 19 Dec 2026 09:56:06 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a773964sm53490266b.85.2026.12.19.09.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 09:56:06 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Alex Hung <alex.hung@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v3 1/2] drm/amd/display: Apply requested TxFFE level right
 away in FRL training
Date: Sat, 19 Dec 2026 18:56:03 +0100
Message-ID: <20261219175604.404346-2-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
References: <20261219175604.404346-1-andrzej.piatyszek@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the sink requests the next TxFFE level (LTP request 0xE) in LTS:3,
hdmi_frl_perform_link_training() increments current_FFE, but the next
poll programs a non-zero level only if FLT_update is set again by then.
The driver has just cleared FLT_update, so the PHY mostly stays at
level 0 while the sink keeps asking and current_FFE keeps advancing.

A Samsung QE65Q80T (2020) needs one TxFFE step at 10 Gbps x 4, so its
link mostly ends up at 6 Gbps x 3.

Program the requested level as soon as the request is read, as
hdmi_frl_poll_status_flag() already does, and drop the deferred
programming.

Fixes: cbb8e2044b9e ("drm/amd/display: Add DC link support for FRL")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Andrzej Piątyszek <andrzej.piatyszek@gmail.com>
---
 .../display/dc/link/protocols/link_hdmi_frl.c | 30 +++++++------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
index 235588174..e9f002f51 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_hdmi_frl.c
@@ -640,26 +640,6 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 				prev_flt_update = scdc_update.fields.FLT_UPDATE;
 			}
 
-			/*Set TxFFE = TxFFE0*/
-			/*Program FFE_Levels - scdc_config has this field at 0 */
-			if (override_FFE) {
-				if (current_FFE == 0)
-					dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-							test_req.fields.TXFFE_DEEMPHASIS,
-							test_req.fields.TXFFE_PRESHOOT,
-							test_req.fields.TXFFE_NOFFE,
-							link_settings);
-				else {
-					if (scdc_update.fields.FLT_UPDATE)
-						dio_link_enc->funcs->prog_eq_setting(dio_link_enc, current_FFE,
-								test_req.fields.TXFFE_DEEMPHASIS,
-								test_req.fields.TXFFE_PRESHOOT,
-								test_req.fields.TXFFE_NOFFE,
-								link_settings);
-				}
-				FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
-				override_FFE = false;
-			}
 			if (scdc_update.fields.FLT_UPDATE) {
 				offset = HDMI_SCDC_LTP_REQ;
 				link_query_ddc_data(ddc_service, slave_address,
@@ -749,6 +729,16 @@ static enum link_result hdmi_frl_perform_link_training(struct ddc_service *ddc_s
 					ln1_pattern = pre_ln1_pattern;
 					ln2_pattern = pre_ln2_pattern;
 					ln3_pattern = pre_ln3_pattern;
+
+					/* Program the requested level now */
+					dio_link_enc->funcs->prog_eq_setting(
+						dio_link_enc, current_FFE,
+						test_req.fields.TXFFE_DEEMPHASIS,
+						test_req.fields.TXFFE_PRESHOOT,
+						test_req.fields.TXFFE_NOFFE,
+						link_settings);
+					FRL_INFO("FRL LINK TRAINING:  TxFFE = %d.\n", current_FFE);
+					override_FFE = false;
 				}
 
 				FRL_INFO("FRL LINK TRAINING:  Setting Training Pattern [ln0,ln1,ln2,ln3] = [%d,%d,%d,%d].\n",
-- 
2.56.1

