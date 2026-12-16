Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E92606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=mZo3n3/O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A75E112D99;
	Thu, 17 Dec 2026 08:06:05 +0000 (UTC)
Received: from mail3-relais-sop.national.inria.fr
 (mail3-relais-sop.national.inria.fr [192.134.164.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9736610EA8B
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inria.fr; s=dc;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=y0OUC7bkGXQhY4YZbxarGXecokIW81Gt/aCmb1xsr9o=;
 b=mZo3n3/ObKKggsHg4hXswNI3B+eZoyJkBt/BbhBZeCu7zEPfFsfUmNYH
 QM5W9cN5tjpPnRTK/dNLGg2AniRT33b0tEpuVqQJPRiDHg/OJ2LuIqm+i
 qP/E/+zaEp2vH55Tek7eSEozxEf7yD7OvqDF1jwXacIrjWhp4dQeGCLOO M=;
X-CSE-ConnectionGUID: 8XigMkVrSCekIU6NAfdQxQ==
X-CSE-MsgGUID: 7Bbt7NhdQ0OoA19+6NAh/A==
Authentication-Results: mail3-relais-sop.national.inria.fr;
 dkim=none (message not signed) header.i=none;
 spf=SoftFail smtp.mailfrom=zakaria.belkadi@inria.fr;
 dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; d="scan'208";a="165892686"
Received: from 88-161-169-128.subs.proxad.net (HELO localhost.localdomain)
 ([88.161.169.128]) by mail3-relais-sop.national.inria.fr with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:29:50 +0100
From: Zakaria <zakaria.belkadi@inria.fr>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, florence.schadle@ssi.gouv.fr,
 frederic.tronel@centralesupelec.fr, louis.rilling@irisa.fr
Subject: [PATCH v2] drm/amdgpu: Reject userptr BOs in amdgpu_cs_find_mapping()
Date: Wed, 16 Dec 2026 22:29:23 +0100
Message-Id: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:05:59 +0000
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

Userptr BOs are not supported by the UVD, VCE and VCN rings that
parse or patch their IBs. Reject them when these paths look up a BO.

Suggested-by: Christian König <christian.koenig@amd.com>
Fixes: 66c28d6df2d8 ("drm/amdgpu: patch the IBs for the second UVD instance v2")
Cc: stable@vger.kernel.org
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
---
v2: reject every userptr BO in amdgpu_cs_find_mapping() instead of a
    read-only one in the UVD 7 hook (Christian)

v1: https://lore.kernel.org/amd-gfx/20261216095042.253728-1-zakaria.belkadi@inria.fr/

Compile-tested only on x86_64, as I don't have access to the MI50 at the
moment.

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
index e552ee0..229d521 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
@@ -1836,6 +1836,9 @@ int amdgpu_cs_find_mapping(struct amdgpu_cs_parser *parser,
 	*bo = mapping->bo_va->base.bo;
 	*map = mapping;
 
+	if (amdgpu_ttm_tt_is_userptr((*bo)->tbo.ttm))
+		return -EINVAL;
+
 	/* Double check that the BO is reserved by this CS */
 	if (dma_resv_locking_ctx((*bo)->tbo.base.resv) != drm_exec_ticket(&parser->exec))
 		return -EINVAL;
