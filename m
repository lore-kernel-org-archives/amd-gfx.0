Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C5C606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxYMvWc+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CFFE10F6DF;
	Tue, 29 Dec 2026 15:17:58 +0000 (UTC)
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com
 [209.85.160.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2710010E51C
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 06:12:34 +0000 (UTC)
Received: by mail-oa1-f45.google.com with SMTP id
 586e51a60fabf-486f013db83so1961576fac.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 22:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798524753; x=1799129553; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zo8BQ1LnXNA7gr/a8NkGQmQAhLKcnN6qtJk+HFTVf9E=;
 b=jxYMvWc+Q9Jfb0pWV7Tj/kS6ghSNMXRR8kc8KWpEgIfiVkWrCvSX5RpOk0lwCk1DyO
 h6gbmudQk94LR9iRcd2Ut6VccNYQDwL2zjd3udCSu8yZQE20yXOdfqm1XLFPTBbnk0tC
 Ta5kyWVs36bez7bDniysx1/AA107rF8C/No9Rct4RWLIK74PM8AdZxVkv2iM/PFd3Ml1
 UnC3FGlbRMoUDWcuKW0L5v9a9WF4452gMpQRmasLoUkg7uOzqnProMtv6ZTOhgMEzace
 8ApmTn5qzrzaXAVNjr2W2OutFidGNQYFpPwrC0M7q2qDpw0gkZfcyNBwrcdhcu/nD7Wq
 WGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798524753; x=1799129553;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zo8BQ1LnXNA7gr/a8NkGQmQAhLKcnN6qtJk+HFTVf9E=;
 b=oUqWNhTDQBQnf711pgifsbwhImTcyFjBymc3EL88Sk1EonNRL9/057aMov4lrKcdS0
 o2wyiPhZ4UwiHjUCF8NoN1oyrcktFqhXByXI81oQI9MfrgEh78KppjmVGRLR2iYtRyAW
 kLNHmaujuoy8Pmj1zcE9l++JbgIzxpo8L/04qTyai98IQ+pxZNg2nx1uQXQzOC82xSh+
 lJ7Tw5rUmwyGQeYLDwQxIKXqrw+/TOMxrkNjM/Uu0PtrfNPJv6ueYsk8dAxjUdYTpP5b
 wOw5JsScc+t2axEkq4NHYTOhvjR2GazlmOxpH78nYY2p/kcnGngusAkPrQ9jgYYyF1pR
 GXsA==
X-Forwarded-Encrypted: i=1;
 AL+hErGS9U5IjeGP9FeWvTmTqI1sEroKUMzwl6W0Nj+pT7kwzGgQbLIrxD5Jd1UYNObkoD2wBlqZ3rE9@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHOJWExQL0Lg6MnGMrmYURNuaGY+Q5tZ7GBkxSZUraFcx9lUoZi
 9QUfq64CMmMc9EtAozt/xFfBHZ5u2lDTyYvpkHTSLJ+c1jY/EWAU4avk
X-Gm-Gg: AZFdTZc/91RptQPa/HjVWk1b0wPZq4Wa1SCWp1DPyQe5CqwPreA9FZxHR2/WSB1CwEp
 BLu8X0u3jhHJjana5UGprfYrnErfgAXgH2Cxc9rS4qKsI1812jF4wUuS28UT7bkU6ycIjXZxK44
 7R8OjP28jg4hV9c3COOEEqco9769A4O+zCSEjxcXH6vR8qdB7H3UOM5SFn7ktiUpC0zIxJb4rHR
 NpuyMx13Fkayl2bLgz0ILMD/zxLBPg031P1cnZnySzmzfyIWbNte2jA1scg8F+i8XNvZZE43xGi
 0PJkslZfeLkllwsHcY1GfTj7MFfK6lDneJXCZhOOSoU1yvk4nGdCAaCPPtSexWRxsPmSEZEGZ6O
 hM3g+EggK9SYcLXfrRcO0sjg+7e6PBZmUbeJMxsn+vgsSxrF7yUoo+NmG7dDtxJhgekSyYRCO6L
 npb1tsTMZx+dBnN0r+ro9fUcKqGql4m8awuJ5O5pn/YEFS5BQX+fYPkct2U7lDIO92X+3bIfTsw
 uj9wbY9+nSRx5vWmsZJY7IfB8zsA6euc8IQi+UbAKr6MqOswPac8IWLPel/SOKkVJt8ocPntBxT
 H/SvyWXH9XliisEsn0NkWuMlSWSb7MsG+9JW0kTau54D9TBxBF5D4znt7kXhhIypoVcAmVc61My
 ym01JR8mc/BpOuiwKlG6pwTkvi9v6zKiBzZyKo1z05R3aQWprtN6dckTwoSp4PxY+7H3G+KhVA9
 FOLLLzEq4K6JGR
X-Received: by 2002:a05:6808:4705:b0:57d:108f:2461 with SMTP id
 5614622812f47-5899ddc554bmr19790744b6e.30.1798524753331; 
 Mon, 28 Dec 2026 22:12:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:12:32 -0800 (PST)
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
Subject: [PATCH 2/4] drm/amdgpu: Fix the cleanup of the XGMI sysfs files on
 errors
Date: Tue, 29 Dec 2026 06:11:48 +0000
Message-ID: <20261229061219.3917775-8-oss.patchbox@gmail.com>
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

amdgpu_xgmi_sysfs_add_dev_info() does not remove xgmi_device_id when
creating xgmi_physical_id fails. When the last link fails, it removes a
link with the PCI name of the device instead of "xgmi_hive_info". The
probe ignores the error and nothing cleans up, so these entries stay even
after the driver is unbound.

Remove the right entries.

Fixes: b1fa8c89556e ("drm/amdgpu: Add sysfs entries  for xgmi hive v2.")
Fixes: cd956e753128 ("drm/amdgpu:Expose physical id of device in XGMI hive")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
index 45e31b3daf06..a8cec5a22fb6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xgmi.c
@@ -540,6 +540,7 @@ static int amdgpu_xgmi_sysfs_add_dev_info(struct amdgpu_device *adev,
 	ret = device_create_file(adev->dev, &dev_attr_xgmi_physical_id);
 	if (ret) {
 		dev_err(adev->dev, "XGMI: Failed to create device file xgmi_physical_id\n");
+		device_remove_file(adev->dev, &dev_attr_xgmi_device_id);
 		return ret;
 	}
 
@@ -587,7 +588,8 @@ static int amdgpu_xgmi_sysfs_add_dev_info(struct amdgpu_device *adev,
 
 
 remove_link:
-	sysfs_remove_link(&adev->dev->kobj, adev_to_drm(adev)->unique);
+	if (hive->kobj.parent != &adev->dev->kobj)
+		sysfs_remove_link(&adev->dev->kobj, "xgmi_hive_info");
 
 remove_file:
 	device_remove_file(adev->dev, &dev_attr_xgmi_device_id);
-- 
2.56.1

