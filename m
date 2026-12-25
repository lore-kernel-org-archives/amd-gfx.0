Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CB8606A683
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF7991gf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43E8510EB19;
	Mon, 28 Dec 2026 08:25:45 +0000 (UTC)
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 924E510E138
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 17:30:36 +0000 (UTC)
Received: by mail-dy2-f6.google.com with SMTP id
 5a478bee46e88-38d397221d8so46204eec.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 09:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798219836; x=1798824636; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eCCFFYhRAb1QZSdX8qUNes16sFM0EINi9Djk0FZB660=;
 b=AF7991gfAgvfbdbBj6wS/rJ5gxoxIC5tCAKfBBE5AIYo+I3JM/atDejlhwIoCTnvY1
 q/tffp6SpgwssEWhUUc30HDoBE1NCf8rP6pII4weGXznP4Cvi8PrlqWppAMhIg4O4hGl
 MdLLAApZzlwAwNvOXO5pEs4Zfz6lw6zYe1ocOBPVhVIqQZj5xEybpGZhp9QKBvsw1E9b
 mMVsWAC/cg3lNcFfpKb8rzwnZxmEj0Bn5CYDCsyU8FDJZC3vxYVSAz9o9LnoxtOnZUOG
 96OmSYnvS7TWALRqvVfz0X8PQobRdjgzurm8RZxhdtHj1kNChW3vN+hww6SJnAmpQbdz
 3Znw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798219836; x=1798824636;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eCCFFYhRAb1QZSdX8qUNes16sFM0EINi9Djk0FZB660=;
 b=cyHztsrZSne4uanhPBeJnzGt+e+YxDdSAkZ2X7Aizemje7tqkz8vqdpnjPza5DaoNT
 JfpSsEaLjCoVQEPyJbgyudC8Av4J7q3WrJQCH7ZkQrqb1fnVJKOyTavz+TLEpnhhthT2
 KDzUfK7Jq7xMigg/2JIMmn/WST4vebbo/50LWiRfms8UnDRrI5x+6I3mF/hkrDdmq519
 QHmzC57EzmDioY1HU+yjdWOBXXPcUNvJGWC+AUDU7BIG03O8llnoxv5/rysqygA9FYb7
 CFQhBAbK3ElHr0NUmv2x5ptYD1iHP4h9gCjuSHETWy7vv8UG4kOG5Ds2ccQCKjRamRaz
 5OKg==
X-Gm-Message-State: AB4q+uFWsKOWxVa6MP4Qqf1lhHAQQQkyV1PD2vU2iyDke5BElp+ymOXf
 fwQQoPcDyA5v2/xfhKLb7AhSJQ0zn27bWRpCmI2tBhNH4ONW1zNKaf9ECLTbSPJQYiI=
X-Gm-Gg: AZFdTZfkt8gB6pz+sFton9lZlkRabDVU9QastkMDwD/XXlhsbuR1g1b9s0msh8wrWmJ
 JOaDurc7E+oXW3zGDX+LyHGF+hGPy4SC40ViTf+/inGvPQZdcIZE4fh9wubOyYBkS4f4jgtRsdu
 ccAlP0zfdzpNwx+pUC4KSFuqQH9oyslfQ/RXdhg5OsD9PVy1cTWw8f+YzbfxFaT22IrEFfSa6wB
 phuZyx4R5A18/Y0Lj7LsTMKc2NC263dNXA6X3zWZ+mKE2afRhRDqquwP5KRymPz2bLusKNjDNhW
 4ZR7x9GtvOEynfFHSRxQ3gCprAyazsYRLVIgikDXDJO2hfI1QtKjM1fyjCF4hLR2Jtoin9ZxBN1
 tw7AdFYdXxryQt6Jatf59PIstGUSbp+q+N0vhlrkLuN3fbsedfANycms3QqEx1laUIqaMBWEYmn
 pNPtSCD5cRPos0GQLPrslvbRaWkHQokdcspTDKF67jHr/fehP9ho21SOZfioYbjEgBotjqXOupn
 dS8MR1FGF+SlQZvaXnW9XUR+/0m9OKDR8HunvZ2cl8BgdvMS83TRWN3f33I7X/SuiKOwu8vwIwa
 PPLYKR9skiQr4wyisgzld+A5W8AgLrv8sxxKwt0cHM3S90MTu4mz
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id
 5a478bee46e88-38d08e2207fmr12864390eec.26.1798219835701; 
 Fri, 25 Dec 2026 09:30:35 -0800 (PST)
