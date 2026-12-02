Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570A5606A32C
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 22:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pAPjFPnK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA58010E0D6;
	Wed,  2 Dec 2026 22:34:17 +0000 (UTC)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com
 [74.125.224.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 927DF10E694
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 22:34:12 +0000 (UTC)
Received: by mail-yx1-f48.google.com with SMTP id
 956f58d0204a3-67daffde88dso8172419d50.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 02 Dec 2026 14:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796250851; x=1796855651; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=I4ktDwIDSYD6pAux2YHAkXjB1D61izLIvZsIsWreOAM=;
 b=pAPjFPnK2HUDDusVir8KUcYDMFYGHFiBKMboxzW5c2QLWAF3mWhFGzSu/Th6oXXWHC
 qn7Dh+Q5zrnbA7umauH6du+kueO8sEPP+dTXhP6JkqQ4aH1qq1tBp+fxfD+vw69SjaKR
 wdVAEvmBnokBivPLEO8gmCEH0T/Vdf6deANjRnw63i231xg6gNH8MZUe9vZzjRZNbxz3
 8F8z/xAonYC0YnyfLms4B9L0l/r4R+muo6t93y7thPLaV4+OPVL3FzXU1PlRFpjinw02
 i1xifNyrNv0xigyYDO4TtSfYU5gcwmgqGobRjMqRgJV7qvO3+3NQu3yJmprYUgwtdFBE
 d6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250851; x=1796855651;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I4ktDwIDSYD6pAux2YHAkXjB1D61izLIvZsIsWreOAM=;
 b=03q+3LwJe0lb5uj75jdKp/hUmxgyKAribhtdKiqo8300miWJ4DUjxs4atmLKnvk2+t
 38Zdns4VkVR2f0f0qEwOXQO58mSfIW/KfDqLGwbhdlAZhMNd61/dTwuLxEx4EGd4xhGo
 GTAfI5tGSoBt8NRFvaZ1fiAeKRddWqCRmK4rARPr/EBobFE4UfU2wRRhPtNPRz3DcXvR
 wASx133y/q0M/BhvBhvbuAbLmWO0RbXoQVrEs6ZHYRgjMXLMc5hQxLhKgodSDJH31mGK
 ySZOdoZBfLarvd0VXPHP3Axzu6AAkzTN3HsV1jWdcGkrohkvsX7bmHZJd0i9z1MPqVhm
 cHqg==
X-Gm-Message-State: APuU4Z/Hw8BMgWJI1PZXFOWJNBZrJa3a+rJArvlB0ZNTtTZl77GSKCTe
 q2xByhNLDdd00ZDX5tZGD0QvkLgc4JPuhjHFlIj7Xv8lmK//kq11nPMV
X-Gm-Gg: AZFdTZdOSokfyJSPOPCoPLoISVnX4iHkPt16ipM4xIe1Au35zEMju+IDd/ioMABPhm0
 vX2EMN5aIzel1FhojM/0fmoqJ/fDRW+H4FxuaKwjGQ0H40o6TqMLbAVxTx1f03McoU4ej260tox
 0ptnDGXfQ6f0Z5aBuvAsekW4DBG3By3g3JqVUz3cv7VdVVZUCmwlX8MatHOX+I5U6hbo/9GF4Ef
 tholgpzk8MZEV8p4esSOz2QsPUemlwrfMrIyaAeoBDUgCAR/1/NN87GmAhOFWzCV8NDNyeQnEkZ
 k/wtXChBIEtGW2y8CaOLW7+dayUpF0o0nZP0rzq7tqiiNyKPXGMEqXaTv8r39A2PEW9DgIVI8dG
 z0YFV/zUR5+X902f98KYwra8g08xvsNgdxuAmAuuUGP5F34mMPo/EG2BJ9rFecH0pwvlNWkLwF/
 LSBIcXZX5pqm1agSsJBcq3Zu6L5ST+wPfYxOn793ONuEQb//GeB67WDFWVj/d/PpqLz+nohDddw
 W3wL7xfObTEJtRFavp3N49mFQcUL5UW0jbceeuyTTYJ1uQSWUHsy8+1jHs3Es4XAmXA6zsKf4DH
 miyuX78S9VRzNyEwEMZbId8+K8DUQ4aCGgAz7N2PEX6xzNiZiCNTBd/iwU6sYLUF7HzlGJStrCk
 Kh+1Y0W71xjI9hcbsBbz8flYs6yqqTQ0ImAxfAn7nmwdjpAACHU+gxK0BfSFUwrIQ4+t2Vl1DLh
 RWFZIUDncAVGu+4hoWEA==
X-Received: by 2002:a05:690e:80c:10b0:67d:b7ed:26f8 with SMTP id
 956f58d0204a3-67df44255f2mr10393437d50.36.1796250851327; 
 Wed, 02 Dec 2026 14:34:11 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net.
 [107.220.129.194]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df3354415sm19115477d50.11.2026.12.02.14.34.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:34:10 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/3] drm/amdgpu: devcoredump and reset fixes
Date: Wed, 02 Dec 2026 17:34:09 -0500
Message-Id: <20261202-amdgpu-devcoredump-fixes-v1-0-59f622a29769@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWMQQqDMBAAvyJ77tIkipR+pfQQs6vmkBg2VQTx7
 24LPQ7DzAGVJXKFZ3OA8BZrXLKCvTUQZp8nxkjK4IzrrbUP9ImmsiLxFhZhWlPBMe5c0bSjaTt
 HwXgHmhfhn9D69VYefGUcxOcwf4f6uZOk/y/z/oHzvABPSCdxkAAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1359; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=XEPa0nYY2ZrqwW2qaIwWwHh577uIl/QXfNc7e8CvaNU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIF5jy8eOaj7q4jyfP7jjnXq5eqcq8/nRux/IXyjJYdi
 rXTf11a2vGRhUGMi2GmmCJL3HpFllltO5b6nJb+BTOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkbxEDk9Bo3M4uLS1CLdtIIih7z8ksSSzPy8Yr38gtS8gvQCvbTMtJKMjPyi4lSgEXp5qSW
 mro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpbmDFycAjDXLJzFyHB9KWfVZ+
 WTfzXePjCXe3eiRNhoq6d+6OxbesuSjj0wuurC8Ff4ja+/abI192TeEr3091tv9uumv/TLZV1cJ
 vRk2Y2jVmwA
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three small fixes found while working on the amdgpu devcoredump.

Patch 1 fixes reading the IB contents into the devcoredump: a NULL
dereference for PRT mappings and purged BOs, a wrong offset for
mappings that don't start at the beginning of their BO, no bounds
check of the IB against its mapping, and clobbering abo->kmap.

Patch 2 clears the JPEG and VCN1 IP dump pointers after freeing them,
as the other VCN versions already do.

Patch 3 skips the MES legacy queue unmap during a GPU reset, as the
KIQ path already does, so a hung MES doesn't add about 2.1 seconds per
queue to recovery.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (3):
      drm/amdgpu: fix IB content read in the devcoredump
      drm/amdgpu: clear stale JPEG and VCN1 IP dump pointers
      drm/amdgpu: don't unmap legacy queues through MES during reset

 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 67 ++++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c          |  8 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_jpeg.c         |  1 +
 drivers/gpu/drm/amd/amdgpu/vcn_v1_0.c            |  1 +
 4 files changed, 56 insertions(+), 21 deletions(-)
---
base-commit: a69db917063c539fa09325ea22f3ff7b0626b478
change-id: 20261118-amdgpu-devcoredump-fixes-03f0342dc0a2

Best regards,
--  
Matt Turner <mattst88@gmail.com>

