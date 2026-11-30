Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C6D606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 16:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=H/G3YGQ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28F6410E2E1;
	Mon, 30 Nov 2026 16:10:45 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01FBE10E2E1
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 16:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=UZtXcwi1HHd6CimCgGS5YKbMVKPXuVqI4xjZo++27Lw=; t=1796055038; x=2111415038; 
 b=H/G3YGQ5WzJIxIJh2eV0QeN64wEX6jD3A+An3SGGfLIqVq1JLQXeRyOKqBLp9xtVmAZpIdn6V0O
 /sJ2BuNp59QSLvkvvS4veWX1IQ1Ix6NZlEncnsHI+wL6uPqUegaoqc+9RER/vsJ+mwFHfwxEnFNn4
 JyNUOyzx2WjwK8SXUxDisazZXLHEuthrDe+Yc2lgD7pdq87TXTE9/ccqloQfQY+tpVeOqhZHMRyWQ
 CUxPP62Ebgp8aV3L3lonE+WFo+Trii0o7hMGnGNUUamCT7+pK3OTXAcbpcOhyJmdiPk0kim+dILts
 iYSfuT5tJKc2GVfbCuJZqGgbYlv3eqx0LJbg==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xY3xd-00000000DiO-0mc7; Mon, 30 Nov 2026 17:10:37 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [RFC 0/4] Use high priority scheduler workqueue for high priority
 rings
Date: Mon, 30 Nov 2026 16:10:12 +0000
Message-ID: <20261130161016.64542-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Last patch is the headline item while three preceding ones are hopefully fixes
for problems I stumbled upon while adding WQ_HIGHPRI. On those three more eyes
are definitely required since the init paths can be tricky.

Smoke tested on the Steam Deck and no explosions.

Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Timur Kristóf <timur.kristof@gmail.com>

Tvrtko Ursulin (4):
  drm/amdgpu: Free trail_fence_offs when freeing rings
  drm/amdgpu: Cleanup on ring failure
  drm/amdgpu: Unconfuse amdgpu_ring_init()
  drm/amdgpu: Use high priority scheduler workqueue for high priority
    rings

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  |  4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 68 +++++++++++++---------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  1 +
 4 files changed, 45 insertions(+), 29 deletions(-)

-- 
2.56.0
