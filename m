Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEADA606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mT3az+PM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44CD010EC61;
	Sat,  2 Jan 2027 10:51:48 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1040610E08B
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 03:48:59 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so5144598b3a.0
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 19:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798688938; x=1799293738; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uSqOupwTzElZ3U1ICqC+2gk33aZKWm6brMrU2A6T9OU=;
 b=mT3az+PMokL5OrYiS+Celn8HcZvKNwjBWeRo4csP1RUMfkK2I3IHwP3I+RahMrdgRh
 YQiA5n2sPHJ75llh4MidcIfJFnxWqJsTL99qZjnD8aeHogh997kVmZpp9HRSMrE/gYLH
 A6v+8DdeQJTcF2TmF8FciSbJPQ/tVM9CMbYV1zuxpN2fHvvp1LIdqd2A/ElX+XJudtPe
 VR5nwqG5uPjBU4A8DUoBWSUYw5qxiAKFnd+4E6DkqeGnswiiN4h4YPuaQnSbYGkzbj/u
 Bpy262kECRrXll6ItacyUP1mtQJhPtahRLR+hnQxnHK3TYyqdrfAE24TlVRuqMr+1RIY
 kLTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798688938; x=1799293738;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uSqOupwTzElZ3U1ICqC+2gk33aZKWm6brMrU2A6T9OU=;
 b=BDp+EEQEGnlxsjT9F6HZugfcx0oFQueHs/n3rXO7SaO2t/FAEQdSnQxyakUU+j2IvO
 2ha6A6WzgKccEeyTknFYeaUSOD2Qqf1oT8ORTAPxv3/PAWMeQZWjr0qru/Yagac1aViQ
 D/gU0vdgJ3paH6VZweYrNXOkZ+J6hrTqM6sarrbSCYXQ8iMNHENQJ8STYHlC3b1kex/q
 ttwSi9Y9ZFQfUZ3nUdSx15iwYhPtGFLd1DTQqzswZMMjOKJOFN7ho2uFBaK2Uzcb0ph8
 UuMOYmU08nfZ8p9SojlZ/dcpRyb5FAxScTQH1Hw2lc8HeOUEkCB37QOtbkjwpjKCD/fu
 /dlA==
X-Forwarded-Encrypted: i=1;
 AL+hErH1Skqdmd0EbdH8gqDkkmLBP6o0JLT4fy+wu1/4XFiFyv6h6+3EQCCai8d6yOmhGwnEjeDXAGNl@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH29K8iDipWErxsqCzChhxQTwyoOAJSKdXlBig2AdyZper7+cHG
 HkFFddvDvjsEx53ldLQvngGphtIlKZ/DYQL49SNT2VAibYXQ/cY89Vc6
X-Gm-Gg: AZFdTZccKdSxJjjmJFrgMBMogsx1mT11vzfP1/QEJ7Zmol3gd5ZMMmjbKjuf6mFjvog
 C12sG1m/rvLiE5tOcS2Xij7dbk0SOh85McKGpwvz6lh+t5++7uJzP+jf1GmlVkNvjjl3/dmuBBj
 VFtYxwlNYHZvyvN/5KcXNY/hmXp4mTigBnSxmEk52K2fPw/JvEs7gN1pCDuRuaQVJjosHb2NoMl
 J4rUB0o/HCOBAXatnwUrDITftSAbOUR8Uga40E3LEvSjvLwelQkAYtyRbzHbspmUk+dAXns3ugP
 yIDQDfgY9ke8Bs8DDOJr8AUlEneLGbQjRog+Wc0pMA2W/cNxkvXX5IxRDHOmHjvQNZ7rAQfUo9C
 BFtcKJcdXGebfmplQgWk77pXIk/3uqn3G3v1IDOqpe7iEeWhrpP+eycq2MGKA3NZs4gLaU7LPuE
 fz6WQJym1MjRpiVw+e5ViHD6zZtOSA6y1K8kw6nwnGr/8695IiKFhIq8S0BwoyVhqfGCI4QGTc4
 7lP6/RMDsXUE232wLANhsqgMYDTTL2bjjrR26Jf5YSXeZ3RQluW8seVtfmmgVDWVWKulQr3jPy1
 MN2//t2IanFiLE60zg+6du24keZDtHHcF4heT8RE81xiExUSwOj0mn6uPlMMnCOD6dYozDbGtaD
 hxE9yS+SLIwfOYT0Tct6+P6uNoxaMbeGW63N6LKyLIiTNl+z8QWG60yhi
X-Received: by 2002:a05:6a00:3d44:b0:89a:8a44:5db5 with SMTP id
 d2e1a72fcca58-8f274e35a7emr22544570b3a.44.1798688938393; 
 Wed, 30 Dec 2026 19:48:58 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628e3edsm26319209b3a.45.2026.12.30.19.48.55
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 19:48:57 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
 Rob Herring <robh@kernel.org>,
 =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kw@linux.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Anthony Pighin <anthony.pighin@nokia.com>,
 Jesse Barnes <jbarnes@virtuousgeek.org>, Yinghai Lu <yinghai@kernel.org>,
 Alex Chiang <achiang@hp.com>, linux-kernel@vger.kernel.org,
 Yifan Feng <yifan.feng@bytedance.com>
Subject: Re: [PATCH v3 16/16] PCI: Release only PCI resources when releasing a
 resource tree
Date: Wed, 30 Dec 2026 19:48:53 -0800
Message-Id: <20261231034853.69106-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <622e02fa-6cea-e0b7-282e-f1e922e4f0d1@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
 <20261228024453.89861-1-evanfengff@gmail.com>
 <622e02fa-6cea-e0b7-282e-f1e922e4f0d1@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:36 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026, Ilpo Järvinen wrote:

