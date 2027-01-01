Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB907606A6A8
	for <amd-gfx@archiver.kernel.org>; Fri,  1 Jan 2027 00:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=056B9pPF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69C9010E8FA;
	Fri,  1 Jan 2027 00:00:28 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 022B510E8EA
 for <amd-gfx@lists.freedesktop.org>; Fri,  1 Jan 2027 00:00:21 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-5608e3fb9f5so104560521cf.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 16:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798761620; x=1799366420; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SmkmFneh9AjVrHJsrTWLUOEONyJwfo9QebdqSVHja4Q=;
 b=056B9pPF1NzZ72U6cvzxEAtaLaTthJDxZjm+WFHVnGiMEQbRl6Yvcw97nNuTgkOSxA
 9L2IfUvu37bsFL4URVdUKf3gOc4DWd3DMa6tXFePGKDCzaEpRT9oykAWoMgxTayeZYMa
 0tCqQQmXrSK7H9886ccAojydx1uGcPMvRW+tWgXDyjJAekgydJhqHRE0nfhCp7aHOOIl
 HNKc0PKx2Xkbu15GhrmKeQWbJv1dwTyqWZSIVhw90WKDD2lW5Y77lwPx+4BPEqI47uw4
 AWUQtHiAWOtH4iVzLWr6HD8Dz6LUSIQnAWAm9tYRVO4VP/7DpNzHqoZq017Yb6OTQwBU
 ghyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798761620; x=1799366420;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SmkmFneh9AjVrHJsrTWLUOEONyJwfo9QebdqSVHja4Q=;
 b=DKTHlf7ffBCUmu6gJi3Isv97LC43ZBaowDuGhbGLGC2waaUMrLkIdqX/iJu1YnDq8H
 LezVu8jFS4+MTuRrkgi9BhevQb/f2rXvzrDfTAKjmj/A9Ah9X5BCj2ZK32lApeLDTqQk
 CRs8A/YFC+amvsi2mirw6I0QYfAQ/uyke2qE+9dF81Mx91ejpYBbXB8SUZlcKup4GbYm
 Ev9Q/bzf6eCw08JMd6XssEfHksR7GjkVzwh37TD3u+eX1zUBXMKNbAvEmT1jv6FCkeC7
 PbY7vNuzjWlgByWTpJ5SAZxifYOmeg017KOOA2s1u9eXPGyk2aVLoQJ4T593Ki3Xwh8t
 aqEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHUdX6YUpcwmTJc/q09DqBbxa6zxdMgOpLPo29dU39kGvjen6fULgox6zMFgPcbfwC/CchQ3KW5@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhWtDX76aVQoep01O8aBBQkNDq/aAS52gnPyo3+QZOTFlDqZs0
 y/l5Hn5fYZVEKNF849i1ZP1c0VvLNydNrWjPeTej78u4F9agopoFVL1p
X-Gm-Gg: AZFdTZf1pd0B1OxMazYCPXOt1MM1qyuYbUtRvI8fKCKhSSByG8C3erPJi/5sTGHukMP
 +LT8evkesPdhNKVJkZBdHRULtf2MMIM+0/d5XnyzebychIH9sB69MHEvIkbay41kIRnXKS35f1Q
 wCpRVzRXJ/ZdhgPYQmPeLeM0yiPlYZqmOPXh450yV3FkNUE56N7SPpQ5GquAta04szsGg5l7o07
 K0n5fXBrGgTQRbAUP9uXCUi2e/yiElnFLY5xIvwGY/f+qE3guOAaM11xxjQbBf+dqyNfs0jg+qL
 NhY8Id89ItaJxQP2Ruu+awK8lrL3T3fK+1mRbeNQ+swSV8lSOjuEj8yNpke9odG7eJ0XnHd91ZT
 KBNAgT1f140WwWM+icl7R3X3WVX+gSSUU3rFfG617GTIzHHzp9WgkPWPxBLTiVfmUcxeC7NkVpZ
 WPZL6MKqMjUjATSO3g9rCjb/Eut9pvql1x2D2JVZgbxL8RjnTOklLxMYYnq6aq1hm4/nvbcyV9Y
 7E10poxvYWucYQ5/RpdPjckD1ErGtpP0ZDHR+JGEHogjVk3KPlqwhyfJSjMmidH25NwZ1OxFQcg
 3Dw2tgRZfshjdFjz5b7hi7TwNrH5uJQcR6OrYvbG3DCdk2tZZr6M5KnU6NeirZD4vuguTvM6uSw
 iB54b18jPhyUDPxrKU6UGVu/6VqvMWyCQGYlqIyHqtMYMX1YptFuHxfq8hffgwYWqMrWm6tpPps
 7/kBHOzHd98vdtPz4=
