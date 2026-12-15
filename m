Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAB5606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 09:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nsbnw/dd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2F6910E079;
	Tue, 15 Dec 2026 09:32:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24FCF10E079;
 Tue, 15 Dec 2026 09:32:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2347460600;
 Tue, 15 Dec 2026 09:32:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797327125;
 b=vNHRyhIavidJs7Cv/sgrg4So+W3JqRXixGw3A9lufU9KJYPq2oBkdhPiFfiESgAXckND
 EY9o2HiTsBhs1GPT8YVSgg+Q4YbcJG6cd0INoAKZ31bbqbBdTd3R8bvWbniEiDaZjgxVd
 nFhGeSyD7XX3eOU4WPnw93krdDbSiKIT0ddRx7uIVcQ/stXUlaKpTbzbSZr6VuQheexnn
 R7I3XIfvmUCEr7717DxTG7NGZgJAphdeWswGBZjmUJQNrZXp4GvEk1Gi2AgIs+sLXPYAG
 v69WEmqMn4EtekeWwH8glaj+lCgfCyo3jNVafcQ/duInY1lnsr1+cOhOaoFcKuQ2s2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797327125;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=snrQRxnnmIXpCkfnbbF0gwz3ftmLGXRMViP3JUpHhV4=;
 b=CgA5gCK45/+aZgez0/IFOm/DafDb7SHGXHU1QbXv60ONViRkMoP/nLdIBnWOyhXOK+CZ
 Tsk7DHPgkeXSPQMyjrCVjHBefQnN8mgfkXT5sEwWsPBZ85RZfN5sN+LkN5Dcfik1YsBiA
 49IVOUeT7XIXGvntgDs8ar8ZgNk1LD+a3JLnP47UaAUSoBkOFaQZSgcOvnXcVBHM8pvEd
 ZQCm/4MAYdwvKtHgm05P5aSpPbxt1846gEH9f0B8bWr7mND3sfrF2v3+oFUvAVDobMHVp
 sW4WYdqQhLh4FIcbQ1+gtpAE9DOTQg9EBY3oFJaHpuXO1dU2X/m0/qdHw4wnjNzx5gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2A5081F00936;
 Tue, 15 Dec 2026 09:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797327125;
 bh=snrQRxnnmIXpCkfnbbF0gwz3ftmLGXRMViP3JUpHhV4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Nsbnw/dd+EamxV5WoB+Y9j7AjVqUtjUdNdoWrJRYfR4PIiEwT5qxPGIgWeiimRqOr
 vM7wyeVo71zdj85EGwUe0YacWyUzgtjKxVDFgOkHgR0AFoKagtK0vN/fclecHWFyuY
 sinobumq5Bs1tC0hpXcPqjnshq82Yr8p7UoucI+LbOU6ZpclAHuAiG0cI/TrqpELcx
 GY8u7sZAyKKwWyBfwADsbbUwjrHqB00u+F52zw+s7aQ8WduPoKWt0mL/THLA5Go904
 a11YcboUnx8uhaQjF4eZdcP/FMtH2uwvZuktQ7Zxld3EPLQFaxhWfZJQvuDNHjDs+A
 DA8+DKUrGP0Ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7D2B654080;
 Tue, 15 Dec 2026 09:32:04 +0000 (UTC)
