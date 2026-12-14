Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8009E606A327
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 14:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm+FqhLT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1970A10E82D;
	Mon, 14 Dec 2026 14:24:06 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E558E10E82D
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 14:23:59 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b4d5e645d1so20488127b3.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 06:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797258239; x=1797863039; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Oyk6XDoBzQ826x9phxDtEb+/tlT2UOzHtOvi9K6P1Po=;
 b=Dm+FqhLTLT+pIMfwpsRWK/tQ7i9npmE7uhNz1E3rIppQ6DZO/VHjV4nbYWvOBoNH7Z
 r5DlPzJQ5mWLuPm+15H/fPPq0RLoXAMQq6EDmBmn2YFVMZeb7ug9CJ0OUxgjSn1PrzqB
 nKyvSXyAzo3pEtlMxcyxNoj8hpHokdHpFHoFq3TAP1jU6JV4ZxGw0z1VN+3zL83fCmwA
 MGC1WHcrGWJVT6J/9B406S7js7XLyOI/+t7QkIf7BhiVt3iyHVrTHizqfIMv7d8/vn2V
 rvxDzsIOq0Q95Z8VJz2YgmZ41/NTEXPutRQhsl7OwmiEx9H5gYYvQw3KIyMXqEW5IUCk
 Hg7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797258239; x=1797863039;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Oyk6XDoBzQ826x9phxDtEb+/tlT2UOzHtOvi9K6P1Po=;
 b=kSqf4wxqRn8m6tWiawkeYmQfJW4HdWp6wKb5quDYRK+9aXeeiUgd7lB6tfLom3DuW0
 qRlnN6Fd+9AOxhwnPwvd108afNFLWm+WrUj0u+0aXis+Cm2nWw8HdJeJXSG/Q94fRhFV
 QVqKBj3PVROfw7Dv4pjptFAOtUfNmsYWCUX8RGO9l/F6z2695ZodX2a6h9ov0XXvasDL
 O3eAcWeUdYCjR1uSell8MM/tsxDrlvJylhlh7KU/2KEkL0xGlJ0PB/C0qw1fw4qKKV1o
 2WJyltsvwftJf/nLj/q5WQmwWaWwzu3sdsRb6kEQmpAmCbdNulzIuVC2JpSKaPOpK/R4
 zrxQ==
X-Gm-Message-State: AB4q+uFz7GIyHs5OPPtnpW4TOhwanUw4h6umiwvMWzQHgANNtZ7b/M7m
 3Kv3qZc2G5JS2nFoWD2WTGf/eMLOA4ffEfIE7V0kAB8hzJro5v8s7NHn
X-Gm-Gg: AZFdTZfE2yVR4NAvGxqqPz2tK93zYJCN2MkwCEqE6Y5yHgCKJQN55gL2/XhMLQ8Zb/c
 5pYtAAWvv1/G+oKTH7F0oAyOhq6Eq5RjHWMn96rUu6ATE2gZWE0h/VZrk2Pzl0CNEzCo1/Q5juU
 r2i+e4uorpbH+Tj3Q5iOD4ZusmngCD7w3h1fxdzdoCOILU32cvV+PBBe7lrhjTZfF543x95gplU
 tVZKiQBf9am6RROGzspw2DovW0OAyM1o8rHCV2uVW57VU6kk5Mv1oFuRkVhc3M5wRCh9CPqQyWM
 YKUtJqj6wy7i5jE1Ldkx9p1G/OZ+DhaBq3aYNBsWiRec8aniE+jCe/ciizFOEXFsoJItynXSafp
 Z3GVhlvMk8FGQDPgJ55Bchcus6F52jO9ZbwCGE6N7bYSOaasGGWuV0A52EMgx39Go0tgm9VyyXy
 F0s6f8qY9H/grGK0GVAX9h2qzqscsVBVWupZyaCvS1DLQ9P1dMy1EqMbd7jBDKUzxQhJ2Rje57c
 QaYk+dHhZzcyRwzPqY8XjsCq1VrjVVORGBYliwyH1Dd6Mhx1LtfR6beHA5H0f8+2JYm7a1X+E1o
 Bj58I+4f3SLSTl/ZJ7yozV93MKY9+mJ+JF772HpQ5Qt7DDCwC83ZYlckjtV6g+pFiNnDLhwXcrz
 PhEfwGIVsYhCqeW5Z+4vgm7NkwPMFgO1W7RZYJ8/tvw==
X-Received: by 2002:a05:690c:389:b0:8b4:c71b:e4fe with SMTP id
 00721157ae682-8b7726fa6c2mr26494447b3.29.1797258238527; 
 Mon, 14 Dec 2026 06:23:58 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b83c4d3sm25457207b3.28.2026.12.14.06.23.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:23:57 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v3 0/2] drm/amdgpu: devcoredump and reset fixes
Date: Mon, 14 Dec 2026 09:23:56 -0500
Message-Id: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OQQ6CMBBFr0K6ttoOAuLKexgXpR2giS2khQZDu
 LsFY8JGN5P8/Lz3ZyYenUZPrslMHAbtdWdjSA8Jka2wDVKtYibAIOecX6gwqulHqjDIzqEaTU9
 rPaGnLK1ZegYlmQAS8d7hVkT6/oi5Eh5p5YSV7SqMnpNy5uuzOA0r1Wo/dO61/RP4yn6m4/k9H
 ThlNCvrHEBAWeTlrTFCP4+yM2SdDrATcfZHBFHEUWUyRVRFXu1Fy7K8AdQdJ/4vAQAA
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3264; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=YmQo8E30hFwktFBj2Jj/jeo68r/WKBr7wnaMc8nwjnY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLlf/95w1zcU77pwGwZi6MhpxYfXOvTsDVw+Z/5LHtuX
 +i9cWtZcsdHFgYxLoaZYooscesVWWa17Vjqc1r6F8wcViaQIdIiDQxAwMLAl5uYV2qkY6Rnqm2o
 Zwhk6BjFQ+T0GDQyi4tLU4t00wqKHPLySxJLMvPzivXyC1LzCtIL9NIy00oyMvKLilOBRujlpZa
 Yujq6GRkamFg6Wpg5WTiamjg7Oxk6uTk6Ors6GVmamxg4WzqauFqaM3BxCsBcUxfIyDDn8ZHHXx
 nYPjhdOacoc87ARLVHzeJTkNlxI31zTt05+qIM/3O3LJh578E/A96On1PcdeZUv//L9Vi88/GdC
 UEzIp7MX84IAA==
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

Two small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, and mapping placements with no CPU view or that are registers.

Patch 2 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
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
To: Jack Xiao <Jack.Xiao@amd.com>
To: Hawking Zhang <Hawking.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org

---
Matt Turner (2):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 102 +++++++++++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  12 ++-
 3 files changed, 96 insertions(+), 26 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

