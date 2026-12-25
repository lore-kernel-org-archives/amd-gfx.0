Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB79F606A69A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 11:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=VnkTD4mA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5562E10F3AE;
	Fri, 25 Dec 2026 11:09:33 +0000 (UTC)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7545E10E614
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 11:09:26 +0000 (UTC)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cc758830601so2535077a12.2
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 03:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1798196966; x=1798801766; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MOV0jjnp8UGDdjJwhWY1EMa+OlC2ApeVC9OoCmhiLoQ=;
 b=VnkTD4mAL66RiIGZjk/jmLI5LNHvC8DNGhRb41NLGT4657XcBmk5jpGySTzYFmgu17
 qyg01EFtTFINjzM+cdOpxUP+PIxdFKjxIccSEIQboOITGwBIeOHHHGNg95ZI/Ltpy+kH
 +BP5/o5QHDhVeXDvpJNZrtQoRqumkjYON6/8dAUffJ6Bk9sOixAlpj7Y2DaikoWDZ74C
 JofIzC8XKUyjUpJUnQfsXpivntvqhXm8FQBXrkzH5YBUgQE+x70Pg3B9ZYL8sqYqfDWm
 DOQvAY05PqC0BGKEd30iA2rRnRHeGqELUChB16v5AEZZHtbDubCxUnLy756XXiYaOiE/
 lsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798196966; x=1798801766;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MOV0jjnp8UGDdjJwhWY1EMa+OlC2ApeVC9OoCmhiLoQ=;
 b=uuM9T4LT+WRbaFZcCSto9kNbobTu2xoYJ8y1pBGIydHpJtEbX3TFkvS0pCm8ilzRz1
 PuhwurOcCVgYlP4XcAj0Dx6q1VSYBTnsPgg6KCGzA5qPCsrhRWbpt4so2y0BiUQizhRO
 7ROA2yhGOaA7smqt732fqQIP+dRj1GVL6AHkoOOe04/8zvF/coaSf9owNLGzS2ncw3Gg
 SeQuD6JT3uwU9BZyX+2mdDFbpnCDFdWRf1+nUoetWGeRZnfYhq+39YuBQgMsmhbiHbZ2
 yMnpVehMztI+MpkJMaf/JTLJzLDg4Ff6q+yKKJQnCCHGMCJTAzhN9BVfZOMERg+tP+tb
 pDsg==
X-Forwarded-Encrypted: i=1;
 AL+hErHwkRmnvpS3cXF/k6c1ULV8MAMSUd+QUR4TR/cGzHuqjZviDVRNWiZQ3YzCi60ZhJDLMbGHHwlx@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH9WfA+GTqez0ccKk9EzjMuW0I9xQXh6zeoJQRhPmdhpXXhQzYO
 bZBQGHP+lF7t9Foy0yip8wo9kBn+g2gV9nRqvPSF1s4HbrvSyXx/BNyZU4kYlcMPixJIpHS3uyg
 PhAWEKH0=
X-Gm-Gg: AZFdTZesV+1V8BcFWb9/yEiSY6r9X1z4ooErab9RJ/vUF8TneoJs1g4ru6m8PfUIbSf
 QpOjMKSCKk1UZaxh1UvZDtXeYV8jDbVSRolEIChjHD+rOZ1k8G7Wz9gGmcoY/x5E/l3RI8TuR6G
 KEwAn9pj+nubJoazZQwtYKtw7oGFGYIYoRgZ+yXR7Lvab8UPdEY7u+6S0b/2rrX84oTjVZZrZc/
 2aXecebxaoOs45PBbyG4PW7v/qoVcbr6az8vKBHD44UlSWIuNAXUT0w6lk5VyO2jhkL3gnPqZjc
 Ih63PMFYndPYUVs6JXLEaorD+40wdMbtYgVj0IvM4/QCyr26v8PUBDhGt+bwcQzwPFdKtlsA05b
 r4YCXJEUt8nEKNolQ8LzJs2EcT1Lsvrr27Xpmmh0E1hOoRBsvhQt2G7SuJ3NZ4h0VMQHORYdJkp
 7XKIMDcsBp5cGmt9YesmaLtBoCUTDFE4ZHeYjJ9rWFLpGUYwYAiZX/0wrwKRX3j3ukA1c0X00oE
 UDeK7CwQOtIVH4yMMKSDsIyRVK9B2ATCtEo6QfBF7FMN4z9HCuQtpkKbYZjPmiAv8CgU9gxPc6s
 9ha41mMVITt/OdEsw+3enDcK91Z4s/NJ9o2cgsdb8kmdTFsQce9Wz2OzukMd7elqoOJdaPYfXAQ
 77BtiriHuKP/vOu3Y2xh8lwSBzk5jaN8SPX7Eea2LEuMPKCiCZQ==
