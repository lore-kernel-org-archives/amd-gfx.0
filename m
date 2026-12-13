Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECF3606A32C
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2qjV+iY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 602EF10F66D;
	Mon, 14 Dec 2026 13:55:28 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 473AA10E3CD
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 06:09:51 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-385c497bf94so4897503eec.1
 for <amd-gfx@lists.freedesktop.org>; Sat, 12 Dec 2026 22:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797142190; x=1797746990; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X2K3iVacX9Iu3U/SHv3HcfGCxqZk3W2b/91gQgCNVtM=;
 b=C2qjV+iYfrVMNl+Ja/aAWsNWsLDO2/A1DjZc0Gfqjc08mrBXxNxqHzvneFeGwe9eWC
 2z2dyHkcuYkHlYHgHOz1t7YKnmyddoXlaMvprJaOwOh0LoUVkbtfAQ2lhAt0WCIFVcUh
 hG7H0NoQaT9b8Fbk6UXH9iGINh9xA0A7wXPB63UvYnHoRghupv4aqjmXWMWyTfgmBd57
 AQxV0hKDqoktfx4YiQf24bS1nCA96LAGIJdQUEVPSRZ8TZGWE30OQmyJX+UaJy6Z/4Pr
 IUCgUbK5IMwg1ycsenBqnvDG7868+hMuDNPX4LbF2TcHdOIO5/eP6izFZDIkng1+T67n
 Q8vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797142190; x=1797746990;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X2K3iVacX9Iu3U/SHv3HcfGCxqZk3W2b/91gQgCNVtM=;
 b=P/xkiUoYj4SR21TZ+k4BJYHbucpWQq2/e5eaGX47q6ctlHExMzLUqTJZJhSwwtT5c5
 hco+RXfm1iQ/i0k1vxSgOJSWSRjCjeAogCHAvRUeqgaSpdVPfxzEWIf3vtfoHmhPucOX
 WpSsvm6/al4y01B8RDzbnqI1tHkiXsMUBrc7ayBHnC1YKXx8hj6gJPZd5388P9uQmLPQ
 eur2aADeiIcY5ZVI1Ay6gKYuFhUpLEAbqSIMepCuCrqP6KwC8OoZk5KWN1pE7jg8SM5C
 UMZm0yRrN1uv1dYJIlgvn50v3S/Cen3eXfMv0nMu39vCuNlW1lGXSlIjWdFta5sfNpG+
 3yXA==
X-Gm-Message-State: AB4q+uHv7qaSl2SsQmOXsuo+ox5yscN7rmDAvN93hUCc6tV2uroZPaNu
 q++F0dEc2N3C+Jeskqi2Q1BOZeaE0pO1MdzkBZ6EDtUnXZXsR7QkZoOG
X-Gm-Gg: AZFdTZcPnohfGqlqeeJFUZ13T8y9gX+ylnm4B86Q3fZoW6eaCYDUklnXzfmsQ8sFR8v
 JEEnLOWoINhGNgDA5/KVHHx6Y2cx4PqMGJ/5vU6DB76ar5QVd9PRmYbZa7JeyMFf4PM5U14t0nb
 H3H9QNELwJec5Re4nk7MGVjguDFxzvdvsZcdTdUFTspopCiMuYRn28kf20J7VaqNmFOEHlsTsVz
 TJQMCj3LTdxsZYVrBVVCi8qc8f7wNf6jnfreimzKsRCaGnrekDPAbGDMO/T7YiVzBXKBZhtMDQ8
 cLWkTCIvz0YqsbGxltijwFuiZ1/DY9Octau/YkB2PhdfbBDywuE9bJqCh39fF0eFrBUfjKjqr2L
 ZzU9g8e2CTAK+fixbOwDlSsTVkdH59xVdsdw/kmbd8Yl07AHFt7AO6kCq6S4wyNEdHTFDojhOrr
 FmGpf25iJtHi56cuHoVqnUA1M6+ZSOR2d+lh2W3pcvMv4S3s2KctPZ8thsfH0KgNKourE9sc9NQ
 KmECtQnudRsE/FLlkvVOr/RdCKtsXMHzHVexeFDe/Wsgvgqk7duVo00lVNxF6zfXLrCBe1/EQWU
 q0CiD7Ql6lSl1S/rJT66TylehdLfS4KGk6P/LpPI5jteQ82xW41HR9gENyn6omGEhPcugP/mVOO
 cPri3BnXKRrX04UGlmfC1zSWajBdbEfc39k5OLQutmook785S3n1dbbtzGiLh+vfB2f6RVN6euI
 MNHQfIrtqFxDY+ph37Qe5lQSWC9kZzx91UGCJed0TROxkd/CzSlmHayZ8pOkU=
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id
 5a478bee46e88-389f634421cmr4377784eec.18.1797142190409; 
 Sat, 12 Dec 2026 22:09:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6fesm17088374eec.7.2026.12.12.22.09.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 22:09:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH v3 2/2] drm/amdgpu: restore the HD audio function after the S3
 suspend abort reset
