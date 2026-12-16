Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4DB606A326
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 03:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/+tU0gD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CABB10E3DE;
	Wed, 16 Dec 2026 03:52:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A42010E323;
 Wed, 16 Dec 2026 03:52:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2ED3B44E8E;
 Wed, 16 Dec 2026 03:52:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797393167;
 b=mUruvVbT09mPiLiiQ58OD5QYld/RH4omUn8FNmZ3KbJ+FbeNKdhWSjrcIT+DIRVil+GH
 kfErveKBvYBBHJ3Dv/KRBRW3lCRzbEjy0JktlVx28wl2cF5zvj/l5wMtq2jWzTwcQOYKf
 7wHUdTUytgdZ9l/9OkqWAKULqVhIZylW5dRohZ6L5qA6ekVUK18E/aMOEAjQNmTMKJeMO
 cLYYqgYuvfUbpdfix1baZ7u25Dj9KibIIdQQ4MCrwSlLdeVLTocaF/5SI/GOxVZ7SvoTA
 KiGhP3GlhcdU/kcYfP8dLgRkmiAnJusL0QdtuArNodL9smAL6xdxCBdmms4BjhehofQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797393167;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=fpyYDMaNpDn3XnR3JO878e9Ydd5J504jfsF4C5SKn2Y=;
 b=zeomqVXNVBYtF4M6d9PlTJxCdk5MFNUYb1cWcu1Qi/GgO1BsSlQ4KzfL4MAv/95vJFbs
 kGc+IuZrE7kfNYKcLk6jXWzFXACRVSJw+JNjTuPczJ32I5TVWuUZfuKKFS4vHX0tVKObT
 BoPaSesvznXXNQMwyZFYXXUDdFnKKQSnWXmoBEGMfnN/jhe+goFbn3mMP5CGib8Vj/4IP
 Q1fQgm0ni9AEqxgcpvCx1jo1Gcrg0fr1SAsMGAb7X0QJ7fB6OZli6ZMbKntkeeI0RqLi7
 TNGD+nh4R4b9qHxpYrSCmbgUm3lLHhX5ZP9c09763yyeU6iVnS1bciJzfhaoa32vUiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 22F1B1F01565;
 Wed, 16 Dec 2026 03:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797393167;
 bh=fpyYDMaNpDn3XnR3JO878e9Ydd5J504jfsF4C5SKn2Y=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=I/+tU0gDtfOjGZYfeuLHbVSuPj9T3Cl6NL61UH3+A4NJ7unFPwDlkkGYbF1b0tMYi
 V9nK5N7Zc+IdFlFhTLFR/I+CGE3WYcGBosfhcQriV54A6u6DLSozq5nkdivkmdDBjJ
 Bgowf3SKcTW+0bUu7l3g5ctC+sZegNOrha5nMQux5WqJdSoAeK6ZCHRJ9MdzmUVgJ3
 xSd7jqBsgBr2lB31roFfFYwuT8XQzu+wWFV45rjnx0PHTWBOf9VAFLQ69LZGBmbYjl
 rsmA7/tFkTGM3+8vJbrQAY5hoatlqdKXdQybx0mWfVKtpKs0gyN/6bR6RymAY588bK
 FtBybanDZK94w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A7ACB544CE;
 Wed, 16 Dec 2026 03:52:45 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 22:50:10 -0500
Subject: [PATCH v6 2/5] drm/amd/pm: keep smu8 sclk level lookups within the
 enabled levels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v6-2-0182380f79f6@etsu.edu>
References: <20261215-smu8-overdrive-v6-0-0182380f79f6@etsu.edu>
In-Reply-To: <20261215-smu8-overdrive-v6-0-0182380f79f6@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Melissa Wen <mwen@igalia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797393164; l=2910;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=L+T/LiuSw+6NIpt2sQLzfRa4fsN3FUAX/QLvPh4qTVE=;
 b=cK3Uxi9MzIdOq7/2lx3N/MQCMmO3p6HWOG0hNCOitEKB1cgBpKq5VCnbMH3a9mIPb+lw3Stnz
 jKCTvqNtTF9D1snbpRS5tynVY3x9D5knqf0gOLkq0Kbj2qhIRVSg07O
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

smu8_get_sclk_level() turns a clock into the index of an sclk level for
the SMU. It searches the whole VBIOS dependency table, which can list
more levels than the SMU enables (PPSMC_MSG_GetMaxSclkLevel), so a clock
above the highest enabled level selects a level the SMU does not enable.

The clocks looked up stay within the enabled levels as long as those
keep their VBIOS clocks: DC rounds the display's minimum engine clock up
to one of the levels it gets from smu8_get_clock_by_type(), which
reports only the enabled ones. Overdrive support for smu8, which follows
in this series, can lower the enabled levels, and DCE 11.0 reads the
levels only once, when its resources are constructed. Search only the
enabled levels, so that the hidden levels never take part in a lookup.

This needs "drm/amd/pm: keep smu8 sclk level lookups within the table".

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 4fe4dd4ee007..0451988231fe 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -96,17 +96,30 @@ static uint32_t smu8_get_eclk_level(struct pp_hwmgr *hwmgr,
 	return i;
 }
 
+static uint32_t smu8_get_max_sclk_level(struct pp_hwmgr *hwmgr);
+
 static uint32_t smu8_get_sclk_level(struct pp_hwmgr *hwmgr,
 				uint32_t clock, uint32_t msg)
 {
 	int i = 0;
 	struct phm_clock_voltage_dependency_table *table =
 				hwmgr->dyn_state.vddc_dependency_on_sclk;
+	uint32_t count;
+
+	/*
+	 * Select only levels that the SMU enables, as the VBIOS table can list
+	 * more. If smu8_get_max_sclk_level() returns 0, which only an SMU reply
+	 * of 0xffffffff causes, use the whole table, as smu8_init_sclk_limit()
+	 * does.
+	 */
+	count = min(table->count, smu8_get_max_sclk_level(hwmgr));
+	if (!count)
+		count = table->count;
 
 	switch (msg) {
 	case PPSMC_MSG_SetSclkSoftMin:
 	case PPSMC_MSG_SetSclkHardMin:
-		for (i = 0; i < (int)table->count; i++) {
+		for (i = 0; i < (int)count; i++) {
 			if (clock <= table->entries[i].clk)
 				break;
 		}
@@ -114,7 +127,7 @@ static uint32_t smu8_get_sclk_level(struct pp_hwmgr *hwmgr,
 
 	case PPSMC_MSG_SetSclkSoftMax:
 	case PPSMC_MSG_SetSclkHardMax:
-		for (i = table->count - 1; i >= 0; i--) {
+		for (i = count - 1; i >= 0; i--) {
 			if (clock >= table->entries[i].clk)
 				break;
 		}
@@ -123,7 +136,7 @@ static uint32_t smu8_get_sclk_level(struct pp_hwmgr *hwmgr,
 	default:
 		break;
 	}
-	return clamp_t(int, i, 0, table->count - 1);
+	return clamp_t(int, i, 0, count - 1);
 }
 
 static uint32_t smu8_get_uvd_level(struct pp_hwmgr *hwmgr,

-- 
2.56.1


