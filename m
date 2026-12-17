Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F476606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 05:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=JZc7ruRK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADE2410E12F;
	Thu, 17 Dec 2026 05:26:17 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 445F910E12F
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 05:26:12 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so156652a12.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 21:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797485172; x=1798089972; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TvkzPrbDZCwpAQibTjUQqfJyqYui5SZZ9eUXEK/1+/4=;
 b=JZc7ruRK4gCyIM92XVgtTGNO1R8RShf/tMbh2Ti+Q9TQuZjiEZy+pxSXmfYNTfIx76
 Fj3p6pZwYMjuVCsteaabO5C7kIVlyzEDBDo8nhrBB2vywsLElC6R+DACbgOm7IN4ZBKe
 3SCw2ubCLNFwHhNmsi3NyEl/yRYj5pOzU2CGqlbtAyrtEiFRoA98/+JNRiCBfmU5C6CS
 0DrgyvBSRO2aXpGcYlwXKMgZbKYaR30hrOVUO8gnkSyshk0IaRGnRCMKnFC2pN8ojJHW
 94lyScH5Vh350Zw9L7gBY/AwFKHlBWeI0kULF27gUC15cvVxrV0tpteziae9sAhXyan7
 XLSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797485172; x=1798089972;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TvkzPrbDZCwpAQibTjUQqfJyqYui5SZZ9eUXEK/1+/4=;
 b=OIq8XYHoF6dsjHrDbCW/7KN0EdAMgYN9S85nmkUTGy1syWZR+ZnabHV995EO8rVHyv
 EvLiUbRTJ12rK2/GfrDb0ZAw6zPYeWKtGv7ltatc6WObCLF8UV1snmZOwAHMfm4hIW+f
 V59JnDRhrmStRFrJRG1M81dI+uhQO1TJfnJSr1W2AVycDXAdNdG6Fc/BGQApyJk5/EVc
 TrIXkFgA9XSsB4+hEl1Miqca1O34NxpwIcjinIKDdy2RAU1wxTcZI5dUfRH5aqDPRBCk
 42xwp8KXDGX2lRnNKDb4NeSIeZreYKK5JAuSrk6mAu5gnL0bV3gPCec9W46fARB2Sovy
 kYpg==
X-Forwarded-Encrypted: i=1;
 AL+hErF/qY9Ns2gq5sCCdKoiUXMWd4D8yU8YQBmSYABMCtUHQ4wbTUURhpAgTBQAmHvAv47WUp59PFCW@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLw8UIBDFXbje/GLgrdBIeNj1ZDVSNwctDj33CE6mLc/tp1kL1
 Iic0I/O6NDiQZM+9gQIxJS7fnR2AcTACMw8o+uGn9VZ+Ovm4ql2fvDJsEPujFHKvqhU=
X-Gm-Gg: AZFdTZdIJb/GLqJj3JXQF8LkE67hTtu2K7D0aE6UH0tZGcTwPuyIsVURVEVYxyi4Tsj
 wKJ08wqMSyLyDIXke/Xiqfx7toMZxBcSl8Xw24k+M6xfNqSRdczrQYsOOSrHv+Th1+uoFV/ZX1z
 9ytmWGeDOQmmpLb9AKjVwxekvi7tE4NRgi+QNsQTUWzFyFLnBO0PXfOuc1kGmC5srIz/HgT1y91
 m63fPfEWs1O+RMdRU68FFt57FYKSzXPrAnDbQI+5upNGWOA98TJPPYW6RTMmy6M1vVobrdkC3PG
 fEBbSGUJwnka64+6U6vZ5rQvg8NanTuR6r16UQzXE//FZX63CGmbCUu1esEgIiPagS5f7sl/Ef1
 uFcinDmXolKhpdEDWx1XPy5P8taggmIjGgyiKIyshrNjvBAaxd/leWZ0EyeHtcesUTTaP21fjzK
 Lz4flQ9k9wHRsigeQWV9+exd/UJ6ZZRkLTchovx4X/Wywy3oaT7oZyQbkQnkGKu9P97VnLyFV8n
 mgLn7jQj42IAv6/z2JmkDhzP9r0mEDtd1uDkiO2o6nRcQysJvCI/VFN8ea+1G1ZXhXyFtPkPdmG
 81h3LmeXoAuxSw1+qKgH6dzwH0/qReygC/4o08cV/W0M5W1DErwG/I0oc1FjD++K9JBl9VG27ry
 cz/uNMAVr1XXYMpf8jwKezXyrNsJ3aKGAkXF7atJYDMWbKP+hL3N1DX5m9DooT/4LO4aWPmVQol
 xk7JiFlAz6eeZbZgA=
