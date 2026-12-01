Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00B1606A330
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 10:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=rDwWuefw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 423FC10F799;
	Tue,  1 Dec 2026 10:40:03 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 702CC10F799
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 10:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=s6GwcbZxcT+8FvglKUp51+20/boXEf1xGx89G1ab9W8=; t=1796121596; x=2111481596; 
 b=rDwWuefwZvN/LV2rMiZx4UfJE4K2lAOK0W71nYtDASEyH0VqsF+vE7DiEbN2a7cjigxyIP5F5yY
 L9JZqNJqjAUCHJWjgeTCG+ZTyot5MrVrbIt8whGtnJ5dDg7Q+1/b5yq+VgpGsHo3DP2lfdnbASyxW
 jdBVfjV9fvje/jjbe3ZG8y8kIubA0755yOd2q4MrzOvd06m+b3U31HZ6QPV4PYFxZA77wmp9pgfQn
 tI23EtSyq2yOgjbBYfNb+tTRrr+xzwkkeHQo59dUX2Ki46jM93s/uVAwIg8Rq0P79AFw7xkLZGpWG
 Dh4nnWWnDqh7MXB33vkLymKLpDH6vvR3jnEg==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xYLH8-00000000bCJ-36wP; Tue, 01 Dec 2026 11:39:54 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>
Subject: [RFC v2 0/4] Use high priority scheduler workqueue for high priority
 rings
Date: Tue,  1 Dec 2026 10:39:49 +0000
Message-ID: <20261201103953.74817-1-tvrtko.ursulin@igalia.com>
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

v2:
 * Lets see if I fixed the sashiko bugs.. change log in patch 2.

Tvrtko Ursulin (4):
  drm/amdgpu: Free trail_fence_offs when freeing rings
  drm/amdgpu: Cleanup on ring failure
  drm/amdgpu: Unconfuse amdgpu_ring_init()
  drm/amdgpu: Use high priority scheduler workqueue for high priority
    rings

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_fence.c  | 59 ++++++++------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c   | 92 ++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_ring.h   |  4 +
 4 files changed, 102 insertions(+), 54 deletions(-)

-- 
2.56.0

