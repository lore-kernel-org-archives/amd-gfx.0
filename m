Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECC1606A338
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 10:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lX++/s3T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 655FD1129A8;
	Thu, 10 Dec 2026 10:06:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1999811299A;
 Thu, 10 Dec 2026 10:06:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92C6A62637;
 Thu, 10 Dec 2026 10:06:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796897179;
 b=X37WfvMSTZQizegP98HT3B2AvPAdfsuqNNCAsHpwSirr8ggrswUp6VB7WmUTWJ5uKu7t
 CkqRn/nwoxhvlWGfRfnNUZERBM358eF3TrI2Pkf7mG3CYSDDTXprozAJOHr+BDhjVAmf3
 1pUYyXXvqvKZDl7Tp4ejcZ7KR+3in60ejGjv0VMbTkWc/oDkTcksfYBgmTINrN2VEUPZD
 /vt/dnFoAG8fKwWV+9gSJU/Q0FELYkDnAXj21ozXc/rBriL01fGCo37v7ldHW+5ku/Vxj
 XF9nR+F/8seCiQH2B0mTrm1ykoQrMfJZyB/JwEMtDkJcJevsHBqOtlrZnkABXHpA8KA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796897179;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Zk9es9tjeuG0+u8DA+ceKzysZAIRJAu1KumX1/MCptw=;
 b=gJu6F1JrLWTjzyCjWHyNmKwtvoewAlW9GhNs2sIFLsXRTXQJSlLWmtHP2WOWooZL49bG
 V1ExOI5unSq2ReY+j0F6wvV54JBlv2Um7+9zQTCRMOmt6owS7RGJH9mtYGfA6nc+Lws8l
 gJX0POexB95TQUiSUkXzYJjSYM600e+S3T7nvDGohiMduRhVSy/GJ65kTK6f3mwJiZQlZ
 gF381dW9AlY0uzi9862PI16QnBLXJQgTEprblszxBl0CYEGnOe4V1BKV/e+E95cfjQ4Kz
 zztfTRAmyErekbeZRnrMmOpdxvlzf+TQZAoB4Klsf2N55ICtSlQAFxV4hPyX0u8HqwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7B6B81F00A07;
 Thu, 10 Dec 2026 10:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796897179;
 bh=Zk9es9tjeuG0+u8DA+ceKzysZAIRJAu1KumX1/MCptw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=lX++/s3Tkfc83YCyQQLKioNIl8c/8BPZBFtIRLbDXPfho4FO5H6GON7CHQuKdDvwk
 d2UwqfxhtGnsMp61TCjit3DLM9nTxGziIYAfgiFZ4x+YSXM1Ub9fUyGGr3VT+X4i/U
 2BC8XrI/EZnCWdwCq+UwTDGnurWVsoOkafa7/8eil+Edb6lVeKQD5XX83hIac9Olj8
 hDZBJtdvwbgY1xA5gXbQhuRW/Ssa7kB17I/JrxwruoyhRvQkNFDASRycMLHxBu3W4m
 OGx5hD4ljEGp5vOPXF9IwVUIbKGmlvcSZ2RF02zKEwMbTSX1hqtk5AC28WOoqIaSI1
 IKCqX0ZQeKU0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0B6AD51F1F;
 Thu, 10 Dec 2026 10:06:17 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Thu, 10 Dec 2026 05:05:28 -0500
Subject: [PATCH v4 3/3] drm/amd/pm: stop disabling overdrive on Carrizo and
 Stoney
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-smu8-overdrive-v4-3-24f71f1ad13a@etsu.edu>
References: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
In-Reply-To: <20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897176; l=1846;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=JJ0RCnGCarb29LMw2jb0Ay8bI/MzXYU/QnOglze+L+k=;
 b=2Gac5nOSvTNFn8tc54T5tJBjrvUAOPglw1sLD2G5P5P43A3WRIl9yWvnfOJfKRukoMDKcY8IV
 sNys3YJm1ZqDCEh8oLd+Ttwa1rDmO/BHSVERAthoxI33ftwdkxqEWn7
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
 drivers/gpu/drm/amd/pm/amdgpu_pm.c             | 6 ++++++
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c | 1 -
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index 48c52ac0fc77..a05d9e3e03e2 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -705,6 +705,12 @@ static ssize_t amdgpu_set_pp_table(struct device *dev,
  * "c" (commit) to the file to commit your changes.  If you want to reset to the
  * default power levels, write "r" (reset) to the file to reset them.
  *
+ * < For Carrizo and Stoney APUs >
+ *
+ * As for Vega10 and previous ASICs, without OD_MCLK. The voltages are
+ * those of the graphics (VDDGFX) rail. A clock is rounded down to one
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