From: Joshua Horne via B4 Relay <devnull+hornejd.etsu.edu@kernel.org>
Subject: [PATCH v5 0/5] drm/amd/pm: overdrive support for smu8 (Carrizo/Stoney)
Date: Tue, 15 Dec 2026 04:30:42 -0500
Message-Id: <20261215-smu8-overdrive-v5-0-e67f37990220@etsu.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WQW07DMBREtxL5GyPf+JkIIfaB+HDia2raNMVOL
 FDVveMkEhQqPke659gzZ5IwBkykrc4kYg4pjMcS5F1F+p09viINrmRSs1oBAKdpmA0dM0YXQ0Y
 qamYs11I5qUmBThF9+FiFzy9bTnP3hv20WJaLXUjTGD/XFzMsd//KM1BGteKe6c753jZPOKX5H
 t1MFnfmP3TN5A3NCy2UaZi1AAr1H1pc0cBuaFHoWngNHqwDbq/oy1Ys4vtcBpu2tmTAlOw6WFs
 9/Nam/rCnh3Hczyda5qG5pkAFGuYk60tz9S1/XCbqbELaj8MQprZSAgw46Y3oJFjuDeu0Utpiq
 WYacAjGSuya8q3LF+u/NjnPAQAA
X-Change-ID: 20261113-smu8-overdrive-4208a3756d57
To: Alex Deucher <alexander.deucher@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>
Cc: =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Melissa Wen <mwen@igalia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Joshua Horne <hornejd@etsu.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797327123; l=6136;
 i=hornejd@etsu.edu; s=20261109; h=from:subject:message-id;
 bh=dV6kxBLhquBEbYhPiJVIRqdwcMwWxODJIOYiaqcSCcw=;
 b=1S1c5WwAkxSI35MY2uACg+pnJwwEeJi9ccDogo3P1kQf1B1XlTfar4cQzqaYXOtoxwyFn0PWb
 uQ3dePB+KahBmKVaikZckUHYw9U7h0Ee9aHMvnBmp5iQ/U/qkfxjiRN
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements pp_od_clk_voltage for the smu8 backend, so the
graphics DPM levels of Carrizo and Stoney can be underclocked and
undervolted, or overclocked where the VBIOS declares an overdrive
limit. It uses the existing smu7 format, so no new interface is added,
and stays behind PP_OVERDRIVE_MASK.

smu8 uploads two voltages per graphics DPM level: GfxVid from
vdd_gfx_dependency_on_sclk and GnbVid from vddc_dependency_on_sclk.
The series only edits GfxVid. On the A10-8700P, editing it moves the
VDDGFX voltage the SMU reports (SMUSVI_GFX_CURRENTVID); the BKDGs
(50742, 55072, table 9) put VDDGFX on its own SVI2 port, separate from
VDD and VDDNB. GnbVid keeps its VBIOS value. The allowed range is the
GfxVid range of the enabled VBIOS levels, so nothing goes above the
highest stock graphics voltage.

Of the other APU backends with overdrive, cyan_skillfish also edits the
voltage (OD_VDDC); smu10 (Raven/Picasso), renoir, vangogh, yellow_carp,
smu_v13_0_4, smu_v13_0_5, smu_v14_0_0 and smu_v15_0_0 allow clock edits
only. I can send a clock-only version if that is preferred.

The series applies on top of "drm/amd/pm: keep smu8 sclk level lookups
within the table" [1], which is a fix on its own. Patch 1 fixes the
existing clock table upload and does not depend on the rest. Patch 2
keeps the level lookups within the levels the SMU enables, which
matters once overdrive can lower those levels.

Known limitation: DCE 11.0 reads the sclk levels only once, so after a
large underclock its bandwidth calculations still assume the VBIOS
clocks. smu7 and vega10 overdrive have the same issue on DCE 11.2/11.22
(Polaris, VegaM) and DCE 12.0 (Vega10); the fix belongs in DC.

Tested on an A10-8700P (ASUS X555DA) with v2 of [1], on a kernel with
KASAN, UBSAN and lockdep: underclocking, undervolting, invalid input, a
commit racing another writer's edits, and S3, with the SMU enabling six
and all eight of the VBIOS sclk levels; traced SMU messages never named
a level the SMU had not enabled. This VBIOS has no overdrive limit;
with firmware patched to set one, the top level ran at 847 MHz instead
of 800 under a short GPU load. Stoney is untested;
Tested-by from Stoney owners would be welcome, or the series can be
limited to CHIP_CARRIZO.

