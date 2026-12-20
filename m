Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BCD606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 18:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7PkBwzb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AB9A10E04D;
	Sun, 20 Dec 2026 18:38:52 +0000 (UTC)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F363C10E106
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 18:38:46 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c56c646b924so280172166b.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 10:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797791925; x=1798396725; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wpdrMobUVa+NmrLVSa5m1y7MJU+17LSkdh3xuT/tdqs=;
 b=q7PkBwzbDu76vp/II4d/4CITZ6BVNrzBxANhIF5iMAk7Xr1KiR5/vJI8tE64K/F4mJ
 upWT6Z6lcnq+KEhhawFpXQxbUN054odVk8lkFYI9A4eiF36wyFXDbDrfm26vUtIet2lR
 4Xo2RS78kHoI2j5MPe82EZs2tGWZTGXe5WrIL2V+kQR0+gkPUHzvTpVUdVZQyBsFZWYU
 fi377MIQyC4jqKTarbHsdxeeXZVqWR5AQ+LGYrj3FqAVuhz2gFrCNB0qtCV3u1SJwnpi
 bQ57/Zn5iOcFuLdBb2kDUG9I8JHWSTC/Wr+dp3XuKx8KXpBvfHYvBq35Rx7Lw2XbltmI
 lTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797791925; x=1798396725;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wpdrMobUVa+NmrLVSa5m1y7MJU+17LSkdh3xuT/tdqs=;
 b=sWokwt29SqENPCnkuwDcvmxPlRVcs4hXKf5/5kdWG5ND3V01Cc+LD2+66J1EddM7vL
 U3rOGOoShWBVkjcYkjK13jPheJTRExSCswpc1zVm2E49OKe8AGuA51gCb70l74Ks2xdb
 qUl7P622o4B1waK3Ui7gRR/dGe1/6ApLngDpr5l9EzgL8kZE/vgSLKzy9OInyFbnXXu6
 jmWjvBIwaKJZuz8qRP4+cZ1ZSkyIq1t52Ggypcl/WQSI97w5UojzPBM5iVi61GjfQHDj
 SC8V+Hl1+NSzaCWRAi104A+DFyIPrRi5tJK0Bm03Hugvgfz7h4oDhsZV1pIc6v6vBmmZ
 0/pw==
X-Gm-Message-State: AB4q+uEY6uOp+nHHHAGYf80nSfroj0x63Ne4Rj2cMXxv9/W5xnLZeX16
 l17lyVqjVHCQ8fyrbygYdvfEmZ2tVgiWsAuclMT0nVK//XhwoN2etbLev0V28LM5T8Y=
X-Gm-Gg: AZFdTZcNAwVgtX/H5HUej9n9LNgMvgFpOPxxE3SI5ZYQZlO7l7mwU3Qhc4vv73XchHq
 gwvKZD8atCNWlgdfSpf2Kk+nfVUs5uLLZcbBhv9rxzn0htxEgvmNd1hjn23PdoF130AXHa9o1ze
 qblheGDSQFwLOXgHPdTACutSGxCP7ACLmfZZswva7sWNpN6jM4hJ1vAfZTSpEsqp7BFGv2sRdbe
 qJ2HRhs5iKK17NlAJouJpQlgi5nRiZrTuRIqlytObs0pQRi9YPhJAbdrOW3TtoYGmvyMfVpr33k
 h23FsH6WLdAlSJLARRl94x42Wi5/aejTkRgsZSf//fYd89v7SG+VDNfzrt6C+I9WADgPEJCUeuT
 0Sq0i/ZMpPPIfTyDpT1UnJFqxOoTDQwszS7TuEED1IAw6y/cFZdol4A0aKoguL60RYJth9jeqNi
 JBV4XHkGuS1G2siBhErTTjJEXGSc3+vGUZhrb8gQgD/lP+azVhhwJ3+PtM7fuUvuFWMZ9wVGEv/
 GtE5FePmz6kqkacb7+tKINyHsOo7CyY3gsZmoZnTmUjrAVuhBQp1eALGUdkx5Y/Ln+hZssOy//s
 /UYgEvAuXH5wKu1K291npfJds1OrWcIYaRAxx7IWdYgeya4tiUVVR2x7n4qtPgMh6iXyELpDjiw
 JpXSCSfvMLIBT8M9hAMjp9IQuB6snXA==
