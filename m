Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685F0606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 06:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=cDWRktn+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E700010E94A;
	Tue,  1 Dec 2026 06:18:11 +0000 (UTC)
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com
 [203.205.221.209])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A8C010E586;
 Tue,  1 Dec 2026 06:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796105882; bh=q9c1MG4q/9LIB3cXXmSNBT272nAw0iroC+NuPCoIGl4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=cDWRktn+v4swiMNzCoVpc39QacUM4mJGM/aTF/9oKOtemrQNILYkVNL8LSC/a4j3A
 d11LOw98DEsRPFMhe4Mn4QezSgc5uN5Zlp5SyHpeXctgB1iIKgYs+tSPeLv9hawPa6
 l7KfEv/Gu/4sT1jReoXqlZgnkOfikEEd8n8/LVtM=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 47B3C88D; Tue, 01 Dec 2026 14:17:59 +0800
X-QQ-mid: xmsmtpt1796105879teypjffvs
Message-ID: <tencent_7718C8C3D75F9A68389BCC4B8DDC74216B07@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNzn2iEsSM8nhBDU+UaR48OxHAkhL7VQkm0nxXtOVCbpUHguclEBuK
 pIMDJiXlSknJCWYjR/YwvGDDM4Gj8m5kwYckHYvPluaRRUFko/Ff13QCm5eJ/LI+c4ZUoWWG/lFj
 QRuvDoxwWfvaPT4Mgfi7hmFL2lW5UThujhnA3cuL3Rsa4fM7dUM3+2azT9o9bGQc8mW7fwtqGsWH
 pDgL/3fTY7e3aTdDAN0Aeesx3PFpuLrf8/kb8hrCwOGC+p3LxOlm5KQel7I3EUjyhMwZlVCcHX2s
 h3jSf5h7e+72w3e92gg8/5ZLFCKy5NjEOXkJ8+0xfBKKy/NJ4L1ocTPX2Vmkxnh+4VpgS8IUIQdA
 5cKua4mkcawJIKskaK7gn/lHppBBTtbcYVCMlL2NjeTXi5tmQpXgU2l6IibHAg9D0lDPZmZ5BiLr
 H9Gz87bZMm2fllTbIT/Su5fBMl+eU2ydxZbrGzGSqw7I0J8pH/o8mKGc2nwpSvuRN0Baug6jjAJ2
 qefB5qe2VGDKhDGA03+ZQQjkpWvkbHFr7lDOBPQYWz/USKD+itGBWYlQfvy9jp7TRmJ1kcNYlA2N
 /Qvk9kM8SG6IzCwN7FtHk6Q+ud1aN5j2bxrse5fU62tO50z7PuG9dG+t+AKU4ZIGXA7P9EoG5i/i
 /BsrvvyHW7We0Msb1gKgC0h1VdhJBiAdEUagGelzqTxFDt2SrrWlc8Tpo/RafWxDVssyKTUhAuqz
 r1kCQUTdOKUh9e4J3jzkfY/sfRNScqxHoXdsgwc2SbXYMCg7VShn5gdLu5F064yTpePl04iCOnyt
 db8xB61JRH7OESsVLFMprdl68kelpBjTbNG5+WgVpU7oulTwY++4Wt5pFemFROuKsRMhrVTIQZpO
 PEvYT73q4QYtJCRS+vOnoaM8/U9mVAARkHV/YDHCffO0rQweHhKoAzca33vaer1sCYmJ5u4Cn1lL
 kfecOdHlKYoPZBgIByUpONqdBtbcRDdE2BfRbojXd35LAaeJUD1tCyhAgicLxiZ/Y1Ex7ZztLj/7
 Gt7yQCZTmzWoU6m3UajiPY0ek+ivKOg4/EApxJCl4QtKhIN7qdAc0o8IZ1ElIA19fREYjQcgFScU
 w87DCqNh2fOsiBIExvfmivIb8LXX85bX6gKj/tuvB8XeV3MxA=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lin Huiyi <xinghui79@qq.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v4] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
Date: Tue,  1 Dec 2026 14:17:55 +0800
X-OQ-MSGID: <20261201061755.142781-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_90933440D34FACA121875E13683CE1BC3309@qq.com>
References: <tencent_90933440D34FACA121875E13683CE1BC3309@qq.com>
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

Reject a pod that reports more local peers than the array can hold, and
only copy the entries that were filled in.

Changes since v3:
- Move the bounds check back into the loop.  Testing mgpu_info.num_gpu
  before the loop is not equivalent: that counter includes non-UALink
  GPUs and GPUs in other vPods, so valid configurations would be
  rejected; and it misses the overflow when adev was already removed
  from mgpu_info.gpu_ins[] by amdgpu_unregister_gpu_instance() during
  reset or unload, where n_local_accels still reaches 9 with 8
  remaining peers.

Changes since v1:
- Keep AMDGPU_UALINK_LOCAL_ACCELS_MAX at 8 as the current limit is
  sufficient (Lijo Lazar).

Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP config")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index d025b4183b..b4fac5ecab 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -1243,6 +1243,12 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 				 accel_id);
 			return -EINVAL;
 		}
+		if (n_local_accels >= AMDGPU_UALINK_LOCAL_ACCELS_MAX) {
+			dev_warn(adev->dev,
+				 "UALINK: integrity fail: too many local vpod peers: %u (max %u)\n",
+				 n_local_accels + 1, AMDGPU_UALINK_LOCAL_ACCELS_MAX);
+			return -EINVAL;
+		}
 		local_accels[n_local_accels++] = accel_id;
 	}
 
@@ -1257,7 +1263,7 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 
 		peer_info->n_local_accels = n_local_accels;
 		memcpy(peer_info->local_accels, local_accels,
-		       sizeof(local_accels));
+		       n_local_accels * sizeof(*local_accels));
 	}
 
 	return 0;
-- 
2.56.1

