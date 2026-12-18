Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F762606A325
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBmvUqyq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672F310E747;
	Sun, 20 Dec 2026 11:04:30 +0000 (UTC)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1396A10E534
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:48 +0000 (UTC)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-94caa6bc4d1so316608985a.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625367; x=1798230167; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h2GvXsc9ffl4Z7DIVOmAvMrOgLpGKmg5zJC+IwLF6sk=;
 b=kBmvUqyqUva2FDonO113+YEPJIofVAMmHcY2kp/E96Ym28zHBfe6Cqnp0fLJvVRixK
 KRzGOxeIhiZ2ebnYy5FV1oEvXUzrysfGkxadLfsG7tW6Dgtlid/BhLrvOPFGSQbUE5Xm
 C11o3EEybONCeuInWPOoN2E66lrJQYN/1VuFqNp/vxzboDm6PbsRM/+Yt0BQ+Zp7+gZo
 MkXZBFbA8RH5/oooZZtq9XCCPpOPcjIHl046Y1lZmLSGiWSVicQPxvbZ759hSRGALiXw
 DdNC6T0vILxzUGYXMmWlNg+APrm5XXxUpHl/E3W9AGLej2wxSiH0/1+6tSMp90CBHFSu
 aFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625367; x=1798230167;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h2GvXsc9ffl4Z7DIVOmAvMrOgLpGKmg5zJC+IwLF6sk=;
 b=MzIglM7w0hn8s9sMkOvzsw8htEaJDzVObQorfn1Ib3BsH4TBLmF3msYjRjFEAv4NuN
 bmhheAEPB9TSzbFose/jhHyFZ+fai/zlR09nqEYfqiXoz+e5Us5Ghg3ACadEWsyRPFmv
 iGSvzinQMXyqdyEab2o7O2llJcosmGz92bFglQ4muHykOyFinoTtqrO9HDfcXR22tzUG
 pV2MO9SpB/IgAlqEbIW2xNSleviNjSfBGEkB6QWPLoUtfD3pfOpZJ5c7EJJV68BWmda/
 Y23/WGrdTBEasitwbFmsZfE4VRh9tp+7Tt/mL4S9TS8YnlP+W2rI5OBjStYIm6MKILtV
 r50A==
X-Forwarded-Encrypted: i=1;
 AL+hErHz4Lu2h8EeHDPwByt5b0CjW9Gd/Pp4xrgwK9k+s7FDf3a8nhi1JEDURpDrpoPuTJvdjQsbnhIj@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+UkMNSfZjLGZEBbLYJv/CKqoBuikOVjphIhoR6NdtiEmfIgQP
 4w9AUVXI4ebk5iRxL4O+ehCLsolqAJG6Z2nI9CzC7q96gEPiVxh0GFEf
X-Gm-Gg: AZFdTZee2eSFbqi9LUeFDBr4+JRCjEkKazCCuiz7MVQix119CFEY9xLWD7uyYDALwY/
 9u4R+Evd6zclr0w7YnhbHBoUkBNR6L9gS0D83yJH+BqW/t7Zlqr7cIjGgENo7dYsTNLUWLwD8Zj
 uy/tHq6RoHbT8c8ZKI9vRFlknigjkkVJYajEpw5eOLc31GzRQ2Zd6wSRfGYK/z2qzw1xs0WGUfo
 xSdrK4fJOWuCX/GWroglAPTKmThntJJKz+bRJbasDTS/Gg341Pd7CMTpfkbXZH4KdwLw+mdbUNo
 OeTJXxhm0h0YWq36fnC9pjuPC5SmfeL50Y1rlboQmm21sBSLkTOFiHt5fCxrl+o9HsO+2FS0Hr0
 fAexh3CGshvfZjCRGHIbTVvfI3c3DiAo6Yb7dubEsB/ytlNfIzDXXLlxfY4T1A3rcyf9Z29o8SI
 2nAgg8exRDuFypZev8AdrZPeDSzyOaOGdZVgtjuOrelPL/xSaLyq167kKP6eW6GR3o+I0a7dpbR
 JQx6K+teorapkmpbdKh2B0ewrJGTaooeAal6ye5JZZ1CHhSpv7YwOV8hLlBXaVm8DroO17ojRgv
 IJdb3hQemgaHjb5rT/b17ETlF07prIarmbrqt0//LxzzfDF1YTfwQKKjvBdSwFT1q59bUiLVZaw
 DGQRm+Kq4yGH5io0GH1hdsp9IpXYtWmeDRsfx8pSIeSBKQ1s8m9BVTdjy5d6R7JB7cdHaOQ==
X-Received: by 2002:a05:620a:a813:b0:93e:7dfa:2f3f with SMTP id
 af79cd13be357-94f13654c90mr1068684285a.62.1797625366855; 
 Fri, 18 Dec 2026 12:22:46 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:46 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 1/5] drm/amdgpu: clear asic_reset_res when a GPU reset
 fails
Date: Fri, 18 Dec 2026 16:22:28 -0400
Message-ID: <20261218202232.1584120-2-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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