X-Received: by 2002:a17:907:7ba0:b0:c55:6192:70f4 with SMTP id
 a640c23a62f3a-c599c70c180mr277567466b.38.1797791925035; 
 Sun, 20 Dec 2026 10:38:45 -0800 (PST)
Received: from desktop.home ([46.205.206.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a633975sm121052966b.54.2026.12.20.10.38.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 10:38:44 -0800 (PST)
From: =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Ilya Bakoulin <Ilya.Bakoulin@amd.com>, Ivan Lipski <ivan.lipski@amd.com>,
 Alex Hung <alex.hung@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Andrzej=20Pi=C4=85tyszek?= <andrzej.piatyszek@gmail.com>
Subject: [PATCH v4 0/2] drm/amd/display: HDMI FRL training fixes for a Samsung
 TV
Date: Sun, 20 Dec 2026 19:38:41 +0100
Message-ID: <20261220183843.344130-1-andrzej.piatyszek@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An RX 9070 XT mostly trains a Samsung QE65Q80T (2020) at 6 Gbps x 3,
where 4K 120 Hz needs DSC. Windows on the same machine trains it at
10 Gbps x 4.

Patch 1 makes LTS:3 program the TxFFE level that the sink requests, as
hdmi_frl_poll_status_flag() already does.

Patch 2 handles the TV's slow wake-up. The TV raises HPD seconds before
it answers link training, and since c953b39f9487 every hotplug runs the
destructive link verification, which lowers the rate after each timeout.
For this TV, the hotplug handler checks the link again every second, for
up to 15 s (3 s at boot), until it trains at the advertised rate. I
based the wait on the existing quirk for the Gigabyte GBT 0x3215, which
sleeps 10 s in the same handler. hdmi_hpd_debounce_delay_ms can't
replace it: the TV answered up to 8.2 s after dropping HPD.

Other sinks may have the same problem (#5709, #5749, #5780 and #6161 on
gitlab.freedesktop.org/drm/amd), but patch 2 limits the wait to the TV
it was tested on.

Tested on 7.3 with a backport on 20 December: all 12 link-ups reached
10 Gbps x 4, and 4 TV wake-ups needed the wait, for up to 8.8 s. The
series builds with W=1 on amd-staging-drm-next, and the amdgpu_dm KUnit
tests pass.

Changes in v4 (patch 2):
- A suspend, a GPU reset or a shutdown ends the wait without a connector
  update, which could commit while a reset holds dc_lock.
- A failed check doesn't end the wait while the sink stays connected.
- pm_runtime_get_if_active(), a shutdown check before the SCDC read, and
  KUnit fixes for CONFIG_PM=n and slow machines.

Changes in v3 (patch 2): the wait decides under the caller's dc_lock,
takes dc_lock only with mutex_trylock(), holds a runtime PM reference,
and waits only once on a cable that can't carry the advertised rate.

Changes in v2: dropped v1 patch 2, and replaced v1 patch 3 with patch 2.

v3: https://lore.kernel.org/r/20261219175604.404346-1-andrzej.piatyszek@gmail.com
v2: https://lore.kernel.org/r/20261217193842.1626986-1-andrzej.piatyszek@gmail.com
v1: https://lore.kernel.org/r/20261110130956.160024-1-andrzej.piatyszek@gmail.com

Andrzej Piątyszek (2):
  drm/amd/display: Apply requested TxFFE level right away in FRL
    training
  drm/amd/display: Check the FRL link again while a Samsung TV wakes up

 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 208 +++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  12 +
 .../amd/display/amdgpu_dm/amdgpu_dm_helpers.c |  11 +
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c |   4 +
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  |  21 +
 .../display/amdgpu_dm/tests/amdgpu_dm_test.c  | 511 ++++++++++++++++++
 drivers/gpu/drm/amd/display/dc/dc_types.h     |   1 +
 .../display/dc/link/protocols/link_hdmi_frl.c |  30 +-
 8 files changed, 778 insertions(+), 20 deletions(-)


base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1

