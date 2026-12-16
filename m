Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ADD606A6B2
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 20:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVvMmbht
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B514210EED8;
	Wed, 16 Dec 2026 20:17:18 +0000 (UTC)
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com
 [74.125.224.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6952E10E1A0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 20:17:12 +0000 (UTC)
Received: by mail-yx1-f47.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so2376835d50.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797452231; x=1798057031; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=DSWDcPqnz5a/IiXNasck0JgHY8utPAWag0iPfqD3saw=;
 b=HVvMmbhtt918S+0ub1AK7NAsPM0IIBwNLDMH/bCkn/0UBUFATPxQFKqTOo0lXRFjSY
 5iv8rl852vtk9SHck4m3euwjBzxqwa2hjVTdk3TLRTdJrO+8Vd6Io30rqWb9uXiUg/7I
 ynw//iiqYuirr3mVKmy5TLV1R/a1Qh9iBVSb332J+iGoDQdNQjv0HqLqJbdxZd8AhLzN
 nrCiR0Y2akebZ7HvOSuQViYyb/TEFPVxcE2u4z/elX7KOLDHew/hVBOP/9TmbHfNonoN
 raX0cUGE3yuq+9SZhdECRUk2PGFf/LhXwWq++xBFwr8IrVis86KlVq3G4DL3CBnZCCn1
 jkSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452231; x=1798057031;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DSWDcPqnz5a/IiXNasck0JgHY8utPAWag0iPfqD3saw=;
 b=QBJ4oak3TywNlIpUv9k8i8OIfUOFy5xbBafyd7XmF8DAnF05/f82K6UNfKCd9K8PMm
 H1kGbeZ+3oZsJ4c/BpHwF9imBX+anssohEgysKYbESe7HUBPEtblZx2HZjQ66aopYxR2
 1DfXRtOFhWnvcJrnbfeQ98Og+kYc2q5Ih48N/UjYN5/mK1YctvtWU0HkDSux5AHbv37B
 AvQj+EA89vQEecMx3nsuSjK39+2SupDbRjcxV7iIO8uL7B3xdrHV1WkQq2Qa+nkTyUhi
 eqoVy4HVfu8HcKdSL/t0+Kpxf5sI0ZLb6Fgkb76En7eeOS1hBE9YECCFB/0tjGrhZlbY
 F3Gw==
X-Gm-Message-State: AB4q+uECIDsYbTVqACc6jIiGc2IRK3AA3kBXPrt7qEi9NDumTvPzEhuA
 a7X5hSZfmhDVEtg1n15ELgQBrHBhm6BF4zZcXysag5V19TBvQfNGvcNB
X-Gm-Gg: AZFdTZfgnVH8jVmbxKIbEKoaG+Nkh6nsLofK8a8Y8NXltMPaT+1ToNnYNkagfOygJRH
 ka8Jucxb6QCIKEBLlrXAqjodUW1DgceetGvTSljnZg2HPdvb5rCIW/a12v5mNvog49Kv+im+iY8
 VH5PMdMH5ihCMA4n5tDBxEiRTI5NUbOwZltWLODBDV3Okp4Q/UTrTKsHX0FZhkNMWGp4nJRAbwD
 jFh0P50U71AuCntFera+eakjuEokmlOMG9V8Q8yUFy2KbYlW+CpusRdq6ZdIC/TTuaPRjx4IGRk
 No6GoOTE6OOVMF/rOkpiK5i3BGqNOuw43c0bn2C/tTbGHBCTQ13EAUyTqE8xi3Zqkbb3KAFXTY/
 9onMFzp1oAZ6+p1mybdTLo7hNTrIg3W35D/Hv/9E6hqCvs/ViHdJJ02pjRq3tlC/v7tgGYfo9y8
 iDsIK7LNsMd+qZZ+Zwz5EJ1HNDuLpTCmmPpBczOdJAEP/xfRbvv6gMqSAJO8fYsTsn/IiMU8xXP
 KY8+3K7xIaT7jeHpVQhDp2p+yVdshO81524YyyLXnTegu9uXNfplq2rd+4QGYYFTMSJSP8GXX3G
 8KKfjKAJSaQCGFVBR78r+uvLYiWGqyzvcMmk2OF0kmworExGqScJJWUb/SikIaDvB+b9xECe6yW
 SK0ogi9L3n8QaXztwIA9zRkHakIOeETdyLG5efMEgE5/lMp/ruIS9X5DgFhMkPTY=
X-Received: by 2002:a05:690e:134c:b0:680:acef:e0fb with SMTP id
 956f58d0204a3-680acefe304mr948514d50.86.1797452231161; 
 Wed, 16 Dec 2026 12:17:11 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482d70sm29057597b3.36.2026.12.16.12.17.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:17:10 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Wed, 16 Dec 2026 15:17:09 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v7 0/8] drm/amdgpu: devcoredump and reset fixes
