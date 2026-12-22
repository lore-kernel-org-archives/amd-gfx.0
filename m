Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212F0606A685
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyX/Xg1k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9472210F6E4;
	Tue, 22 Dec 2026 20:20:36 +0000 (UTC)
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com
 [209.85.128.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7C5B10F07A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:30 +0000 (UTC)
Received: by mail-yw1-f169.google.com with SMTP id
 00721157ae682-8b90d6e5074so11582107b3.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970830; x=1798575630; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
 b=yyX/Xg1kFcOgGeQkkbwPWSM6eRcBnROzhPE647BuHjFuiv/z96+p9vrJ+A/Ok1ZadI
 Et8tvLYsBFeX04Use/19O7Sloshz5XPAXXo2NQhtGOAD8S5XCc/M8pEp9wJY6mVlDKlY
 3gFFf6+IPDA6OuF/1/UIR+6K4UN27e8J20VZo1eI22KaCg9yADRq2fxJ2IRuO9mRt9GH
 UuXsevo+WUPcQ5TI5yC/5+l/YIHeDYFAbZp0b1UrO7msySg21Cv7sRIfSdYjynvzhPk0
 gEvXoKZOiZMxPFZPqcp1Cl42Ob2eT4UU7juf/txWs483khp5hv4jyMNOrOlOhBuPW9L4
 nI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970830; x=1798575630;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
 b=K8p0eimt83Zajd6HsvCP0/aW1NnTynMc/IiVmj3D0KVRnZQ9NVhJNhTtu1gXxGx/85
 2NJJFk9HgKI0b4rPVVGKhd0SmeFL9VuHLgE57tUF2+9w0nUXh1lfqLENTVKB9T765RFY
 GQ3Hd2hjF05BTCOIjUwgNsIbsyIkmQltYCMTsewQhuL3+PyGI4QRvq9KV4CSA/3Z+Kb8
 7MjGj+tugpfLW8g/FjUdMnX3UB9qyykbtWLszRpzoNXzzOFNgcHl7C6aPFfnmuB6aKmJ
 m19/Fa47zw2kIIqHYvLUY8+TXH2yE4stlG5mV6ypQ8VWnEIMzBQUuUDWUCL3D++LNfF/
 mBLw==
X-Gm-Message-State: AB4q+uGOZTnnGGfNtGGFeX2uZau2FfPubudGUxgVNfx6RGjc9qpjT2aC
 mIWG6HpUUK/Vr8xJ1H3BWn0REc9H571a5lwqqXEgPD36M4RCs2YUgEHt
X-Gm-Gg: AZFdTZcRJrVM3iACJBWzUoesAo/Gvxs3bONod0nKKMcfg73YTpi0P+SLsOrcxjzJ4Gl
 w7rN2OsmebYKzdhs3OK75bmmnd41ZfVLFo4gkXu+SYLJFnRoLAI9I6i4DeGJQ26A5dTtdahzI60
 297TzBfjDZXh0JX9X9eNfik6B9L3/M9rQkEmTjtWX3dc9YID0vUtsfgC+WNvZN60gdX9kTeZuDL
 /9O6Jh5G4gp30LbiqaOoGx+ncqANZYo4gMe/6nposuUK00T2Aj+hIVKKzNOJtnMl5BmwtSiSiln
 QFJaAykDQ8Jq8AeSvFTzexoVh3Quyx2ELnOgFb0s5ML+VpPu+7jtxfqhKK63wVRcOSmpg9Xn1qg
 0HfB+85mZotZTmMBRN1m8/hIPevTK4IyGjKkP1R6f4oe25/SDUyHHGhCV5PVO6Q0EmRhqjHRZPJ
 tEYqcsxd5wIeHUwNWJv/QhuqY1KQMfOPhZNqL5TYw1hslmnreegdf+GHmpUfPN9g+wmbmbh1o5B
 Jfwnyq5e0VdpBuV5UZzj1Avdq/YfIgGrIC3aVYXrJ3VJyjNptuSvoPOSxHAyrRNRxiMh8Ol6pZu
 zYKAHLEwGrZmnqCwPJM8hBxN9uXnULYbXYa6QeF4lScqNFtQTsmvSJl7NjjcKnMNIooMJE4CKJR
 ZkwucdsaXV0atLqd3vYXFP3DqsuuujiM/yf2SB64ZDpgUe5OE2DZe/wXAOYFF4Q4=
X-Received: by 2002:a05:690c:c115:b0:8b3:4b5d:b27e with SMTP id
 00721157ae682-8b9192e4586mr8634867b3.97.1797970829612; 
 Tue, 22 Dec 2026 12:20:29 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e24219a8sm4071769d50.21.2026.12.22.12.20.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:28 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:27 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH RFC 0/5] parisc, drm/radeon: make GTT buffers coherent on
 PA-RISC
