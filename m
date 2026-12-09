Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FE7606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGb7Q67/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3C6C1122BB;
	Wed,  9 Dec 2026 13:56:38 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F13410E670
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 04:02:29 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso1181352a91.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 08 Dec 2026 20:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796788949; x=1797393749; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+IIdASkiAYdeOmzZ3CRk5+RioheqykDwbtsBg8fnJkk=;
 b=JGb7Q67/XF8IvZbH1iA9YsfCFhOpDgc7EztNf35W0yIq0+2Wopm7LEPTAbE8BEsPvP
 n6kHz1FvtbyW3/a2ap7qPZTYHXoporcdLO1wOt9Frqb7S1tj9uKS6ENHBXcoOZxNCJaC
 EtEXu5Nmas9fsa6JkVCIc/TNBpjGTv7SfuCEWupTkhDv3LZEaphcjVg9Lnqg+jNNeG8+
 +CnbJWhHXPJG60rYgcfE7xUDlL4d22pN6KpMX0QqPerecBdsM4+43HOnZniiHvesMax3
 PpJ/dZ0AGQVRL8lVq8V1XcJtqLtRHowMRm4nC8DCH91IPXCrvS1b+eadT0pcT+aaGzZH
 TW2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796788949; x=1797393749;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+IIdASkiAYdeOmzZ3CRk5+RioheqykDwbtsBg8fnJkk=;
 b=LemtT0WlO5+yTYawntaYAS4FrXYvdZR0L9dTdU6lXQF87bpWua4a+0+JKVzKP3j+tN
 BmbZWTsI1PkY5OSRPkQdG8A0MF5DA5lweUhiCNVgNKqJXAlCBMQFkmCjlkBdmHOkM3mC
 MMvz2Lzi+svKDAatGjFq6kPFOo1WwhLeYEp6kMjIcSbwtUjEWMVx8/4DD4MNFo1uXEN3
 0hAVRSAv7PwWPrCx9QvXP31dh4zCdOrrKN6XRhYhqCVYZ4uD1ldKI3+FWyvbU1AGks0P
 vQjG23IXPZFv/X9oAivsPtypnluMA5EDfHCzGlCfuEBKN+E3x9Ckoa1t0gFQfjvU5LTf
 G3HA==
X-Gm-Message-State: AB4q+uEpXYZoiKCdD8NnTZ7Ee8i7REMYYiRI0B8iJSxYmFeLv8KOgvrT
 BarMPkF5l4MpqBix7OhHDHxcwKrNtsnU3tGkbkeubZnActQnyPJ74TNM
X-Gm-Gg: AZFdTZcnsYKpl0tA4Jjk47tOeeiSJnUWW6NZbV7eeUEzyu6IccMEC/W0wDbjn6pT4Ij
 WydN1xprZR2B1yiZ7ULaC/ppaFvtywr+gx0TQTitTVzGFP4Ip8S5hmgRWI+LbaXqvCyKlz4kfUS
 6wTQPrFszI6fDYSN3R6h7x1rrPIvaOMM9cGWTD/rV0701Q9gYU8vJRlfXt2PHZkJK314wpOLcQx
 D4m3oXhry6RxU1vforqkXF8jWj+54SGIaBv496EIOBFkLCngDrjHlrlGUjpxDacCxBTIYZLMs2j
 WY8UCBMBVV+d9i/y3/yLwPNJCs3/7gfxhSfxgG2xxdn+TeW2IaBYvmoFCSRS27EjsSb6HN94gZG
 uKGfIqsvzuRFRH0YMsRaYj9Ur1xHZseMjw3L7u0ZPQPLHbGEQtdpC3+vrSyFm1ZdetFA0Kzavhs
 nZgrqqKPpYtAPUy2dq+g+anEjP7Ih26nwze/Dtjm3wmAdSAuFM8+E9J2QZWZMp9hcCDV2Voj9p3
 giuiVMOnr4AGCZzrpWc5GI6EnKEwyn2Jy5Zj2LmZEBmwXHATLM4x+VDuc7YZ7sbQhhhxuVPJCkF
 k6JpstgcIXPPCCC+PnaWakUVa5dha5zHKOEMOWvoQcT6ULaS/OHEMiGogF8AANPVPZv36/lkQ6t
 2oTyjvsbQWy/9tmTOcWrpmiRjmIIBbhrBf5L9UQwyKW7VqYWzNkXgWcEk4JabY6OKfO341yl2TJ
 9GOw==
X-Received: by 2002:a17:90b:5863:b0:3b1:bd6d:fcc2 with SMTP id
 98e67ed59e1d1-3b86f3a7f0fmr1182013a91.40.1796788948623; 
 Tue, 08 Dec 2026 20:02:28 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884cd9fedsm78063a91.16.2026.12.08.20.02.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 20:02:28 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH 2/2] drm/amdgpu: restore the HD audio function after the S3
 suspend abort reset
Date: Tue,  8 Dec 2026 20:01:58 -0800
Message-ID: <20261209040158.12894-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209040158.12894-1-rosenp@gmail.com>
References: <20261209040158.12894-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 13:56:33 +0000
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

The device link from the audio function to the GPU makes its driver
resume after ours, so restore its saved state after the reset.

Fixes: 38e8ca3e4b6d ("amdgpu/soc15: enable asic reset for dGPU in case of suspend abort")
Cc: stable@vger.kernel.org # 6.15+
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/soc15.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/soc15.c b/drivers/gpu/drm/amd/amdgpu/soc15.c
index 297cda6fc998..c64570a29b11 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc15.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc15.c
@@ -1313,6 +1313,25 @@ static int soc15_common_suspend(struct amdgpu_ip_block *ip_block)
 	return soc15_common_hw_fini(ip_block);
 }
 
+/*
+ * The ASIC reset also resets the HD audio function, after the PCI core
+ * restored its config space for this resume. Its driver resumes after
+ * ours because of the device link to the GPU, so put the state back
+ * before it does.
+ */
+static void soc15_restore_audio_state(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *audio;
+
+	audio = pci_get_slot(pdev->bus, PCI_DEVFN(PCI_SLOT(pdev->devfn), 1));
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
@@ -1324,6 +1343,7 @@ static int soc15_common_resume(struct amdgpu_ip_block *ip_block)
 		if (r) {
 			dev_err(adev->dev, "ASIC reset failed (%d)\n", r);
 		} else {
+			soc15_restore_audio_state(adev);
 			/*
 			 * amdgpu_device_resume() decided whether to post the
 			 * card before this reset, and the card had kept power,
-- 
2.56.1