Date: Wed, 16 Dec 2026 15:17:07 -0500
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43Py2rDMBAF0F8JWletNHq4yqr/UbrQYxQL6gdSY
 lKC/71ySsG41GQjuIh7ZuZGCuaEhRwPN5JxSiUNfQ3N04H41vYnpCnUTICB5py/UtuF03ihASc
 /ZAyXbqQxXbFQJiITEoJnFkitjxnvH7X9/lGzswWpy7b37QJW5yXk7tfr8XpeWm0q5yF/3feZ+
 NL9GV2f/0dPnDKqTNQAFkyjzdups+nz2Q8dWUZPsII424GgQhyD8gIxNNptIbGG5A4kKgSNC07
 x4JWNW0g+CskKYT0NISplmd5C6lFILRsxdFwaExn7c5peQ2oH0hXyoJ2W2jTeiTU0z/M3VmVMP
 VMCAAA=
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9662; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=poLbjMMypWZToEcK74dKa60vCzAdrexLVTDhZy0ZQYA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh5pMwyaqb5Yru7Qzu+9nAmbYnilTxekhijz+vRVh
 DUn3g7tmMjCIMbFYCmmyBK3XpFlVtuOpT6npX/BzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 QIaOEQMXpwBM9ZoOhv8ZAUJxewt3z535+sekKaI3979Y8+m98L2oB+fS5Y7Kd13ex/A/fK/5ebu
 rfsmPnY7kKIs4dt1ZaX7R9XmLZtmvPx2nH5YyAwA=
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eight fixes found while working on the amdgpu devcoredump.

Patches 1 to 4 fix how the IB contents are read into the devcoredump:
NULL dereferences, a wrong offset and missing bounds and alignment
checks, picking the read path by a BO flag rather than the placement,
reading VRAM through the wrong device of an XGMI hive, with interrupts
disabled for too long and byte swapped on big-endian hosts, and reading
VRAM of a suspended device or one whose resume failed.

Patch 5 queues the devcoredump worker, which reads the IBs of the hung
job from the GPU, once the recovery from the hang is done, rather than
from the job timeout handler before any recovery is tried, and doesn't
read VRAM if that recovery failed or was left to RAS.

Patch 6 stops amdgpu_pci_remove() from waiting for the devcoredump
worker with the device lock held, since the worker waits for
reservations whose holders can wait for a reset that needs that lock.
The worker keeps a reference on the drm_device instead, and runs on a
workqueue the module waits for when it is unloaded.

Patch 7 skips reading the IBs from VRAM if another reset has started
since then, or a reset lost the VRAM holding them, and holds the reset
domain lock for read across all the reads.

Patch 8 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v7:
- Split patch 1 into patches 1 to 4: bounds and alignment checks,
  reading according to the placement, reading VRAM through the right
  device, and not reading VRAM of a powered down device.
- Patch 4: still read VRAM without CONFIG_PM, where
  pm_runtime_get_if_active() always fails (Sashiko).
- Patch 4: don't read VRAM through the aperture once a failed resume
  has set no_hw_access (Sashiko).
- Patch 4: keep system suspend from powering the device down while the
  worker reads its VRAM, with a lock that amdgpu_device_suspend() takes
  and the worker holds while it reads (Sashiko).
- Patch 5: record the result of the reset before dropping the reset
  domain lock, not after, so the worker can't see a stale success
  (Sashiko).
- Patch 5: record the result of PCIe error recovery as well (Sashiko).
- Patch 6: replaced. Trylocking the reservations would leave the IBs
  out of most dumps, so don't wait for the worker at teardown instead,
  and keep the drm_device alive for it. This drops the flush added by
  commit bf89091035e3 ("drm/amdgpu: flush coredump work before HW
  teardown"); the worker stops reading VRAM under the new lock from
  patch 4 instead (Christian).
- Patch 6: this also fixes the root PD unlock use after free Sashiko
  found in the trylock, since drm_exec holds a reference.
- Patch 7: reserve the VM and the IB BOs with drm_exec again, before
  trylocking the reset domain lock.
- Patch 7: give back the budget of an IB whose kmap fails, and
  reschedule while formatting large IBs (Sashiko).
- Patch 8: drop Pierre-Eric's Acked-by, which was given for v1, before
  the gfx_v11_0_cp_resume() change.
- Link to v6: https://patch.msgid.link/20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com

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

---
Matt Turner (8):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: read devcoredump IBs according to their placement
      drm/amdgpu: fix reading devcoredump IBs from VRAM
      drm/amdgpu: don't read VRAM of a powered down device for the devcoredump
      drm/amdgpu: queue the devcoredump worker once the recovery is done
      drm/amdgpu: don't wait for the devcoredump worker at teardown
      drm/amdgpu: don't read VRAM for the devcoredump during a reset
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 554 ++++++++++++++++++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  14 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  21 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c          |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |   8 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c          |  20 +-
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           |  10 +-
 8 files changed, 562 insertions(+), 77 deletions(-)
---
base-commit: 9d51c9ed1cd033a1aa7318dee554635ca4a6661e
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

