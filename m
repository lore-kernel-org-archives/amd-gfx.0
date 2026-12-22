Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4423606A6B2
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 20:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvDxIbO9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CB7810FC4E;
	Tue, 22 Dec 2026 20:20:58 +0000 (UTC)
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com
 [74.125.224.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E901610FC58
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:45 +0000 (UTC)
Received: by mail-yx1-f47.google.com with SMTP id
 956f58d0204a3-681d866374cso1514645d50.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 12:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797970845; x=1798575645; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
 b=kvDxIbO9obzzv65JARlPsONFWpmqUDk8/OrTh+/BENcokOdJ4w/ks/Hs/aq7+gagSu
 4v/qbpayqskcpcU1fFQh/kqYsPf5XWveNnu+TOi7bqKpXsdkGEP93BtkB53yMMJlysKG
 WJZC0D6SSYARyCVLZStswdcqgrmeXwO/4uKp/K30VBCl5fKw09xfwnAsjbdTAuzvjHlB
 LmrmGbbevvqOPvYJ3PRNBn6KY2jFpVR4S4qMvr+KRe5qok2MKFK7JqablXMLmgVRZcOS
 H58QTAW9RSsx1WMFSGGqgKuV/01JNu5Do7Lkt5TOkPelNAA43cDMlkbuyUZMYoaVlx7y
 sDRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970845; x=1798575645;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
 b=d+nTlVtNraci+9zCBPOkdAesbz47w2xvXlowL1Uxe8clykgwo4LNReqo6Io2NEl2oK
 M7kd5G7Q8QKM9hzn8tgUw+ssnfmrwxXi221YcNxSN1jQeOMPibm6WW7YyvFPHAkviK+w
 P2J6kIEgodSEF0R+338Asi2F8Jp7MYSz+WFCyE7X/2l3ZRZ2Ci2fQ30Ct1xZekmRaEci
 YxbDOF1sWCK7pqgkdsHmIEqiGLNkXsdFOhVSr1Thnul9SPlQCSN9XjWCfdfLJTzFTuUF
 jNF3sM6B/U871BOnfecgfzrtCrrcKIN6JyfqCZAHdZDqp/4HfIRJK51WI+kuz+znH5AV
 DwyA==
X-Forwarded-Encrypted: i=1;
 AL+hErHO16VzgC7/FgnqEiTtieYeSYZT7ysF2yWr/BsIVE3FXdw8U5WcyaPlvh0/m3Hpny212RQpDcwb@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFXQagc3iWJoiFWRzTXBinD9MsxRE0F/xP4W1H+ZvdjtUUnlNOJ
 glQWKGnFpaLT1nYeCJEZttvJ98Q0gXMJVQbzF/1BOGoBcnF/1E43162hwm4vhp7g
X-Gm-Gg: AZFdTZdJ0Wjm1kplhPd8xQEfakVf2PEjQgB9tMHXBw1tMvFUqqXs9wn+Pzfy4zOJebQ
 Zs8AcosKEYQVS9/PtjiEL0T/Bul4s8GxIGYX8nFucnVi7nVWWBsoeChMZ6b1JAm3WRKlfFnXky9
 wDANdTHGpOGl3JgMfOX+QU0dawvdE5afwxfUgZYo2eEBSakFy/J629ncTg4kD3DjSYQfiIw1DF4
 PqW5HVb3zKwGovZ98YXw8micLjqXx/flAC/ONHDBfI61iCGTOWkyQtHP18ixf/KfhJ1xbXsqZ8T
 a/iDlc8+VeaaJxJjou4pB7KhG0Y3qlWOuozxJXHMJ+sSxVzhXlqBS4cNo65R2DAKENxFNOpaWKX
 8fC/fveHDNmpc3gzAJgUkRl4S+drjO2oYXXvA69g2nPe5UrLSfJ6hMSpjrBTgHI+9LhKftn8zgX
 Ehv061czZ3Y2E7w0lgkbM0WfDAVk9Hz+Fq2CNWLraD39SK839b0aF9cgK7wwWRVHEkR6yFNfqbK
 s7d7BLyO8YEp7kVyN5auLUSbdZZty7Zf5F3WDHkCzUuZykibEwhgFsJRyMzN273VNVgZ/DpsPXX
 LZ/mA6jHyAP3Koupx6nJ/BiOPB+bk4GPfON68WEJWYsONWcRWLH/fwXzkKHtjaIuXqs87KpqVcQ
 HshC2cr/Ch/67p0pFtw9MNaIuyF6dpA3Y/C2JUQkOsnabA5ATw6HOul7QPUySKOw=
X-Received: by 2002:a05:690e:e01:b0:679:a5fc:2f35 with SMTP id
 956f58d0204a3-68208ae106emr1332940d50.19.1797970844868; 
 Tue, 22 Dec 2026 12:20:44 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d941910esm4546447d50.2.2026.12.22.12.20.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:20:44 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
 by framework [203.0.113.13] (msmtpd) with ESMTP;
 Tue, 22 Dec 2026 15:20:43 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/6] drm/radeon: make GPU reset recover on r6xx/r7xx
