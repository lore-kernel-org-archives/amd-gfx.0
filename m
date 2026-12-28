Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78638606A683
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcL6Nnwk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12C3A10EADE;
	Mon, 28 Dec 2026 08:25:42 +0000 (UTC)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF72C10E099
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 02:44:56 +0000 (UTC)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3bb73499772so3085100a91.0
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 18:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798425896; x=1799030696; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
 b=jcL6NnwkIwEiENFQwnUm3gOuCDRFicknYMDNTS+xNpnXo3foNTxR2lktSyQsdKepGr
 vnoEX3o2Z33uDWm6d3IaNtj9fzTbtKeTNeh2vizIFprNm/2UkO+J6khZrMMYSfjr4z3Y
 WTTSX8rLGyjBvbbBBFd2l7S/Y4fyNLXy+5Hq74rjF527VVSH0Ib00KOZNgeIR4tXL0p9
 lKL1mORAlPUADbUhQcCN/5bcxcpQo4/e+aPPFATGc8exRNAjK6xQY0do4o9KLlfDqgZo
 RtQGG0lefeHttNhT09Igum2FDiFSfusgVtegeNqNo86Lk4NJKQpVPoeHy/U1v1de8pZl
 pn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798425896; x=1799030696;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
 b=oR4YvQm/Jh0rvM6/Xs96MI5Wl22+Eq/fC9Ye0zpLkv7AXsVY7AcVIxiG3eC5qKbZKB
 /UyU/wg9tqNRTI+7S7ZW9j7SIPJQNm5sTeHU/y1euQ3bIKPIvemZtNd955peOuTtLOdP
 9rhOCrWP/c0xDBrZ8DXaOm9MHUwPIM1Cl1WyODVUdvMAVEz2vElMVZ9q8nA44bBlUOU/
 eM9LgW3qRg3Qcthej3M5Zpq1WGQ9PT3DqOMQbE3q7KOw3+mg4iAdstTDC9cID27FD0+g
 0MkjLW3Dxt+ud1e8z8Ah/o3z5s233eyROJye4DM0xKC9Hftg0OKaSvGfuOWRlMGE+CVv
 dDHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHbKCE4DxXZ3ftgQg8QgYCOYEjiOcvA2B9mG3gvFkU3+ddGRH5bqwqcyEgL+stFzcmoGPlHKgv0@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHh1EYJpVNioNsWgXdh2/6h5p7vpiH4x+afmdekpU1L1JzOy9Sd
 DGP9EvZprLeo8u50k9Vm9n8oRP3PtLLHcS/i75DV0OiqPLik1TZbUkN4
X-Gm-Gg: AZFdTZfB2Fc95tQ6L8mCiotl3Linhz4FSRkS2+EPZ0OKZUbdK2XrDsZ9x1TAvxpAV88
 K53R+WtfunjinpVkGaF3gG7Vmd31bIfmp+L8a76kd7CIHL+nA+UubnY9HRQNGFgJ6w/QE7011zx
 wDTTKU9nhjzEgyj1+rzRYCWUrazDwnGXeuzQ7AOHsTBlq1huQ9DWNkWPcUM6ussDTQjADSV4b0E
 dULtKQiqE310QOUsoyDfDbatjo0yQZ5pYRoxjwtN/LT+VhvObxYig98+WzvWYDyZubczzfqTqDh
 wS37kAHX9PmhK4vGzVVkNYkGILnjQIlamxv43Y7eol/atHWVyeJPAM+UjOU/CGuRbk2HRSEAZju
 dGz79Ma9X6hfMMsr9roXFhVt8ovEsX+oD1M6VaRMJofHdU7vcRV/JbXF/3DXD4dyFvKl+SMbUFS
 eFBvyixMBKjp3CLPgpBizH2u1LoXlD6Y+jLR2oL4xdvDQbGvBJD1PCGkNZN+92DVPoQzYRtVI5A
 6kCOn5DpzKNugWr/rntY1i29B3ghY7Ju13M3F7qnlh6cu/Ry4DbxZXi/WaNxvPbIVcHBBMB2sCo
 kj1/kCwIQSaghzyGqTEydjHnByaI7i4fibcnlBMc353hlZQP+2GcBqcgZWLQuTexcWp/lgCADDo
 BYIxhLyeZnWzqhX5alC4DaCH0fmAKg0nsWIe3TquCSgB1mEne20o1hVwDug==
