Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E1E606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 22:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=NffRuYh6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB46210EDE1;
	Tue, 15 Dec 2026 22:13:16 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33CFA112358
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 22:13:10 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b5e015ce05so804361a91.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797372790; x=1797977590; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
 b=NffRuYh6xMX2BCy1Lh6UXtr0+MTauZ1HYCCuM2CmEgjo2Ec0YREMWeNQrQ5PzlmZ4d
 yhGmtgTAXVFSmDLC6AsHZcG9XMwZTiRqc64+3GEWMjfa3Hp2H2kmZMV9vkAJvnAHBJFB
 6CiLjmrw1N66xaxZa79h46Ikb6l25/hPdLMdf2bkdHzaDrEuxIcg6q4cm1Sb9hX7hnqA
 rT6Ko5zbDOxYd8vNJm7BsibopoSlM9Vj/WG3Dy8LSDy3XoOQ8fYwLZvGnS7ua9JtFhxl
 mcszKS5+fAk2Cf8Bi38IPPxT1hRJ+zjtixlDTlPFXXdYg1HwX642cVtRAvYVCDDzGWoi
 Jf7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372790; x=1797977590;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5KBESQZbE5lOxbPxJVzYK5OKGEaS4+Srnnl6BUMeRHI=;
 b=xtlGgp0ExsjczzMANNeRZHWXr4V2Mh6vfTPYf4aWiKgDKd0x7mTiSQuF55KGmr4QgQ
 XCtDn/+BERuCU0AEIST5tc6ZiMaaSAN+KDZ1x7c30mlaLAaWVyEJjkbwYF9EP+oBqYJZ
 eXOCs8ddZYuOVy1WO4srstGpB6tdFq/NCDCGdwdqfNUfoD1fPWQotk9BbnMbLY3JxOcb
 ntnrQ45X1qOjGvbRJxJQLMNRyF2xLUEKC52EOLFkHPxF04yvL2EKsW7lTdbaD+f/0oXc
 PbG4LwKBGnj+VQnunqZxuLVXtykpfXu/wegvEayLk0XxIpq7UB689TjqPKPjHpaUmu7y
 gXhw==
X-Gm-Message-State: AB4q+uEPbIaQqL7xrkzRdOizCSh3Q13WVTnv9IjqIIrutf7A2gKHMmGX
 GZyvdL6gKT3fIuJkNcqg7PtOJK8ncB4vVdMeAAUGjxKDbNsSinbx2NLdhXB2QFWIzDEuScy4X9d
 iTV0wE7MRnw==
X-Gm-Gg: AZFdTZeDwB2XZrnEYQQPTJJii8YylubaOxQ/CWYX1RVQEKaQfevD9CC+VHZjsGg/Zy5
 J7I/q/I9005QrLHb5XnXHcMvxB2fmE33WmR+kSJh8pMrTxio1jJTM8PgHO72LouQ2PJZIJqayH6
 mQXchI38gt0O9/JW9CA7JF1Od/YkT4uMO3G/lbj15one6wnMfd/frJchOc/zchB/NQKsc2fYzBs
 SkDZ14iJ55zQvRagtR8t8SvTW5miuKSwKbupAQ+sY7Se4UUblijTJzYiYVBcIuKyYtUTEhjXa4O
 suazrINUPsfpeQ0emolstmDNfZ9LllcS/vpZhrrwhACNLCmT8U2cC8jC4NOftBKZg7udHcWuOWa
 /Bo5kAPVGMqnyav1MdPrbJ2k3nK+59gmpIfQX0N3WWEQZXDOEVZKAigTegPF/y6YA6l/ndorhZN
 6P7FucCqe/LMKFQl5NP1Wd1RszEaekNjA39vlr6VAWiK8HI+/wkO/5i1Gei8MlKWAFB7ShnyOKB
 j5C5Rc+Ilupgdr2wup3skKlYoEv0nG8dsIuVA27UfaCoowfDsKzw5rRfIloDh845B6a0OJAIPPZ
 Upn0QXJe92C6bZ72iZ340bUUQt1XinNykFOtEG/5TBnnp1v5B0/jVIfWGHJK4ZBmYMCjm9KlCaX
 D9KA2nGUgcXa4MwwuD/pvhW0pmxK+69iIBUjzcAdcftPHDBylyWW8eDVIXRy8hXS5nfFnBpbZ81
 wqsym4DymzjScNwbpO
