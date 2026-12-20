Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DBC606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 18:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkfipvUc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50D2610E919;
	Sun, 20 Dec 2026 18:38:55 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F92610E1B9
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 18:38:47 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so537055466b.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 10:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797791926; x=1798396726; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=mkfipvUcZaO/0H4UPwp7YKwapMFoKXAiutsWBCPwRKY3aRpuQQViImJDrb04BrPLG/
 biXv/n+COfvhlz2Boy6Jh83LVUAy+YwF7Vhc1CnfVcCD4OFiDixahOrUjzR5Go9ZWNW4
 alux+44RyhJHJPHFcR1PvFXN00jyAH/y4ZxyLZR6eHF+6Ow0KVWz8yVtxw6xsaSZaQCE
 MgdOEOmmWqk4LZdaJV1liN/TCZpcvOEdS5ZKWZfROTCPYBU/AAKDTbWDUF2kjwK45TOS
 72AfTzus+G9lWSUdZ2qYGzvyYnBpcfJzve5B45Dn38sI4zz20th74pL2S8pTmtcqO2oK
 ycpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797791926; x=1798396726;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WvJ7WtBWSQZ5tKTdrOlezv6FkcsSTgn7YmNVifV4TjE=;
 b=IDVCcBL9xJzUz5iOHdi0gaP4JqCmR9Xoa1FNSX0cwAoJW99rvPd2Yi2B+gUk5NgaDX
 3P5EyW6IR6NdNtF6aswBhYv/S/Dzhee3e0yNtRArC/VTEJ68aAJiNgKX3nqIzDWAOE67
 w9iqBJ3zRHXT4rf4LEGzd7rLwuhTWw8fv6XxvXAsu+ZdtQzBFj7qyG7Tb9mzEoNMp5vA
 ZOhPrlEvV7B3plq/znm1Ec94mYoh4bEmE9bgy0sU/UWclKoeM6YhDInR5Camo8QYRF6t
 9O0nQcCJ1tdCbaqzwlHZyHxpneEJ92b5VxVIDRVvGPoMX0Xju+T0ld/22MX6WSt3bad2
 2jww==
X-Gm-Message-State: AB4q+uFNRJrXVuiCdc4akvk/8MdF7vFZ7rJ8p4P83u50EtSB9ecs1ZYz
 XQeRtV+jgzzN6WVHpd4G/OWsI+lQbocv/nNCLIHiHp+9jj9bdDYgXRM2Ad1a7zDIY5k=
X-Gm-Gg: AZFdTZcy420OboS35PikfxhR9OdeBWYCLXtJNugX1gCBEiSTpVmFf3yCuoCvanO9nQx
 udAxP74M9dFQserhGF3zulqcIgIEmDvWqnJf/AiEuriLapG7vFbtgXw2OkHDJzua6n1bS/GFr1d
 sh9M9qRWAZXBkRfqUkFWeksNP3A6DzqpaOl0jtQEW9X+GNfbQgJZ+L9rqyjEYUN7ReYUN6iJ7kQ
 dL3EJ/0zl65REdVBNxhVZvuUYdGC/zSySOLwA0RZ5wPa7vB68e8pglMB94XwsLDWFT02PfUea+o
 Nv434MaZ6FlvVwYUoqldpAO8OrNo4FoA51bK0NkisNzd3k5aMaP5XGjF82p4XZ8iARm7vS8L7F5
 gRjH3HWvGzw+mcdUIHP+MbITtNAh7krc6Zt3QguQTv1LjvwhhSKij3gYuFJm7eBUXOU1lCU4uqO
 fILtYdZkTI/5OQogb/70LRDck7ol1bbG1naCRD2PYQFkQ/pCBaWT2pOd/FLcww8yIgGvf8qoMB7
 hGsPUvGcN9X6H3IxxoinLueCcxY6wYDyn6zFhIwwFpQndV73xWkM135+2AeOIjtLK42MrumdwkK
 jx60pXgq03wQES61G7CAZEf8fRlx7t4zH6SsV6YpzbTd308hVUmbRI0TdkLV20A8YczFKzVjx+i
 fwFwcPcK1pMsy0CYfglkRsg1tnLzqrg==
X-Received: by 2002:a17:907:72c5:b0:c25:afb6:2d91 with SMTP id
 a640c23a62f3a-c599c20066bmr273550166b.2.1797791926054; 
 Sun, 20 Dec 2026 10:38:46 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a633975sm121052966b.54.2026.12.20.10.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 10:38:45 -0800 (PST)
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
Subject: [PATCH v4 1/2] drm/amd/display: Apply requested TxFFE level right
 away in FRL training
Date: Sun, 20 Dec 2026 19:38:42 +0100
Message-ID: <20261220183843.344130-2-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
References: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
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

