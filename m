Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20173606A32C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj2ju/dZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1262B1125BC;
	Wed,  2 Dec 2026 22:36:49 +0000 (UTC)
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com
 [74.125.224.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C87AC1125B9
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:36:42 +0000 (UTC)
Received: by mail-yx1-f45.google.com with SMTP id
 956f58d0204a3-67583c777abso424994d50.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 14:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796251002; x=1796855802; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OLJBKuV5vRF3OD/91yN5yI4zwNBrUm/STbY3Y3zQDn8=;
 b=Gj2ju/dZqbixdGPYc+RimgJrGbOd9SoTPey5+SM3Fm9L4g5HEVJTdxpVmZveLKWzbQ
 titVdQzuCMGBFzS5lcSlvvfHBDDmvlzwWmSH1H/xf/kTy/+Nb5ME8d4MyueOoOaQbByI
 ++YBz8q7TjISHUSAQs4b1yM+k/NLdda0BVy1bYI+eshzLz/axhhmuWPHlVi5IB9lfEap
 xNMmc5YRlIge/TrC1sXeZ8skUQlE+EDifia4NF4Pakfq9M7XiESH0HFfmCshY8WI2UpE
 VDUym3vPlYfn5Bfeq/1RbwQLPDRsvGJ77rhtTuPhu4iyG2ujd5kugtLSwLPfaO4+W5Bu
 LpSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796251002; x=1796855802;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OLJBKuV5vRF3OD/91yN5yI4zwNBrUm/STbY3Y3zQDn8=;
 b=jXn8dIYg4yKs37CdjokBnj+GVIomNWL61zV5v641aKNtdkJo4CCYg3YnPpHwjCDVCp
 4Z5qkGSertwFVwa8bAZbNVqiLLRm1ozS62Nk10HQhMBAsTBwxQb6pwxyq6I37pyg6jUP
 +uaJ0Xh8J435BSz5Xg0+++LEt07JuVDWue6Eo3qNWAztLxPu3CzXK4MDjy6G7KViN8pK
 ie66YFy6TbEsATIUt2EcKKTxM1n9naDuNTyGYpXBlpoc6lSFQ5frpLqqULMFxtXi+uj/
 ThqSx/Xq5r73adG4OSbbC7+3ljdiOi3tDkFb1RD5wHhYIcl4WkaBJrzjHCCzK92IGYhF
 30yg==
X-Gm-Message-State: APuU4Z81zQiM3wX82/3ohizkfeS6p/72DCm2JkWUj6A4QIGFXLge2Gll
 IgL5clp8ndYnBFxVcpsXfbrQ95m3AaGSiM9SFemTvT+X5w9gjC8/NupD
X-Gm-Gg: AZFdTZdADL+OhFny4oMBQrcpiyhyvi6mKqED73e+dezdqHtdtOf6rR5ohyuOdVTsy0Z
 usnxeI2bWSNVum8WdB0m7owmVLXPi2Eu4kxcZacLv9CygNgQOMF5KSGDFE2RM3tERy36dcQp+Qu
 LOLtuJu3WBrGWL1rfHoY2J2Vr2hnDRGmAcH5QzbzHxSh2YfpFCzWYdaNga0tZQhmnnQ8owfgM35
 MaoJhIGmN9L0m9RW92tPf6XCSSOuwvnhteqjAQ1eMsR20QYkACBO5nvMBqhLO1P/9QKm+0ZiC2q
 FfpwnrQzUFe4M45SJPbGcgYwOrtmTmNHmoHdyg/OA4KCNHrbnmM+YKO+GhD0Sj4uNojBBIcE2oJ
 MtbpY95wwWUcXWnNaIG3sgx3pSFuJzVjKloXJtp5rSPeVnAdPBst89DnR9ENagI3g8Zc4lldCCn
 IBjbWNt92YxCjEiURtMy2yQtaqXbFvAidjrQvr+bQ0Rh7zZW0Mzp4JeWQtXVceTduEb5zmptqKG
 nwpxueLwVrQPNxC3AeMk29BHOjKMZze+oHl0V4b8LfMZX1V7+qsvY39a02cZNtMoE/g4u4cPbU4
 rR1N3wHtpeEgC82GFai0e+fgULQhNg3mp1HqqDaRLD4x6h1opjDA2fwsYDWTv/IcYRIuFZlh/uW
 VBbXZL0IJArzVyQHXSjtaj6BAzM0WHgD5S5uVGVsofEWOkj3F0XSGVmKQ+ZC3y4f4SYc4NA08Fw
 ejpQeRvnwhtfxO/UgD0A==
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67ecdf78636mr136270d50.14.1796251001647; 
 Wed, 02 Dec 2026 14:36:41 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3354415sm19117979d50.11.2026.12.02.14.36.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:36:40 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 02 Dec 2026 17:36:20 -0500
Subject: [PATCH 14/14] drm/amdgpu: bump the devcoredump version
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-amdgpu-devcoredump-v1-14-3dfa0e033b97@gmail.com>
References: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
In-Reply-To: <20261202-amdgpu-devcoredump-v1-0-3dfa0e033b97@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sunil Khatri <sunil.khatri@amd.com>, Trigger Huang <Trigger.Huang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1099; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ehDssQHRnz7bqFGRnrD7h+CedWqq7tnvV6Vt1i3wb5s=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5kZ+POzXrtV1T0j5zeqkJpkt0h/OMj158+CNwpfE3
 QflK5887fjIwiDGxTBTTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHaN4iJweg0ZmcXFpapFuWkGRQ15+SWJJZn5esV5+QWpeQXqBXlpmWklGRn5RcSrQCL281BJ
 TV0c3I0MDE0tHCzMnC0dTE2dnJ0MnN0dHZ1cnI0tzEwNnS0cTV0tzBi5OAZhrPukz/C9pf7dO/u
 V7JnHTHxm1K99aBccEGcQ2hepP+9oicKEux5/hn8VTfe+t7LJK8pPljbOUTxne2HrRZsoh57kl6
 Rt7rq2vYwYA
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The devcoredump now has the thread that submitted the hung job, the
unsignaled fences of each ring, the number of dropped dumps, the VM
mappings and the flagged BOs, the last printed as ascii85 rather than
as the hex dwords used for the IBs, and says why the IP state or IB
contents are missing. Bump AMDGPU_COREDUMP_VERSION, which commit
de009982c6aa ("drm/amdgpu: Create version number for coredumps") says
is to be incremented when the format or content changes, so that a
parser can tell the formats apart.
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index 00982cf80809..8f2d32745a84 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -29,7 +29,7 @@
 
 #ifdef CONFIG_DEV_COREDUMP
 
-#define AMDGPU_COREDUMP_VERSION "1"
+#define AMDGPU_COREDUMP_VERSION "2"
 
 struct amdgpu_coredump_fence {
 	u64				context;

-- 
2.56.1

