Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24B5606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=loSdvmix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54BA6113733;
	Fri, 18 Dec 2026 14:24:57 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3BCF11374B
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 14:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=uogpiLgo43WVfcjXkJS+FA8KOeR6ldxl2C+nfaR6cDI=; t=1797603890; x=2112963890; 
 b=loSdvmix9iisClOACMpdP7fzhz56Is4PNWuCNPngEmluVCKtjH0zkfjqAhViIqK2SyKHmqVVlRN
 NgtkG1RowkS3tWqcvJi6yNHh3VSk2V9S4yEqwRLIZXRl5s0hq+lwh+cJk1lQSl2u3R8+X1fB7XtLK
 t8ZLol0BG5KgoFClm149RygnHFANxPctxnYFzDqehmBlL3OJLJHOBDuip90VRkeirP5SgBwg+gUaa
 QNgTFtBmRtsnQJSj8nKSq54aWCqDGLrP3JqteihTyaLikdVAR8JUFlbbs/479RMAUzKvi5yolSFCS
 kTotASpO/0zgQrKsNpmaKFOdOc3WLjY6kuEQ==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xeYt6-00000007ndR-3DRs; Fri, 18 Dec 2026 15:24:48 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Zakaria <zakaria.belkadi@inria.fr>
Subject: [PATCH 0/3] Once an userptr, always an userptr
Date: Fri, 18 Dec 2026 14:24:39 +0000
Message-ID: <20261218142442.53824-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some cleanups to the userptr code, most importantly last patch adds an
immutable "is userptr" to object flags and migrates many callers to the new
helper.

Note that the series depends on (to apply and build)
"drm/amdgpu: Stop using the creator's mm in the userptr checks"
which has been accepted but not appeared in trees yet.

Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>
Cc: Zakaria <zakaria.belkadi@inria.fr>

Tvrtko Ursulin (3):
  drm/amdgpu: Remove unused AMDGPU_AMDKFD_CREATE_USERPTR_BO
  drm/amdgpu: Check for null ttm before some ttm_to_amdgpu_ttm_tt
  drm/amdgpu: Add immutable bo is userptr flag

 .../gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c  | 16 +++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c        | 21 +++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c   |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c       |  9 ++++---
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.c    |  2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_object.h    | 18 +++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c       | 27 ++++++++-----------
 7 files changed, 50 insertions(+), 45 deletions(-)

-- 
2.56.1