amdgpu_device_asic_reset() and amdgpu_device_reinit_after_reset() store
the error of a failed reset in adev->asic_reset_res for each device. The
field is reported and cleared only in amdgpu_device_sched_resume(). When
the ASIC reset fails, amdgpu_device_gpu_recover() goes to reset_unlock
without calling amdgpu_device_sched_resume(), so the field keeps the
error.

The next recovery of the device then reaches amdgpu_device_sched_resume()
with the stale value. The function logs "GPU reset(...) failed" and
returns the old error, even when that recovery's reset succeeded, and the
recovery takes the failure path.

Before commit 11bb33766f66 ("drm/amdgpu: refactor
amdgpu_device_gpu_recover"), a failed ASIC reset fell through to the
scheduler restart, which read the field and cleared it.

On the failure path, report the error of each device whose
asic_reset_res is set and clear the field before the reset lock is
released. The report moves into a helper that both places use: it logs
the error, unless a RAS recovery reports the bad page threshold instead,
and passes it to the host of a virtual function. It logs with dev_err()
instead of dev_info(), and it accepts the NULL reset_context that
amdgpu_pci_resume() passes to amdgpu_device_sched_resume().

Testing: the series was tested as a backport to RHEL 9
(5.14.0-741.29.1.el9_9), not on mainline or amd-staging, on a Ryzen 5
7600X (Raphael iGPU, VCN 3.1.2), single runs. A test-only patch skipped
the per-ring reset, so a full MODE2 reset ran and failed on the hardware
(vcn_dec_0 ring test, -110). After a suspend to RAM and resume, which
power-cycles the VCN, a recovery started through debugfs logged "GPU
reset(2) succeeded!" and an encode ran again. Recoveries after failures
injected by a test-only patch also reported success.

Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 54 ++++++++++++++++------
 1 file changed, 39 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7..bd755f7d2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5765,6 +5765,23 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 	return r;
 }
 
+/*
+ * Report the error of a failed reset of @adev. For a RAS error, the bad page
+ * threshold message replaces it: report the GPU as bad instead of the reset
+ * failure. reset_context is NULL in the PCI error recovery.
+ */
+static void amdgpu_device_report_reset_failure(struct amdgpu_device *adev,
+					       struct amdgpu_reset_context *reset_context)
+{
+	if (!reset_context || reset_context->src != AMDGPU_RESET_SRC_RAS ||
+	    !amdgpu_ras_eeprom_check_err_threshold(adev))
+		dev_err(adev->dev, "GPU reset(%d) failed with error %d\n",
+			atomic_read(&adev->gpu_reset_counter),
+			adev->asic_reset_res);
+	amdgpu_vf_error_put(adev, AMDGIM_ERROR_VF_GPU_RESET_FAIL, 0,
+			    adev->asic_reset_res);
+}
+
 static int amdgpu_device_sched_resume(struct list_head *device_list,
 			      struct amdgpu_reset_context *reset_context,
 			      bool   job_signaled)
@@ -5788,21 +5805,7 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 			drm_helper_resume_force_mode(adev_to_drm(tmp_adev));
 
 		if (tmp_adev->asic_reset_res) {
-			/* bad news, how to tell it to userspace ?
-			 * for ras error, we should report GPU bad status instead of
-			 * reset failure
-			 */
-			if (reset_context->src != AMDGPU_RESET_SRC_RAS ||
-			    !amdgpu_ras_eeprom_check_err_threshold(tmp_adev))
-				dev_info(
-					tmp_adev->dev,
-					"GPU reset(%d) failed with error %d\n",
-					atomic_read(
-						&tmp_adev->gpu_reset_counter),
-					tmp_adev->asic_reset_res);
-			amdgpu_vf_error_put(tmp_adev,
-					    AMDGIM_ERROR_VF_GPU_RESET_FAIL, 0,
-					    tmp_adev->asic_reset_res);
+			amdgpu_device_report_reset_failure(tmp_adev, reset_context);
 			if (!r)
 				r = tmp_adev->asic_reset_res;
 			tmp_adev->asic_reset_res = 0;
@@ -5819,6 +5822,25 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
 	return r;
 }
 
+/*
+ * amdgpu_device_sched_resume() reports and clears asic_reset_res, but it does
+ * not run when the ASIC reset fails. Report the error of each device here and
+ * clear the field, so that the next recovery does not report this failure.
+ */
+static void amdgpu_device_clear_asic_reset_res(struct list_head *device_list,
+					       struct amdgpu_reset_context *reset_context)
+{
+	struct amdgpu_device *tmp_adev = NULL;
+
+	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		if (!tmp_adev->asic_reset_res)
+			continue;
+
+		amdgpu_device_report_reset_failure(tmp_adev, reset_context);
+		tmp_adev->asic_reset_res = 0;
+	}
+}
+
 static void amdgpu_device_gpu_resume(struct amdgpu_device *adev,
 			      struct list_head *device_list,
 			      bool   need_emergency_restart)
@@ -5961,6 +5983,8 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	if (r)
+		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
-- 
2.52.1