Date: Tue, 22 Dec 2026 15:20:26 -0500
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3SQT3YLEosziZN2ixJTU/Dzd5PyM1KLUvORKXRMDM5CyVFNzQxM
 loAEFRalpmRVgw6OVgtyclWJrawG75fe5cQAAAA==
X-Change-ID: 20261220-b4-parisc-radeon-coherency-4062026e5714
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3601; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=CW2Cpb0P8aMqgaJvmaX6uxsKH32ohW1LeBDsmyxSGIU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnetCNu4h13d+pHeIb+s+df/P5LakvP1V+N71kfL2
 c6obXRL7pjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXnN4Y/HF36Nr88+w9Nm3/VXzY2vi1KZdLdMPmGd3VvNz/c9eKeDSPDSfHXvhk
 tLed6zmfpGjJEMN8ozBQTePfMq+bnHMva94d4AQ==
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

With these patches, a Radeon HD 4650 AGP (RV730) works in my HP C8000
with Mesa's r600 driver. Without them, radeon fails its ring test.

On PA-RISC, DMA snoops the data cache at the address a page has in the
kernel's linear map. The caches on PA8800 and PA8900 are virtually
indexed, so if the CPU accesses the page through a vmap or a userspace
mapping, its data can be in cache lines that the GPU doesn't snoop. TTM
and radeon use both kinds of mapping for GTT buffers.

Patch 1 turns off write-combined GTT, because the GPU hangs on the first
draw with it. Patch 2 makes the kernel write the ring and IBs through
the linear map. Patches 3 and 4 flush the userspace mappings of every
GTT BO in a command stream. For BOs the GPU only reads, patch 5 flushes
only the pages userspace has written.

I'm posting this as an RFC because I'm not sure about the approach:

- Should this be in TTM or the DMA layer instead of radeon?
  ttm_bo_kmap() could return the linear map address for contiguous
  cached pages, and the flush could be an arch hook instead of an
  #ifdef CONFIG_PARISC.

- The flush happens only when a command stream is submitted. If
  userspace reads a BO while the GPU is still writing to it, the cache
  lines it loads go stale. Do we also need to flush before the CPU reads
  the results, for example after the GEM wait ioctl?

- Would it be better to map GTT BOs uncached into userspace on parisc?
  I haven't tried it, so I don't know what it costs.

- Patch 3 clears _PAGE_DIRTY under the PTE lock, but the TLB miss
  handlers don't take that lock unless CONFIG_TLB_PTLOCK=y. A miss on
  another CPU can leave a dirty TLB entry for a clean PTE, and we then
  miss a flush. Is that acceptable, or should this depend on
  CONFIG_TLB_PTLOCK? On the C8000 that option made no measurable
  difference with one thread, but TLB misses took 6 to 7 times as long
  with four threads in one process.

Userptr BOs and BOs mapped through a dma-buf are not flushed. Mesa's
r600 driver doesn't expose userptr on big-endian.

The series applies on its own, but a C8000 also needs "parisc: iommu:
fixes for large mappings and IOVA exhaustion", "drm/radeon: bug fixes
found on an HP C8000" and big-endian fixes for Mesa's r600 driver. With
those, my GPU reset series and a patch that clears new VRAM buffers, a
full piglit run had 11652 passes, 6 warnings and no failures. The
warnings are all from ext_framebuffer_multisample_blit_scaled. With only
patches 1 and 2 of this series, texwrap and fbo-generatemipmap-formats
fail.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (5):
      drm: disable write-combined GTT memory on parisc
      drm/radeon: make ring and IB writes visible to the GPU on parisc
      parisc: add flush_mapping_user_aliases()
      drm/radeon: flush userspace aliases of GTT BOs in each command stream
      drm/radeon: flush only written pages of GPU-read GTT BOs

 arch/parisc/include/asm/cacheflush.h   |  3 ++
 arch/parisc/kernel/cache.c             | 65 +++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c     |  4 ++
 drivers/gpu/drm/radeon/radeon_object.c | 75 ++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/radeon/radeon_object.h |  6 +++
 include/drm/drm_cache.h                |  8 ++++
 6 files changed, 157 insertions(+), 4 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-parisc-radeon-coherency-4062026e5714

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