Changes in v5 (after the Sashiko review of v4):
- New 1/5: check the PLL divider lookups of the clock table upload
  (Sashiko)
- New 2/5: search only the sclk levels the SMU enables, so a lookup
  never selects a level the SMU does not enable (Sashiko)
- 3/5: keep overdrive disabled if the SMU's sclk level count is invalid
  (Sashiko)
- 4/5: refuse an edit whose PLL lookup fails instead of keeping the
  unrounded clock (Sashiko)
- 4/5: check only the enabled levels on commit, so that the VBIOS clocks
  of the other levels no longer block a commit, and refuse a changed
  clock equal to one of them (Sashiko)
- 4/5: never send a SoftMin level above the SoftMax level for the
  bootup clock (Sashiko)
- 4/5: keep a commit pending if the clock table upload fails
- 5/5: say in the kernel-doc that there is no mclk range or "m" command
- Based on [1]; the cover lists it as a prerequisite so that tools
  apply it first

Changes in v4 (after the reviews of v3 by Timur Kristóf and Sashiko):
- Dropped v3 1/4, which moved smu8_populate_umdpstate_clocks(); 2/3
  declares it instead (Timur)
- 1/3: read the levels once, after the first clock table upload, so a
  resume keeps the user's settings (Sashiko)
- 2/3: upload the levels as checked by the commit, not later edits
  (Sashiko)
- 2/3: name the dependency on [1]; explain why two levels cannot share
  a clock (Sashiko)
- 2/3: drop the claims that a level switches to its new clock the next
  time the GPU enters it and that no other backend forces a level
  change (Timur)
- 3/3: drop the same claim from the kernel-doc (Timur)
- 3/3: say in the kernel-doc that a clock is rounded down
- Cover: what GfxVid and GnbVid drive, which other APUs have overdrive
  (Timur), and which DCE versions share the known limitation
- 1/3, 2/3, 3/3: corrected and trimmed comments and commit messages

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
the test scripts on my hardware. I reviewed the series and the test
results, and I am responsible for it.

[1] https://lore.kernel.org/amd-gfx/20261210-smu8-sclk-lookup-fix-v2-1-4e80d50c1116@etsu.edu/
[2] https://lore.kernel.org/amd-gfx/179481705669.12281.9149615824591242380@etsu.edu/
v4: https://lore.kernel.org/amd-gfx/20261210-smu8-overdrive-v4-0-24f71f1ad13a@etsu.edu/
v3: https://lore.kernel.org/amd-gfx/20261205-smu8-overdrive-v3-0-46890aa116e7@etsu.edu/
v1: https://lore.kernel.org/amd-gfx/20261113-smu8-overdrive-v1-0-763f07bdfca9@etsu.edu/

---
Joshua Horne (5):
      drm/amd/pm: check the smu8 clock divider lookups
      drm/amd/pm: keep smu8 sclk level lookups within the enabled levels
      drm/amd/pm: show the smu8 overdrive sclk table
      drm/amd/pm: allow editing the smu8 overdrive sclk table
      drm/amd/pm: stop disabling overdrive on Carrizo and Stoney

 drivers/gpu/drm/amd/pm/amdgpu_pm.c                 |   7 +
 drivers/gpu/drm/amd/pm/powerplay/hwmgr/hwmgr.c     |   1 -
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.c    | 411 +++++++++++++++++++--
 .../gpu/drm/amd/pm/powerplay/hwmgr/smu8_hwmgr.h    |   9 +
 4 files changed, 398 insertions(+), 30 deletions(-)
---
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
change-id: 20261113-smu8-overdrive-4208a3756d57
prerequisite-message-id: <20261210-smu8-sclk-lookup-fix-v2-1-4e80d50c1116@etsu.edu>
prerequisite-patch-id: 6f06b1cdf712885fd75b99d6ffaf17a42d9d7455


