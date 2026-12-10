Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E80606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 16:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLEw2Sus
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 282D510E8EF;
	Thu, 10 Dec 2026 16:13:47 +0000 (UTC)
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com
 [209.85.128.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D17D2112BE7
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 16:13:41 +0000 (UTC)
Received: by mail-yw1-f182.google.com with SMTP id
 00721157ae682-8b4cd576f2aso16741637b3.0
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 08:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796919221; x=1797524021; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=U6pbW1KJje92lr/kXI+nEKBmwZCjPaFzKMzlJW1T9jo=;
 b=fLEw2SusxbAe1LKLEjlvn4Dhs9/h3vgH2yIiaxloRT4DsWYVuyI2OdDEubWDzNNfvZ
 8tBs6kG5RF613KHxBP4m4a2A/ZKSrK/93HMSMi0OHX6EueYOVez/fl18mf/wlnnD+Luj
 orebZYrW40zzmKaBFRnHmbfxO88drf7Ts+OSbFBdZESJ+evlIJEa1UVgQt0LltywEQWw
 s4ajOinc3DDWOKzFm1Nl3vJ3RkGm4mh7wji8msiIrC7ZUdgu49mdkqKUZTT4h6vgpZ/L
 C/Q2x2lMYbyZPeN4wKtYxom9YtP0ra4uyglUoW+KQa5oXrInsBL7pFm9evTGeNoZAwt6
 464g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919221; x=1797524021;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U6pbW1KJje92lr/kXI+nEKBmwZCjPaFzKMzlJW1T9jo=;
 b=L3oCpz05N51JocXjGi3ERG4wKAhBwqLCdUMsYEAZxmfWrYCwvBYFEVi87RXvlSRosA
 eBp7cDFAQ9CVDSA5NEXp7w/C3j9BpeKABzWG1lBaXrUn2AnV9baaZjz4Hj70i20XAQ9D
 PB0USR+x+sZaN3txQ7xrSLope6GRfrFQA9kPjNoumsfaKeGe0P/lHNYPHcfQLbLHg926
 sCSDzO6NdwWMC7ULFsE5AUS8v5Fu7xwq3am/HmVHY1LMKEKrSHmU4Gr5zwgDuLR6nWFz
 yQJaIcCmbuM6cwnKIr5xESA7cr+3lbap+fU7ckyu3IcpwVg7MIXu+lckqJL7c/Sq2L/K
 WZWw==
X-Gm-Message-State: APuU4Z/XpPnejAR1g/35I1AnMf8Qp0PqnFrx6N6AoRph766ezwjqm2qd
 cQ+WcwAmLruS3iqE+NkLScBGnoqASlpB4WkXxX2E5VL5yFXUxutf9Yv49XeljFEP
X-Gm-Gg: AZFdTZcLlYPiShzTyrvcXODgI3C7tssg6peLM17liQVE9VLJvY2hlYvp8kX61LX0HsL
 wF60jBh8eIgi9AQ+D/hI9cHXm44TJAnAHyEx/a0z0r764y5VlYm2FR8C7D5meAQ56X5EnaE2SSi
 +WAPPVDzQ6Wuc4NykP4BIefBKFvwm/WoBYQHcD6lVxXkztVNWzU5gH00efzktsjK8g2rcAW8zZV
 PnMIWRrTkO4C9TSZQi5qBnVA8gfwQaDH0HlyoUDqiPjERx6o9R/bHuB2oSesA45c2yM1PlB7P6l
 LXw0AlUjuxeCA7xme6AywWayicPmrn15cselWIP2+1w6XQknWEpVDUuzmYt7C4nnH7PbZP8jVNo
 TPikco/2FhUfjdFfoG2kZdWx5zNBJnPexSEQWT0toc5XQJcGLgC5PKS+sWG0yhj2TLmNZgVtdZv
 neo3HkqFi6daUZ4aBQAKqQ6HqPwIrYV6QbUBupDZDIviG6Ks3wc42HY6TxstIwXASudFmzMi9S/
 lDJO4DIpUNqZqovtEGMqEj5ekWme04IdAdf30euiWDhoO3CSGjiVOwknST3EeG1btT/IlApHPBY
 hzzaoLQIr4recOK7s8cDU+vYmJb+vI5SHkWQOxTpo/FTLH5zU/g22O1FGZYbgkiYIc5MUdd+n+x
 1M74jbx+q/CgKdZTRwb72+KGioZkx4LAsa/Lp88P85w==
X-Received: by 2002:a05:690c:e682:20b0:8b3:22e5:f539 with SMTP id
 00721157ae682-8b735abf396mr22543187b3.40.1796919220739; 
 Thu, 10 Dec 2026 08:13:40 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7364e9da9sm26389037b3.2.2026.12.10.08.13.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:13:39 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v2 0/2] drm/amdgpu: devcoredump and reset fixes
Date: Thu, 10 Dec 2026 11:13:38 -0500
Message-Id: <20261210-amdgpu-devcoredump-fixes-v2-0-1ed5c3eed76b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQ6CMBBFr0K6drQdFMWV9zAsSjtAE0tJCw2Gc
 HcLxqWbSV5+3v+zsEDeUGD3bGGeognG9QnwkDHVyb4lMDoxQ46FEOIG0up2mEBTVM6TnuwAjZk
 pAM8bnp9RKy6RJX3wtAfJflaJaxkIai971W2Fqeekvf319TSPm9WZMDr/3v+JYnO/0+n8n44CO
 FzKpkCUWF6L8tFaaV5H5Syr1nX9ANpxIX7mAAAA
X-Change-ID: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>, Jatin Kataria <jkataria@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1932; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cOGzbCN+807Rw3H/uNTqk+Xn+zVVzmXa/c5Bqcsubl8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlzm/yaRY9YPvs/BeH5XGGKXtF3i75xKD7YZ06s9RzL
 gXt3aeaOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOYaBlFGhlv+FSmT4v
 bnBO+XWPD29eyAepFXnHdLuU7Kla6o/cvX94iRYZ+KyUT399wvpxu/rt2/svTEtsRwd2ETj3JXl
 qQMC8YtrAA=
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, clobbering abo->kmap, and dumping
uninitialized memory for an IB address that isn't dword aligned.

Patch 2 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v2:
- Drop "drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers", which
  Alex applied.
- Patch 1: skip IBs that aren't dword aligned and zero the IB buffer,
  since amdgpu_device_vram_access() can fail without reporting it and
  the uninitialized buffer was dumped (Sashiko).
- Patch 2: gfx_v11_0_cp_resume() also runs after a reset, so unmap its
  temporary gfx ring through MES directly instead of through
  amdgpu_gfx_disable_kgq(), which now skips the unmap during a reset
  and left the ring on an HQD meant for user queues (Sashiko).
- Add Pierre-Eric's Acked-by, which was given for v1.
- Link to v1: https://lore.kernel.org/r/20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com

---
Matt Turner (2):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 79 +++++++++++++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |  8 +++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c           | 12 +++-
 3 files changed, 75 insertions(+), 24 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

