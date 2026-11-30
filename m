Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01E1606A320
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=s44S8vin
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D6ED10F592;
	Tue,  1 Dec 2026 08:00:19 +0000 (UTC)
X-Greylist: delayed 433 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 14:22:20 UTC
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com
 [203.205.221.164])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 536D710E8D1;
 Mon, 30 Nov 2026 14:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796048537; bh=fpA+XJk1BZSd+U6u5eriMqop2M3qVKhLny1/NTG+Z24=;
 h=From:To:Cc:Subject:Date;
 b=s44S8vin8HusjRr6aJrkt56uIOQoPz1Xa4D7/g9HDbXrFQrzuFX7pQZFv5j4acH06
 pQW2x8wEVu+fYTTcnJpu0aa5H/xD/dDEl3i484oA4Een7/pf92ohHlAIawEMhakfpg
 WyrV4v5fxCaD+afeIJpxHIs1ceLiA3ttLoCSKWmY=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 3BB2D044; Mon, 30 Nov 2026 22:14:59 +0800
X-QQ-mid: xmsmtpt1796048099tq077ivio
Message-ID: <tencent_7705C8E3D7789A20388DCC730DA5F4616B07@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5o7TsSSdlvzRpl9SI3anjA2qAtkB4yUkESU5fBuw9tXD7/DFt1R
 apWqzPd/MrkvQloWWJi799ndrPVziBqSxkmrB1NyOU3SIMnpBENnpW36ZGd1ZAQEoHo/7Eg8/akO
 N/9ElyFoOaq2NlR7tcK0wdeEq/qwbn7CLU2icd2pxpCgqFKihpGfIPGE19UP0pRRO+/N1aKo/ydn
 lFZoCU4lJrhu1GxmzllSkofd8n9GSw7X35M+w5VKcJFmlUng0T5qVbKdWArlYyM2OE8PaxxzPlWr
 0qvURODLY3ObU3YyffwI/xLZxjhAfWwNSrY2WoXCercscJAlHdhNYak5s/16oK0xHYhLKn4yyrSm
 Hz4aanTy6Mo9DPGL5g8VJLySA5LG+9JUjdY1cU9Uu0VY8tUYs/W5tDzJ47srd5h5SPO8RigVkU4X
 6itlI5mCNBL7leaa6VqPLC1ycvn+P6fH0EUugZSetWnCX0SMBPn/Tv8T6Qx7i/006rAyXWQMXg+t
 X0eGQzDMCd8ILWK7T5/QEJTR5m8h5qTmsOhR25HfhCmZ8UBTqV3ugaYipf0TAsprX/R3vHL/Nox7
 tkVuvAgGys+9X248ufn8ov96vXSBPrfjLuKb+w/F+R9CxEBcAMjio5UnkDOfRuGEXJGONlTFXHAW
 87VejdcywiqbrdXd1Swmr6nhuR9oiZ+Ker0qvCHnYOVMavsQnxxprbzy+nO17nQc5Jksr9mNWDfI
 eGSfD9Jtf+5Nz8vlxmgeJXVF30fEvmfca3walMnkt0U3zX8GkZRGp3Tx4X2JYN/GPvuDoDevYH+U
 EeRzycCBaZfKrM/EEwKg50Zg05WvAxJ0wb5BMYJVxduWYy7YhkcZTlkdDt1JEyzaw5VefccUVtZE
 Jhr3lsQNBA/DZAzTENcUquZpDBskHAuajkKorO0K2PCGVoscxDfvegzTxvCWCjgeNiCT4mlTBpbn
 km90Stz8OvFWklC38M+LmE+NaJnTDfj9/SvyVInj1GUKZPg5JiN5Ut/KaLT9a90tfV677NeGWjVR
 vIeubypwmlZqCgtIJPH5zbnKDnk8dddWUgUCqrEUUu8BrPc0ictv0Uq/HP7VGEuW5X9fypBEFnfI
 QQDgJPRRe85sYvorM=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lin Huiyi <xinghui79@qq.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, lijo.lazar@amd.com,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
Date: Mon, 30 Nov 2026 22:14:55 +0800
X-OQ-MSGID: <20261130141455.498802-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:58 +0000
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
GPUs that belong to the vPod into a fixed-size local_accels[] array. The
loop is bounded by mgpu_info.num_gpu (up to MAX_GPU_INSTANCE, i.e. 64)
and only filters peers by vPod membership, so every matching peer is
appended unconditionally:

	local_accels[n_local_accels++] = accel_id;

There is no check that n_local_accels stays below
AMDGPU_UALINK_LOCAL_ACCELS_MAX, so a pod with more local GPUs than the
array can hold writes past the end of a stack array. The oversized
count is then propagated to peer_info->n_local_accels, and the
downstream loops in amdgpu_ualink_is_local_accel() and
activate_local_vpod() walk past the end of the peer's local_accels[]
array as well.

The firmware interface allows up to PSP_GFX_MAX_LOCAL_GPUS_UAL_V1 (16)
local GPUs per node, so fix the capacity to that value and reject a pod
that reports more local peers than the array can hold.

Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP config")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 8 +++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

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
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
index 85c9a9634a..c8577a94a4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.h
@@ -34,7 +34,7 @@ struct amdgpu_device;
 struct amdgpu_xcp;
 
 #define AMDGPU_UALINK_ACCEL_MAX 256
-#define AMDGPU_UALINK_LOCAL_ACCELS_MAX 8
+#define AMDGPU_UALINK_LOCAL_ACCELS_MAX 16
 #define AMDGPU_UALINK_STATIONS_MAX 64
 
 /* A vpod_id of 0 is reserved and treated as invalid/no vPod */
-- 
2.56.1