X-Received: by 2002:a17:90a:d2c8:b0:3b9:4632:acb4 with SMTP id
 98e67ed59e1d1-3b970174349mr491444a91.27.1797485171497; 
 Wed, 16 Dec 2026 21:26:11 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-4424-8dd8-b447-91c9.sta.dodo.net.au.
 [2403:4800:34cf:9200:4424:8dd8:b447:91c9])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4c75sm16512699a91.9.2026.12.16.21.26.08
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 21:26:11 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>, amd-gfx@lists.freedesktop.org,
 Alex Deucher <alexander.deucher@amd.com>, dri-devel@lists.freedesktop.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
Date: Thu, 17 Dec 2026 16:26:02 +1100
Message-ID: <20261217052602.85177-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <3cd7bef0-4ad2-4283-b4fa-a5277e476511@amd.com>
References: <3cd7bef0-4ad2-4283-b4fa-a5277e476511@amd.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 23:25, Christian König wrote:
> What the driver should do on re-load is to cleanly reset the ASIC before
> doing anything else.
>
> If that doesn't work we can look into it, but not apply a hack like not
> telling the HW to stop processing things.

Hi Christian,

Thanks for the review. Fair enough, please drop this patch.

I went and looked at the reset on re-load. The driver already does one
on my machine, and that is the part that fails. After a warm reboot
nv_need_reset_on_init() returns true, so amdgpu_device_init() calls
amdgpu_asic_reset(), and I get this:

  amdgpu 0000:03:00.0: MODE1 reset
  amdgpu 0000:03:00.0: GPU mode1 reset
  amdgpu 0000:03:00.0: SMU: No response msg_reg: 2 resp_reg: 0
  amdgpu 0000:03:00.0: GPU psp mode1 reset
  amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 30000 exp: 80000000
  amdgpu 0000:03:00.0: [drm] psp is not working correctly before mode1 reset!
  amdgpu 0000:03:00.0: GPU mode1 reset failed
  amdgpu 0000:03:00.0: asic reset on init failed

MODE1 needs either the SMU or the PSP to answer, and neither does once
the previous kernel has sent PrepareMp1ForUnload at shutdown.

So I tried a reset that does not need anything from the GPU: a secondary
bus reset from the bridge above it, done before amdgpu_asic_reset(). If
the GPU no longer says it needs a reset afterwards, I just let it post
like on a cold boot. Otherwise the existing reset runs as before.