X-Received: by 2002:a17:90b:3c08:b0:3bb:c133:3f48 with SMTP id
 98e67ed59e1d1-3bbc1333ff9mr15857045a91.50.1798425896184; 
 Sun, 27 Dec 2026 18:44:56 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623b244sm18915732b3a.12.2026.12.27.18.44.54
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 27 Dec 2026 18:44:55 -0800 (PST)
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
Date: Sun, 27 Dec 2026 18:44:53 -0800
Message-Id: <20261228024453.89861-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com>
 <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Ilpo Järvinen wrote:

> pci_bridge_release_resources() and the BAR resize rollback release
> everything underneath a bridge window using release_child_resources().
> Releasing children does not differentiate between PCI resources and
> other resources, such as regions requested by a driver, so resources
> that are in use can be ripped out.

I ran into this with a failed SHPC hot-add in QEMU and tested the
series on that case.

Setup: QEMU 7.2, q35, x86-64 with KVM. pcie-root-port ->
pcie-pci-bridge -> pci-bridge with shpc=on (02:01.0) -> bus 03 with one
edu device at boot (BAR 0 is 1 MiB, no driver). The memory window of
02:01.0 is [mem 0xfe200000-0xfe3fffff] and has no room to grow, because
BAR 0 of 02:01.0 itself is at 0xfe400000. Then two hot-adds on bus 03:
an e1000e (fits, the driver binds, link up) and a second edu device
(does not fit).

On pci/next (82b2a2eebcde) the second hot-add gives:

  release child resource [mem 0xfe200000-0xfe2fffff]
  release child resource [mem 0xfe300000-0xfe31ffff]
  release child resource [mem 0xfe300000-0xfe31ffff]
  release child resource [mem 0xfe320000-0xfe33ffff]
  release child resource [mem 0xfe320000-0xfe33ffff]
  release child resource [mem 0xfe340000-0xfe343fff]
  release child resource [mem 0xfe340000-0xfe343fff]
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: releasing
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space
  e1000e 0000:03:02.0: BAR 0 [mem size 0x00020000]: can't assign; no space

The BARs of the e1000e and the regions of its driver are gone from
/proc/iomem and 02:01.0 is left without a memory window. Setting eth0
down and up after that gives "eth0: Hardware Error" and no carrier.

With v3 of this series (applied on ad6a20c6f7bd and merged into the
same pci/next, with one conflict in the #include lines of
drivers/pci/pci.h):

  e1000e 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe31ffff]: can't release; contains resources in use

The window and the BARs under it stay as they were, and eth0 still
comes up with carrier. Only the new edu device is left without BAR 0.

A second topology where the window can grow (one more pci-bridge with
mem-reserve=8M above the SHPC bridge, three edu devices) behaves as
before: the window grows from 2 to 3 MiB and all three BARs are
assigned.

Each case ran twice with the same result. A build of the series with
KASAN and lockdep reported nothing in these cases. The BAR resize
paths were not tested.

Tested-by: Yifan Feng <yifan.feng@bytedance.com>

One case is the same with and without the series, in case it is of
interest. With a second edu device in place of the e1000e, so that no
driver is bound on bus 03, the hot-add that does not fit still releases
the window and both assigned BARs, and nothing is assigned afterwards:

  pci 0000:03:01.0: BAR 0 [mem 0xfe200000-0xfe2fffff]: released
  pci 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space

Is that covered by your pending changes? I can test them with this
setup too.

The test scripts were written with the help of an AI coding assistant.

Thanks,
Yifan
