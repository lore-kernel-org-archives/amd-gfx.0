Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AB8606A32C
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CWhPLWKr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2220410EC2D;
	Tue,  1 Dec 2026 05:52:43 +0000 (UTC)
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com
 [203.205.221.164])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B55D310E049;
 Tue,  1 Dec 2026 05:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796104352; bh=Xg2ZvYBNwHrA2LfqaD7hC0PSoW3/qO75Hz2iIm4zyd4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CWhPLWKrJw2cuIvuo/DSYCf7ax8Iicr1BlY64TRiaz4rgwoWu9tlh1AxFD4KKls4e
 bLrnKx+QWrGFds2MN1PQh4HSRR/3KYRya+2e9ubxoVnx2FD96e85KMHlxgnMpOfMPS
 N0+d3e2gVihc1X2pnkHWb53LAZuUlQfdPrzXU7rw=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id D1C974B8; Tue, 01 Dec 2026 13:52:28 +0800
X-QQ-mid: xmsmtpt1796104348tdsc49u72
Message-ID: <tencent_90933440D34FACA121875E13683CE1BC3309@qq.com>
X-QQ-XMAILINFO: NaMvLgwjnAy73NydKyQxV9skaTWioBiuaobU+Hd1KWMyZ6GNZqWJhFKCt/ULvg
 yuxXoA5TDWeFPTKCE+GagcnCvQpsLNItdHV/JYdK+0d+RaYVegDsz2QnTwHxfi1+PyGT0BREypyl
 Key6+Hip2/2zwvWCUqr5TombDl4BRULvPQJeXfwBZG6xr6J8n5FfXwA4g9x10E4JlHPSejWUeUly
 fUY+et2d7298R0NVzpHE0tWN3t6FsSL9+sHp5GJTc3l1klr2ApnivNy4ElNV1X20MdEy7W69y/xB
 BTnbQ8uRKUkbW3k/5I7xAgo2PELnXECCdJlD4Pvyp9uic3Qw2Jz8yUPGOC+2xizdvRY7SggJCbgp
 t034NIdlr7B+z+FrbuMl9TVNSWoD3/GfYnEmXvdESomelHvRSJzbhV3+qb1IeH4DJ0YoirWZEa0+
 cnb0/nU/rOwA8KAH8yH5sIRVAdq4Geb96LIAZyDI7USgcOyGJJ6lHTJvO950dznrmIKyaZaU8KKM
 z8P53k4LHvPM4/Elc/9W9Fh+9/Q0Rcp9tZuhM5pqz8UlwSRaAu0Y3Y0/TixiTNHupQnKmMCMKWK8
 U5TsEmCbiLriwgY/L3jMdtvqQM7FMElSCVBYdbmw/y4oUm731IVXqn7lgWghLemqtsXTC3IZVIfs
 Bns9iDz/T/PsCTc9H3cAqUOB3S+sTAV5suyUmwOAYXn2GkU4ElYkYJ7f/Y7pC96Xw/dWpu2oJzcq
 QosVZI6VLMWEQ+m93j8P/6pZWpy6b0ief478Kv5p7ympb1fT/I274ZV+i/OHgX1eDz9Ml+Na5vlH
 tAojRyJaaXNoliI8213oAoRmcaw4xWQy6pc1ugVjCbKd32nYmYYxciCKcAQKPGceGqH3fQdr2GDG
 NiclQMHO2x2uugnVW/Xxjs+a9QfW0CiuJlBWOASKayiPgN+2no2Ia405eDI9fCuxLymszPeoJoor
 mJ9qALC4lP4+LC/lSDGVgASZI2trkddbLMDa0g+VCgH/XAYkLapecDuwLxewJqv5e3msNRTqMiEa
 PGhIX2JStWKBOiM/5arXBCVh79x/zIfXOI2bsbyOBBB202Cr2aHXejgzLKlLEtT5CDhlTC/JE3t0
 h8vVbJQRpv64t3jelzVuOnoaszAg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lin Huiyi <xinghui79@qq.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v3] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
Date: Tue,  1 Dec 2026 13:52:25 +0800
X-OQ-MSGID: <20261201055225.112396-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_446CA55358A7423ABD16D050C24164FA6B0A@qq.com>
References: <tencent_446CA55358A7423ABD16D050C24164FA6B0A@qq.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__check_local_vpod_integrity() collects the accelerator IDs of all local
GPUs that belong to the vPod into a fixed-size local_accels[] array.  The
loop is bounded by mgpu_info.num_gpu (up to MAX_GPU_INSTANCE, i.e. 64)
and only filters peers by vPod membership, so every matching peer is
appended unconditionally:

		local_accels[n_local_accels++] = accel_id;

There is no check that n_local_accels stays below
AMDGPU_UALINK_LOCAL_ACCELS_MAX, so a pod with more local GPUs than the
array can hold writes past the end of a stack array.  The oversized
count is then propagated to peer_info->n_local_accels, and the
downstream loops in amdgpu_ualink_is_local_accel() and
activate_local_vpod() walk past the end of the peer's local_accels[]
array as well.

Reject a pod with more local GPUs than the array can hold before the
loop starts, and only copy the entries that were filled in.

Changes since v2:
- Move the bounds check out of the loop and base it on the number of
  local GPUs, as suggested by Lijo Lazar.

Changes since v1:
- Keep AMDGPU_UALINK_LOCAL_ACCELS_MAX at 8 as the current limit is
  sufficient (Lijo Lazar).

Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP config")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index d025b4183b..7240a57ab6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -1164,6 +1164,17 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 	__set_bit(info->ppod.accel_id, local_accel_ids);
 	local_accels[n_local_accels++] = info->ppod.accel_id;
 
+	/*
+	 * local_accels[] holds the local GPU itself plus one entry per peer,
+	 * so more GPUs than AMDGPU_UALINK_LOCAL_ACCELS_MAX cannot fit.
+	 */
+	if (unlikely(mgpu_info.num_gpu > AMDGPU_UALINK_LOCAL_ACCELS_MAX)) {
+		dev_warn(adev->dev,
+			 "UALINK: integrity fail: too many local GPUs: %u (max %u)\n",
+			 mgpu_info.num_gpu, AMDGPU_UALINK_LOCAL_ACCELS_MAX);
+		return -EINVAL;
+	}
+
 	for (i = 0; i < mgpu_info.num_gpu; i++) {
 		peer_adev = mgpu_info.gpu_ins[i].adev;
 		if (peer_adev == adev || !peer_adev->ualink.info)
@@ -1257,7 +1268,7 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 
 		peer_info->n_local_accels = n_local_accels;
 		memcpy(peer_info->local_accels, local_accels,
-		       sizeof(local_accels));
+		       n_local_accels * sizeof(*local_accels));
 	}
 
 	return 0;
-- 
2.56.1

