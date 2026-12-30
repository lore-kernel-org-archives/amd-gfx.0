Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAC1606A683
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BQZjVIqD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 657C610EC4C;
	Sat,  2 Jan 2027 10:51:38 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA78C10E292
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 12:50:04 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so44629285e9.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 04:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pereq.eu; s=google; t=1798635003; x=1799239803; darn=lists.freedesktop.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9mjnrJ001s73a9T5J+IhBm3GNKNe6/94gwLGj9EcvAo=;
 b=BQZjVIqDo7WwbjBSIk/wBUzCsD1AXAmdO7M1gJCDGZwRkrt+tAFGDcxVD08i8kv9hj
 EdcByfjr7e/VUUGX8mJBEmMFAqKf8pGjyZKTepMVPfS3cHsQ7JBz2OCZmelkahhR5uuD
 kP8rEStz3IpujoqzVe8TATNY5+Ih5T+lJxwleuzplHSa634bFQnK/xuwzFSgrVjCT7HG
 0z3zwyINGJNjXJuDzporNnGdHRvvY/2n26aWUlZqURGxJm02gGxyjCH9WxzqEabJdT21
 Ko6Sbldmxj6AIRGj+b7WML4xW6MGLVixxhupja2XlWBSk4aN3oEV9I5b1x/W71nWoCQa
 Bxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798635003; x=1799239803;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9mjnrJ001s73a9T5J+IhBm3GNKNe6/94gwLGj9EcvAo=;
 b=1tdcKL71bYyQKer5J79WXJFTrSvyo98XfaZ4bR+OhtKJf9beRhTXwM+FJXaHHq/N6i
 k/7t9Md1hybg56d2h8hkgg/cZE+Upcvefd4ox85J6KTUtxyVgXHKLOY65qKoiKcvOffn
 Qcpe0qRevpaNYsdAOARgKXL9RRwPNQMCpmKZux+YZRb4eWEpyQlp9vZCyeV++oYjh9YK
 lcQpCFprlmKeJSeM1QVmZQiaylUh7x3Ih4Y6w2ZADZSc8gOjwHYdis3EThj1eaCKWEup
 r1stC/uo0A0wrpH3d0QgdOOxdGPpFNkQuQx0vXOHAGxzyHcoUto1lQgcd0A4pwrZAgO5
 5FuA==
X-Forwarded-Encrypted: i=1;
 AL+hErFwTY84qoSBImMLpCkRLzcYLsEeQTgVYQRiWyaegGwrfQuKFLpzBDpdt5mukJcRJxQasjoMm+eD@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHbaB8Bey5ZX6tEEKW9HAdNdJLCpepzBEzV0MYAEqwIWH21xkX8
 07v06zykEvVuXP5lCTAgBmdq9CyaYRADWAy0iruDvBiQn4Up+2tAkgR3sDb1OdqSiV4=
X-Gm-Gg: AZFdTZdnP71UMH89jug7/DfoWe/MBneXst+A5EAgVXgp4CCgKShHLYxSrgpk/yREWJi
 rAzvpofzNyRMdWwjglIluBkYgbYu1joFwWClvT9o7cFK9ndMYITb+Wq6a0X7TOZsXR8IdC0zd8f
 BuW4Y0oRNtxv/dcMkpaQkWQuAHs7LzNksppaNq6+WdH2CT1G6pqG49JFhINcIwQQK0XGBvo0Fqr
 Kjzq/MA/tkYd5QN80BlpRRghoB3g5IctVB/0oOGitEqIfCZJz1/cZ+DRsGUxQmAVVfJWOChjjWD
 GlJWw93cIf4ezfbxmtTaGoCHkthtutU3Whxu4Swv29YNMGX4VEXx5dfyq3EbcRRsU5df5LhnIWg
 3M7tjMuv2HkNtTG6frLI1gOGsYImFz2r9IJ7RHZsiEL0ZEWGpoFv1ob3R5dNDHlBgDiMZ9KS6pZ
 qcgSHleKx3lN9aY8CAn4nrq/XjEn5vy1sboq56GaQ9AQpk5OrnbLdxvFzp0S/ecSp5N8OXXWvbS
 PTaCBmE3gVpbn6KJxfEncAANghtsnPUJ00OONesUsV4j8Nb3kssF67tp+sfynMocK72x/ntFPMO
 tt6r7ew8IDXPfNIycvpBHH6dP5/Y+Q1Xso7yDGsV
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id
 5b1f17b1804b1-4bdcf8d6febmr426633315e9.24.1798635003008; 
 Wed, 30 Dec 2026 04:50:03 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm874988945e9.4.2026.12.30.04.50.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:50:02 -0800 (PST)
Date: Wed, 30 Dec 2026 15:49:59 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Frank Min <Frank.Min@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jesse Zhang <Jesse.Zhang@amd.com>, Sunil Khatri <sunil.khatri@amd.com>,
 Timur =?iso-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: fix indenting in gfx_v13_0_kiq_init_register()
Message-ID: <azT99-2El1Tb_KQw@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:37 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "if (amdgpu_emu_mode == 1)" statement is part of the loop, but it
is indented one tab too little, so it looks like it comes after the
loop.  Indent it one more tab.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
index 5eacf1416e833..888734c044099 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
@@ -3250,8 +3250,8 @@ static int gfx_v13_0_kiq_init_register(struct amdgpu_ring *ring)
 			if (!(RREG32_SOC15(GC, 0, regCP_HQD_ACTIVE) & 1))
 				break;
 			udelay(1);
-		if (amdgpu_emu_mode == 1)
-			msleep(1);
+			if (amdgpu_emu_mode == 1)
+				msleep(1);
 		}
 		WREG32_SOC15(GC, 0, regCP_HQD_DEQUEUE_REQUEST,
 		       mqd->cp_hqd_dequeue_request);
-- 
2.55.0