Date: Sat, 12 Dec 2026 22:09:44 -0800
Message-ID: <20261213060944.3251741-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060944.3251741-1-rosenp@gmail.com>
References: <20261213060944.3251741-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 13:55:19 +0000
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

On an aborted S3 suspend, soc15_common_resume() resets the ASIC after
the PCI core has restored the config space of the GPU's HD audio
function. The reset clears it again: on a Radeon VII the function comes
back with its command register and BAR0 at zero, every register read
returns all ones and HDMI/DP audio stays dead until a reboot:

  snd_hda_intel 0000:0b:00.1: CORB reset timeout#2, CORBRP = 65535

Save the live config space of the audio function before a full reset
and restore it afterwards. The saved state of the PCI core cannot be
used: when the suspend is aborted before the noirq phase it was never
saved, and may still be the one from enumeration, before the driver
enabled the device. The device link from quirk_gpu_hda() makes the
audio driver resume after ours. Only touch function 1 when it is the
HD audio function of a display function 0.

A runtime-suspended audio function may skip its system resume
(direct-complete), and its runtime PM is enabled again while ours runs.
Keep runtime PM off it across the reset, so that it cannot be resumed
under the reset. If it was runtime suspended, the reset left it in D0
while the PCI core still records D3hot: save its state again after the
restore and request a runtime resume, as pci_pm_complete() does for a
suspended device that the firmware reset, so that its driver sets it
up again and it can suspend for real.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 63 ++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index ddd0e9b424f1..d5688121cdc0 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -24,6 +24,7 @@
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/pm_runtime.h>
 
 #include <drm/amdgpu_drm.h>
 
@@ -1332,16 +1333,78 @@ static bool soc15_reset_needs_post(struct amdgpu_device *adev)
 	}
 }
 
+/*
+ * A full reset also resets the HD audio function of the GPU, after the PCI
+ * core restored its config space for this resume. Save the live state of
+ * the function before the reset, so that it can be put back afterwards.
+ * The device link from quirk_gpu_hda() makes its driver resume after ours,
+ * but a runtime-suspended function may skip its system resume and be
+ * runtime resumed at any time. Keep runtime PM off it across the reset. A
+ * pending resume request is dropped rather than run before the reset, and
+ * soc15_restore_audio_state() requests it again.
+ */
+static struct pci_dev *soc15_save_audio_state(struct amdgpu_device *adev,
+					      bool *suspended)
+{
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *audio;
+
+	if (PCI_FUNC(pdev->devfn) != 0 ||
+	    (pdev->class >> 16) != PCI_BASE_CLASS_DISPLAY)
+		return NULL;
+
+	audio = pci_get_slot(pdev->bus, PCI_DEVFN(PCI_SLOT(pdev->devfn), 1));
+	if (!audio)
+		return NULL;
+
+	if ((audio->class >> 8) != PCI_CLASS_MULTIMEDIA_HD_AUDIO) {
+		pci_dev_put(audio);
+		return NULL;
+	}
+
+	__pm_runtime_disable(&audio->dev, false);
+	*suspended = pm_runtime_status_suspended(&audio->dev);
+	pci_save_state(audio);
+	return audio;
+}
+
+static void soc15_restore_audio_state(struct pci_dev *audio, bool suspended)
+{
+	if (!audio)
+		return;
+
+	pci_restore_state(audio);
+	if (suspended) {
+		/*
+		 * The reset left the function in D0, while the PCI core still
+		 * has the power state it was runtime suspended in. Keep a
+		 * saved state for its runtime resume, and resume it so that
+		 * its driver sets it up again, as pci_pm_complete() does for
+		 * a suspended device that the firmware reset.
+		 */
+		pci_save_state(audio);
+	}
+	pm_runtime_enable(&audio->dev);
+	if (suspended)
+		pm_request_resume(&audio->dev);
+	pci_dev_put(audio);
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	struct pci_dev *audio = NULL;
+	bool audio_suspended = false;
 	bool need_post;
 	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
 		need_post = soc15_reset_needs_post(adev);
+		if (need_post)
+			audio = soc15_save_audio_state(adev, &audio_suspended);
 		r = soc15_asic_reset(adev);
+		soc15_restore_audio_state(audio, audio_suspended);
 		if (r) {
 			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
 		} else if (need_post) {
-- 
2.56.1

