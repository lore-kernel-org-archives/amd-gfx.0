Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34850606A698
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ykc1uJSO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C76741138C5;
	Fri, 18 Dec 2026 16:47:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 029751138C5;
 Fri, 18 Dec 2026 16:47:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2C3E062A17;
 Fri, 18 Dec 2026 16:47:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AEE41F000DD;
 Fri, 18 Dec 2026 16:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612470;
 bh=QfrPEtQKavTvjZ6L2kUT/Cs1LmZUvawU6zdn4ydFHIg=;
 h=From:To:Cc:Subject:Date;
 b=Ykc1uJSOTTH9ZPv/IjXr7Yxt6QKvvXf4elmdEFUmuaXs88EbsZO9y3WbHRtWbohNc
 +1xycoByuriRTKJa+up2ByIYQMeIGjER30s2DdepgH3aqWD5+iH5tIqhstdejHAa3n
 p/3r0Io+4FEdjT26LfOuO14MGIS4GeRl3GnoYrNjnVV/78OBSJpG7kErogaLNdjd9Y
 eKPMFGRF3tbWQq0sItAUMGTegZNdvs7+srweAR9AaXgJY8t6nQ0cji3mowUFpu9YlT
 vo72E16chb/mqxV8rqeQ3qC9rLZEHbiMbH9PtLweW07VHVD9ymYiFiq7eCgs2AxRFs
 OBM1BSWQbEDJQ==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Tom St Denis <tom.stdenis@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 1/2] drm/amdgpu/gfx7: take srbm_mutex before grbm_idx_mutex in
 gfx_v7_0_constants_init()
Date: Fri, 18 Dec 2026 11:47:47 -0500
Message-ID: <20261218164748.3544072-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gfx_v7_0_constants_init() takes srbm_mutex while holding grbm_idx_mutex,
once directly and once in gfx_v7_0_init_compute_vmid(). That's the
reverse of the srbm_mutex -> grbm_idx_mutex order amdgpu_lockdep_init()
records at module load, so with lockdep enabled gfx hw_init on a CIK
GPU triggers a circular locking report.

Take srbm_mutex before grbm_idx_mutex for the whole section and drop
the nested srbm_mutex lock/unlock pairs. The register writes don't
change.

Found while reviewing a fix for a slockdep report.

Fixes: 1d0f5838b126 ("drm/amdgpu: Add lockdep annotations for lock ordering validation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
index 3c9e478d5f6e7..2c8b80eeee870 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v7_0.c
@@ -1836,7 +1836,6 @@ static void gfx_v7_0_init_compute_vmid(struct amdgpu_device *adev)
 	sh_mem_config = SH_MEM_ALIGNMENT_MODE_UNALIGNED <<
 			SH_MEM_CONFIG__ALIGNMENT_MODE__SHIFT;
 	sh_mem_config |= MTYPE_NONCACHED << SH_MEM_CONFIG__DEFAULT_MTYPE__SHIFT;
-	mutex_lock(&adev->srbm_mutex);
 	for_each_uq_gfx_vmid(i, adev) {
 		cik_srbm_select(adev, 0, 0, 0, i);
 		/* CP and shaders */
@@ -1846,7 +1845,6 @@ static void gfx_v7_0_init_compute_vmid(struct amdgpu_device *adev)
 		WREG32(mmSH_MEM_BASES, sh_mem_bases);
 	}
 	cik_srbm_select(adev, 0, 0, 0, 0);
-	mutex_unlock(&adev->srbm_mutex);
 
 	/* Initialize all compute VMIDs to have no GDS, GWS, or OA
 	   access. These should be enabled by FW for target VMIDs. */
@@ -1912,6 +1910,7 @@ static void gfx_v7_0_constants_init(struct amdgpu_device *adev)
 	       (0x30 << CP_MEQ_THRESHOLDS__MEQ1_START__SHIFT) |
 	       (0x60 << CP_MEQ_THRESHOLDS__MEQ2_START__SHIFT));
 
+	mutex_lock(&adev->srbm_mutex);
 	mutex_lock(&adev->grbm_idx_mutex);
 	/*
 	 * making sure that the following register writes will be broadcasted
@@ -1937,7 +1936,6 @@ static void gfx_v7_0_constants_init(struct amdgpu_device *adev)
 				   INDEX_STRIDE, 3);
 	WREG32(mmSH_STATIC_MEM_CONFIG, sh_static_mem_cfg);
 
-	mutex_lock(&adev->srbm_mutex);
 	for_each_vmid_and_zero(i, adev, 0) {
 		if (i == 0)
 			sh_mem_base = 0;
@@ -1951,7 +1949,6 @@ static void gfx_v7_0_constants_init(struct amdgpu_device *adev)
 		WREG32(mmSH_MEM_BASES, sh_mem_base);
 	}
 	cik_srbm_select(adev, 0, 0, 0, 0);
-	mutex_unlock(&adev->srbm_mutex);
 
 	gfx_v7_0_init_compute_vmid(adev);
 	gfx_v7_0_init_gds_vmid(adev);
@@ -2017,6 +2014,7 @@ static void gfx_v7_0_constants_init(struct amdgpu_device *adev)
 	WREG32(mmSPI_ARB_PRIORITY, tmp);
 
 	mutex_unlock(&adev->grbm_idx_mutex);
+	mutex_unlock(&adev->srbm_mutex);
 
 	udelay(50);
 }
-- 
2.53.0

