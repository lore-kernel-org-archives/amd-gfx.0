Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E710606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 17:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=LFtvyuy+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7D9710F0E5;
	Mon, 28 Dec 2026 17:42:53 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB10310F0C5;
 Mon, 28 Dec 2026 17:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=MEyyhfj/bABA2xGux7KY7CJvdHCWIFxHk1qhvqGsRWA=; t=1798479760; x=2113839760; 
 b=LFtvyuy+3IoeVLMkFF1uBgknF1hcM4NdIYDR2dc5oS8WNbjF+oeDrSKeNrkmo1RI/pCcbyAn+lT
 cfuMPK50eR4Xg6rgBIr9cgx0yuzKJoZND9kw6UIvO38tR+OvL+nNiqPewnhH4k2YDLFB2s1he6GdP
 qcRL9OFYuYRi5vnBIKdSmeYMnMXl2p7eelVzK0baoogAW+zvcJoGVNKeBHXlWHLz1PZzHEbcifMti
 lFSXZl2KNqQyoUnN9B6/BQ2HmroxMM60PXN5ypPw6CDnsNd1OKstKtXe3wAGpEXNGmSzrMnsLUxWA
 WEha4V4KyBVvMnzcrVfoC8Gxwjtg6787cW7Q==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xiEk3-0000000AnW0-0X56; Mon, 28 Dec 2026 18:42:39 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Peng Ju Zhou <PengJu.Zhou@amd.com>, Monk Liu <monk.liu@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Ruijing Dong <ruijing.dong@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Benjamin Cheng <benjamin.cheng@amd.com>, Yinjie Yao <yinjie.yao@amd.com>,
 Philip Yang <Philip.Yang@amd.com>, stable@vger.kernel.org
Subject: [PATCH v2 01/10] drm/amdgpu/vcn3: Fail job submission if VCN0 decode
 is disabled under SR-IOV
Date: Mon, 28 Dec 2026 17:42:24 +0000
Message-ID: <20261228174233.90250-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
References: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far vcn_v3_0_limit_sched() handles the harvested config and fails AV1
decoding job submissions, but under SR-IOV ring and it's scheduler can
also be disable in vcn_v3_0_hw_init() via the amdgpu_vcn_is_disabled_vcn()
check.

In which case sched.ready is set to false, and vcn_v3_0_limit_sched()
calls drm_sched_entity_modify_sched() with an unready scheduler, which
makes drm_sched_entity_select_rq() null entity->rq and following job
submission would trigger a null pointer dereference.

Fix it by repeating the same amdgpu_vcn_is_disabled_vcn() check inside
vcn_v3_0_limit_sched().

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: 564e3dcf7962 ("drm/amd/amdgpu: Recovery vcn instance iterate.")
Cc: Peng Ju Zhou <PengJu.Zhou@amd.com>
Cc: Monk Liu <monk.liu@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Ruijing Dong <ruijing.dong@amd.com>
Cc: "Christian König" <christian.koenig@amd.com>
Cc: Benjamin Cheng <benjamin.cheng@amd.com>
Cc: Yinjie Yao <yinjie.yao@amd.com>
Cc: Philip Yang <Philip.Yang@amd.com>
Cc: <stable@vger.kernel.org> # v5.15+
---
I am not entirely sure whether this is the right Fixes: target, but it
appears to have added sched->ready = false for the decode ring so I
*think* it may just as well be first time NULL pointer deref became
possible.

Compile tested only.
---
 drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c b/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c
index 2f7d5d562cb4..4f2cb70cb55e 100644
--- a/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c
@@ -1902,6 +1902,10 @@ static int vcn_v3_0_limit_sched(struct amdgpu_cs_parser *p,
 	if (p->adev->vcn.harvest_config & AMDGPU_VCN_HARVEST_VCN0)
 		return -EINVAL;
 
+	/* likewise if VCN0 decode is disabled (e.g. SR-IOV) */
+	if (amdgpu_vcn_is_disabled_vcn(p->adev, VCN_DECODE_RING, 0))
+		return -EINVAL;
+
 	/* wait for all jobs to finish before switching to instance 0 */
 	fence = amdgpu_ctx_get_fence(p->ctx, job->base.entity, ~0ull);
 	if (fence) {
-- 
2.56.1