Date: Tue, 22 Dec 2026 15:20:41 -0500
Message-Id: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqFMAxF0a1IxgbaIApuRRzU31fNpEoqIoh7t
 /zhGdz7UIEpCo3NQ4ZLi+65wrcN/baQV7DGahInvRdxvHRsIWLPbCg4OUrvhgQJKXmq1WFIev+
 P0/y+H77PuJphAAAA
X-Change-ID: 20261220-b4-radeon-reset-d2607fe2aff1
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2428; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=/0PiZEXusWV1IYgPeQwM1jr9T7YPP929VLdvud5iFUI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs96O8+TcWebqE/U0i/H1YM599jurPtSw1mlZbjy/
 bNNwtaPOyayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU20ozMiw+/YR1vfbGq9Kcc+W9H2zXERddquPns5vc65Z00J1GkrXMTLcPla9bHv
 VmmerihXXlZ+6JaM81XXyPueKkkMbfs5/eTWMHQA=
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

When piglit hung the RV730 in my HP C8000 (PA-RISC), radeon did not
recover. Some hangs blocked every CS ioctl forever, and some took the
machine down with an HPMC. When the reset did run, it could leave
command submission failing, textures corrupted or the UVD ring dead.

With this series, a piglit run in which 11 tests locked up the GPU
recovered each time and ran to the end. I also hung the CP on purpose,
including with the IB pool full. The GFX, DMA and UVD IB tests passed
after the resets.

Patch 2 needs the drm_suballoc function that patch 1 adds. Could one of
the drm-misc maintainers ack patch 1, so that the series can go through
the AMD tree? Both are tagged for stable 7.1+. Older kernels don't have
drm_suballoc_insert() and would need a separate backport.

I only have the RV730 to test on, an AGP card running with
radeon.agpmode=-1. Patch 3 changes the reset path for every radeon and
patch 4 for all of r600-r700, so tests on other cards are welcome.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (6):
      drm/suballoc: add drm_suballoc_insert_timeout()
      drm/radeon: reset the GPU when a lockup blocks suballocation
      drm/radeon: retry a GPU reset whose IB test fails after replaying the rings
      drm/radeon: always soft reset GFX when resetting an r600-r700 GPU
      drm/radeon: keep the rv770 GART enabled during a GPU reset
      drm/radeon: don't soft reset the r7xx RLC when stopping it for a GPU reset

 drivers/gpu/drm/drm_suballoc.c            | 57 ++++++++++++++++++++++++-------
 drivers/gpu/drm/radeon/r600.c             | 14 ++++++--
 drivers/gpu/drm/radeon/radeon.h           |  3 ++
 drivers/gpu/drm/radeon/radeon_device.c    | 43 +++++++++++++++++------
 drivers/gpu/drm/radeon/radeon_gart.c      | 34 ++++++++++++------
 drivers/gpu/drm/radeon/radeon_ib.c        |  2 +-
 drivers/gpu/drm/radeon/radeon_object.h    |  3 +-
 drivers/gpu/drm/radeon/radeon_sa.c        | 31 ++++++++++++++---
 drivers/gpu/drm/radeon/radeon_semaphore.c |  2 +-
 drivers/gpu/drm/radeon/rv770.c            | 26 +++++++++++---
 include/drm/drm_suballoc.h                |  4 +++
 11 files changed, 171 insertions(+), 48 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-reset-d2607fe2aff1

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

