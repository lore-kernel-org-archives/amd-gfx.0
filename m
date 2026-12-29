Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A896606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdvdjLp7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5480810F6FE;
	Tue, 29 Dec 2026 15:17:59 +0000 (UTC)
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com
 [209.85.167.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E11310EA2D
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 06:12:35 +0000 (UTC)
Received: by mail-oi1-f182.google.com with SMTP id
 5614622812f47-4e4a4d77e5bso3491654b6e.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 22:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798524754; x=1799129554; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ya0QijS+VWdj8UrCG1JzVV5xhhUSpQzD2M1JfQHm1dw=;
 b=LdvdjLp7AqsQJRdC4PwO9B0oHo3uJrSwrueTjVWnqFHAq6nK3QNUGUOkR7ZGQ6Bpul
 iF7XhMNK4vCNb+xAtNX1XeT40WoEhU8D8/SaOtcFvyOJd2YewSz8aMrtKxjhGOainvyP
 rShtXKZQBLmsHF2BAJ2nTdI40CHEij1S7uq517Wty8k+AzbnFakuDv1X9EyaL0Kta/Na
 pW3pTVQ96ipjgLMDFGXBEvGqhW7/06N9K7Cy5aNQ5pJmyyWxTZyFnY4Z/h6cN54L+tF4
 a1/NQP45mFGTBG1Y4YoFGSL333k85McCUlIvFZqSOAWOdW6qcMmwrdtBnU1UrOL427aR
 K/8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798524754; x=1799129554;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ya0QijS+VWdj8UrCG1JzVV5xhhUSpQzD2M1JfQHm1dw=;
 b=B5rGVKwgkHWQWAQ9kDT1J6COlVcaYTA54HqR+WhsjBPBCm6T6zNJm+zW8h2NF0//A0
 98K8Z0Kc+8whgpunMt+7Y2WXNiq62M85MbgZFAT6CL2jvAO8mr4G+yhdusA/hJR+4meC
 LlnZEkjI1dq5qZLBiTutW81jjL9/dyMbQY42NTidMaxPxLWbuPfAQptlw4N1YgWjo9kN
 yZSt391ZiTW1k7vKU1LZInZYsnq97aur5Q0iFQTOPcca+JB4rbHMgIO8bw48nL9yzaSl
 10ecvfZR/OrJRSMUJ7zpg5GxZSyqdsVCh8LHROQVvtHDBTricuiJW1uQTS3W/Vm5zILL
 PLpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFSxTJbqxVZmOUdccwFKD/V7zTd91YIe92JpSJ7eq/Ktw/dfMG1sM7x9SIRG4zzmmLaHmrcmANH@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEsB8oyIdJz0SRiZRXVGHvwdFkBHVRCnPZMJE9w9TTLDwxckZEX
 0JN9Bz5jBa6B0HuSsyNDcwFdcJxw7GnTIsBxyBZoldgvLWPRdtEJ5+/l
X-Gm-Gg: AZFdTZf4lrtwYVptW6U3y1G0vJ7GnDGjfpHB4oAfLIavf0f3NX3nkccAl1a6zfV4vtG
 Ac2lO/nIE2c7NazQ0lF49UiwIMWLzds7jCJXPfUfnTGd5Wu0zEtekrmeP+/K98UkD1q5WCC8GFO
 uIbX8+g3wVaWcFy0VM3eBFVYqhFT4TlyhAI3BjF5zngh1P6x/MSs1bagGi6IgaM92frYhX4qS7g
 pSjMGXiOxHBwpDdEUWkGep1qntPVMI9OTCwxZ9FdK0KwGERxykIgPs/5g09AEp3fQNTNuLaY3Dy
 u0uWd3S70Am7zSsLiyek0TjovvBLiNomqe/eBNAbS7paIwNiX6+i0IeFTxLaWKINazflN+ZbDzc
 GiPZOcz3RqRJGKMK5m5+588+n17/cjaL21s7YE0o6IgI6TX5iP29xSHTc91xIjQo7CgxNi1gf+p
 RdqgNNONvoCxCFUb8Nz4bPU+fcl2nrKK+lxDMVV5EdvHvuSRCdmy3/oVzgT80dEMdIRxzyi50M/
 DuzIQxygtpLsse2o1az84wPKVG7rLBULPvSTgnY8NkeXsHbNHhHE5Wg8WPjvI8fK3dE0wQpkj+a
 goPXL6X3kXaaSP7EO+aIOp//V2LlBf91H5Hybub/FbsXSiPBMvchGuVm5YBHdy79sn0lgQtUVLF
 MRp6XopVjeR784lhf5f/udUSyb9NzVb1/6tRLr3b57RHLnLCmILqLOf1QHUJklRKoRu/mvmropR
 NK25VY06cDTm8czWGIrKNKmvHgI95CGJKAVQ==
X-Received: by 2002:a05:6808:2381:b0:4d6:9133:cff1 with SMTP id
 5614622812f47-589a334bf38mr12891067b6e.24.1798524754682; 
 Mon, 28 Dec 2026 22:12:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:12:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Kenneth Feng <kenneth.feng@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Le Ma <le.ma@amd.com>,
 Tim Huang <tim.huang@amd.com>, "Jesse.zhang@amd.com" <Jesse.zhang@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, Mangesh Gadre <Mangesh.Gadre@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/4] drm/amd/pm: Remove the device file when tracking it fails
Date: Tue, 29 Dec 2026 06:11:49 +0000
Message-ID: <20261229061219.3917775-9-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229061219.3917775-6-oss.patchbox@gmail.com>
References: <20261229061219.3917775-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:17:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_attr_create() returns -ENOMEM without removing the file it
has just created. The file is not on the list that the cleanup uses, so
it is never removed. Remove it here.

Fixes: ba02fd6b1ce5 ("drm/amdgpu: fix device attribute node create failed with multi gpu")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/gpu/drm/amd/pm/amdgpu_pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index bf5d393a95b2..1e3dd3ce87a0 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -2810,8 +2810,10 @@ static int amdgpu_device_attr_create(struct amdgpu_device *adev,
 	}
 
 	attr_entry = kmalloc_obj(*attr_entry);
-	if (!attr_entry)
+	if (!attr_entry) {
+		device_remove_file(adev->dev, dev_attr);
 		return -ENOMEM;
+	}
 
 	attr_entry->attr = attr;
 	INIT_LIST_HEAD(&attr_entry->entry);
-- 
2.56.1

