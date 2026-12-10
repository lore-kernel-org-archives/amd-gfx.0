Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F77606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTxxfqh1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 605B1112B1D;
	Thu, 10 Dec 2026 13:59:58 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C31210ED36
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 04:27:18 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-3282db206d3so547145eec.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 20:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796876837; x=1797481637; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CAcUzYvOuqkQC1cyrvVP43pW7hxIzAqK4ZHceutO8fM=;
 b=tTxxfqh160ecMiQmkAzR/CUU2dDls/CoQEwYyFRefu7RNEaTSKhCjrJKcWvFTUd/8W
 LsVqvbPWxk55ue+nPpQVaaM9+ANBM9mylwW3zLYVg/06PwHqBpdfFdzeelqi7vBjvStZ
 g/aDwtqR634zPndhMBaliGeLe3+5SWfuQGlNHQHNYUNF1+pXCLx/Seo8TmDKpc4gQ5Pj
 d18Fr3bmI7up9W6CJ68LgG5RCuBhnpIVruhNSgICDEK/JiUoRohLPq3sFeldqo6Yv7lF
 8t7N7ikOho1zJqR3bbkR1UmMLKDyD2pACBb1wFTrXFhzJY2d0sPMHiuDuyOIn/GYSyIy
 Pbzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796876837; x=1797481637;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CAcUzYvOuqkQC1cyrvVP43pW7hxIzAqK4ZHceutO8fM=;
 b=k2Zg9FxjEJQf/kjavaMDFY6WFUtZDhR3NZpM35g5aDAta/SiuGh88elcwGRpqfH6BQ
 mxobbnc5ORe/rk83Ws9vN5dcbr1VQxLJmUqMVhDIp0veWp7wHW+HoBFk3Rrv30uAVheK
 iOabQcwYv4e/4HzTpPtH4kPQDMQ0i+htKNF9d58/L/gJdNj/I+8C5U+MNjNZvEQIERPP
 8H+9PTFdwWOWbEOJedwQ7YuJF7QPPYcs2IgzJVg2HjtdzvamSfniEaPaP5DxzzsCVkci
 gOUEF/GtkTKEMnhe28MjvXkMZfs994BOOHhcdeR6G8d808BA2HllbxqfLc2yCxEk5BCi
 g0sA==
X-Gm-Message-State: AB4q+uFZmpeZuEUn71TQtySHdKZfYLkiLp6DWGNjfAQgYROwBwdqq1he
 UUcy/l65UaaAO+SJUp/wP8zZigQw8qqI89llEM1hjQxXAVpYlyLGjPif
X-Gm-Gg: AZFdTZfjd+xoSGx/NQ6h3js2GHwmLn8lgYugt0coGB+DhMRvsDFiybGFTOxtk4e4TGG
 /rj9f7tF93YUj2cNWwyCtOn1TzzifpqTVvRpyWUlcOns/IsSxLp7jMe12CO5ZHZZN58M2Buz4wZ
 amYJhWoCSQAVsk4Bm7yegOeuU5yU3xwEQTicZAEATKRIKmHvjCl+ePgK46HyTTlhiSIgzD1ziCH
 gb12KfLZjjYlNNS3gjF38kSkalHf3CC5ytoA8ie458Az829TwurgIcR6r3786OFpNSKxK/NDXJJ
 rqCIF6PF+CH3SSY82fhKDwD22EP7HIwzMZBBX9vQR42AhoVpkfE980ekX7h8CurZkgS0mBIILWz
 GPCuykgK5HioOmHyKOi4R5NFuAsMx9i0MFlZ6z0WnEFyQtb9vP8zWqNDi6gi489snw074YV84oU
 YR4aryCZVVqHooq8Go834HbotdoEnXe7qqfK/w9jsykAVBq/CdPnGmJzXONG3BMUyMXc5oMc2tQ
 asugNX9OsBHX/KzXqUh5xHGdMc97krEXgmLzrMkcfxMD0NP0kcwKANIAy3zsW+LDAqhTG6z1mkS
 eXz65wJKBRUqIg8zpKzCUASsOD7RL9waOFJ9DZLLpkzYSySWsqHXHO/QbJLHG43kczjDdrcDjEB
 pdokJirjkgr0mpd5qwcOGD3vf5vazolgQ6AolEEIhuOaIEu+ZN87GE9qduxZnn3L/URweV95A3O
 Tyz2I=
X-Received: by 2002:a05:693c:415a:20b0:386:a0cc:b97d with SMTP id
 5a478bee46e88-389bc2085famr5009049eec.4.1796876837207; 
 Wed, 09 Dec 2026 20:27:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389be5382fcsm13015162eec.0.2026.12.09.20.27.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 20:27:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/amdgpu: restore the HD audio function after the S3
 suspend abort reset
Date: Wed,  9 Dec 2026 20:27:09 -0800
Message-ID: <20261210042709.270006-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210042709.270006-1-rosenp@gmail.com>
References: <20261210042709.270006-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:59:41 +0000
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
HD audio function of a display function 0, and leave it alone when it
is runtime suspended: then it may skip its system resume, and its
runtime resume restores its own state.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index f1916a15a3c9..0cdfa1846e6f 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -24,6 +24,7 @@
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/pm_runtime.h>
 
 #include <drm/amdgpu_drm.h>
 
@@ -1332,16 +1333,61 @@ static bool soc15_reset_needs_post(struct amdgpu_device *adev)
 	}
 }
 
+/*
+ * A full reset also resets the HD audio function of the GPU, after the PCI
+ * core restored its config space for this resume. Save the live state of
+ * the function before the reset, so that it can be put back afterwards.
+ * The device link from quirk_gpu_hda() makes its driver resume after ours.
+ * A runtime-suspended function is left alone: it may skip its system
+ * resume, and its runtime resume restores the state saved when it
+ * suspended.
+ */
+static struct pci_dev *soc15_save_audio_state(struct amdgpu_device *adev)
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
+	if ((audio->class >> 8) != PCI_CLASS_MULTIMEDIA_HD_AUDIO ||
+	    pm_runtime_status_suspended(&audio->dev)) {
+		pci_dev_put(audio);
+		return NULL;
+	}
+
+	pci_save_state(audio);
+	return audio;
+}
+
+static void soc15_restore_audio_state(struct pci_dev *audio)
+{
+	if (!audio)
+		return;
+
+	pci_restore_state(audio);
+	pci_dev_put(audio);
+}
+
 static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 {
 	struct amdgpu_device *adev = ip_block->adev;
+	struct pci_dev *audio = NULL;
 	bool need_post;
 	int r;
 
 	if (soc15_need_reset_on_resume(adev)) {
 		dev_info(adev->dev, "S3 suspend abort case, let's reset ASIC.\n");
 		need_post = soc15_reset_needs_post(adev);
+		if (need_post)
+			audio = soc15_save_audio_state(adev);
 		r = soc15_asic_reset(adev);
+		soc15_restore_audio_state(audio);
 		if (r) {
 			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
 		} else if (need_post) {
-- 
2.56.1

