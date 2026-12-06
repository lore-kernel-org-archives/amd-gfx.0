Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCC0606A31F
	for <amd-gfx@archiver.kernel.org>; Sun,  6 Dec 2026 04:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3gIe4Sc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED96010E060;
	Sun,  6 Dec 2026 04:52:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14E8810E060;
 Sun,  6 Dec 2026 04:52:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9ADB434A9;
 Sun,  6 Dec 2026 04:52:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796532741;
 b=cF1FHStBxQtHGFsqjrrpHV2dfYMLV1PHoGXuflyrXCzwpeNJuBLfe7kGdDOGqB25w2oN
 euwVQeIPaprSAq7g802Nrn3YWQxj/r5+xoPdz+FsdjyevYesscC+BA+WMAJiGTDhNZaBk
 5taiFSUltyvCrdOoRcGzRMY+mvoxXPQkFPEIVxCz/7M51VQzit2AoLk1bbfGwdQzsSEY2
 NbcS4XmWcoort3CSFFNX5S2DxMrIwH1xJi7urCpmE+fJrOXwwtp2U1RyCgpXPIndw/bsx
 WrQmtVFlhVOaKdCyg/inHsvE8yZVx3r9Q6iQdY/Kv/Bw6AsM2K+L12pjBl5dG1O/VKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796532741;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=GIy2BEtByOoLAR5npFIfEGYcP22I/QfmvLoPrUzwBJI=;
 b=1JIco6QZ6wZKQuZN/7f7X2P9I/srVWzvg+/bVnL1IYg+iOjvKWKfrTTPS9bLQssbflhA
 kYJ9K4bwI3B5H7l2zcv8nPgV+gUpqw4MKfH+8RnW4bg08miw5PpIgubf/BHvj1L/1fB7C
 jQlCoq0LFqVdly3tluTwxq+yAeO81dyXJGbtwVF+uLo50iilE/uuG9rhwahqKxmS/atJK
 JX8Rft0zP8MzABBEARIYh+xq1n9R/CiRQcZ5RlqzeHkvWMnfmZiAB8g/+Hd9eZGk1jhqh
 OVj5hngdDFM0SkHUR6H52q5gvJIcd0RxFBObATT3TOU06nS/OdzVQSa3+ao/Ty1/zBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DDDD81F0092B;
 Sun,  6 Dec 2026 04:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796532741;
 bh=GIy2BEtByOoLAR5npFIfEGYcP22I/QfmvLoPrUzwBJI=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=e3gIe4ScToqZfh097dUXZgV4k0Y5hf9wmvTrNbZ2CxHLO3lcC/zKM8hvSz1cS5fX5
 R6O48veXJIMRHcWtBHOdowlaBWu8sa0wMJ06ktGXjHFfxJiTMiAgX9nNbY3b0Ha6gL
 Hr1tU8kKaZ3VO/32KpzirHaAfWjSFfHwqk+isEw88/Cn9NVa29jBIuuW98EIiRZEt+
 sW68UbteX4v8Smg5nigGKzibLPO0zUeD1G5OirEKJMyujJsCcQaRr3/iRgeFY2h/HN
 2bVtP/BrdDhtAxW7ibWonJ3vysS+Ud6fPe+q7J8B8y90ZHbtGHCOxKX3ofE61JvYFZ
 RCtwLty2YhOPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 423E7505E1;
 Sun,  6 Dec 2026 04:52:20 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Subject: [PATCH v3 0/4] drm/amd/pm: overdrive support for smu8 (Carrizo/Stoney)
Date: Sat, 05 Dec 2026 23:52:03 -0500
Message-Id: <20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU1LhaIr72FYQDvImAimQxsN6
 d0tuHb5kvffX4HREzJcihU8RmKapwz6UIAdu+mOglxmKGVZK6W04GdoxBzRO08RxamUTadNVbv
 KQB69PA703oO39scc+gfaZatsxki8zP6zP0a1eX/jUQkpTK0HaXo32O58xYXDEV2ANqX0BbjCS
 L29AAAA
