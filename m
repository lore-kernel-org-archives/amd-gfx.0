Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375B5606A33D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 16:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJZq8t44
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D02A61138C7;
	Fri, 18 Dec 2026 16:47:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E31181138C7;
 Fri, 18 Dec 2026 16:47:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 62B5261CE9;
 Fri, 18 Dec 2026 16:47:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4201F1F000DB;
 Fri, 18 Dec 2026 16:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612471;
 bh=mBNtxG9HRsqWsqG7zE3vMiFed8XuOrNvlVkb9F52MSg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=hJZq8t44HbxBxcl3rcUjCpckaqZ9HMOUCUhI/8yuQpcaiiAO1IKVl3W8+z3nQLQVu
 3Q0WZZy+eS0krv/weGWRgZqUb9etzDrrEu8Jm2emQon/fCkqv492THj4lMi1p77//T
 8Ol/K8uWCCXB/wZdIUBKtcHRx8LS/FLSQjqzfVeafyVmieNR5TkpxlAfXeyAner3K9
 904HbnSF4ByJqX0EJrJ5sfAGSB5V95K+sLp4TkpVYY9j9Rd7nTF/f/3KH3JsA3Iz3+
 fYUuz/6uJqO8pewAqZauzVuXTJIg6Ep3VCLPG3rPhxMGHNAUPA442/S03g1W1DrdIq
 XOrDFMmGoBdfA==
From: Sasha Levin <sashal@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Tom St Denis <tom.stdenis@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Subject: [PATCH 2/2] drm/amdgpu: take srbm_mutex before grbm_idx_mutex in
 amdgpu_debugfs_regs2_op()
Date: Fri, 18 Dec 2026 11:47:48 -0500
Message-ID: <20261218164748.3544072-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164748.3544072-1-sashal@kernel.org>
References: <20261218164748.3544072-1-sashal@kernel.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When both use_grbm and use_srbm are set on an amdgpu_regs2 file,
amdgpu_debugfs_regs2_op() takes srbm_mutex while holding grbm_idx_mutex.
The KFD cu_occupancy read path takes them the other way around in
lock_spi_csq_mutexes(), so the two can deadlock on the same device.
Lockdep reports it on the first such access, since amdgpu_lockdep_init()
records the srbm_mutex -> grbm_idx_mutex order at module load.

Do the se/sh range check first, then take srbm_mutex before
grbm_idx_mutex. The release order is already the reverse of that.

Found with slockdep.

Fixes: 37df9560cd3e ("drm/amd/amdgpu: New debugfs interface for MMIO registers (v5)")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Stable backports need patch 1/2 as well. Without it, this patch inverts
the lock order against gfx_v7_0_constants_init() on CIK GPUs.

 drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
index 9d774f27e4682..94a5dba4a27d3 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_debugfs.c
@@ -285,10 +285,6 @@ static ssize_t amdgpu_debugfs_regs2_op(struct file *f, char __user *buf, u32 off
 			mutex_unlock(&rd->lock);
 			return -EINVAL;
 		}
-		mutex_lock(&adev->grbm_idx_mutex);
-		amdgpu_gfx_select_se_sh(adev, rd->id.grbm.se,
-						  rd->id.grbm.sh,
-						  rd->id.grbm.instance, rd->id.xcc_id);
 	}
 
 	if (rd->id.use_srbm) {
@@ -297,6 +293,13 @@ static ssize_t amdgpu_debugfs_regs2_op(struct file *f, char __user *buf, u32 off
 					    rd->id.srbm.queue, rd->id.srbm.vmid, rd->id.xcc_id);
 	}
 
+	if (rd->id.use_grbm) {
+		mutex_lock(&adev->grbm_idx_mutex);
+		amdgpu_gfx_select_se_sh(adev, rd->id.grbm.se,
+						  rd->id.grbm.sh,
+						  rd->id.grbm.instance, rd->id.xcc_id);
+	}
+
 	if (rd->id.pg_lock)
 		mutex_lock(&adev->pm.mutex);
 
-- 
2.53.0

