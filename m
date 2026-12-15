Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B4E606A321
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko4ZQW7X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8961210FCE1;
	Tue, 15 Dec 2026 09:32:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BAF3110E5A6;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3EC3961C72;
 Tue, 15 Dec 2026 09:32:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797327128;
 b=d+b4Rss7i7gsN1YF1kH8lygyyfVmp4KhSUMNeaM5udV8/rzBAmW63Ckif7pUoQUBCRvl
 +0zXCEX+xnlXNkHFNm6X11CZIbKtSsKZBV9HAWeIYNcDXO9jpV1fiGcKrviD1VELn91yx
 dxEXA08NlYNiGgHuZq6YP58mnPrAbu8WQNHr4bmGFJ8YgNA47BGFnXt+DYul9+KFftM0L
 bi29QvIcrcR1tcH4pNWhb/nvkerBqfU8Pqy3WNwjOjLxDWnzpHTzYEWp1yF5NvIa6Mr2H
 hZHRuIVgZXEnMd2TxHodztO/aJuu4qBhrqZdiNPWGX+4BTuarcpFbeXutKsVN60nX+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797327128;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=CYARxRdgjyRx24H+tS4+R+9s4RuTfMVDbwTiML0gNQQ=;
 b=dMHX/5opFKcMR0oj8BOhrFU3vWpNvcgC/AG8yrQ5O52Lz4btzCrN9wpWQm1az38DjXRx
 n1SWrczw38nR2d7v3kBbQiNuycHLh/iniolQttXdw2ekektGYrs3eXrn+TkIn8OzbaF++
 QLnE9q9lTdHr9x2aP4rzMgW8yTW0cliHj/Z3XPEhbVBOAPR85joN1GxKwak4UgEteWwdg
 mkzinpxJh2TC60mkKuzkpGwxpOK6V/fWAZtdb1zMAJAH1cSbq+TVEjqGH97cpv+noWi5e
 4KBx4T6OHMC8RHHTqXm16rPyNUA707AHmsvwjLnhJ9BwIwI6O+iX3iD3DQ9i8vbWu6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 40C371F01569;
 Tue, 15 Dec 2026 09:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797327127;
 bh=CYARxRdgjyRx24H+tS4+R+9s4RuTfMVDbwTiML0gNQQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ko4ZQW7XGhIW+yc+0LHJDcyev6vmWWIPuSV6R6AbeJUpAuu9rrnNQjpQfV1xnQKBE
 7jDMyXCxBmSaJ2g20oUcdNnKXV3dFV/23js4oMKIt9yPwljv6CB16TQv9QTPLNfUGO
 EZItyIxO/4PrGK5rm0YXQLQ4hVXmXs/bh31R0dXKL57MSre+oQx+asq4JzmpAWqLHI
 +AbJMXWUvyAHkWO11K/WVHIgq9qPW9tslKcK17JpzD/0F7kD+w+8UQkyGA7cF5OPQi
 2iwtEXK/FL9hJ3z153ljo/znxbhm9nrA3eOq3uUCf+MjiTXrtG7EvCrpQquwzTOI+1
 VKW0m2ynR+uMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C12D55408F;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 04:30:47 -0500
Subject: [PATCH v5 5/5] drm/amd/pm: stop disabling overdrive on Carrizo and
 Stoney
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v5-5-e67f37990220@etsu.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797327124; l=1929;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=Zf0jn86JKDO6GCBscdwCMG/0Y1fKqx0BwqtPwHnywDo=;
 b=EwTvBdpfgjUpG1zuRxaNulaEEc7ZRDL4dxV3UXfwmcHOJ2EhOX2wCD0qemLsxgTaNcey1Eqi/
 W51kQFn46KwA/F1bkPWExNk+xIEoMh4a+CtaKSFRI3OWNYLfPgItoiD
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

Commit b7e919b9403f ("drm/amd/pp: Disable OD feature on APU/Iceland")
disabled overdrive on these APUs, which the smu8 backend did not
implement then. Now that it does, let the PP_OVERDRIVE_MASK bit of
amdgpu.ppfeaturemask decide.

Document the pp_od_clk_voltage format for Carrizo and Stoney.

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c             | 7 +++++++
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c | 1 -
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 48c52ac0fc77..12d178591c4b 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -705,6 +705,13 @@ static ssize_t amdgpu_set_pp_table(struct device *dev,
  * "c" (commit) to the file to commit your changes.  If you want to reset to the
  * default power levels, write "r" (reset) to the file to reset them.
  *
+ * < For Carrizo and Stoney APUs >
+ *
+ * As for Vega10 and previous ASICs, for the engine clock only: there is
+ * no OD_MCLK, no mclk range in OD_RANGE and no "m" command. The voltages
+ * are those of the graphics (VDDGFX) rail. A clock is rounded down to one
+ * the hardware can generate; OD_SCLK shows the result.
+ *
  *
  * < For Vega20 and newer ASICs >
  *
diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
index 4d553be56396..1567b8fa2a6b 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c
@@ -120,7 +120,6 @@ int hwmgr_early_init(struct pp_hwmgr *hwmgr)
 		break;
 	case AMDGPU_FAMILY_CZ:
 		adev->pm.pp_feature &= ~PP_GFXOFF_MASK;
-		hwmgr->od_enabled = false;
 		hwmgr->smumgr_funcs = &smu8_smu_funcs;
 		hwmgr->feature_mask &= ~PP_GFXOFF_MASK;
 		smu8_init_function_pointers(hwmgr);

-- 
2.56.1


