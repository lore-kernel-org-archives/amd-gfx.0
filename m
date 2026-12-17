Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AB1606A32D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwvshSkQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B39C610EFEB;
	Thu, 17 Dec 2026 13:04:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F75F10E417;
 Thu, 17 Dec 2026 13:04:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C49F6255A;
 Thu, 17 Dec 2026 13:04:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E45E1F01567;
 Thu, 17 Dec 2026 13:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512648;
 bh=5XOSXJEjutxbmn0QIJr2tFU0pYErnQLI7rMtlCa0aa8=;
 h=From:To:Cc:Subject:Date;
 b=HwvshSkQUqLuh7KaXda1RFt9Zx4CFI7p/6V/F3GLg0T6m46vV1g42hIzSe3qR0Dst
 Zfohe1uf9KF4VLMVnuvrnKPTKzhS7j18QFi9OWWH0VCU3juOEVH+nPiVm5pjxf24+Z
 0vSSRsPVL/1eawNfHTErW8z0xxzgjM4Rw+28UH4Xo64HH/kQAIdh1coVTZlwt0ZfzE
 cDO8Xp8jMntuG+nW61UD8598k8nuMatx7Hk47LsSBcLFONs2lijPuzio+HjMXZHe22
 UkrwsAJW94u4hjnuKU4SwDzHPb5+pn10p5kotT/ZUUDdNsSSZfrYkh9k1XaAvXKz5D
 YwF1AtWll6BhA==
From: Sasha Levin <sashal@kernel.org>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Rodrigo Siqueira <siqueira@igalia.com>, Jerry Zuo <Jerry.Zuo@amd.com>,
 Alan Liu <HaoPing.Liu@amd.com>
Subject: [PATCH] drm/amd/display: Do not force the connector state under
 dc_lock
Date: Thu, 17 Dec 2026 08:04:05 -0500
Message-ID: <20261217130406.2741120-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a DP compliance automated test that changes the colour depth or
the pixel encoding, dm_handle_hpd_rx_offload_work() forces the connector
off and back on while it holds dm.dc_lock. force_connector_state() takes
the connector's hpd_lock to send the hotplug event. The HPD handlers take
the two locks the other way around: handle_hpd_irq_helper() and
handle_hpd_rx_irq() hold hpd_lock and then take dc_lock for the same
connector, from the DM HPD interrupt work. A long pulse, or a short
pulse that needs a new detection, on that connector while the offload
work is in the forced reconnect, which includes a 100 ms sleep,
deadlocks both workers and with them every later display update.
force_connector_state() also takes mode_config.mutex under dc_lock.

The hotplug event also runs the in-kernel DRM clients. When the fbdev
emulation drives this display and no DRM master is set,
drm_fb_helper_hotplug_event() commits the new configuration from the
same worker, and amdgpu_dm_atomic_commit_tail() takes dc_lock again.

The sink sets the test request, so any DP sink or test instrument that
asks for a test pattern with a different bpc or colour format reaches
this.

Write the test response and drop dc_lock before the forced reconnect.
force_connector_state() changes only the DRM connector and sends events,
which the HPD handlers also do without dc_lock. The response now goes
out before the reconnect instead of after it. No modeset could run
between the two before either, since every commit waits for dc_lock, so
the sink still gets the response before the new mode is set.

Found with slockdep.

Fixes: 028c4ccfb812 ("drm/amd/display: force connector state when bpc changes during compliance")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
index 5b4ff079cd553..7e2779eb755d8 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
@@ -1175,13 +1175,6 @@ STATIC_IFN_KUNIT void dm_handle_hpd_rx_offload_work(struct work_struct *work)
 	if (offload_work->data.bytes.device_service_irq.bits.AUTOMATED_TEST) {
 		dc_link_dp_handle_automated_test(dc_link);
 
-		if (aconnector->timing_changed) {
-			/* force connector disconnect and reconnect */
-			force_connector_state(aconnector, DRM_FORCE_OFF);
-			msleep(100);
-			force_connector_state(aconnector, DRM_FORCE_UNSPECIFIED);
-		}
-
 		test_response.bits.ACK = 1;
 
 		core_link_write_dpcd(
@@ -1217,6 +1210,14 @@ STATIC_IFN_KUNIT void dm_handle_hpd_rx_offload_work(struct work_struct *work)
 	}
 	mutex_unlock(&adev->dm.dc_lock);
 
+	if (offload_work->data.bytes.device_service_irq.bits.AUTOMATED_TEST &&
+	    aconnector->timing_changed) {
+		/* force connector disconnect and reconnect */
+		force_connector_state(aconnector, DRM_FORCE_OFF);
+		msleep(100);
+		force_connector_state(aconnector, DRM_FORCE_UNSPECIFIED);
+	}
+
 skip:
 	kfree(offload_work);
 
-- 
2.53.0

