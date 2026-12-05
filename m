Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4055606A333
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 00:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=JJsv/0dT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7372D113228;
	Sat,  5 Dec 2026 00:51:38 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31977113225;
 Sat,  5 Dec 2026 00:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=zR4Vo4/Pc0dw482FXP12G7X9TxovySghhA3gIY1BkkE=;
 t=1796431892; x=2111791892; b=JJsv/0dTPzpPqVZxS1YnCtgLyRk1j1TC0SEL+/fPV5HpL9s
 ZBgUx5GWA0qhXvfrOpmfrpqb05eMGkUQIxST2Q1ae+Qle2bVvcFGDhdmdirc/I070SmhD37aUpg0g
 VCE3spZXzRLX3PELxe7yrzg9rZldVdq2NU4U1d2viJlIygRoZe4VkMLQiVEq7Yfp0+wYpsS/B7+H2
 7KDKklYv1Gw6UatcsA6biHoKtl70BmqiJ96gqcVrAZ1Ex3aU1yNotmR8qTS32r/i4YH3GYm5e1OKo
 gY3g9wlwab6EXcubbYuUBqeQ4bXDPMDOcxOKGkC4Gqvr1hdayB9qFwaREZcj9XxA==;
Received: from c-73-157-168-91.hsd1.or.comcast.net ([73.157.168.91]
 helo=localhost.localdomain) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <John.Harrison@Igalia.com>)
 id 1xZdzt-00000002KMl-2wze; Sat, 05 Dec 2026 01:51:30 +0100
From: John Harrison <John.Harrison@Igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 simonit.orig@gmail.com, Wayne Lin <Wayne.Lin@amd.com>,
 Mario Limonciello <superm1@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>,
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>,
 Fangzhi Zuo <jerry.zuo@amd.com>, George Zhang <george.zhang@amd.com>,
 Adrian Betschart <adrian.betschart@cinemaone.ch>,
 Alex Huang <Alex.Huang2@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Albert Esteve <aesteve@redhat.com>
Subject: [PATCH 2/2] drm/amd/display: Fix null pointer deref during
 dm_test_i2c_xfer_no_ddc_pin
Date: Fri,  4 Dec 2026 16:49:51 -0800
Message-ID: <20261205004951.404627-3-John.Harrison@Igalia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205004951.404627-1-John.Harrison@Igalia.com>
References: <20261205004951.404627-1-John.Harrison@Igalia.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The above selftest creates a mimimal I2C device which does not have
all the optional extras of a real hardware device. However, since the
patch below, the I2C code was assuming some of that state was present.
So add a check that 'ddc_service->link' is not null before trying to
dereference it.

Fixes: 8525c0e879da ("drm/amd/display: Route connector DDC over AUX for native DP sinks")
Cc: simonit.orig@gmail.com
Cc: Wayne Lin <Wayne.Lin@amd.com>
Cc: Mario Limonciello <superm1@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>
Cc: Fangzhi Zuo <jerry.zuo@amd.com>
Cc: George Zhang <george.zhang@amd.com>
Cc: Adrian Betschart <adrian.betschart@cinemaone.ch>
Cc: Alex Huang <Alex.Huang2@amd.com>
Cc: Ivan Lipski <ivan.lipski@amd.com>
Cc: Albert Esteve <aesteve@redhat.com>
Signed-off-by: John Harrison <John.Harrison@Igalia.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index 85f00040c988..5f8b4ee582e7 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -3445,7 +3445,7 @@ STATIC_IFN_KUNIT int amdgpu_dm_i2c_xfer(struct i2c_adapter *i2c_adap,
 
 	if (!i2c->oem) {
 		struct dc_link *link = ddc_service->link;
-		struct amdgpu_dm_connector *aconnector = link->priv;
+		struct amdgpu_dm_connector *aconnector = link ? link->priv : NULL;
 
 		/*
 		 * DDC to a native DisplayPort sink is tunneled over the AUX
-- 
2.43.0

