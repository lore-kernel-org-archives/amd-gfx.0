Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939F2606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaDXjB9H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB63910F666;
	Mon, 14 Dec 2026 13:55:23 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93FA110E6ED
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 19:43:24 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-385c497bf94so6077828eec.1
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 11:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797191004; x=1797795804; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q21pXIsEDlaKJAyCDLcwL1lwa0XSX3D9U3OiE//e1bs=;
 b=SaDXjB9HXUVknxCaw7l0j2zjVGr6DmjO9PEDA3zrxv1RDWXReUoaoxkyVHc+UjLr0w
 tJYXhw1aNcqTydkKfguEiv1UagOcbua0no8mGKNd6N+G97GazS1Ll6uGVUJVmZw4vS0n
 rdPy9ei8/qMyiOIkUPEzeHCMVKAg+9jxJe1hZDa3dnVf59YMF79XOXjklqajAweXqULX
 gfs/3RqCifTvUaGGXR7tmRX/LxYaIR0o16oAOSR8WRdywrMlaagADVMLR14O/p2jDR4B
 YHKULJuYDtEGNT5EEA+8FqqdpBLJYfpOwV3k2VLjoOC9IK/WpjQRec71v76buLbVoQvb
 c9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797191004; x=1797795804;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q21pXIsEDlaKJAyCDLcwL1lwa0XSX3D9U3OiE//e1bs=;
 b=CQH19cIPEVTMV68lDuVG9mAybO2IHhLBXguX2GPb3SaPwjnrSPvYOIDQTN+1j/Tezv
 tY/XxgNO9+0d9JnjaLm60L/RM88j62lqUvo9kp4jFOERf9faODDYt9MNCF9ZSatAhUNp
 Hn8ydRTKmKf4qml8TwwiiM2yDmYImdAWGQ4G65bpMvzFrMGCjGeBPJvhexHiVtfccOFg
 KuOqiWWO3m1IPgCaX2WYjBtUu/01yKcziWBXFOZE59EPy4TtETcIfPzXzH+FRchZgOeP
 uXBtOQ49CK/J4V0Eybn1gwi7LEHLKiOex04Ep6HZGDt69RF1yuUMDgQiX7cr2qpWDOqL
 h2xQ==
X-Gm-Message-State: AB4q+uHuupWMwu7gxOvkqX+P21EfNg/Aw42enBRoqGymXwKjRUJofQcu
 KnVgnb/gYZC+x8EWWKjwd84kduKa5XyNbvrWFFMbHDT/doOLdXGdTPYLirCPAyb+
X-Gm-Gg: AZFdTZeuKqyDERXxW0JZKFz8NOzQWYjGG62D59VkcPOAE/tzXcrawG7wyAVtp45Da74
 IzWpn/TyPEV/i2iMIumf66ItBlIAOqyB+kzXQpEF+Otx+UGThfKffAl/u6lZmJtLyEymnkvz7r6
 ISuYjbuh/i3SK27kr/hsXPRGGxDlaU150v+uF1yYxed8Wz3I0J/8XZDw04WdjBPzH9eaQ67woBd
 rapGpT/Dq5nJ8532KthIgRa+oCmuo2E0AOTJvf8GM6NFZlIA04dVNghr5TmqcbeG7SZvBhcKOB7
 aXepA67ZEFhgmw7CUAeALsbj/MCqa+Orp9iwJI7opiCgVgUCZkneUY82Hlrq1TA3p3JXLI5fa8k
 DUmLHIK02Awet11UwnzZGxFuhZE3BcjmfJOyo3qTQhFDbTE+Xp4USAvExYbKMwCVgOwzJ4ARWxZ
 2AuyvuoxpFn5Ol8SaFVITTlsGwHKvUkPelfBVsMTkwFqf0zSqA53wOR0FZswDelGe+DLJf6YPot
 usajQZNjlPA38rsPajox3Zc/vt3jzxtCSCvovRWLA6sskHH0/dTK0tk6OqdafvKGmCTZyW4YkGy
 wofcnRzqc7jiHsDzI2WKgX2yr1Gdymb7sIVyt+TKogVWIfocPSed1QTOFruCfBMMPXQU5577nms
 15hQbIp+9N72XgCJQlYpcE4PTXj1yko4W7Z0CGXK6rJSqqLke2Y/Y
