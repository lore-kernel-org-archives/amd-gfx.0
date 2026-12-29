Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5113606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0AE94k+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FE7F10F704;
	Tue, 29 Dec 2026 15:18:14 +0000 (UTC)
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com
 [209.85.167.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5E1F10E4C1
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 06:12:32 +0000 (UTC)
Received: by mail-oi1-f176.google.com with SMTP id
 5614622812f47-4af81963f35so3063086b6e.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 22:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798524752; x=1799129552; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tiw9+IT7zRKYcHPLQFCJ8AABHJevurQmSdvqephov7Q=;
 b=u0AE94k+2uxGNlikOGp9ZJzou66xRKrpbZLIF6XXmHM1U4OQQayDQsD57DsMjRmD99
 ENPNknyMTUMBlMWVmiOMBB9Jm/23Uqlgs4c+aKDVyYOrt2fpw7LXVK3bhm9Cv9/l+QkR
 TGD+NIyUkhP9WcC5PGyskPBiCBWTb1/zLbI972T8KVRBSwna/PfXkL6PpqseXVM5Mol7
 BIJF60IHv7Gt1Kd0CRriJ5O43cB0fnvSeW4xt7fKTdkf78xXlOoKNsIqQeCCzkWmbVxu
 53hz83iu1A7qhIh8eb5VJ7KYzc/aRA0eAWn7M3cyqdZuGXGMpmdfXaAr9kDb/b3By1WH
 H6yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798524752; x=1799129552;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tiw9+IT7zRKYcHPLQFCJ8AABHJevurQmSdvqephov7Q=;
 b=tQrcIc69nOhNwcjFXar+5pusb4XZ1ecuvyV4LP2y6ZuNF8dUstYuFnkveYHzuEs8xM
 m2UxalPq2RK1+oxATkOyvRHQkRjy61nKISCBq0qHCyrMzTazH1FmHrPU0fICdlpIOrmJ
 rJ+JPCGV0bay88xlLXgJY4S4FCcqqezDLTgVY8WcHQ4s1sLB20PWRYt1y+j7ySJTOzvZ
 13iJrgM6YwcbsuBK3EPHAtbWwMh/ivC0MSkGQf/MIIv36C7A/5/X25Mq+hK3c+RTVsQu
 AwQaPb1n3q20FDLQmWlbAo67+VBoPySOrL9fcefb66+PnvtBBujtIXrzCHyXJZK0ufl9
 4iFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG1uEmsUh78XirWtgjHjc0vdkkWrJRRJqgnkG252Rl3F3wOA0SWJXWryZDYmCyycKIJSSLkejtr@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFB8sfZ5ETagBArHhyTC1V/DlueI+GztsgVxi3aVh8mFMghsqa8
 WjnrKL5tmJ/I1r7krxo3rQW8n/BExbbgXtZuj2V5sZBSVSk8JcNtecVa
X-Gm-Gg: AZFdTZeyPyjMvxj6iE3AkBU0ko6Ab/f9RR3/PmG+j9nt6+493uvOwD6SXm7RYDD+5N+
 pt63CM/gzRlFcqDbBFd7Wuh1VvHcgADSacxpD+uWEGafqF++sxZ/qEh+jYdMt+1rLxloixyNK59
 3GiITw9peS3xelrf1YmONjxEd1sXrmv055vxwXXcnwUgzQ5fyw+I6OZ97/2OrlSz3CFgFGZS2Xw
 o8UviG+fdgrIPeQTzPI0bFrCRahQLcJfGTF7O3pHdSRqDvPe2LLXfFVPbbcjUiM3SLeq9JjFeRX
 tQ4xOAayhRlO7Zwc2LRcbO444oPpJctklRQQ9zhEbBAlnxAFNWAw4jJcdV2adICN4ttywuf2ojW
 RKoM/+xzWrpiIZazcrmD6yZ7VaI6Hqg79/92/EjdTT8rpQmRXW5XBzgLuxM0b5ZCj6uxRdR4s+K
 ZuNR3ldGOBd6iU5RiHzRR9U9DykwTH2ArGn8iE49/TPOumcht2Up8YAsY3oBZZT4sJssSjfiMdZ
 ym8HWKZjHWunCP+0faeYVsUaIwFYSWx3paxBJyp8LcBZXo7YQ2UXoKpcMpNW2s+xmQ4oNBwAZln
 gwbrm14hPp5yDCTr3B+5TFmSy41ba2sVWV7vOtFVgxZomDUnfwYVliJhycYc2wtKh+U7mmS9PcM
 h6KqvNcllccy/bRGCMTvbmoGhgLc2w/mfN2+WrLyWcqBYjq/ht3AUBzAV/aB1PMK8WnrQ1IEAEM
 VIc2FiiQtgX2pS
X-Received: by 2002:a05:6808:23c8:b0:586:59a8:f46b with SMTP id
 5614622812f47-589a4a6b938mr19052931b6e.42.1798524751933; 
 Mon, 28 Dec 2026 22:12:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:12:31 -0800 (PST)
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
Subject: [PATCH 1/4] drm/amdgpu: Remove the gfx sysfs files on init errors
Date: Tue, 29 Dec 2026 06:11:47 +0000
Message-ID: <20261229061219.3917775-7-oss.patchbox@gmail.com>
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

When amdgpu_gfx_sysfs_init() fails, the sw_init of the gfx block fails as
well. Its sw_fini is then skipped, so the files that were already created
stay on the PCI device after the failed probe.

Remove all of them on error. Removing a file that does not exist is
harmless.

Fixes: 98a54e88e87f ("drm/amdgpu: add sysfs node for compute partition mode")
Fixes: 6c8d1f4b042e ("drm/amdgpu: Add sysfs interface for gc reset mask")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
index 0ae6e990c310..035982c7ed98 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c
@@ -2336,7 +2336,7 @@ int amdgpu_gfx_sysfs_init(struct amdgpu_device *adev)
 	r = amdgpu_gfx_sysfs_xcp_init(adev);
 	if (r) {
 		dev_err(adev->dev, "failed to create xcp sysfs files");
-		return r;
+		goto err;
 	}
 
 	r = amdgpu_gfx_sysfs_isolation_shader_init(adev);
@@ -2344,9 +2344,15 @@ int amdgpu_gfx_sysfs_init(struct amdgpu_device *adev)
 		dev_err(adev->dev, "failed to create isolation sysfs files");
 
 	r = amdgpu_gfx_sysfs_reset_mask_init(adev);
-	if (r)
+	if (r) {
 		dev_err(adev->dev, "failed to create reset mask sysfs files");
+		goto err;
+	}
+
+	return 0;
 
+err:
+	amdgpu_gfx_sysfs_fini(adev);
 	return r;
 }
 
-- 
2.56.1

