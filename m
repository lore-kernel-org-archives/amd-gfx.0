Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA317606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 05:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lR7z9VT/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3437410E159;
	Tue,  1 Dec 2026 05:02:48 +0000 (UTC)
X-Greylist: delayed 53054 seconds by postgrey-1.36 at gabe;
 Tue, 01 Dec 2026 05:02:40 UTC
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com
 [162.62.58.216])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B455410E0B7;
 Tue,  1 Dec 2026 05:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796101355; bh=DXk9S0rgp/5eP90s85e6ooxEIujOnx/fjgY9Mw0ZBl0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=lR7z9VT/MFqVaeq449beoKjH+U8QMQv1AsBTf7kZxa2CdiR3kFtv+yVQb4ND8g3OP
 A7bJUw7jRMPz0lGxPu3ah4F0kpn/UmL0B8viE2P+Qzlkf7TW77zMeNcYF+6ZwULPd8
 sqRbrczyXYsitDj3XHS1tXyQhPyy3iHUAEoVG6XE=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 9F3E05D; Tue, 01 Dec 2026 13:02:31 +0800
X-QQ-mid: xmsmtpt1796101351tb897lmjj
Message-ID: <tencent_446CA55358A7423ABD16D050C24164FA6B0A@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GeK/BhCCbXovsWSQDavuffuIBHpd7dWjhD7OxUtRedsa8MKtaIH
 dXnaBjuijV7Ad6JwNnJAbNYyBg5nx/hXOgmkjsBtpP2hqhMoMkihXcIrloSxy/MXNTr3GBh2q1jy
 tMAA/zirnOuIvi+gNeB+VauAhfXnjbKT6k2/g1z/+/zYjFiz4pmhBwp88UA9Nr/7rgnyblaydLzD
 ItYZONMPDf3K8wwgzpoS5TazrtY8EqegQc0gjI3aVYyYdIFET7IH0To6QkH/slPYunyLNkxbtmwP
 AJJ98FMcEUXgAOEaLCI+KzCh+/QTTvRkdMc0G4Xp3vDFX8tiz/N5rfRMTuJ2gkngFJfsio0BJe6F
 Tn9BVrRh96mEUOIXTEZlGeiXbo6tSv36DPW/mbmOiZ3N/fXA1CWQH0HYng2smoUqrO/4JXWI4g3J
 Kpl6kXrwQzW+5WUkkMMGE2Rjc3IcGiIyKNalZSm4H5BiW+G5hK4gwMFHJl+Q7E8ksmb1rg6uqOez
 LonjUjraxyRgH7OGn7XiQsp1U41OiEUJKzJTZwEd00YgeEHbYQmg3Amc8EjeyBoKQ9Mq8t9FsGnU
 1xGR1XY9GztWY9zGbB9bfMcMbNZwjdD1pEmeg6KBB4GXTwaAn+JNIux8n5ylLvVRxPLUOhBWCRbY
 Gffj8Rj3BY5V9lSGfZISXgQBynQdF61tzqlOYdkeu48Y1OssQRCnU/BtDgC69Z1YsQ2Epx4xqmm+
 0c/BpUriROUa0YVnsycMAooMlHNRPAfnOeOHYgG9j+AfUweHmaWTTeZ7DskzY3HGSrp642/Q2aGf
 n/O9rlV9EIa8MYxbsnAzAU58rE33h3a48DQD4RA3rV44tvXB8rU+6JgATlY24TPBGkhHU3wkC1jq
 6k/gM2P9Fzkj6KC+UXI1fn/N69Bwf0CGLgHjzSsPsitCQEba9srHnzav8KSVVI9vPrQ6rM3Wve+4
 +Ap5PHTznLzDVQ4XNJf2+MDUP0CdLXShRjVWBI69fbN+0JTsTXEZ3nwi/C86PYDzW6qPXPZiS66s
 qrq3K2hmbFgGBnVNhX6iQvQeiKMGzuwNroVhqHHJpXzigWYykvNF7+V+rwa58sKczBY/Faq1iTkS
 sJ0gFrtcWdwJCCJN40WSK5iBfy3lNZM4rraDPc
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lin Huiyi <xinghui79@qq.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v2] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
Date: Tue,  1 Dec 2026 13:02:28 +0800
X-OQ-MSGID: <20261201050228.62001-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
References: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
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

