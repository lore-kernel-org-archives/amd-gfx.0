Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1303606A321
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 21:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crXQR6ek
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C5A510E72E;
	Mon, 14 Dec 2026 21:09:57 +0000 (UTC)
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CEBB10E72E
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 21:09:51 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b4d86f5328so505797b3.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 13:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797282590; x=1797887390; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+KI8uZUtW2lbMRZcqyTbNER/0meXWHbiwrdpr258ksw=;
 b=crXQR6ekOqDfu2Dw1uXrrRP9eg9SCxN/KUL1rat14rpWP9MRdmGo8gD8UVVMXDTbzl
 PsAVcYnqyWT3iwUuoJq0WmLkLAu7HBIq988oGrrMAsL8uHIZoHq9w6pTfdiH7kQKLfZD
 q3C3Swsa8yjv2ks8WytrPDFNZxd+s33eFDpfHlOliVO89pya3PzVu0iZPWQ/8EMLSlL3
 afX33DzGStVZbEVsX4gGHq/MotK+o7DeRZE78jtPFDmcTiP5VlIMwTQ+AsYVcVipgK/1
 YsxVlew6gzfz8Rl6FUWmedBgMGk+75HZtfep2PC1DlTDgpLFFnII6KsP7HzEQ0mPvxCG
 pqZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282590; x=1797887390;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+KI8uZUtW2lbMRZcqyTbNER/0meXWHbiwrdpr258ksw=;
 b=l4293WJwylHGDOukUtx9QCsLIIzaFLov3Ybyai/3TiKrLkveAecOE7QGDNP+hXP9ab
 ocrCZ/X279APZVFNRAahcOVeQAzQkJmErilaL4IzjlqgBwZVRJ0bo6umLhhCNiFlvgZP
 PGqaruzTAohaNf1ecRg7d2UbuOZ6h+VjrxAiKQmZs7Sz5vnYW1TXBGwZ9zS81cq4d8JP
 h9sjSLnrT3XYykRG3jzfyKQa2anXfXOPDBuTutgo/z8QkKedmmv9nt0XHdHxiUBqA6V9
 jSJlKBcg65FUf3eAVdJ+1SxQp+eg/eqW42Heat9bZbUeAMq12vQDro07/K0pqo2ma4AR
 Y0rg==
X-Gm-Message-State: AB4q+uEdZmD9YHRoy58GaiNOxrzpIheqspEXo7AuzeC7jfvpoLYcMti+
 IM8mbC0Ma09zYbGbjSLUPG0ifLOkLjmC8NeSLGyn8j1bwNj1v/4+Vxgj
X-Gm-Gg: AZFdTZe1Q/B9wjcA37zJE+YQgLnhGzsnq66as55m+BYPVMYOTcKQuW+zlqWiKo6kUDo
 ECiQoCcAtQDtNcoB69uPrLpwhTrO3tSGuYHJITUNjBYgubJyWdxbYRpuITkqWTJjyAvTvAit4vg
 moIG7ExyOLJ1qvLgwDjBjs2iZ+MnvRNbOuZd7w2zhic4VZwEPyhnZ+DhBB+pYyL8Stt14p34CiR
 XtWeJdUfvBVjywVw6RKhKMrUMtMlzgeBw2PnnyJURaksqk1uTmlkjVok3tCIG2uWjOgUkK7jfdG
 1ikxPLRZ2hGBhu4C8gZ1AofQ0stC7qAyT1HeQqK9ebduymbGqdV81mkhCh+YAFVOS2Fgi72UmtA
 7/CfBI4245XbkPMh04iOHM4WNTT/MvC645O9sadAn0/TL3ykObBytu/FgQhfIjfJIH/OyjD2J7m
 2aWsYLK+eriLsj5eKUFlW5zqPT2XYlWAqfOtYhPfDYu3pRt2Rss3Hz8PPsV1pFVC7yRGUyx3ib0
 LyUeeTD2ms5G96OEz4rVJ+Vf+QaKPQ6+dlxt89Hoe3sQl2v1gJCpdpGiYNY5ej0aYG/t27J8sV2
 1ezak5vjOj8bnB1yYGn0eT8E0v5He7PZu5e/bbWwltOYJvDm1v1gPEbWD/koHAWFKis5trkQdzZ
 4vKgqxAUQYro+R8xxTZSxwbtk4DteXIHeAOAfNLuS6A==
