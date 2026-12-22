Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDD2606A33C
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dc/PWUpU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0B2110F051;
	Tue, 22 Dec 2026 20:20:28 +0000 (UTC)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2FB410F051
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:21 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b90daf44d5so12511997b3.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970821; x=1798575621; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QtwAscyAPjyg6c0FNAZwiE25RNOP5bt5CQZoQXgqXe8=;
 b=dc/PWUpUS3gtJ6UqsuTZpzakKtzO7EFcVnGTnrhrADjGU4+sh+DTzAQCUS+2ZIFeeF
 IcYUTBA47zq39bKgT144/KFYNaGxc1YQnk1msQ8FiA+/SVTqFdHdglxqnpOBkpHguDEq
 46FRrxnPVwuef8NUq/+OHIJiVvHhnezi/k8TsAj9EcNqdYy8bmAEWhWitMpPi7j2zRt9
 2ZN8q5su+sH8tL8x1MbPZJEWTcWdgqsoRpColIm6bNc38mDB2mxFXQfuysGjSOY///fP
 sv7VDk6IytQ88RrlPpgB+A9zaFEE1faBN+KOeNAMEMzwjI8kSv8Lnto1f7tqseevef66
 eWmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970821; x=1798575621;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QtwAscyAPjyg6c0FNAZwiE25RNOP5bt5CQZoQXgqXe8=;
 b=EqkBLAIt2XZ9QIMGYPLjXL9044oLC233JTurWCo7xv6aB5ZvqEyOktZFP22t4DtTWz
 /QsJKVBK5mlE3z4tK28I/IAwAWEFBkKhM1d43nP2wwWD5D6i5u2l/4m8quR6bir1yKs+
 ToILCYGPeFtYGYJCUNJC7Pl0Gi25ynZK1B2SqVSMbAFgpHn2Ou21Hg4fR2groG2rZkWh
 EQmra3xrOaoHlh0vnfr94n5u1n/41qxEiLK2vqUNrrM/Zl2qhUqjsPTXvV+zs1xNVIGZ
 UH4tb2R0ObBRpkEO7D7Y/w+Dazla4nPJSYfmAfdXLYxzZZZ29biUs6V+igjZ1ITA8T2r
 b6QA==
X-Gm-Message-State: AB4q+uFwLJhmE+IsQ7HpXZ0C5e+JhQXXy/xPLQZHTOCJIwqUXrglbwlG
 aWF85M0EBX5SLFIWL5uUEXUYshm4R9Y6ddeeA5aLHnEUXS+Ghz9KCJCWjT/SSy4F
X-Gm-Gg: AZFdTZeUo0BU/hYzDjUPpnWvz0X20djuzoH0wIBfPgix1SY6JnqTMk9p9v5GKoBUycF
 +I3mBKTEHfPzpTYoLgqe6AfUSGwJ4yJdm7HHERCG/bNDPR2Sml4HmNchM+GAWil9gfQGcBhusTW
 49VNkaw3gN5SD7JMqNDFH2fQ0ZecHjdBEjuzDluHVBz2HgQiR5KSqGJDZQsBRfUVosjdEqMEj6y
 AheASFZILjWIjwsMR9g+MYQwXlPAFEpp+uWRYysQliHlS/PE5edOYEbClkO5Rdc44AEG/B/8Qjd
 8W93lVj0e01KKg6j/lcMiOVRXTs44uRmMIPYJ31SfB+tCE8WWoS/G3y3QMlCZt3eFQs3V2pnJ17
 14/P/Vr0kdCwRq3PSzNJQOmq+EJSEy2TOmNUN+dh7IUYpchDQ8/t7Zmncy5lKkQKMigghyd1Y9D
 EZGbvWuXA4N4D03aM4zs4rt38bA7Fdr+mAKoVgA/pkfZjltmmbt8ukFPJfWvXRynYjjT3oDPOti
 aP1FzyaMSMRv+vTfKsYh8p51JUdTFjCr2NhU8E2SUPs5dbkqVo7Fo+0jQDlssecxIGd2ZrDkQYY
 h/Zb2je0FpIgFjook0KmbA2xdklB7kLz/NrNuaVDGdeYQiPFbjWNHqibavui8iGs0hmibcX8fMM
 JWSmjW7gMgyje1lzbGevdXkbbVKunCEC+lnvUEG838806EtJPoXXDcvuh48l7aks=
X-Received: by 2002:a05:690c:5c15:b0:8b9:133b:c80e with SMTP id
 00721157ae682-8b919220e0fmr10260497b3.22.1797970820714; 
 Tue, 22 Dec 2026 12:20:20 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b9236de8cfsm5102717b3.20.2026.12.22.12.20.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:19 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:19 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:15 -0500