X-Received: by 2002:a17:90b:1d51:b0:3b4:d22:8600 with SMTP id
 98e67ed59e1d1-3b94c902f00mr37680a91.18.1797372789568; 
 Tue, 15 Dec 2026 14:13:09 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au.
 [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b94aefd74asm276465a91.4.2026.12.15.14.13.06
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 14:13:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
Date: Wed, 16 Dec 2026 09:13:00 +1100
Message-ID: <20261215221300.49296-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

Background, for those who have not met these machines: OpenPOWER systems
(IBM POWER8 and POWER9 servers, and the Raptor Talos II and Blackbird
desktop boards) run Linux on bare metal as the "powernv" platform. Their
firmware is OPAL, not a BIOS or UEFI. Two things about it matter here:

 - It does not run a video option ROM. The GPU is posted by amdgpu.
 - When the machine is restarted, a card in a PCIe slot is neither power
   cycled nor reset. It reaches the next kernel in the state the previous
   one left it in.

The result is that on these machines a Radeon card works after a cold
boot, but gives no picture after any restart ("reboot"), until power has
been removed. The machine itself boots normally. amdgpu fails to probe:
on a Navi 23 (RX 6600 XT), the MODE1 reset it does on init is refused by
the SMU.

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: SMU: valid command, bad prerequisites msg_reg: 2 resp_reg: fd
  amdgpu 0000:03:00.0: GPU psp mode1 reset
  amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 70000 exp: 80000000
  amdgpu 0000:03:00.0: PSP firmware loading failed
  amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22
  amdgpu 0000:03:00.0: Fatal error during GPU init

The first line shows that the card was not reset: its PCI command
register still has bus mastering enabled (0544). After a cold boot it
reads 0140.

The cause is in the shutdown path. amdgpu_pci_shutdown() sets mp1_state
to PP_MP1_STATE_UNLOAD, so the SMU is sent PrepareMp1ForUnload on every
shutdown and restart. That leaves the SMU waiting for the platform to
reset the GPU. PC firmware does that on a restart, so the next kernel
finds a fresh card. OPAL does not, so the next kernel finds the SMU still
unloaded, and the SMU refuses the reset.

If the driver is unbound before the restart instead, which does not send
PrepareMp1ForUnload, the same reset on the next boot succeeds:

  amdgpu 0000:03:00.0: enabling device (0140 -> 0142)
  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: GPU smu mode1 reset
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!

The unload is already skipped for a GPU that is passed through to a
virtual machine, where restarting the guest does not reset the GPU
either. A restart under OPAL is the same situation on bare metal, so skip
the unload there as well.

Resetting the slot afterwards is not an alternative. With the GPU in the
failed state, an EEH recovery of its slot completes, but the reset on
init then fails with the SMU not responding at all.

Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 XT,
on 7.3.8: with this change, the GPU probes after a plain reboot, with the
command register still reading 0544.

Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
Signed-off-by: Trung Lê <8@tle.id.au>
---
Notes for reviewers (not for the commit message):

 - kexec looks like the same situation on any platform: the next kernel
   takes over without a platform reset. I have not tested it, so this patch
   leaves it alone. If it is wanted, the helper could also return
   kexec_in_progress.

 - I have only tested a card with SMU v11. I would appreciate advice on
   whether skipping the unload is right for other generations, and whether
   a firmware property would be a better test than FW_FEATURE_OPAL.

 - On warm boots there is also a delay of about 40 seconds between "register
   mmio size" and "detected ip block". It is not affected by this patch.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471..c20b094 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -40,6 +40,10 @@
 #include <linux/suspend.h>
 #include <linux/vga_switcheroo.h>
 
+#ifdef CONFIG_PPC_POWERNV
+#include <asm/firmware.h>
+#endif
+
 #include "amdgpu.h"
 #include "amdgpu_amdkfd.h"
 #include "amdgpu_dma_buf.h"
@@ -2603,6 +2607,21 @@ amdgpu_pci_remove(struct pci_dev *pdev)
 	pci_wait_for_pending_transaction(pdev);
 }
 
+/*
+ * PrepareMp1ForUnload leaves the SMU waiting for the platform to reset the
+ * GPU. Where the firmware does not reset PCI devices when the machine is
+ * restarted, the SMU is still in that state when the next kernel probes the
+ * GPU, and it refuses the reset that the driver then needs.
+ */
+static bool amdgpu_no_platform_reset_on_restart(void)
+{
+#ifdef CONFIG_PPC_POWERNV
+	return firmware_has_feature(FW_FEATURE_OPAL);
+#else
+	return false;
+#endif
+}
+
 static void
 amdgpu_pci_shutdown(struct pci_dev *pdev)
 {
@@ -2621,7 +2640,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
 	 * unfortunately we can't detect certain
 	 * hypervisors so just do this all the time.
 	 */
-	if (!amdgpu_passthrough(adev))
+	if (!amdgpu_passthrough(adev) && !amdgpu_no_platform_reset_on_restart())
 		adev->mp1_state = PP_MP1_STATE_UNLOAD;
 	amdgpu_device_prepare(dev);
 	amdgpu_device_suspend(dev, true);