X-Received: by 2002:a05:690c:a20a:10b0:8b7:5954:a72b with SMTP id
 00721157ae682-8b7a577f86cmr990037b3.1.1797282590324; 
 Mon, 14 Dec 2026 13:09:50 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b77b85d612sm30812287b3.39.2026.12.14.13.09.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:09:49 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v5 0/4] drm/amdgpu: devcoredump and reset fixes
Date: Mon, 14 Dec 2026 16:09:47 -0500
Message-Id: <20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PzWrEIBQF4FcZXNdWrzFpZtX3KF34c02EmgSdk
 SlD3r03UwphoEM3wkHOd/TKCuaIhR0PV5axxhLniYJ+OjA3mmlAHj1lBgJaKeUrN8kPy5l7rG7
 O6M9p4SFesHChglANeCcMMKovGW8X1H7/oGxNQW6zmdy4geS8+Jx+vQkvp601xnKa89ftPVVu3
 Z9pOv6erpILrvvQAhjou7Z/G5KJn89uTmybrrCDpHgAAUESvXYK0XetvYfUHmoeQIog6Ky3Wnq
 nTbiHmv9CDUFIX0MIWhvR7qF1Xb8Bm0T/WcEBAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6008; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=DScUNlJaMgVCvsGnT40NMz3bKnZQAlPQnPQT+KDEJfA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVomVYlGSebzwatPPJ/z6F3XNFVm7wmfFQtS9Q5Zhhq
 2evE3dTx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFyT3MnIsJL5R9u01z
 4qLzmTnr+Wnvs1nX3O5b3VJ/6f2OB75MPsTY8ZGU76ipsuy/1mn/1Jq2hJ3wLtg6XW551c9XZPv
 /o2ovhRHjMA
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

Four fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, mapping placements with no CPU view or that are registers,
keeping interrupts disabled while reading a large IB from CPU
invisible VRAM, and dumping IBs byte swapped on big-endian hosts.

Patch 2 queues the devcoredump worker, which reads the IBs of the hung
job from the GPU, once the recovery from the hang is done, rather than
from the job timeout handler before any recovery is tried.

Patch 3 skips reading the IBs from VRAM if another reset has started
since then, or a reset lost the VRAM holding them, and holds the reset
domain lock for read across all the reads.

Patch 4 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v5:
- Patch 1: return the IBs read from VRAM in host byte order, and swap
  those copied from system memory as well, so the dump is not byte
  swapped on big-endian hosts (Sashiko).
- New patch 2: queue the coredump worker once the recovery is done,
  instead of from the job timeout handler before any recovery is tried
  (Christian).
- Patch 3 (patch 2 in v4): don't wait for the reset in the worker, which
  is now queued after it. Hold the reset domain lock for read across all
  the VRAM reads rather than per IB (Christian), taken with a trylock
  after the reservations, since a blocking down_read() can deadlock with
  amdgpu_pci_remove() (Sashiko). Record the VRAM lost counter of every
  device in the XGMI hive, which can lose its VRAM independently of the
  hung device (Sashiko).
- Patch 4 (patch 3 in v4): unmap all the temporary gfx rings through MES
  in gfx_v11_0_cp_resume(), not only the first one (Sashiko).
- Link to v4: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com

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
Matt Turner (4):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: queue the devcoredump worker once the recovery is done
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 315 +++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  11 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |   5 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          |  24 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  10 +-
 6 files changed, 323 insertions(+), 50 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

