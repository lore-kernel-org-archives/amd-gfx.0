Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF390606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 17:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0arNtWz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 870E710F84F;
	Mon, 14 Dec 2026 17:05:59 +0000 (UTC)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com
 [209.85.128.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A94C410F847
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 17:05:53 +0000 (UTC)
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-8b4f4095a7aso34882387b3.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 09:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797267952; x=1797872752; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IOsndkAnyU/4PVcLF4BinlesbLTj+cq+m5oFi/lyALE=;
 b=O0arNtWzYJOKDmIFUAnk2EmO/v0+tJJwoia3MkAJuJINUXlwEr5z9ZxHm/Y9TLo+oj
 odQ7ekVAepeSn3QBGH5sBLAKbJoWoHUPwqYStNW2j/pV6Y0XowXy8rg8x9QU8InT4ZY9
 GeoL8wm335w55azo1QIE5cAiJTf8USnUGsis4oaM2d+5n69Uki1//QVEslkXu9oIVGbn
 6zTz/DdzNPgdntx9VHVzD0Wulm1KS7uQVyXJ97MMIWTSfDF0JYB1Jg4VxIjQ7FJoCY63
 nkdG8BitgEcyziNy0R2zYXRJyazQGOKzRARvcvRWoXQ5MEE2WWNNX9bT1mTaJDw8fqOl
 IOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797267952; x=1797872752;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IOsndkAnyU/4PVcLF4BinlesbLTj+cq+m5oFi/lyALE=;
 b=DDq+tSjddqNgs1I6CxGm7JmmTeGF30PZn+SGaMyh8WmtWXNS2ZjbmcgE08okR/bMdn
 qBrDxkIWvNITUMiHNtKDDy+7yrOb3TzMybjSMni7hnuWy1ACdiSaCf2sMDd63mEDWfLT
 +DZZnz1G9LTyNIjZVZKWkyqq1ijAt12EX+U++MECKN5l6tMAUKYqs5nc1KV2jdlYVoBZ
 s0B8W68HmipkkB9p5Vd5mljS84BEEq6ueyRw82urebbIODBrriiKfqE+19vMMwWHIzbZ
 5vo4mSsxG1Bb+hRTZi3GDGrhGTtMePHFHVl4Z7tYPjEw3tZS9Qm8OEP2cjyKHbUvyYeF
 u6Mg==
X-Gm-Message-State: AB4q+uHL84euGKO/AmBX4VZ/tR/dmZoO34p7VgEW+0hrsKEBK/8KInXw
 iaAWg+m3pzcCaAnB/hP8TjF9773YUbDxHplme1EzqLN4nngzAWrBWV7R
X-Gm-Gg: AZFdTZd2eqMOwI80h9aYlJK5+bzGXPmlejp2cRB6gA2lnI2r8HVTuBwDbtpVdMts+zC
 J0grolck3xASLwfeqzfkeHOZpKZDBuH+CyoYxNscyspjpBeINXl0SJEFnH2eXi5HpNWaioIKdQR
 wF8SbrGMO7vrMpCCgugoW1DaoYl1Li2CnaN62s4+ZnFLwlvk2ZZ8NsK3pXfN0DHFksBvAXmXzRY
 MbYVMIdjbPlf2qiCiRBLvXu8vxpym4xdFk+gyN6+NyJdRwvjkZ7e30KxP6XTdseflPHUAU+w0V1
 QHbSR7U8s5ryZRljiXMM317dYpAPJAlgiqEK4nhRyuz10VJy/ET4IRR7iGuFBZuX6t395i6T69a
 f88SWkOcZ/0XjLpke1C/9G2qp+GopWhTCBMA8yq/9bAcqvZrRu615nS5DB9tZELqz8gARZmjGKq
 FXJ0F9j9TkX0+6Op2qblSLyPo7iXz6eyFI817Y367eatgRht3UwQP4lpfqKSsJfb7CG7N8soZ9z
 GarYzzvY2FHTNM/VrqE9K1cUb1oC8znY8IAFBH/+Cjsw+ohPfDQHbt6lyUJ4PQbSxHluhBM7zjS
 ON0gSGTOCw7OFjjcJAX8KD10JuciZOAmplMljpY4cMZ1nin2Yd91yVbKkH1jJv5o7/Mz138KgC2
 s737icSWHfWsdOGG9eM/16oeMDLTGF6/3aqFh4AgWpw==
X-Received: by 2002:a05:690c:f09:b0:8b0:d9ff:4f74 with SMTP id
 00721157ae682-8b7727b57cemr44308547b3.42.1797267952232; 
 Mon, 14 Dec 2026 09:05:52 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b845212sm27113167b3.32.2026.12.14.09.05.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:05:45 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v4 0/3] drm/amdgpu: devcoredump and reset fixes