X-Received: by 2002:a05:622a:1387:b0:560:730d:1055 with SMTP id
 d75a77b69052e-5608f45b658mr504072311cf.38.1798761619654; 
 Thu, 31 Dec 2026 16:00:19 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a68193fsm305529521cf.24.2026.12.31.16.00.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:00:19 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v3 1/5] drm/amdgpu: clear asic_reset_res when a GPU reset
 fails
Date: Thu, 31 Dec 2026 20:00:12 -0400
Message-ID: <20270101000016.2000279-2-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
References: <20270101000016.2000279-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_asic_reset() and amdgpu_device_reinit_after_reset() store
the error of a failed reset in adev->asic_reset_res for each device.
Outside the reset itself, the field is reported and cleared only in
amdgpu_device_sched_resume(). When the ASIC reset fails,
amdgpu_device_gpu_recover() goes to reset_unlock without calling
amdgpu_device_sched_resume(), so the field keeps the error.

The next recovery of the device then reaches
amdgpu_device_sched_resume() with the stale value. The function logs
"GPU reset(...) failed" and returns the old error, even when that
recovery's reset succeeded, and the recovery takes the failure path.

On the failure path, report the error of each device whose
asic_reset_res is set and clear the field before the reset lock is
released. The pre-reset loop of amdgpu_device_asic_reset() clears the
field of each device too, so an error of an earlier attempt does not
outlive a retry that succeeds. The report moves into a helper that both
places use: it logs the error, unless a RAS recovery reports the bad
page threshold instead, and passes it to the host of a virtual function.
It logs with dev_err() instead of dev_info(), and it accepts the NULL
reset_context that amdgpu_pci_resume() passes to
amdgpu_device_sched_resume().

The PCI error recovery has the same problem: when
amdgpu_pci_slot_reset() fails, the error stays in asic_reset_res of each
device, and a later recovery that succeeds reports it as a failure.
Report and clear it there as well. amdgpu_device_reinit_after_reset()
overwrites its result for each device of a hive, so an earlier device's
failure can be hidden by the last device. A single device whose
pre-reset failed can also end with a successful return.
amdgpu_pci_slot_reset() takes the first stored error in either case and
returns PCI_ERS_RESULT_DISCONNECT. Before this change it returned
PCI_ERS_RESULT_RECOVERED, and amdgpu_pci_resume() then passed a NULL
reset_context to amdgpu_device_sched_resume(), which dereferenced it
because asic_reset_res was set. The helper is now also NULL-safe.

The Fixes tag covers the amdgpu_device_gpu_recover() half. The PCI error
recovery half applies only to kernels in which amdgpu_pci_slot_reset()
calls amdgpu_device_asic_reset(); before that, the slot reset called
amdgpu_do_asic_reset() directly, and those hunks do not apply.

