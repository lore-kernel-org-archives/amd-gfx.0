Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18D1606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 08:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7RfWXls
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 003A81124F3;
	Wed, 16 Dec 2026 08:13:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0814D11250F;
 Wed, 16 Dec 2026 08:13:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78C5061192;
 Wed, 16 Dec 2026 08:13:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797408790;
 b=lTFZsU6huU0OJ876ZjZLqzQeUv9p8dC5t26y2CWHAEYMCvluFTuJZk3jaIj1teYmAj0F
 pxLX7DwEOg/UkaCf3bbNXRHfWJMHEV2p1baJu7mgiEJcVo+o7+NOwzqMu86GfGWkyZ3wh
 1nQQvCb9WUNzAdVb/IaUyBGDwTK/ugZRk/WeoWQN1eUO0YNy4yd+jy0/Tuq6PAmtIdh6g
 S6d5NhekZQheArCOUAJ0Ylkgc34F+GAB1YbxH1mDUbgDXRPE1xlit3NeNzyvpRQ+GYK4P
 i9VktcxARjef0nFlQzySW6sNwAbh4fOycTzWOvjTvKJXjRaUSEMPYz391e/EurzgKog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797408790;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=lcWOgTddDp7xil3d/JNKEDJK0wEUMmgtrDjNeCyxgok=;
 b=iqA4jLIYxBVLqzY0NvrynrkV1OGaUWtqeKFdnEJiNR5rmhBDJJftJmxHbWPakrBSV6NY
 VNShBTYgpE3vDh4Xdb47pfdKTZhQQNyY47YfYzgNsf2btXLmfITwzlhECiFLOtkvJRHD0
 f5DzBcJpNGB58H6ZLYOHC755usMnEpm/lhTouuEXOqhJ3cs7IV1DJw6iFXUgfXtGM7W4a
 vQQ++WeqR4NF2uN9+H/WDyjNYuBg3p3huHCk/VIvVGY9xYz1fvrmwQkCToj5uVpXjBaF9
 aOZDsxnEoNqHrR3hyOev16YpF2A17Inp/0P/M5xl1/z1ZfW0a1vI6wrBi/PwXKLSuWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9855A1F00936;
 Wed, 16 Dec 2026 08:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797408790;
 bh=lcWOgTddDp7xil3d/JNKEDJK0wEUMmgtrDjNeCyxgok=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=k7RfWXlsrM9ozfnIXOTBKLXftRKIGwBeCitrXkvS1AEmKa19wPvZueYQwmozuxUX7
 U8g7zz1AZDp7XoL63JphVwll9FRkgsXpIpw9d0SC8Ja/nrtxkKJqn5UOR9ahCII7BD
 E8aPiQPMG1zRTJ9U825H8LDk11HV74Pn5/tGnGDxhDbpePx1kK4OjrhqddeEWOlGrx
 HgOhEudJZxv9UMsmXaXUpR+h++wEYL3Iwq4NYfboOtw6pE1/4zEye0wmaHDq2k1oYK
 vmbQv3YjzQ38sqVQtChWVnQX1KpmKDUIUuMSn8uEiGv2Sc4l7/fF60iM86DdEJ6i6c
 aLsfwGAl8QY1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 28E0854558;
 Wed, 16 Dec 2026 08:13:09 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 11:13:07 +0300
Subject: [PATCH] drm/amd/display: Don't destroy a NULL delayed_hpd_wq in
 amdgpu_dm_fini()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-dm-fini-hpd-wq-v1-1-f81714843530@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqAIBAF0KsMf91AGrTwKtHCcqxZZKVQQXj3o
 HeA96JIVilw9CLLpUX3BEemIcyrT4uwBjiCbW1vrOk5bBw1Ka9H4PtkMdF3k7dtJxEN4cgS9fn
 DYaz1A9rKR8xgAAAA
X-Change-ID: 20261216-dm-fini-hpd-wq-e1fa3ba203ef
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797408788; l=2443;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=pDDGCLKvCt+HxUuqjum9X1SVEMu6/u/X+XDAchd2dNs=;
 b=9ZY3Sc/9+foqllaKLAO+MP/Zo4wcgCScAm4m3OfUSo9VOIAncifUkN19ndQSHzQCkhrEwtCFh
 e7bWubz+OjlD3CSLDUKRVpfdaZrqeUUic9o81z+TJfsQuJWIwSOUck1
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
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
Reply-To: erenozen@protonmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eren Özen <erenozen@protonmail.com>

On ASICs with DMUB outbox support, amdgpu_dm_init() allocates
adev->dm.dmub_notify and creates adev->dm.delayed_hpd_wq late in init.
If a step after dc_create() fails before the workqueue exists (e.g.
dm_dmub_hw_init(), or creating the hpd_rx workqueue or delayed_hpd_wq
itself), the error path calls amdgpu_dm_fini() with delayed_hpd_wq
still NULL.

amdgpu_dm_fini() guards the teardown with dc_enable_dmub_notifications(),
the same capability check as in init, not a check that the workqueue
exists, so it calls destroy_workqueue(NULL) and oopses.

Check the pointer instead, as amdgpu_dm_fini() already does for
vblank_control_workqueue and hdmi_frl_status_polling_wq. kfree()
accepts NULL, so dmub_notify needs no check.

Fixes: e27c41d5b068 ("drm/amd/display: Support for DMUB HPD interrupt handling")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
Not runtime-tested: it needs a probe failure (e.g. with failslab), which
I could not inject on my only machine. Build-tested with W=1; the
amdgpu_dm KUnit suite still passes, but no test reaches amdgpu_dm_fini().

Timur, with "drm/amd/display: Always create delayed HPD work queue"
(dropped for now) the old check would also leak the queue on ASICs
without outbox support; the pointer check covers that too.

An AI coding assistant helped analyse the code, test and draft this
patch.
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a15c6..9de21cabac23 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -1031,9 +1031,9 @@ static void amdgpu_dm_fini(struct amdgpu_device *adev)
 	if (adev->dm.dc) {
 		dc_deinit_callbacks(adev->dm.dc);
 		dc_dmub_srv_destroy(&adev->dm.dc->ctx->dmub_srv);
-		if (dc_enable_dmub_notifications(adev->dm.dc)) {
-			kfree(adev->dm.dmub_notify);
-			adev->dm.dmub_notify = NULL;
+		kfree(adev->dm.dmub_notify);
+		adev->dm.dmub_notify = NULL;
+		if (adev->dm.delayed_hpd_wq) {
 			destroy_workqueue(adev->dm.delayed_hpd_wq);
 			adev->dm.delayed_hpd_wq = NULL;
 		}

---
base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
change-id: 20261216-dm-fini-hpd-wq-e1fa3ba203ef

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


