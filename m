Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC3F606A32E
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFR3m0jx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA83410E417;
	Thu, 17 Dec 2026 13:04:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FA0010E812;
 Thu, 17 Dec 2026 13:04:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E84EA62435;
 Thu, 17 Dec 2026 13:04:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D901F00936;
 Thu, 17 Dec 2026 13:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512652;
 bh=DzSJd0qSXns/tgrBzEqSDL1EOFrm8cGISgBZ+bTH4Uk=;
 h=From:To:Cc:Subject:Date;
 b=YFR3m0jxUY1U5pknn0tezlR8bFytoZYkz+GELp00wp2QVcyCKtNHHCvLgdQKt4l4C
 OwDP44TenDBybTCNTGEv9TZnX92/7aLP/Ty0JaLVKWxstY5Ldq7D6XyYFaiMxCvCTd
 slzKGpjsMzK/q46+uiE+Dw3KfXX+t33laVDIod7I8X5Qe6uFrtT6TrL1Xn3t4BpvBS
 cbVcylgG4aYHRdkJvOtG9dmM1ixMpSf0RS8ub0ripD6BwlYWV/u0KgqmljyiC3WF1K
 CGywIqdyJc8fVzg9bxno+ug3qNyTtxYBMnAgX6l3fZvmfdynSpfsyYwLrv04PHPCT2
 XCmEIe3oJBnUQ==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>,
 Feifei Xu <Feifei.Xu@amd.com>
Subject: [PATCH] drm/amdgpu: Initialize the reset control mutex
Date: Thu, 17 Dec 2026 08:04:10 -0500
Message-ID: <20261217130410.2741215-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reset_lock mutex of struct amdgpu_reset_control is taken by the
mode2 reset of aldebaran and soc_v1_0 and by the XGMI reset-on-init
handler, but no reset control ever initializes it: the reset init
functions only kzalloc the structure. On a kernel with
CONFIG_DEBUG_MUTEXES, the first mode2 reset of an MI200 or MI300 class
GPU, or the reset of an XGMI hive during driver load, warns with
DEBUG_LOCKS_WARN_ON(lock->magic != lock) and turns off lock debugging
for the rest of the boot. Such a reset runs after a GPU hang, a RAS
error or a PCI error, or when root reads the amdgpu_gpu_recover
debugfs file.

Initialize the mutex where each reset control is allocated.

The perform_reset handlers take the reset_lock of every device in the
reset list one after another, so on an XGMI hive several locks of the
same class are held together, which lockdep would now report as
recursive locking. Every caller holds the reset domain semaphore of
the first device in the list for writing across perform_reset, so take
the locks with mutex_lock_nest_lock() on that semaphore.

Found while reading the code around a lockdep report from slockdep.

Fixes: 142600e854b1 ("drm/amdgpu: Add mode2 reset support for aldebaran")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/aldebaran.c      | 4 +++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c   | 3 ++-
 drivers/gpu/drm/amd/amdgpu/sienna_cichlid.c | 1 +
 drivers/gpu/drm/amd/amdgpu/smu_v13_0_10.c   | 1 +
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.c       | 4 +++-
 5 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/aldebaran.c b/drivers/gpu/drm/amd/amdgpu/aldebaran.c
index 8686c6dc2c08f..008a6d749ffc0 100644
--- a/drivers/gpu/drm/amd/amdgpu/aldebaran.c
+++ b/drivers/gpu/drm/amd/amdgpu/aldebaran.c
@@ -169,7 +169,8 @@ aldebaran_mode2_perform_reset(struct amdgpu_reset_control *reset_ctl,
 	}
 
 	list_for_each_entry(tmp_adev, reset_device_list, reset_list) {
-		mutex_lock(&tmp_adev->reset_cntl->reset_lock);
+		mutex_lock_nest_lock(&tmp_adev->reset_cntl->reset_lock,
+				     &adev->reset_domain->sem);
 		tmp_adev->reset_cntl->active_reset = AMD_RESET_METHOD_MODE2;
 	}
 	/*
@@ -456,6 +457,7 @@ int aldebaran_reset_init(struct amdgpu_device *adev)
 	reset_ctl->active_reset = AMD_RESET_METHOD_NONE;
 	reset_ctl->get_reset_handler = aldebaran_get_reset_handler;
 
+	mutex_init(&reset_ctl->reset_lock);
 	INIT_WORK(&reset_ctl->reset_work, reset_ctl->async_reset);
 	/* Only mode2 is handled through reset control now */
 	reset_ctl->reset_handlers = &aldebaran_rst_handlers;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