Testing: on one machine, a Ryzen 5 7600X (Raphael iGPU, VCN 3.1.2) with
an RX 5700 XT (Navi 10), on amd-staging-drm-next at commit e7b61e848adb
("drm/amdgpu: clear ring backup pointer on init failure"), built as
7.2.0, and as a backport to RHEL 9 (5.14.0-741.29.1.el9_9), with this
series and with subsets of it (the VRAM clear patch always together with
the patch that keeps user work off a failed device). The results below
are from an earlier version of that patch. The tests that run through
the code changed since then were repeated once with the series on each
kernel (see that patch), with the same results for this patch; the
counts below do not include these runs. Test-only patches injected the
failures. For the real failure, a test-only patch skipped the per-ring
reset after a VCN job timeout, so the full MODE2 reset ran and failed on
the hardware (vcn_dec_0 ring test, -110).

A test-only patch reported a failure of a reset that had worked, on a
healthy iGPU. The first recovery after it returned 0 with this patch (8
of 8 runs on amd-staging, 6 of 6 on RHEL) and -110 without it (8 of 8
and 6 of 6). A recovery after a second injected failure and a suspend to
RAM returned 0 with this patch, and an encode ran (4 of 4 runs on each
kernel); without it, -110 (4 of 4 on each kernel).

After the real failure and a suspend to RAM, which power-cycles the VCN,
the first recovery returned 0 on RHEL with this patch (3 of 3 runs) and
-110 without it (3 of 3; the next one returned 0). On amd-staging the
VCN failed its ring test again at the resume (vcn_dec_0, -110), and
every later recovery returned -110, with and without this patch (6 of 6
runs).

The PCI error recovery half ran only with a test-only stand-in for the
PCI core (see the patch that keeps user work off a failed device), and
not without this patch, so its effect was not shown. XGMI and SR-IOV
were not tested.

Fixes: 11bb33766f66 ("drm/amdgpu: refactor amdgpu_device_gpu_recover")
Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 69 +++++++++++++++++-----
 1 file changed, 54 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 7777b69d7..7e5068d1b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5716,6 +5716,7 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 
 retry:	/* Rest of adevs pre asic reset from XGMI hive. */
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
+		tmp_adev->asic_reset_res = 0;
 		r = amdgpu_device_pre_asic_reset(tmp_adev, reset_context);
 		/*TODO Should we stop ?*/
 		if (r) {
@@ -5765,6 +5766,23 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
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
@@ -5788,21 +5806,7 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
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
@@ -5819,6 +5823,25 @@ static int amdgpu_device_sched_resume(struct list_head *device_list,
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
@@ -5961,6 +5984,8 @@ int amdgpu_device_gpu_recover(struct amdgpu_device *adev,
 	if (r)
 		goto reset_unlock;
 reset_unlock:
+	if (r)
+		amdgpu_device_clear_asic_reset_res(&device_list, reset_context);
 	amdgpu_device_recovery_put_reset_lock(adev, &device_list);
 	amdgpu_ras_post_reset(adev, &device_list);
 end_reset:
@@ -6508,6 +6533,18 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 	}
 
 	r = amdgpu_device_asic_reset(adev, &device_list, &reset_context);
+	/*
+	 * The reinitialization overwrites its result for each device: an
+	 * earlier device of a hive can fail while the last one succeeds.
+	 */
+	if (!r) {
+		list_for_each_entry(tmp_adev, &device_list, reset_list) {
+			if (tmp_adev->asic_reset_res) {
+				r = tmp_adev->asic_reset_res;
+				break;
+			}
+		}
+	}
 out:
 	if (!r) {
 		if (amdgpu_device_cache_pci_state(adev->pdev))
@@ -6515,6 +6552,8 @@ pci_ers_result_t amdgpu_pci_slot_reset(struct pci_dev *pdev)
 		dev_info(adev->dev, "PCIe error recovery succeeded\n");
 	} else {
 		dev_err(adev->dev, "PCIe error recovery failed, err:%d\n", r);
+		/* Report and clear the errors, as a failed GPU recovery does */
+		amdgpu_device_clear_asic_reset_res(&device_list, NULL);
 		if (hive) {
 			list_for_each_entry(tmp_adev, &device_list, reset_list)
 				amdgpu_device_unset_mp1_state(tmp_adev);
-- 
2.52.1

