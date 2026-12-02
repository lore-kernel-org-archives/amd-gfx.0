Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C86D606A322
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Empmt+JC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1160A11257F;
	Wed,  2 Dec 2026 22:34:26 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46D5B10E694
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:34:19 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-67db8985419so4026019d50.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 14:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250858; x=1796855658; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gYXaeTVqnw/xAO8nLCxG3M8kIjxmcqbKXxlTcOXDFrE=;
 b=Empmt+JCHxrZNMWamnRIXMlMDyEEvDEZDD37S94iEALqRbud4HaQmYzyKlY5Amkfi6
 YHkIL5Tk3YTwqxiTGG+CiJZLy+Hb23/pPio0JSopOC5Qa8F4VPG4keGHLzkE9RUhTK4i
 eaOUNZJebSmZsffDbl3XzXLe7Snz8/QwO0x/ZrRDhorcBHY9jRz2kDbjCtOrndP4ZkA6
 +8cyOHkG02zYPdItxRK9r0FZlWE9S5B+FsVCfjHgInbxNZ2nCwGub5GKFrXwR971CCLo
 cjn/sM23rK5kuqx1eFeZ20P+vDmTzgDKQHLyvSVYGBoAYxDXf4BXp54bdhp/g5ZnHJQI
 EQkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250858; x=1796855658;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gYXaeTVqnw/xAO8nLCxG3M8kIjxmcqbKXxlTcOXDFrE=;
 b=dztkkt4YeVTM3uDbSoHkI0BaIjw8cBdmPE7JXNcNn0x9IXFTDO3RtjuWJ706mh20s+
 DLQ0Jl/IO6i1f8NiJGRzmlBao/pNxmJsecyaZSdXirVjEmBMWxHRcQ3SCpo/r4H35C1C
 qdM1c9ZafymTKfiVfb+smn27pA/qsCw3HSM6FIOfjK2YYS6zq+Q37fjGrNatDH4sDwrs
 962iTFNfeXAacw5NhcEHxhpGVrKIAqegda7k5ReSspnxjP8h3QDAGoD9bQ6wTqmhXCi6
 bVTLQwvzzAsK0DylXFyPYrEnsaNYqkKXTrQPtVVps6RgT5q+a/syRvjw9bURsdhq8Ybx
 qNag==
X-Gm-Message-State: APuU4Z/2XXACffC5XoDusS0JFFyWMHeohflHwrDQ858TC0n9v3Z+MdbS
 bzusFoIq4YX47SKcDuON9TchAWOVLRDHQqQX1zqiF4i6Ci34nWjr25h+
X-Gm-Gg: AZFdTZcnNkbUYQfP28A2J3nUFRkC+sdeoR3FXU/2ifDf2xwJPFneeZ12/iWsSWwmvGo
 DxfVS15YCANKtEAwJt1OJ/NF4sSBBNk1NKMR1JwN2edTIeCVWPV2lgVwCVxSidUyMn+F450bTI7
 Dm+RiO41lsTI5O1afFYi/0kebTo2wIgx8VXiqqtWGiGu9cs2ZFKzx5KrWnpZJmkvxYTcu/GmFqR
 gUUlGR6nuvXtJld/BX5czF227FJHW92cfhYYn4gpKxtx/VcL3nW0LqR9XVevsjKp1xJyCUqzuP2
 C0ee1B/zrLTz3GFgbOnQJzL6MeDllIBc9k4x3twbtrpPWdw39dBctogflG34ybINg9WETEsoTXt
 g5AFZclONMimk5RUElR/FOC4vU/NyFFzX/zAHpcQNO0pe4v3ml3x9p0HrOMtEdwWi7iwPfiZSJx
 BaLiur++0NyoUMPtQfCyP+uUKoUC8m64a+0rJ86FWsg7Y584apZVld/LUQ3dKv1gdHOFx+7eDvm
 YKvnyqNFLt12+JYU1y3/PDj6e40bzClu1LaV9Fr+yAvimBbhH+KSNQTmF8Td+wqDztQ+3j2vHJ7
 YxZrEpU0I3nyYiXPkzrT8gCfkQ289HidPwVLjiQOHDEAaapkIez3cGcLbGSBKkovQVrLVcuhVWu
 y/UJldZnV3HD1GM8UsbP6I/T62+09+L2w/faiAAmSWA1XVt40aOKS0SwI8zry+2fD3TUUGQfdMB
 YILVT3S8bGpRCPQsK0Tg==
X-Received: by 2002:a05:690e:12cd:b0:67d:bc89:3005 with SMTP id
 956f58d0204a3-67df440f168mr20487376d50.37.1796250858194; 
 Wed, 02 Dec 2026 14:34:18 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3378f59sm18006055d50.14.2026.12.02.14.34.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:34:17 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:34:12 -0500
Subject: [PATCH 3/3] drm/amdgpu: don't unmap legacy queues through MES
 during reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-fixes-v1-3-59f622a29769@gmail.com>
References: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1971; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=IIhaWpcUX0Ged5riJYBRieKCdsY37vCuHN+vH5E4WW4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5jycbf02RZHn5O4ljuv3uq19a/aswmHN4xWWk/cF6
 9+dpB/o1fGRhUGMi2GmmCJL3HpFllltO5b6nJb+BTOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkbxEDk9Bo3M4uLS1CLdtIIih7z8ksSSzPy8Yr38gtS8gvQCvbTMtJKMjPyi4lSgEXp5qSW
 mro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpbmDFycAjDXFCYwMkzcJDrb/e
 +f/ZVslv7WnrGd69VFExafKBHq+xj/Y/+uj6GMDM/2ygfvPZB01FQx78jn73/WTLPXKJ5zTKLsP
 pO7hXbuWm4A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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

Commit 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
made amdgpu_gfx_disable_kcq() and amdgpu_gfx_disable_kgq() skip the
KIQ unmap once a reset is in progress, since the reset tears down and
rebuilds the queues anyway. It did not cover the MES branch that
commit f7fb9d677faf ("drm/amdgpu/mes12: fix suspend issue") had added
to the same functions earlier.

When MES is hung, each of those unmap requests waits out the MES
submission timeout of about 2.1 seconds before failing, and the
failure is ignored, so recovery stalls for that long per queue for
nothing.

Skip the MES unmap during reset as well, matching the KIQ path.

Fixes: 7b1ebbe856fc ("drm/amdgpu: Avoid kcq disable during reset")
Suggested-by: Jatin Kataria <jkataria@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index c5a2dcff5058..0e9456b57577 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -586,6 +586,10 @@ int amdgpu_gfx_disable_kcq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		for (i = 0; i < adev->gfx.num_compute_rings; i++) {
 			j = i + xcc_id * adev->gfx.num_compute_rings;
 			amdgpu_mes_unmap_legacy_queue(adev,
@@ -636,6 +640,10 @@ int amdgpu_gfx_disable_kgq(struct amdgpu_device *adev, int xcc_id)
 	int j;
 
 	if (adev->enable_mes) {
+		/* As below for KIQ: the reset tears down and rebuilds the queues. */
+		if (amdgpu_in_reset(adev))
+			return 0;
+
 		if (amdgpu_gfx_is_master_xcc(adev, xcc_id)) {
 			for (i = 0; i < adev->gfx.num_gfx_rings; i++) {
 				j = i + xcc_id * adev->gfx.num_gfx_rings;

-- 
2.56.1

