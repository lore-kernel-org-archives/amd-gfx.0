Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB7460A2611
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMv49OSY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF8FB10E20A;
	Thu, 10 Dec 2026 10:02:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B671F10E20A;
 Thu, 10 Dec 2026 10:02:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B5460625BC;
 Thu, 10 Dec 2026 10:02:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796896969;
 b=HG0njFB4++2ExwXowI24Fipa0i/2kll5t6nWu1UWaIGK8qbnhNGAqu9OvLlQs39jTj2z
 yl+JUkGpvgMFcFjf4cBqSp6Rfe+5CLVc1mTwMj+611sa7q+hCxlzQN6Oodr8NrlCQHLU7
 W1AotENZ6+UH0TI/ef33qBGEhwZZ7AQiISHnnsG68evJaOdQs5dPuMsaR+JER5mAnj5Zb
 bclP+GU+ycgTQhAhBfQwEDgVp8ijWbSScItR5I02yRxk8UOoIov3GHiDc52Qp+lGYk2wA
 ggv8Gi+BfVWenrBeanoNLFTUVuPffxnxmixSu0rzhzTL2y0ppZyO8C2I0NAvjEY7ktA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796896969;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:In-Reply-To:
 References:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Z/E8eBy00ozoBTl1x+O9nG63z2U/ucHleaGbGcg/0ZY=;
 b=MWIPRIfKikh8SLh2BeRoYT/SVpuaX7p+1031uQ/VmVf/bH5Gngep14MUifKE+2wFWnnS
 gDcYqXzuFB9rLL16ERNDHopPQ/Ml2G2sH7BraLv8DX3ONxUxjtmOcp/30bN/HBNdj1+34
 baVwW9mJA5eJBkoAL3WZKMOnmEvYDZ1QTALfyncyTmkYIIdzOA169O1CtteRvokiPcCQU
 g/qMQRVeyRsaSKxt/94dmiZaKYmsQIU7sPtEnFmkGLCVAlmRI9QMOf53UqRFEsGpcG3Vi
 CtRGLxuWvnOiNKIAPoqDXCjL0h70lzikveY89Czp6BCjgGbML7BxpSh3cIEusV+9/ZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A26251F00A06;
 Thu, 10 Dec 2026 10:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796896969;
 bh=Z/E8eBy00ozoBTl1x+O9nG63z2U/ucHleaGbGcg/0ZY=;
 h=From:Date:Subject:To:Cc:In-Reply-To:References:Reply-To;
 b=QMv49OSYSMh0FNWtrjLBXrc8/iflta0wUdqlN+3bG4KknvjUnaL6nWR2MPs/NPFLt
 1xBcYokxNXZKZNoWDWUxORzyuec14xu83U/oDckIyrraOSPdbq1fGCyHlV/W+T7n/+
 OggMZX8WWtzS+zL44cPCJyrdu/IkHJoB0rSVaSUWQ2EZctczv8FHMRrIP8e7p7Njhz
 sOBg0wDjbt2N++V6He0x/rwM6AY9+V7xk23Xesi4gbCoZQsC5xctpE8sOdBbvJswWC
 4SCKRjdalEDbcKr2d29LosGTypTr5eexWtTHBpiFbPYi8lqnsJfeuNlfivGtYJ023m
 tGsH7tgJMgGOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F2B7B51EDB;
 Thu, 10 Dec 2026 10:02:47 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Date: Thu, 10 Dec 2026 05:02:47 -0500
Subject: [PATCH v2] drm/amd/pm: keep smu8 sclk level lookups within the table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-smu8-sclk-lookup-fix-v2-1-4e80d50c1116@etsu.edu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBCFr0Jm7Zi2/AiuvIdhoWUqFaSkQ4mGc
 HcLHsDl9/Le+xZg8pYYzskCnmbL1g0R1CEB3d6GB6FtIoMSqpBK5MivUCLrvsPeuS6MaOwbTZo
 boaqsKk8EcTp6ivF+e61/zOH+JD1tX1ujtTw5/9m9s9x6fxSzRIkki6jSlKWZvtDE4UhNgHpd1
 y+H8I9kyQAAAA==
X-Change-ID: 20261205-smu8-sclk-lookup-fix-f35f0294987e
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
In-Reply-To: <21994ba70a617f860fb373d348e559ab7b3a0dfd.camel@gmail.com>
References: <21994ba70a617f860fb373d348e559ab7b3a0dfd.camel@gmail.com>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796896967; l=2590;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=OfqXx2vAjBapF8+1aP1skUfaUMXzDhH5ZG6E+CFbmN0=;
 b=8611WZjRtFnDBZJTwd6UwzjxFhYNHG/e9Sb/r8DgBFCXwNgRoC7hXdrOxoIhOqRcHR40H1Dr3
 UIgBAJzaHI2DJGymArQQGzW6nXxZkqs6N8fe3A70XdfGv4BpJQ5Zmfl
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joshua Horne <hornejd@etsu.edu>

smu8_get_sclk_level() returns the table size for a minimum clock above
the highest level and -1 for a maximum clock below the lowest level,
and the callers send that to the SMU as the level index.

This happens each time DPM is started, at every driver load and resume:
smu8_program_bootup_state() looks up the boot engine clock from the
IntegratedSystemInfo table, which can be below the lowest graphics
level (200 MHz vs. 300 MHz on an A10-8700P), so
PPSMC_MSG_SetSclkSoftMax is sent with 0xffffffff. Applying the
performance level sends a valid limit right after, which hides it.

Select the nearest level instead.

Fixes: bdecc20a986b ("drm/amd/powerplay: add Carrizo dpm support")
Signed-off-by: Joshua Horne <hornejd@etsu.edu>
---
v1 was patch 1/5 of the smu8 overdrive series [1] and was then sent on
its own.

v1 was tested as part of that series on an A10-8700P (ASUS X555DA),
and v2 with v4 of the series. On that machine, after a resume, 6.18
sends SetSclkSoftMax with level 0xffffffff for the 200 MHz bootup
clock; with v2 it sends level 0.

I used an AI coding assistant (Claude Code) while working on this. It
found the bug, wrote the change and a draft of the changelog, and wrote
and ran the test scripts. I reviewed the change and the changelog, ran
the tests on my hardware, and I am responsible for the patch.

Changes in v2:
- Use clamp_t() instead of casting the table size for clamp() (Timur)
- Drop the comment that restated the clamp
- Drop the sentence on the display's minimum engine clock: DC already
  rounds it up to a table level (Timur)
- Say that the bootup lookup also runs at resume
- Link to v1: https://patch.msgid.link/20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu

[1] https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9@etsu.edu/
---
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
index 5a3f697a37a2..5f0e79b32dfc 100644
--- a/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
+++ b/drivers/gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c
@@ -123,7 +123,7 @@ static uint32_t smu8_get_sclk_level(struct pp_hwmgr *hwmgr,
 	default:
 		break;
 	}
-	return i;
+	return clamp_t(int, i, 0, table->count - 1);
 }
 
 static uint32_t smu8_get_uvd_level(struct pp_hwmgr *hwmgr,

---
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
change-id: 20261205-smu8-sclk-lookup-fix-f35f0294987e



