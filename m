Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539ED606A322
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 11:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=WQwlsRiY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF5E810E436;
	Fri, 25 Dec 2026 11:09:04 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA2B610E436
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 11:08:58 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so2148591a91.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 03:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1798196938; x=1798801738; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Dab14qOTmP1mUKUKpbfYPQwmKYneQ41HebPaygetDR0=;
 b=WQwlsRiYezkEEkb/c5t98iLbGYmBDqRFQBo/4SHjGCTcX/ssKFS+GdNBxTh5nmrL6b
 mcay4yLI+jx1c8WFi3DRZibu918ioJ6fBdDQ9hPWYx8ONGab/dqJDGwXcxR9eUMDGAy8
 hp0GEXiZ+HSY7ZI4EtQsTnoDIzlw3OF99SbKMFYfEu+GIHIh8fDlQIOArDfc6PHq5CM9
 MS3HiMQee8nCj6vnH4mpSMIpNx40EEo4+Ljo7aQcUGwl+c01B2ZBEfkuUxg8o/6q6eMQ
 MYbbyWIMd32MUtgQS+JWURfrMXTc/mk9bWA/ma1xV11HYldH6h2vUzxxrgnimhVbi8DN
 wcyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798196938; x=1798801738;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Dab14qOTmP1mUKUKpbfYPQwmKYneQ41HebPaygetDR0=;
 b=eLRxgkGF6ipz2JwcAP8Y9QH989YSk+lLA3bSkp22EhIAH69+dCgGjqlUpvNjmRe8zH
 kHxLKWoEU/uuh4Z8vLdel+WQqJvRuI/A6aNGaY3X5sBdgkR2xaBfkbI+cGnuqsaOcmNG
 SmgWIQHpxfPkAlNIBKhnSturcq3FEV2SfZQnimo3EUF3arQjGJoBJc6GabKXVB5pSe+Q
 WqlwxSTpIihCI7Ub5DFX7fA5vDvs4Xp2XyCj+ny2Q5tMG/EIqu35W0P7QeHjAfBAkrxH
 MTVXex54++OKlxzKoBsxxHWOjml0wVcOv30SQVchfMjUWubzCf0+npO0lX4vtNnTEzjE
 wxpA==
X-Forwarded-Encrypted: i=1;
 AL+hErHBx5QA7RKDPctB9ER1rLfMzf8C6yMhVXBf5SO79PqvkDG/q7PbYbFXHbNo/YJwIPPRagpxTMSk@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGXHfHdzuJnhdCFP0Q3899GtdO8yEIhCIXvL/aI2HmkJslLAETC
 XimvN0uGuAmrC7mlbPD1isr7jPc1XajRUHZbUTv1jLXqWS8VTabui7MYibrhBr8LCY4=
X-Gm-Gg: AZFdTZfsbM2Li39HkpCe2kemPbCWDhSCqMcdOLtFWC8CO3ZwgpXKZsin+3aOEATNP6A
 tO+eJSEYHDibp2q53FWb2463nI/mtyFVAALBU6Lp9/lPIfVNhuVFvDQp77Zj0FoHFmAHnm345Tr
 9XROw42Ck91jflsVICkcrVC6zj8TcygSwuL1/JDibWs/P7Q2+jB/YWH6LiBOMB+P3Pf1xEU5Z/G
 sceQS8R3sFC3B8Q0w+dD+/4QdJWxsIkmKu7bPoZfW1Hj0kdjL9wPw5nzZoIZ3GAdlUPQ75N4NTH
 HKTTLCHtKhji1l7kJp4Ke5eGv7LjjV7DhhLx9DKcUORu9Us3M/P7KQ597HhKPwh8qD99xFEJcTZ
 kk5EYvBlPbTWOMkHLoQCYPrsAgP5/pJdyq1PQgvE3sxmxMtcke57vkd21gHVGaa9+yy34I49riA
 p12O+cnS2+002l1L/QBj7mdexsbJgKosowkgiU3wJKOSDCQFdp2kLRgeYFMsoVyGVtSl/cUb3Lq
 suSCxOwdzcy0iYRJZmNS5N8FtKqbQp1bs1uXidCCWC51lP93RiS01NSBpWiMylHkpB4K8sIYd1+
 fXmZw1BcdgcC1PzLmxsN04qB4XIW3bW2zLfEQzdQLCEIQ8IEEjilcox1357CHQo+IFbMR30UOlQ
 caOdRczioRwOGHUpxACJE+VmGLD5jFPXTfS/eMWtsCX/o6BivvQ==
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id
 98e67ed59e1d1-3bbbaead447mr6999841a91.4.1798196937929; 
 Fri, 25 Dec 2026 03:08:57 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au.
 [112.213.188.224]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb75416c47sm28122617a91.13.2026.12.25.03.08.53
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 25 Dec 2026 03:08:57 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 Lijo Lazar <lijo.lazar@amd.com>, Tim Huang <tim.huang@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] drm/amdgpu: Reset the GPU at hibernation freeze without
 ACPI
Date: Fri, 25 Dec 2026 22:08:45 +1100
Message-ID: <20261225110847.37243-1-8@tle.id.au>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a kernel without CONFIG_ACPI the reset that amdgpu_pmops_freeze()
does after suspending the device never happens: it is decided by a
function in amdgpu_acpi.c whose non-ACPI stub returns false. On the one
machine I have, a POWER9 with a Radeon RX 6600 XT, the driver's restore
callback then fails in SMU resume and the device drops off the bus.

Patch 1 makes amdgpu_pmops_suspend_noirq() skip the reset for a device
that amdgpu_pmops_suspend() did not suspend. With ACPI that changes one
case, described in the patch, which I found by reading the code and
could not test. Patch 2 needs it and must not be applied without it.

Patch 2 moves the reset decision out of amdgpu_acpi.c so it applies
without ACPI too. With CONFIG_ACPI it changes nothing.

Out of scope here: on a kernel without CONFIG_ACPI the device is not
suspended at all for system suspend, because the stubs of
amdgpu_acpi_is_s3_active() and amdgpu_acpi_is_s0ix_active() both return
false. The series neither fixes nor depends on that.

These are the two amdgpu patches mentioned in
https://lore.kernel.org/r/20261225001229.42119-1-8@tle.id.au

Tested for hibernation only, on one machine: a Raptor Blackbird (POWER9,
PowerNV) with a Radeon RX 6600 XT, v7.4 plus work-in-progress patches
that add hibernation to PowerNV. The unpatched driver was only run
through a pm_test "devices" cycle, which failed; details are in patch 2.
I could not test a machine with ACPI, system suspend, or an APU.

The patches are against v7.4.

Trung Lê (2):
  drm/amdgpu: Skip the noirq reset when the device was not suspended
  drm/amdgpu: Make the freeze-time reset decision independent of ACPI

 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c | 27 -----------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h |  2 --
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  | 37 ++++++++++++++++++++++--
 3 files changed, 35 insertions(+), 31 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

