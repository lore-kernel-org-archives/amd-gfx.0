Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AC9606A33A
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=VixjQ8dP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3215D10F0FD;
	Mon, 30 Nov 2026 14:50:29 +0000 (UTC)
Received: from out203-205-221-149.mail.qq.com (out203-205-221-149.mail.qq.com
 [203.205.221.149])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E08A510E8F0;
 Mon, 30 Nov 2026 14:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796050215; bh=fpA+XJk1BZSd+U6u5eriMqop2M3qVKhLny1/NTG+Z24=;
 h=From:To:Cc:Subject:Date;
 b=VixjQ8dP0J57EU8C3wD1bbddyN22O0zK4d8BxcvOuePXln/qUrcwZFdyBeQmlxU8h
 srL1xftbsZ63BEng2X3dB8hYlcQc7f6X8t5sspp1ruzF9HmEPh+UCCKoOFm2QDEeJ3
 6Y4SZXYPxJO2qJzoVPttDBluqYbJhTYLtsQSlivM=
Received: from AllGood.lan ([125.70.184.188])
 by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
 id C8C81EF1; Mon, 30 Nov 2026 22:50:12 +0800
X-QQ-mid: xmsmtpt1796050212tqj6ypqk9
Message-ID: <tencent_681832FA959CC6060E3DF35EE328DDCBDA05@qq.com>
X-QQ-XMAILINFO: OATpkVjS499u/HNJm9eX1ncGdxFFW86lj8rYRW5nLRnyTda28SOBP7E4uY0+Ve
 pH1p/9rfThZpCZoJN2Avg5l+IkHC3PCxO56+e+tBLR86Lp1InbKnpQTfilWr+RfmoTf//+lcVUN1
 UvgeY4nCeSgznG/+zgNDpyQt6mAN2kI+Cok9nQY034ekMpyP6n5o5xZ++afHpBpcla9IouyLQcCu
 tbjmnfLcR2KsbeC+myiJXpmRc+1ZaLijR9TdB9gn/j2ppE/hzGMfV1F+aIK+4M81R6E2kr7vPBsJ
 vWBC0FiK8pEEU3+GUCyw96QL1f9jR8uNckXa+IY6w4HxUROoaKRRDl/nz9Cl1ytFn9Hs7JlZZ8/b
 uA4vUUNWc9D5ztjkTFMzsoV7bSKNwZTbyd0/4nCtsQ7M5IUmnW6x5oX7veYeRHr7edbVdWrAwcGR
 Ys9eNSzIIA2XlYo7wAOVFTqr2HMFHcwM1W96mijadaYROJD16fzanlIWIbSUk8T9dtbdiVzvj+E7
 +7nfNgJPQK7wb7/AEiVs5pPb/PFox4+dOjYQNVdjLAEInYv7c93QoPGvVCaw2ggu3xMLZPyiuAWn
 MON7w1IS0riJObvWtafUbyj5L2UT/P4BRDbrZxogVWjqQL2WXTI6KiP/Kp0Bq/sRRMfcsIt9fn4n
 C99dJIBJGCjZS1xP/wRz3EQQFlBiRvA0I7EUwOpY6t0GkJFxtENkB1lmr9BfSdbCC6jLDGl2FL/e
 GgJJRVXrGQ9W3kCngu9d33su6XSWlOrqqCsdmuH6tA8kPjmB2qb2JHXw7G9OegYP8YGesdkNGif+
 e5boOFckLz/idSe5K/Ae0vgE4enjy6m8/HGmcty3wuYtYgIdj7bmNsiEowd9DtXfBI65KdDWHZEw
 d0h1c02oMMU2lO3QcZuzHFAscZk4hONyBuENKMTw9kvIgNV10bOyGJpE0MnyZeeKW8N77YA+BR89
 4tbBmbe0SY0/D/OhmJH7LlHfiKIGW/YEH1sOgPg1dbTYpG1VHAsFzR8j3YFeNT7RzGn5GidohetI
 b6/GUsJlLHkGgVUkL+ZhKQC6VbobVbcHC8zPl0m6MHDk00c0piex421FvnIYsrnXgDY2xDPKLAlD
 N/J1yIBBvic9aYRBkTeqYl9VawKQ==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lin Huiyi <xinghui79@qq.com>
To: alexander.deucher@amd.com,
	christian.koenig@amd.com
Cc: airlied@gmail.com, simona@ffwll.ch, lijo.lazar@amd.com,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Lin Huiyi <xinghui79@qq.com>
Subject: [RESEND PATCH] drm/amdgpu: Fix stack buffer overflow in UALink vPod
 integrity check
Date: Mon, 30 Nov 2026 22:50:09 +0800
X-OQ-MSGID: <20261130145009.536327-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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

