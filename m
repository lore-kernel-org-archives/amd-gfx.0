Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C125F606A329
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 08:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=sN3dzcpt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09B6410F62D;
	Tue,  1 Dec 2026 08:22:08 +0000 (UTC)
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com
 [162.62.58.216])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9CC310F624;
 Tue,  1 Dec 2026 08:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796113316; bh=r6lUe1q5I0JTDaB9QrVKDH9yQnByg7t5F9cy1yzBMFg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=sN3dzcptQu0YqIUo6SL6Ef/PswSUGGH1qTtXFq0/kIVDhwQQihuxAnX77MqaoQo6d
 E9o6QcZE41M6jRHvUejejIgAa7+zQ/oYA1HQwqHLIwj605YhZvn7c8xjDKJz49m5fs
 XmScPDKhVXEnyb6DFgS4Uo6mZKVSXAUz/M92LbDo=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 576926FF; Tue, 01 Dec 2026 16:21:54 +0800
X-QQ-mid: xmsmtpt1796113314t890i5aff
Message-ID: <tencent_B6D678900EAF7134FB708499EF1A13E93608@qq.com>
X-QQ-XMAILINFO: MMeHm15UVZtgwiBzBjprkR9Y27VrTfGmkHAEXMnuyZ+k78b3LOe+I/PMuJ0cci
 Km3mvwG8b74IRMMmDWXRUlUJkKr1LagIm5W5LopdoHDNWt8Y4+zUFvOFDjownWbB29m8cfGcAd2T
 rFbbG5VLCxsl+oQXFFEX7ZftEClIzD2mwy2GcJFM5pFvsWnlQClCli/YewrICv68ECXlXSho9y1+
 zSp12ynLxfHK9lhzvQ2huf794X5yVzprLZcKt2C+y+71UP1LD4gf/F0eeK6HmjA2IgjAnkSZPLGX
 fA4zVlYrW50l1lrWzsUs9/7NY6M/ZIO1ML0T8l4Cz0Q+ayhDDrmh8fPdinnJjoxlS//3LhwXwHBF
 0BTHAZWoeft1vfn7vG/cVsTs5qwwkpRUFaicctEbDcmktlsVeiBFbadiC75eEmTWVx/pZnJE8LQY
 rOY042VzvzvhaeZ6L/gUXeOygLdsvOgr/qOihWF9W3mmwpSM68mYr4ffGA2H431j7ErV7hbyZM7h
 +WCaUw9GBJwan/iw5++VlMFp9N8DqjFLtmo361faBlOXJ+bix+1DCwl4IPsn/OsUCn8c+ns8/UV8
 2IUrNKv23ja+c29qPTgcp20cc8DXoHelFxiaocclQMYTG5tDNJea+3a1ISeogoqqZ8QOmeU8RsTp
 Kbo6qfnStwjrSca7MrCTMwcUqmwvokaMniczbLTj1SebiBVOwoGPcWsQ9vHAkTowViDC3darmZho
 OD+PDM+PgPl8/aht5PT9pSqKKXBNYPawcHZeosLAWVV1ghl8hYnG8SLtEFG4hyX5rgEjtA3MFAA2
 QKgzJREyzExBp5ZOvlaTzqLbokVbeFLgd7gPI7eipJTdYgQjKXOW3/zoq11xEYtw4WMkjSIOrDS5
 z3P1fAcKKEnXDLBVQom6hoBY45KNCHPW5Qsanpc+8+p9W5dPfb3rpcWuDRQ3CAjFKkn0uUGxpr1i
 5mQRVyos7keVaEYnRASqStPUfHMOGDWwAudhcBhJlRpXiGc6elhj5CD9COh+I2/sVphPOxpY6dwA
 ex9/mp1EW2JimyjOcFydlgf5pNW5Na1aV49whbaru7w6nNQ5XATAqaps5nAwZm0AK4clBnfD5yNh
 QAusm3WFPfUCUuOnMJtUB30wI5IFPLcoSlINVSX6mu9TcT1l0XXlPp1iOJNFtfyhqYFzH+
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Lin Huiyi <xinghui79@qq.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Lijo Lazar <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v5] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
Date: Tue,  1 Dec 2026 16:21:51 +0800
X-OQ-MSGID: <20261201082151.276011-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_7718C8C3D75F9A68389BCC4B8DDC74216B07@qq.com>
References: <tencent_7718C8C3D75F9A68389BCC4B8DDC74216B07@qq.com>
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

Reject a pod with more local GPUs than the array can hold, and only copy
the entries that were filled in.

Changes since v4:
- Move the bounds check out of the loop and base it on the GPU count, as
  suggested by Lijo Lazar.  amdgpu_unregister_gpu_instance() removes the
  device from mgpu_info and decrements num_gpu in the same place, so
  n_local_accels cannot grow beyond num_gpu and the overflow window
  described in v4 does not exist.  Thanks to Lijo for clarifying how the
  platform configuration limits the number of registered GPUs.

Changes since v1:
- Keep AMDGPU_UALINK_LOCAL_ACCELS_MAX at 8 as the current limit is
  sufficient (Lijo Lazar).

Fixes: 0e8eb0dcea51 ("drm/amdgpu: Assign accel state based on ASP config")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index d025b4183b..12d0a62f8e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -1164,6 +1164,18 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 	__set_bit(info->ppod.accel_id, local_accel_ids);
 	local_accels[n_local_accels++] = info->ppod.accel_id;
 
+	/*
+	 * local_accels[] holds the local GPU itself plus one entry per peer.
+	 * The platform never exposes more than AMDGPU_UALINK_LOCAL_ACCELS_MAX
+	 * local GPUs, so reject a configuration that cannot fit.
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
@@ -1257,7 +1269,7 @@ static int __check_local_vpod_integrity(struct amdgpu_device *adev)
 
 		peer_info->n_local_accels = n_local_accels;
 		memcpy(peer_info->local_accels, local_accels,
-		       sizeof(local_accels));
+		       n_local_accels * sizeof(*local_accels));
 	}
 
 	return 0;
-- 
2.56.1

