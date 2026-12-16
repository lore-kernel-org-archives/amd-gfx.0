Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2C9606A321
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 03:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWrltAau
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D89710E695;
	Wed, 16 Dec 2026 03:52:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB99D10E3DE;
 Wed, 16 Dec 2026 03:52:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B4A4E43F5E;
 Wed, 16 Dec 2026 03:52:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797393167;
 b=hj2yAuQgQhxb+DihYB0FkGRdYZaOEV18S2lrSHG4uuMFqnymmQWRWC3Yd663P5Ks1Vkv
 +Nny3n10cjSsV7vAEhNGdhtyKVvT2lRHolJFZwSrFZK+e1sYebVbhESmkHDH2j9Wz82ku
 quW9ET76Rqu40jf84+gA4mFVWSsHerfHTgErq7Y6MqfQ93JpTFvvwghFAEwVMJjRHMDh3
 li/woHeHnFKUY5fyl2uE+fD6AwfXReeC2AezZeRod9wCQ6rH1Arp9vxKEpe71xLQMS0t/
 PHDtDGPnFGeZq0ziFfqwm/ysTcox4yqereq/FUlQDO4wbQB/nWiHuSEKviJ+cyR6PqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797393167;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=CYARxRdgjyRx24H+tS4+R+9s4RuTfMVDbwTiML0gNQQ=;
 b=nLe2nAfLWzBLqFqc3CLjswid+cv3iiC3PXHa0P1P3c1SQueZEOOTxGoKqMkW63+R0/Hl
 +qvZEdN9naSoutaofouUe8UZyBDa1DqzNNcCekBjLOb8+iVIBGpGGdiDftjuGBtnVfXWI
 25849lsN+bkF4kypc0fuBsJTm9A5grBMUtkMUuRjlbN4BGj0vJqQTydkrOrISJGNK2PNQ
 1XLpel5nlYduIKJHVDyF7QlHMe0tZDCSNmnwnYuC+fvV4zJQZ00zjf3d897FjxT23WpmN
 STtQc5NoDA9C4ol2BfV0+yVGjEsJ3iNw0zE+BDg4V+X+SbvgCzg58/Plf/bFsAAcxxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1269E1F01568;
 Wed, 16 Dec 2026 03:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797393167;
 bh=CYARxRdgjyRx24H+tS4+R+9s4RuTfMVDbwTiML0gNQQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WWrltAauKjlLorEzYmWznjHJWahjQEaCGQ1CXKib8zR8mKsffRyuxgl+5clbJhACe
 WbUnRDav0Z5xC2rF6kWoNMZOI69kZEdrGKzyA1rHBGfjQkitMXOvjM4FNu1/T0KQIE
 IrZ/mSWZWYbJRmpgZ+j3e8S62Hlw7k3zFyuGrL2JsEIG6l9I4+wBzdXlfMCUtubTFx
 PeZXQhZO3z9x8fK/Ybxa7BMCvCmNVX332e+zNYZYQix8usFbl72j4CUYEBRKM8kMpo
 z8nJ1jxS3k8pJe1hncw9RW97HoJRH1YrcfFEOJ+H8BGuIUoDXQBhRefzis7KcEn36m
 TyQF3QOac3E6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 52D0C544DA;
 Wed, 16 Dec 2026 03:52:46 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Tue, 15 Dec 2026 22:50:13 -0500
Subject: [PATCH v6 5/5] drm/amd/pm: stop disabling overdrive on Carrizo and
 Stoney
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-smu8-overdrive-v6-5-0182380f79f6@etsu.edu>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797393164; l=1929;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=Zf0jn86JKDO6GCBscdwCMG/0Y1fKqx0BwqtPwHnywDo=;
 b=wWEYC96bWCw33kqx8IiGDt/EOFx3LysZGgbLHYYxUwLFHrVX2tNi4Y6M7h6g7SHMGb9S2oG70
 DO2B0RpbuOKBjljxXBqfawceMKW3eI+Dxsz7KScL2T5jAqIKliJ1O25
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


