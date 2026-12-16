Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF05F606A320
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=lP7X9QH2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4203A11298C;
	Wed, 16 Dec 2026 14:26:37 +0000 (UTC)
Received: from mail2-relais-roc.national.inria.fr
 (mail2-relais-roc.national.inria.fr [192.134.164.83])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 407B911267E
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inria.fr; s=dc;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=d/WIYAGoOmeOizjKDFYCvbSqAwKnWFU33lsM2ImoG40=;
 b=lP7X9QH2eN7I+5++ND5+HXaue4R12SQ5Wbw5MT5RCmSZQ/myJLJGl5o7
 sCCUmriKOc3sg1A+NhUAq58h71KhJD2J6mzuz2a8f++uzkcQivTWBrEiX
 T+tDv8mzj2dxUejbsWoLo03KMzs/sGF+5q0jjrtefTL+eCxDPBk2GX5xt 8=;
X-CSE-ConnectionGUID: ascDCyVUTsWowWcaXC3ieA==
X-CSE-MsgGUID: bROCV7uFSe6ZiRzcZTQtcw==
Authentication-Results: mail2-relais-roc.national.inria.fr;
 dkim=none (message not signed) header.i=none;
 spf=SoftFail smtp.mailfrom=zakaria.belkadi@inria.fr;
 dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,106,1794870000"; d="scan'208";a="310772038"
Received: from unknown (HELO Dellisimo.rennes.centralesupelec.fr)
 ([192.70.40.1]) by mail2-relais-roc.national.inria.fr with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:51:06 +0100
From: Zakaria <zakaria.belkadi@inria.fr>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, frederic.tronel@centralesupelec.fr,
 louis.rilling@irisa.fr, florence.schadle@ssi.gouv.fr
Subject: [PATCH] drm/amdgpu: Reject read-only userptr IBs on the second UVD 7
 decode ring
Date: Wed, 16 Dec 2026 10:50:42 +0100
Message-Id: <20261216095042.253728-1-zakaria.belkadi@inria.fr>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 14:26:36 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zakaria Belkadi <zakaria.belkadi@inria.fr>

The kernel must not write to a read-only userptr BO: its backing pages
were obtained without requesting write access. On the second UVD 7
instance (Vega20 only), the decode ring patches the IB in place, and
nothing prevents the IB from being such a BO.

Reject a read-only userptr IB there. IBs that are only read, as on the
first instance, are still accepted.

Fixes: 66c28d6df2d8 ("drm/amdgpu: patch the IBs for the second UVD instance v2")
Cc: stable@vger.kernel.org
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
---
Hi,

Tested on v7.4-rc7 on a Radeon Instinct MI50 (Vega20), as a non-root
user with access to the render node.

Without the patch, the driver accepts as IB a read-only userptr BO
over a page the user mapped read-only, and each submission that runs
on the second instance adds 0x1200 to every second 32-bit word of
that page.

With the patch, the submission fails with -EINVAL on the second
instance and the page is unchanged. It is still accepted on the first
instance, and hardware decode keeps running on both.

The bug was found as part of research on a bug pattern, assisted by
AI. A test program is available on request.

diff --git a/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c b/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c
index 48eac56..81a7510 100644
--- a/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/uvd_v7_0.c
@@ -1295,12 +1295,27 @@ static int uvd_v7_0_ring_patch_cs_in_place(struct amdgpu_cs_parser *p,
 					   struct amdgpu_ib *ib)
 {
 	struct amdgpu_ring *ring = amdgpu_job_ring(job);
+	struct amdgpu_device *adev = ring->adev;
+	struct amdgpu_bo_va_mapping *map;
+	struct amdgpu_bo *bo;
+	uint64_t addr;
 	unsigned i;
+	int r;
 
 	/* No patching necessary for the first instance */
 	if (!ring->me)
 		return 0;
 
+	addr = ib->gpu_addr & AMDGPU_GMC_HOLE_MASK;
+	r = amdgpu_cs_find_mapping(p, addr, &bo, &map);
+	if (r) {
+		DRM_ERROR("Can't find BO for addr 0x%08llx\n", addr);
+		return r;
+	}
+
+	if (amdgpu_ttm_tt_is_readonly(bo->tbo.ttm))
+		return -EINVAL;
+
 	for (i = 0; i < ib->length_dw; i += 2) {
 		uint32_t reg = amdgpu_ib_get_value(ib, i);
 