X-Change-ID: 20261113-smu8-overdrive-4208a3756d57
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796532739; l=3200;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=O/bmGRNUN+DPT9LaK44xHhbimGR0L5BDsADd4pko3mg=;
 b=C1ynudDN6Ie+ajBMWibkXGJefjHpLsCITTVxL9uYp6a6SwyCduSqW/Alt2zEH4xmWeFk3AGZA
 rii2pvFieOAAh+BZzXXbT9VqlmImVNfDIQZxY5w+XuYzjlhPuLrvN1V
X-Developer-Key: i=hornejd@etsu.edu; a=ed25519;
 pk=HNOtiwerBbrJhfhzLHLxj3GDsUH9udRXflqnaI8sQmQ=
X-Endpoint-Received: by B4 Relay for hornejd@etsu.edu/20261109 with
 auth_id=1469
X-Original-From: Joshua Horne <hornejd@etsu.edu>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements pp_od_clk_voltage for the smu8 backend, so the
graphics DPM levels of Carrizo and Stoney can be underclocked and
undervolted, or overclocked where the VBIOS declares an overdrive
limit. It uses the smu7 format and stays behind PP_OVERDRIVE_MASK.

The voltage is GfxVid, which drives the separate VDDGFX rail; the NB
rail is not touched. The allowed range is the GfxVid range of the
enabled VBIOS levels, so nothing goes above the highest stock graphics
voltage. Earlier APU overdrive support is clock-only; I can send a
clock-only version if that is preferred. Patch 4 documents in the
kernel-doc that a committed level takes effect the next time the GPU
enters it.

The series is meant to go in after "drm/amd/pm: keep smu8 sclk level
lookups within the table" [1], which was patch 1 of v1 and v2 and is
now sent on its own. The series applies and builds without it, but with
the highest level underclocked below the display's minimum engine
clock, the SclkHardMin lookup returns an index past the end of the
table, and that fix selects the highest level instead.

Known limitation: DCE 11 reads the sclk levels only once, so after a
large underclock its bandwidth calculations still assume the VBIOS
clocks. smu7 and vega10 overdrive have the same issue on DCE 11.2 and
DCE 12; the fix belongs in DC.

Tested on an A10-8700P (ASUS X555DA): underclocking, undervolting,
invalid input and S3. This VBIOS has no overdrive limit, so
overclocking is untested. Stoney is untested as well; Tested-by from
Stoney owners would be welcome, or the series can be limited to
CHIP_CARRIZO.

Changes in v3:
- Sent the lookup fix (v2 1/5) on its own [1]
- 3/4: removed two redundant comments
- Rebased onto amd-staging-drm-next

Changes in v2 (only 4/5 was resent [2], after the Sashiko review):
- 4/5: resend SclkHardMin after a commit
- 4/5: keep the exact clock for a level's VBIOS clock and the OD_RANGE
  limits

I used an AI coding assistant (Claude Code) for this series. It wrote
the code, the changelogs and a draft of this letter, and wrote and ran
the build checks and test scripts. I reviewed the series, ran the tests
on my hardware, and I am responsible for it.

[1] https://lore.kernel.org/amd-gfx/20261205-smu8-sclk-lookup-fix-v1-1-e16f35ce434c@etsu.edu/
[2] https://lore.kernel.org/amd-gfx/179481705669.12281.9149615824591242380@etsu.edu/
v1: https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9@etsu.edu/

---
Joshua Horne (4):
      drm/amd/pm: move smu8_populate_umdpstate_clocks() up
      drm/amd/pm: show the smu8 overdrive sclk table
      drm/amd/pm: allow editing the smu8 overdrive sclk table
      drm/amd/pm: stop disabling overdrive on Carrizo and Stoney

 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 |   6 +
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c     |   1 -
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 325 ++++++++++++++++++++-
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h    |   8 +
 4 files changed, 326 insertions(+), 14 deletions(-)
---
base-commit: 910fd45c4364d29810d0d10e848f8f7ef4e7b3ef
change-id: 20261113-smu8-overdrive-4208a3756d57