> I'm not sure, but maybe the pending parts of the PCI resource placement
> generalization series would address it. It usually does for the cases
> where something was first assigned and fails later (but it's not clear
> if it helps when HP actually ends up consuming some space for real).

I tested them. Patches 09-14 of v5 ("PCI: Place resources to either
edge of the window" to "PCI: Add debug printing to window sizing") are
the ones not in pci/next (82b2a2eebcde) yet. They apply cleanly there,
and also on top of the merge with v3 of this series that I tested
before.

The case is still there with both kernels. The hot-add that does not
fit releases the window of 02:01.0 and the two assigned BARs under it,
and none of the three is assigned again.

The other two cases are as before. With the e1000e and its driver in
place of the second edu device, 09-14 alone still release the BARs of
the e1000e, and with this series on top they stay. In the topology
where the window can grow, all three BARs are assigned.

> If not, I can take a look if you have more complete information about the
> setup and/or logs.

Thanks. It needs only QEMU (7.2 here, x86-64 with KVM), a kernel with
CONFIG_HOTPLUG_PCI_SHPC=y (and CONFIG_DYNAMIC_DEBUG=y for the debug
lines) and any initramfs with a shell as /init:

  qemu-system-x86_64 -M q35 -m 2G -smp 2 -accel kvm -cpu host \
    -global ICH9-LPC.acpi-pci-hotplug-with-bridge-support=off \
    -device pcie-root-port,id=rp1,chassis=1,slot=1,hotplug=off,mem-reserve=0,io-reserve=0,pref64-reserve=0 \
    -device pcie-pci-bridge,id=pb1,bus=rp1 \
    -device pci-bridge,id=c,bus=pb1,chassis_nr=2,shpc=on,addr=1,mem-reserve=0,io-reserve=0,pref64-reserve=0 \
    -device edu,id=edu1,bus=c,addr=1 \
    -kernel bzImage -initrd initrd.gz \
    -append 'console=ttyS0 rdinit=/init panic=-1 pci=hpmmiosize=0,hpmmioprefsize=0,hpiosize=0 dyndbg="file drivers/pci/setup-bus.c +p; file drivers/pci/setup-res.c +p"' \
    -display none -serial file:guest.log -monitor stdio -no-reboot -nic none -vga none

Then in the monitor, the second command after 03:02.0 (edu2) has been
configured (that takes about 6 s with SHPC):

  device_add edu,id=edu2,bus=c,addr=2
  device_add edu,id=edu3,bus=c,addr=3

Before the second device_add:

  00:01.0 (root port)   window [mem 0xfe200000-0xfe7fffff]
  01:00.0 (PCIe-to-PCI) window [mem 0xfe200000-0xfe5fffff]
                        BAR 0  [mem 0xfe600000-0xfe6000ff]
  02:01.0 (SHPC bridge) window [mem 0xfe200000-0xfe3fffff]
                        BAR 0  [mem 0xfe400000-0xfe4000ff]
  03:01.0 (edu)         BAR 0  [mem 0xfe200000-0xfe2fffff]
  03:02.0 (edu)         BAR 0  [mem 0xfe300000-0xfe3fffff]

After it, 02:01.0 has no memory window (the prefetchable one stays)
and BAR 0 of 03:01.0, 03:02.0 and 03:03.0 is unassigned. The window is
sized for three BARs (3 MiB), neither free range under 01:00.0 has
room for that, and the 2 MiB window with the two BARs is not put back.

The kernel log of the second device_add, complete, from pci/next with
09-14 and v3 of this series (timestamps removed):

  shpchp 0000:02:01.0: Latch close on Slot(3-1)
  shpchp 0000:02:01.0: Button pressed on Slot(3-1)
  shpchp 0000:02:01.0: Card present on Slot(3-1)
  shpchp 0000:02:01.0: PCI slot #3-1 - powering on due to button press
  pci 0000:03:03.0: [1234:11e8] type 00 class 0x00ff00 conventional PCI endpoint
  pci 0000:03:03.0: BAR 0 [mem 0x00000000-0x000fffff]
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem 0x00000000-0x000fffff]: resource restored
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resetting resource
  shpchp 0000:02:01.0: PCI bridge to [bus 03]
  shpchp 0000:02:01.0:   bridge window [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0:   bridge window [mem 0xfea00000-0xfebfffff 64bit pref]
  PCI: No. 2 try to assign unassigned res
  pci 0000:03:01.0: BAR 0 [mem 0xfe200000-0xfe2fffff]: released
  pci 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: released
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resource restored
  shpchp 0000:02:01.0: bridge window [mem 0x00100000-0x003fffff]: non-aligning 0/3 gap 0 partials 0
  shpchp 0000:02:01.0: bridge window [mem 0x00100000-0x003fffff]: non-aligning 0/3 gap 0 partials 0
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 0 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 1 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 2 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 3 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 0 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 1 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 2 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 3 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: failed to assign
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: resource restored
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 0 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 1 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 2 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 3 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 0 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 1 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 2 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 3 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: failed to assign
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: resource restored
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: resource restored
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resource restored
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: resetting resource
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: resetting resource
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resetting resource
  shpchp 0000:02:01.0: PCI bridge to [bus 03]
  shpchp 0000:02:01.0:   bridge window [mem 0xfea00000-0xfebfffff 64bit pref]

With 09-14 alone the log differs in five lines (the three release
lines and two "resource restored" lines) and the end state is the
same. A build of 09-14 plus this series with KASAN and lockdep
reported nothing in any of the cases. I can send the full boot logs
or run other patches on this setup.

The test scripts were written with the help of an AI coding assistant.

Thanks,
Yifan