X-Received: by 2002:a17:90b:442c:b0:3bb:96e5:4cc5 with SMTP id
 98e67ed59e1d1-3bbbb7d8c67mr9527435a91.45.1798196965911; 
 Fri, 25 Dec 2026 03:09:25 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au.
 [112.213.188.224]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb75416c47sm28122617a91.13.2026.12.25.03.09.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 03:09:25 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, Tim Huang <tim.huang@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] drm/amdgpu: Make the freeze-time reset decision
 independent of ACPI
Date: Fri, 25 Dec 2026 22:08:47 +1100
Message-ID: <20261225110847.37243-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225110847.37243-1-8@tle.id.au>
References: <20261225110847.37243-1-8@tle.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_pmops_freeze() suspends the device and then resets it if
amdgpu_acpi_should_gpu_reset() returns true. Without CONFIG_ACPI that
function is a stub returning false, so the device is never reset there,
although nothing in the function uses ACPI: the one ACPI helper it
calls, amdgpu_acpi_is_s3_active(), has a stub of its own.

On a POWER9 PowerNV machine (no ACPI) with a Radeon RX 6600 XT (Navi 23)
the restore of a pm_test "devices" hibernation cycle then fails:

  amdgpu 0000:03:00.0: SMU is resuming...
  [...]
  amdgpu 0000:03:00.0: SMU: No response msg_reg: 36 resp_reg: 0
  in params:00000000
  amdgpu 0000:03:00.0: RunDcBtc failed!
  amdgpu 0000:03:00.0: Failed to setup smc hw!
  amdgpu 0000:03:00.0: resume of IP block <smu> failed -62
  amdgpu 0000:03:00.0: amdgpu_device_ip_resume failed (-62).
  amdgpu 0000:03:00.0: PM: dpm_run_callback(): pci_pm_restore returns -62

After that EEH freezes the PHB, the driver reports "device lost from
bus!" and GPU recovery fails with -19.

Move the function next to its two callers in amdgpu_drv.c, name it
amdgpu_should_gpu_reset() and drop the stub. With CONFIG_ACPI the code
is the same as before.

Without CONFIG_ACPI:

 - Everything that uses the freeze callback (hibernation, including the
   kernel that loads the image, kexec jump and Xen suspend) now resets
   the device after suspending it, except for APUs with IMU and SR-IOV
   VFs, as with ACPI. This applies to every discrete GPU the driver
   supports, and a reset that fails makes the freeze fail.
 - System suspend: no change, given the previous patch. in_s0ix and
   in_s3 are never set, so amdgpu_pmops_suspend_noirq() returns before
   the reset decision.

The freeze callback reset the device unconditionally until commit
b589626674de ("drm/amdgpu: skip ASIC reset for APUs when go to S4"),
which introduced the helper and its stub, so for discrete GPUs this
restores what kernels without CONFIG_ACPI did before that commit. The
ASIC reset code itself (si.c, cik.c, vi.c, soc15.c, nv.c, soc21.c,
soc24.c, amdgpu_reset.c) makes no ACPI calls.

This patch must not be applied without the previous one. On its own it
would make system suspend on a kernel without CONFIG_ACPI reset a
device that was not suspended and will not be resumed. For that reason
it carries no Fixes: tag.

Since commit 530694f54dd5 ("drm/amdgpu: do not resume device in thaw
for normal hibernation") the device is not resumed in ->thaw() once a
hibernation image has been created, and if the image then cannot be
saved nothing resumes it. That problem exists on these systems already;
after this patch the device has additionally been reset. It is being
discussed separately:
https://lore.kernel.org/r/20261225001229.42119-1-8@tle.id.au

Tested on one machine, a Raptor Blackbird (POWER9, PowerNV) with v7.4.
Hibernation on PowerNV is not in mainline; the test kernel carries
work-in-progress patches for it.

With both patches applied, five of five pm_test "devices" cycles and one
hibernate, power off and resume cycle passed, with a working display
afterwards. Without them, on the same kernel and machine, the first
pm_test "devices" cycle failed as shown above.

Not tested: any machine with ACPI, system suspend, APUs, kexec jump,
Xen, or any GPU other than Navi 23.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c | 27 ---------------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h |  2 --
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  | 30 ++++++++++++++++++++++--
 3 files changed, 28 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
index 4874ee864b80..97ab53e8c4a5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c
@@ -1425,33 +1425,6 @@ static bool amdgpu_atcs_pci_probe_handle(struct pci_dev *pdev)
 }
 
 
