Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2FC606A6A1
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 18:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a6ty6h/L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F42711219E;
	Tue, 15 Dec 2026 18:09:29 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C813112193
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 18:09:23 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b595601695so12169437b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358162; x=1797962962; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
 b=a6ty6h/LOjL6eWkXy5lQmT2jkZRgrBYy1BtNjUOaIENhE7K6liyNCnG3ozLLUbDpGf
 FGLKJvpOOl31ii0ZLsyQWpC1h8QrcaKkrZFpIyDlml6C8lGyG2LnF4fTeP5tt2iuMfV+
 yDENrymE379hcpzZWNE8q7w+1ig5njwxAUiXN69L4nge5WVET5j2Q3kTV8ebSLr92+q7
 mT851utFintC2TOrBaeNoqkfiNdXdt+GxznACwCJ/ylCcfxTWOGBshiWDVHeijJ1XJdn
 HEAAsrSnMmxqjYPGKN0kqyQmbDYEeGWEHdBXvYlcqjjFQ3slhpbvCOT8z5a2iktW1Xar
 8uHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358162; x=1797962962;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bfyF2qYg6Xi7SZrc6peuIAn/h7/o1iTlAXD0m4mHbeI=;
 b=sf+0Kk9h6F9SRfbBC9DrOO8d7ReQ999MO7mOr5liMnkTdAhKOSM8oKC+6DMFNg717p
 eaK8iB2ysg/4ULzhTTTVDy8UypGRdRw7Y3Dl+wd27qzxHYne021qmtymlsQJZxS6yiWi
 3KPlqBcdZHVYayHqvsshTYgZ0Uf1C7Zt2kjCR3vYbyvtui0z+Bur2wkBfcyU9wsXUnlu
 BthtGYGTg1aofLo7c9Ysr60Q6lj1WNcOXDTzuYAGaWdjC8U/Z37lmVi5IvVwdP+ZHOuG
 bLAz3tWKTnRVKSP+DOkG4fEHD2M6ZzBfe8iCMNsSxeKECVqXF5WdgmcZxdFtsfV/z0Tj
 yEDA==
X-Gm-Message-State: AB4q+uGDgJBBBRz8XwltFGlt71rd51LWewF2LpjQiIWpo1KotAZgGxPg
 pLPypQ1x5AvNgLSzKMSM/P0zHLbPueM+1JzHVU5KVUnwX+gicmYo8OiM
X-Gm-Gg: AZFdTZd57rOxPxhLJH4xFs1uLaM92y1a6kwfDptx96I+HaUIpHutew8VgCgdaEhDLIg
 KmjVVmXn2DY/Xc3AtGbIPiW0jEGvdvYXYEWbv8BfwuL9HXUr8hGSQyhbEt7NPzrfr3NHbW4nUf5
 aGl0t2jqWSIU184k+i6LhUHh/06LbFvpXfgY6o84xIjMl4Lips21xmxxNS7phDklkqkPaFral7z
 xu3ldfyVQ4Hk/I7OxVrrEgUVFrBi+e3qyC5I8yTTotsnPfjjPO9ztVzp5gHZKRxBG4/PJD8o2Tx
 KU9DX0MvS3zU5XYuQtBROuKpLtkDpU3hTo4UFsDvjgxIu1tONixZUDQfyDktkqxgiATkRihN9WD
 2EyG/x7uv8eQN5Z4eJt9DvzY3wMUrWkU87KiZhEP/KBPzOZGJuXKj6e3yrPPwrBmDSWm1Bg1iEr
 L8WmlTFYVY1hJ5sfgz6Agdg/wo93ZwSJrYBIIhB6vdmU2It4e/fvgDKDi8I7SuWY1SkcpHjqTIf
 3g+ANYKmytInR6spJP5XRtNh5GbpU0CpFU6FMk02PbbvaDPFWXSRX5uoNMCriZQMoXV5jmyA0hN
 fAsj9pvhi7fRMZS3bcQosaacqjsqzkvxBvcdqLsklOKqCCkJcLpsEHfAtCpMvub4EhuunhbGuR1
 UwxTMck9cTqLAYNqTX2+f79qJqD+MnRbCidNfZ8UAsT3YB2AETib4nMniMBEqd4s=
X-Received: by 2002:a05:690c:39a:b0:8ac:b167:4877 with SMTP id
 00721157ae682-8b7775d43aamr38116167b3.36.1797358161800; 
 Tue, 15 Dec 2026 10:09:21 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a81b5460sm12660917b3.0.2026.12.15.10.09.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:09:20 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v6 0/5] drm/amdgpu: devcoredump and reset fixes