index c8016fa55a92f..19479b9b1d0c3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_reset.c
@@ -110,7 +110,8 @@ static int amdgpu_reset_xgmi_reset_on_init_perform_reset(
 	dev_dbg(adev->dev, "xgmi roi - hw reset\n");
 
 	list_for_each_entry(tmp_adev, reset_device_list, reset_list) {
-		mutex_lock(&tmp_adev->reset_cntl->reset_lock);
+		mutex_lock_nest_lock(&tmp_adev->reset_cntl->reset_lock,
+				     &adev->reset_domain->sem);
 		tmp_adev->reset_cntl->active_reset =
 			amdgpu_asic_reset_method(adev);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/sienna_cichlid.c b/drivers/gpu/drm/amd/amdgpu/sienna_cichlid.c
index cb58032109e2f..a38f1bdb57eb6 100644
--- a/drivers/gpu/drm/amd/amdgpu/sienna_cichlid.c
+++ b/drivers/gpu/drm/amd/amdgpu/sienna_cichlid.c
@@ -282,6 +282,7 @@ int sienna_cichlid_reset_init(struct amdgpu_device *adev)
 	reset_ctl->active_reset = AMD_RESET_METHOD_NONE;
 	reset_ctl->get_reset_handler = sienna_cichlid_get_reset_handler;
 
+	mutex_init(&reset_ctl->reset_lock);
 	INIT_WORK(&reset_ctl->reset_work, reset_ctl->async_reset);
 	/* Only mode2 is handled through reset control now */
 	reset_ctl->reset_handlers = &sienna_cichlid_rst_handlers;
diff --git a/drivers/gpu/drm/amd/amdgpu/smu_v13_0_10.c b/drivers/gpu/drm/amd/amdgpu/smu_v13_0_10.c
index 11a574e8d3d7d..7f50ec0286f7e 100644
--- a/drivers/gpu/drm/amd/amdgpu/smu_v13_0_10.c
+++ b/drivers/gpu/drm/amd/amdgpu/smu_v13_0_10.c
@@ -279,6 +279,7 @@ int smu_v13_0_10_reset_init(struct amdgpu_device *adev)
 	reset_ctl->active_reset = AMD_RESET_METHOD_NONE;
 	reset_ctl->get_reset_handler = smu_v13_0_10_get_reset_handler;
 
+	mutex_init(&reset_ctl->reset_lock);
 	INIT_WORK(&reset_ctl->reset_work, reset_ctl->async_reset);
 	/* Only mode2 is handled through reset control now */
 	reset_ctl->reset_handlers = &smu_v13_0_10_rst_handlers;
diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
index b83e4e0c43097..8e396bf4d1943 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
@@ -595,7 +595,8 @@ soc_v1_0_mode2_perform_reset(struct amdgpu_reset_control *reset_ctl,
 		return -EINVAL;
 
 	list_for_each_entry(tmp_adev, reset_device_list, reset_list) {
-		mutex_lock(&tmp_adev->reset_cntl->reset_lock);
+		mutex_lock_nest_lock(&tmp_adev->reset_cntl->reset_lock,
+				     &adev->reset_domain->sem);
 		tmp_adev->reset_cntl->active_reset = AMD_RESET_METHOD_MODE2;
 	}
 
@@ -760,6 +761,7 @@ int soc_v1_0_reset_init(struct amdgpu_device *adev)
 	reset_ctl->active_reset = AMD_RESET_METHOD_NONE;
 	reset_ctl->get_reset_handler = soc_v1_0_get_reset_handler;
 
+	mutex_init(&reset_ctl->reset_lock);
 	INIT_WORK(&reset_ctl->reset_work, reset_ctl->async_reset);
 	/* Only mode2 is handled through reset control now */
 	reset_ctl->reset_handlers = &soc_v1_0_rst_handlers;
-- 
2.53.0

