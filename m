Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BDD606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOB247a+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CCF710E926;
	Mon, 28 Dec 2026 08:25:46 +0000 (UTC)
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D6F310E138
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:53 +0000 (UTC)
Received: by mail-dy2-f7.google.com with SMTP id
 5a478bee46e88-387362aa672so1004412eec.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219852; x=1798824652; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bzWJlsfwf5+OV2u9ZY2jCXoV5jpBPwt2R0xAkYPN3T4=;
 b=qOB247a+1vzLJ5pX+KASUvE6CqrfTssyrlP9892UHUfjFWrdwm4d/G9FfJqHIxWsw2
 UZBKNNKcMe2KoelyTmUSp9jgoYVq9aaXxaTZoUswr09ulmWdGr0FVf2EkHYuedDm18Pl
 Fz9H+22S2YBNII8cweUbNIcumMNtb/UVf6kzWgf5nIstknqnYgZCL8L39vJVVvQyDhri
 k5a1canlIAu80YV5x3gJOD6dTrIyZxILE37pZhz55CNO9KQfVlTAHCLSGuOXe+qZA2lP
 UMRM3eVTsm5eY7Syl4i+9x9S/FDzssIAaaicgpwOZ8osoMtewhWmC43o6L0ptFeNh0mr
 I+Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219852; x=1798824652;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bzWJlsfwf5+OV2u9ZY2jCXoV5jpBPwt2R0xAkYPN3T4=;
 b=xwxAkrnt7D2raiEAM65uj2udUq3V7TUjftj26WyhYbcnj0pzlmWhSAXIvYOXeTC8JV
 dhAnk7ogAyBKvcux0L5wC9s2zp1gMuaPNvcmXdSI47jNy9byBY6rUCm6zPvu9dwXAxRl
 3MaqvsD5QxwzVzTeWJhiZ3nhpZ4zw5NLJvBgiYebfZ9CtluSPJ/DthxXl7Y993Au1Pjf
 z1YeQL04vokvog0EG+2EgMpEdRf7+cj0ULuPzIHPJS/FnMbxwlEEVqx/nxN8/cKarFVK
 emZlvtppIL2ch2RJ9P4RVH6oHvlYA4Ysje3/i/Z44ZBvlG3ji5pUM2ZEx6nwf+a3mAru
 1ahA==
X-Gm-Message-State: AB4q+uEG/po/ANd/qcH2U66sHN3IKEWDlts3C8PIDOoxhZKRZqHjMqLX
 87qqjrwIl1zuhOfWEf/ziL4JvwKVr3Att7Lll9JH60mkXrdkroXBtNcdT2Fxs4teB5w=
X-Gm-Gg: AZFdTZebHWXTl+7hUgTBsit5abyMcM/JU1t5H2576U35NZ9pMBu2vq3Cjarx8v8dJef
 W7oY41uvoek89eVOIl4yt1wi6m19yE/fXd+RAvlk9Ve39ZSyKCaWIuC/dlHZ+mSqTQrKPYWXv5m
 trRXOM0g4AHwIaZs0YPRD2fTOkRT4qIfx1lHeTasVnJ+N7PalDLfEG1U90CaTVR22mRCGVbxdkt
 ge8/NPfsjuHsPGmAB+eEf2NMJLoPXMHRGbzypHnTq+qEJJ+xfIoREX3f1gIEOs7q4WVrnGQLe06
 tQiIbV13XAHdmlrICUZH7Ps378BclYNtBEVAfRH627mTLynBL/pY/wlp5uRJ8d5j1JZkA5LERUO
 nBGKQlGFCQA5ePUckAIhZ287jXuLRyKRz/jBCAP+VvrfeToFZJDu2wu1W9JQh2x8c3adSEEVJox
 tJ1rj4Nhfy/IgV1Vw4urVySQLnHwqzOTJ0eBidLqcIKqKkJvfzqsW/8y4S9f1gc5TRJjk+WvlO9
 tohE2Zxj9MLwhXhaG4k5rp+3iSrBw6c/q0PDw9/hCHqDRa6kNKTabymfLs/jdcUm0ZT5KngddrE
 DTDHCx5YND24WLp2X5pE6costj9i+Dm4Zx9fKp4OgJ5JAWszJkVb
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id
 5a478bee46e88-38b182a901cmr18056815eec.15.1798219852140; 
 Fri, 25 Dec 2026 09:30:52 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:51 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 4/4] drm/amd/display: Set enable_legacy_fast_update to false
 for DCN1
Date: Fri, 25 Dec 2026 23:00:13 +0530
Message-ID: <20261225173013.11377-5-x0rzavi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225173013.11377-1-x0rzavi@gmail.com>
References: <20261225173013.11377-1-x0rzavi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With enable_legacy_fast_update, a CTM or regamma change is a full update.
On DCN1 that re-requests clocks, reprograms the whole pipe and waits for
the next VUPDATE. Compositors that animate the color temperature change
both many times per second, which limits a 60 Hz display to 30 fps.

Set it to false, so that these changes are fast updates. The same was done
in commit d0728aee5090 ("drm/amd/display: set enable_legacy_fast_update to
false for DCN36").

Tested with the whole series on an HP 15s-gr0009au (Raven, DCN 1.0) with
one eDP display, both with and without pipe splitting.

Assisted-by: Claude Code
Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
---
 drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
index 8e584c259..5785efcbb 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dcn10/dcn10_resource.c
@@ -588,7 +588,7 @@ static const struct dc_debug_options debug_defaults_drv = {
 };
 
 static const struct dc_check_config config_defaults = {
-		.enable_legacy_fast_update = true,
+		.enable_legacy_fast_update = false,
 };
 
 static void dcn10_dpp_destroy(struct dpp **dpp)
-- 
2.98.0