Subject: [PATCH 4/5] drm/radeon: create debugfs files in the device's
 debugfs directory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-4-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9808; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=Yi+kJfnxQgP/w+Ymnm4mk1EtEB5TJJII/EHKdggUPRY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btfcXJ8Y+PuCy4yKnXtPCU9b4hjXHfdLUqRr2/nbJ
 nsqgq7JdExkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAprpqC8NfqRXXilluOrw/xVqx8n8j74dXi0o8XRXi7PdtZqi4t3trACPDqxUJ/+O
 2B5ae4joR6CzBEBHx7/lpYZOKkx8WZnA47AnnAQA=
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 90985660ba48 ("drm/radeon: remove load callback from
kms_driver"), radeon_driver_load_kms() runs before drm_dev_register().
The debugfs helpers called from it use the primary minor's
debugfs_root, which drm_debugfs_register() sets only once the minor is
registered, so it is still NULL and every radeon debugfs file
(radeon_ring_gfx, radeon_fence_info, radeon_vram, ...) is created at
the top of debugfs instead of under dri/<pci address>/:

  # ls /sys/kernel/debug
  ... radeon_fence_info radeon_gem_info radeon_gpu_reset radeon_gtt
  radeon_gtt_mm radeon_pm_info radeon_ring_dma1 radeon_ring_gfx
  radeon_ring_uvd radeon_sa_info radeon_vram radeon_vram_mm ...

A second radeon device then cannot create its files, and nothing
removes them when the device goes away.

Use the drm_device's debugfs_root, which drm_dev_init() creates and
which the minors' debugfs_root points to once they are registered.

Fixes: 90985660ba48 ("drm/radeon: remove load callback from kms_driver")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/r100.c         | 6 +++---
 drivers/gpu/drm/radeon/r300.c         | 2 +-
 drivers/gpu/drm/radeon/r420.c         | 2 +-
 drivers/gpu/drm/radeon/r600.c         | 2 +-
 drivers/gpu/drm/radeon/radeon_fence.c | 2 +-
 drivers/gpu/drm/radeon/radeon_gem.c   | 2 +-
 drivers/gpu/drm/radeon/radeon_ib.c    | 2 +-
 drivers/gpu/drm/radeon/radeon_pm.c    | 2 +-
 drivers/gpu/drm/radeon/radeon_ring.c  | 2 +-
 drivers/gpu/drm/radeon/radeon_ttm.c   | 3 +--
 drivers/gpu/drm/radeon/rs400.c        | 2 +-
 drivers/gpu/drm/radeon/rv515.c        | 2 +-
 12 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.c
index 7febfe689868..e648dd345678 100644
--- a/drivers/gpu/drm/radeon/r100.c
+++ b/drivers/gpu/drm/radeon/r100.c
@@ -3085,7 +3085,7 @@ DEFINE_SHOW_ATTRIBUTE(r100_debugfs_mc_info);
 void  r100_debugfs_rbbm_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("r100_rbbm_info", 0444, root, rdev,
 			    &r100_debugfs_rbbm_info_fops);
@@ -3095,7 +3095,7 @@ void  r100_debugfs_rbbm_init(struct radeon_device *rdev)
 void r100_debugfs_cp_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("r100_cp_ring_info", 0444, root, rdev,
 			    &r100_debugfs_cp_ring_info_fops);
@@ -3107,7 +3107,7 @@ void r100_debugfs_cp_init(struct radeon_device *rdev)
 void  r100_debugfs_mc_info_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("r100_mc_info", 0444, root, rdev,
 			    &r100_debugfs_mc_info_fops);
diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.c
index c7144f537451..533bf71a349d 100644
--- a/drivers/gpu/drm/radeon/r300.c
+++ b/drivers/gpu/drm/radeon/r300.c
@@ -617,7 +617,7 @@ DEFINE_SHOW_ATTRIBUTE(rv370_debugfs_pcie_gart_info);
 static void rv370_debugfs_pcie_gart_info_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("rv370_pcie_gart_info", 0444, root, rdev,
 			    &rv370_debugfs_pcie_gart_info_fops);
diff --git a/drivers/gpu/drm/radeon/r420.c b/drivers/gpu/drm/radeon/r420.c
index 9a31cdec6415..96bdbfafe1af 100644
--- a/drivers/gpu/drm/radeon/r420.c
+++ b/drivers/gpu/drm/radeon/r420.c
@@ -493,7 +493,7 @@ DEFINE_SHOW_ATTRIBUTE(r420_debugfs_pipes_info);
 void r420_debugfs_pipes_info_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("r420_pipes_info", 0444, root, rdev,
 			    &r420_debugfs_pipes_info_fops);
diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 5ff6dd935edf..41e4e5b4f0cc 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -4358,7 +4358,7 @@ DEFINE_SHOW_ATTRIBUTE(r600_debugfs_mc_info);
 static void r600_debugfs_mc_info_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("r600_mc_info", 0444, root, rdev,
 			    &r600_debugfs_mc_info_fops);
diff --git a/drivers/gpu/drm/radeon/radeon_fence.c b/drivers/gpu/drm/radeon/radeon_fence.c
index 1360b5215f5e..7f7b64aa1bd5 100644
--- a/drivers/gpu/drm/radeon/radeon_fence.c
+++ b/drivers/gpu/drm/radeon/radeon_fence.c
@@ -953,7 +953,7 @@ DEFINE_DEBUGFS_ATTRIBUTE(radeon_debugfs_gpu_reset_fops,
 void radeon_debugfs_fence_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("radeon_gpu_reset", 0444, root, rdev,
 			    &radeon_debugfs_gpu_reset_fops);
diff --git a/drivers/gpu/drm/radeon/radeon_gem.c b/drivers/gpu/drm/radeon/radeon_gem.c
index 8ce180e22d1d..649f9520f0f7 100644
--- a/drivers/gpu/drm/radeon/radeon_gem.c
+++ b/drivers/gpu/drm/radeon/radeon_gem.c
@@ -910,7 +910,7 @@ DEFINE_SHOW_ATTRIBUTE(radeon_debugfs_gem_info);
 void radeon_gem_debugfs_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("radeon_gem_info", 0444, root, rdev,
 			    &radeon_debugfs_gem_info_fops);
diff --git a/drivers/gpu/drm/radeon/radeon_ib.c b/drivers/gpu/drm/radeon/radeon_ib.c
index 1aa41cc3f991..aeaf77df1f86 100644
--- a/drivers/gpu/drm/radeon/radeon_ib.c
+++ b/drivers/gpu/drm/radeon/radeon_ib.c
@@ -309,7 +309,7 @@ DEFINE_SHOW_ATTRIBUTE(radeon_debugfs_sa_info);
 static void radeon_debugfs_sa_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("radeon_sa_info", 0444, root, rdev,
 			    &radeon_debugfs_sa_info_fops);
diff --git a/drivers/gpu/drm/radeon/radeon_pm.c b/drivers/gpu/drm/radeon/radeon_pm.c
index a855a96dd2ea..fb2c78d71067 100644
--- a/drivers/gpu/drm/radeon/radeon_pm.c
+++ b/drivers/gpu/drm/radeon/radeon_pm.c
@@ -1954,7 +1954,7 @@ DEFINE_SHOW_ATTRIBUTE(radeon_debugfs_pm_info);
 static void radeon_debugfs_pm_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("radeon_pm_info", 0444, root, rdev,
 			    &radeon_debugfs_pm_info_fops);
diff --git a/drivers/gpu/drm/radeon/radeon_ring.c b/drivers/gpu/drm/radeon/radeon_ring.c
index b6e9fe0bc959..a277b87cf74c 100644
--- a/drivers/gpu/drm/radeon/radeon_ring.c
+++ b/drivers/gpu/drm/radeon/radeon_ring.c
@@ -552,7 +552,7 @@ static void radeon_debugfs_ring_init(struct radeon_device *rdev, struct radeon_r
 {
 #if defined(CONFIG_DEBUG_FS)
 	const char *ring_name = radeon_debugfs_ring_idx_to_name(ring->idx);
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	if (ring_name)
 		debugfs_create_file(ring_name, 0444, root, ring,
diff --git a/drivers/gpu/drm/radeon/radeon_ttm.c b/drivers/gpu/drm/radeon/radeon_ttm.c
index e7ab8162ac69..5789193dc4ca 100644
--- a/drivers/gpu/drm/radeon/radeon_ttm.c
+++ b/drivers/gpu/drm/radeon/radeon_ttm.c
@@ -891,8 +891,7 @@ static const struct file_operations radeon_ttm_gtt_fops = {
 static void radeon_ttm_debugfs_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct drm_minor *minor = rdev_to_drm(rdev)->primary;
-	struct dentry *root = minor->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("radeon_vram", 0444, root, rdev,
 			    &radeon_ttm_vram_fops);
diff --git a/drivers/gpu/drm/radeon/rs400.c b/drivers/gpu/drm/radeon/rs400.c
index 13cd0a688a65..bc028c877edf 100644
--- a/drivers/gpu/drm/radeon/rs400.c
+++ b/drivers/gpu/drm/radeon/rs400.c
@@ -393,7 +393,7 @@ DEFINE_SHOW_ATTRIBUTE(rs400_debugfs_gart_info);
 static void rs400_debugfs_pcie_gart_info_init(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("rs400_gart_info", 0444, root, rdev,
 			    &rs400_debugfs_gart_info_fops);
diff --git a/drivers/gpu/drm/radeon/rv515.c b/drivers/gpu/drm/radeon/rv515.c
index 1b4dfb645585..c522c1d9eeac 100644
--- a/drivers/gpu/drm/radeon/rv515.c
+++ b/drivers/gpu/drm/radeon/rv515.c
@@ -255,7 +255,7 @@ DEFINE_SHOW_ATTRIBUTE(rv515_debugfs_ga_info);
 void rv515_debugfs(struct radeon_device *rdev)
 {
 #if defined(CONFIG_DEBUG_FS)
-	struct dentry *root = rdev_to_drm(rdev)->primary->debugfs_root;
+	struct dentry *root = rdev_to_drm(rdev)->debugfs_root;
 
 	debugfs_create_file("rv515_pipes_info", 0444, root, rdev,
 			    &rv515_debugfs_pipes_info_fops);

-- 
2.56.1

