Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46311606A322
	for <amd-gfx@archiver.kernel.org>; Sun,  6 Dec 2026 04:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQzPBfeg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0DA210E172;
	Sun,  6 Dec 2026 04:52:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91A1810E06C;
 Sun,  6 Dec 2026 04:52:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9CB1600FC;
 Sun,  6 Dec 2026 04:52:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796532741;
 b=1fqq6ANqarlDOtRoUx01ADsyGLPLmh7Ed5T9Iqa27sj0C7DwLWmUjlL3apv3Az58bQzv
 1d0MNBNWjwuUiSP+fgXO4bqHK5zRILJS5MUxtTIYje3dOotB+7ChvZuJNcwaswG6JAEPS
 UA4634r8nF/ZLF7beJ4NpHM4rurUCHvmGR5ErFQ91EA2fgGbBIRPVruo2dpwAcf/3NBIe
 bzKdqqBloUM7CGbR39JilW1nzrmKDN+9yQS3rmIr7WUWEjlwbu41EwBLwyVxPdm8WKoTv
 qB91eLjp8vRiHIgG7/+n+9rDfjYbUqN/05UWkyU2On2StSuSucTXQHz80dGlsc+ZQoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796532741;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=p5g0k6yHfx9aEpE0ZqCH2YjkNPQ80mgt80+6VZgVx8k=;
 b=YKFxNT+9TYGatBjQvIrperoF53JLMRlkBvushBKMuq42oHRNPhZ59Uiqusih5IqH1QsE
 lBzGcIvyvrVAgiiVfkheSa5OY2HZX24p6vc6LlIaR7M3UYkIQYBFVmwL/fcESZFM6d15w
 oquKZR2fHEYiRdYDU3RgqdotVndqaJZ1Lln8baFY9XQDTxAKLRIUZ+xzdqwzm3W0jlaLQ
 osmjSQklOa57xnnDvG8ak68vZ2mw3D5I83mjugvzDNjFy0kBXvZZ40egE4ZhIA3al0XTD
 5eAH+SU8fStmFgkH0n1EDRgKZBBYrDFzrRGl5T0tC/maLSaUxnWP4oWz1va4RDr7ksg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E317A1F0093B;
 Sun,  6 Dec 2026 04:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796532741;
 bh=p5g0k6yHfx9aEpE0ZqCH2YjkNPQ80mgt80+6VZgVx8k=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SQzPBfegNP+p/+Hg0CtrQ/tqnYNWo287irTUWYyUO2JST+KNJblOWwBb55P+/uksV
 +me5rkeQ0Cw8aTndEDpN1zOkfnCyN1VgSfrWTYmSxdy65p8QZo25VIpjMiXpHlP2Iv
 tzleXk+ovdGTJY8Z2QKO63Lmq6BeY2GtBtfYzkZDTyL/0aPoH+fLpeMSg9cLOLVf6e
 ECxAs4F6yixpDh+AFHYD/QiIQvnb2T2+XLnQFCinJkt+7nnIJpnNOay4cJj6EF5vWd
 6tzp74kqPH7Q50VEdDZcd/MKnViwau0HErmmhFgL26E4gPPVt1eGKhC+1a78IbM8Ce
 A2FjIB+VKFcTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 72C80505DD;
 Sun,  6 Dec 2026 04:52:20 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Sat, 05 Dec 2026 23:52:04 -0500
Subject: [PATCH v3 1/4] drm/amd/pm: move smu8_populate_umdpstate_clocks()
 up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-smu8-overdrive-v3-1-46890aa116e7@etsu.edu>
References: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
In-Reply-To: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796532739; l=1904;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=PCWpX+CW92Anf/RAJLEp81jlsXZ3DWP7pVorDkUSiqo=;
 b=bisCp8ME0PAPNVlsTBUR3ekDuZAZcCkERWy62d8hedfEg9msVFdzxasX5bwM+NDmqiN6/VbUI
 Gn3DcIsXlkMDurUONtrKAfyKQTl/Wki+oJNVXx5fUR6BgTOj1zaLZym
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

The overdrive support added next updates the UMD pstate clocks from a
new helper placed before smu8_set_power_state_tasks(). Move the function
above it, so that no forward declaration is needed.

No functional change.

Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 24 +++++++++++-----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 5a3f697a37a2..a19f7a258c67 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -846,6 +846,18 @@ static int smu8_update_low_mem_pstate(struct pp_hwmgr *hwmgr, const void *input)
 	return 0;
 }
 
+static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
+{
+	struct phm_clock_voltage_dependency_table *table =
+				hwmgr->dyn_state.vddc_dependency_on_sclk;
+
+	hwmgr->pstate_sclk = table->entries[0].clk / 100;
+	hwmgr->pstate_mclk = 0;
+
+	hwmgr->pstate_sclk_peak = table->entries[table->count - 1].clk / 100;
+	hwmgr->pstate_mclk_peak = 0;
+}
+
 static int smu8_set_power_state_tasks(struct pp_hwmgr *hwmgr, const void *input)
 {
 	int ret = 0;
@@ -986,18 +998,6 @@ static void smu8_reset_acp_boot_level(struct pp_hwmgr *hwmgr)
 	data->acp_boot_level = 0xff;
 }
 
-static void smu8_populate_umdpstate_clocks(struct pp_hwmgr *hwmgr)
-{
-	struct phm_clock_voltage_dependency_table *table =
-				hwmgr->dyn_state.vddc_dependency_on_sclk;
-
-	hwmgr->pstate_sclk = table->entries[0].clk / 100;
-	hwmgr->pstate_mclk = 0;
-
-	hwmgr->pstate_sclk_peak = table->entries[table->count - 1].clk / 100;
-	hwmgr->pstate_mclk_peak = 0;
-}
-
 static int smu8_enable_dpm_tasks(struct pp_hwmgr *hwmgr)
 {
 	smu8_program_voting_clients(hwmgr);

-- 
2.56.1


