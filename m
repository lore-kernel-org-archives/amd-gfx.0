Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5BA606A330
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivrpsh1T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E78FF10EBEE;
	Wed,  9 Dec 2026 13:56:33 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F3B110E450
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 04:02:28 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so258582a91.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 08 Dec 2026 20:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796788947; x=1797393747; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SW2TJwcevdtt1gnZSx4HHCoAPNpqCeJr7RzCDo1f3fQ=;
 b=ivrpsh1TxP7kawhBh1ZC7QcnU43QAWy3YacfLmL4G+cETC9hm8I61guN1pJmig6ZXJ
 k3vIm+EO0QRHQ97s66tDKmaOfN5QVfsc+r+69tJ9kL99frkzj4pbjSZBucCVkPIN87ps
 IPSaRckp1zPuYSXOS8EXYray32I9XhHRO78T6Qjjo3sgtl3FCIRMeZIiQtQyDagLVF50
 uQCezSinTq7UhZF/Dg4ke50A5RTJ5C9rK9TB6bpdPpZJdVJETh+aL4CJrXR+iFcYYav4
 YCM1ncBYF/KrmLyVHSzL/2d5cWCrkrbAAAhCmfLkgm7v7xDg9rbwZtyZkBzIAfRSmfkv
 FnjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796788947; x=1797393747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SW2TJwcevdtt1gnZSx4HHCoAPNpqCeJr7RzCDo1f3fQ=;
 b=kgHcwzSCVlj4PVdqhyGWeQX4mcGiSgZnPtBLMkQOQp6+y46GepQn1veG2djgrEXXje
 Fgqv1+gyqxKQTC58dnt4nemNAEMVF1kFE0nf6S/SjIdU/dUu0KAMnnlrh2iq0Q9+3TYx
 rMrqioCIXfcWUB6uiImxJ3VQ2s8udyU2xu4izrowbg5Zp7WbaCfzRaBGuk2srzWI9Wgo
 2vZeKXfudPUS0IVv7pfe+PQWHL/mmK3zp20Iem7nVrhVR2pBgSSLa4n0yBR1GdjV2eVJ
 Pv35JIjtn7FTrM0lVrdJnrC3GYxV0gzJnn1Ahp/ib0XiO2a4yVvEFmD1jVTarf6acrN3
 A7xg==
X-Gm-Message-State: AB4q+uEs4ZpJfCRiYPLSugtAZyQcc/+2BV9TP6vss36lIQ0rK0LQCI+C
 xtFxvfCZJSK+yapgNdjA2WeJnpYYmg8gClvXAW80oWsH/GrYdPJx22x3
X-Gm-Gg: AZFdTZfyS5O6ra54ar5iuVi7nIYd42oHDtM2PVpBF1rXTZFs5M7PKwojbKD5ook0VWr
 EhP54jQ7BBR1T3gG5jdPZGdZ+an5qcjbIRe1Bu+vEjUMgaX7ipTOGsW2OgU0SEZvCpcRqpo5pzY
 VZe0vnmzRX8HACh9PGBFfwyOgSqF1LqRtGfkI0XNPoPofn+hXmkJ3Ca5IvLfljIoHiv4EWRu50w
 eSzaaAq1iasF6PZSVQD3J/349rbry5LMJXJ5Q3pjvSL7D52MKEVkRD4u4zz79GOJuJoWXof3TUB
 f7nKFNGW2mNxokSUmoYPRPhudaH+m4p2xQWHXZ3zvhlVDLHPf69qlHwt8TPdO2i8RkxQ5rbNA51
 3AHgRgjv1rHwDFU9EPplaLFgPQOPd55hW+N645cGGm3K49X4Zf+EYs0oqjme8vuzaeg4nVbZeaV
 pENUClGFnrVbBAdrREzV7nkXxApHlviOrU2nTK9lVOIhJdpoXTt8McYPsph+1wq3TisbDWoLEqD
 DNCTZebp5jg0KffxOZ9LFvE8HD2VnYKGoBAP9wPpVAbdr2pEbRXL/iz2twi2LMy5bIpgd00oeQX
 RTMHkxMXbjaaQqv19CIgabzrzCQxUzWLjQYhoLP+GwTlcE0ZkCNPfh+r6T06y1rCR529UWiW1ks
 2Wkdp9lEXbWAFKTS9QtHmGDp4VwqZ2CV95NG47W2MNl24gxRI+N+afXari0cUiReu1kdqzuZa7S
 80zQ==
X-Received: by 2002:a17:90b:2d50:b0:3b0:bc3c:3e7 with SMTP id
 98e67ed59e1d1-3b86f6ce764mr1807068a91.10.1796788947427; 
 Tue, 08 Dec 2026 20:02:27 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884cd9fedsm78063a91.16.2026.12.08.20.02.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 20:02:26 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH 1/2] drm/amdgpu: post the card after the S3 suspend abort
 reset on soc15
Date: Tue,  8 Dec 2026 20:01:57 -0800
Message-ID: <20261209040158.12894-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209040158.12894-1-rosenp@gmail.com>
References: <20261209040158.12894-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 13:56:33 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an S3 suspend is aborted, or run as a pm_test, the GPU keeps its
power. amdgpu_device_resume() then finds the card posted and skips
amdgpu_device_asic_init(), and soc15_common_resume() resets the ASIC
afterwards. Nothing posts the card again after the reset, so the IP
blocks come up on an unposted card. Since the reset was enabled for
dGPUs, a Radeon VII (Vega 20, MODE1 reset) shows a white screen with
flickering lines on every output after

  echo devices > /sys/power/pm_test; echo mem > /sys/power/state

Post the card after the reset, as the GPU reset path does after a full
reset.

The UVD rings still report "Fence fallback timer expired" on this path.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 16 +++++++++++++++-
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 1ef0d1ef8c18..9cf56877d924 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -1210,6 +1210,7 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 void amdgpu_device_pci_config_reset(struct amdgpu_device *adev);
 int amdgpu_device_pci_reset(struct amdgpu_device *adev);
 bool amdgpu_device_need_post(struct amdgpu_device *adev);
+int amdgpu_device_asic_init(struct amdgpu_device *adev);
 bool amdgpu_device_seamless_boot_supported(struct amdgpu_device *adev);
 bool amdgpu_device_should_use_aspm(struct amdgpu_device *adev);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index b12da3d50be9..e208346efada 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -966,7 +966,7 @@ static uint32_t amdgpu_device_get_vbios_flags(struct amdgpu_device *adev)
  *
  * Does any asic specific work and then calls atom asic init.
  */
-static int amdgpu_device_asic_init(struct amdgpu_device *adev)
+int amdgpu_device_asic_init(struct amdgpu_device *adev)
 {
 	uint32_t flags;
 	bool optional;
diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index b2024d05aa5f..297cda6fc998 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1316,10 +1316,24 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
-		soc15_asic_reset(adev);
+		r = soc15_asic_reset(adev);
+		if (r) {
+			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
+		} else {
+			/*
+			 * amdgpu_device_resume() decided whether to post the
+			 * card before this reset, and the card had kept power,
+			 * so it did not. The reset undoes the vbios init: post
+			 * again, as the GPU reset path does.
+			 */
+			r = amdgpu_device_asic_init(adev);
+			if (r)
+				dev_err(adev->dev, "asic init failed (%d)\n", r);
+		}
 	}
 	return soc15_common_hw_init(ip_block);
 }
-- 
2.56.1

