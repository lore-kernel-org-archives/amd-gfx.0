Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CA9606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCgMAHEV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D34010FCD3;
	Tue, 15 Dec 2026 09:32:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 131DA10E243;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8A7596187A;
 Tue, 15 Dec 2026 09:32:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797327127;
 b=jWmKy1Smt9QTMTrMDFh0mQR56XK+hHbjdU7sJDG8bPlDKzlJSclpeb1lMrGCKMEVttvj
 0OpdVU+BdRDDROESK0Qyz7vP4ks82H+uqGvIGJCWwLR4JaLIoc9KUpomRUFXFyicQzBSm
 1jxP47/KKbSnjzkSCZjKuJr1Erhxy89TNz8HcVfVSjJBrpXqaiPcmIAZzn+OLere8bqoD
 q5FdW541JoTngfweJxGsULxLvuuYycsr7Ma77jNCOb0SM53qap+NByo3m7HzMWVJeeC7A
 31SjzKakW0Y3+DJw4CTTRBT8o18NAO2eedx+/WGoveEmcwULTmKPnFrKnSdSas/XdSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797327127;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=fpyYDMaNpDn3XnR3JO878e9Ydd5J504jfsF4C5SKn2Y=;
 b=gXNw3L6DQcrW9JpxYXtpKoUzTvsU1DyrSInVjH6oqyeMAM/JyekZvk+ar43YKbUkBIQp
 ULSIS78CS96s2A0MF3CnjZIyNgPTUY2yzqrfXIKcoc2/mxzA5pzgBC0slfP9YBd3Rhd6E
 S3fyCLkunff7yfKtP2DoNHT4APDB/GpgzZBj3NHwuq45+sntAUm1KsC8d2jPMO+Mn422X
 lmJJWgWinBxJhdqFuUidpUtWazPMroF8qOgjo/g1A4Re0UFzatoPHxbAQSybbH81tqUun
 VHW98OLsX+rfKxLE85KsAJFA39B4PTpEYi6EEU/3tGJIgVRIRGtx5DlYX/16M+fgJQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A81111F00936;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797327127;
 bh=fpyYDMaNpDn3XnR3JO878e9Ydd5J504jfsF4C5SKn2Y=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=kCgMAHEVr5fr7d2mLhElJlNlVlrnS2aZAeYJS9rbMGoKwCSUgM4PL2TfD1dN8LC3e
 gTL+jfD9VEQkdlkStAUzJeMtl3AgVqgy3SZDsHTX1HCy40qhruyoV7RIhkevSk1Nnt
 cAQ0G5EkAVSY0ZCiEq2XVoWZM+ttg3zmWQTMwJfpxSiuzCi7i9+PhCnH3LSzZ8X4Aa
 NvZzT0JjWrvUeFHWiwq44+5E2K1hRDGoHiHhGLv2955dqR19C7jKh7adpBAiVEZMC8
 DVXlRDMFIDK6DpdDo2mMmP3K69nzycxDBSlY0Osxl6BOAdBOLkpoQ+4e7IOmiP2+z5
 TedlsXxGD7T4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 353A054083;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 04:30:44 -0500
Subject: [PATCH v5 2/5] drm/amd/pm: keep smu8 sclk level lookups within the
 enabled levels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v5-2-e67f37990220@etsu.edu>
References: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
In-Reply-To: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Melissa Wen <mwen@igalia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797327124; l=2910;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=L+T/LiuSw+6NIpt2sQLzfRa4fsN3FUAX/QLvPh4qTVE=;
 b=69KEwCVTTvDWjXELSxV7o8Ya7edIt6qg96W9oZ1J5nDlmshF8YZDxMOHHHlg1KtmRLJLrsJXB
 OeEvhlLi9y0B/hjja4b3JvBFhC2uNLWfN8jeu2KqebKvxeWDP+w7yIk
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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