Date: Tue, 15 Dec 2026 13:09:19 -0500
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Py2rDMBAF0F8JWletNLbkKqv+R8lCj5EtqB9Ii
 UkI/veOUwqpoSEbwUXcMzNXVjAnLGy/u7KMcyppHCjolx3znR1a5ClQZiBASynfue1DO514wNm
 PGcOpn3hMZyxcVFFUNQQvLDCqTxlvH9T+PFB2tiB32Q6+W0Fy3kLuf70Bz8e11aVyHPPlts8s1
 +7PaHr+Hz1LLrgyUQNYMI02H21v09erH3u2jp7hDpLiAQQESQzKV4ih0W4LVfdQ/QCqCILGBad
 k8MrGLVQ/C9UEIZ2GEJWyQm8h9Syk1o0EOlkbE4X4c9qyLN9Wzv47CgIAAA==
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8320; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mPwH6GnXSjQYUS6VxT47JKxDNNRu6ZRLsdhEitU4ldA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVm/xnrddNrr+z1Vdj+tqFy2s0tjswLzZ2P/kr+NBJj
 oZ3gaFbOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaaPS8ZGb47qgQaiT
 4t+6Xwd09T0cSItsCVrxIs3OoPM7GtcHkZsp/hn+nj1J/nZiaJfq0p43+1uvqDZMKem94PhXe2+
 8yfdPL0Tm4A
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

Five fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, dumping
uninitialized memory for an IB address that isn't dword aligned,
reading VRAM of another device in an XGMI hive through the wrong
device, mapping placements with no CPU view or that are registers,
keeping interrupts disabled while reading a large IB from CPU
invisible VRAM, dumping IBs read through MM_DATA byte swapped on
big-endian hosts, and reading VRAM of a runtime suspended device.

Patch 2 queues the devcoredump worker, which reads the IBs of the hung
job from the GPU, once the recovery from the hang is done, rather than
from the job timeout handler before any recovery is tried, and doesn't
read VRAM if that recovery failed or was left to RAS.

Patch 3 makes the devcoredump worker trylock the reservations it takes,
since amdgpu_pci_remove() flushes it with the device lock held.

Patch 4 skips reading the IBs from VRAM if another reset has started
since then, or a reset lost the VRAM holding them, and holds the reset
domain lock for read across all the reads.

Patch 5 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v6:
- Patch 1: the CP and SDMA swap IB dwords on big-endian hosts, so IBs
  are stored in host byte order. Swap only what MM_DATA returns, not
  the aperture and system memory copies (Sashiko).
- Patch 1: only read VRAM if the device is runtime active, holding a
  runtime PM reference meanwhile (Sashiko).
- Patch 1: drop Pierre-Eric's Acked-by, since the patch changed.
- Patch 2: don't read VRAM if the last reset failed or a RAS error is
  pending, as amdgpu_device_gpu_recover() then returns without a reset
  (Sashiko).
- Patch 2: take the coredump with xchg() in the worker, so queueing it
  twice is harmless (Sashiko).
- Patch 2: free a coredump that was never queued at teardown instead of
  formatting it, and don't capture or queue one once the device is
  unplugged (Sashiko).
- New patch 3: trylock the VM root PD and the IB BOs in the worker
  instead of waiting for them with drm_exec, since amdgpu_pci_remove()
  flushes it with the device lock held (Christian).
- Patch 4 (patch 3 in v5): check that an IB can be read before
  allocating its buffer, and leave out the IBs that would no longer
  fit in the dump (Sashiko).
- Patch 4: stop reading VRAM if a reset is waiting for the reset domain
  lock (Sashiko).
- Patch 4: size the XGMI peer array from the hive's device list rather
  than number_devices (Sashiko).
- Patch 4: skip IBs in the VRAM of a device outside the locked reset
  domain, as SR-IOV VFs in a hive don't share it (Sashiko).
- Patch 4: still print the IB headers if allocating the IB array
  fails (Sashiko).
- Link to v5: https://lore.kernel.org/r/20261214-amdgpu-devcoredump-fixes-v5-0-20eb1499f00b@gmail.com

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
To: Sumit Semwal <sumit.semwal@linaro.org>
To: Philipp Stanner <phasta@kernel.org>
To: Hawking Zhang <Hawking.Zhang@amd.com>
To: Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org

---
Matt Turner (5):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: queue the devcoredump worker once the recovery is done
      drm/amdgpu: don't wait for reservations in the devcoredump worker
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 543 +++++++++++++++++++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  11 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  12 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          |  24 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           |  36 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |   2 +
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  10 +-
 8 files changed, 552 insertions(+), 94 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