X-Received: by 2002:a05:7300:e60d:b0:389:ade8:b005 with SMTP id
 5a478bee46e88-389f6313adcmr6910575eec.9.1797191003433; 
 Sun, 13 Dec 2026 11:43:23 -0800 (PST)
Received: from amd-user-HP-ZBook-Ultra-G1a-14-inch-Mobile-Workstation-PC..
 ([2405:201:c00e:d187:4b5e:4c10:6980:d241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76abdf4sm35816833eec.14.2026.12.13.11.43.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 11:43:23 -0800 (PST)
From: Satya Devineni <meghasri.devineni@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Satya Devineni <meghasri.devineni@gmail.com>
Subject: [PATCH 0/3] drm/amdkfd: add a secondary local memory pool on APUs
Date: Sun, 13 Dec 2026 11:42:59 -0800
Message-ID: <20261213194302.42173-1-meghasri.devineni@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:20 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On APUs, KFD local memory is either the VRAM carve-out or GTT, whichever
is larger. A compute buffer cannot use the other one. Large language
model weights often do not fit in either pool alone. Example: Strix Halo
(gfx1151) with a 64 GiB carve-out and 31 GiB of GTT. llama.cpp's HIP
backend puts the weights of Qwen3.5-122B (Q4_K_XL) in one 71 GiB
allocation. It fits in neither pool, so layers go to the CPU. The same
model loads fully on the GPU with Vulkan, and with HIP on Windows,
because those use both pools.

This series exposes the smaller pool as a secondary local memory pool.
User mode selects it explicitly:

- The topology reports it as a separate memory bank with a new heap
  type, HSA_MEM_HEAP_TYPE_LOCAL_SECONDARY (8).
- KFD_IOC_ALLOC_MEM_FLAGS_LOCAL_SECONDARY, together with
  KFD_IOC_ALLOC_MEM_FLAGS_VRAM, places a BO in it.
- AMDKFD_IOC_AVAILABLE_MEMORY reports its free memory when
  KFD_IOC_AVAILABLE_MEMORY_LOCAL_SECONDARY is set in the former pad
  field.
- The KFD ioctl version becomes 1.26.

Patches 1 and 2 prepare the accounting, with no functional change. A
VRAM-flag BO is charged by the domain it is placed in, and that domain
is recorded in the BO. Patch 3 adds the pool.

Design choices:

- The primary pool does not change. Old user mode sees the same bank
  sizes, the same free memory and the same gpu_id as before. It ignores
  the new bank.
- There is no automatic fallback between pools. Allocations without the
  new flag are placed as before.
- One BO is still in one pool. User mode splits a large allocation into
  several BOs and fills the primary pool first, then the secondary pool.

User mode: libhsakmt.
- Split large allocations: https://github.com/ROCm/rocm-systems/pull/18260
- Use the secondary pool: https://github.com/ROCm/rocm-systems/pull/18301

Tested on Strix Halo (gfx1151) with a 64 GiB carve-out (secondary pool
= GTT) and with a 32 GiB carve-out (GTT is the primary pool, secondary
pool = VRAM):

- A standalone ioctl test covers topology, free memory, allocation in
  each pool, invalid flag combinations and accounting after free.
- kfdtest KFDMemoryTest.*: same results as without the series
  (FlatScratchAccess fails on this system with or without it).
- With the libhsakmt changes: single allocations up to 90 GiB (64 GiB
  carve-out) and up to 74 GiB (32 GiB carve-out), with data checked.
  HIP IPC of a BO in the secondary pool works. Several llama.cpp models
  load at the same time, across both pools.
- Stock ROCm 7.2.1 user mode on the patched kernel reports the same
  memory as on an unpatched kernel.

Mario Limonciello (2):
  drm/amdkfd: charge VRAM allocations by the domain they are placed in
  drm/amdkfd: factor out the BO create flags for VRAM allocations

Satya Devineni (1):
  drm/amdkfd: add a secondary local memory pool on APUs

 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c    |  32 ++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h    |   5 +
 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 242 ++++++++++++++----
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c      |  24 +-
 drivers/gpu/drm/amd/amdkfd/kfd_crat.c         |  19 ++
 .../gpu/drm/amd/include/kgd_kfd_interface.h   |   1 +
 include/uapi/linux/kfd_ioctl.h                |  12 +-
 include/uapi/linux/kfd_sysfs.h                |   5 +
 8 files changed, 281 insertions(+), 59 deletions(-)


base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.43.0

