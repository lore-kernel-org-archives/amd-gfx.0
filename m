Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA154606A335
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaxGtg4k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C2E210F6EF;
	Tue, 29 Dec 2026 15:17:58 +0000 (UTC)
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com
 [209.85.160.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D645F10EA70
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 06:12:36 +0000 (UTC)
Received: by mail-oa1-f50.google.com with SMTP id
 586e51a60fabf-486f013db83so1961587fac.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 22:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798524756; x=1799129556; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L9B6SjLXi9ejWtjwf/Jfz3ih64VuP2YMqmGqGQBq6Yw=;
 b=CaxGtg4ktmOYPhCd5iCCv3e/6kTfyAfb+TKq92mKdRSAZGU9Erx3rOd/h+/1ibhhcK
 4ITb5l4yhULtPhzy2gLBJXn4Zf/0KAbcBW5J/+ddu1F7SQaym8LSthiiynk8c6oJaXid
 /EihQjbflAUtmCQJbVm1Sj5y4N+/U8ot2CK42odWBXlgSYZNsh6ofhVqRLFa8W5S5MwC
 VfaBZgtcJUfObtek9e/yovM8SBt7Qaw4xYB17Bz6PREzVCeg921u3mkERmayOrq5tLzO
 lz9NfGM5IeWr8LKkex7fGqQ43zDbinVRMbQ8PONB1rmbgMrpLSxWC88ohFGRNTQR+rHm
 6gGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798524756; x=1799129556;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L9B6SjLXi9ejWtjwf/Jfz3ih64VuP2YMqmGqGQBq6Yw=;
 b=XO9PMY1b6hFN4XTe3ZiXWnr5wMQhTtGEL0kpgfvVXpdalJkvz3eWierrOhFLlcTmlm
 RCrPbuklBFxsa1RzA0gwC9Y07+ekurUaq1YgoG177jIyzl2yHMu+YmJJ0brMp32AFQLY
 Y4S679dwHjUc/Cyb5Wqjd3XC2vvUbHYP03SKvEzgyYW2u/S01Zp194FOy0yMTQQRw87n
 I/E3epGaVXRGPNnvpN4r7VJ6VP5rBec/bm4MfxoMYzszBoGCj2xJzVzBLEggGNEzTkN4
 JuVmY5AvHpN0LNMwR5moNWndsqTCrO47odA4iiU6h83cIp/QiOgVD9Ow3e8SX0z9+6bb
 dDVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHA2j/jPjdvaK+IGLMajFrh5Atss9qQqbUULAgqkZgjUFNefojnkO6B75YKmUPLpRgIDFl84D2v@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEE5eB6X0XktyajQM56N7yvhHJYzWpwVdHSG2nF5GQ1IXKeZm+F
 n/j/9jIivIM2Ry5BJmZAYhnEV3f7XZ88fZ5KKo5TAiZFwjQJdn4gCUwq
X-Gm-Gg: AZFdTZevvCPQ+qpJ6RyqLqe8MMf5x5WVZudm/j1zPCiXs6OdLo3jP3n03U78RhZ+/a2
 Wg/KrjNUQjD/DCoe1RHGjNv2FcEucSqLhicYcgyxVBwW8ci7hKtsMIgu7/Ob8EkQrH+Y2pUjy+U
 Pvv9DzF3EvrxwRmm+ZAXrrPzByAutbUPMmNVmbLlwYKq6at3o2YNEifudkz2pSNzr8+ddhwRG/7
 urvs5x4UnEhr5WSrRGKPSvpfOusNZNQy+ecXQnWN60jn1rhUGGDbLVdqGUSUBbKNaw0OPPEXoHb
 E8aQ3UjBAvLvTw/AABqP7Xn1GCKxrOxzcRCJPPv4KvSc3pNKy70yfHJOBnkKwPjMBMtT65P1FDx
 P8/oXdaqK+R8QA8DirjcSV6pWe8zAwATXC+ztxlfh9fauttUHoj5tlH4goHQQby9A/ujxao7ZaS
 NUYZDO82lW6bO9eDzciue1t5NRuOFRL4+h5TKSvIZyqnpHvqiqBjL5rK/WTbMu43VZfzGdPnwzS
 b4mjtqRzf46RtxJa+sx2EPKJJUH5sOmoBX7+4kt7eyDeZkQ2xx7Ni0R0l5zKmNOsiha9AO/apTA
 zqqincv5j9xj+lFnS+D6aMxp4dTOzf1LVOQXKMkSy1Srkmfe/wfH2blEcFkOFpwXNwer0fpM0wx
 vaEAsG8cHzRd1sznCQy5gj8LsD1x7tuzgAL2qw2XSWrgAc6NM/oU3KWrEd3pcFyf1ARWbfoIJ+1
 ZGcsusszri81xF
X-Received: by 2002:a05:6808:c12d:b0:576:1161:dece with SMTP id
 5614622812f47-5899e4ba0d3mr17433746b6e.42.1798524756048; 
 Mon, 28 Dec 2026 22:12:36 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm20861218b6e.5.2026.12.28.22.12.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 22:12:35 -0800 (PST)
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
Subject: [PATCH 4/4] drm/amd/display: Remove the s3_debug file when unbinding
Date: Tue, 29 Dec 2026 06:11:50 +0000
Message-ID: <20261229061219.3917775-10-oss.patchbox@gmail.com>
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

With CONFIG_DEBUG_KERNEL_DC, dm_early_init() creates the s3_debug file,
but nothing removes it. It stays after a failed probe and after the
driver is unbound, and a write to it then uses driver data that is gone.

Create it as a device-managed attribute group.

Fixes: 4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c    | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 67bbf95a8c7a..61bd96c7e30c 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -2779,7 +2779,16 @@ static ssize_t s3_debug_store(struct device *device,
 	return ret == 0 ? count : 0;
 }
 
-DEVICE_ATTR_WO(s3_debug);
+static DEVICE_ATTR_WO(s3_debug);
+
+static struct attribute *s3_debug_attrs[] = {
+	&dev_attr_s3_debug.attr,
+	NULL
+};
+
+static const struct attribute_group s3_debug_group = {
+	.attrs = s3_debug_attrs,
+};
 
 #endif
 
@@ -2925,9 +2934,8 @@ STATIC_IFN_KUNIT int dm_early_init(struct amdgpu_ip_block *ip_block)
 	 * amdgpu_device_init()
 	 */
 #if defined(CONFIG_DEBUG_KERNEL_DC)
-	device_create_file(
-		adev_to_drm(adev)->dev,
-		&dev_attr_s3_debug);
+	if (devm_device_add_group(adev_to_drm(adev)->dev, &s3_debug_group))
+		drm_warn(adev_to_drm(adev), "failed to create the s3_debug file\n");
 #endif
 	adev->dc_enabled = true;
 
-- 
2.56.1