That works here. Same machine as before (Raptor Blackbird, POWER9,
OPAL/skiboot, RX 6600 XT, Fedora kernel 7.3.9-300.fc45), driver bound at
shutdown every time:

  amdgpu 0000:03:00.0: resetting the GPU through bridge 0000:02:00.0
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!
  [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1

  - warm reboot, driver loaded from the initramfs as normal:  5 out of 5
  - warm reboot, module loaded by hand after boot:            5 out of 5
  - unbind then bind again, no reboot, HDA bound:             1 out of 1
  - cold boot: no reset happens, nothing changes

The diff is at the bottom, against 7.3.9. It is a prototype to show the
idea, not something I am asking you to merge.

A few things I ran into, which explain why it looks the way it does:

1. I could not use pci_reset_bus(). From probe it returns -EAGAIN,
   because it wants the device lock and probe already has it. And
   pci_reset_function() will not do a bus reset, since the GPU shares
   the bus with its HDMI audio function. So I call
   pci_bridge_secondary_bus_reset() on the upstream bridge directly and
   save/restore the config space of both functions myself.

2. The audio function has to be kept quiet during the reset. My first
   attempt did not do that and failed one time out of two:
   snd_hda_intel runtime-resumed 03:00.1 in the middle of the reset,
   found the device inaccessible, and EEH froze the slot. Holding a
   runtime PM reference and the config access lock fixed it.

3. The bus reset has to go first. I also tried it as a fallback only
   (amdgpu_asic_reset() first, bus reset if that fails). That time
   amdgpu_asic_reset() returned 0, so the fallback never ran, and init
   died a bit later:

     amdgpu 0000:03:00.0: MODE1 reset
     amdgpu 0000:03:00.0: GPU mode1 reset
     amdgpu 0000:03:00.0: GPU psp mode1 reset
     amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff, read: 70000 exp: 80000000
     amdgpu 0000:03:00.0: PSP create ring failed!
     amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22

   After that, a bus reset does not bring the GPU back any more. The
   link stays down ("Data Link Layer Link Active not set in 100 msec")
   and I have to power cycle the machine. So on a GPU in this state the
   MODE1 attempt makes things worse, whether it reports an error or not.

Two questions before I clean this up into a real patch:

- Is it OK for the driver to call pci_bridge_secondary_bus_reset()
  itself, or is there a helper you would rather I use?

- Right now it tries the bus reset whenever a reset on init is needed,
  on any platform. I only have this one machine to test on. Would you
  want it limited, e.g. only when the SMU does not respond, or only
  where the firmware does not reset the slot on reboot?

Thanks,
Trung

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -1177,6 +1177,67 @@
  * GPU helpers function.
  */
 /**
+ * amdgpu_device_bus_reset_on_init - reset the GPU through its upstream bridge
+ *
+ * @adev: amdgpu_device pointer
+ *
+ * A GPU that an earlier driver instance has left initialised has to be reset
+ * before it can be brought up again. The ASIC's own reset methods go through
+ * the SMU or the PSP. After the previous instance has told the SMU that the
+ * driver is unloading (amdgpu_pci_shutdown()), neither responds, and those
+ * resets fail. Platform firmware normally hides this by resetting the slot
+ * on a reboot; firmware that hands the device over untouched does not.
+ *
+ * A secondary bus reset from the bridge above the GPU needs nothing from
+ * the device. The GPU shares its bus with its audio function, so
+ * pci_reset_function() cannot do this.
+ *
+ * Returns 0 on success, negative error code on failure.
+ */
+static int amdgpu_device_bus_reset_on_init(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+	struct pci_dev *bridge = pci_upstream_bridge(pdev);
+	struct pci_dev *dev;
+	int r;
+
+	if (!bridge)
+		return -ENOTTY;
+
+	dev_info(adev->dev, "resetting the GPU through bridge %s\n",
+		 pci_name(bridge));
+
+	/*
+	 * Keep the other functions on the bus (the HDMI audio controller)
+	 * awake and quiet while the bus is in reset: a runtime resume that
+	 * lands in the reset finds the device inaccessible, which EEH on
+	 * powerpc takes for a failed slot.
+	 */
+	list_for_each_entry(dev, &pdev->bus->devices, bus_list) {
+		if (dev != pdev)
+			pm_runtime_get_sync(&dev->dev);
+		pci_cfg_access_lock(dev);
+		pci_save_state(dev);
+	}
+	pci_cfg_access_lock(bridge);
+
+	r = pci_bridge_secondary_bus_reset(bridge);
+
+	pci_cfg_access_unlock(bridge);
+	list_for_each_entry(dev, &pdev->bus->devices, bus_list) {
+		pci_restore_state(dev);
+		pci_cfg_access_unlock(dev);
+		if (dev != pdev)
+			pm_runtime_put(&dev->dev);
+	}
+
+	if (r)
+		dev_err(adev->dev, "bus reset failed (%d)\n", r);
+
+	return r;
+}
+
+/**
  * amdgpu_device_need_post - check if the hw need post or not
  *
  * @adev: amdgpu_device pointer
@@ -4053,6 +4114,15 @@
 			amdgpu_set_init_level(adev,
 					      AMDGPU_INIT_LEVEL_MINIMAL_XGMI);
 		} else {
+			/*
+			 * Try a reset that does not depend on the SMU or the
+			 * PSP first. If the GPU no longer reports itself as
+			 * initialised afterwards, it only needs posting.
+			 */
+			r = amdgpu_device_bus_reset_on_init(adev);
+			if (!r && !amdgpu_asic_need_reset_on_init(adev)) {
+				adev->has_hw_reset = true;
+			} else {
 				tmp = amdgpu_reset_method;
 				/* It should do a default reset when loading or reloading the driver,
 				 * regardless of the module parameter reset_method.
@@ -4060,6 +4130,7 @@
 				amdgpu_reset_method = AMD_RESET_METHOD_NONE;
 				r = amdgpu_asic_reset(adev);
 				amdgpu_reset_method = tmp;
+			}
 		}
 
 		if (r) {
