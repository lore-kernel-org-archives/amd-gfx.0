Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AD3606A31A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8Li9U6y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC5B410FC61;
	Tue, 22 Dec 2026 20:20:33 +0000 (UTC)
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com
 [209.85.128.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EA7610F067
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:17 +0000 (UTC)
Received: by mail-yw1-f169.google.com with SMTP id
 00721157ae682-8b92245c36dso5504387b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970816; x=1798575616; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
 b=h8Li9U6yWInXGwnyjwK/l5r5HIXVzQcZpiYACRX+fezLpzhj3HHT9QbVJiaZrTrL6C
 uW80upk6MmTsPzETYa2LY5aPzwekmJXX24OW6VEtLMpHPCbwJPupXL4Qzc4Hw/thVMc+
 QUDgezNq2ry7E2vQCafZfRpcUcOvYNV/TKslRiFKHLElbV9rcKcfOMfv+J3xDjpU+Ph/
 oqYbkLuowppEeDN/Xevld4tIy3EIWKIk4jcbRtO7/7YCQV/mRjg/SGdhhVFKy3tDC2b+
 56hsO3G6tvopMl8Fifyfix0ylxnZgFMElCqJkKMS/JrqnXzZB74d17DlBiMlY8OnByBi
 7sww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970816; x=1798575616;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
 b=0VfTiYC6BdBCzWJicpTM7W4s14m4yhnlNLn736PwshhZOgzm+aEM9RPUyN1iLagTCG
 wsI/Fn4qyI3W49fdkpF7Nblrv+50d9QQHrz2SPpL+Wj8jV0aPMV5+d11Q5mtrYxBURTd
 3ypaJwnFPGQ/oAANdYzdc5oY9aMtE7KVo4XcTFmKy0Fb5qMow3SvQuHdfGJ+8pRDSF2R
 NK/kLAJNBcSmNMqF53nF/itptv/bgOowDb6I6YYbHDhyp3h/N+uvcwLTJef024Eld9pb
 dQMZze4V84cZDwWEgLtx7tRbHK1nOcFHw2kIC+TmE68CCCRWkOgTyK94jLgyD+aLXbAE
 5+jQ==
X-Gm-Message-State: AB4q+uEcWMA6jNxlF/B53fCz5EVq22QUHBeptL0S5UhuPsoPhTUrr0tk
 pVvd80xMo9djoE6DIgV3bBslIQDYK5V766GcD+2Gtfsmu6zkPNemUYygP55PaC5f
X-Gm-Gg: AZFdTZc0xj9Qdnu+7XSYP/IdLwGRUbgNQAdE4NF9lwNaHPC0BO2siKJWcb+B8CnXypz
 yl5zTxNUR+ImbPBIDSAQftfNZnI2OGVDNMbsXJUMWUNxqn4+qDgTWJJ/wNA/b41ql0MZdgv2eOd
 LDQEA7+8VwXJXhts+Ovr2Aq9LIeNGMhR5YXgusjIe8VDX4o9Ph0ks9zvs0GfSYA8rYyoiyjtXi0
 y/WkYUF0Dtr0OeaZx2HaO4AUxxGhejP5Ke0TjZnuPDIP3xQbAbJc1u2MzIoTVrSLCcd8ToRGYeC
 34rbbs7Zrva/1o0zel+T3aC3ddgu9eSAOs+87SEvYYaq7JOJ+gMPQqTHiL3TcAK2jMlPxY20X3l
 lnuuUyqjF9cOulgaWGlWf0s+MlElQd/opuF6fx7wBSk/6S8Oui1BoZ1USQLb1IWdkK1MKwqkKzo
 Pxhs5a8j9G/S745U1jQXz78Kfb/BeGvBn4L4g243sOqNkmuKMgI928aqwHQAOKZ+YA63lofHJyr
 KddD7ZlBcY1TLZeHC0iejdi9QQqWAOCm2yrm81SYHbFib+zvaHGOVJ6fjAb4/wt/p+a1RPily8L
 oQ1elQLPnODZ5+wHbzmqRkSfcWsRrwOv8d9nT2ZOsAGBy46mi9U78awN9ZgR3gx4mkuRwHQPFv6
 5M5DgTLTfHXTQk4XVPLsnAaKmng/f2ZHTx8Xq99RM5onLdHKeqfKuc5gn6UEXeTA=
X-Received: by 2002:a05:690e:11c3:b0:67d:bbf9:11f9 with SMTP id
 956f58d0204a3-6820eb5ecfcmr1223812d50.41.1797970816116; 
 Tue, 22 Dec 2026 12:20:16 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d941910esm4545881d50.2.2026.12.22.12.20.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:15 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:14 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:12 -0500
Subject: [PATCH 1/5] drm/radeon: use the PCI bus address of BAR 0 as the
 VRAM base
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-radeon-fixes-v1-1-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2732; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ojKf6aVMXKXylIxvyVWWf45DB9HH1FS8DiVUItDs4S8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btfs8lzPedaiYlK4+LEp99QUpFd/0tyulbrMIbzj1
 amH1pGzOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU325g+F/0LGUlGsbNGruRYtOdDt69OYErnK5bSsP/3mhstBoRwBPEiPDjbaPh7Z
 PnPryQx2L69vPgazbTP+ZFsjYTHBhbvr7aw07KwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,RCVD_ILLEGAL_IP,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

r100_mc_init() and r300_mc_init() put VRAM in the GPU's address space
at rdev->mc.aper_base, which is pci_resource_start(), a CPU physical
address, not a PCI bus address. On parisc the two differ: the host
bridge maps 32-bit PCI memory at 0xffffffff00000000 ("F-extension"),
so on a C8000 a Radeon 9100 whose BAR 0 is at bus address 0xa0000000
gets

  radeon 0000:40:02.0: VRAM: 128M 0xFFFFFFFFA0000000 - 0xFFFFFFFFA7FFFFFF
  radeon 0000:40:02.0: GTT: 512M 0xFFFFFFFF80000000 - 0xFFFFFFFF9FFFFFFF

MC_FB_LOCATION and the CP only take the low 32 bits, which hides this
until an address is packed with other fields. r100_copy_blit() builds
its pitch/offset dwords as (pitch << 22) | (offset >> 10), so bits
22-31 of every source and destination dword are set: the pitch field
reads 0xff (16320 bytes) and bits 30-31 select macro- and micro-tiling
(RADEON_DST_TILE_BOTH). radeon test=1 fails on the first buffer with
"Incorrect GTT->VRAM copy 0", and the data comes back interleaved in
16-byte units across 256-byte rows, in both copy directions.

Use pci_bus_address() instead. aper_base remains the CPU address,
which is what the ioremap and fbdev users of it want.

Fixes: d594e46ace22 ("drm/radeon/kms: simplify memory controller setup V2")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Tested with radeon test=1 gartsize=256 on a Radeon 7500 (R100) and a
Radeon 9100 (R200) in a C8000. The r300_mc_init() hunk is build-tested
only.
---
 drivers/gpu/drm/radeon/r100.c | 2 +-
 drivers/gpu/drm/radeon/r300.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.c
index 533215d6e9cb..7febfe689868 100644
--- a/drivers/gpu/drm/radeon/r100.c
+++ b/drivers/gpu/drm/radeon/r100.c
@@ -2864,7 +2864,7 @@ static void r100_mc_init(struct radeon_device *rdev)
 
 	r100_vram_get_type(rdev);
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);
diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.c
index 60a784769120..c7144f537451 100644
--- a/drivers/gpu/drm/radeon/r300.c
+++ b/drivers/gpu/drm/radeon/r300.c
@@ -488,7 +488,7 @@ void r300_mc_init(struct radeon_device *rdev)
 	default:  rdev->mc.vram_width = 128; break;
 	}
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);

-- 
2.56.1

