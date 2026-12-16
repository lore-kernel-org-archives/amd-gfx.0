Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A33B606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 09:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=eiQfjbDM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E97F9112613;
	Wed, 16 Dec 2026 09:26:18 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93EEE112613
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 09:26:12 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-386bd881d39so3655898eec.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 01:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797413172; x=1798017972; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
 b=eiQfjbDMhOb/VLmHMihM8vNZtMlFXcg29dRlvksY5hzvLq68mA/JQaHEVW43S6QY8J
 eOH0qUFNs4usMf+fq3UfWqRkjf4gHBcRRhxciKPnQTKggfuNeQI66eV1+jEmMFE+hhdt
 7JuO5uPoysLODcjFIUnhZoEkcj3rSQ6MRPTOy4Xvj0c7rq42yCxBr+44TPT6T1212tku
 CYBEhh878WMBNghOuWZbjSazgm+p4ZT8W+dCwQmmxp5EXDNbGI2A/mb9ynlLINs+WkRQ
 EP9GgPQx9jVnczu8zjc2Ysa0VPFIc1xyRLMtxY66UXGXj22VKTc41vqcXdQMX8zUwpbM
 knmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797413172; x=1798017972;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/Hcy8oZRTgPiRKI3UXSCJmLYQdIjpYYzp8byuJRR8Kw=;
 b=FzwSBWwWoZAfNH8h9p5TGPH2GClhL/0vm8bNMt0fYplAHHv3CfJXtj1J1g0WZbW/4n
 Xjl/o4UNTklz8cRPArtywkvnVpzZuddoMHNUshkMCWDVJuCs0/CqVsRSS50f/y8GpANW
 nEPAWSVXnIhFBJWN7xQ1Wzh94EmWD0p5l6XoXMDZQeSAB84MrmS1qKYDfTEBWyi9juYa
 gpNMA5UrH7uzQsOHCEAAzhEUcE3rr3PIEBrwXAuf4wXBf7qlXxDWS7MaUtVXmnd6H+Xn
 pZx22uw4FevtV4ArT/prYjuNo5wY+PWPJt6/FltSHZCv87gZNGVyglEYdd2S9+CZEYLR
 zf+A==
X-Gm-Message-State: AB4q+uFUgf6J88iLr6jDWFhloX65NMYZ0OUKFcNZQ441IfLFyXkxU8iC
 YgLGES6xiiz+6lvr82bDRvE7bF0s1z4vXmT53EoL75AByYjBtNZuC4N6FTOlI9mYBzoXyjSah/b
 U8L4tzosgwQ==
X-Gm-Gg: AZFdTZe773QMpzxaIzVe+SKQ6iKy/ZeJH9FlkKbZHanOzK55Q34MWnW6eEF3pZGYJEb
 6WJuAEcu9V5vRQyLhf0MD6dBPx6FPEFp+6HQXcfafRNOrvAXV/CT/gha17Yzpg4j9wskcOBjBxg
 9eZ4IoIUqozM6k5TrU1O8TONw62VphH+OCDDiwqCYfGTcf27E1VmqTw/gcSdso1C/ADjIylKVA+
 YB33KX6ITbF3pEd4DPdJE0ShKNNK4pZUKFhtp/Knb2mmbMe1Ia+reU97YnlUMsz9rWhXR/nwte4
 VmMYsHprIoqaMtHUKVKVgF47joAmHKkimUUpEsQ6L8EgjxiVkgwOFmprLXV7oApx9uTVzVvrl5+
 sX2EO2LQ91KE2Jy+3FZvA2wdtYZOrdsXFKR1q57aC84tK86ADObtMfVgxK52VCKzqjS+FOC5Myh
 sR0ZkuNEe1kFRV2xM1HjwJu8PGW4cmGLE+8KHwfD4K9UcnGBWEHrDB/5tKZAppeloxqivj0cBCl
 cE0QytHQ3qdq8TKHJeKz5ETg1pgKD0yuTw3fVqVvjcbEuBIFZcUJqxfO7YWawwM2J5p7Z9sv4ut
 HCiJ2+JYTSezcmCJZDWFu4G0l0vKKPRaFBlxNwZhNhkIlZuzmDEwwbNgc2vhUSvkuNhaU3IrBUc
 QTSwM8RTjDX1W8yxxkBzwgk3PTmge4h5ftPUk6oWjuXkPfsK2/+gy2B6wlIpjaxBV7WcmVF6nQA
 2uWyj4Vw3wegAKzEM=
X-Received: by 2002:a05:693c:2d8a:b0:387:4cfc:7ea0 with SMTP id
 5a478bee46e88-38a57464adbmr2049285eec.2.1797413169764; 
 Wed, 16 Dec 2026 01:26:09 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-90fa-ce94-a96a-7eec.sta.dodo.net.au.
 [2403:4800:34cf:9200:90fa:ce94:a96a:7eec])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm10497759eec.28.2026.12.16.01.26.06
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 01:26:09 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
Date: Wed, 16 Dec 2026 20:26:00 +1100
Message-ID: <20261216092600.76067-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215233933.51378-1-8@tle.id.au>
References: <20261215233933.51378-1-8@tle.id.au>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A new data point, which qualifies one statement in the commit message:

> Resetting the slot afterwards is not an alternative. With the GPU in the
> failed state, an EEH recovery of its slot completes, but the reset on
> init then fails with the SMU not responding at all.

That holds for a reset done after the failed probe. A reset done before
the next kernel's driver touches the GPU does recover it.

Tested on the same machine and card, stock 7.3.8, bare metal:

 - Normal reboot with amdgpu bound, so PrepareMp1ForUnload is sent.
 - Next boot with rd.driver.blacklist=amdgpu modprobe.blacklist=amdgpu.
   The GPU still has the previous kernel's state (command register 0544,
   BAR 0 at 8GB), so nothing has reset it.
 - Reset the bus below the card's downstream port:
     echo 1 > /sys/bus/pci/devices/0000:02:00.0/reset_subordinate
 - modprobe amdgpu:

  amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
  amdgpu 0000:03:00.0: GPU posting now...
  amdgpu 0000:03:00.0: SMU is initialized successfully!
  [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1

(0544 here is only the PCI core restoring the saved config space after
the reset.) The driver posts the card and does not attempt a MODE1
reset. The same sequence without the bus reset gives the failure in the
commit message: I reproduced that again earlier the same evening.

So the difference from my earlier EEH test is the order: there the driver
had already tried MODE1 and PSP resets on the unloaded SMU before the
slot was reset.

I first noticed this with the card passed through to a KVM guest with
vfio-pci, where a guest reboot works because VFIO resets the bus between
the two kernels.

This suggests a second way to fix it: have the platform reset the GPU
before the next kernel probes it, at shutdown or early in boot on
PowerNV, and leave amdgpu_pci_shutdown() alone. I have only done the
reset by hand, as above.

I can pursue either. Skipping the unload is small and contained in the
driver. A platform reset would not depend on the SMU version, and would
cover kexec too. I would be grateful for a steer on which you prefer
before I send a v3. If it is this patch, v3 will leave the unload in
place for only MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2 and 14.0.3, as the
Sashiko review of v2 asked.
