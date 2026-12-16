Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58499606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 07:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=km5BLZFy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F97511246A;
	Wed, 16 Dec 2026 07:27:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C61911245E;
 Wed, 16 Dec 2026 07:27:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3DCE644085;
 Wed, 16 Dec 2026 07:27:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797406061;
 b=IgQHtwBft7wW6WlQHahckPYgozrSYrmzrUOskRLTf9sm2QoS5B+jf1fGkiRg483Wk8+z
 t9I163cdQjpcD+UjmLSdxe5aW9z4YD3i7mEXEh42YjesL7xTz4tM1QjAvheEORrnQyTiH
 FvdmxtfZ/sIV6fZv23RaKdaIoxqLA4584gYWuTqOxVrKNfIUOoXQtpO/vkEO3JSYkFkEH
 g/ykvV3bWMh98T2gzIFUx0WQmCvjNGD2nRzEP6LXkOAwuxRaGju01gcTdCN7UiWMATlfP
 yLAQsxy5EfJ15p+85GicG/IzaHPsJAvWuLRicZ7+XVhIewH7O0qzqSt9+9jn2WelnHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797406061;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=YyADkdceeV2k2rcYH8OXHZm/bKJWQtwrLHx9I7NM7tw=;
 b=Pmszl8D/QCAK4DNTOyzP8ut1WT8Dl/j4uIYa/eFjvU9TZhZOAbyEXLnGwbQCd2KaXPp+
 nURfkxYR49Mm6+31yWrXYgSgOaiKVup8r5WEyC2ssLjBVIzCW8jyI+QJoyWLnLd0f4l9U
 LULq2DIDBfhVKCzKoNXBh2XMn0hCDC4tHeGwouU+1BmKv+CIG6zm5pnzEjvIDSQ7rA/AI
 Kyte/4r6UhR5uLklKji1OFwINVD81+WK/xxua1FrBXDsrprsJZy95IQuuM3b3+wGuMils
 Q7/o3EsctZLRWFcD5cx5cvJkIA6kEWB5V/UhH8yiFLGAJSZgiRSzq0nkZ1xdAG2DQjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 661E71F01569;
 Wed, 16 Dec 2026 07:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406061;
 bh=YyADkdceeV2k2rcYH8OXHZm/bKJWQtwrLHx9I7NM7tw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=km5BLZFyOSDJYsNiCnhZPs7Lwcl98oKMItDpZwMe0IIavVj2zk343GWWx5DUOoYyD
 YTudnFJqMn2rCKg9SO4Pi4bN1njKzx+ZcZSGHrqy7IqqagfDdJyzCvwf3oHBrP8NrX
 UdUHUQPlBMiu0mt2tp5sZ8si+Xc4TfkM5J5tC39cPbxfzhfid9TsMF/8TuwwsIGaXo
 oV+bfAUD0Ia3kEhJnjoWms2vvRNmuKxbVh9+h2rd9WNoNePFYj13KisSVjoZoJV/Yd
 s0s11DUU1lmHSwwmtc/FeeHpXHcbJ2tXd8Gtv4DM9EZyTsVrRCffvK62ttf2s/H7au
 pZLl+jkEIUqpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EA6DD5454B;
 Wed, 16 Dec 2026 07:27:39 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 10:26:53 +0300
Subject: [PATCH v3 2/3] drm/amd/display: Don't queue FRL status polling on
 a NULL workqueue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-frl-polling-wq-teardown-v3-2-b874cd1bc668@protonmail.com>
References: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
In-Reply-To: <20261216-frl-polling-wq-teardown-v3-0-b874cd1bc668@protonmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Fangzhi Zuo <Jerry.Zuo@amd.com>, Chenyu Chen <chen-yu.chen@amd.com>, 
 Bhawanpreet Lakha <bhawanpreet.lakha@amd.com>, 
 Alex Hung <alex.hung@amd.com>
Cc: Wayne Lin <Wayne.Lin@amd.com>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797406057; l=1423;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=k/Z0O4/7cRZuwEXHtfcG0yoXZObmCHkoHwZyohiNQFU=;
 b=VUfWVPh4L0GTW3IzKCvA0Lkizs+YOwB+DvqL9EAQaYN2Hib0N+iExEF7gTU2qU79JiP2V4fEO
 ymJeVHPLyFxA6EZaR1Wlgg0Fvq4KlJM4hPskNfLH3GO0BI9sy0jRbEo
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

If create_singlethread_workqueue() fails in amdgpu_dm_init(), the
driver only logs an error and continues with
hdmi_frl_status_polling_wq set to NULL. The next atomic commit whose
state contains an HDMI FRL stream then passes that NULL pointer to
queue_delayed_work(). When the 200ms timer fires,
delayed_work_timer_fn() dereferences it in __queue_work() and the
kernel oopses in softirq context.

Skip the polling when the workqueue is missing. FRL link status is then
not polled, but the display keeps working.

Fixes: 5c9b8b27a883 ("drm/amd/display: Tie FRL support into amdgpu_dm")
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 0d74bcc32029..b3a51bbd9715 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -5069,7 +5069,7 @@ static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
 		}
 	}
 
-	if (frl_stream_found) {
+	if (frl_stream_found && dm->hdmi_frl_status_polling_wq) {
 		if (queue_delayed_work(dm->hdmi_frl_status_polling_wq,
 				       &dm->hdmi_frl_status_polling_work,
 				       msecs_to_jiffies(dm->hdmi_frl_status_polling_delay_ms)))

-- 
2.56.1


