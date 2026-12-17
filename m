Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB2F606A32C
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJzV3UX9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5701410EFF3;
	Thu, 17 Dec 2026 13:58:43 +0000 (UTC)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCDAB10E4E9
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 10:47:49 +0000 (UTC)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f1713db53aso875805ad.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 02:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797504469; x=1798109269; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nCg7j2OzFlqljCFjZPbYQT1iizBvskDJsDEDNovOoYI=;
 b=qJzV3UX9fxAQOdwqc1RXg/S1WBVnk+dIVfPNwrfVupn3Nn4SjBu1F/ZOTV6smWtsX5
 7Pod6qIixlKtJhs8YlODcl+XWk5kGvwPH7rl/6FcnjkkoF50hthwaQ1kVyStYrOqzXfr
 t7gEbUBaBgTfg+y/COtWHzQAo0rsw8w6cScffu+MiJc6531H0sk3Ct7x6v2SXTuy2qOv
 e68abeM2vJiZ1E3OQ1Sp/t52+w6GEskex48mPqftQdnJE6ak3MpZb3ABx8CyH03dCTj5
 EnAk6TRWLqbz4vtuZ7laB7cBPbryo5Tc3Jetzckb5lJVuVVX0umBhRC0NDssxxsDavVr
 Elyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504469; x=1798109269;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nCg7j2OzFlqljCFjZPbYQT1iizBvskDJsDEDNovOoYI=;
 b=Q5vdNs163j76Uv9n9LNnVMXIoTXRX/Xufjus5QMv6eb8OFS9pv7h9fm1Bc2S8dk4LZ
 rbBlil4ucowYdHk7TN3Ug+pVuBAwh4ekw+m3G3jsZfwZHBZ3IF2xYKoeQ3sWFgu6aQJK
 j7bd8tk8Cm9vZ8rPEcRxMM7lTZzhoTKhJO8ARx5tMjCkHAuq9O3OtkDK2Nx7vQTKocer
 8Sp89HZ9QfDLVRgZLv6ZZvllNuM0R4xR+IACDJM32zS26XmOpa1+LW3nYib4HixsNyps
 AAb9BW/F2h0tLmWsaa60GQJ08h7nHOoDVrMzftmk+NBY2w6KxoPgx/egWOES4aP2kZh2
 B4fA==
X-Gm-Message-State: AB4q+uHHTNS2LQrW5DQTs9+tvD6zJG5Fzj6gPnkES5jbbgdYIPolVeFy
 pq4H2cu2g5O72qg6I4Q5Bi1Ia5iKQWsOYA/0fNUQY/pfYKFlyl0wbiW1
X-Gm-Gg: AZFdTZdVD8AwnRbBKXgLe1FBTw7AFumkaRsyO3t8wv5tmXS+elH9u/ac4AFruLrJOsB
 7FKUIxo6LRazIEOTak7kurWOszs9umA33yBcbV/poADio9abKe0Gn5WKvLP0htbRcJdXrd6R5nY
 pshU/o7Hc4m950ADXKqptz/7jRivMg/dijzTwVYLUrO3vxkj90qdtMD1upz9RXsa+31Z0p6mk3S
 XpgI6WjshlpxzV5rI08z76s5ceU1lMtHv7aJm6sOSX0kzDRyGKimOIDDIb3X2S0OuxPK8ooZGrz
 pytiNASyR+dfY7rgtCeIONpoCygA8wVI7VwKSBd04PVoExaUAckByeZdWMS1bSM0Kivks6sjGwf
 E+Ao8Cn0k9fAQB9OMCOVkYvBmhwApKb/CSXO2kbWzJ50ehkba6gUSrODpauppc1pkgznSm9lHy8
 cgmrDIAJiC/lCPKWsw1m2pglulI7wUq7+Jz3iDqjyofCEvui6knAlfGAoRuvMJnuBtwwetjdXI0
 n3XT9lXB0evm0lJOXpuXOTE+i2nU68PEZuiXP5ugQvqmhetlKRoVfmMgnJAOQvSwzFKEaOntMtb
 1cBg7l8VCZA+TU9K87CifMJYnjfQCU4IXzabd+6LY+aLU/hwRvmrF1BdDKKVdsSDUn5F
X-Received: by 2002:a17:90b:3904:b0:3b9:576f:17e9 with SMTP id
 98e67ed59e1d1-3b97002737bmr1904574a91.6.1797504469273; 
 Thu, 17 Dec 2026 02:47:49 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm15537209a91.3.2026.12.17.02.47.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:47:48 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v2 0/2] drm/amdgpu/userq: fix userptr revalidation and MMU
 notifier race
Date: Thu, 17 Dec 2026 18:47:43 +0800
Message-ID: <20261217104745.583789-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:58:42 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This v2 series addresses all 8 issues reported by Sashiko AI review on
v1 while keeping the diff minimal and scoped to userptr VM restore:

1. Patch 1 splits eviction-fence allocation (amdgpu_evf_mgr_alloc_fence())
   and lock-safe installation (amdgpu_evf_mgr_install_fence()), fixes
   RCU old-fence ref release ordering, and annotates evf_mgr->shutdown.
2. Patch 2 fixes userptr revalidation in
   amdgpu_userq_vm_validate_and_restore_queue():
   - Validates userptr BOs from locked individual objects under &exec
     while skipping KFD-managed BOs (bo->kfd_bo != NULL) and BOs no
     longer mapped in the VM (fixing the closed wptr_obj loop and
     unlocked amdgpu_vm_bo_find() UAF).
   - Locks tracked range->bo objects across retry passes, keys the
     HMM xarray by BO pointer, checks xa_store() allocation failures,
     and avoids redundant re-faulting via notifier_seq tracking on
     struct amdgpu_ttm_tt.
   - Handles -EFAULT/-EPERM/-ESRCH (keeping PTEs cleared) and bounded
     -EAGAIN retries with delayed resume_work backoff so userqueues do
     not stall or livelock amdgpu_userq_ensure_ev_fence().
   - Reserves one BOOKKEEP fence slot per locked BO prior to acquiring
     adev->notifier_lock, verifies all userptr BOs under
     adev->notifier_lock before installing the eviction fence, and
     passes &exec.ticket to amdgpu_vm_handle_moved().

Notes:
- Compile-tested incrementally on x86_64 (W=1, CONFIG_DRM_AMDGPU=m across
  CONFIG_DRM_AMDGPU_USERPTR=y/n and CONFIG_HSA_AMD=y/n) with no new
  warnings; not hardware-tested on GFX11/GFX12.
- Authored and reviewed with AI assistance against
  agd5f/linux@amd-staging-drm-next.

Li Sheng (2):
  drm/amdgpu: split eviction fence allocation and installation
  drm/amdgpu/userq: revalidate userptr BOs from individual VM list on
    restore

 .../drm/amd/amdgpu/amdgpu_eviction_fence.c    |  58 +++-
 .../drm/amd/amdgpu/amdgpu_eviction_fence.h    |   7 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       |  36 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h       |   6 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c     | 281 +++++++++++++++---
 5 files changed, 334 insertions(+), 54 deletions(-)

-- 
2.56.1