Received: from linux-x0rzavi ([2407:cb00:200:a800:ccd5:d0d1:aa32:5b35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d243a58afsm16692345eec.27.2026.12.25.09.30.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:30:35 -0800 (PST)
From: Avishek Sen <x0rzavi@gmail.com>
To: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com
Cc: siqueira@igalia.com, alexander.deucher@amd.com, christian.koenig@amd.com,
 airlied@gmail.com, simona@ffwll.ch, mwen@igalia.com,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 0/4] drm/amd/display: Fix dropped frames during color fades on
 DCN1
Date: Fri, 25 Dec 2026 23:00:09 +0530
Message-ID: <20261225173013.11377-1-x0rzavi@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compositors that fade the color temperature, like KWin's night light,
change the CTM and GAMMA_LUT many times per second. On a Raven APU
(DCN 1.0), each of these changes recreates all planes and is a full
update. During a fade on a 7.3 based kernel, KWin's main thread was
blocked for 15-22 ms per change. With only patch 1 on a 7.4 based kernel,
a 60 Hz display still dropped to about 30 fps.

Patches 1 and 2 stop amdgpu_dm from resetting the planes and sending
plane color state when only the CTM or regamma changes. They affect all
chips that use DC. Patches 3 and 4 let DCN1 handle these changes without
a full update.

The series depends on commit 88f8113ab118 ("drm/amd/display: use plane
color_mgmt_changed to track colorop changes"), which is in Linus's tree
but not in amd-staging-drm-next yet. I applied it below this series.

Tested on an HP 15s-gr0009au (Ryzen 5 3500U, 1920x1080 eDP at 60 Hz),
on amd-staging-drm-next and on a 7.4 based kernel. With the series, the
driver finishes most color changes about 2-4 ms after the commit, and
the colors are correct. I haven't measured amd-staging-drm-next without
the series.

KWin had local patches that submit color changes earlier. With an
unpatched KWin, the fade still improves, but some changes miss their
vblank.

The KUnit tests added in patch 1 pass in QEMU, on Linus's tree.

AI assistance: I used Claude Code over several days to find out why the
fade drops frames and how to fix it. I ran measurements suggested by Claude
and tested the builds on my laptop.

Not tested: other GPUs, multiple displays, VRR, and refresh rates above
60 Hz. Testing patches 1 and 2 on newer chips would help, because CTM
and regamma changes can now be fast updates there too.

I don't know why enable_legacy_fast_update was still set for DCN1. If
there is a reason other than what patch 3 changes, please let me know.

Avishek Sen (4):
  drm/amd/display: Don't reset planes for CRTC CTM and regamma changes
  drm/amd/display: Don't send plane color state for CRTC color changes
  drm/amd/display: Program changed color state on DCN1 without a full
    update
  drm/amd/display: Set enable_legacy_fast_update to false for DCN1

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 22 +++++-
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 70 +++++++++++++++++++
 .../amd/display/dc/hwss/dcn10/dcn10_hwseq.c   | 12 ++--
 .../dc/resource/dcn10/dcn10_resource.c        |  2 +-
 4 files changed, 98 insertions(+), 8 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
prerequisite-patch-id: a9b1c6931719c2c889951b6e4678b162efe0eff5
-- 
2.98.0

