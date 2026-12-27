Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BE6606A326
	for <amd-gfx@archiver.kernel.org>; Sun, 27 Dec 2026 06:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7awFGo6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2930610E352;
	Sun, 27 Dec 2026 06:00:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14DE310E2FB;
 Sun, 27 Dec 2026 06:00:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B1D354182B;
 Sun, 27 Dec 2026 06:00:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798351202;
 b=m5K95Z85BEwtK0hi5BMBlv/Rkcln6Z8HT/ZW/VQ0uHSaIMOcjGYRTwMXSpmy/b11zpW0
 sgabpeNmFOh0iOmutoDfEEnClN1KG+iBiI3PmCHnCOKidaWCLX+5qN9ZGZg2/or32cMwo
 dICinr/gbJ5ArmoWSufm+7jLlZd6pFnqKiWoeXylqKaRiKp8W4UcqEf1iAY/THay29+nr
 XLHa5Edl8hI+PfMPWUC93fUeRXlBf5Y5ASBhY+xZSH9qAZBReW1q6TCrgGfZg0OE05mLB
 Nqb6qrFsk7RWKh4J5qwN7L2AgpZBpwslEc1bsQZPYVvbljEikYXkbBc0oqQmVk6rvxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798351202;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=4od+jC/N4NlpH0uR0vnewYDqnlcewvQDUa6D7M2ZAD4=;
 b=MHIDuBkzLkpNBYCVUJuYcUP1YBsrkhKOIR/4U4TYOy9XEoU71T28MI7XDzsR0HJZsxCg
 630doLDNLcWOPg83sKqJcUXVL/qRk7CBSH8qwboU0QFI5xF204HQVBu+mKuI4cHCOKzfx
 33DICMB+MnkKCDYThKn3IbufouGWtjTNwhLI3Wr8g2T02MXUSJnb++6+bVoEUGF3Al40v
 zGB+uNIg+uSZCHlYMkDKrPDorf4VDgyzFo/HzCTcqCkZTBVY0VuKt7UcSYzwXrR1xDWN6
 qOQVcP6WGkH5Xe1gv/uLnPbyj266lPS6J86iqqokY7hLxBf2Mst9Ievor33BAd6T74g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 818801F000DA;
 Sun, 27 Dec 2026 06:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798351202;
 bh=4od+jC/N4NlpH0uR0vnewYDqnlcewvQDUa6D7M2ZAD4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=b7awFGo6PnrJb39oPh4i1H4zzaSV+qGL9ozm65aWmrlv8qw+OW0XimX6eXb2xxtLS
 j5MJvmQcsB7nrvg66b2edcgUq0WScGk7nzWMj9nCyY6j0WgPYupPfBnHMXUxRjrXGO
 kajGIuK8shqVxwqvhJH+YE/3W+rIH6sJhHHi1tdPTonEOo+y8e/Y+pHN8nB93nVEI3
 LVtpPtsts/wUO2c+TNlSX4Us+JsiqwYuNR2nMYvnyH0WAnUIRw1FwS3u5vkUYczOio
 fEKy/HKnlt6Fd5HyHRgzeCX4hOzV2PKv4GzoCPa4jTwo/C9cE9sxTjneoXBPi4pM3C
 Bnud/zLAbdSJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0790157FCA;
 Sun, 27 Dec 2026 06:00:01 +0000 (UTC)
From: Dmitry Bakhmatov via B4 Relay <devnull+desmitry.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 11:00:00 +0500
Subject: [PATCH v2 1/2] drm/amd/display: Restore flip throttling with VRR
 on DCN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-amdgpu-vrr-flips-v2-1-973f2eac8335@gmail.com>
References: <20261227-amdgpu-vrr-flips-v2-0-973f2eac8335@gmail.com>
In-Reply-To: <20261227-amdgpu-vrr-flips-v2-0-973f2eac8335@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, Dmitry Bakhmatov <desmitry@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798351200; l=2560;
 i=desmitry@gmail.com; s=20261226; h=from:subject:message-id;
 bh=5fFQskmpJxsQei6tHq+4IPlCNXzwgP0FEKcWlx5xirw=;
 b=JSBN8zFQ0byDTw3KyH4x7F7KSP1NyM3F9TdD7V7JYOg58e0pL0TaYnLSyQGD1jJFRr7wXFaaM
 CTAxgMgljfuBxoQW9Sh0t25LgWYwf/bs94LwqPQ/BhF7GySO+pgd7nR
X-Developer-Key: i=desmitry@gmail.com; a=ed25519;
 pk=lJv59z4AIW1AfI0D9dlxK1pliw24aDiWFTmi63+OrQI=
X-Endpoint-Received: by B4 Relay for desmitry@gmail.com/20261226 with
 auth_id=2000
X-Original-From: Dmitry Bakhmatov <desmitry@gmail.com>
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
Reply-To: desmitry@gmail.com
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Bakhmatov <desmitry@gmail.com>

With VRR, a flip that is programmed after VUPDATE but still in the same
vblank does not end the front porch of the next frame early. It is shown
only after the longest frame of the display: after 33 ms instead of 8 ms
on a 30-120 Hz panel.

amdgpu_dm_commit_planes() knows this and waits for the end of the vblank
in last_flip_vblank. dm_pflip_high_irq() used to record that vblank, but
since the commit below it isn't registered on DCN any more. The value
stays 0, and the driver never waits.

Since the same commit, DRM counts every vblank on DCN at VUPDATE, before
it wakes up anyone who waits for that vblank and before the flip event is
sent. Wait for the end of the last vblank that it has counted. It doesn't
have to be one with a flip: a flip that comes right after the display has
repeated a frame by itself gets stuck in the same way.

On a Radeon 880M (DCN 3.5) with a 30-120 Hz eDP panel, flips queued by a
test program 0 and 50 us after the flip event, stuck ones before: 60 and
47 of 140. After: none of 1820 with thirteen delays from 0 to 4 ms.

Fixes: 8382cd234981 ("drm/amd/display: consolidate DCN vblank/flip handling onto vupdate_no_lock")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index ba140812fe..e95cf70871 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4306,7 +4306,17 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			 * on late submission of flips.
 			 */
 			spin_lock_irqsave(&pcrtc->dev->event_lock, flags);
-			last_flip_vblank = acrtc_attach->dm_irq_params.last_flip_vblank;
+			/*
+			 * DCN doesn't use the pageflip irq, which records that
+			 * vblank. Take the last one that DRM has counted there,
+			 * at VUPDATE: a flip programmed after VUPDATE but in
+			 * the same vblank doesn't end the front porch of the
+			 * next frame early, even if no flip has latched in it.
+			 */
+			if (amdgpu_ip_version(dm->adev, DCE_HWIP, 0) != 0)
+				last_flip_vblank = drm_crtc_vblank_crtc(pcrtc)->last;
+			else
+				last_flip_vblank = acrtc_attach->dm_irq_params.last_flip_vblank;
 			spin_unlock_irqrestore(&pcrtc->dev->event_lock, flags);
 		}
 

-- 
2.56.1