-/**
- * amdgpu_acpi_should_gpu_reset
- *
- * @adev: amdgpu_device_pointer
- *
- * returns true if should reset GPU, false if not
- */
-bool amdgpu_acpi_should_gpu_reset(struct amdgpu_device *adev)
-{
-	if ((adev->flags & AMD_IS_APU) &&
-	    adev->gfx.imu.funcs) /* Not need to do mode2 reset for IMU enabled APUs */
-		return false;
-
-	if ((adev->flags & AMD_IS_APU) &&
-	    amdgpu_acpi_is_s3_active(adev))
-		return false;
-
-	if (amdgpu_sriov_vf(adev))
-		return false;
-
-#if IS_ENABLED(CONFIG_SUSPEND)
-	return pm_suspend_target_state != PM_SUSPEND_TO_IDLE;
-#else
-	return true;
-#endif
-}
-
 #ifdef HAVE_ACPI_SRAT_GENERIC_AFFINITY
 static bool amdgpu_acpi_srat_pci_handle_match(struct pci_dev *pdev,
 					      struct acpi_srat_generic_affinity *gi)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h
index 624faf738963..bf89f630eccd 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h
@@ -101,7 +101,6 @@ int amdgpu_acpi_get_mem_info(struct amdgpu_device *adev, int xcc_id,
 			     struct amdgpu_numa_info *numa_info);
 
 void amdgpu_acpi_get_backlight_caps(struct amdgpu_dm_backlight_caps *caps);
-bool amdgpu_acpi_should_gpu_reset(struct amdgpu_device *adev);
 int amdgpu_acpi_find_gpu_memory_in_srat(struct amdgpu_device *adev,
 					uint64_t *base_addr, uint64_t *length);
 void amdgpu_acpi_detect(void);
@@ -125,7 +124,6 @@ static inline int amdgpu_acpi_find_gpu_memory_in_srat(struct amdgpu_device *adev
 	return -EINVAL;
 }
 static inline void amdgpu_acpi_fini(struct amdgpu_device *adev) { }
-static inline bool amdgpu_acpi_should_gpu_reset(struct amdgpu_device *adev) { return false; }
 static inline void amdgpu_acpi_detect(void) { }
 static inline void amdgpu_acpi_release(void) { }
 static inline bool amdgpu_acpi_is_power_shift_control_supported(void) { return false; }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index 5e64119ac739..ebe0de403af5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2709,6 +2709,32 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	return amdgpu_device_suspend(drm_dev, true);
 }
 
+/**
+ * amdgpu_should_gpu_reset - decide whether to reset the GPU after suspending it
+ * @adev: amdgpu_device pointer
+ *
+ * Return: true if the GPU should be reset, false if not.
+ */
+static bool amdgpu_should_gpu_reset(struct amdgpu_device *adev)
+{
+	if ((adev->flags & AMD_IS_APU) &&
+	    adev->gfx.imu.funcs) /* Not need to do mode2 reset for IMU enabled APUs */
+		return false;
+
+	if ((adev->flags & AMD_IS_APU) &&
+	    amdgpu_acpi_is_s3_active(adev))
+		return false;
+
+	if (amdgpu_sriov_vf(adev))
+		return false;
+
+#if IS_ENABLED(CONFIG_SUSPEND)
+	return pm_suspend_target_state != PM_SUSPEND_TO_IDLE;
+#else
+	return true;
+#endif
+}
+
 static int amdgpu_pmops_suspend_noirq(struct device *dev)
 {
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
@@ -2730,7 +2756,7 @@ static int amdgpu_pmops_suspend_noirq(struct device *dev)
 	if (!adev->in_s0ix && !adev->in_s3)
 		return 0;
 
-	if (amdgpu_acpi_should_gpu_reset(adev)) {
+	if (amdgpu_should_gpu_reset(adev)) {
 		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		r = amdgpu_asic_reset(adev);
 		amdgpu_device_unlock_reset_domain(adev->reset_domain);
@@ -2771,7 +2797,7 @@ static int amdgpu_pmops_freeze(struct device *dev)
 	if (r)
 		return r;
 
-	if (amdgpu_acpi_should_gpu_reset(adev)) {
+	if (amdgpu_should_gpu_reset(adev)) {
 		amdgpu_device_lock_reset_domain(adev->reset_domain);
 		r = amdgpu_asic_reset(adev);
 		amdgpu_device_unlock_reset_domain(adev->reset_domain);
-- 
2.98.0