Date: Mon, 14 Dec 2026 12:05:44 -0500
Message-Id: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OTWrDMBAF4KsEratWGvmnzqr3KFlImrEtqGwjJ
 SIh+O4dpxRModkIHsP7nu4iUwqUxfFwF4lKyGGeOFQvB+FHOw0kA3IWoKDRWr9LG3FYLhKp+Dk
 RXuIi+3ClLJXplakAvbIguL4kehy4/Xni7Gwm6ZKd/LiB7Lxhir/eRNfz1hpDPs/p9vhP0Vv3Z
 5qf/6eLlkrWXd8AWOjapvsYog1fr36OYpsusIO0egIBQ5qw9oYI28b9hcweqp5AhiFoHbpao69
 tv4fWdf0GcHKvBHgBAAA=
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4538; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ivy91iDlNBKziMbsYxbPKftEEaMzQe+xFTnzsThvMaQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVFF9U2vKm+wV99zMovrPxcNAdu2OOfl1X9hzWO2fwa
 3e2c69tx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFyT5cTI0C+hkurPXb
 3t/aRtIdHH7+bIzMjlZFoi+mr2o5dS011e5DIyvP++u6a4iGtu33nJ/NWFedbbT+ZrF27nWz9/S
 ndHjtRlBgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, mapping placements with no CPU view or that are registers,
and keeping interrupts disabled while reading a large IB from CPU
invisible VRAM.

Patch 2 waits for the reset that follows the hang to finish before the
devcoredump worker reads the IBs from VRAM, instead of reading the BAR
and programming MM_INDEX/MM_DATA of a GPU in the middle of a reset.

Patch 3 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v4:
- Patch 1: read VRAM 4 KiB at a time, since the MM_INDEX/MM_DATA
  fallback keeps interrupts disabled for the whole call, and within
  drm_dev_enter() of the device the BO belongs to (Sashiko).
- New patch 2: wait for the reset to finish before reading VRAM for the
  devcoredump, skip the read if another reset started or VRAM was lost
  since the hang (Sashiko).
- Patch 3: drop the enable_mes check in gfx_v11_0_cp_resume(), since
  gfx11 always uses MES (Alex).
- Not changed: Sashiko's comment on the byte order of the dumped IB on
  big-endian hosts, which comes from amdgpu_device_vram_access()
  returning aperture reads as raw bytes and MM_INDEX/MM_DATA reads in
  host order, and affects all its callers.
- Link to v3: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com

Changes in v3:
- Patch 1: read VRAM through the device the BO belongs to, which can be
  another device in the XGMI hive (Sashiko).
- Patch 1: only kmap GTT and preemptible BOs, and system memory BOs
  whose pages are already allocated. Skip GDS, GWS, OA, doorbell and
  MMIO remap BOs, which v2 kmapped once the NO_CPU_ACCESS check was gone
  (Sashiko).
- Patch 1: drop the memcpy_fromio() path, which none of the remaining
  placements needs, and with it the __iomem cast without __force
  (Sashiko).
- Patch 2: point Fixes at f7fb9d677faf, which added the MES branch, and
  credit 11815bb0e309 for the amdgpu_gfx_disable_kgq() reset check
  (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com

Changes in v2:
- Drop "drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers", which
  Alex applied.
- Patch 1: skip IBs that aren't dword aligned and zero the IB buffer,
  since amdgpu_device_vram_access() can fail without reporting it and
  the uninitialized buffer was dumped (Sashiko).
- Patch 2: gfx_v11_0_cp_resume() also runs after a reset, so unmap its
  temporary gfx ring through MES directly instead of through
  amdgpu_gfx_disable_kgq(), which now skips the unmap during a reset
  and left the ring on an HQD meant for user queues (Sashiko).
- Add Pierre-Eric's Acked-by, which was given for v1.
- Link to v1: https://lore.kernel.org/r/20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com

To: Alex Deucher <alexander.deucher@amd.com>
To: Christian König <christian.koenig@amd.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
To: Hawking Zhang <Hawking.Zhang@amd.com>
To: Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Matt Turner (3):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 152 +++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |   1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |   8 +-
 4 files changed, 141 insertions(+), 28 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

